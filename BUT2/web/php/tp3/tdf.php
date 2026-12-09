<?php
    class Coureur {
        private bool $abandon = false;

        public function __construct(
            public int $num,
            public string $prenom,
            public string $nom
        ) {}

        public function estAbandonne(): bool {
            return $this->abandon;
        }

        public function abandonner(): void {
            $this->abandon = true;
        }
    }

    class Equipe {
        /** @var array<int, self> */
        public static array $equipes = [];

        /** @var array<int, Coureur> */
        public array $coureurs = [];

        public function __construct(
            public int $num,
            public string $nom
        ) {}

        public function forfait(): void {
            foreach ($this->coureurs as $coureur) {
                $coureur->abandonner();
            }
        }

        public function remplirListeCoureurs(): void {
            $nomFichier = str_replace(' ', '_', $this->nom);
            $chemin = __DIR__ . '/TDF_2023/' . $nomFichier;
            $lignes = file($chemin, FILE_IGNORE_NEW_LINES);

            if ($lignes === false) {
                throw new RuntimeException("Impossible de lire le fichier : $chemin");
            }

            array_shift($lignes);

            foreach ($lignes as $ligne) {
                if (trim($ligne) === '') {
                    continue;
                }

                if (!preg_match('/^(\d+)\s+(\S+)(?:\s+(.+))?$/u', trim($ligne), $informations)) {
                    throw new RuntimeException("Ligne de coureur invalide dans $chemin : $ligne");
                }

                $numero = (int) $informations[1];
                $prenom = $informations[2];
                $nom = $informations[3] ?? '';

                $this->coureurs[$numero] = new Coureur($numero, $prenom, $nom);
            }
        }
    }

    $cheminEquipes = __DIR__ . '/TDF_2023/EQUIPES_TDF_2023';
    $nomsEquipes = file($cheminEquipes, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);

    if ($nomsEquipes === false) {
        throw new RuntimeException("Impossible de lire la liste des équipes.");
    }

    foreach ($nomsEquipes as $index => $nom) {
        $numero = $index + 1;
        Equipe::$equipes[$numero] = new Equipe($numero, trim($nom));
    }

    foreach (Equipe::$equipes as $equipe) {
        $equipe->remplirListeCoureurs();
    }

    Equipe::$equipes[2]->coureurs[11]->abandonner();
    Equipe::$equipes[16]->forfait();
?>

<style>
    table {
        border-collapse: collapse;
        width: 80%;
        margin: 0 auto;
    }

    th,
    td {
        border: 1px solid black;
        padding: 10px 12px;
    }

    th {
        background-color: black;
        color: white;
        font-size: 1.5em;
        text-align: center;
    }

    td[rowspan],
    td {
        text-align: center;
    }

    td[rowspan] {
        font-size: 2em;
        font-weight: bold;
    }

    .coureurs {
        text-align: left;
    }

    .abandonne {
        color: red;
    }
</style>

<table>
    <?php foreach (Equipe::$equipes as $equipe): ?>
        <tr>
            <th colspan="3">
                <?= htmlspecialchars($equipe->nom, ENT_QUOTES, 'UTF-8') ?>
            </th>
        </tr>

        <?php $premiereLigne = true; ?>
        <?php foreach ($equipe->coureurs as $coureur): ?>
            <tr>
                <?php if ($premiereLigne): ?>
                    <td rowspan="<?= count($equipe->coureurs) ?>">
                        <?= $equipe->num ?>
                    </td>
                    <?php $premiereLigne = false; ?>
                <?php endif; ?>

                <td><?= $coureur->num ?></td>
                <td class="coureurs <?= $coureur->estAbandonne() ? 'abandonne' : '' ?>">
                    <?= htmlspecialchars(
                        $coureur->prenom . ' ' . $coureur->nom,
                        ENT_QUOTES,
                        'UTF-8'
                    ) ?>
                </td>
            </tr>
        <?php endforeach; ?>
    <?php endforeach; ?>
</table>
