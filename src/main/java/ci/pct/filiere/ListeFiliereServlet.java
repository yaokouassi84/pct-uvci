package ci.pct.filiere;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import ci.pct.donnees.Filiere;

@WebServlet("/liste-filiere")
public class ListeFiliereServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private FiliereDao filiereDao;

    @Override
    public void init() {
        filiereDao = new FiliereDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Récupérer toutes les filières
        List<Filiere> listeFilieres = filiereDao.listeFiliere();

        // Transmettre à la JSP
        request.setAttribute("listeFilieres", listeFilieres);

        // Afficher la page
        request.getRequestDispatcher("/WEB-INF/filiere/liste.jsp")
               .forward(request, response);
    }
}
