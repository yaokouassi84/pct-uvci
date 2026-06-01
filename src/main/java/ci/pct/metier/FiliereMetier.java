package ci.pct.metier;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Filiere;

public class FiliereMetier {

	// CREATE : AJOUTER UNE FILIERE
	public void ajouterFiliere(Filiere filiere) {

		try {

			Connection cn = DbConnexion.getConnection();

			String sql = "INSERT INTO filiere(libelleFiliere) VALUES (?)";

			PreparedStatement ps = cn.prepareStatement(sql);

			ps.setString(1, filiere.getLibelleFiliere());

			ps.executeUpdate();

			System.out.println("Filière ajoutée ✅");

		} catch (Exception e) {

			e.printStackTrace();
		}
	}

	// READ : LISTER TOUTES LES FILIERES
	public List<Filiere> listeFilieres() {

		List<Filiere> liste = new ArrayList<>();

		try {

			Connection cn = DbConnexion.getConnection();

			String sql = "SELECT * FROM filiere";

			PreparedStatement ps = cn.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Filiere f = new Filiere();

				f.setIdFiliere(rs.getInt("idFiliere"));

				f.setLibelleFiliere(rs.getString("libelleFiliere"));

				liste.add(f);
			}

		} catch (Exception e) {

			e.printStackTrace();
		}

		return liste;
	}

	// READ : RECHERCHER UNE FILIERE PAR ID
	public Filiere getFiliereById(int id) {

		Filiere f = null;

		try {

			Connection cn = DbConnexion.getConnection();

			String sql = "SELECT * FROM filiere WHERE idFiliere=?";

			PreparedStatement ps = cn.prepareStatement(sql);

			ps.setInt(1, id);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				f = new Filiere();

				f.setIdFiliere(rs.getInt("idFiliere"));

				f.setLibelleFiliere(rs.getString("libelleFiliere"));
			}

		} catch (Exception e) {

			e.printStackTrace();
		}

		return f;
	}

	// UPDATE : MODIFIER UNE FILIERE
	public void modifierFiliere(Filiere filiere) {

		try {

			Connection cn = DbConnexion.getConnection();

			String sql = "UPDATE filiere SET libelleFiliere=? WHERE idFiliere=?";

			PreparedStatement ps = cn.prepareStatement(sql);

			ps.setString(1, filiere.getLibelleFiliere());

			ps.setInt(2, filiere.getIdFiliere());

			ps.executeUpdate();

			System.out.println("Modification réussie ✅");

		} catch (Exception e) {

			e.printStackTrace();
		}
	}

	// DELETE : SUPPRIMER UNE FILIERE
	public void supprimerFiliere(int id) {

		try {

			Connection cn = DbConnexion.getConnection();

			String sql = "DELETE FROM filiere WHERE idFiliere=?";

			PreparedStatement ps = cn.prepareStatement(sql);

			ps.setInt(1, id);

			ps.executeUpdate();

			System.out.println("Suppression réussie ✅");

		} catch (Exception e) {

			e.printStackTrace();
		}
	}
}