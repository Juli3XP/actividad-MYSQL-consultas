use employees;
# 1 Conteo General
SELECT COUNT(*) AS total_empleados
FROM employees;
# 2 Salarios Extremos
SELECT MAX(salary) AS salario_maximo,
       MIN(salary) AS salario_minimo
FROM salaries;
#3  Promedio Salarial
SELECT AVG(salary) AS salario_promedio
FROM salaries;
#4 Agrupación por Género
SELECT gender, COUNT(*) AS cantidad
FROM employees
GROUP BY gender;
# 5 Conteo de Cargos
SELECT title, COUNT(*) AS cantidad
FROM titles
GROUP BY title
ORDER BY cantidad DESC;
#6 Filtro de Grupos con HAVING
SELECT title, COUNT(*) AS cantidad
FROM titles
GROUP BY title
HAVING COUNT(*) > 75000;
#7 Agrupación Múltiple
SELECT title, gender, COUNT(*) AS cantidad
FROM titles t
JOIN employees e ON t.emp_no = e.emp_no
GROUP BY title, gender
ORDER BY title, gender;
#8 Nombres de Departamentos
SELECT e.emp_no, e.first_name, d.dept_name
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no
WHERE de.to_date = '9999-01-01';
#9 Empleados de un Departamento Específico
SELECT e.first_name, e.last_name
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no
WHERE d.dept_name = 'Marketing'
  AND de.to_date = '9999-01-01';
  #10 Gerentes Actuales
  SELECT e.emp_no, e.first_name, e.last_name, d.dept_name
FROM employees e
JOIN dept_manager dm ON e.emp_no = dm.emp_no
JOIN departments d ON dm.dept_no = d.dept_no
WHERE dm.to_date = '9999-01-01';
#11 salario por Departamento
SELECT d.dept_name, AVG(s.salary) AS salario_promedio
FROM departments d
JOIN dept_emp de ON d.dept_no = de.dept_no
JOIN salaries s ON de.emp_no = s.emp_no
WHERE de.to_date = '9999-01-01'
  AND s.to_date = '9999-01-01'
GROUP BY d.dept_name;
#12 Historial de Cargos de un Empleado
SELECT title, from_date, to_date
FROM titles
WHERE emp_no = 10006;
#13 Departamentos sin Empleados (LEFT JOIN)
SELECT d.dept_name
FROM departments d
LEFT JOIN dept_emp de ON d.dept_no = de.dept_no
WHERE de.emp_no IS NULL;
# 14 Salario Actual del Empleado
SELECT e.first_name, e.last_name, s.salary
FROM employees e
JOIN salaries s ON e.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01';
#15 Salarios por Encima del Promedio
SELECT e.first_name, e.last_name, s.salary
FROM employees e
JOIN salaries s ON e.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01'
  AND s.salary > (SELECT AVG(salary) FROM salaries);
  #16 Nombres de los Gerentes
  SELECT first_name, last_name
FROM employees
WHERE emp_no IN (SELECT emp_no FROM dept_manager);
#17 Empleados que no son Gerentes
SELECT first_name, last_name
FROM employees
WHERE emp_no NOT IN (SELECT emp_no FROM dept_manager);
#18 Último Empleado Contratado
SELECT first_name, last_name, hire_date
FROM employees
ORDER BY hire_date DESC
LIMIT 1;
#19 Jefes del Departamento de "Development
SELECT e.first_name, e.last_name
FROM employees e
JOIN dept_manager dm ON e.emp_no = dm.emp_no
JOIN departments d ON dm.dept_no = d.dept_no
WHERE d.dept_name = 'Development';
#20 Empleados con el Salario Máximo
SELECT e.first_name, e.last_name, s.salary
FROM employees e
JOIN salaries s ON e.emp_no = s.emp_no
WHERE s.salary = (SELECT MAX(salary) FROM salaries);
#N 21 ombres Completos
SELECT CONCAT(first_name, ' ', last_name) AS nombre_completo
FROM employees
LIMIT 100;
#22 Antigüedad del Empleado
SELECT emp_no,
       TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS antiguedad
FROM employees;
#23 Categorización de Salarios con CASE
SELECT e.emp_no, s.salary,
       CASE
         WHEN s.salary < 50000 THEN 'Bajo'
         WHEN s.salary BETWEEN 50000 AND 90000 THEN 'Medio'
         ELSE 'Alto'
       END AS categoria
FROM employees e
JOIN salaries s ON e.emp_no = s.emp_no
WHERE s.to_date = '9999-01-01';
#24 Mes de Contratación
SELECT MONTH(hire_date) AS mes, COUNT(*) AS cantidad
FROM employees
GROUP BY MONTH(hire_date)
ORDER BY mes;
# 25 Iniciales de Empleados
SELECT CONCAT(LEFT(first_name,1), '.', LEFT(last_name,1), '.') AS iniciales
FROM employees;
#26 Departamento con el Mejor Salario Promedio
SELECT d.dept_name, AVG(s.salary) AS salario_promedio
FROM departments d
JOIN dept_emp de ON d.dept_no = de.dept_no
JOIN salaries s ON de.emp_no = s.emp_no
WHERE de.to_date = '9999-01-01'
  AND s.to_date = '9999-01-01'
GROUP BY d.dept_name
ORDER BY salario_promedio DESC
LIMIT 1;
#27 Gerente con Más Tiempo en el Cargo
SELECT e.first_name, e.last_name,
       DATEDIFF(IF(dm.to_date='9999-01-01', CURDATE(), dm.to_date), dm.from_date) AS dias_en_cargo
FROM employees e
JOIN dept_manager dm ON e.emp_no = dm.emp_no
ORDER BY dias_en_cargo DESC
LIMIT 1;
# 28 Incremento Salarial por Empleado
SELECT (SELECT salary
        FROM salaries
        WHERE emp_no = 10001
        ORDER BY from_date ASC
        LIMIT 1) AS salario_inicial,
       (SELECT salary
        FROM salaries
        WHERE emp_no = 10001
          AND to_date = '9999-01-01') AS salario_actual,
       ((SELECT salary FROM salaries WHERE emp_no = 10001 AND to_date = '9999-01-01')
        - (SELECT salary FROM salaries WHERE emp_no = 10001 ORDER BY from_date ASC LIMIT 1)) AS incremento;
#29 Empleados Contratados el Mismo Día
SELECT  hire_date,
    COUNT(*) AS cantidad_empleados,
    GROUP_CONCAT(CONCAT(emp_no, ' - ', first_name, ' ', last_name) ORDER BY emp_no SEPARATOR '; ') AS empleados
FROM employees
GROUP BY hire_date
HAVING COUNT(*) > 1
ORDER BY hire_date;
# 30 El Ingeniero Mejor Pagado
SELECT e.first_name, e.last_name, s.salary
FROM employees e
JOIN titles t ON e.emp_no = t.emp_no
JOIN salaries s ON e.emp_no = s.emp_no
WHERE t.title = 'Senior Engineer'
  AND t.to_date = '9999-01-01'
  AND s.to_date = '9999-01-01'
ORDER BY s.salary DESC
LIMIT 1;


   
                      


