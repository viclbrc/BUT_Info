package BUT2.dev.qualité_dev.tp4;

public class Section extends ElementComposite {
    public Section(String titre) {
        super(titre);
    }

    @Override
    protected String getType() {
        return "Section";
    }
    
}
