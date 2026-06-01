package ci.pct.seme;

import java.io.IOException;

import ci.pct.donnees.Semestre;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ModifierSemestreServlet")
public class ModifierSemestreServlet extends HttpServlet {
    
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
            Semestre semestre = semestreDao.trouverSemestreParId(id);
            
            if (semestre != null) {
                request.setAttribute("semestre", semestre);
                request.getRequestDispatcher("/WEB-INF/semestre/edit.jsp").forward(request, response);
            } else {
                request.setAttribute("message", "Semestre non trouvé ❌");
                request.getRequestDispatcher("/WEB-INF/semestre/liste.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("/WEB-INF/semestre/liste.jsp");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("idSem"));
            String libelle = request.getParameter("libelleSemestre");
            
            Semestre semestre = new Semestre(id, libelle);
            boolean modificationReussie = semestreDao.modifierSemestre(semestre);
            
            if (modificationReussie) {
                request.setAttribute("message", "Semestre modifié avec succès ✅");
            } else {
                request.setAttribute("message", "Erreur lors de la modification ❌");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("message", "Format d'ID invalide ❌");
        }
        
        // Redirection vers la liste
        response.sendRedirect("ListerSemestresServlet");
    }
}