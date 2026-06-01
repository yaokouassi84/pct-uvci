package ci.pct.admin;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/update-user")
public class UpdateUser extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;
    
    @Override
    public void init() {
        dao = new UtilisateurDao();
    }
    
    // Afficher formulaire de mise à jour mot de passe
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            request.setAttribute("id", id);
            request.getRequestDispatcher("/WEB-INF/utilisateurs/update-password.jsp")
                   .forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/liste-user");
        }
    }
    
    // Traiter la mise à jour du mot de passe
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String nouveauMdp = request.getParameter("nouveauMotdepasse");
            String confirmer = request.getParameter("confirmer");
            
            if (!nouveauMdp.equals(confirmer)) {
                request.setAttribute("erreur", "Les mots de passe ne correspondent pas");
                request.setAttribute("id", id);
                request.getRequestDispatcher("/WEB-INF/utilisateurs/update-password.jsp")
                       .forward(request, response);
                return;
            }
            
            boolean ok = dao.mettreAJourMotDePasse(id, nouveauMdp);
            
            if (ok) {
                response.sendRedirect(request.getContextPath() + "/liste-user");
            } else {
                request.setAttribute("erreur", "Erreur lors de la mise à jour");
                request.setAttribute("id", id);
                request.getRequestDispatcher("/WEB-INF/utilisateurs/update-password.jsp")
                       .forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erreur", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/utilisateurs/update-password.jsp")
                   .forward(request, response);
        }
    }
}