package ci.pct.ressource;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Ressource;
import ci.pct.donnees.Sequence;
import ci.pct.donnees.TypeRessource;

public class RessourceMetier {

    // AJOUTER
    public void ajouter(Ressource r) {

        try {

            Connection cn = DbConnexion.getConnection();

            String sql = "INSERT INTO ressource(niveau_competence,date_creation,date_maj,id_sequence,id_type_ressource) VALUES (?,?,?,?,?)";

            PreparedStatement ps = cn.prepareStatement(sql);

            ps.setString(1, r.getNiveauCompetence());
            ps.setDate(2, Date.valueOf(r.getDateCreation()));
            ps.setDate(3, Date.valueOf(r.getDateMaj()));
            ps.setInt(4, r.getSequence().getIdSeq());
            ps.setInt(5, r.getTypeRessource().getIdTypRess());

            ps.executeUpdate();

            System.out.println("Ressource ajoutée ✅");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // LISTE
    public List<Ressource> liste() {

        List<Ressource> liste = new ArrayList<>();

        try {

            Connection cn = DbConnexion.getConnection();

            String sql = "SELECT * FROM ressource";

            PreparedStatement ps = cn.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Ressource r = new Ressource();

                r.setIdRess(rs.getInt("id_ress"));
                r.setNiveauCompetence(rs.getString("niveau_competence"));
                r.setDateCreation(rs.getDate("date_creation").toLocalDate());
                r.setDateMaj(rs.getDate("date_maj").toLocalDate());

                // SEQUENCE
                Sequence s = new Sequence();
                s.setIdSeq(rs.getInt("id_sequence"));
                r.setSequence(s);

                // TYPE RESSOURCE
                TypeRessource tr = new TypeRessource();
                tr.setIdTypRess(rs.getInt("id_type_ressource"));
                r.setTypeRessource(tr);

                liste.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return liste;
    }

    // MODIFIER
    public void modifier(Ressource r) {

        try {

            Connection cn = DbConnexion.getConnection();

            String sql = "UPDATE ressource SET niveau_competence=?, date_creation=?, date_maj=?, id_sequence=?, id_type_ressource=? WHERE id_ress=?";

            PreparedStatement ps = cn.prepareStatement(sql);

            ps.setString(1, r.getNiveauCompetence());
            ps.setDate(2, Date.valueOf(r.getDateCreation()));
            ps.setDate(3, Date.valueOf(r.getDateMaj()));
            ps.setInt(4, r.getSequence().getIdSeq());
            ps.setInt(5, r.getTypeRessource().getIdTypRess());
            ps.setInt(6, r.getIdRess());

            ps.executeUpdate();

            System.out.println("Ressource modifiée ✅");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // SUPPRIMER
    public void supprimer(int id) {

        try {

            Connection cn = DbConnexion.getConnection();

            String sql = "DELETE FROM ressource WHERE id_ress=?";

            PreparedStatement ps = cn.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();

            System.out.println("Ressource supprimée ✅");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}