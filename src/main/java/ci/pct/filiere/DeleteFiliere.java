package ci.pct.filiere;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/delete-filiere")
public class DeleteFiliere extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private FiliereDao filiereDao;

    @Override
    public void init() {
        filiereDao = new FiliereDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Récupérer l'ID depuis l'URL
        String idParam = request.getParameter("id");
        
        if (idParam != null && !idParam.isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                
                // Supprimer en base
                filiereDao.supprimerFiliere(id);
                
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        
        // Rediriger vers la liste
        response.sendRedirect(request.getContextPath() + "/liste-filiere");
    }
}
