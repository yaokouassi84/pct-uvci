package ci.pct.admin;

import java.io.IOException;
import ci.pct.donnees.Utilisateur;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/details-user")
public class DetailsUser extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;
    
    @Override
    public void init() {
        dao = new UtilisateurDao();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Utilisateur utilisateur = dao.trouverUtilisateurParId(id);
            
            if (utilisateur != null) {
                request.setAttribute("utilisateur", utilisateur);
                request.getRequestDispatcher("/WEB-INF/utilisateurs/details.jsp")
                       .forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/liste-user");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/liste-user");
        }
    }
}