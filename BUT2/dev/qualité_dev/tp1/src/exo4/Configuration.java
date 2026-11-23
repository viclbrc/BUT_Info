package exo4;

public class Configuration {
    private Configuration() {
        System.out.println("Configuration créée");
    }

    private static class Holder {
        private static final Configuration instance = new Configuration();
    }
    
    public static Configuration getInstance() {
        return Holder.instance;
    }
}