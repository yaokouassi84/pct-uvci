package ci.pct.enseignant;

import java.io.IOException;

import ci.pct.donnees.Utilisateur;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/enseignant")
public class EnseignantServ extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if(session == null ||
           session.getAttribute("user") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login");
            return;
        }

        Utilisateur u =
                (Utilisateur)
                session.getAttribute("user");

        request.setAttribute(
                "message",
                "Bonjour Monsieur "
                + u.getNom()
                + " "
                + u.getPrenom()
                + ", bonne arrivée");

        request.getRequestDispatcher(
                "/WEB-INF/enseignant/accueil.jsp")
                .forward(request, response);
    }
}