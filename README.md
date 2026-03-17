# 💼 Employee Payroll System (PayrollPro)

A modern **Java Web Application** for managing employee payroll efficiently.
Built using **Java Servlets, JSP, JDBC, and MySQL**, this system automates salary calculations and provides a clean, dashboard-style UI for managing employee records.

---

## 🚀 Features

* ➕ Add new employees with department and salary details
* 🧮 Automatic salary calculation (HRA, DA, Gross Salary)
* 📋 View all employees in a structured table
* ✏️ Edit employee information
* 🗑️ Delete employee records
* 📊 Dashboard with statistics:

  * Total Employees
  * Total Salary
  * Average Salary
* 🔍 Search employees by name or department
* 💻 Clean and modern UI design

---

## 🧠 Salary Calculation Logic

| Component    | Formula             |
| ------------ | ------------------- |
| HRA          | 20% of Basic Salary |
| DA           | 10% of Basic Salary |
| Gross Salary | Basic + HRA + DA    |

---

## 🏗️ Tech Stack

* **Frontend:** HTML, CSS, JavaScript
* **Backend:** Java Servlets, JSP
* **Database:** MySQL
* **Connectivity:** JDBC
* **Server:** Apache Tomcat / GlassFish
* **IDE:** NetBeans

---

## 📁 Project Structure

```
EmployeePayroll
│
├── src/java
│   ├── dao
│   ├── database
│   ├── model
│   └── servlet
│
├── web
│   ├── WEB-INF
│   ├── css
│   ├── index.jsp
│   ├── employees.jsp
│   └── editEmployee.jsp
│
├── nbproject
└── build.xml
```

---

## ⚙️ Setup Instructions

### 1️⃣ Clone the repository

```bash
git clone https://github.com/your-username/employee-payroll-system.git
```

---

### 2️⃣ Setup MySQL Database

```sql
CREATE DATABASE payroll_db;

USE payroll_db;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    department VARCHAR(100),
    basic_salary DOUBLE,
    hra DOUBLE,
    da DOUBLE,
    gross_salary DOUBLE
);
```

---

### 3️⃣ Configure Database Connection

Update your `DBConnection.java`:

```java
String url = "jdbc:mysql://localhost:3306/payroll_db";
String user = "root";
String password = "your_password";
```

---

### 4️⃣ Add MySQL Connector

* Download MySQL Connector JAR
* Add it to NetBeans → **Libraries**

---

### 5️⃣ Run the Project

* Deploy on **Apache Tomcat** or **GlassFish**
* Run project from NetBeans

Open in browser:

```
http://localhost:8080/EmployeePayroll
```

---

## 📸 Screenshots

### ➕ Add Employee

*(Add your screenshot here)*

### 📋 Employee Directory

*(Add your screenshot here)*

### 📊 Dashboard

*(Add your screenshot here)*

---

## 🎯 Future Improvements

* User authentication (Admin login)
* Export payroll reports (PDF/Excel)
* Role-based access system
* REST API integration
* Cloud deployment

---

## 📌 Conclusion

This project demonstrates the implementation of a **full-stack Java web application** with database integration. It provides a practical solution for payroll management and showcases core concepts like MVC architecture, JDBC, and dynamic web development.

---

⭐ If you like this project, consider giving it a star!
