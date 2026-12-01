--Create a new database named "CompanyDB."
create database CompanyDB
--Create a schema named "Sales" within the "CompanyDB" database.
go
create schema Sales
go
create sequence Sales.id_on
start with 1
increment by 1;
--Create a table named "employees" with columns: 
create table Sales.employees(
employee_id int primary key
default(next value for Sales.id_on),
first_name VARCHAR(20),
last_name VARCHAR(20),
salary DECIMAL
);
--Within the "Sales" schema.
--Alter the "employees" table to add a new column named "hire_date" with the data type DATE.
alter table Sales.employees add hire_date date
--Add mock data to this table using Mockaroo.
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Maressa', 'Dossantos', 7009.73, '1997-12-27');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Fiona', 'Sterrie', 3004.44, '1998-09-06');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Liam', 'Ollington', 7845.13, '2003-06-04');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Austina', 'Hirsch', 3451.72, '2006-10-05');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Brandea', 'Salvidge', 8659.98, '2003-05-22');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Aridatha', 'MacQuaker', 7102.48, '1993-01-13');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Felix', 'Seebright', 6041.61, '1993-07-11');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Joachim', 'Shaylor', 9735.03, '2000-12-13');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Solomon', 'Willarton', 8956.01, '1994-04-30');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Jakie', 'Fenech', 6408.06, '1999-07-14');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Neile', 'Coomes', 4515.34, '1995-10-19');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Derick', 'Govenlock', 6562.38, '2000-07-21');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Lavena', 'Pullinger', 7925.15, '2006-09-08');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Olag', 'MacLeese', 8518.69, '2009-10-30');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Clare', 'Alliban', 5203.98, '1999-03-17');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Kordula', 'Janic', 5055.80, '2002-11-23');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Lambert', 'Frost', 3086.15, '2002-10-16');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Bald', 'Rigglesford', 6858.27, '2008-10-31');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Ellsworth', 'McRannell', 9817.87, '1995-04-28');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Lanie', 'Smallshaw', 5694.40, '1999-10-10');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Shawn', 'Victoria', 5899.70, '1993-06-04');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Rosabelle', 'McQuillin', 3571.47, '2009-09-17');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Ainslee', 'Vermer', 4595.85, '1997-03-11');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Doloritas', 'Dutton', 4954.03, '2004-08-30');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Emalee', 'Sommerlie', 7900.02, '2001-09-11');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Eveleen', 'Statter', 3514.64, '2005-05-10');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Barnaby', 'Hallifax', 9709.08, '2001-07-25');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Zilvia', 'Brookz', 3883.51, '2009-08-12');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Amitie', 'Marie', 9569.29, '2001-04-19');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Sargent', 'Dudney', 9716.54, '1998-03-15');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Marmaduke', 'Nutbean', 8557.46, '1993-10-09');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Jasmina', 'Pickavance', 7012.62, '2007-04-13');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Austen', 'Eisikowitch', 5590.45, '1995-11-25');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Carole', 'Jecock', 3353.93, '2002-02-12');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Charline', 'Debrett', 6823.01, '2004-09-15');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Renee', 'Surtees', 5930.50, '2006-12-09');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Evin', 'De Vere', 4263.13, '2008-06-13');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Dev', 'Ricciardi', 4745.12, '2002-09-07');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Vickie', 'Deathridge', 5490.86, '2010-02-13');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Daphna', 'Poles', 7305.28, '1992-02-26');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Melisandra', 'Benedidick', 5376.20, '2010-08-29');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Aurilia', 'Ottewill', 4680.09, '2010-04-19');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Ambrosius', 'Margrem', 3608.86, '2006-12-29');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Jamison', 'Issacson', 6405.72, '2001-08-30');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Lucretia', 'Crayk', 7110.47, '2006-04-17');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Beck', 'Klesse', 7796.20, '2009-10-02');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Leonhard', 'Bice', 5451.53, '2007-01-31');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Yoko', 'Sapey', 3365.59, '1996-10-09');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Rip', 'Bunney', 9648.02, '2005-06-12');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Sonnie', 'Linny', 7925.20, '1992-11-16');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Reiko', 'O''Lyhane', 3944.12, '2008-06-14');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Rosabella', 'Brader', 5496.55, '2001-03-22');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Cornie', 'Mc Combe', 8654.05, '2008-07-30');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Vi', 'Bridger', 3283.98, '2006-11-28');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Delmer', 'Cherry', 8439.01, '2010-08-09');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Milty', 'Hissie', 9690.54, '1996-09-05');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Camella', 'Jedraszek', 9981.16, '1998-12-13');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Chicky', 'Wands', 5275.29, '1996-07-09');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Kissee', 'Treadgear', 9798.26, '1998-01-10');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Ettie', 'Bromet', 4229.38, '1992-05-24');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Patton', 'Renison', 5248.47, '1994-11-09');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Guendolen', 'Klimmek', 9278.30, '1994-08-31');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Johnath', 'Meneely', 5589.17, '2002-02-20');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Mort', 'Openshaw', 8600.17, '1992-11-03');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Adriano', 'Riggert', 3412.61, '2003-07-25');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Konstanze', 'Fulle', 8139.36, '1998-02-22');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Sherm', 'Scarlon', 9504.76, '2000-03-26');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Nichole', 'Droghan', 3905.44, '2003-11-14');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Berni', 'Ruddell', 9347.19, '1993-12-04');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Madelyn', 'Coggeshall', 3460.75, '2005-10-25');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Venus', 'Kibbe', 5933.11, '2009-05-10');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Lonnie', 'Avrasin', 5321.17, '2001-11-08');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Morris', 'Flacke', 9941.78, '2000-04-27');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Otho', 'Piddocke', 7587.89, '1999-04-13');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Giulia', 'Junes', 8390.46, '2006-01-05');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Roger', 'Spurdle', 7982.19, '1993-12-30');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Shelbi', 'Mora', 9489.60, '1993-11-04');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Corrie', 'Wickersley', 5988.64, '2007-08-17');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Thorn', 'Jeaves', 3771.47, '1991-08-14');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Dore', 'Bartolacci', 9844.02, '1990-12-24');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Margalo', 'Bowfin', 9888.01, '2008-04-26');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Beatriz', 'Sanpher', 8677.67, '1994-03-16');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Rhiamon', 'Goodspeed', 8602.87, '2009-11-24');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Pren', 'MacDavitt', 7560.75, '2000-07-18');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Henrietta', 'McAughtrie', 3276.41, '1999-08-11');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Schuyler', 'Stoddart', 8199.16, '1994-04-22');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Gerald', 'Lisciandro', 5679.86, '2007-01-02');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Miriam', 'Jaulme', 4389.49, '1991-07-14');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Lazaro', 'Gouldthorp', 8086.93, '2006-02-27');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Nonnah', 'Karet', 9446.40, '1998-08-17');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Candida', 'Giacobbo', 3681.09, '2001-08-19');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Ernest', 'Redwin', 3766.07, '1994-11-07');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Selina', 'Antowski', 6568.25, '2006-11-18');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Elvina', 'Baldi', 7200.91, '2005-09-26');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Brandise', 'Joynson', 6269.51, '1996-07-16');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Jerrilyn', 'Elsey', 3706.10, '2003-04-06');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Katleen', 'Gritsaev', 9579.40, '1996-08-09');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Steffane', 'Feedham', 8634.25, '1991-07-24');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Corliss', 'Speakman', 4634.37, '2006-05-12');
INSERT INTO Sales.employees (first_name, last_name, salary, hire_date) VALUES ('Allister', 'Ganders', 6829.53, '2009-05-27');
