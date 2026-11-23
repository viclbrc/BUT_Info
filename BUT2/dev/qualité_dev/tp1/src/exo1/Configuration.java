package exo1;

public class Configuration {
    private static final Configuration instance = new Configuration();

    private Configuration() {
        System.out.println("Configuration créée");
    }

    public static Configuration getInstance() {
        return instance;
    }
}