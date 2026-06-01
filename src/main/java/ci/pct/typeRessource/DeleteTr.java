package ci.pct.typeRessource;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import ci.pct.donnees.TypeRessource;


@WebServlet("/delete-tr")
public class DeleteTr extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public DeleteTr() {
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

        int id = Integer.parseInt(request.getParameter("idTypRess"));

        TypeRessource tr = new TypeRessource();
        tr.setIdTypRess(id);

        dao.supprimer(tr);

        response.sendRedirect("listeTypeRessource");
    }
}
