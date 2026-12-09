package modele;

public class LivraisonGratuite implements StrategieLivraison {
    @Override
    public double calculerFrais(Commande commande) {
        if (commande.getMontant() >= 50) {
            return 0;
        } else {
            return 4 + (commande.getPoids() * 0.5);
        }
    }

    @Override
    public String getNom() {
        return "GRATUITE";
    }
}
