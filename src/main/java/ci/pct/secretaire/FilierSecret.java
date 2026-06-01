package ci.pct.secretaire;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import ci.pct.donnees.Enseignant;
import ci.pct.donnees.Filiere;
import ci.pct.enseignant.EnseignantDao;
import ci.pct.filiere.FiliereDao;

@WebServlet("/filier-secretaire")
public class FilierSecret extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
private FiliereDao dao;
    
    // ⚠️ AJOUTER CETTE MÉTHODE pour initialiser le DAO
    @Override
    public void init() {
        dao = new FiliereDao();
    }
    
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Filiere> listeFilieres = dao.listeFiliere();
		request.setAttribute("listeFilieres", listeFilieres);
		request.getRequestDispatcher("/WEB-INF/secretaire/liste-filiere-sec.jsp").forward(request, response);
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
