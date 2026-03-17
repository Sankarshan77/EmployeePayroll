<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="model.Employee" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8" />
            <meta name="viewport" content="width=device-width, initial-scale=1.0" />
            <title>Edit Employee | PayrollPro</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
        </head>

        <body>

            <nav class="navbar">
                <a class="navbar-brand" href="${pageContext.request.contextPath}/index.jsp">
                    <div class="logo-icon">💼</div>
                    <div>
                        <h1>PayrollPro</h1><span>Employee Management System</span>
                    </div>
                </a>
                <ul class="navbar-nav">
                    <li><a href="${pageContext.request.contextPath}/index.jsp">➕ Add Employee</a></li>
                    <li><a href="${pageContext.request.contextPath}/ViewEmployeesServlet" class="active">📋 View All</a>
                    </li>
                </ul>
            </nav>

            <div class="container">

                <% Employee emp=(Employee) request.getAttribute("employee"); if (emp==null) {
                    response.sendRedirect(request.getContextPath() + "/ViewEmployeesServlet" ); return; } %>

                    <div class="page-header">
                        <div>
                            <h2>Edit Employee</h2>
                            <p>Update details for <strong>
                                    <%= emp.getName() %>
                                </strong> (ID #<%= emp.getEmpId() %>)</p>
                        </div>
                        <a href="${pageContext.request.contextPath}/ViewEmployeesServlet" class="btn btn-outline">← Back
                            to Employees</a>
                    </div>

                    <% String error=(String) request.getAttribute("error"); if (error !=null && !error.isEmpty()) { %>
                        <div class="alert alert-danger">⚠️ <%= error %>
                        </div>
                        <% } %>

                            <div class="card">
                                <div class="card-header">
                                    <h3>✏️ Update Employee Details</h3>
                                    <span class="emp-id-badge">ID #<%= emp.getEmpId() %></span>
                                </div>
                                <div class="card-body">
                                    <form action="${pageContext.request.contextPath}/UpdateEmployeeServlet"
                                        method="post" id="editForm">
                                        <input type="hidden" name="empId" value="<%= emp.getEmpId() %>" />

                                        <div class="form-grid">
                                            <div class="form-group">
                                                <label for="name">Full Name</label>
                                                <input type="text" id="name" name="name" class="form-control"
                                                    value="<%= emp.getName() %>" required maxlength="100" />
                                            </div>

                                            <div class="form-group">
                                                <label for="department">Department</label>
                                                <select id="department" name="department" class="form-control" required>
                                                    <% String[] depts={"Engineering", "Human Resources" , "Finance"
                                                        , "Marketing" , "Operations" , "Sales" , "Administration"
                                                        , "IT Support" , "Legal" }; for (String d : depts) { String
                                                        sel=d.equals(emp.getDepartment()) ? "selected" : "" ; %>
                                                        <option value="<%= d %>" <%=sel %>><%= d %>
                                                        </option>
                                                        <% } %>
                                                </select>
                                            </div>

                                            <div class="form-group">
                                                <label for="basic_salary">Basic Salary (₹)</label>
                                                <input type="number" id="basic_salary" name="basic_salary"
                                                    class="form-control" value="<%= emp.getBasicSalary() %>" min="1"
                                                    step="0.01" required oninput="calcSalary()" />
                                                <span class="form-hint">HRA and DA will be recalculated
                                                    automatically.</span>
                                            </div>
                                        </div>

                                        <div class="salary-preview" id="salaryPreview">
                                            <h4>📊 Updated Salary Breakdown</h4>
                                            <div class="salary-grid">
                                                <div class="salary-item">
                                                    <div class="s-label">Basic Salary</div>
                                                    <div class="s-value" id="prev-basic">₹<%= String.format("%,.2f",
                                                            emp.getBasicSalary()) %>
                                                    </div>
                                                </div>
                                                <div class="salary-item">
                                                    <div class="s-label">HRA (20%)</div>
                                                    <div class="s-value" id="prev-hra">₹<%= String.format("%,.2f",
                                                            emp.getHra()) %>
                                                    </div>
                                                </div>
                                                <div class="salary-item">
                                                    <div class="s-label">DA (10%)</div>
                                                    <div class="s-value" id="prev-da">₹<%= String.format("%,.2f",
                                                            emp.getDa()) %>
                                                    </div>
                                                </div>
                                                <div class="salary-item gross">
                                                    <div class="s-label">Gross Salary</div>
                                                    <div class="s-value" id="prev-gross">₹<%= String.format("%,.2f",
                                                            emp.getGrossSalary()) %>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-footer">
                                            <button type="submit" class="btn btn-success">💾 Save Changes</button>
                                            <a href="${pageContext.request.contextPath}/ViewEmployeesServlet"
                                                class="btn btn-outline">Cancel</a>
                                        </div>
                                    </form>
                                </div>
                            </div>

            </div>

            <footer class="footer">&copy; 2025 PayrollPro &mdash; Employee Payroll Management System</footer>

            <script>
                function fmt(n) { return '₹' + Number(n).toLocaleString('en-IN', { minimumFractionDigits: 2, maximumFractionDigits: 2 }); }
                function calcSalary() {
                    const basic = parseFloat(document.getElementById('basic_salary').value);
                    if (!basic || basic <= 0) return;
                    const hra = basic * 0.20;
                    const da = basic * 0.10;
                    const gross = basic + hra + da;
                    document.getElementById('prev-basic').textContent = fmt(basic);
                    document.getElementById('prev-hra').textContent = fmt(hra);
                    document.getElementById('prev-da').textContent = fmt(da);
                    document.getElementById('prev-gross').textContent = fmt(gross);
                }
            </script>

        </body>

        </html>