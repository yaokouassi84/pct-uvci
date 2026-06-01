package ci.pct.seme;

import java.io.IOException;
import java.util.List;

import ci.pct.donnees.Semestre;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AjouterSemestreServlet")
public class AjouterSemestreServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private SemestreDao semestreDao = new SemestreDao();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            // Récupération des paramètres
            int idSem = Integer.parseInt(request.getParameter("idSem"));
            String libelle = request.getParameter("libelleSemestre");
            
            // Création de l'objet Semestre
            Semestre semestre = new Semestre(idSem, libelle);
            
            // Ajout dans la base de données
            boolean ajoutReussi = semestreDao.ajouterSemestre(semestre);
            
            if (ajoutReussi) {
                request.setAttribute("message", "Semestre ajouté avec succès ✅");
                request.setAttribute("typeMessage", "succes");
            } else {
                request.setAttribute("message", "Erreur lors de l'ajout du semestre ❌");
                request.setAttribute("typeMessage", "erreur");
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("message", "Format d'ID invalide ❌");
            request.setAttribute("typeMessage", "erreur");
        }
        
        // 🔥 IMPORTANT: Récupérer la liste des semestres avant le forward
        List<Semestre> semestres = semestreDao.listerSemestres();
        request.setAttribute("semestres", semestres);
        
        // Redirection vers la page d'affichage
        request.getRequestDispatcher("/WEB-INF/semestre/liste.jsp").forward(request, response);
    }
    
}