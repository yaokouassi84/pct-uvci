package ci.pct.seme;

import ci.pct.donnees.Semestre;
import ci.pct.db.DbConnexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SemestreDao {
    
    // CREATE - Ajouter un semestre
    public boolean ajouterSemestre(Semestre semestre) {
        // ✅ CORRECT : id_sem (avec underscore)
        String sql = "INSERT INTO semestre (id_sem, libelle_semestre) VALUES (?, ?)";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, semestre.getIdSem());
            pstmt.setString(2, semestre.getLibelleSemestre());
            
            int rowsAffected = pstmt.executeUpdate();
            System.out.println("Lignes affectées : " + rowsAffected);
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.out.println("Erreur lors de l'ajout du semestre ❌");
            e.printStackTrace();
            return false;
        }
    }
    
    // READ - Lire tous les semestres
    public List<Semestre> listerSemestres() {
        List<Semestre> semestres = new ArrayList<>();
        // ✅ CORRECT : id_sem
        String sql = "SELECT * FROM semestre ORDER BY id_sem";
        
        try (Connection conn = DbConnexion.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Semestre semestre = new Semestre();
                // ✅ CORRECT : id_sem
                semestre.setIdSem(rs.getInt("id_sem"));
                semestre.setLibelleSemestre(rs.getString("libelle_semestre"));
                semestres.add(semestre);
            }
            
        } catch (SQLException e) {
            System.out.println("Erreur lors de la lecture des semestres ❌");
            e.printStackTrace();
        }
        
        return semestres;
    }
    
    // READ - Lire un semestre par ID
    public Semestre trouverSemestreParId(int id) {
        // ✅ CORRECT : id_sem
        String sql = "SELECT * FROM semestre WHERE id_sem = ?";
        Semestre semestre = null;
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                semestre = new Semestre();
                // ✅ CORRECT : id_sem
                semestre.setIdSem(rs.getInt("id_sem"));
                semestre.setLibelleSemestre(rs.getString("libelle_semestre"));
            }
            
        } catch (SQLException e) {
            System.out.println("Erreur lors de la recherche du semestre ❌");
            e.printStackTrace();
        }
        
        return semestre;
    }
    
    // UPDATE - Modifier un semestre
    public boolean modifierSemestre(Semestre semestre) {
        // ✅ CORRECT : id_sem
        String sql = "UPDATE semestre SET libelle_semestre = ? WHERE id_sem = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, semestre.getLibelleSemestre());
            pstmt.setInt(2, semestre.getIdSem());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.out.println("Erreur lors de la modification du semestre ❌");
            e.printStackTrace();
            return false;
        }
    }
    
    // DELETE - Supprimer un semestre
    public boolean supprimerSemestre(int id) {
        // ✅ CORRECT : id_sem
        String sql = "DELETE FROM semestre WHERE id_sem = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.out.println("Erreur lors de la suppression du semestre ❌");
            e.printStackTrace();
            return false;
        }
    }
    
    // Vérifier si un semestre existe
    public boolean semestreExiste(int id) {
        // ✅ CORRECT : id_sem
        String sql = "SELECT COUNT(*) FROM semestre WHERE id_sem = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            System.out.println("Erreur lors de la vérification ❌");
            e.printStackTrace();
        }
        
        return false;
    }
}