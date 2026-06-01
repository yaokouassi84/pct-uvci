package ci.pct.respo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import ci.pct.donnees.Utilisateur;

@WebServlet("/rechercher-responsables")
public class RechercherResponsablesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        
        RespoDao dao = new RespoDao();
        List<Utilisateur> responsables = dao.rechercherResponsables(nom, prenom);
        
        request.setAttribute("responsables", responsables);
        request.setAttribute("nomRecherche", nom);
        request.setAttribute("prenomRecherche", prenom);
        request.getRequestDispatcher("/WEB-INF/responsable/liste.jsp").forward(request, response);
    }
}