public class EtatNouvelle extends Etat {
    public EtatNouvelle() {
        super("Nouvelle");
    }

    @Override
    public void traiterCommande(Commande commande) {
        // Logique spécifique pour l'état "Nouvelle"
        System.out.println("Traitement de la commande dans l'état Nouvelle.");
        // Transition vers l'état suivant si nécessaire
        commande.setEtat(new EtatEnCours());
    }
}