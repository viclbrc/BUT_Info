package BUT2.dev.qualité_dev.tp4;

public abstract class DecorateurDocument implements ElementDocument {
    private final ElementDocument element;
    
    public DecorateurDocument(ElementDocument element) {
        this.element = element;
    }

    @Override
    public String afficher(int indentation) {
        StringBuilder prefixe = new StringBuilder();
        for (int i = 0; i < indentation; i++) {
            prefixe.append(" ");
        }

        String affichage = element.afficher(indentation);
        return prefixe + marqueur() + affichage.substring(prefixe.length()) + marqueur();
    }

    @Override
    public int compterMots() {
        return element.compterMots();
    }

    protected abstract String marqueur();
}
