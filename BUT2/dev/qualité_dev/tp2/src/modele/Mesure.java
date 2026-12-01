package modele;

import java.time.LocalDateTime;

public record Mesure(double temperature, double humidite, LocalDateTime date) {
        
}
