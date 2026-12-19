# 🎓 University Relational Database & Analytical SQL Queries (MySQL)

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Advanced_SQL-CTEs_&_Window_Functions-025E8C?style=for-the-badge)
![Database Design](https://img.shields.io/badge/Schema_Design-3NF_Relational_Model-2EA44F?style=for-the-badge)

## 📌 Project Overview
End-to-end relational database architecture and analytical querying project (`university_Noro`) built in **MySQL**. The schema models core academic and administrative operations—including students, instructors, departments, courses, class schedules, enrollments, attendance tracking, and tuition payments.

---

📂 Folder Contents
01_schema_and_data.sql — DDL scripts (CREATE SCHEMA, CREATE TABLE with foreign keys and ENUM types) and DML scripts (INSERT INTO) populating the university dataset.

02_analytical_queries.sql — Analytical SQL scripts covering credit-weighted GPA rankings, instructor workload benchmarks, tuition balance tracking, attendance-to-grade correlation, and unscheduled course gap analysis.

🛠️ Key SQL Techniques Demonstrated
Relational Schema Engineering: Connecting 8 normalized tables (students, instructors, departments, courses, schedules, enrollments, attendance, payments).

Common Table Expressions (CTEs): Structuring multi-step aggregations for student GPAs, tuition balances, and attendance summaries.

Window Functions: Applying DENSE_RANK() OVER (PARTITION BY ...), AVG() OVER (), NTILE(4), and running totals (SUM() OVER (ORDER BY ...)).

Conditional Aggregation & Null Handling: Using CASE WHEN, COALESCE(), and LEFT JOIN to identify unpaid tuition balances and unscheduled courses.

💻 Sample Analytical Queries
SQL
-- 1. Credit-Weighted GPA & Student Ranking per Department
WITH StudentDeptPerformance AS (
    SELECT 
        d.name AS department_name,
        s.id AS student_id,
        CONCAT(s.first_name, ' ', s.last_name) AS student_name,
        COUNT(e.id) AS enrolled_courses,
        SUM(c.n_of_credits) AS total_credits,
        ROUND(SUM(e.grade * c.n_of_credits) / SUM(c.n_of_credits), 2) AS weighted_gpa
    FROM students s
    JOIN enrollments e ON s.id = e.student_id
    JOIN schedules sch ON e.scheduile_id = sch.id
    JOIN courses c ON sch.course_id = c.id
    JOIN departments d ON c.department_id = d.id
    GROUP BY d.name, s.id, student_name
),
RankedStudents AS (
    SELECT 
        *,
        DENSE_RANK() OVER (PARTITION BY department_name ORDER BY weighted_gpa DESC) AS dept_rank
    FROM StudentDeptPerformance
)
SELECT department_name, dept_rank, student_name, enrolled_courses, total_credits, weighted_gpa
FROM RankedStudents
ORDER BY department_name, dept_rank;

-- 2. Tuition Payment Compliance & Running Collection Total
WITH StudentBalances AS (
    SELECT 
        s.id AS student_id,
        CONCAT(s.first_name, ' ', s.last_name) AS student_name,
        COALESCE(SUM(p.amount), 0) AS total_paid,
        250000.00 - COALESCE(SUM(p.amount), 0) AS remaining_balance,
        MAX(p.payment_date) AS last_payment_date
    FROM students s
    LEFT JOIN payments p ON s.id = p.student_id AND p.semester = 'Fall 2026'
    GROUP BY s.id, student_name
)
SELECT 
    student_id,
    student_name,
    total_paid,
    remaining_balance,
    CASE 
        WHEN remaining_balance = 0 THEN 'Paid in Full'
        WHEN remaining_balance > 0 AND total_paid > 0 THEN 'Partial Payment (Debt)'
        ELSE 'Unpaid'
    END AS payment_status,
    SUM(total_paid) OVER (ORDER BY last_payment_date ASC, student_id ASC) AS cumulative_tuition_collected
FROM StudentBalances
ORDER BY remaining_balance DESC;
💡 Key Analytical Insights
Credit-Weighted Academic Ranking: Weighting grades by course credits (n_of_credits) provides a fairer student performance benchmark within each department than simple averages.

Tuition Revenue & Receivables Tracking: Isolating partial tuition payments (120,000–200,000 AMD vs. standard 250,000 AMD) flags accounts requiring administrative follow-up.

Curriculum Utilization Gaps: Left-joining courses against schedules identifies catalog subjects (Microeconomics, Computer Networks) currently lacking active semester sections.


## 🗄️ Entity-Relationship Diagram (ERD)
The database follows relational normalization principles, enforcing data integrity via `PRIMARY KEY`, `FOREIGN KEY`, `ENUM`, and default constraints across 8 interconnected tables.

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    COURSES ||--o{ SCHEDULES : scheduled_in
    INSTRUCTORS ||--o{ SCHEDULES : teaches
    SCHEDULES ||--o{ ENROLLMENTS : has
    STUDENTS ||--o{ ENROLLMENTS : enrolls_in
    SCHEDULES ||--o{ ATTENDANCE : tracks
    STUDENTS ||--o{ ATTENDANCE : recorded_for
    STUDENTS ||--o{ PAYMENTS : makes

    DEPARTMENTS {
        int id PK
        varchar name
    }
    COURSES {
        int id PK
        varchar name
        int n_of_credits
        int department_id FK
    }
    INSTRUCTORS {
        int id PK
        varchar first_name
        varchar last_name
        date date_of_brith
        bool has_phd
    }
    SCHEDULES {
        int id PK
        int course_id FK
        int instructor_id FK
        date start_date
        date end_date
    }
    STUDENTS {
        int id PK
        varchar first_name
        varchar last_name
        date date_of_brith
        varchar middle_name
    }
    ENROLLMENTS {
        int id PK
        int scheduile_id FK
        int student_id FK
        date enrollment
        decimal grade
    }
    ATTENDANCE {
        int id PK
        int scheduile_id FK
        int student_id FK
        date attendance_date
        enum status
    }
    PAYMENTS {
        int id PK
        int student_id FK
        decimal amount
        date payment_date
        varchar semester
    }

