package vue;

import modele.Mesure;
import java.util.List;
import java.time.format.DateTimeFormatter;

public class AfficheurHistorique {
    
    private static final DateTimeFormatter FORMAT = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");

    public void afficher(List<Mesure> mesures) {
        if (mesures.isEmpty()) {
            System.out.println("Aucune mesure enregistrée.");
        } else {
            System.out.println("Historique des mesures :");
            for (Mesure m : mesures) {
                System.out.printf("[%s] Température : %.2f°C - Humidité : %.2f%%%n", m.date().format(FORMAT), m.temperature(), m.humidite());
            }
        }
    }
}
