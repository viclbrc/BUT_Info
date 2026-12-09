package modele;

public class LivraisonStandard implements StrategieLivraison {
    @Override
    public double calculerFrais(Commande commande) {
        return 4 + (commande.getPoids() * 0.5);
    }

    @Override
    public String getNom() {
        return "STANDARD";
    }
}