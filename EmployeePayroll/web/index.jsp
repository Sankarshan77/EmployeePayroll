<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Add Employee | PayrollPro</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" />
    </head>

    <body>

        <nav class="navbar">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/index.jsp">
                <div class="logo-icon">💼</div>
                <div>
                    <h1>PayrollPro</h1>
                    <span>Employee Management System</span>
                </div>
            </a>
            <ul class="navbar-nav">
                <li><a href="${pageContext.request.contextPath}/index.jsp" class="active">➕ Add Employee</a></li>
                <li><a href="${pageContext.request.contextPath}/ViewEmployeesServlet">📋 View All</a></li>
            </ul>
        </nav>

        <div class="container">

            <div class="page-header">
                <div>
                    <h2>Add New Employee</h2>
                    <p>Fill in the details below. Salary components are calculated automatically.</p>
                </div>
                <a href="${pageContext.request.contextPath}/ViewEmployeesServlet" class="btn btn-outline">← Back to
                    Employees</a>
            </div>

            <% String error=(String) request.getAttribute("error"); if (error !=null && !error.isEmpty()) { %>
                <div class="alert alert-danger">⚠️ <%= error %>
                </div>
                <% } %>

                    <div class="card">
                        <div class="card-header">
                            <h3>👤 Employee Details</h3>
                        </div>
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/AddEmployeeServlet" method="post"
                                id="addForm">
                                <div class="form-grid">
                                    <div class="form-group">
                                        <label for="name">Full Name</label>
                                        <input type="text" id="name" name="name" class="form-control"
                                            placeholder="e.g. Arjun Sharma" required maxlength="100" />
                                    </div>

                                    <div class="form-group">
                                        <label for="department">Department</label>
                                        <select id="department" name="department" class="form-control" required>
                                            <option value="" disabled selected>Select department</option>
                                            <option value="Engineering">Engineering</option>
                                            <option value="Human Resources">Human Resources</option>
                                            <option value="Finance">Finance</option>
                                            <option value="Marketing">Marketing</option>
                                            <option value="Operations">Operations</option>
                                            <option value="Sales">Sales</option>
                                            <option value="Administration">Administration</option>
                                            <option value="IT Support">IT Support</option>
                                            <option value="Legal">Legal</option>
                                        </select>
                                    </div>

                                    <div class="form-group">
                                        <label for="basic_salary">Basic Salary (₹)</label>
                                        <input type="number" id="basic_salary" name="basic_salary" class="form-control"
                                            placeholder="e.g. 50000" min="1" step="0.01" required
                                            oninput="calcSalary()" />
                                        <span class="form-hint">HRA and DA are auto-calculated from this value.</span>
                                    </div>
                                </div>

                                <div class="salary-preview" id="salaryPreview" style="display:none;">
                                    <h4>📊 Salary Breakdown Preview</h4>
                                    <div class="salary-grid">
                                        <div class="salary-item">
                                            <div class="s-label">Basic Salary</div>
                                            <div class="s-value" id="prev-basic">₹0</div>
                                        </div>
                                        <div class="salary-item">
                                            <div class="s-label">HRA (20%)</div>
                                            <div class="s-value" id="prev-hra">₹0</div>
                                        </div>
                                        <div class="salary-item">
                                            <div class="s-label">DA (10%)</div>
                                            <div class="s-value" id="prev-da">₹0</div>
                                        </div>
                                        <div class="salary-item gross">
                                            <div class="s-label">Gross Salary</div>
                                            <div class="s-value" id="prev-gross">₹0</div>
                                        </div>
                                    </div>
                                </div>

                                <div class="form-footer">
                                    <button type="submit" class="btn btn-primary">✅ Add Employee</button>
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
                if (!basic || basic <= 0) { document.getElementById('salaryPreview').style.display = 'none'; return; }
                const hra = basic * 0.20;
                const da = basic * 0.10;
                const gross = basic + hra + da;
                document.getElementById('prev-basic').textContent = fmt(basic);
                document.getElementById('prev-hra').textContent = fmt(hra);
                document.getElementById('prev-da').textContent = fmt(da);
                document.getElementById('prev-gross').textContent = fmt(gross);
                document.getElementById('salaryPreview').style.display = 'block';
            }
        </script>

    </body>

    </html>