package modele;

public interface StrategieLivraison {
    double calculerFrais(Commande commande);
    String getNom();
}