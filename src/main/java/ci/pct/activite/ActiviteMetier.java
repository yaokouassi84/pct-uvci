package ci.pct.activite;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Activite;
import ci.pct.donnees.AnneeAcademique;
import ci.pct.donnees.Enseignant;
import ci.pct.enums.Grade;
import ci.pct.enums.TypeActivite;
import ci.pct.enums.Statut;

public class ActiviteMetier {
    
    private Connection connection;
    
    public ActiviteMetier() {
        this.connection = DbConnexion.getConnection();
    }
    
    // ==================== REQUÊTES CRUD ====================
    
    /**
     * 1. AJOUTER une activité
     */
    public boolean ajouterActivite(Activite activite) {
        String sql = "INSERT INTO activite (date_act, v_hor, enseignant_id, type_activite, annee_academique_id) "
                   + "VALUES (?, ?, ?, ?, ?)";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setDate(1, Date.valueOf(activite.getDateAct()));
            pstmt.setDouble(2, activite.getVHor());
            pstmt.setInt(3, activite.getEnseignant().getIdEns());
            pstmt.setString(4, activite.getTypeActivite().name());
            pstmt.setInt(5, activite.getAnneeAcademique().getIdAnnee());
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet generatedKeys = pstmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        activite.setIdAct(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 2. RECHERCHER une activité par ID
     */
    public Activite rechercherParId(int idAct) {
        String sql = "SELECT a.*, e.nom, e.pnom, e.grade, e.statut, "
                   + "aa.libelle, aa.date_debut, aa.date_fin, aa.active "
                   + "FROM activite a "
                   + "LEFT JOIN enseignant e ON a.enseignant_id = e.idEns "
                   + "LEFT JOIN annee_academique aa ON a.annee_academique_id = aa.idAnnee "
                   + "WHERE a.idAct = ?";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, idAct);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return extractActiviteFromResultSet(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * 3. LISTER toutes les activités
     */
    public List<Activite> listerToutesLesActivites() {
        List<Activite> activites = new ArrayList<>();
        String sql = "SELECT a.*, e.nom, e.pnom, e.grade, e.statut, "
                   + "aa.libelle, aa.date_debut, aa.date_fin, aa.active "
                   + "FROM activite a "
                   + "LEFT JOIN enseignant e ON a.enseignant_id = e.idEns "
                   + "LEFT JOIN annee_academique aa ON a.annee_academique_id = aa.idAnnee "
                   + "ORDER BY a.date_act DESC";
        
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                activites.add(extractActiviteFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return activites;
    }
    
    /**
     * 4. LISTER les activités par enseignant
     */
    public List<Activite> listerParEnseignant(int enseignantId) {
        List<Activite> activites = new ArrayList<>();
        String sql = "SELECT a.*, e.nom, e.pnom, e.grade, e.statut, "
                   + "aa.libelle, aa.date_debut, aa.date_fin, aa.active "
                   + "FROM activite a "
                   + "LEFT JOIN enseignant e ON a.enseignant_id = e.idEns "
                   + "LEFT JOIN annee_academique aa ON a.annee_academique_id = aa.idAnnee "
                   + "WHERE a.enseignant_id = ? "
                   + "ORDER BY a.date_act DESC";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, enseignantId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                activites.add(extractActiviteFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return activites;
    }
    
    /**
     * 5. LISTER les activités par type
     */
    public List<Activite> listerParType(TypeActivite type) {
        List<Activite> activites = new ArrayList<>();
        String sql = "SELECT a.*, e.nom, e.pnom, e.grade, e.statut, "
                   + "aa.libelle, aa.date_debut, aa.date_fin, aa.active "
                   + "FROM activite a "
                   + "LEFT JOIN enseignant e ON a.enseignant_id = e.idEns "
                   + "LEFT JOIN annee_academique aa ON a.annee_academique_id = aa.idAnnee "
                   + "WHERE a.type_activite = ? "
                   + "ORDER BY a.date_act DESC";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setString(1, type.name());
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                activites.add(extractActiviteFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return activites;
    }
    
    /**
     * 6. LISTER les activités par année académique
     */
    public List<Activite> listerParAnneeAcademique(int anneeId) {
        List<Activite> activites = new ArrayList<>();
        String sql = "SELECT a.*, e.nom, e.pnom, e.grade, e.statut, "
                   + "aa.libelle, aa.date_debut, aa.date_fin, aa.active "
                   + "FROM activite a "
                   + "LEFT JOIN enseignant e ON a.enseignant_id = e.idEns "
                   + "LEFT JOIN annee_academique aa ON a.annee_academique_id = aa.idAnnee "
                   + "WHERE a.annee_academique_id = ? "
                   + "ORDER BY a.date_act DESC";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, anneeId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                activites.add(extractActiviteFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return activites;
    }
    
    /**
     * 7. LISTER les activités par période
     */
    public List<Activite> listerParPeriode(LocalDate debut, LocalDate fin) {
        List<Activite> activites = new ArrayList<>();
        String sql = "SELECT a.*, e.nom, e.pnom, e.grade, e.statut, "
                   + "aa.libelle, aa.date_debut, aa.date_fin, aa.active "
                   + "FROM activite a "
                   + "LEFT JOIN enseignant e ON a.enseignant_id = e.idEns "
                   + "LEFT JOIN annee_academique aa ON a.annee_academique_id = aa.idAnnee "
                   + "WHERE a.date_act BETWEEN ? AND ? "
                   + "ORDER BY a.date_act DESC";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setDate(1, Date.valueOf(debut));
            pstmt.setDate(2, Date.valueOf(fin));
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                activites.add(extractActiviteFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return activites;
    }
    
    /**
     * 8. RECHERCHE MULTICRITÈRES
     */
    public List<Activite> rechercherMultiCriteres(Integer enseignantId, TypeActivite type, 
                                                   Integer anneeId, LocalDate dateDebut, LocalDate dateFin) {
        List<Activite> activites = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT a.*, e.nom, e.pnom, e.grade, e.statut, "
            + "aa.libelle, aa.date_debut, aa.date_fin, aa.active "
            + "FROM activite a "
            + "LEFT JOIN enseignant e ON a.enseignant_id = e.idEns "
            + "LEFT JOIN annee_academique aa ON a.annee_academique_id = aa.idAnnee "
            + "WHERE 1=1"
        );
        
        List<Object> params = new ArrayList<>();
        
        if (enseignantId != null && enseignantId > 0) {
            sql.append(" AND a.enseignant_id = ?");
            params.add(enseignantId);
        }
        
        if (type != null) {
            sql.append(" AND a.type_activite = ?");
            params.add(type.name());
        }
        
        if (anneeId != null && anneeId > 0) {
            sql.append(" AND a.annee_academique_id = ?");
            params.add(anneeId);
        }
        
        if (dateDebut != null) {
            sql.append(" AND a.date_act >= ?");
            params.add(Date.valueOf(dateDebut));
        }
        
        if (dateFin != null) {
            sql.append(" AND a.date_act <= ?");
            params.add(Date.valueOf(dateFin));
        }
        
        sql.append(" ORDER BY a.date_act DESC");
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                pstmt.setObject(i + 1, params.get(i));
            }
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                activites.add(extractActiviteFromResultSet(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return activites;
    }
    
    /**
     * 9. METTRE À JOUR une activité
     */
    public boolean mettreAJourActivite(Activite activite) {
        String sql = "UPDATE activite SET date_act = ?, v_hor = ?, enseignant_id = ?, "
                   + "type_activite = ?, annee_academique_id = ? WHERE idAct = ?";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setDate(1, Date.valueOf(activite.getDateAct()));
            pstmt.setDouble(2, activite.getVHor());
            pstmt.setInt(3, activite.getEnseignant().getIdEns());
            pstmt.setString(4, activite.getTypeActivite().name());
            pstmt.setInt(5, activite.getAnneeAcademique().getIdAnnee());
            pstmt.setInt(6, activite.getIdAct());
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 10. SUPPRIMER une activité
     */
    public boolean supprimerActivite(int idAct) {
        String sql = "DELETE FROM activite WHERE idAct = ?";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, idAct);
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // ==================== REQUÊTES DE STATISTIQUES ====================
    
    /**
     * 11. COMPTER le nombre total d'activités
     */
    public int compterActivites() {
        String sql = "SELECT COUNT(*) FROM activite";
        
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery(sql);
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * 12. SOMME des heures par enseignant
     */
    public double sommeHeuresParEnseignant(int enseignantId) {
        String sql = "SELECT SUM(v_hor) FROM activite WHERE enseignant_id = ?";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, enseignantId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }
    
    /**
     * 13. STATISTIQUES par type d'activité
     */
    public String getStatistiquesParType() {
        StringBuilder stats = new StringBuilder();
        stats.append("{");
        
        TypeActivite[] types = TypeActivite.values();
        for (int i = 0; i < types.length; i++) {
            TypeActivite type = types[i];
            String sql = "SELECT COUNT(*), COALESCE(SUM(v_hor), 0) FROM activite WHERE type_activite = ?";
            try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
                pstmt.setString(1, type.name());
                ResultSet rs = pstmt.executeQuery();
                if (rs.next()) {
                    stats.append("\"").append(type.name()).append("\":{");
                    stats.append("\"count\":").append(rs.getInt(1)).append(",");
                    stats.append("\"totalHeures\":").append(rs.getDouble(2));
                    stats.append("}");
                    if (i < types.length - 1) {
                        stats.append(",");
                    }
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        stats.append("}");
        return stats.toString();
    }
    
    /**
     * 14. STATISTIQUES par enseignant
     */
    public String getStatistiquesParEnseignant() {
        StringBuilder stats = new StringBuilder();
        String sql = "SELECT e.idEns, e.nom, e.pnom, COUNT(a.idAct) as nbActivites, COALESCE(SUM(a.v_hor), 0) as totalHeures "
                   + "FROM enseignant e "
                   + "LEFT JOIN activite a ON e.idEns = a.enseignant_id "
                   + "GROUP BY e.idEns, e.nom, e.pnom "
                   + "ORDER BY totalHeures DESC";
        
        stats.append("[");
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery(sql);
            boolean first = true;
            while (rs.next()) {
                if (!first) stats.append(",");
                stats.append("{");
                stats.append("\"id\":").append(rs.getInt("idEns")).append(",");
                stats.append("\"nom\":\"").append(escapeJson(rs.getString("nom"))).append("\",");
                stats.append("\"pnom\":\"").append(escapeJson(rs.getString("pnom"))).append("\",");
                stats.append("\"nbActivites\":").append(rs.getInt("nbActivites")).append(",");
                stats.append("\"totalHeures\":").append(rs.getDouble("totalHeures"));
                stats.append("}");
                first = false;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        stats.append("]");
        return stats.toString();
    }
    
    /**
     * 15. SOMME des heures par année académique
     */
    public double sommeHeuresParAnnee(int anneeId) {
        String sql = "SELECT COALESCE(SUM(v_hor), 0) FROM activite WHERE annee_academique_id = ?";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, anneeId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }
    
    /**
     * 16. TOTAL des heures par type d'activité pour un enseignant
     */
    public double getTotalHeuresParType(int enseignantId, TypeActivite type) {
        String sql = "SELECT COALESCE(SUM(v_hor), 0) FROM activite WHERE enseignant_id = ? AND type_activite = ?";
        
        try (PreparedStatement pstmt = connection.prepareStatement(sql)) {
            pstmt.setInt(1, enseignantId);
            pstmt.setString(2, type.name());
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }
    
    // ==================== MÉTHODES UTILITAIRES ====================
    
    /**
     * Extrait un objet Activite à partir d'un ResultSet
     */
    private Activite extractActiviteFromResultSet(ResultSet rs) throws SQLException {
        Activite activite = new Activite();
        activite.setIdAct(rs.getInt("idAct"));
        
        Date dateAct = rs.getDate("date_act");
        if (dateAct != null) {
            activite.setDateAct(dateAct.toLocalDate());
        }
        activite.setVHor(rs.getDouble("v_hor"));
        
        // Enseignant
        Enseignant enseignant = new Enseignant();
        enseignant.setIdEns(rs.getInt("enseignant_id"));
        enseignant.setNom(rs.getString("nom"));
        enseignant.setPnom(rs.getString("pnom"));
        
        String gradeStr = rs.getString("grade");
        if (gradeStr != null && !gradeStr.isEmpty()) {
            try {
                enseignant.setGrade(Grade.valueOf(gradeStr));
            } catch (IllegalArgumentException e) {
                System.err.println("Grade non reconnu: " + gradeStr);
            }
        }
        
        String statutStr = rs.getString("statut");
        if (statutStr != null && !statutStr.isEmpty()) {
            try {
                enseignant.setStatut(Statut.valueOf(statutStr));
            } catch (IllegalArgumentException e) {
                System.err.println("Statut non reconnu: " + statutStr);
            }
        }
        activite.setEnseignant(enseignant);
        
        // Type d'activité
        String typeStr = rs.getString("type_activite");
        if (typeStr != null && !typeStr.isEmpty()) {
            try {
                activite.setTypeActivite(TypeActivite.valueOf(typeStr));
            } catch (IllegalArgumentException e) {
                System.err.println("Type d'activité non reconnu: " + typeStr);
            }
        }
        
        // Année académique (avec gestion des nulls)
        AnneeAcademique annee = new AnneeAcademique();
        annee.setIdAnnee(rs.getInt("annee_academique_id"));
        
        String libelle = rs.getString("libelle");
        if (libelle != null) {
            annee.setLibelle(libelle);
        }
        
        Date dateDebut = rs.getDate("date_debut");
        if (dateDebut != null) {
            annee.setDateDebut(dateDebut.toLocalDate());
        }
        
        Date dateFin = rs.getDate("date_fin");
        if (dateFin != null) {
            annee.setDateFin(dateFin.toLocalDate());
        }
        
        Boolean active = rs.getObject("active", Boolean.class);
        if (active != null) {
            annee.setActive(active);
        }
        
        activite.setAnneeAcademique(annee);
        
        return activite;
    }
    
    /**
     * Échapper les caractères spéciaux pour JSON
     */
    private String escapeJson(String str) {
        if (str == null) return "";
        return str.replace("\\", "\\\\")
                  .replace("\"", "\\\"")
                  .replace("\n", "\\n")
                  .replace("\r", "\\r")
                  .replace("\t", "\\t");
    }
    
    /**
     * Fermer la connexion
     */
    public void fermerConnexion() {
        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}