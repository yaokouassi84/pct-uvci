package ci.pct.donnees;

public class Filiere {
	 
    private Integer idFiliere;
    private String libelleFiliere;
 
    public Filiere() {}
 
    public Filiere(Integer idFiliere, String libelleFiliere) {
        this.idFiliere = idFiliere;
        this.libelleFiliere = libelleFiliere;
    }
 
    public Integer getIdFiliere() { return idFiliere; }
    public void setIdFiliere(Integer idFiliere) { this.idFiliere = idFiliere; }
 
    public String getLibelleFiliere() { return libelleFiliere; }
    public void setLibelleFiliere(String libelleFiliere) { this.libelleFiliere = libelleFiliere; }
 
    @Override
    public String toString() {
        return "Filiere [idFiliere=" + idFiliere + ", libelleFiliere=" + libelleFiliere + "]";
    }
}
 
