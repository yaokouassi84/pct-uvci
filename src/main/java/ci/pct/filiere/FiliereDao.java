package ci.pct.filiere;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Filiere;

public class FiliereDao {

    private DbConnexion db;

    public FiliereDao() {
        db = new DbConnexion();
    }

    // AJOUTER
    public void ajouterFiliere(Filiere f) {

        String sql =
        "INSERT INTO filiere(libelleFiliere) VALUES(?)";

        try {

            Connection conn =
                    db.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1,
                    f.getLibelleFiliere());

            ps.executeUpdate();

            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // MODIFIER
    public void updateFiliere(Filiere f) {

        String sql =
        "UPDATE filiere SET libelleFiliere=? WHERE idFiliere=?";

        try {

            Connection conn =
                    db.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1,
                    f.getLibelleFiliere());

            ps.setInt(2,
                    f.getIdFiliere());

            ps.executeUpdate();

            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // SUPPRIMER
    public void supprimerFiliere(int id) {

        String sql =
        "DELETE FROM filiere WHERE idFiliere=?";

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

    // LISTE
    public List<Filiere> listeFiliere() {

        List<Filiere> liste =
                new ArrayList<>();

        String sql =
        "SELECT * FROM filiere";

        try {

            Connection conn =
                    db.getConnection();

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                Filiere f =
                        new Filiere();

                f.setIdFiliere(
                        rs.getInt("idFiliere"));

                f.setLibelleFiliere(
                        rs.getString("libelleFiliere"));

                liste.add(f);
            }

            rs.close();
            ps.close();

        } catch(Exception e) {
            e.printStackTrace();
        }

        return liste;
    }
 // TROUVER PAR ID
    public Filiere getFiliereById(int id) {
        
        Filiere f = null;
        String sql = "SELECT * FROM filiere WHERE idFiliere=?";
        
        try {
            Connection conn = db.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                f = new Filiere();
                f.setIdFiliere(rs.getInt("idFiliere"));
                f.setLibelleFiliere(rs.getString("libelleFiliere"));
            }
            
            rs.close();
            ps.close();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return f;
    }

}