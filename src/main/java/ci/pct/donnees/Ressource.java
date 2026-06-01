package ci.pct.donnees;

import java.time.LocalDate;

public class Ressource {
	 
    private Integer idRess;
    private String niveauCompetence;
    private LocalDate dateCreation;
    private LocalDate dateMaj;
    private Sequence sequence;
    private TypeRessource typeRessource;
    // ✅ Corrigé : lien Activite supprimé (une ressource appartient à une séquence,
    //    pas directement à une activité d'enseignant)
 
    public Ressource() {}
 
    public Ressource(Integer idRess, String niveauCompetence, LocalDate dateCreation, LocalDate dateMaj,
                     Sequence sequence, TypeRessource typeRessource) {
        this.idRess = idRess;
        this.niveauCompetence = niveauCompetence;
        this.dateCreation = dateCreation;
        this.dateMaj = dateMaj;
        this.sequence = sequence;
        this.typeRessource = typeRessource;
    }
 
    public Integer getIdRess() { return idRess; }
    public void setIdRess(Integer idRess) { this.idRess = idRess; }
 
    public String getNiveauCompetence() { return niveauCompetence; }
    public void setNiveauCompetence(String niveauCompetence) { this.niveauCompetence = niveauCompetence; }
 
    public LocalDate getDateCreation() { return dateCreation; }
    public void setDateCreation(LocalDate dateCreation) { this.dateCreation = dateCreation; }
 
    public LocalDate getDateMaj() { return dateMaj; }
    public void setDateMaj(LocalDate dateMaj) { this.dateMaj = dateMaj; }
 
    public Sequence getSequence() { return sequence; }
    public void setSequence(Sequence sequence) { this.sequence = sequence; }
 
    public TypeRessource getTypeRessource() { return typeRessource; }
    public void setTypeRessource(TypeRessource typeRessource) { this.typeRessource = typeRessource; }
 
    @Override
    public String toString() {
        return "Ressource [idRess=" + idRess + ", niveauCompetence=" + niveauCompetence
                + ", dateCreation=" + dateCreation + ", dateMaj=" + dateMaj
                + ", typeRessource=" + typeRessource + "]";
    }
}