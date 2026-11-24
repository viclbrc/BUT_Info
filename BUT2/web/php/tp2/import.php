<?php

$valid_data = [];
$erreurs_globales = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['csv_file'])) {
    $file = $_FILES['csv_file'];

    if ($file['error'] !== UPLOAD_ERR_OK) {
        $erreurs_globales[] = "Erreur lors de l'envoi du fichier.";
    } elseif (strtolower(pathinfo($file['name'], PATHINFO_EXTENSION)) !== 'csv') {
        $erreurs_globales[] = "Le fichier doit être au format .csv.";
    } else {
        $lignes = file($file['tmp_name'], FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
        $data = array_map(fn($ligne) => str_getcsv($ligne, ";", '"', "\\"), $lignes);       

        foreach ($data as $key => $value) {
            if (count($value) < 4) {
                $erreurs_globales[] = "Erreur dans la fiche " . ($key + 1) . " : colonnes manquantes";
                continue;
            }

            $fiche_valide = true;
            $erreurs_fiche = [];

            // VERIF NOM
            $nom = str_replace(" ", "-", trim($value[0]));
            if (mb_strlen($nom) > 40) {
                $fiche_valide = false;
                $erreurs_fiche[] = "Nom trop long";
            }
            if (!preg_match("/^[\p{L}]+(['-]{0,2}[\p{L}]+)*$/u", $nom)) {
                $fiche_valide = false;
                $erreurs_fiche[] = "Nom invalide";
            } else {
                $value[0] = mb_strtoupper($nom, 'UTF-8');
            }

            // VERIF PRENOM
            $prenom = trim($value[1]);
            if (mb_strlen($prenom) > 40) {
                $fiche_valide = false;
                $erreurs_fiche[] = "Prénom trop long";
            }
            if (!preg_match("/^[\p{L}]+(['-]{0,2}[\p{L}]+)*$/u", $prenom)) {
                $fiche_valide = false;
                $erreurs_fiche[] = "Prénom invalide";
            } else {
                $value[1] = mb_convert_case($prenom, MB_CASE_TITLE, 'UTF-8');
            }

            // VERIF EMAIL
            $email = trim($value[2]);
            if (strlen($email) > 255) {
                $fiche_valide = false;
                $erreurs_fiche[] = "Email trop long";
            }
            if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
                $fiche_valide = false;
                $erreurs_fiche[] = "Email invalide";
            } else {
                $value[2] = strtolower($email);
            }

            // VERIF NUMERO INSEE
            $insee_brut = trim($value[3]);
            if (!preg_match('/^([0-9]{13})\s*\/\s*([0-9]{2})$/', $insee_brut, $matches)) {
                $fiche_valide = false;
                $erreurs_fiche[] = "Format INSEE invalide (attendu : 1234567891012 / 12)";
            } else {
                $corps = (int) $matches[1];
                $cle = (int) $matches[2];
                $cle_attendue = 97 - ($corps % 97);

                if ($cle !== $cle_attendue) {
                    $fiche_valide = false;
                    $erreurs_fiche[] = "Clé INSEE incorrecte (attendue : " . str_pad((string)$cle_attendue, 2, '0', STR_PAD_LEFT) . ")";
                } else {
                    // Nettoie en 15 chiffres collés pour l'ID et les noms d'images
                    $value[3] = $matches[1] . $matches[2];
                }
            }

            if ($fiche_valide) {
                $valid_data[] = $value;
            } else {
                $erreurs_globales[] = "Erreur dans la fiche " . ($key + 1) . " : " . implode(", ", $erreurs_fiche);
            }
        }

        if (!empty($valid_data)) {
            $handle = fopen(__DIR__ . "/data.csv", "w");
            foreach ($valid_data as $ligne_valide) {
                fputcsv($handle, $ligne_valide, ";", '"', "\\");
            }
            fclose($handle);
        }
    }
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Import CSV</title>
</head>
<body>
    <form action="" method="post" enctype="multipart/form-data">
        <input type="file" name="csv_file" accept=".csv" required>
        <button type="submit">Importer</button>
    </form>

    <?php if (!empty($erreurs_globales)): ?>
        <ul>
            <?php foreach ($erreurs_globales as $err): ?>
                <li><?= htmlspecialchars($err) ?></li>
            <?php endforeach; ?>
        </ul>
    <?php endif; ?>

    <?php if (!empty($valid_data)): ?>
        <pre><?php print_r($valid_data); ?></pre>
    <?php endif; ?>
</body>
</html>
