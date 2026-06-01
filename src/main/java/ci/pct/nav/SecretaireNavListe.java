package ci.pct.nav;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import ci.pct.db.DbConnexion;

@WebServlet("/secretaire-liste")
public class SecretaireNavListe extends HttpServlet {

	private static final long serialVersionUID = 1L;

	public SecretaireNavListe() {
		super();
	}

	protected void doGet(HttpServletRequest request,
			             HttpServletResponse response)
			throws ServletException, IOException {

		try {

			// CONNEXION
			Connection cn = DbConnexion.getConnection();

			// SQL
			String sql =
			"SELECT * FROM utilisateur WHERE role='secretaire'";

			PreparedStatement ps = cn.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();

			// LISTE
			ArrayList<String[]> liste = new ArrayList<>();

			while (rs.next()) {

				String[] secretaire = new String[4];

				secretaire[0] = rs.getString("nom");
				secretaire[1] = rs.getString("prenom");
				secretaire[2] = rs.getString("email");
				secretaire[3] = rs.getString("role");

				liste.add(secretaire);
			}

			// ENVOYER VERS HTML/JSP
			request.setAttribute("listeSecretaire", liste);

			// REDIRECTION
			request.getRequestDispatcher("/WEB-INF/secretaire/liste.jsp")
			       .forward(request, response);

		} catch (Exception e) {

			e.printStackTrace();

			response.getWriter().println("Erreur chargement liste ❌");
		}
	}

	protected void doPost(HttpServletRequest request,
			              HttpServletResponse response)
			throws ServletException, IOException {

		doGet(request, response);
	}
}