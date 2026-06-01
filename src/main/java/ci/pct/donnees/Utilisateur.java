package ci.pct.donnees;

import ci.pct.enums.Role;

public class Utilisateur {

    private Integer idUtil;

    private String nom;
    private String prenom;
    private String email;
    private String motdepasse;
    private String confirmmotdepasse;    
    private Role role;
    private String description;
    
    public Utilisateur() {

    }

    

    public Utilisateur(Integer idUtil, String nom, String prenom, String email, String motdepasse,
			String confirmmotdepasse, String description, Role role) {
		super();
		this.idUtil = idUtil;
		this.nom = nom;
		this.prenom = prenom;
		this.email = email;
		this.motdepasse = motdepasse;
		this.confirmmotdepasse = confirmmotdepasse;
		this.description = description;
		this.role = role;
	}



	// ===== ID =====

    public Integer getIdUtil() {
        return idUtil;
    }

    public void setIdUtil(Integer idUtil) {
        this.idUtil = idUtil;
    }

    // ===== NOM =====

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    // ===== PRENOM =====

    public String getPrenom() {
        return prenom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    // ===== EMAIL =====

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    // ===== MOT DE PASSE =====

    public String getMotdepasse() {
        return motdepasse;
    }

    public void setMotdepasse(String motdepasse) {
        this.motdepasse = motdepasse;
    }

    // ===== DESCRIPTION =====

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    // ===== ROLE =====

    public Role getRole() {
        return role;
    }

    public void setRole(Role role) {
        this.role = role;
    }

    @Override
    public String toString() {

        return "Utilisateur [idUtil="
                + idUtil
                + ", nom="
                + nom
                + ", prenom="
                + prenom
                + ", email="
                + email
                + ", role="
                + role
                + "]";
    }

    
	public String getConfirmmotdepasse() {
		return confirmmotdepasse;
	}



	public void setConfirmmotdepasse(String confirmmotdepasse) {
		this.confirmmotdepasse = confirmmotdepasse;
	}



	public void setLogin(String string) {
		// TODO Auto-generated method stub
		
	}

	public void setMdp(String string) {
		// TODO Auto-generated method stub
		
	}
}