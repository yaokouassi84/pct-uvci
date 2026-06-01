package ci.pct.depart;

public class Departement {
    private Integer idDep;
    private String nom;
    private String description;
    
    // Constructeurs, getters et setters
    public Departement() {}
    
    public Integer getIdDep() { return idDep; }
    public void setIdDep(Integer idDep) { this.idDep = idDep; }
    
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}