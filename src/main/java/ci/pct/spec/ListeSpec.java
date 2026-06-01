package ci.pct.spec;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import ci.pct.donnees.Specialite;

@WebServlet("/liste-spec")
public class ListeSpec extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	 private SpecialiteDao dao;

	    public void init() {
	        dao = new SpecialiteDao();
	    }

	    protected void doGet(HttpServletRequest request,
	            HttpServletResponse response)
	            throws ServletException, IOException {

	        List<Specialite> liste =
	                dao.listeSpecialite();

	        request.setAttribute(
	                "listeSpecialite",
	                liste);

	        request.getRequestDispatcher(
	                "/WEB-INF/specialite/liste.jsp")
	                .forward(request,response);
	    }
}
