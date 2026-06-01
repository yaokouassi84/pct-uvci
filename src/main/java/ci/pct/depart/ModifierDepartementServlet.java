package ci.pct.depart;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/modifier-departement")
public class ModifierDepartementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DepartementDao dao;
    
    @Override
    public void init() {
        dao = new DepartementDao();
    }
    
    // Afficher le formulaire de modification (GET)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Departement d = dao.trouverDepartementParId(id);
            
            if (d != null) {
                request.setAttribute("departement", d);
                request.getRequestDispatcher("/WEB-INF/departements/edit.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/liste-departements");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/liste-departements");
        }
    }
    
    // Traiter la modification (POST)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        try {
            int idDep = Integer.parseInt(request.getParameter("idDep"));
            String nom = request.getParameter("nom");
            String description = request.getParameter("description");
            
            Departement d = new Departement();
            d.setIdDep(idDep);
            d.setNom(nom);
            d.setDescription(description);
            
            boolean ok = dao.modifierDepartement(d);
            
            if (ok) {
                response.sendRedirect(request.getContextPath() + "/liste-departements");
            } else {
                request.setAttribute("erreur", "Erreur lors de la modification");
                request.setAttribute("departement", d);
                request.getRequestDispatcher("/WEB-INF/departements/edit.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erreur", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/departements/edit.jsp").forward(request, response);
        }
    }
}