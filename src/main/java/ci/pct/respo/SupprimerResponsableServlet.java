package ci.pct.respo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/supprimer-responsable")
public class SupprimerResponsableServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam == null || idParam.isEmpty()) {
            request.getSession().setAttribute("errorMessage", "ID du responsable manquant.");
            response.sendRedirect(request.getContextPath() + "/liste-responsables");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            RespoDao dao = new RespoDao();
            boolean deleted = dao.supprimerResponsable(id);
            
            if (deleted) {
                request.getSession().setAttribute("successMessage", "Responsable supprimé avec succès !");
            } else {
                request.getSession().setAttribute("errorMessage", "Erreur lors de la suppression.");
            }
            
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "ID invalide.");
        }
        
        response.sendRedirect(request.getContextPath() + "/liste-responsables");
    }
}