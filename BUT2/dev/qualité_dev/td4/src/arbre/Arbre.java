package arbre;

public interface Arbre {

    boolean contient(int valeur);
    Arbre inserer(int valeur);
    int taille();
    int hauteur();
    void afficherInfixe();
}
