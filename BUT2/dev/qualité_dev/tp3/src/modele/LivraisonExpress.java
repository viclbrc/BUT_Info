package modele;

public class LivraisonExpress implements StrategieLivraison {
    @Override
    public double calculerFrais(Commande commande) {
        return 8 + (commande.getPoids() * 0.8);
    }

    @Override
    public String getNom() {
        return "EXPRESS";
    }
}