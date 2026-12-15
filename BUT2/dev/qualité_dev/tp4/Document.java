package BUT2.dev.qualité_dev.tp4;

public class Document extends ElementComposite {
    public Document(String titre) {
        super(titre);
    }

    @Override
    protected String getType() {
        return "Document";
    }
    
}
