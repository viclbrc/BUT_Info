package arbre;

public class Application {

    public static void main(String[] args) {
        Arbre arbre = new ArbreVide();

        int[] valeurs = {8, 3, 10, 1, 6, 14, 4, 7, 13};

        for (int valeur : valeurs) {
            arbre = arbre.inserer(valeur);
        }

        System.out.print("Parcours infixe : ");
        arbre.afficherInfixe();
        System.out.println();

        System.out.println("Taille : " + arbre.taille());
        System.out.println("Hauteur : " + arbre.hauteur());

        System.out.println("Contient 6 : " + arbre.contient(6));
        System.out.println("Contient 12 : " + arbre.contient(12));
    }
}