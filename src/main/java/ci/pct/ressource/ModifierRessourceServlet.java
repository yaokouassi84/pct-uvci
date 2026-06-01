package ci.pct.ressource;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

import ci.pct.donnees.Ressource;
import ci.pct.donnees.Sequence;
import ci.pct.donnees.TypeRessource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ModifierRessourceServlet")
public class ModifierRessourceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RessourceDao dao;
    private SequenceDao sequenceDao;
    private TypeRessourceDao typeRessourceDao;

    @Override
    public void init() {
        dao = new RessourceDao();
        sequenceDao = new SequenceDao();
        typeRessourceDao = new TypeRessourceDao();
    }

    // Afficher le formulaire de modification
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Ressource ressource = dao.trouverRessourceParId(id);
            
            if (ressource != null) {
                List<Sequence> sequences = sequenceDao.listerSequences();
                List<TypeRessource> types = typeRessourceDao.listerTypes();
                
                request.setAttribute("r", ressource);
                request.setAttribute("sequences", sequences);
                request.setAttribute("types", types);
                
                request.getRequestDispatcher("/WEB-INF/ressource/edit.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/liste-ressources");
            }
            
        } catch (NumberFormatException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/liste-ressources");
        }
    }

    // Traiter la modification
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            int idRess = Integer.parseInt(request.getParameter("idRess"));
            String niveauCompetence = request.getParameter("niveauCompetence");
            String dateMajStr = request.getParameter("dateMaj");
            int idType = Integer.parseInt(request.getParameter("idType"));
            int idSeq = Integer.parseInt(request.getParameter("idSeq"));

            // Créer l'objet Ressource
            Ressource ressource = new Ressource();
            ressource.setIdRess(idRess);
            ressource.setNiveauCompetence(niveauCompetence);
            
            if (dateMajStr != null && !dateMajStr.isEmpty()) {
                ressource.setDateMaj(LocalDate.parse(dateMajStr));
            }
            
            TypeRessource type = new TypeRessource();
            type.setIdTypRess(idType);
            ressource.setTypeRessource(type);
            
            Sequence sequence = new Sequence();
            sequence.setIdSeq(idSeq);
            ressource.setSequence(sequence);

            // Modifier en base
            boolean ok = dao.modifierRessource(ressource);

            if (ok) {
                response.sendRedirect(request.getContextPath() + "/liste-ressources");
            } else {
                request.setAttribute("erreur", "Erreur lors de la modification");
                doGet(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("erreur", "Format de données invalide");
            doGet(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erreur", "Erreur base de données");
            doGet(request, response);
        }
    }
}