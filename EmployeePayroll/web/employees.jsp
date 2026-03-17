<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List, model.Employee" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8" />
            <meta name="viewport" content="width=device-width, initial-scale=1.0" />
            <title>Employees | PayrollPro</title>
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

                <% List<Employee> employees = (List<Employee>) request.getAttribute("employees");
                        int total = (employees != null) ? employees.size() : 0;
                        double totalBasic = 0, totalGross = 0;
                        if (employees != null) {
                        for (Employee e : employees) { totalBasic += e.getBasicSalary(); totalGross +=
                        e.getGrossSalary(); }
                        }
                        %>

                        <div class="page-header">
                            <div>
                                <h2>Employee Directory</h2>
                                <p>Showing all <%= total %> registered employees.</p>
                            </div>
                            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary">➕ Add
                                Employee</a>
                        </div>

                        <% String successMsg=(String) request.getAttribute("successMsg"); if (successMsg !=null &&
                            !successMsg.isEmpty()) { %>
                            <div class="alert alert-success">✅ <%= successMsg %>
                            </div>
                            <% } %>

                                <div class="stats-strip">
                                    <div class="stat-card">
                                        <div class="stat-icon blue">👥</div>
                                        <div>
                                            <div class="stat-label">Total Employees</div>
                                            <div class="stat-value">
                                                <%= total %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="stat-card">
                                        <div class="stat-icon green">💰</div>
                                        <div>
                                            <div class="stat-label">Total Basic</div>
                                            <div class="stat-value">₹<%= String.format("%,.0f", totalBasic) %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="stat-card">
                                        <div class="stat-icon amber">📊</div>
                                        <div>
                                            <div class="stat-label">Total Gross</div>
                                            <div class="stat-value">₹<%= String.format("%,.0f", totalGross) %>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="stat-card">
                                        <div class="stat-icon purple">💎</div>
                                        <div>
                                            <div class="stat-label">Avg Gross</div>
                                            <div class="stat-value">₹<%= total> 0 ? String.format("%,.0f", totalGross /
                                                    total) : "0" %></div>
                                        </div>
                                    </div>
                                </div>

                                <div class="card">
                                    <div class="card-header">
                                        <h3>📋 Employee Records</h3>
                                        <div class="search-wrap">
                                            <span class="search-icon">🔍</span>
                                            <input type="text" id="searchInput" class="search-input"
                                                placeholder="Search by name or department…" oninput="filterTable()" />
                                        </div>
                                    </div>

                                    <% if (employees==null || employees.isEmpty()) { %>
                                        <div class="empty-state">
                                            <div class="empty-icon">🗂️</div>
                                            <h3>No employees found</h3>
                                            <p>Get started by <a
                                                    href="${pageContext.request.contextPath}/index.jsp">adding the first
                                                    employee</a>.</p>
                                        </div>
                                        <% } else { %>
                                            <div class="table-wrap">
                                                <table id="empTable">
                                                    <thead>
                                                        <tr>
                                                            <th>ID</th>
                                                            <th>Name</th>
                                                            <th>Department</th>
                                                            <th>Basic Salary</th>
                                                            <th>HRA (20%)</th>
                                                            <th>DA (10%)</th>
                                                            <th>Gross Salary</th>
                                                            <th>Actions</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% for (Employee emp : employees) { %>
                                                            <tr>
                                                                <td><span class="emp-id-badge">#<%= emp.getEmpId() %>
                                                                            </span></td>
                                                                <td class="emp-name">
                                                                    <%= emp.getName() %>
                                                                </td>
                                                                <td><span class="dept-badge">
                                                                        <%= emp.getDepartment() %>
                                                                    </span></td>
                                                                <td class="amount">₹<%= String.format("%,.2f",
                                                                        emp.getBasicSalary()) %>
                                                                </td>
                                                                <td class="amount">₹<%= String.format("%,.2f",
                                                                        emp.getHra()) %>
                                                                </td>
                                                                <td class="amount">₹<%= String.format("%,.2f",
                                                                        emp.getDa()) %>
                                                                </td>
                                                                <td class="gross-amount">₹<%= String.format("%,.2f",
                                                                        emp.getGrossSalary()) %>
                                                                </td>
                                                                <td>
                                                                    <div class="action-cell">
                                                                        <a href="${pageContext.request.contextPath}/UpdateEmployeeServlet?empId=<%= emp.getEmpId() %>"
                                                                            class="btn btn-success btn-sm">✏️ Edit</a>
                                                                        <a href="#"
                                                                            onclick="confirmDelete(<%= emp.getEmpId() %>, '<%= emp.getName() %>')"
                                                                            class="btn btn-danger btn-sm">🗑️ Delete</a>
                                                                    </div>
                                                                </td>
                                                            </tr>
                                                            <% } %>
                                                    </tbody>
                                                </table>
                                            </div>
                                            <% } %>
                                </div>
            </div>

            <footer class="footer">&copy; 2025 PayrollPro &mdash; Employee Payroll Management System</footer>

            <script>
                function filterTable() {
                    const term = document.getElementById('searchInput').value.toLowerCase().trim();
                    const rows = document.querySelectorAll('#empTable tbody tr');
                    rows.forEach(row => {
                        const name = row.cells[1] ? row.cells[1].textContent.toLowerCase() : '';
                        const dept = row.cells[2] ? row.cells[2].textContent.toLowerCase() : '';
                        row.style.display = (name.includes(term) || dept.includes(term)) ? '' : 'none';
                    });
                }
                function confirmDelete(empId, empName) {
                    if (confirm('Are you sure you want to delete employee "' + empName + '"?\nThis action cannot be undone.')) {
                        window.location.href = '${pageContext.request.contextPath}/DeleteEmployeeServlet?empId=' + empId;
                    }
                }
            </script>

        </body>

        </html>