package BUT2.dev.qualité_dev.tp4;

public class TexteEnGras extends DecorateurDocument {
    public TexteEnGras(ElementDocument element) {
        super(element);
    }

    @Override
    protected String marqueur() {
        return "**";
    }
}
