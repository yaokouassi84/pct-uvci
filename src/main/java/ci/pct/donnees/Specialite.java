package ci.pct.donnees;

public class Specialite {
	 
    private Integer idSpec;
    private String libelleSpecialite;
    private Filiere filiere; // ✅ Corrigé : une spécialité appartient à une filière
 
    public Specialite() {}
 
    public Specialite(Integer idSpec, String libelleSpecialite, Filiere filiere) {
        this.idSpec = idSpec;
        this.libelleSpecialite = libelleSpecialite;
        this.filiere = filiere;
    }
 
    public Integer getIdSpec() { return idSpec; }
    public void setIdSpec(Integer idSpec) { this.idSpec = idSpec; }
 
    public String getLibelleSpecialite() { return libelleSpecialite; }
    public void setLibelleSpecialite(String libelleSpecialite) { this.libelleSpecialite = libelleSpecialite; }
 
    public Filiere getFiliere() { return filiere; }
    public void setFiliere(Filiere filiere) { this.filiere = filiere; }
 
    @Override
    public String toString() {
        return "Specialite [idSpec=" + idSpec + ", libelleSpecialite=" + libelleSpecialite
                + ", filiere=" + filiere + "]";
    }
}