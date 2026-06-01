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
import ci.pct.depart.DepartementDao;
import ci.pct.donnees.Enseignant;
import ci.pct.enums.Grade;
import ci.pct.enums.Statut;

@WebServlet("/update-enseignant")
public class UpdateEnseignant extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EnseignantDao enseignantDao;
    private DepartementDao departementDao;

    @Override
    public void init() {
        enseignantDao = new EnseignantDao();
        departementDao = new DepartementDao();
    }

    // Afficher le formulaire de modification
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Enseignant ens = enseignantDao.trouverEnseignantParId(id);
            List<Departement> departements = departementDao.listerDepartements();

            request.setAttribute("enseignant", ens);
            request.setAttribute("listeDepartements", departements);
            request.getRequestDispatcher("/WEB-INF/enseignant/edit.jsp").forward(request, response);

        } catch (NumberFormatException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/liste-enseignants");
        }
    }

    // Traiter la modification
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            int idEns = Integer.parseInt(request.getParameter("idEns"));
            String nom = request.getParameter("nom");
            String pnom = request.getParameter("pnom");
            String tel = request.getParameter("tel");
            Double txHoraire = Double.parseDouble(request.getParameter("txHoraire"));
            String gradeStr = request.getParameter("grade");
            String statutStr = request.getParameter("statut");
            String libelleDepartement = request.getParameter("libelleDepartement");

            Enseignant ens = new Enseignant();
            ens.setIdEns(idEns);
            ens.setNom(nom);
            ens.setPnom(pnom);
            ens.setTel(tel);
            ens.setTxHoraire(txHoraire);
            ens.setGrade(Grade.valueOf(gradeStr));
            ens.setStatut(Statut.valueOf(statutStr));

            boolean ok = enseignantDao.modifierEnseignantAvecDepartement(ens, libelleDepartement);

            if (ok) {
                response.sendRedirect(request.getContextPath() + "/liste-enseignants");
            } else {
                request.setAttribute("erreur", "Erreur lors de la modification");
                List<Departement> departements = departementDao.listerDepartements();
                request.setAttribute("listeDepartements", departements);
                request.setAttribute("enseignant", ens);
                request.getRequestDispatcher("/WEB-INF/enseignant/edit.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/liste-enseignants");
        }
    }
}