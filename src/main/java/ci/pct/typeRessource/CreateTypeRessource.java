package ci.pct.typeRessource;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ci.pct.donnees.TypeRessource;
import ci.pct.typeRessource.TypeRessourceDao;

@WebServlet("/ajouterTypeRessource")
public class CreateTypeRessource extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private TypeRessourceDao dao;

    @Override
    public void init() {
        dao = new TypeRessourceDao();
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String libelle = request.getParameter("libelle");

        TypeRessource tr = new TypeRessource();
        tr.setLibelle(libelle);

        dao.ajouterTypeRessource(tr);

        response.sendRedirect("listeTypeRessource");
    }
}