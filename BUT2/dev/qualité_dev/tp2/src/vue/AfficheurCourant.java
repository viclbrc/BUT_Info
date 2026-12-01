package vue;

import observer.Observateur;
import modele.Mesure;

public class AfficheurCourant implements Observateur<Mesure> {
    @Override
    public void actualiser(Mesure m) {
        System.out.println("[" + m.date() + "] " + "Température : " + m.temperature() + "°C - Humidité : " + m.humidite() + "%");
    }
}
