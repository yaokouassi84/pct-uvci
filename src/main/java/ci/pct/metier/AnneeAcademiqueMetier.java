package ci.pct.metier;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.AnneeAcademique;

public class AnneeAcademiqueMetier {
    
    private Connection connection;
    
    public AnneeAcademiqueMetier() {
        this.connection = DbConnexion.getConnection();
    }
    
    public boolean ajouterAnnee(AnneeAcademique annee) {
        String sql = "INSERT INTO annee_academique (libelle, date_debut, date_fin, active) VALUES (?, ?, ?, ?)";
        try (PreparedStatement pstmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setString(1, annee.getLibelle());
            pstmt.setDate(2, Date.valueOf(annee.getDateDebut()));
            pstmt.setDate(3, Date.valueOf(annee.getDateFin()));
            pstmt.setBoolean(4, annee.getActive());
            
            int affectedRows = pstmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) annee.setIdAnnee(rs.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public List<AnneeAcademique> listerToutesAnnees() {
        List<AnneeAcademique> annees = new ArrayList<>();
        String sql = "SELECT * FROM annee_academique ORDER BY date_debut DESC";
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery(sql);
            while (rs.next()) {
                AnneeAcademique annee = new AnneeAcademique();
                annee.setIdAnnee(rs.getInt("idAnnee"));
                annee.setLibelle(rs.getString("libelle"));
                annee.setDateDebut(rs.getDate("date_debut").toLocalDate());
                annee.setDateFin(rs.getDate("date_fin").toLocalDate());
                annee.setActive(rs.getBoolean("active"));
                annees.add(annee);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return annees;
    }
    
    public AnneeAcademique getAnneeActive() {
        String sql = "SELECT * FROM annee_academique WHERE active = true LIMIT 1";
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery(sql);
            if (rs.next()) {
                AnneeAcademique annee = new AnneeAcademique();
                annee.setIdAnnee(rs.getInt("idAnnee"));
                annee.setLibelle(rs.getString("libelle"));
                annee.setDateDebut(rs.getDate("date_debut").toLocalDate());
                annee.setDateFin(rs.getDate("date_fin").toLocalDate());
                annee.setActive(rs.getBoolean("active"));
                return annee;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

	public void fermerConnexion() {
		// TODO Auto-generated method stub
		
	}
}