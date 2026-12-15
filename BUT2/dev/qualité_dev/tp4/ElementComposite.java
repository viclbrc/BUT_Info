package BUT2.dev.qualité_dev.tp4;

import java.util.ArrayList;
import java.util.List;

public abstract class ElementComposite implements ElementDocument {
    private final List<ElementDocument> elements;
    private final String titre;

    protected ElementComposite(String titre) {
        this.titre = titre;
        this.elements = new ArrayList<>();
    }

    public void ajouter(ElementDocument element) {
        elements.add(element);
    }

    @Override
    public String afficher(int indentation) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < indentation; i++) {
            sb.append(" ");
        }
        sb.append(getType());
        if (titre != null && !titre.isEmpty()) {
            sb.append(" : ").append(titre);
        }
        for (ElementDocument element : elements) {
            sb.append("\n").append(element.afficher(indentation + 1));
        }
        return sb.toString();
    }

    @Override
    public int compterMots() {
        int totalMots = 0;
        for (ElementDocument element : elements) {
            totalMots += element.compterMots();
        }
        return totalMots;
    }

    protected abstract String getType();
}
