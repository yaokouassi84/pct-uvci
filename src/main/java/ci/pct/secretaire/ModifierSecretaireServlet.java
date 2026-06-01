package ci.pct.secretaire;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import ci.pct.db.DbConnexion;
import ci.pct.donnees.Utilisateur;
import ci.pct.enums.Role;

@WebServlet("/modifier-secretaire")
public class ModifierSecretaireServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/liste-secretaires");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            Utilisateur secretaire = getSecretaireById(id);
            
            if (secretaire == null) {
                response.sendRedirect(request.getContextPath() + "/liste-secretaires");
                return;
            }
            
            request.setAttribute("secretaire", secretaire);
            request.getRequestDispatcher("/WEB-INF/secretaire/modifier.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/liste-secretaires");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String email = request.getParameter("email");
        
        if (idParam == null || nom == null || prenom == null || email == null) {
            response.sendRedirect(request.getContextPath() + "/liste-secretaires");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            boolean updated = updateSecretaire(id, nom, prenom, email);
            
            if (updated) {
                request.getSession().setAttribute("successMessage", "Secrétaire modifié avec succès !");
            } else {
                request.getSession().setAttribute("errorMessage", "Erreur lors de la modification.");
            }
            
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "ID invalide.");
        }
        
        response.sendRedirect(request.getContextPath() + "/liste-secretaires");
    }
    
    private Utilisateur getSecretaireById(int id) {
        String sql = "SELECT * FROM utilisateur WHERE idUtil = ? AND role = 'SECRETAIRE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtil(rs.getInt("idUtil"));
                u.setNom(rs.getString("nom"));
                u.setPrenom(rs.getString("prenom"));
                u.setEmail(rs.getString("email"));
                u.setRole(Role.valueOf(rs.getString("role")));
                return u;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    private boolean updateSecretaire(int id, String nom, String prenom, String email) {
        String sql = "UPDATE utilisateur SET nom = ?, prenom = ?, email = ? WHERE idUtil = ? AND role = 'SECRETAIRE'";
        
        try (Connection conn = DbConnexion.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, nom);
            ps.setString(2, prenom);
            ps.setString(3, email);
            ps.setInt(4, id);
            
            return ps.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}