package exo2;

public class Configuration {
    private static Configuration instance;

    private Configuration() {
        System.out.println("Configuration créée");
    }

    public static Configuration getInstance() {
        if (instance == null) {
            instance = new Configuration();
        }
        return instance;
    }
}