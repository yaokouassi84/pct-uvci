package ci.pct.cours;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/recherche-spec-semes-ensei-seq")
public class RechercheGlobale extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    String sql = "SELECT c.nbreHeuresBase,c.nombreCrct,c.volumeHoraire,s.libelleSpecialite,sm.libellesemestre,e.nom,e.prenom,seq.titre_seq,seq.description_seq"
    		+ " from cours c LEFT JOIN specialite s ON c.idCrs = s.idSpec"
    		+ "LEFT JOIN semestre sm  ON c.idCrs =  s.idSem"
    		+ "LEFT JOIN enseignant e ON c.idCrs = e.idEns"
    		+ " LEFT JOIN sequence seq  ON c.idCrs = seq.idSeq ORDER BY c.idCrs";
    		
    public RechercheGlobale() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
