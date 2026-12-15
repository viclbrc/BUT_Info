package BUT2.dev.qualité_dev.tp4;

public class TexteEnItalique extends DecorateurDocument {
    public TexteEnItalique(ElementDocument element) {
        super(element);
    }

    @Override
    protected String marqueur() {
        return "_";
    }
}
