package BUT2.dev.qualité_dev.td2;

public class CommandeNaive {
    private String etat = "NOUVELLE";
    public void payer() {
        if (etat.equals("NOUVELLE")) {
            System.out.println("Paiement accepté");
            etat = "PAYEE";
        } else {
            System.out.println("Action impossible : payer dans l'état " + etat);
        }
    }
    

    public void expedier() {
        if (etat.equals("PAYEE")) {
            System.out.println("Commande expédiée");
            etat = "EXPEDIEE";
        } else {
            System.out.println("Action impossible : expédier dans l'état " + etat);
        }
    }

    public void livrer() {
        if (etat.equals("EXPEDIEE")) {
            System.out.println("Commande livrée");
            etat = "LIVREE";
        } else {
            System.out.println("Action impossible : livrer dans l'état " + etat);
        }
    }

    public void annuler() {
        if (etat.equals("NOUVELLE") || etat.equals("PAYEE")) {
            System.out.println("Commande annulée");
            etat = "ANNULEE";
        } else {
            System.out.println("Action impossible : annuler dans l'état " + etat);
        }
    }
}