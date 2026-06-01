package ci.pct.enseignant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import ci.pct.depart.Departement;
import ci.pct.donnees.Enseignant;
import ci.pct.donnees.Utilisateur;
import ci.pct.enums.Grade;
import ci.pct.enums.Statut;

@WebServlet("/ajouter-enseignant")
public class AjouterEnseignantServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EnseignantDao dao;

    @Override
    public void init() {
        dao = new EnseignantDao();
    }

    // AFFICHAGE DU FORMULAIRE
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // Charger la liste des utilisateurs pour le menu déroulant
            List<Utilisateur> utilisateurs = dao.listerUtilisateurs();
            request.setAttribute("listeUtilisateurs", utilisateurs);
            
            // Charger la liste des départements pour le menu déroulant
            List<Departement> departements = dao.listerDepartements();
            request.setAttribute("listeDepartements", departements);
            
            // Ajouter les énumérations pour les autres select
            request.setAttribute("grades", Grade.values());
            request.setAttribute("statuts", Statut.values());
            
            request.getRequestDispatcher("/WEB-INF/enseignant/form.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erreur", "Erreur lors du chargement des données: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/enseignant/form.jsp").forward(request, response);
        }
    }

    // TRAITEMENT DU FORMULAIRE
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // Récupérer les paramètres du formulaire
            String nom = request.getParameter("nom");
            String pnom = request.getParameter("pnom");
            String tel = request.getParameter("tel");
            String txHoraireStr = request.getParameter("txHoraire");
            String gradeStr = request.getParameter("grade");
            String statutStr = request.getParameter("statut");
            String emailUtilisateur = request.getParameter("emailUtilisateur");
            String libelleDepartement = request.getParameter("libelleDepartement");
            
            // Validation
            if (nom == null || nom.trim().isEmpty() ||
                pnom == null || pnom.trim().isEmpty() ||
                txHoraireStr == null || txHoraireStr.trim().isEmpty() ||
                gradeStr == null || statutStr == null ||
                emailUtilisateur == null || emailUtilisateur.trim().isEmpty() ||
                libelleDepartement == null || libelleDepartement.trim().isEmpty()) {
                
                request.setAttribute("erreur", "Tous les champs obligatoires doivent être remplis");
                doGet(request, response);
                return;
            }
            
            double txHoraire = Double.parseDouble(txHoraireStr);
            
            // Créer l'objet Enseignant
            Enseignant enseignant = new Enseignant();
            enseignant.setNom(nom.trim());
            enseignant.setPnom(pnom.trim());
            enseignant.setTel(tel.trim());
            enseignant.setTxHoraire(txHoraire);
            enseignant.setGrade(Grade.valueOf(gradeStr));
            enseignant.setStatut(Statut.valueOf(statutStr));
            
            // Appeler la méthode d'ajout du DAO
            boolean success = dao.ajouterEnseignant(enseignant, emailUtilisateur.trim(), libelleDepartement.trim());
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/liste-enseignants?success=added");
            } else {
                request.setAttribute("erreur", "Erreur lors de l'ajout de l'enseignant. Vérifiez que l'email existe.");
                doGet(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("erreur", "Le taux horaire doit être un nombre valide");
            doGet(request, response);
        } catch (IllegalArgumentException e) {
            request.setAttribute("erreur", "Grade ou Statut invalide");
            doGet(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("erreur", "Erreur technique: " + e.getMessage());
            doGet(request, response);
        }
    }
}