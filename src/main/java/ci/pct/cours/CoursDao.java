package ci.pct.cours;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Cours;
import ci.pct.donnees.Enseignant;
import ci.pct.donnees.Semestre;
import ci.pct.donnees.Specialite;

public class CoursDao {

    private DbConnexion db;

    public CoursDao() {
        db = new DbConnexion();
    }

    // AJOUTER
    public void ajouterCours(Cours cours) throws SQLException {

        String sql = "INSERT INTO cours(nbreHeuresBase, nombreCrct, volumeHoraire, idSpec, idSem, idEns) VALUES(?,?,?,?,?,?)";

        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setBigDecimal(1, cours.getNbreHeuresBase());
        ps.setInt(2, cours.getNombreCrct());
        ps.setBigDecimal(3, cours.getVolumeHoraire());
        ps.setInt(4, cours.getSpecialite().getIdSpec());
        ps.setInt(5, cours.getSemestre().getIdSem());
        ps.setInt(6, cours.getEnseignant().getIdEns());

        ps.executeUpdate();
        ps.close();
    }

    // SUPPRIMER
    public void supprimerCours(int idCours) throws SQLException {

        String sql = "DELETE FROM cours WHERE idCrs=?";

        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setInt(1, idCours);

        ps.executeUpdate();
        ps.close();
    }

    // MODIFIER
    public void modifierCours(Cours cours) throws SQLException {

        String sql = "UPDATE cours SET nbreHeuresBase=?, nombreCrct=?, volumeHoraire=?, idSpec=?, idSem=?, idEns=? WHERE idCrs=?";

        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setBigDecimal(1, cours.getNbreHeuresBase());
        ps.setInt(2, cours.getNombreCrct());
        ps.setBigDecimal(3, cours.getVolumeHoraire());
        ps.setInt(4, cours.getSpecialite().getIdSpec());
        ps.setInt(5, cours.getSemestre().getIdSem());
        ps.setInt(6, cours.getEnseignant().getIdEns());
        ps.setInt(7, cours.getIdCrs());

        ps.executeUpdate();
        ps.close();
    }

    // RECHERCHE PAR ID
    public Cours findById(int idCours) throws SQLException {

        String sql = "SELECT * FROM cours WHERE idCrs=?";

        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setInt(1, idCours);

        ResultSet rs = ps.executeQuery();

        Cours cours = null;

        if (rs.next()) {

            cours = new Cours();

            cours.setIdCrs(rs.getInt("idCrs"));
            cours.setNbreHeuresBase(rs.getBigDecimal("nbreHeuresBase"));
            cours.setNombreCrct(rs.getInt("nombreCrct"));
            cours.setVolumeHoraire(rs.getBigDecimal("volumeHoraire"));

            Specialite spec = new Specialite();
            spec.setIdSpec(rs.getInt("idSpec"));
            cours.setSpecialite(spec);

            Semestre sem = new Semestre();
            sem.setIdSem(rs.getInt("idSem"));
            cours.setSemestre(sem);

            Enseignant ens = new Enseignant();
            ens.setIdEns(rs.getInt("idEns"));
            cours.setEnseignant(ens);
        }

        rs.close();
        ps.close();

        return cours;
    }

    // LISTE
    public List<Cours> listeCours() throws SQLException {

        List<Cours> liste = new ArrayList<>();

        String sql = "SELECT * FROM cours";

        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            Cours cours = new Cours();

            cours.setIdCrs(rs.getInt("idCrs"));
            cours.setNbreHeuresBase(rs.getBigDecimal("nbreHeuresBase"));
            cours.setNombreCrct(rs.getInt("nombreCrct"));
            cours.setVolumeHoraire(rs.getBigDecimal("volumeHoraire"));

            Specialite spec = new Specialite();
            spec.setIdSpec(rs.getInt("idSpec"));
            cours.setSpecialite(spec);

            Semestre sem = new Semestre();
            sem.setIdSem(rs.getInt("idSem"));
            cours.setSemestre(sem);

            Enseignant ens = new Enseignant();
            ens.setIdEns(rs.getInt("idEns"));
            cours.setEnseignant(ens);

            liste.add(cours);
        }

        rs.close();
        ps.close();

        return liste;
    }
}