package ci.pct.depart;

import ci.pct.db.DbConnexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DepartementDao {
    
    // CREATE - Ajouter un département
    public boolean ajouterDepartement(Departement departement) {
        String sql = "INSERT INTO departement (id_dep, nom, description) VALUES (?, ?, ?)";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, departement.getIdDep());
            ps.setString(2, departement.getNom());
            ps.setString(3, departement.getDescription());
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // READ - Lire tous les départements
    public List<Departement> listerDepartements() {
        List<Departement> liste = new ArrayList<>();
        String sql = "SELECT * FROM departement ORDER BY id_dep";
        
        try (Connection conn = DbConnexion.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Departement d = new Departement();
                d.setIdDep(rs.getInt("id_dep"));
                d.setNom(rs.getString("nom"));
                d.setDescription(rs.getString("description"));
                liste.add(d);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return liste;
    }
    
    // READ - Trouver un département par ID
    public Departement trouverDepartementParId(int id) {
        String sql = "SELECT * FROM departement WHERE id_dep = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Departement d = new Departement();
                d.setIdDep(rs.getInt("id_dep"));
                d.setNom(rs.getString("nom"));
                d.setDescription(rs.getString("description"));
                return d;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // UPDATE - Modifier un département
    public boolean modifierDepartement(Departement departement) {
        String sql = "UPDATE departement SET nom = ?, description = ? WHERE id_dep = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, departement.getNom());
            ps.setString(2, departement.getDescription());
            ps.setInt(3, departement.getIdDep());
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // DELETE - Supprimer un département
    public boolean supprimerDepartement(int id) {
        String sql = "DELETE FROM departement WHERE id_dep = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Vérifier si un département existe
    public boolean departementExiste(int id) {
        String sql = "SELECT COUNT(*) FROM departement WHERE id_dep = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    // Rechercher des départements
    public List<Departement> rechercherDepartements(String motCle) {
        List<Departement> liste = new ArrayList<>();
        String sql = "SELECT * FROM departement WHERE nom LIKE ? OR description LIKE ? ORDER BY id_dep";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            String recherche = "%" + (motCle != null ? motCle : "") + "%";
            ps.setString(1, recherche);
            ps.setString(2, recherche);
            
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Departement d = new Departement();
                d.setIdDep(rs.getInt("id_dep"));
                d.setNom(rs.getString("nom"));
                d.setDescription(rs.getString("description"));
                liste.add(d);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return liste;
    }
}