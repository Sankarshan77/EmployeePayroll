package servlet;

import dao.EmployeeDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/DeleteEmployeeServlet")
public class DeleteEmployeeServlet extends HttpServlet {
    private final EmployeeDAO dao = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int empId = Integer.parseInt(request.getParameter("empId"));
            dao.deleteEmployee(empId);
            response.sendRedirect(request.getContextPath() + "/ViewEmployeesServlet?msg=Employee+deleted+successfully");
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/ViewEmployeesServlet");
        }
    }
}
