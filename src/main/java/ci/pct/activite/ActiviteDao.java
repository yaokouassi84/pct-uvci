package ci.pct.activite;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Activite;
import ci.pct.donnees.AnneeAcademique;
import ci.pct.donnees.Enseignant;
import ci.pct.enums.TypeActivite;

public class ActiviteDao {

    private DbConnexion db;

    public ActiviteDao() {
        db = new DbConnexion();
    }

    // AJOUTER
    public void ajouterActivite(Activite act) throws Exception {

        String sql =
        "INSERT INTO activite(dateAct, vHor, idEns, typeActivite, idAnnee) VALUES(?,?,?,?,?)";

        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setDate(1,
                java.sql.Date.valueOf(
                        act.getDateAct()));

        ps.setDouble(2,
                act.getVHor());

        ps.setInt(3,
                act.getEnseignant().getIdEns());

        ps.setString(4,
                act.getTypeActivite().name());

        ps.setInt(5,
                act.getAnneeAcademique().getIdAnnee());

        ps.executeUpdate();
        ps.close();
    }

    // SUPPRIMER
    public void supprimerActivite(int idAct) throws Exception {

        String sql =
        "DELETE FROM activite WHERE idAct=?";

        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setInt(1, idAct);

        ps.executeUpdate();
        ps.close();
    }

    // MODIFIER
    public void modifierActivite(Activite act) throws Exception {

        String sql =
        "UPDATE activite SET dateAct=?, vHor=?, idEns=?, typeActivite=?, idAnnee=? WHERE idAct=?";

        Connection conn = db.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setDate(1,
                java.sql.Date.valueOf(
                        act.getDateAct()));

        ps.setDouble(2,
                act.getVHor());

        ps.setInt(3,
                act.getEnseignant().getIdEns());

        ps.setString(4,
                act.getTypeActivite().name());

        ps.setInt(5,
                act.getAnneeAcademique().getIdAnnee());

        ps.setInt(6,
                act.getIdAct());

        ps.executeUpdate();
        ps.close();
    }

    // LISTE
    public List<Activite> listeActivite() throws Exception {

        List<Activite> liste =
                new ArrayList<>();

        String sql =
        "SELECT * FROM activite";

        Connection conn = db.getConnection();
        PreparedStatement ps =
                conn.prepareStatement(sql);

        ResultSet rs =
                ps.executeQuery();

        while(rs.next()) {

            Activite act =
                    new Activite();

            act.setIdAct(
                    rs.getInt("idAct"));

            act.setDateAct(
                    rs.getDate("dateAct")
                    .toLocalDate());

            act.setVHor(
                    rs.getDouble("vHor"));

            Enseignant ens =
                    new Enseignant();
            ens.setIdEns(
                    rs.getInt("idEns"));
            act.setEnseignant(ens);

            act.setTypeActivite(
                    TypeActivite.valueOf(
                            rs.getString(
                                    "typeActivite")));

            AnneeAcademique aa =
                    new AnneeAcademique();
            aa.setIdAnnee(
                    rs.getInt("idAnnee"));
            act.setAnneeAcademique(aa);

            liste.add(act);
        }

        rs.close();
        ps.close();

        return liste;
    }

    // LISTE AVEC JOINTURES
    public List<Activite> listeActTypAct()
            throws Exception {

        List<Activite> liste =
                new ArrayList<>();

        String sql =
        "SELECT a.idAct, a.dateAct, a.vHor, " +
        "e.nom, e.pnom, " +
        "a.typeActivite, " +
        "aa.libelle " +
        "FROM activite a " +
        "LEFT JOIN enseignant e " +
        "ON a.idEns = e.idEns " +
        "LEFT JOIN anneeacademique aa " +
        "ON a.idAnnee = aa.idAnnee";

        Connection conn =
                db.getConnection();

        PreparedStatement ps =
                conn.prepareStatement(sql);

        ResultSet rs =
                ps.executeQuery();

        while(rs.next()) {

            Activite act =
                    new Activite();

            act.setIdAct(
                    rs.getInt("idAct"));

            act.setDateAct(
                    rs.getDate("dateAct")
                    .toLocalDate());

            act.setVHor(
                    rs.getDouble("vHor"));

            Enseignant ens =
                    new Enseignant();

            ens.setNom(
                    rs.getString("nom"));

            ens.setPnom(
                    rs.getString("pnom"));

            act.setEnseignant(
                    ens);

            act.setTypeActivite(
                    TypeActivite.valueOf(
                            rs.getString(
                                    "typeActivite")));

            AnneeAcademique aa =
                    new AnneeAcademique();

            aa.setLibelle(
                    rs.getString(
                            "libelle"));

            act.setAnneeAcademique(
                    aa);

            liste.add(act);
        }

        rs.close();
        ps.close();

        return liste;
    }
    public List<Enseignant> listeEnseignants()
            throws Exception {

        List<Enseignant> liste =
                new ArrayList<>();

        String sql =
                "SELECT idEns, nom, pnom FROM enseignant";

        Connection conn =
                db.getConnection();

        PreparedStatement ps =
                conn.prepareStatement(sql);

        ResultSet rs =
                ps.executeQuery();

        while(rs.next()) {

            Enseignant e =
                    new Enseignant();

            e.setIdEns(
                    rs.getInt("idEns"));

            e.setNom(
                    rs.getString("nom"));

            e.setPnom(
                    rs.getString("pnom"));

            liste.add(e);
        }

        rs.close();
        ps.close();

        return liste;
    }
    
    public List<AnneeAcademique> listeAnnees()
            throws Exception {

        List<AnneeAcademique> liste =
                new ArrayList<>();

        String sql =
                "SELECT idAnnee, libelle FROM anneeacademique";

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

            liste.add(aa);
        }

        rs.close();
        ps.close();

        return liste;
    }
}