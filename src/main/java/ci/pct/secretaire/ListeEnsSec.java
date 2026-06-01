package ci.pct.secretaire;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import ci.pct.admin.UtilisateurDao;
import ci.pct.donnees.Enseignant;
import ci.pct.donnees.Utilisateur;
import ci.pct.enseignant.EnseignantDao;

@WebServlet("/liste-ens-sec")
public class ListeEnsSec extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;
    
    // ⚠️ AJOUTER CETTE MÉTHODE pour initialiser le DAO
    @Override
    public void init() {
        dao = new UtilisateurDao();
    }
    
    public ListeEnsSec() {
        super();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            List<Utilisateur> enseignants = dao.listerEnseignantsComplets();
            request.setAttribute("enseignants", enseignants);
            request.getRequestDispatcher("/WEB-INF/secretaire/liste-ens-sec.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/accueil");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}