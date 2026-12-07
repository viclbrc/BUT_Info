public class EtatPayee extends Etat {
    public EtatPayee() {
        super("Payée");
    }

    @Override
    public void traiterCommande(Commande commande) {
        // Logique spécifique pour l'état "Payée"
        System.out.println("Traitement de la commande dans l'état Payée.");
        // Transition vers l'état suivant si nécessaire
        // Par exemple, vous pourriez vouloir marquer la commande comme terminée
        // ou effectuer d'autres actions spécifiques à cet état.
    }
}