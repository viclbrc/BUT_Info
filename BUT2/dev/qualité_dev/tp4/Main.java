package BUT2.dev.qualité_dev.tp4;

public class Main {
    public static void main(String[] args) {
        ElementDocument texteFormate = new TexteEnGras(
                new TexteEnItalique(new Texte("Bonjour")));
        System.out.println(texteFormate.afficher(0));

        Texte introduction = new Texte(
                "Les patrons de conception proposent des solutions réutilisables.");
        Texte debutMaintenance = new Texte("Ils facilitent la ");
        ElementDocument maintenanceEnGras = new TexteEnGras(new Texte("maintenance"));
        Texte finMaintenance = new Texte(" des logiciels.");
        Texte compositePartie1 = new Texte(
                "Composite permet de traiter uniformément des objets simples");
        Texte compositePartie2 = new Texte("et des objets composés.");
        Texte principePartie1 = new Texte(
                "Les éléments sont organisés sous forme d'arbre.");
        Texte principePartie2 = new Texte(
                "Un composite peut contenir d'autres composites.");
        Texte conclusion = new Texte(
                "Ce patron facilite la manipulation des structures récursives.");

        Paragraphe paragrapheIntroduction = new Paragraphe();
        paragrapheIntroduction.ajouter(introduction);
        paragrapheIntroduction.ajouter(debutMaintenance);
        paragrapheIntroduction.ajouter(maintenanceEnGras);
        paragrapheIntroduction.ajouter(finMaintenance);

        Paragraphe paragrapheComposite = new Paragraphe();
        paragrapheComposite.ajouter(compositePartie1);
        paragrapheComposite.ajouter(compositePartie2);

        Paragraphe paragraphePrincipe = new Paragraphe();
        paragraphePrincipe.ajouter(principePartie1);
        paragraphePrincipe.ajouter(principePartie2);

        Paragraphe paragrapheConclusion = new Paragraphe();
        paragrapheConclusion.ajouter(conclusion);

        Section sectionIntroduction = new Section("Introduction");
        sectionIntroduction.ajouter(paragrapheIntroduction);

        Section sectionComposite = new Section("Le patron Composite");
        sectionComposite.ajouter(paragrapheComposite);

        Section sousSectionPrincipe = new Section("Principe");
        sousSectionPrincipe.ajouter(paragraphePrincipe);
        sectionComposite.ajouter(sousSectionPrincipe);

        Section sectionConclusion = new Section("Conclusion");
        sectionConclusion.ajouter(paragrapheConclusion);

        Document document = new Document("Les patrons de conception");
        document.ajouter(sectionIntroduction);
        document.ajouter(sectionComposite);
        document.ajouter(sectionConclusion);

        System.out.println(document.afficher(0));
        System.out.println("Nombre de mots : " + document.compterMots());
    }
}
