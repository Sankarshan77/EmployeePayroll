package servlet;

import dao.EmployeeDAO;
import model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewEmployeesServlet")
public class ViewEmployeesServlet extends HttpServlet {
    private final EmployeeDAO dao = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<Employee> employees = dao.getAllEmployees();
            request.setAttribute("employees", employees);

            String msg = request.getParameter("msg");
            if (msg != null && !msg.isEmpty()) {
                request.setAttribute("successMsg", msg);
            }
            request.getRequestDispatcher("/employees.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Failed to fetch employees", e);
        }
    }
}
