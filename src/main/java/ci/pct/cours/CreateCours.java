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

@WebServlet("/create-cours")
public class CreateCours extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private CoursDao dao;

    @Override
    public void init() {
        dao = new CoursDao();
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Cours cours = new Cours();

            cours.setNbreHeuresBase(
                    new BigDecimal(
                            request.getParameter("nbreHeuresBase")));

            cours.setNombreCrct(
                    Integer.parseInt(
                            request.getParameter("nombreCrct")));

            cours.setVolumeHoraire(
                    new BigDecimal(
                            request.getParameter("volumeHoraire")));

            Specialite sp = new Specialite();
            sp.setIdSpec(
                    Integer.parseInt(
                            request.getParameter("idSpec")));
            cours.setSpecialite(sp);

            Semestre sem = new Semestre();
            sem.setIdSem(
                    Integer.parseInt(
                            request.getParameter("idSem")));
            cours.setSemestre(sem);

            Enseignant ens = new Enseignant();
            ens.setIdEns(
                    Integer.parseInt(
                            request.getParameter("idEns")));
            cours.setEnseignant(ens);

            dao.ajouterCours(cours);

            response.sendRedirect("liste-cours");

        } catch (Exception e) {

            e.printStackTrace();
        }
    }
}