-- Departments
INSERT INTO Departments VALUES (1,'IT',101);
INSERT INTO Departments VALUES (2,'Finance',102);
INSERT INTO Departments VALUES (3,'HR',103);

-- Employees
INSERT INTO Employees VALUES (101,'Alice','Sharma','alice@company.com',1);
INSERT INTO Employees VALUES (102,'Bob','Verma','bob@company.com',2);
INSERT INTO Employees VALUES (103,'Charlie','Rao','charlie@company.com',3);

-- Assets
INSERT INTO Assets VALUES (1,'Laptop Dell XPS','Electronics',TO_DATE('2022-01-10','YYYY-MM-DD'),90000,10,81000,'Active');
INSERT INTO Assets VALUES (2,'Office Chair','Furniture',TO_DATE('2021-03-05','YYYY-MM-DD'),5000,5,4750,'Active');
INSERT INTO Assets VALUES (3,'Printer HP','Electronics',TO_DATE('2020-06-20','YYYY-MM-DD'),20000,15,17000,'Maintenance');

-- Allocations
INSERT INTO Allocations VALUES (1,1,101,TO_DATE('2025-01-15','YYYY-MM-DD'),NULL,'Allocated');
INSERT INTO Allocations VALUES (2,2,103,TO_DATE('2025-02-10','YYYY-MM-DD'),TO_DATE('2025-05-10','YYYY-MM-DD'),'Returned');

-- Maintenance
INSERT INTO Maintenance VALUES (1,3,TO_DATE('2025-03-01','YYYY-MM-DD'),'Replaced ink cartridge',2000);
INSERT INTO Maintenance VALUES (2,1,TO_DATE('2025-04-12','YYYY-MM-DD'),'Battery replaced',4500);

-- Audit Trail
INSERT INTO Audit_Trail VALUES (1,1,'Created',TO_DATE('2022-01-10','YYYY-MM-DD'),'Admin');
INSERT INTO Audit_Trail VALUES (2,1,'Allocated',TO_DATE('2025-01-15','YYYY-MM-DD'),'HR Manager');
INSERT INTO Audit_Trail VALUES (3,3,'Maintenance',TO_DATE('2025-03-01','YYYY-MM-DD'),'Technician');
