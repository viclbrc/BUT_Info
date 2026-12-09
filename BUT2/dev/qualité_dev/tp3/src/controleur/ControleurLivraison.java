package controleur;

import modele.ModeLivraison;
import modele.ModeleLivraison;
import vue.VueLivraison;

public class ControleurLivraison {
    private final ModeleLivraison modele;
    private final VueLivraison vue;

    public ControleurLivraison(ModeleLivraison modele, VueLivraison vue) {
        this.modele = modele;
        this.vue = vue;
    }

    public void calculerEtAfficher(ModeLivraison mode) {
        double fraisLivraison = modele.calculerFrais(mode);
        vue.afficherLivraison(mode, fraisLivraison);
    }
}
