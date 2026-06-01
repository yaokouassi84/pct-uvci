package ci.pct.seme;

import java.io.IOException;
import java.util.List;

import ci.pct.donnees.Semestre;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ListerSemestresServlet")
public class ListerSemestresServlet extends HttpServlet {
    
	private static final long serialVersionUID = 1L;
	private SemestreDao semestreDao = new SemestreDao();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Récupération de la liste des semestres
        List<Semestre> semestres = semestreDao.listerSemestres();
        
        // Transmission de la liste à la JSP
        request.setAttribute("semestres", semestres);
        request.getRequestDispatcher("/WEB-INF/semestre/liste.jsp").forward(request, response);
    }
}