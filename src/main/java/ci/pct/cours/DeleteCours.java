package ci.pct.cours;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import ci.pct.depart.DepartementDao;

@WebServlet("/delete-cours")
public class DeleteCours extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    public DeleteCours() {
        super();
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String idParam = request.getParameter("idDep");
		if(idParam == null || idParam.isEmpty()) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "erreuR");
		return;
		}
		int ideDep = Integer.parseInt(idParam);
		try {
			DepartementDao dao = new DepartementDao();
			dao.supprimerDepartement(ideDep);
			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "erreur");
		}catch (Exception e) {
			e.printStackTrace();
			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,"erreur"+e.getMessage());
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
