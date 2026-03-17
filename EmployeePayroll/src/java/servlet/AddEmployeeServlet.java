package servlet;

import dao.EmployeeDAO;
import model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/AddEmployeeServlet")
public class AddEmployeeServlet extends HttpServlet {
    private final EmployeeDAO dao = new EmployeeDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String name = request.getParameter("name").trim();
            String department = request.getParameter("department").trim();
            double basic = Double.parseDouble(request.getParameter("basic_salary").trim());

            Employee emp = new Employee();
            emp.setName(name);
            emp.setDepartment(department);
            emp.setBasicSalary(basic);
            emp.calculateSalaries();

            if (dao.addEmployee(emp)) {
                response.sendRedirect(request.getContextPath() + "/ViewEmployeesServlet?msg=Employee+added+successfully");
            } else {
                request.setAttribute("error", "Failed to add employee.");
                request.getRequestDispatcher("/index.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Invalid inputs or database error.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
    }
}
