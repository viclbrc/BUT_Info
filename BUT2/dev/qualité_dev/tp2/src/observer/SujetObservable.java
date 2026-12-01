package observer;

import java.util.ArrayList;
import java.util.List;

public abstract class SujetObservable<E> {
    private final List<Observateur<E>> observateurs = new ArrayList<>();

    public void ajouterObservateur(Observateur<E> o) {
        if (o == null) {
            throw new IllegalArgumentException("L'observateur ne peut pas être null.");
        }
        observateurs.add(o);
    }

    public void supprimerObservateur(Observateur<E> o) {
        observateurs.remove(o);
    }

    protected void notifierObservateurs(E evenement) {
        for (Observateur<E> o : List.copyOf(observateurs)) {
            o.actualiser(evenement);
        }
    }
}