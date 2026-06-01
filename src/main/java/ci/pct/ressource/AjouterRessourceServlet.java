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

@WebServlet("/AjouterRessourceServlet")
public class AjouterRessourceServlet extends HttpServlet {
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

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Sequence> sequences = sequenceDao.listerSequences();
            List<TypeRessource> types = typeRessourceDao.listerTypes();
            
            request.setAttribute("sequences", sequences);
            request.setAttribute("types", types);
            
            request.getRequestDispatcher("/WEB-INF/ressource/form.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/liste-ressources");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            // Récupérer les paramètres de la ressource
            String niveauCompetence = request.getParameter("niveauCompetence");
            String dateCreationStr = request.getParameter("dateCreation");
            String dateMajStr = request.getParameter("dateMaj");
            
            // Récupérer ou créer le type de ressource
            int idType;
            String nouveauType = request.getParameter("nouveauType");
            
            if (nouveauType != null && !nouveauType.trim().isEmpty()) {
                // Créer un nouveau type
                TypeRessource newType = new TypeRessource();
                newType.setLibelle(nouveauType);
                idType = typeRessourceDao.ajouterType(newType);
            } else {
                // Utiliser un type existant
                idType = Integer.parseInt(request.getParameter("idType"));
            }
            
            // Récupérer ou créer la séquence
            int idSeq;
            String nouvelleSequence = request.getParameter("nouvelleSequence");
            
            if (nouvelleSequence != null && !nouvelleSequence.trim().isEmpty()) {
                // Créer une nouvelle séquence
                Sequence newSeq = new Sequence();
                newSeq.setTitreSequence(nouvelleSequence);
                newSeq.setDescriptionSequence(request.getParameter("descriptionSequence"));
                idSeq = sequenceDao.ajouterSequence(newSeq);
            } else {
                // Utiliser une séquence existante
                idSeq = Integer.parseInt(request.getParameter("idSeq"));
            }

            // Créer la ressource
            Ressource ressource = new Ressource();
            ressource.setNiveauCompetence(niveauCompetence);
            ressource.setDateCreation(LocalDate.parse(dateCreationStr));
            
            if (dateMajStr != null && !dateMajStr.isEmpty()) {
                ressource.setDateMaj(LocalDate.parse(dateMajStr));
            }
            
            TypeRessource type = new TypeRessource();
            type.setIdTypRess(idType);
            ressource.setTypeRessource(type);
            
            Sequence sequence = new Sequence();
            sequence.setIdSeq(idSeq);
            ressource.setSequence(sequence);

            // Ajouter en base
            boolean ok = dao.ajouterRessource(ressource);

            if (ok) {
                response.sendRedirect(request.getContextPath() + "/liste-ressources");
            } else {
                request.setAttribute("erreur", "Erreur lors de l'ajout");
                doGet(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("erreur", "Format de données invalide");
            doGet(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erreur", "Erreur base de données: " + e.getMessage());
            doGet(request, response);
        }
    }
}