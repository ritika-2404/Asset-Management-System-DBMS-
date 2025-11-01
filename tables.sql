-- Departments Table
CREATE TABLE Departments (
    department_id NUMBER PRIMARY KEY,
    department_name VARCHAR2(50),
    manager_id NUMBER
);

-- Employees Table
CREATE TABLE Employees (
    employee_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50),
    last_name VARCHAR2(50),
    email VARCHAR2(100),
    department_id NUMBER REFERENCES Departments(department_id)
);

-- Assets Table
CREATE TABLE Assets (
    asset_id NUMBER PRIMARY KEY,
    asset_name VARCHAR2(100),
    category VARCHAR2(50),
    purchase_date DATE,
    cost NUMBER,
    depreciation_rate NUMBER,
    current_value NUMBER,
    status VARCHAR2(20)
);

-- Allocations Table
CREATE TABLE Allocations (
    allocation_id NUMBER PRIMARY KEY,
    asset_id NUMBER REFERENCES Assets(asset_id),
    employee_id NUMBER REFERENCES Employees(employee_id),
    allocation_date DATE,
    return_date DATE,
    status VARCHAR2(20)
);

-- Maintenance Table
CREATE TABLE Maintenance (
    maintenance_id NUMBER PRIMARY KEY,
    asset_id NUMBER REFERENCES Assets(asset_id),
    maintenance_date DATE,
    description VARCHAR2(200),
    cost NUMBER
);

-- Audit Trail Table
CREATE TABLE Audit_Trail (
    audit_id NUMBER PRIMARY KEY,
    asset_id NUMBER REFERENCES Assets(asset_id),
    action VARCHAR2(50),
    action_date DATE,
    performed_by VARCHAR2(100)
);