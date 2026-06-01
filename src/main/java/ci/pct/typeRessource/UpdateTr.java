package ci.pct.typeRessource;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import ci.pct.donnees.TypeRessource;


@WebServlet("/update-tr")
public class UpdateTr extends HttpServlet {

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

        int id = Integer.parseInt(request.getParameter("idTypRess"));
        String libelle = request.getParameter("libelle");

        TypeRessource tr = new TypeRessource(id, libelle);

        dao.updateTyRe(tr);

        response.sendRedirect("listeTypeRessource");
    }
}
