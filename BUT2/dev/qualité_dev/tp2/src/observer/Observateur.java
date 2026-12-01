package observer;

public interface Observateur<E> {
    void actualiser(E evenement);
}
