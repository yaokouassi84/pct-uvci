package ci.pct.secretaire;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import ci.pct.donnees.Utilisateur;

@WebServlet("/liste-secretaires")
public class ListeSecret extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        SecretaireDao dao = new SecretaireDao();
        List<Utilisateur> secretaires = dao.listerSecretaires();
        request.setAttribute("secretaires", secretaires);
        request.getRequestDispatcher("/WEB-INF/secretaire/liste.jsp").forward(request, response);
    }
}