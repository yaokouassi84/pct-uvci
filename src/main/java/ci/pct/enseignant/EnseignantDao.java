package ci.pct.enseignant;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.depart.Departement;
import ci.pct.donnees.Enseignant;
import ci.pct.donnees.Utilisateur;
import ci.pct.enums.Grade;
import ci.pct.enums.Role;
import ci.pct.enums.Statut;

public class EnseignantDao {

    // Ajouter un enseignant
    public boolean ajouterEnseignant(Enseignant ens, String emailUtilisateur, String libelleDepartement) throws SQLException {
        
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DbConnexion.getConnection();
            
            // 1. Récupérer l'ID de l'utilisateur par son email
            int idUtil = getUtilisateurIdByEmail(conn, emailUtilisateur);
            if (idUtil == -1) {
                System.err.println("❌ Utilisateur non trouvé avec l'email: " + emailUtilisateur);
                System.err.println("   Emails disponibles dans la base:");
                afficherTousLesEmails(conn);
                return false;
            }
            
            // 2. Récupérer l'ID du département
            int idDep = getDepartementIdByLibelle(conn, libelleDepartement);
            if (idDep == -1) {
                System.err.println("❌ Département non trouvé: " + libelleDepartement);
                return false;
            }
            
            // 3. Insérer l'enseignant
            String sql = "INSERT INTO enseignant(nom, pnom, tel, txHoraire, grade, statut, idUtil, idDep) "
                       + "VALUES(?, ?, ?, ?, ?, ?, ?, ?)";
            
            ps = conn.prepareStatement(sql);
            ps.setString(1, ens.getNom());
            ps.setString(2, ens.getPnom());
            ps.setString(3, ens.getTel());
            ps.setDouble(4, ens.getTxHoraire());
            ps.setString(5, ens.getGrade().name());
            ps.setString(6, ens.getStatut().name());
            ps.setInt(7, idUtil);
            ps.setInt(8, idDep);
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } finally {
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        }
    }

    // Méthode pour afficher tous les emails (debug)
    private void afficherTousLesEmails(Connection conn) throws SQLException {
        String sql = "SELECT email FROM utilisateur";
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                System.err.println("   - " + rs.getString("email"));
            }
        }
    }
    
    // Récupérer ID utilisateur par email
    private int getUtilisateurIdByEmail(Connection conn, String email) throws SQLException {
        String sql = "SELECT idUtil FROM utilisateur WHERE email = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("idUtil");
            }
        }
        return -1;
    }
    
    // Récupérer ID département par libellé
    private int getDepartementIdByLibelle(Connection conn, String libelle) throws SQLException {
        String sql = "SELECT id_dep FROM departement WHERE nom = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, libelle);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("id_dep");
            }
        }
        return -1;
    }
    
    // Méthode utilitaire pour convertir un grade en toute sécurité
    private Grade safeGradeValueOf(String gradeStr) {
        if (gradeStr == null) return null;
        try {
            return Grade.valueOf(gradeStr);
        } catch (IllegalArgumentException e) {
            System.err.println("⚠️ Grade inconnu dans la base: '" + gradeStr + "'");
            return null;
        }
    }
    
    // Méthode utilitaire pour convertir un statut en toute sécurité
    private Statut safeStatutValueOf(String statutStr) {
        if (statutStr == null) return null;
        try {
            return Statut.valueOf(statutStr);
        } catch (IllegalArgumentException e) {
            System.err.println("⚠️ Statut inconnu dans la base: '" + statutStr + "'");
            return null;
        }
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
    // RECHERCHER ENSEIGNANT PAR ID (avec infos complètes)
    public Enseignant trouverEnseignantParId(int id) throws SQLException {
        String sql = "SELECT e.*, u.nom as userNom, u.prenom as userPrenom, u.email, "
                   + "d.nom as deptNom, d.description as deptDesc "
                   + "FROM enseignant e "
                   + "LEFT JOIN utilisateur u ON e.idUtil = u.idUtil "
                   + "LEFT JOIN departement d ON e.idDep = d.id_dep "
                   + "WHERE e.idEns = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Enseignant ens = new Enseignant();
                ens.setIdEns(rs.getInt("idEns"));
                ens.setNom(rs.getString("nom"));
                ens.setPnom(rs.getString("pnom"));
                ens.setTel(rs.getString("tel"));
                ens.setTxHoraire(rs.getDouble("txHoraire"));
                
                // Grade avec sécurité
                String gradeStr = rs.getString("grade");
                ens.setGrade(safeGradeValueOf(gradeStr));
                
                // Statut avec sécurité
                String statutStr = rs.getString("statut");
                ens.setStatut(safeStatutValueOf(statutStr));
                
                // Utilisateur associé
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("userNom"));
                u.setPrenom(rs.getString("userPrenom"));
                u.setEmail(rs.getString("email"));
                ens.setUtilisateur(u);
                
                // Département associé
                Departement d = new Departement();
                int idDep = rs.getInt("idDep");
                d.setIdDep(idDep);
                d.setNom(rs.getString("deptNom"));
                d.setDescription(rs.getString("deptDesc"));
                ens.setDepartement(d);
                
                return ens;
            }
        }
        
        return null;
    }
    
    // MODIFIER ENSEIGNANT (sans département)
    public boolean modifierEnseignant(Enseignant ens) throws SQLException {
        String sql = "UPDATE enseignant SET nom=?, pnom=?, tel=?, txHoraire=?, grade=?, statut=? WHERE idEns=?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, ens.getNom());
            ps.setString(2, ens.getPnom());
            ps.setString(3, ens.getTel());
            ps.setDouble(4, ens.getTxHoraire());
            ps.setString(5, ens.getGrade() != null ? ens.getGrade().name() : null);
            ps.setString(6, ens.getStatut() != null ? ens.getStatut().name() : null);
            ps.setInt(7, ens.getIdEns());
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        }
    }
    
    // SUPPRIMER ENSEIGNANT
    public boolean supprimerEnseignant(int id) throws SQLException {
        String sql = "DELETE FROM enseignant WHERE idEns=?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        }
    }
    
    // RECHERCHER ENSEIGNANTS PAR DEPARTEMENT
    public List<Enseignant> listerEnseignantsParDepartement(String libelleDepartement) throws SQLException {
        List<Enseignant> liste = new ArrayList<>();
        
        String sql = "SELECT e.*, u.nom as userNom, u.prenom as userPrenom, u.email "
                   + "FROM enseignant e "
                   + "LEFT JOIN utilisateur u ON e.idUtil = u.idUtil "
                   + "LEFT JOIN departement d ON e.idDep = d.id_dep "
                   + "WHERE d.nom = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, libelleDepartement);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Enseignant ens = new Enseignant();
                ens.setIdEns(rs.getInt("idEns"));
                ens.setNom(rs.getString("nom"));
                ens.setPnom(rs.getString("pnom"));
                ens.setTel(rs.getString("tel"));
                ens.setTxHoraire(rs.getDouble("txHoraire"));
                
                // Grade avec sécurité
                ens.setGrade(safeGradeValueOf(rs.getString("grade")));
                
                // Statut avec sécurité
                ens.setStatut(safeStatutValueOf(rs.getString("statut")));
                
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("userNom"));
                u.setPrenom(rs.getString("userPrenom"));
                u.setEmail(rs.getString("email"));
                ens.setUtilisateur(u);
                
                liste.add(ens);
            }
        }
        
        return liste;
    }
    
    // VÉRIFIER SI UN ENSEIGNANT EXISTE
    public boolean enseignantExiste(int id) throws SQLException {
        String sql = "SELECT COUNT(*) FROM enseignant WHERE idEns = ?";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        }
        
        return false;
    }
    
    // MODIFIER ENSEIGNANT AVEC DEPARTEMENT
    public boolean modifierEnseignantAvecDepartement(Enseignant ens, String libelleDepartement) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        
        try {
            conn = DbConnexion.getConnection();
            
            // Récupérer l'ID du département
            int idDep = getDepartementIdByLibelle(conn, libelleDepartement);
            if (idDep == -1) {
                System.err.println("❌ Département non trouvé: " + libelleDepartement);
                return false;
            }
            
            String sql = "UPDATE enseignant SET nom=?, pnom=?, tel=?, txHoraire=?, grade=?, statut=?, idDep=? WHERE idEns=?";
            ps = conn.prepareStatement(sql);
            
            ps.setString(1, ens.getNom());
            ps.setString(2, ens.getPnom());
            ps.setString(3, ens.getTel());
            ps.setDouble(4, ens.getTxHoraire());
            ps.setString(5, ens.getGrade() != null ? ens.getGrade().name() : null);
            ps.setString(6, ens.getStatut() != null ? ens.getStatut().name() : null);
            ps.setInt(7, idDep);
            ps.setInt(8, ens.getIdEns());
            
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
            
        } finally {
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        }
    }
    
    // Lister tous les utilisateurs (pour le menu déroulant)
    public List<Utilisateur> listerUtilisateurs() throws SQLException {
        List<Utilisateur> utilisateurs = new ArrayList<>();
        String sql = "SELECT idUtil, nom, prenom, email FROM utilisateur ORDER BY nom";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                utilisateurs.add(u);
            }
        }
        return utilisateurs;
    }
    
    // Lister tous les départements (pour le menu déroulant)
    public List<Departement> listerDepartements() throws SQLException {
        List<Departement> departements = new ArrayList<>();
        String sql = "SELECT id_dep, nom, description FROM departement ORDER BY nom";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Departement d = new Departement();
                d.setIdDep(rs.getInt("id_dep"));
                d.setNom(rs.getString("nom"));
                d.setDescription(rs.getString("description"));
                departements.add(d);
            }
        }
        return departements;
    }
    
    // Compter le nombre total d'enseignants
    public int compterEnseignants() throws SQLException {
        String sql = "SELECT COUNT(*) FROM enseignant";
        try (Connection conn = DbConnexion.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
}