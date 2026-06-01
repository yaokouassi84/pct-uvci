package ci.pct.admin;

import java.io.IOException;
import ci.pct.donnees.Utilisateur;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/edit-user")
public class EditUser extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;
    
    @Override
    public void init() {
        dao = new UtilisateurDao();
    }
    
    // Afficher le formulaire d'édition
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Utilisateur utilisateur = dao.trouverUtilisateurParId(id);
            
            if (utilisateur != null) {
                request.setAttribute("utilisateur", utilisateur);
                request.getRequestDispatcher("/WEB-INF/utilisateurs/edit.jsp")
                       .forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/liste-user");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/liste-user");
        }
    }
    
    // Traiter la modification
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String email = request.getParameter("email");
            String description = request.getParameter("description");
            String roleStr = request.getParameter("role");
            
            Utilisateur u = new Utilisateur();
            u.setIdUtil(id);
            u.setNom(nom);
            u.setPrenom(prenom);
            u.setEmail(email);
            u.setDescription(description);
            u.setRole(ci.pct.enums.Role.valueOf(roleStr.toUpperCase()));
            
            boolean ok = dao.modifierUtilisateur(u);
            
            if (ok) {
                response.sendRedirect(request.getContextPath() + "/liste-user");
            } else {
                request.setAttribute("erreur", "Erreur lors de la modification");
                request.setAttribute("utilisateur", u);
                request.getRequestDispatcher("/WEB-INF/utilisateurs/edit.jsp")
                       .forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erreur", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/utilisateurs/edit.jsp")
                   .forward(request, response);
        }
    }
}