package ci.pct.admin;

import java.io.IOException;

import ci.pct.donnees.Utilisateur;
import ci.pct.enums.Role;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/create-user")
public class CreateUser extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UtilisateurDao dao;

    @Override
    public void init() {
        dao = new UtilisateurDao();
    }

    // Ouvrir formulaire
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                "/WEB-INF/utilisateurs/form.jsp")
                .forward(request, response);
    }

    // Enregistrer utilisateur
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nom =
                request.getParameter("nom");

        String prenom =
                request.getParameter("prenom");

        String email =
                request.getParameter("email");

        String motdepasse =
                request.getParameter("motdepasse");

        String confirmer =
                request.getParameter("confirmer");

        String description =
                request.getParameter("description");

        String roleStr =
                request.getParameter("role");

        // Vérification mot de passe
        if(motdepasse == null
                || confirmer == null
                || !motdepasse.equals(confirmer)) {

            request.setAttribute(
                    "erreur",
                    "Les mots de passe ne correspondent pas");

            request.getRequestDispatcher(
                    "/WEB-INF/utilisateurs/form.jsp")
                    .forward(request, response);
            return;
        }

        try {

            // Vérifier email
            if(dao.emailExiste(email)) {

                request.setAttribute(
                        "erreur",
                        "Email déjà utilisé");

                request.getRequestDispatcher(
                        "/WEB-INF/utilisateurs/form.jsp")
                        .forward(request, response);

                return;
            }

            Utilisateur u =
                    new Utilisateur();

            u.setNom(nom);
            u.setPrenom(prenom);
            u.setEmail(email);
            u.setMotdepasse(motdepasse);
            u.setDescription(description);
            u.setRole(
                    Role.valueOf(
                            roleStr.toUpperCase()));

            boolean ok =
                    dao.ajouterUser(u);

            if(ok) {

                // redirection vers liste utilisateurs
                response.sendRedirect(
                        request.getContextPath()
                        + "/liste-user");

            } else {

                request.setAttribute(
                        "erreur",
                        "Erreur création utilisateur");

                request.getRequestDispatcher(
                        "/WEB-INF/utilisateurs/form.jsp")
                        .forward(request, response);
            }

        } catch(Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "erreur",
                    e.getMessage());

            request.getRequestDispatcher(
                    "/WEB-INF/utilisateurs/form.jsp")
                    .forward(request, response);
        }
    }
}