package ci.pct.cours;

import java.io.IOException;
import java.math.BigDecimal;

import ci.pct.donnees.Cours;
import ci.pct.donnees.Enseignant;
import ci.pct.donnees.Semestre;
import ci.pct.donnees.Specialite;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/update-cours")
public class UpdateCours extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CoursDao dao;

    @Override
    public void init() {
        dao = new CoursDao();
    }

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // OBJET Cours du package donnees
            Cours cours = new Cours();

            cours.setIdCrs(
                    Integer.parseInt(
                            request.getParameter("idCrs")));

            cours.setNbreHeuresBase(
                    new BigDecimal(
                            request.getParameter("nbreHeuresBase")));

            cours.setNombreCrct(
                    Integer.parseInt(
                            request.getParameter("nombreCrct")));

            cours.setVolumeHoraire(
                    new BigDecimal(
                            request.getParameter("volumeHoraire")));

            Specialite spec = new Specialite();
            spec.setIdSpec(
                    Integer.parseInt(
                            request.getParameter("idSpec")));

            Semestre sem = new Semestre();
            sem.setIdSem(
                    Integer.parseInt(
                            request.getParameter("idSem")));

            Enseignant ens = new Enseignant();
            ens.setIdEns(
                    Integer.parseInt(
                            request.getParameter("idEns")));

            cours.setSpecialite(spec);
            cours.setSemestre(sem);
            cours.setEnseignant(ens);

            // UPDATE
            dao.modifierCours(cours);

            response.sendRedirect(
                    request.getContextPath()
                    + "/liste-cours");

        } catch (Exception e) {

            e.printStackTrace();
        }
    }
}