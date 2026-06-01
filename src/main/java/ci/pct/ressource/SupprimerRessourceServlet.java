package ci.pct.ressource;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SupprimerRessourceServlet")
public class SupprimerRessourceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RessourceDao dao;

    @Override
    public void init() {
        dao = new RessourceDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            
            boolean ok = dao.supprimerRessource(id);
            
            if (ok) {
                request.getSession().setAttribute("message", "Ressource supprimée avec succès");
                request.getSession().setAttribute("typeMessage", "succes");
            } else {
                request.getSession().setAttribute("message", "Erreur lors de la suppression");
                request.getSession().setAttribute("typeMessage", "erreur");
            }
            
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("message", "ID invalide");
            request.getSession().setAttribute("typeMessage", "erreur");
        } catch (SQLException e) {
            e.printStackTrace();
            request.getSession().setAttribute("message", "Erreur base de données");
            request.getSession().setAttribute("typeMessage", "erreur");
        }
        
        response.sendRedirect(request.getContextPath() + "/liste-ressources");
    }
}