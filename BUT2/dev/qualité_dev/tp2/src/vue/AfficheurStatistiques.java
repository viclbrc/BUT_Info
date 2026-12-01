package vue;

import observer.Observateur;
import modele.Mesure;

public class AfficheurStatistiques implements Observateur<Mesure> {
    private int n = 0;
    private double somme = 0;
    private double min = Double.POSITIVE_INFINITY;
    private double max = Double.NEGATIVE_INFINITY;

    @Override
    public void actualiser(Mesure m) {
        n++;
        somme += m.temperature();
        min = Math.min(min, m.temperature());
        max = Math.max(max, m.temperature());
        System.out.println("Stats : " + "min : " + min + "/ max : " + max + "/ moyenne : " + (somme / n) + "°C");
    }
}
