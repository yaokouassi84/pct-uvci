package ci.pct.admin;

import java.io.IOException;
import java.util.List;
import ci.pct.donnees.Utilisateur;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/liste-user")
public class ListeUser extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao;
    
    @Override
    public void init() {
        dao = new UtilisateurDao();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<Utilisateur> utilisateurs = dao.listerTousUtilisateurs();
        request.setAttribute("utilisateurs", utilisateurs);
        request.getRequestDispatcher("/WEB-INF/utilisateurs/liste.jsp")
               .forward(request, response);
    }
}