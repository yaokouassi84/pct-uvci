package ci.pct.donnees;

public class TypeRessource {
	 
    private Integer idTypRess;
    private String libelle;
 
    public TypeRessource() {}
 
    public TypeRessource(Integer idTypRess, String libelle) {
        this.idTypRess = idTypRess;
        this.libelle = libelle;
    }
 
    public Integer getIdTypRess() { return idTypRess; }
    public void setIdTypRess(Integer idTypRess) { this.idTypRess = idTypRess; }
 
    public String getLibelle() { return libelle; }
    public void setLibelle(String libelle) { this.libelle = libelle; }
 
    @Override
    public String toString() {
        return "TypeRessource [idTypRess=" + idTypRess + ", libelle=" + libelle + "]";
    }
}
 