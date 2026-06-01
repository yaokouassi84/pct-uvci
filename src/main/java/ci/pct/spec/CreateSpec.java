package ci.pct.spec;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import ci.pct.donnees.Filiere;
import ci.pct.donnees.Specialite;

/**
 * Servlet implementation class CreateSpec
 */
@WebServlet("/create-spec")
public class CreateSpec extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private SpecialiteDao dao;

    public void init() {
        dao = new SpecialiteDao();
    }

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                "/WEB-INF/specialite/form.jsp")
                .forward(request,response);
    }

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String libelle =
                request.getParameter(
                        "libelleSpecialite");

        int idFiliere =
                Integer.parseInt(
                        request.getParameter(
                                "idFiliere"));

        Filiere f =
                new Filiere();
        f.setIdFiliere(idFiliere);

        Specialite s =
                new Specialite();

        s.setLibelleSpecialite(libelle);
        s.setFiliere(f);

        dao.ajouterSpecialite(s);

        response.sendRedirect(
                "liste-specialite");
    }
}
