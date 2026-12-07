public class EtatExpedie extends Etat {
    public EtatExpedie() {
        super("Expédiée");
    }

    @Override
    public void traiterCommande(Commande commande) {
        // Logique spécifique pour l'état "Expédiée"
        System.out.println("Traitement de la commande dans l'état Expédiée.");
        // Transition vers l'état suivant si nécessaire
        // Par exemple, vous pourriez vouloir marquer la commande comme terminée
        // ou effectuer d'autres actions spécifiques à cet état.
    }
}