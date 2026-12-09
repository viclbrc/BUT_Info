package vue;

import modele.Commande;
import modele.ModeLivraison;

public class VueLivraison {
    private final Commande commande;

    public VueLivraison(Commande commande) {
        this.commande = commande;
    }

    public void afficherLivraison(ModeLivraison mode, double fraisLivraison) {
        System.out.println("=== CALCUL DES FRAIS DE LIVRAISON ===");
        System.out.println("Montant de la commande : " + commande.getMontant() + " EUR");
        System.out.println("Poids du colis : " + commande.getPoids() + " kg");
        System.out.println("Mode de livraison : " + mode);
        System.out.println("Frais de livraison : " + fraisLivraison + " EUR");
        System.out.println("Montant total : " + (commande.getMontant() + fraisLivraison) + " EUR");
    }
}
