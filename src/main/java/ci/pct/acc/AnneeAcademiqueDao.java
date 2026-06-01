package ci.pct.acc;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.AnneeAcademique;

public class AnneeAcademiqueDao {

    private DbConnexion db;

    public AnneeAcademiqueDao() {
        db = new DbConnexion();
    }

    // LISTE DES ANNEES
    public List<AnneeAcademique> listeAnnee()
            throws Exception {

        List<AnneeAcademique> liste =
                new ArrayList<>();

        String sql =
        "SELECT idAnnee, libelle, dateDebut, dateFin, active " +
        "FROM anneeacademique";

        Connection conn =
                db.getConnection();

        PreparedStatement ps =
                conn.prepareStatement(sql);

        ResultSet rs =
                ps.executeQuery();

        while(rs.next()) {

            AnneeAcademique aa =
                    new AnneeAcademique();

            aa.setIdAnnee(
                    rs.getInt("idAnnee"));

            aa.setLibelle(
                    rs.getString("libelle"));

            aa.setDateDebut(
                    rs.getDate("dateDebut")
                    .toLocalDate());

            aa.setDateFin(
                    rs.getDate("dateFin")
                    .toLocalDate());

            aa.setActive(
                    rs.getBoolean("active"));

            liste.add(aa);
        }

        rs.close();
        ps.close();

        return liste;
    }
}