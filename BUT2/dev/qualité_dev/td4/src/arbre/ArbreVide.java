package arbre;

public class ArbreVide implements Arbre {

    @Override
    public boolean contient(int valeur) {
        return false;
    }

    @Override
    public Arbre inserer(int valeur) {
        return new Noeud(valeur);
    }

    @Override
    public int taille() {
        return 0;
    }

    @Override
    public int hauteur() {
        return 0;
    }

    @Override
    public void afficherInfixe() {
    }
}
