package ci.pct.enseignant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

import ci.pct.donnees.Enseignant;

@WebServlet("/details-enseignant")
public class DetailsEnseignant extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EnseignantDao dao;

    @Override
    public void init() {
        dao = new EnseignantDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Enseignant ens = dao.trouverEnseignantParId(id);
            request.setAttribute("enseignant", ens);
            request.getRequestDispatcher("/WEB-INF/enseignant/details.jsp").forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/liste-enseignants");
        }
    }
}