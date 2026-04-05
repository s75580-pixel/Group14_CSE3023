import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/GreetingServlet")
public class GreetingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Retrieve the 'name' parameter
        String name = request.getParameter("name");

        // 2. Logic: If null or empty, default to "Guest"
        if (name == null || name.trim().isEmpty()) {
            name = "Guest";
        }

        // 3. Set the name as a request attribute to pass it to JSP
        request.setAttribute("userName", name);

        // 4. Forward the request to greeting.jsp
        request.getRequestDispatcher("greeting.jsp").forward(request, response);
    }
}