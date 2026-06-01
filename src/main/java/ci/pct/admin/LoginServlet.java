package ci.pct.admin;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import ci.pct.donnees.Utilisateur;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;

    @Override
    public void init() {
        dao = new UtilisateurDao();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/login.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String motdepasse =
                request.getParameter("motdepasse");

        Utilisateur user =
                dao.login(email, motdepasse);

        if(user != null) {

            HttpSession session =
                    request.getSession();

            session.setAttribute(
                    "user",
                    user);

            switch(user.getRole()) {

                case ADMIN:
                    response.sendRedirect(
                        request.getContextPath()
                        + "/admin");
                    break;

                case SECRETAIRE:
                    response.sendRedirect(
                        request.getContextPath()
                        + "/secretaire");
                    break;

                case ENSEIGNANT:
                    response.sendRedirect(
                        request.getContextPath()
                        + "/enseignant");
                    break;

                case RESPONSABLE:
                    response.sendRedirect(
                        request.getContextPath()
                        + "/responsable");
                    break;
            }

        } else {

            request.setAttribute(
                    "erreur",
                    "Email ou mot de passe incorrect");

            request.getRequestDispatcher(
                    "/login.jsp")
                    .forward(request, response);
        }
    }
}