package ci.pct.activite;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/liste-activite")
public class ListeActivite extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public ListeActivite() {
        super();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            ActiviteDao dao =
                    new ActiviteDao();

            request.setAttribute(
                    "listeActivite",
                    dao.listeActTypAct());

            RequestDispatcher rd =
                    request.getRequestDispatcher(
                    "/WEB-INF/activite/liste.jsp");

            rd.forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "erreur",
                    e.getMessage());

            request.getRequestDispatcher(
                    "/WEB-INF/erreur.jsp")
                    .forward(request, response);
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}