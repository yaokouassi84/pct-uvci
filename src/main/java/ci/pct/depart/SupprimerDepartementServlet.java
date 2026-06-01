package ci.pct.depart;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/supprimer-departement")
public class SupprimerDepartementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DepartementDao dao;
    
    @Override
    public void init() {
        dao = new DepartementDao();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean ok = dao.supprimerDepartement(id);
            
            if (ok) {
                // Optionnel : ajouter un message de succès
                request.getSession().setAttribute("success", "Département supprimé avec succès");
            } else {
                request.getSession().setAttribute("erreur", "Erreur lors de la suppression");
            }
            
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("erreur", "ID invalide");
        }
        
        response.sendRedirect(request.getContextPath() + "/liste-departements");
    }
}