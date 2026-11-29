USE ULHT_DB26;
GO

CREATE TABLE HR.MENTORING_ASSIGNMENT (
    ASSIGNMENT_ID INT PRIMARY KEY,
    EMPLOYEE_ID NUMERIC(6,0) NOT NULL,
    JOB_ID VARCHAR(10) NOT NULL,
    ASSIGNED_ON DATE NULL
);

ALTER TABLE HR.MENTORING_ASSIGNMENT ADD CONSTRAINT FK_JOB_ID
    FOREIGN KEY (JOB_ID) REFERENCES HR.JOBS (JOB_ID);

ALTER TABLE HR.MENTORING_ASSIGNMENT ADD CONSTRAINT FK_EMPLOYEE_ID
    FOREIGN KEY (EMPLOYEE_ID) REFERENCES HR.EMPLOYEES (EMPLOYEE_ID);

INSERT INTO HR.MENTORING_ASSIGNMENT
    (ASSIGNMENT_ID, EMPLOYEE_ID, JOB_ID, ASSIGNED_ON)
    VALUES
    (9101, 103, 'IT_PROG', '2026-10-08');

INSERT INTO HR.MENTORING_ASSIGNMENT
    (ASSIGNMENT_ID, EMPLOYEE_ID, JOB_ID, ASSIGNED_ON)
    VALUES
    (9102, 103, 'XX_NONE', '2026-10-08');

INSERT INTO HR.MENTORING_ASSIGNMENT
    (ASSIGNMENT_ID, EMPLOYEE_ID, JOB_ID, ASSIGNED_ON)
    VALUES
    (9104, 104, 'SA_MAN', '2026-10-08');

UPDATE HR.MENTORING_ASSIGNMENT 
SET EMPLOYEE_ID = 999999
WHERE EMPLOYEE_ID = 104;

SELECT * FROM HR.JOBS;

INSERT INTO HR.JOBS
    (JOB_ID, JOB_TITLE, MIN_SALARY, MAX_SALARY)
    VALUES
    ('ED_MENTOR', 'Eduational Mentor', 850, 2100);

INSERT INTO HR.MENTORING_ASSIGNMENT
    (ASSIGNMENT_ID, EMPLOYEE_ID, JOB_ID, ASSIGNED_ON)
    VALUES
    (9102, 103, 'ED_MENTOR', '2026-10-08');

SELECT * FROM HR.MENTORING_ASSIGNMENT;

DELETE FROM HR.MENTORING_ASSIGNMENT
WHERE ASSIGNMENT_ID = 9102;

DELETE FROM HR.JOBS
WHERE JOB_ID = 'ED_MENTOR';

ALTER TABLE HR.MENTORING_ASSIGNMENT DROP CONSTRAINT FK_JOB_ID;

ALTER TABLE HR.MENTORING_ASSIGNMENT ADD CONSTRAINT FK_JOB_ID
    FOREIGN KEY (JOB_ID) REFERENCES HR.JOBS (JOB_ID) ON DELETE CASCADE;

INSERT INTO HR.JOBS
    (JOB_ID, JOB_TITLE, MIN_SALARY, MAX_SALARY)
    VALUES
    ('ED_COACH', 'Eduational Coach', 850, 2100);

INSERT INTO HR.MENTORING_ASSIGNMENT
    (ASSIGNMENT_ID, EMPLOYEE_ID, JOB_ID, ASSIGNED_ON)
    VALUES
    (9103, 103, 'ED_COACH', '2026-10-08');

INSERT INTO HR.MENTORING_ASSIGNMENT
    (ASSIGNMENT_ID, EMPLOYEE_ID, JOB_ID, ASSIGNED_ON)
    VALUES
    (9105, 103, 'ED_COACH', '2026-10-08');

ALTER TABLE HR.MENTORING_ASSIGNMENT NOCHECK CONSTRAINT FK_EMPLOYEE_ID;
ALTER TABLE HR.MENTORING_ASSIGNMENT NOCHECK CONSTRAINT FK_JOB_ID;

ALTER TABLE HR.MENTORING_ASSIGNMENT WITH CHECK CHECK CONSTRAINT FK_JOB_ID;

INSERT INTO HR.MENTORING_ASSIGNMENT
    (ASSIGNMENT_ID, EMPLOYEE_ID, JOB_ID, ASSIGNED_ON)
    VALUES
    (9106, 103, 'IT_PROG', '2026-10-08');

ALTER TABLE HR.MENTORING_ASSIGNMENT DROP CONSTRAINT FK_JOB_ID;
DROP TABLE HR.MENTORING_ASSIGNMENT;

USE BikeStores;
GO

CREATE TABLE sales.warranty_claim (
    claim_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    staff_id INT NULL,
    product_code VARCHAR(20) NOT NULL,
    opened_on DATE NOT NULL
);

ALTER TABLE sales.warranty_claim ADD CONSTRAINT FK_customer_id FOREIGN KEY (customer_id)
    REFERENCES sales.customers (customer_id);

ALTER TABLE sales.warranty_claim ADD CONSTRAINT FK_staff_id FOREIGN KEY (staff_id)
    REFERENCES sales.staffs (staff_id);

SELECT * FROM sales.customers;
SELECT * FROM sales.staffs;

INSERT INTO sales.warranty_claim
    (claim_id, customer_id, staff_id, product_code, opened_on)
    VALUES
    (1, 6, 8, 'Missyubabi 2007 BMX', '2009-02-24');

SELECT * FROM sales.warranty_claim;

INSERT INTO sales.warranty_claim
    (claim_id, customer_id, staff_id, product_code, opened_on)
    VALUES
    (2, 90, NULL, 'Landbike 2009', '2008-05-31');

CREATE TABLE sales.claim_category (
    category_code VARCHAR(12) PRIMARY KEY
);

ALTER TABLE sales.warranty_claim ADD category_code VARCHAR(12);
ALTER TABLE sales.warranty_claim ADD CONSTRAINT FK_category_code FOREIGN KEY (category_code)
    REFERENCES sales.claim_category (category_code);

INSERT INTO sales.claim_category
    (category_code)
    VALUES
    ('18');

INSERT INTO sales.warranty_claim
    (claim_id, customer_id, staff_id, product_code, opened_on, category_code)
    VALUES
    (3, 27, 2, 'Spedster Elite 2008', '2008-06-02', 12);

ALTER TABLE sales.warranty_claim DROP CONSTRAINT FK_category_code;

ALTER TABLE sales.warranty_claim ADD CONSTRAINT FK_category_code FOREIGN KEY (category_code)
    REFERENCES sales.claim_category (category_code) ON DELETE CASCADE;

SELECT * FROM sales.claim_category;

ALTER TABLE sales.warranty_claim DROP CONSTRAINT FK_customer_id;
ALTER TABLE sales.warranty_claim DROP CONSTRAINT FK_staff_id;
ALTER TABLE sales.warranty_claim DROP CONSTRAINT FK_category_code;

ALTER TABLE sales.warranty_claim ADD CONSTRAINT FK_customer_id
    FOREIGN KEY (customer_id) REFERENCES sales.customers (customer_id);

ALTER TABLE sales.warranty_claim NOCHECK CONSTRAINT FK_customer_id;

INSERT INTO sales.warranty_claim
    (claim_id, customer_id, staff_id, product_code, opened_on)
    VALUES
    (4, 2147483647, NULL, 'Orphan test claim', '2009-03-01');

ALTER TABLE sales.warranty_claim WITH CHECK CHECK CONSTRAINT FK_customer_id;

DROP TABLE sales.claim_category;
DROP TABLE sales.warranty_claim;

CREATE TABLE sales.service_plan (
    plan_id INT PRIMARY KEY
);

CREATE TABLE sales.service_visit (
    visit_id INT PRIMARY KEY,
    plan_id INT
);

ALTER TABLE sales.service_visit ADD CONSTRAINT FK_plan_id FOREIGN KEY (plan_id)
    REFERENCES sales.service_plan (plan_id);

CREATE TABLE sales.visit_note (
    note_id INT PRIMARY KEY,
    visit_id INT,
);

ALTER TABLE sales.visit_note ADD CONSTRAINT FK_visit_id FOREIGN KEY (visit_id)
    REFERENCES sales.service_visit (visit_id);

DROP TABLE sales.visit_note;
DROP TABLE sales.service_visit;
DROP TABLE sales.service_plan;