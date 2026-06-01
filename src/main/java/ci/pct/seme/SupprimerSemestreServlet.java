package ci.pct.seme;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SupprimerSemestreServlet")
public class SupprimerSemestreServlet extends HttpServlet {
    
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private SemestreDao semestreDao = new SemestreDao();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            
            // Vérification si le semestre existe
            if (semestreDao.semestreExiste(id)) {
                boolean suppressionReussie = semestreDao.supprimerSemestre(id);
                
                if (suppressionReussie) {
                    request.setAttribute("message", "Semestre supprimé avec succès ✅");
                } else {
                    request.setAttribute("message", "Erreur lors de la suppression ❌");
                }
            } else {
                request.setAttribute("message", "Semestre non trouvé ❌");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("message", "ID invalide ❌");
        }
        
        // Redirection vers la liste
        response.sendRedirect("ListerSemestresServlet");
    }
}