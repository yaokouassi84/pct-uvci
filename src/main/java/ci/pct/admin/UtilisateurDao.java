package ci.pct.admin;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Utilisateur;
import ci.pct.enums.Role;

public class UtilisateurDao {

	public boolean ajouterUser(Utilisateur user) {

	    String sql =
	    "INSERT INTO utilisateur(nom,prenom,email,motdepasse,role,description) VALUES(?,?,?,?,?,?)";

	    try {

	        Connection conn = DbConnexion.getConnection();
	        PreparedStatement ps = conn.prepareStatement(sql);

	        ps.setString(1, user.getNom());
	        ps.setString(2, user.getPrenom());
	        ps.setString(3, user.getEmail());
	        ps.setString(4, user.getMotdepasse());
	        ps.setString(5, user.getRole().name());
	        ps.setString(6, user.getDescription());

	        ps.executeUpdate();
	        ps.close();

	        return true;

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return false;
	}
    // SECRETAIRE -> role enseignant
    public void secretaireAjouterUser(
            Utilisateur u) {

        String sql =
        "INSERT INTO utilisateur(nom,prenom,email,motdepasse,role,description) VALUES(?,?,?,?,?,?)";

        try {

            Connection conn =
                    DbConnexion.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1,
                    u.getNom());

            ps.setString(2,
                    u.getPrenom());

            ps.setString(3,
                    u.getEmail());

            ps.setString(4,
                    u.getMotdepasse());

            ps.setString(5,
                    "ENSEIGNANT");

            ps.setString(6,
                    u.getDescription());

            ps.executeUpdate();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // RESPONSABLE -> enseignant ou secretaire
    public void responsableAjouterUser(
            Utilisateur u) {

        String sql =
        "INSERT INTO utilisateur(nom,prenom,email,motdepasse,role,description) VALUES(?,?,?,?,?,?)";

        try {

            Connection conn =
                    DbConnexion.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1,
                    u.getNom());

            ps.setString(2,
                    u.getPrenom());

            ps.setString(3,
                    u.getEmail());

            ps.setString(4,
                    u.getMotdepasse());

            ps.setString(5,
                    u.getRole().name());

            ps.setString(6,
                    u.getDescription());

            ps.executeUpdate();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // SUPPRIMER
    public void supprimerUser(int id) {

        String sql =
        "DELETE FROM utilisateur WHERE idUser=?";

        try {

            Connection conn =
                    DbConnexion.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // RECHERCHE ADMIN
    public List<Utilisateur>
    rechercheAdminUser() {

        List<Utilisateur> liste =
                new ArrayList<>();

        String sql =
        "SELECT nom,prenom,email,role FROM utilisateur WHERE role='ADMIN'";

        try {

            Connection conn =
                    DbConnexion.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                Utilisateur u =
                        new Utilisateur();

                u.setNom(
                        rs.getString("nom"));

                u.setPrenom(
                        rs.getString("prenom"));

                u.setEmail(
                        rs.getString("email"));

                liste.add(u);
            }

            rs.close();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }

        return liste;
    }

    // RECHERCHE SECRETAIRE
    public List<Utilisateur>
    rechercheSecretaireUser() {

        List<Utilisateur> liste =
                new ArrayList<>();

        String sql =
        "SELECT nom,prenom,email,role FROM utilisateur WHERE role='SECRETAIRE'";

        try {

            Connection conn =
                    DbConnexion.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                Utilisateur u =
                        new Utilisateur();

                u.setNom(
                        rs.getString("nom"));

                u.setPrenom(
                        rs.getString("prenom"));

                u.setEmail(
                        rs.getString("email"));

                liste.add(u);
            }

            rs.close();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }

        return liste;
    }
 // VERIFIER EMAIL
    public boolean emailExiste(String email) {

        String sql =
        "SELECT email FROM utilisateur WHERE email=?";

        try {

            Connection conn =
                    DbConnexion.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1, email);

            ResultSet rs =
                    ps.executeQuery();

            boolean existe =
                    rs.next();

            rs.close();
            ps.close();

            return existe;

        } catch(Exception e) {

            e.printStackTrace();
        }

        return false;
    }
    
    public Utilisateur login(String email, String motdepasse) {

        String sql =
        "SELECT * FROM utilisateur WHERE email=? AND motdepasse=?";

        try {

            Connection conn = DbConnexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, motdepasse);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                Utilisateur u = new Utilisateur();

                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                u.setRole(ci.pct.enums.Role.valueOf(rs.getString("role")));

                return u;
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return null;
    }
    
    public Utilisateur trouverUtilisateurParId(int id) {
        String sql = "SELECT * FROM utilisateur WHERE idUtil = ?";
        
        try {
            Connection conn = DbConnexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                u.setDescription(rs.getString("description"));
                u.setRole(ci.pct.enums.Role.valueOf(rs.getString("role")));
                return u;
            }
            
            rs.close();
            ps.close();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return null;
    }

    // Modifier utilisateur
    public boolean modifierUtilisateur(Utilisateur user) {
        String sql = "UPDATE utilisateur SET nom=?, prenom=?, email=?, description=?, role=? WHERE idUtil=?";
        
        try {
            Connection conn = DbConnexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            
            ps.setString(1, user.getNom());
            ps.setString(2, user.getPrenom());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getDescription());
            ps.setString(5, user.getRole().name());
            ps.setInt(6, user.getIdUtil());
            
            int rowsAffected = ps.executeUpdate();
            ps.close();
            
            return rowsAffected > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }

    // Mettre à jour mot de passe
    public boolean mettreAJourMotDePasse(int id, String nouveauMotDePasse) {
        String sql = "UPDATE utilisateur SET motdepasse=? WHERE idUtil=?";
        
        try {
            Connection conn = DbConnexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            
            ps.setString(1, nouveauMotDePasse);
            ps.setInt(2, id);
            
            int rowsAffected = ps.executeUpdate();
            ps.close();
            
            return rowsAffected > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }

    // Rechercher utilisateurs
    public List<Utilisateur> rechercherUtilisateurs(String motCle) {
        List<Utilisateur> liste = new ArrayList<>();
        String sql = "SELECT * FROM utilisateur WHERE nom LIKE ? OR prenom LIKE ? OR email LIKE ?";
        
        try {
            Connection conn = DbConnexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            String recherche = "%" + (motCle != null ? motCle : "") + "%";
            
            ps.setString(1, recherche);
            ps.setString(2, recherche);
            ps.setString(3, recherche);
            
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                u.setDescription(rs.getString("description"));
                u.setRole(ci.pct.enums.Role.valueOf(rs.getString("role")));
                liste.add(u);
            }
            
            rs.close();
            ps.close();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return liste;
    }

    // Lister tous les utilisateurs
    public List<Utilisateur> listerTousUtilisateurs() {
        List<Utilisateur> liste = new ArrayList<>();
        String sql = "SELECT * FROM utilisateur ORDER BY idUtil";
        
        try {
            Connection conn = DbConnexion.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                u.setDescription(rs.getString("description"));
                u.setRole(ci.pct.enums.Role.valueOf(rs.getString("role")));
                liste.add(u);
            }
            
            rs.close();
            ps.close();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return liste;
    }
    
 // LISTER TOUS LES UTILISATEURS QUI ONT LE RÔLE ENSEIGNANT
    public List<Utilisateur> listerEnseignantsComplets() throws SQLException {
        List<Utilisateur> liste = new ArrayList<>();
        
        String sql = "SELECT idUtil, nom, prenom, email, role, description "
                   + "FROM utilisateur "
                   + "WHERE role = 'ENSEIGNANT' "
                   + "ORDER BY nom ASC";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                u.setRole(Role.valueOf(rs.getString("role")));
                u.setDescription(rs.getString("description"));
                liste.add(u);
            }
        }
        
        return liste;
    }
}