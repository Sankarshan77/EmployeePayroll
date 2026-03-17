package servlet;

import dao.EmployeeDAO;
import model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet {
    private final EmployeeDAO dao = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int empId = Integer.parseInt(request.getParameter("empId"));
            Employee emp = dao.getEmployeeById(empId);
            if (emp != null) {
                request.setAttribute("employee", emp);
                request.getRequestDispatcher("/editEmployee.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/ViewEmployeesServlet");
            }
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/ViewEmployeesServlet");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int empId = Integer.parseInt(request.getParameter("empId").trim());
            String name = request.getParameter("name").trim();
            String department = request.getParameter("department").trim();
            double basic = Double.parseDouble(request.getParameter("basic_salary").trim());

            Employee emp = new Employee();
            emp.setEmpId(empId);
            emp.setName(name);
            emp.setDepartment(department);
            emp.setBasicSalary(basic);
            emp.calculateSalaries();

            if (dao.updateEmployee(emp)) {
                response.sendRedirect(request.getContextPath() + "/ViewEmployeesServlet?msg=Employee+updated+successfully");
            } else {
                request.setAttribute("error", "Failed to update employee.");
                request.setAttribute("employee", emp);
                request.getRequestDispatcher("/editEmployee.jsp").forward(request, response);
            }
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/ViewEmployeesServlet");
        }
    }
}
