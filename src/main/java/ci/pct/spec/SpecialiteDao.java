package ci.pct.spec;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Filiere;
import ci.pct.donnees.Specialite;

public class SpecialiteDao {

    private DbConnexion db;

    public SpecialiteDao() {
        db = new DbConnexion();
    }

    // AJOUTER
    public void ajouterSpecialite(Specialite s) {

        String sql =
        "INSERT INTO specialite(libelleSpecialite,idFiliere) VALUES(?,?)";

        try {

            Connection conn =
                    db.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1,
                    s.getLibelleSpecialite());

            ps.setInt(2,
                    s.getFiliere().getIdFiliere());

            ps.executeUpdate();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // MODIFIER
    public void updateSpecialite(Specialite s) {

        String sql =
        "UPDATE specialite SET libelleSpecialite=?, idFiliere=? WHERE idSpec=?";

        try {

            Connection conn =
                    db.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1,
                    s.getLibelleSpecialite());

            ps.setInt(2,
                    s.getFiliere().getIdFiliere());

            ps.setInt(3,
                    s.getIdSpec());

            ps.executeUpdate();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // SUPPRIMER
    public void supprimerSpecialite(int id) {

        String sql =
        "DELETE FROM specialite WHERE idSpec=?";

        try {

            Connection conn =
                    db.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // RECHERCHE ID
    public Specialite findById(int id) {

        Specialite s = null;

        String sql =
        "SELECT * FROM specialite WHERE idSpec=?";

        try {

            Connection conn =
                    db.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs =
                    ps.executeQuery();

            if(rs.next()) {

                s = new Specialite();

                s.setIdSpec(
                        rs.getInt("idSpec"));

                s.setLibelleSpecialite(
                        rs.getString("libelleSpecialite"));

                Filiere f =
                        new Filiere();

                f.setIdFiliere(
                        rs.getInt("idFiliere"));

                s.setFiliere(f);
            }

            rs.close();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }

        return s;
    }

    // LISTE
    public List<Specialite> listeSpecialite() {

        List<Specialite> liste =
                new ArrayList<>();

        String sql =
        "SELECT * FROM specialite";

        try {

            Connection conn =
                    db.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                Specialite s =
                        new Specialite();

                s.setIdSpec(
                        rs.getInt("idSpec"));

                s.setLibelleSpecialite(
                        rs.getString("libelleSpecialite"));

                Filiere f =
                        new Filiere();

                f.setIdFiliere(
                        rs.getInt("idFiliere"));

                s.setFiliere(f);

                liste.add(s);
            }

            rs.close();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }

        return liste;
    }
}
