package ci.pct.donnees;

import java.time.LocalDate;

import ci.pct.enums.TypeActivite;

public class Activite {
	 
    private Integer idAct;
    private LocalDate dateAct;
    private double vHor;
    private Enseignant enseignant;
    private TypeActivite typeActivite;
    private AnneeAcademique anneeAcademique;
 
    public Activite() {}
 
    public Activite(Integer idAct, LocalDate dateAct, double vHor,
                    Enseignant enseignant, TypeActivite typeActivite, AnneeAcademique anneeAcademique) {
        this.idAct = idAct;
        this.dateAct = dateAct;
        this.vHor = vHor;
        this.enseignant = enseignant;
        this.typeActivite = typeActivite;
        this.anneeAcademique = anneeAcademique;
    }
 
    public Integer getIdAct() { return idAct; }
    public void setIdAct(Integer idAct) { this.idAct = idAct; }
 
    public LocalDate getDateAct() { return dateAct; }
    public void setDateAct(LocalDate dateAct) { this.dateAct = dateAct; }
 
    public double getVHor() { return vHor; }
    public void setVHor(double vHor) { this.vHor = vHor; }
 
    public Enseignant getEnseignant() { return enseignant; }
    public void setEnseignant(Enseignant enseignant) { this.enseignant = enseignant; }
 
    public TypeActivite getTypeActivite() { return typeActivite; }
    public void setTypeActivite(TypeActivite typeActivite) { this.typeActivite = typeActivite; }
 
    public AnneeAcademique getAnneeAcademique() { return anneeAcademique; }
    public void setAnneeAcademique(AnneeAcademique anneeAcademique) { this.anneeAcademique = anneeAcademique; }
 
    @Override
    public String toString() {
        return "Activite [idAct=" + idAct + ", dateAct=" + dateAct + ", vHor=" + vHor + "]";
    }
}
 
