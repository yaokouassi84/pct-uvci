package ci.pct.typeRessource;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.TypeRessource;

public class TypeRessourceDao {

    private DbConnexion db;
    private Connection con;

    public TypeRessourceDao() {
        db = new DbConnexion();
        con = db.getConnection(); // suppose que DbConnexion possède cette méthode
    }

    // Ajouter
    public void ajouterTypeRessource(TypeRessource tr) {
        String sql = "INSERT INTO type_ressource(libelle) VALUES(?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, tr.getLibelle());

            int n = ps.executeUpdate();

            if (n > 0) {
                System.out.println("Type ressource ajouté avec succès");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Modifier
    public void updateTyRe(TypeRessource tr) {
        String sql = "UPDATE type_ressource SET libelle=? WHERE id_typ_ress=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, tr.getLibelle());
            ps.setInt(2, tr.getIdTypRess());

            int n = ps.executeUpdate();

            if (n > 0) {
                System.out.println("Modification réussie");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Supprimer
    public void supprimer(TypeRessource tr) {
        String sql = "DELETE FROM type_ressource WHERE id_typ_ress=?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, tr.getIdTypRess());

            int n = ps.executeUpdate();

            if (n > 0) {
                System.out.println("Suppression réussie");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Rechercher par ID
    public TypeRessource rechercherById(int idTypRess) {
        String sql = "SELECT * FROM type_ressource WHERE id_typ_ress=?";
        TypeRessource tr = null;

        try (PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idTypRess);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                tr = new TypeRessource();
                tr.setIdTypRess(rs.getInt("id_typ_ress"));
                tr.setLibelle(rs.getString("libelle"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return tr;
    }

    // Liste
    public List<TypeRessource> listeTr() {
        List<TypeRessource> liste = new ArrayList<>();
        String sql = "SELECT * FROM type_ressource";

        try (Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                TypeRessource tr = new TypeRessource(
                        rs.getInt("id_typ_ress"),
                        rs.getString("libelle")
                );

                liste.add(tr);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return liste;
    }
}