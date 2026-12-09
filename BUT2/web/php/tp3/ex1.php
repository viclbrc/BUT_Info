<?php
    class Horodateur {
        public readonly int $maintenant;
        public string $label;
        public ?int $dt;

        public function __construct($mtn, $nom, $dt = null) {
            $this->maintenant = $mtn;
            $this->label = $nom;
            $this->dt = $dt;
        }

        public function __destruct() {
            echo "Au revoir " . $this->label . "<br>";
        }

        public function fmtDate(){
            return date("Y-m-d", $this->maintenant);
        }

        public function fmtHeure(){
            return date("H:i:s", $this->maintenant);
        }

        public function difference($dt){
            return $dt - $this->maintenant;
        }

        public function estFutur($dt) : bool {
            return $dt > $this->maintenant;
        }
    }
$now = new Horodateur(time(), "Horodateur 1");
$now2 = new Horodateur(time(), "Horodateur 2");
echo "Objet " . $now->label . " créé le ". $now->fmtDate() . " à " . $now->fmtHeure() . ". La différence est de " . $now->difference(1664524330) . ". Est-elle dans le futur ? " . ($now->estFutur(1664524330) ? "Oui <br>" : "Non<br>");
echo "<br>";
echo "Objet " . $now2->label . " créé le ". $now2->fmtDate() . " à " . $now2->fmtHeure() . ". La différence est de " . $now2->difference(2074751530). ". Est-elle dans le futur ? " . ($now2->estFutur(2074751530) ? "Oui<br>" : "Non<br>");

?>