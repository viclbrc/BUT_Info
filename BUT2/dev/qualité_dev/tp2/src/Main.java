import vue.AfficheurStatistiques;
import vue.AfficheurCourant;
import vue.AlerteGel;
import vue.AfficheurHistorique;
import modele.StationMeteo;
import controleur.ControleurConsole;

public class Main {
    public static void main(String[] args) {
        StationMeteo station = new StationMeteo();
        station.ajouterObservateur(new AfficheurCourant());
        station.ajouterObservateur(new AlerteGel());
        station.ajouterObservateur(new AfficheurStatistiques());
        new ControleurConsole(station, new AfficheurHistorique()).executer();
    }
}