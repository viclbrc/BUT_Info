import controleur.ControleurLivraison;
import modele.Commande;
import modele.ModeLivraison;
import modele.ModeleLivraison;
import vue.VueLivraison;

public class Application {
    public static void main(String[] args) {
        Commande commande = new Commande(42.0, 3.0);
        ModeleLivraison modele = new ModeleLivraison(commande);
        VueLivraison vue = new VueLivraison(commande);
        ControleurLivraison controleur = new ControleurLivraison(modele, vue);

        for (ModeLivraison mode : ModeLivraison.values()) {
            controleur.calculerEtAfficher(mode);
        }
    }
}
