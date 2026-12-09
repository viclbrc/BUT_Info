package modele;

public class Commande {
    private final double montant;
    private final double poids;
    private ModeLivraison modeLivraison;

    public Commande(double montant, double poids) {
        this.montant = montant;
        this.poids = poids;
        this.modeLivraison = ModeLivraison.STANDARD;
        if (montant < 0 || poids < 0) {
            throw new IllegalArgumentException("Le montant et le poids doivent être positifs.");
        }
    }

    public double getMontant() {
        return montant;
    }

    public double getPoids() {
        return poids;
    }

    public ModeLivraison getModeLivraison() {
        return modeLivraison;
    }
}
