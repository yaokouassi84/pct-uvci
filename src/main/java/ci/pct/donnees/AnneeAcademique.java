package ci.pct.donnees;

import java.time.LocalDate;

public class AnneeAcademique {
    private Integer idAnnee;
    private String libelle;
    private LocalDate dateDebut;
    private LocalDate dateFin;
    private Boolean active;
    
    public AnneeAcademique() {}
    
    // Getters et Setters
    public Integer getIdAnnee() { return idAnnee; }
    public void setIdAnnee(Integer idAnnee) { this.idAnnee = idAnnee; }
    
    public String getLibelle() { return libelle; }
    public void setLibelle(String libelle) { this.libelle = libelle; }
    
    public LocalDate getDateDebut() { return dateDebut; }
    public void setDateDebut(LocalDate dateDebut) { this.dateDebut = dateDebut; }
    
    public LocalDate getDateFin() { return dateFin; }
    public void setDateFin(LocalDate dateFin) { this.dateFin = dateFin; }
    
    public Boolean getActive() { return active; }
    public void setActive(Boolean active) { this.active = active; }
}