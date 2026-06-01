package ci.pct.cours;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import ci.pct.donnees.Enseignant;
import ci.pct.donnees.Semestre;
import ci.pct.donnees.Sequence;
import ci.pct.donnees.Specialite;

public class Cours {
	 
    private Integer idCrs;
    private BigDecimal nbreHeuresBase;
    private Integer nombreCrct;
    private BigDecimal volumeHoraire;
    private Specialite specialite;   // spécialité contient déjà la filière
    private Semestre semestre;
    private Enseignant enseignant;   // ✅ Corrigé : lien direct vers l'enseignant
    private List<Sequence> sequences = new ArrayList<>(); // ✅ Corrigé : nombreSequence supprimé
 
    public Cours() {}
 
    public Cours(Integer idCrs, BigDecimal nbreHeuresBase, Integer nombreCrct,
                 BigDecimal volumeHoraire, Specialite specialite, Semestre semestre,
                 Enseignant enseignant, List<Sequence> sequences) {
        this.idCrs = idCrs;
        this.nbreHeuresBase = nbreHeuresBase;
        this.nombreCrct = nombreCrct;
        this.volumeHoraire = volumeHoraire;
        this.specialite = specialite;
        this.semestre = semestre;
        this.enseignant = enseignant;
        this.sequences = sequences;
    }
 
    // ✅ Calculé dynamiquement, pas stocké
    public int getNombreSequence() {
        return sequences == null ? 0 : sequences.size();
    }
 
    public Integer getIdCrs() { return idCrs; }
    public void setIdCrs(Integer idCrs) { this.idCrs = idCrs; }
 
    public BigDecimal getNbreHeuresBase() { return nbreHeuresBase; }
    public void setNbreHeuresBase(BigDecimal nbreHeuresBase) { this.nbreHeuresBase = nbreHeuresBase; }
 
    public Integer getNombreCrct() { return nombreCrct; }
    public void setNombreCrct(Integer nombreCrct) { this.nombreCrct = nombreCrct; }
 
    public BigDecimal getVolumeHoraire() { return volumeHoraire; }
    public void setVolumeHoraire(BigDecimal volumeHoraire) { this.volumeHoraire = volumeHoraire; }
 
    public Specialite getSpecialite() { return specialite; }
    public void setSpecialite(Specialite specialite) { this.specialite = specialite; }
 
    public Semestre getSemestre() { return semestre; }
    public void setSemestre(Semestre semestre) { this.semestre = semestre; }
 
    public Enseignant getEnseignant() { return enseignant; }
    public void setEnseignant(Enseignant enseignant) { this.enseignant = enseignant; }
 
    public List<Sequence> getSequences() { return sequences; }
    public void setSequences(List<Sequence> sequences) { this.sequences = sequences; }
 
    @Override
    public String toString() {
        return "Cours [idCrs=" + idCrs + ", nbreHeuresBase=" + nbreHeuresBase
                + ", nombreCrct=" + nombreCrct + ", volumeHoraire=" + volumeHoraire
                + ", specialite=" + specialite + ", semestre=" + semestre
                + ", enseignant=" + enseignant + ", nombreSequence=" + getNombreSequence() + "]";
    }
}