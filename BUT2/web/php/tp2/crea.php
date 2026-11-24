<?php

$fichier_csv = __DIR__ . '/data.csv';
$dossier_photos = __DIR__ . '/photos/';

$erreurs = [];
$succes = '';

// Valeurs par défaut pour pré-remplir le formulaire en cas d'erreur
$valeurs = [
    'nom' => '',
    'prenom' => '',
    'email' => '',
    'insee' => ''
];

// Vérifie si le formulaire a été soumis
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $valeurs['nom'] = $_POST['nom'] ?? '';
    $valeurs['prenom'] = $_POST['prenom'] ?? '';
    $valeurs['email'] = $_POST['email'] ?? '';
    $valeurs['insee'] = $_POST['insee'] ?? '';

    // 1. NETTOYAGE ET VALIDATION DU NOM
    $nom = str_replace(' ', '-', trim($valeurs['nom']));
    if ($nom === '') {
        $erreurs[] = "Le nom est obligatoire.";
    } elseif (mb_strlen($nom) > 40) {
        $erreurs[] = "Le nom ne doit pas dépasser 40 caractères.";
    } elseif (!preg_match("/^[\p{L}]+(['-]{0,2}[\p{L}]+)*$/u", $nom)) {
        $erreurs[] = "Le format du nom est invalide.";
    } else {
        $nom_propre = mb_strtoupper($nom, 'UTF-8');
    }

    // 2. NETTOYAGE ET VALIDATION DU PRENOM
    $prenom = trim($valeurs['prenom']);
    if ($prenom === '') {
        $erreurs[] = "Le prénom est obligatoire.";
    } elseif (mb_strlen($prenom) > 40) {
        $erreurs[] = "Le prénom ne doit pas dépasser 40 caractères.";
    } elseif (!preg_match("/^[\p{L}]+(['-]{0,2}[\p{L}]+)*$/u", $prenom)) {
        $erreurs[] = "Le format du prénom est invalide.";
    } else {
        $prenom_propre = mb_convert_case($prenom, MB_CASE_TITLE, 'UTF-8');
    }

    // 3. NETTOYAGE ET VALIDATION DE L'EMAIL
    $email = trim($valeurs['email']);
    if ($email === '') {
        $erreurs[] = "L'adresse email est obligatoire.";
    } elseif (strlen($email) > 255) {
        $erreurs[] = "L'adresse email est trop longue.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $erreurs[] = "L'adresse email est invalide.";
    } else {
        $email_propre = strtolower($email);
    }

    // 4. NETTOYAGE ET VALIDATION DU NUMERO INSEE
    // Accepte "1234567891012 / 12" ou "123456789101212"
    $insee_brut = trim($valeurs['insee']);
    $insee_propre = '';

    if (!preg_match('/^([0-9]{13})\s*\/?\s*([0-9]{2})$/', $insee_brut, $matches)) {
        $erreurs[] = "Le numéro INSEE doit contenir 13 chiffres suivis de 2 chiffres de clé.";
    } else {
        $corps = (int) $matches[1];
        $cle = (int) $matches[2];
        $cle_attendue = 97 - ($corps % 97);

        if ($cle !== $cle_attendue) {
            $erreurs[] = "La clé du numéro INSEE est incorrecte.";
        } else {
            $insee_propre = $matches[1] . $matches[2];

            // Vérification de l'unicité dans data.csv
            if (file_exists($fichier_csv)) {
                $handle = fopen($fichier_csv, 'r');
                while (($ligne = fgetcsv($handle, 0, ';', '"', '\\')) !== false) {
                    if (isset($ligne[3]) && trim($ligne[3]) === $insee_propre) {
                        $erreurs[] = "Ce numéro INSEE existe déjà dans la base.";
                        break;
                    }
                }
                fclose($handle);
            }
        }
    }

    // 5. VALIDATION DE LA PHOTO
    $extension_photo = '';
    if (!isset($_FILES['photo']) || $_FILES['photo']['error'] === UPLOAD_ERR_NO_FILE) {
        $erreurs[] = "Veuillez sélectionner une photo pour l'élève.";
    } elseif ($_FILES['photo']['error'] !== UPLOAD_ERR_OK) {
        $erreurs[] = "Erreur lors du téléversement de la photo.";
    } else {
        // Vérification de la taille (ex: max 2 Mo)
        if ($_FILES['photo']['size'] > 2 * 1024 * 1024) {
            $erreurs[] = "La photo ne doit pas dépasser 2 Mo.";
        }

        // Vérification sécurisée du type réel du fichier
        $finfo = new finfo(FILEINFO_MIME_TYPE);
        $mime = $finfo->file($_FILES['photo']['tmp_name']);
        $types_autorises = [
            'image/jpeg' => 'jpg',
            'image/png'  => 'png',
            'image/webp' => 'webp'
        ];

        if (!array_key_exists($mime, $types_autorises)) {
            $erreurs[] = "Format de photo non autorisé (JPG, PNG ou WEBP uniquement).";
        } else {
            $extension_photo = $types_autorises[$mime];
        }
    }

    // 6. CRÉATION DE LA FICHE SI TOUT EST OK
    if (empty($erreurs)) {
        // Création du dossier photos/ s'il n'existe pas encore
        if (!is_dir($dossier_photos)) {
            mkdir($dossier_photos, 0755, true);
        }

        // Nommage de la photo avec le numéro INSEE unique
        $nom_fichier_photo = $insee_propre . '.' . $extension_photo;
        $chemin_destination = $dossier_photos . $nom_fichier_photo;

        if (move_uploaded_file($_FILES['photo']['tmp_name'], $chemin_destination)) {
            // Ajout de la nouvelle ligne dans data.csv
            $handle = fopen($fichier_csv, 'a');
            fputcsv($handle, [$nom_propre, $prenom_propre, $email_propre, $insee_propre], ';', '"', '\\');
            fclose($handle);

            $succes = "La fiche de $prenom_propre $nom_propre a été créée avec succès !";
            // Réinitialise le formulaire après succès
            $valeurs = ['nom' => '', 'prenom' => '', 'email' => '', 'insee' => ''];
        } else {
            $erreurs[] = "Impossible d'enregistrer la photo dans le dossier photos/.";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Création d'une fiche élève</title>
</head>
<body>

    <h1>Nouvelle fiche d'identité</h1>

    <?php if ($succes !== ''): ?>
        <p style="color: green;"><strong><?= htmlspecialchars($succes) ?></strong></p>
    <?php endif; ?>

    <?php if (!empty($erreurs)): ?>
        <div style="color: red;">
            <p><strong>La fiche n'a pas pu être créée :</strong></p>
            <ul>
                <?php foreach ($erreurs as $erreur): ?>
                    <li><?= htmlspecialchars($erreur) ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>

    <form action="crea.php" method="post" enctype="multipart/form-data">
        <div>
            <label for="nom">Nom :</label><br>
            <input type="text" name="nom" id="nom" maxlength="40" value="<?= htmlspecialchars($valeurs['nom']) ?>" required>
        </div>
        <br>

        <div>
            <label for="prenom">Prénom :</label><br>
            <input type="text" name="prenom" id="prenom" maxlength="40" value="<?= htmlspecialchars($valeurs['prenom']) ?>" required>
        </div>
        <br>

        <div>
            <label for="email">Email :</label><br>
            <input type="email" name="email" id="email" maxlength="255" value="<?= htmlspecialchars($valeurs['email']) ?>" required>
        </div>
        <br>

        <div>
            <label for="insee">Numéro INSEE (13 chiffres + clé) :</label><br>
            <input type="text" name="insee" id="insee" placeholder="1234567891012 / 12" value="<?= htmlspecialchars($valeurs['insee']) ?>" required>
        </div>
        <br>

        <div>
            <label for="photo">Photo d'identité (JPG, PNG, WEBP - max 2 Mo) :</label><br>
            <input type="file" name="photo" id="photo" accept="image/jpeg,image/png,image/webp" required>
        </div>
        <br>

        <button type="submit">Créer la fiche</button>
    </form>

</body>
</html>
