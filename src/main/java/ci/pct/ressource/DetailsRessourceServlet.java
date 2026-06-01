package ci.pct.ressource;

import java.io.IOException;
import java.sql.SQLException;

import ci.pct.donnees.Ressource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DetailsRessourceServlet")
public class DetailsRessourceServlet extends HttpServlet {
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
            Ressource ressource = dao.trouverRessourceParId(id);
            
            if (ressource != null) {
                request.setAttribute("r", ressource);
                request.getRequestDispatcher("/WEB-INF/ressource/details.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/liste-ressources");
            }
            
        } catch (NumberFormatException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/liste-ressources");
        }
    }
}