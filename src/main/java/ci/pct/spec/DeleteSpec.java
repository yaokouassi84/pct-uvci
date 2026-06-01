package ci.pct.spec;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet("/delete-spec")
public class DeleteSpec extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private SpecialiteDao dao;

    public void init() {
        dao = new SpecialiteDao();
    }

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int id =
                Integer.parseInt(
                        request.getParameter("id"));

        dao.supprimerSpecialite(id);

        response.sendRedirect(
                "liste-specialite");
    }

}
