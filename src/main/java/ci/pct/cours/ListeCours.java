package ci.pct.cours;

import java.io.IOException;
import java.util.List;

import ci.pct.donnees.Cours;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/liste-cours")
public class ListeCours extends HttpServlet {

	private static final long serialVersionUID = 1L;
	 private CoursDao dao;

	    @Override
	    public void init() {
	        dao = new CoursDao();
	    }

	    @Override
	    protected void doGet(HttpServletRequest request,
	            HttpServletResponse response)
	            throws ServletException, IOException {

	        try {

	            List<Cours> liste =
	                    dao.listeCours();

	            request.setAttribute(
	                    "listeCours",
	                    liste);

	            request.getRequestDispatcher(
	                    "/WEB-INF/cours/liste.jsp")
	                    .forward(request, response);

	        } catch (Exception e) {

	            e.printStackTrace();
	        }
	    }
}