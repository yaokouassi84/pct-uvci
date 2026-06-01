package ci.pct.depart;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ajouter-departement")
public class AjouterDepartementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DepartementDao dao;
    
    @Override
    public void init() {
        dao = new DepartementDao();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/departements/form.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            int idDep = Integer.parseInt(request.getParameter("idDep"));
            String nom = request.getParameter("nom");
            String description = request.getParameter("description");
            
            if (dao.departementExiste(idDep)) {
                request.setAttribute("erreur", "Cet ID existe déjà !");
                request.getRequestDispatcher("/WEB-INF/departements/form.jsp").forward(request, response);
                return;
            }
            
            Departement d = new Departement();
            d.setIdDep(idDep);
            d.setNom(nom);
            d.setDescription(description);
            
            boolean ok = dao.ajouterDepartement(d);
            
            if (ok) {
                // ✅ REDIRECTION VERS LA SERVLET DE LISTE
                response.sendRedirect(request.getContextPath() + "/liste-departements");
            } else {
                request.setAttribute("erreur", "Erreur lors de l'ajout");
                request.getRequestDispatcher("/WEB-INF/departements/form.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("erreur", "ID invalide");
            request.getRequestDispatcher("/WEB-INF/departements/form.jsp").forward(request, response);
        }
    }
}