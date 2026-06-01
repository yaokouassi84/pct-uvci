package ci.pct.cours;

import java.io.IOException;

import ci.pct.donnees.Cours;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/edit-cours")
public class EditCours extends HttpServlet {

    private CoursDao dao;

    @Override
    public void init() {
        dao = new CoursDao();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id =
                    Integer.parseInt(
                            request.getParameter("id"));

            Cours cours =
                    dao.findById(id);

            request.setAttribute(
                    "cours",
                    cours);

            request.getRequestDispatcher(
                    "/WEB-INF/cours/detail.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();
        }
    }
}