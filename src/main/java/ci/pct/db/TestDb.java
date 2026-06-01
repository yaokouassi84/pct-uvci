package ci.pct.db;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;

@WebServlet("/test-db")
public class TestDb extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public TestDb() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {

            // TEST CONNEXION
            Connection con =
                    DbConnexion.getConnection();

            if(con != null) {

                response.getWriter().println("""

                    <h1 style='color:green'>
                        ✅ Connexion MySQL réussie
                    </h1>

                """);

                con.close();

            } else {

                response.getWriter().println("""

                    <h1 style='color:red'>
                        ❌ Connexion échouée
                    </h1>

                """);
            }

        } catch (Exception e) {

            response.getWriter().println("""

                <h1 style='color:red'>
                    ❌ Erreur serveur
                </h1>

            """);

            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}