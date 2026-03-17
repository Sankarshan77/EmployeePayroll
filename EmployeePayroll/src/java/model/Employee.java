package model;

public class Employee {

    private int empId;
    private String name;
    private String department;
    private double basicSalary;
    private double hra;
    private double da;
    private double grossSalary;

    public Employee() {}

    public Employee(int empId, String name, String department, double basicSalary, double hra, double da, double grossSalary) {
        this.empId = empId;
        this.name = name;
        this.department = department;
        this.basicSalary = basicSalary;
        this.hra = hra;
        this.da = da;
        this.grossSalary = grossSalary;
    }

    public int getEmpId() { return empId; }
    public void setEmpId(int empId) { this.empId = empId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public double getBasicSalary() { return basicSalary; }
    public void setBasicSalary(double basicSalary) { this.basicSalary = basicSalary; }

    public double getHra() { return hra; }
    public void setHra(double hra) { this.hra = hra; }

    public double getDa() { return da; }
    public void setDa(double da) { this.da = da; }

    public double getGrossSalary() { return grossSalary; }
    public void setGrossSalary(double grossSalary) { this.grossSalary = grossSalary; }

    public void calculateSalaries() {
        this.hra = this.basicSalary * 0.20;
        this.da = this.basicSalary * 0.10;
        this.grossSalary = this.basicSalary + this.hra + this.da;
    }
}
