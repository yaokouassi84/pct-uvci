package ci.pct.spec;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import ci.pct.donnees.Filiere;
import ci.pct.donnees.Specialite;

@WebServlet("/edit-spec")
public class EditSepc extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	 private SpecialiteDao dao;

	    public void init() {
	        dao = new SpecialiteDao();
	    }

	    protected void doGet(HttpServletRequest request,
	            HttpServletResponse response)
	            throws ServletException, IOException {

	        int id =
	                Integer.parseInt(
	                        request.getParameter("id"));

	        Specialite s =
	                dao.findById(id);

	        request.setAttribute(
	                "specialite", s);

	        request.getRequestDispatcher(
	                "/WEB-INF/specialite/edit.jsp")
	                .forward(request,response);
	    }

	    protected void doPost(HttpServletRequest request,
	            HttpServletResponse response)
	            throws ServletException, IOException {

	        int id =
	                Integer.parseInt(
	                        request.getParameter("id"));

	        String libelle =
	                request.getParameter(
	                        "libelleSpecialite");

	        int idFiliere =
	                Integer.parseInt(
	                        request.getParameter(
	                                "idFiliere"));

	        Filiere f =
	                new Filiere();
	        f.setIdFiliere(idFiliere);

	        Specialite s =
	                new Specialite();

	        s.setIdSpec(id);
	        s.setLibelleSpecialite(libelle);
	        s.setFiliere(f);

	        dao.updateSpecialite(s);

	        response.sendRedirect(
	                "liste-specialite");
	    }
}
