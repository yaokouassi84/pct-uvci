package ci.pct.respo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import ci.pct.donnees.Utilisateur;

@WebServlet("/modifier-responsable")
public class ModifierResponsableServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/liste-responsables");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            RespoDao dao = new RespoDao();
            Utilisateur responsable = dao.getResponsableById(id);
            
            if (responsable == null) {
                response.sendRedirect(request.getContextPath() + "/liste-responsables");
                return;
            }
            
            request.setAttribute("responsable", responsable);
            request.getRequestDispatcher("/WEB-INF/responsable/modifier.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/liste-responsables");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String email = request.getParameter("email");
        String motdepasse = request.getParameter("motdepasse");
        String description = request.getParameter("description");
        
        if (idParam == null || nom == null || prenom == null || email == null) {
            response.sendRedirect(request.getContextPath() + "/liste-responsables");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            RespoDao dao = new RespoDao();
            boolean updated;
            
            // Si mot de passe fourni, on le met à jour
            if (motdepasse != null && !motdepasse.trim().isEmpty()) {
                updated = dao.modifierResponsableAvecMdp(id, nom, prenom, email, motdepasse, description);
            } else {
                updated = dao.modifierResponsable(id, nom, prenom, email, description);
            }
            
            if (updated) {
                request.getSession().setAttribute("successMessage", "Responsable modifié avec succès !");
            } else {
                request.getSession().setAttribute("errorMessage", "Erreur lors de la modification.");
            }
            
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "ID invalide.");
        }
        
        response.sendRedirect(request.getContextPath() + "/liste-responsables");
    }
}