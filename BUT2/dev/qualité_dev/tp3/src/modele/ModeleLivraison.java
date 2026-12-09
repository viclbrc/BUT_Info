package modele;

public class ModeleLivraison {
    private Commande commande;
    StrategieLivraison strategie = null;

    public ModeleLivraison(Commande commande) {
        this.commande = commande;
    }

    public void setStrategie(StrategieLivraison strategie) {
        this.strategie = strategie;
    }

    public double calculerFrais(ModeLivraison mode) {
        if (strategie == null) {
            throw new IllegalStateException("Aucune stratégie de livraison sélectionnée.");
        }
        return strategie.calculerFrais(commande);
    }
}
