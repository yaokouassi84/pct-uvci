package ci.pct.filiere;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import ci.pct.donnees.Filiere;

@WebServlet("/edit-filiere")
public class EditFiliere extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private FiliereDao filiereDao;

    @Override
    public void init() {
        filiereDao = new FiliereDao();
    }

    // Afficher le formulaire avec les données
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam != null && !idParam.isEmpty()) {
            int id = Integer.parseInt(idParam);
            Filiere filiere = filiereDao.getFiliereById(id);
            
            request.setAttribute("filiere", filiere);
        }
        
        request.getRequestDispatcher("/WEB-INF/filiere/edit.jsp")
               .forward(request, response);
    }

    // Traiter la modification
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        
        int id = Integer.parseInt(request.getParameter("idFiliere"));
        String libelle = request.getParameter("libelleFiliere");
        
        Filiere f = new Filiere(id, libelle);
        filiereDao.updateFiliere(f);
        
        response.sendRedirect(request.getContextPath() + "/liste-filiere");
    }
}
