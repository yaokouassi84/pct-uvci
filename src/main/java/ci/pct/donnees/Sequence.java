package ci.pct.donnees;

import java.util.ArrayList;
import java.util.List;

public class Sequence {
	 
    private Integer idSeq;
    private String titreSequence;
    private String descriptionSequence;
    private Cours cours;
    private List<Ressource> ressources = new ArrayList<>();
 
    public Sequence() {}
 
    public Sequence(Integer idSeq, String titreSequence, String descriptionSequence,
                    Cours cours, List<Ressource> ressources) {
        this.idSeq = idSeq;
        this.titreSequence = titreSequence;
        this.descriptionSequence = descriptionSequence;
        this.cours = cours;
        this.ressources = ressources;
    }
 
    public Integer getIdSeq() { return idSeq; }
    public void setIdSeq(Integer idSeq) { this.idSeq = idSeq; }
 
    public String getTitreSequence() { return titreSequence; }
    public void setTitreSequence(String titreSequence) { this.titreSequence = titreSequence; }
 
    public String getDescriptionSequence() { return descriptionSequence; }
    public void setDescriptionSequence(String descriptionSequence) { this.descriptionSequence = descriptionSequence; }
 
    public Cours getCours() { return cours; }
    public void setCours(Cours cours) { this.cours = cours; }
 
    public List<Ressource> getRessources() { return ressources; }
    public void setRessources(List<Ressource> ressources) { this.ressources = ressources; }
 
    @Override
    public String toString() {
        return "Sequence [idSeq=" + idSeq + ", titreSequence=" + titreSequence
                + ", descriptionSequence=" + descriptionSequence + "]";
    }

    public String getLibelle() {
        return this.titreSequence;
    }
}