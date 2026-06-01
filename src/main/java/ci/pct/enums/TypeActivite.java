package ci.pct.enums;

public enum TypeActivite {
    COURS_MAGISTRAL("Cours Magistral", 1.5),
    TD("Travaux Dirigés", 1.0),
    TP("Travaux Pratiques", 1.0),
    EXAMEN("Examen/Surveillance", 1.0),
    REUNION("Réunion pédagogique", 1.0),
    RECHERCHE("Activité de recherche", 1.5),
    STAGE("Encadrement de stage", 1.0),
    AUTRE("Autre activité", 1.0);
    
    private String libelle;
    private double coefficient;
    
    TypeActivite(String libelle, double coefficient) {
        this.libelle = libelle;
        this.coefficient = coefficient;
    }
    
    public String getLibelle() { return libelle; }
    public double getCoefficient() { return coefficient; }
}
