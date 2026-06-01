package ci.pct.activite;

import java.io.IOException;
import java.time.LocalDate;

import ci.pct.acc.AnneeAcademiqueDao;
import ci.pct.donnees.Activite;
import ci.pct.donnees.AnneeAcademique;
import ci.pct.donnees.Enseignant;
import ci.pct.enums.TypeActivite;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/create-activite")
public class CreateActivite extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // OUVRIR LE FORMULAIRE
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            ActiviteDao dao =
                    new ActiviteDao();

            AnneeAcademiqueDao aaDao =
                    new AnneeAcademiqueDao();

            request.setAttribute(
                    "listeEnseignant",
                    dao.listeEnseignants());

            request.setAttribute(
                    "listeAnnee",
                    aaDao.listeAnnee());

            request.setAttribute(
                    "listeTypeActivite",
                    TypeActivite.values());

            request.getRequestDispatcher(
                    "/WEB-INF/activite/form.jsp")
                    .forward(request, response);

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    // ENREGISTRER ACTIVITE
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String dateAct =
                    request.getParameter("dateAct");

            String vHor =
                    request.getParameter("vHor");

            String idEns =
                    request.getParameter("idEns");

            String typeAct =
                    request.getParameter("typeActivite");

            String idAnnee =
                    request.getParameter("idAnnee");

            Activite act =
                    new Activite();

            act.setDateAct(
                    LocalDate.parse(dateAct));

            act.setVHor(
                    Double.parseDouble(vHor));

            // Enseignant
            Enseignant e =
                    new Enseignant();

            e.setIdEns(
                    Integer.parseInt(idEns));

            act.setEnseignant(e);

            // Type activité
            act.setTypeActivite(
                    TypeActivite.valueOf(typeAct));

            // Année académique
            AnneeAcademique aa =
                    new AnneeAcademique();

            aa.setIdAnnee(
                    Integer.parseInt(idAnnee));

            act.setAnneeAcademique(aa);

            // Sauvegarde
            ActiviteDao dao =
                    new ActiviteDao();

            dao.ajouterActivite(act);

            response.sendRedirect(
                    request.getContextPath()
                    + "/liste-activite");

        } catch(Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "erreur",
                    e.getMessage());

            doGet(request, response);
        }
    }
}