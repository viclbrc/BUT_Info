package arbre;

public class Noeud implements Arbre {

    private final int valeur;
    private final Arbre gauche;
    private final Arbre droit;

    public Noeud(int valeur) {
        this(valeur, new ArbreVide(), new ArbreVide());
    }

    public Noeud(int valeur, Arbre gauche, Arbre droit) {
        this.valeur = valeur;
        this.gauche = gauche;
        this.droit = droit;
    }

    @Override
    public boolean contient(int valeur) {
        if (valeur == this.valeur) {
            return true;
        }
        if (valeur < this.valeur) {
            return gauche.contient(valeur);
        }
        return droit.contient(valeur);
    }

    @Override
    public Arbre inserer(int valeur) {
        if (valeur == this.valeur) {
            return this;
        }
        if (valeur < this.valeur) {
            return new Noeud(this.valeur, gauche.inserer(valeur), droit);
        }
        return new Noeud(this.valeur, gauche, droit.inserer(valeur));
    }

    @Override
    public int taille() {
        return 1 + gauche.taille() + droit.taille();
    }

    @Override
    public int hauteur() {
        return 1 + Math.max(gauche.hauteur(), droit.hauteur());
    }

    @Override
    public void afficherInfixe() {
        gauche.afficherInfixe();
        System.out.print(valeur + " ");
        droit.afficherInfixe();
    }
}