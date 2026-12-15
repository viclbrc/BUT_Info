package BUT2.dev.qualité_dev.tp4;

public class Texte implements ElementDocument {
    private String contenu;

    public Texte(String contenu) {
        this.contenu = contenu;
    }

    @Override
    public String afficher(int indentation) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < indentation; i++) {
            sb.append(" ");
        }
        sb.append(contenu);
        return sb.toString();
    }

    @Override
    public int compterMots() {
        if (contenu == null || contenu.isEmpty()) {
            return 0;
        }
        String[] mots = contenu.trim().split("\\s+");
        return mots.length;
    }
    
}
