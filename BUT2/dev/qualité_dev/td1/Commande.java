package BUT2.dev.qualité_dev.td1;

public class Commande {
    private String typeLivraison;
    private double poids;
    private double distance;
    private double montantPanier;
    private CalculateurLivraison c;

    public Commande(String typeLivraison, double poids, double distance, double montantPanier) {
        this.typeLivraison = typeLivraison;
        this.poids = poids;
        this.distance = distance;
        this.montantPanier = montantPanier;
    }   

    public String getTypeLivraison() {
        return typeLivraison;
    }

    public double getPoids() {
        return poids;
    }

    public double getDistance() {
        return distance;
    }

    public double getMontantPanier() {
        return montantPanier;
    }

    public String toString() {
        return "Commande{" +
                "typeLivraison='" + typeLivraison + '\'' +
                ", poids=" + poids +
                ", distance=" + distance +
                ", montantPanier=" + montantPanier +
                '}';
    }

    
}
