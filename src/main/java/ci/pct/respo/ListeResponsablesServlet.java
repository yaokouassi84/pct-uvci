package ci.pct.respo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import ci.pct.donnees.Utilisateur;

@WebServlet("/liste-responsables")
public class ListeResponsablesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        RespoDao dao = new RespoDao();
        List<Utilisateur> responsables = dao.listerResponsables();
        request.setAttribute("responsables", responsables);
        request.getRequestDispatcher("/WEB-INF/responsable/liste.jsp").forward(request, response);
    }
}