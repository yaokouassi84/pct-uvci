package ci.pct.ressource;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import ci.pct.donnees.Ressource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/liste-ressources")
public class ListeRessourceServlet extends HttpServlet {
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
            List<Ressource> ressources = dao.listerRessources();
            request.setAttribute("ressources", ressources);
            request.getRequestDispatcher("/WEB-INF/ressource/liste.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/accueil");
        }
    }
}