package modele;

import observer.SujetObservable;
import java.util.ArrayList;
import java.util.List;
import java.util.Collections;

public class StationMeteo extends SujetObservable<Mesure> {
    private final List<Mesure> historique = new ArrayList<>();

    public void enregistrer(double temperature, double humidite) {
        if (temperature < 0 || temperature > 100) {
            throw new IllegalArgumentException("La température doit être comprise entre 0 et 100 degrés Celsius.");
        }
        Mesure m = new Mesure(temperature, humidite, java.time.LocalDateTime.now());
        historique.add(m);
        notifierObservateurs(m);
    }

    public List<Mesure> getHistorique() {
        return Collections.unmodifiableList(historique);
    }
}
