package ci.pct.typeRessource;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import ci.pct.donnees.TypeRessource;


@WebServlet("/liste-tr")
public class ListeTr extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public ListeTr() {
        super();
        // TODO Auto-generated constructor stub
    }

    private TypeRessourceDao dao;

    @Override
    public void init() {
        dao = new TypeRessourceDao();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<TypeRessource> liste = dao.listeTr();

        request.setAttribute("listeTypeRessource", liste);

        request.getRequestDispatcher("listeTypeRessource.jsp")
               .forward(request, response);
    }
}
