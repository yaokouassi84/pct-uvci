package ci.pct.respo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Utilisateur;
import ci.pct.enums.Role;

public class RespoDao {

    // ==================== LISTER TOUS LES RESPONSABLES ====================
    public List<Utilisateur> listerResponsables() {
        List<Utilisateur> responsables = new ArrayList<>();
        String sql = "SELECT * FROM utilisateur WHERE role = 'RESPONSABLE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                u.setMotdepasse(rs.getString("motdepasse"));
                u.setDescription(rs.getString("description"));
                u.setRole(Role.valueOf(rs.getString("role")));
                responsables.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return responsables;
    }
    
    // ==================== RECHERCHER PAR NOM ET PRENOM ====================
    public List<Utilisateur> rechercherResponsables(String nom, String prenom) {
        List<Utilisateur> responsables = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM utilisateur WHERE role = 'RESPONSABLE'");
        List<Object> params = new ArrayList<>();
        
        if (nom != null && !nom.trim().isEmpty()) {
            sql.append(" AND nom LIKE ?");
            params.add("%" + nom + "%");
        }
        
        if (prenom != null && !prenom.trim().isEmpty()) {
            sql.append(" AND prenom LIKE ?");
            params.add("%" + prenom + "%");
        }
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                u.setMotdepasse(rs.getString("motdepasse"));
                u.setDescription(rs.getString("description"));
                u.setRole(Role.valueOf(rs.getString("role")));
                responsables.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return responsables;
    }
    
    // ==================== RÉCUPÉRER UN RESPONSABLE PAR ID ====================
    public Utilisateur getResponsableById(int id) {
        String sql = "SELECT * FROM utilisateur WHERE idUtil = ? AND role = 'RESPONSABLE'";
        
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
                u.setMotdepasse(rs.getString("motdepasse"));
                u.setDescription(rs.getString("description"));
                u.setRole(Role.valueOf(rs.getString("role")));
                return u;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // ==================== MODIFIER UN RESPONSABLE ====================
    public boolean modifierResponsable(int id, String nom, String prenom, String email, String description) {
        String sql = "UPDATE utilisateur SET nom = ?, prenom = ?, email = ?, description = ? WHERE idUtil = ? AND role = 'RESPONSABLE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, nom);
            ps.setString(2, prenom);
            ps.setString(3, email);
            ps.setString(4, description);
            ps.setInt(5, id);
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // ==================== MODIFIER AVEC MOT DE PASSE ====================
    public boolean modifierResponsableAvecMdp(int id, String nom, String prenom, String email, String motdepasse, String description) {
        String sql = "UPDATE utilisateur SET nom = ?, prenom = ?, email = ?, motdepasse = ?, description = ? WHERE idUtil = ? AND role = 'RESPONSABLE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, nom);
            ps.setString(2, prenom);
            ps.setString(3, email);
            ps.setString(4, motdepasse);
            ps.setString(5, description);
            ps.setInt(6, id);
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // ==================== SUPPRIMER UN RESPONSABLE ====================
    public boolean supprimerResponsable(int id) {
        String sql = "DELETE FROM utilisateur WHERE idUtil = ? AND role = 'RESPONSABLE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // ==================== AJOUTER UN RESPONSABLE ====================
    public boolean ajouterResponsable(Utilisateur responsable) {
        String sql = "INSERT INTO utilisateur (nom, prenom, email, motdepasse, description, role) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, responsable.getNom());
            ps.setString(2, responsable.getPrenom());
            ps.setString(3, responsable.getEmail());
            ps.setString(4, responsable.getMotdepasse());
            ps.setString(5, responsable.getDescription());
            ps.setString(6, responsable.getRole().name());
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}