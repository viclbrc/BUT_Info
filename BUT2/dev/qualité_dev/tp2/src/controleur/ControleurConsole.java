package controleur;

import modele.StationMeteo;
import vue.AfficheurHistorique;
import java.util.Scanner;

public class ControleurConsole {
    private final StationMeteo modele;
    private final AfficheurHistorique vueHistorique;

    public ControleurConsole(StationMeteo modele, AfficheurHistorique vueHistorique) {
        this.modele = modele;
        this.vueHistorique = vueHistorique;
    }

    public void executer() {
        Scanner in = new Scanner(System.in);
        boolean continuer = true;
        while (continuer) {
            System.out.print("Commande (mesure / historique / quit) > ");
            String commande = in.next();
            switch (commande) {
                case "mesure" -> {
                    System.out.print("Température : ");
                    int temperature = in.nextInt();
                    System.out.print("Humidité : ");
                    int humidite = in.nextInt();
                    modele.enregistrer(temperature, humidite);
                }
                case "historique" -> vueHistorique.afficher(modele.getHistorique());
                case "quit" -> continuer = false;
                default -> System.out.println("Commande inconnue.");
            }
        }
    }
}