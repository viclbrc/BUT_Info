package BUT2.dev.qualité_dev.td1;

public class CalculateurLivraisonV0 {
    public double calculerFrais(String typeLivraison, double poids, double distance,
            double montantPanier) {
        if (typeLivraison.equals("standard")) {
            return 4.90 + 0.05 * distance;
        } else if (typeLivraison.equals("express")) {
            double frais = 9.90 + 0.15 * distance;
            if (poids > 5)
                frais += 2.0;
            return frais;
        } else if (typeLivraison.equals("gratuite")) {
            return 0.0;
        } else {
            throw new IllegalArgumentException("Type de livraison inconnu");
        }
    }
}