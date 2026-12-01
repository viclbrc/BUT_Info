package vue;

import observer.Observateur;
import modele.Mesure;

public class AlerteGel implements Observateur<Mesure> {
    @Override
    public void actualiser(Mesure m) {
        if (m.temperature() < 0) {
            System.out.println("*** ALERTE GEL ***");
        }
    }
}
