-- Well Paid Employees

-- Companies often perform salary analyses to ensure fair compensation practices. One useful analysis is to check if there are any employees earning more than their direct managers. As a HR Analyst, you're asked to identify all employees who earn more than their direct managers. The result should include the employee's ID and name.

-- Yöneticisinden fazla maaş alan çalışanı bulamamız istenmektedir. 

SELECT
  c.employee_id,
  c.name AS employee_name
FROM employee c
JOIN employee y ON c.manager_id = y.employee_id
WHERE c.salary > y.salary;

-- 1. adımda employee tablosunu kendisiyle birleştiriyoruz (self join): c çalışanı, y yöneticiyi temsil ediyor.
-- 2. adımda çalışanın manager_id'sini yöneticinin employee_id'si ile eşleştiriyoruz. Böylece her çalışan yöneticisiyle aynı satırda yer almış olacaktır ki where ile filtreleme yapabilelim.
-- 3. adımda WHERE ile maaşı yöneticisinden yüksek olanları filtreliyoruz.