package ci.pct.secretaire;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Utilisateur;
import ci.pct.enums.Role;

public class SecretaireDao {

    // Récupérer la liste des secrétaires
    public List<Utilisateur> listerSecretaires() {
        List<Utilisateur> secretaires = new ArrayList<>();
        String sql = "SELECT * FROM utilisateur WHERE role = 'SECRETAIRE'";
        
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
                secretaires.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return secretaires;
    }
    
    // Récupérer un secrétaire par son ID
    public Utilisateur getSecretaireById(int id) {
        String sql = "SELECT * FROM utilisateur WHERE idUtil = ? AND role = 'SECRETAIRE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                u.setRole(Role.valueOf(rs.getString("role")));
                return u;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Mettre à jour un secrétaire
    public boolean updateSecretaire(int id, String nom, String prenom, String email) {
        String sql = "UPDATE utilisateur SET nom = ?, prenom = ?, email = ? WHERE idUtil = ? AND role = 'SECRETAIRE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, nom);
            ps.setString(2, prenom);
            ps.setString(3, email);
            ps.setInt(4, id);
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Supprimer un secrétaire
    public boolean supprimerSecretaire(int id) {
        String sql = "DELETE FROM utilisateur WHERE idUtil = ? AND role = 'SECRETAIRE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}