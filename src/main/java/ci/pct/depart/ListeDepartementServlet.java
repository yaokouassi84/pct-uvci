package ci.pct.depart;


import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/liste-departements")
public class ListeDepartementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DepartementDao dao;
    
    @Override
    public void init() {
        dao = new DepartementDao();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Récupérer la liste des départements
        List<Departement> departements = dao.listerDepartements();
        
        // Ajouter à la requête
        request.setAttribute("liste", departements);
        
        // Rediriger vers la JSP
        request.getRequestDispatcher("/WEB-INF/departements/liste.jsp").forward(request, response);
    }
}