package ci.pct.donnees;

import ci.pct.depart.Departement;
import ci.pct.enums.Grade;
import ci.pct.enums.Statut;

public class Enseignant {
	 
    private Integer idEns;
    private String nom;
    private String pnom;
    private String tel;
    private Double txHoraire;
    private Grade grade;
    private Statut statut;
    private Departement departement;
    private Utilisateur utilisateur;
 
    public Enseignant() {}
 
    public Enseignant(Integer idEns, String nom, String pnom, String tel, Double txHoraire,
                      Grade grade, Statut statut, Departement departement, Utilisateur utilisateur) {
        this.idEns = idEns;
        this.nom = nom;
        this.pnom = pnom;
        this.tel = tel;
        this.txHoraire = txHoraire;
        this.grade = grade;
        this.statut = statut;
        this.departement = departement;
        this.utilisateur = utilisateur;
    }
 
    public Integer getIdEns() { return idEns; }
    public void setIdEns(Integer idEns) { this.idEns = idEns; }
 
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
 
    public String getPnom() { return pnom; }
    public void setPnom(String pnom) { this.pnom = pnom; }
 
    public String getTel() { return tel; }
    public void setTel(String tel) { this.tel = tel; }
 
    public Double getTxHoraire() { return txHoraire; }
    public void setTxHoraire(Double txHoraire) { this.txHoraire = txHoraire; }
 
    public Grade getGrade() { return grade; }
    public void setGrade(Grade grade) { this.grade = grade; }
 
    public Statut getStatut() { return statut; }
    public void setStatut(Statut statut) { this.statut = statut; }
 
    public Departement getDepartement() { return departement; }
    public void setDepartement(Departement departement) { this.departement = departement; }
 
    public Utilisateur getUtilisateur() { return utilisateur; }
    public void setUtilisateur(Utilisateur utilisateur) { this.utilisateur = utilisateur; }
 
    @Override
    public String toString() {
        return "Enseignant [idEns=" + idEns + ", nom=" + nom + ", pnom=" + pnom
                + ", tel=" + tel + ", txHoraire=" + txHoraire + ", grade=" + grade
                + ", statut=" + statut + ", departement=" + departement
                + ", utilisateur=" + utilisateur + "]";
    }
}