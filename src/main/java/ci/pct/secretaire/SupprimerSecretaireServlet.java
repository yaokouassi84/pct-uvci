package ci.pct.secretaire;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import ci.pct.db.DbConnexion;

@WebServlet("/supprimer-secretaire")
public class SupprimerSecretaireServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam == null || idParam.isEmpty()) {
            request.getSession().setAttribute("errorMessage", "ID du secrétaire manquant.");
            response.sendRedirect(request.getContextPath() + "/liste-secretaires");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            boolean deleted = supprimerSecretaire(id);
            
            if (deleted) {
                request.getSession().setAttribute("successMessage", "Secrétaire supprimé avec succès !");
            } else {
                request.getSession().setAttribute("errorMessage", "Erreur lors de la suppression.");
            }
            
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "ID invalide.");
        }
        
        response.sendRedirect(request.getContextPath() + "/liste-secretaires");
    }
    
    private boolean supprimerSecretaire(int id) {
        String sql = "DELETE FROM utilisateur WHERE idUtil = ? AND role = 'SECRETAIRE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}