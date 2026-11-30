<?php
    class Horodateur {
        public $maintenant;
        public $label;
        public $dt;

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
$now = new Horodateur();
$now->setNow();
$now2 = new Horodateur();
$now2->setNow();
$now->setLabel("Horodateur 1");
$now2->setLabel("Horodateur 2");
echo "Objet " . $now->label . " créé le ". $now->fmtDate() . " à " . $now->fmtHeure() . ". La différence est de " . $now->difference(1664524330);
echo "<br>";
echo "Objet " . $now2->label . " créé le ". $now2->fmtDate() . " à " . $now2->fmtHeure() . ". La différence est de " . $now2->difference(2074751530);

?>