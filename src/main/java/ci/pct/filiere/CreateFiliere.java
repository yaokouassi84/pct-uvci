package ci.pct.filiere;

import java.io.IOException;

import ci.pct.donnees.Filiere;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/create-filiere")
public class CreateFiliere extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private FiliereDao dao;

    @Override
    public void init() {
        dao = new FiliereDao();
    }

    // Afficher formulaire
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                "/WEB-INF/filiere/form.jsp")
                .forward(request, response);
    }

    // Ajouter filière
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String libelle =
                request.getParameter(
                        "libelleFiliere");

        Filiere f =
                new Filiere();

        f.setLibelleFiliere(
                libelle);

        dao.ajouterFiliere(f);

        response.sendRedirect(
                request.getContextPath()
                + "/liste-filiere");
    }
}