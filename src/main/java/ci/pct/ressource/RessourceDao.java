package ci.pct.ressource;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Ressource;
import ci.pct.donnees.TypeRessource;
import ci.pct.donnees.Sequence;

public class RessourceDao {

    // Lister toutes les ressources
    public List<Ressource> listerRessources() throws SQLException {
        List<Ressource> ressources = new ArrayList<>();
        String sql = "SELECT r.*, t.libelle as typeLibelle, s.titreSequence as sequenceLibelle "
                   + "FROM ressource r "
                   + "LEFT JOIN typeressource t ON r.idTypRess = t.idTypRess "
                   + "LEFT JOIN sequence s ON r.idSeq = s.idSeq "
                   + "ORDER BY r.idRess";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Ressource r = new Ressource();
                r.setIdRess(rs.getInt("idRess"));
                r.setNiveauCompetence(rs.getString("niveauCompetence"));
                
                // Gestion des dates
                if (rs.getDate("dateCreation") != null) {
                    r.setDateCreation(rs.getDate("dateCreation").toLocalDate());
                }
                if (rs.getDate("dateMaj") != null) {
                    r.setDateMaj(rs.getDate("dateMaj").toLocalDate());
                }
                
                // TypeRessource
                TypeRessource type = new TypeRessource();
                type.setIdTypRess(rs.getInt("idTypRess"));
                type.setLibelle(rs.getString("typeLibelle"));
                r.setTypeRessource(type);
                
                // Sequence
                Sequence seq = new Sequence();
                seq.setIdSeq(rs.getInt("idSeq"));
                seq.setTitreSequence(rs.getString("sequenceLibelle"));
                r.setSequence(seq);
                
                ressources.add(r);
            }
        }
        return ressources;
    }
    
    // Trouver une ressource par ID
	/*
	 * public Ressource trouverRessourceParId(int id) throws SQLException { String
	 * sql =
	 * "SELECT r.*, t.libelle as typeLibelle, s.titreSequence as sequenceLibelle " +
	 * "FROM ressource r " +
	 * "LEFT JOIN typeressource t ON r.idTypRess = t.idTypRess " +
	 * "LEFT JOIN sequence s ON r.idSeq = s.idSeq " + "WHERE r.idRess = ?";
	 * 
	 * try (Connection conn = DbConnexion.getConnection(); PreparedStatement ps =
	 * conn.prepareStatement(sql)) {
	 * 
	 * ps.setInt(1, id); ResultSet rs = ps.executeQuery();
	 * 
	 * if (rs.next()) { Ressource r = new Ressource();
	 * r.setIdRess(rs.getInt("idRess"));
	 * r.setNiveauCompetence(rs.getString("niveauCompetence"));
	 * 
	 * if (rs.getDate("dateCreation") != null) {
	 * r.setDateCreation(rs.getDate("dateCreation").toLocalDate()); } if
	 * (rs.getDate("dateMaj") != null) {
	 * r.setDateMaj(rs.getDate("dateMaj").toLocalDate()); }
	 * 
	 * TypeRessource type = new TypeRessource();
	 * type.setIdTypRess(rs.getInt("idTypRess"));
	 * type.setLibelle(rs.getString("typeLibelle")); r.setTypeRessource(type);
	 * 
	 * Sequence seq = new Sequence(); seq.setIdSeq(rs.getInt("idSeq"));
	 * seq.setTitreSequence(rs.getString("sequenceLibelle")); r.setSequence(seq);
	 * 
	 * return r; } } return null; }
	 */
    
    // Ajouter une ressource
    public boolean ajouterRessource(Ressource ressource) throws SQLException {
        String sql = "INSERT INTO ressource (niveauCompetence, dateCreation, dateMaj, idTypRess, idSeq) "
                   + "VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, ressource.getNiveauCompetence());
            ps.setDate(2, java.sql.Date.valueOf(ressource.getDateCreation()));
            ps.setDate(3, ressource.getDateMaj() != null ? java.sql.Date.valueOf(ressource.getDateMaj()) : null);
            ps.setInt(4, ressource.getTypeRessource().getIdTypRess());
            ps.setInt(5, ressource.getSequence().getIdSeq());
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        }
    }
    
    // Modifier une ressource
    public boolean modifierRessource(Ressource ressource) throws SQLException {
        String sql = "UPDATE ressource SET niveauCompetence = ?, dateMaj = ?, idTypRess = ?, idSeq = ? "
                   + "WHERE idRess = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, ressource.getNiveauCompetence());
            ps.setDate(2, java.sql.Date.valueOf(ressource.getDateMaj()));
            ps.setInt(3, ressource.getTypeRessource().getIdTypRess());
            ps.setInt(4, ressource.getSequence().getIdSeq());
            ps.setInt(5, ressource.getIdRess());
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        }
    }
    
    // Supprimer une ressource
    public boolean supprimerRessource(int id) throws SQLException {
        String sql = "DELETE FROM ressource WHERE idRess = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        }
    }
    
    // Compter le nombre de ressources
    public int compterRessources() throws SQLException {
        String sql = "SELECT COUNT(*) FROM ressource";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
    
 // Trouver une ressource par ID avec ses relations
    public Ressource trouverRessourceParId(int id) throws SQLException {
        String sql = "SELECT r.*, t.libelle as typeLibelle, s.titreSequence, s.descriptionSequence "
                   + "FROM ressource r "
                   + "LEFT JOIN typeressource t ON r.idTypRess = t.idTypRess "
                   + "LEFT JOIN sequence s ON r.idSeq = s.idSeq "
                   + "WHERE r.idRess = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Ressource r = new Ressource();
                r.setIdRess(rs.getInt("idRess"));
                r.setNiveauCompetence(rs.getString("niveauCompetence"));
                
                if (rs.getDate("dateCreation") != null) {
                    r.setDateCreation(rs.getDate("dateCreation").toLocalDate());
                }
                if (rs.getDate("dateMaj") != null) {
                    r.setDateMaj(rs.getDate("dateMaj").toLocalDate());
                }
                
                TypeRessource type = new TypeRessource();
                type.setIdTypRess(rs.getInt("idTypRess"));
                type.setLibelle(rs.getString("typeLibelle"));
                r.setTypeRessource(type);
                
                Sequence seq = new Sequence();
                seq.setIdSeq(rs.getInt("idSeq"));
                seq.setTitreSequence(rs.getString("titreSequence"));
                seq.setDescriptionSequence(rs.getString("descriptionSequence"));
                r.setSequence(seq);
                
                return r;
            }
        }
        return null;
    }
}