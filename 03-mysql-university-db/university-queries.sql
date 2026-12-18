USE university_Noro;

-- 1. CREDIT-WEIGHTED GPA & STUDENT RANKING PER DEPARTMENT
-- Uses: Multi-table JOINs (5 tables), Weighted Average calculation, CTE & DENSE_RANK()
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
SELECT 
    department_name,
    dept_rank,
    student_name,
    enrolled_courses,
    total_credits,
    weighted_gpa
FROM RankedStudents
ORDER BY department_name, dept_rank;


-- 2. INSTRUCTOR WORKLOAD & STUDENT GRADE BENCHMARKING (PHD VS NON-PHD)
-- Uses: LEFT JOIN, Aggregations, and Window Function AVG() OVER() for global comparison
WITH InstructorMetrics AS (
    SELECT 
        i.id AS instructor_id,
        CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
        CASE WHEN i.has_phd = TRUE THEN 'PhD' ELSE 'Non-PhD' END AS academic_degree,
        COUNT(DISTINCT sch.id) AS active_sections,
        COUNT(e.id) AS total_students,
        ROUND(AVG(e.grade), 2) AS avg_student_grade
    FROM instructors i
    LEFT JOIN schedules sch ON i.id = sch.instructor_id
    LEFT JOIN enrollments e ON sch.id = e.scheduile_id
    GROUP BY i.id, instructor_name, academic_degree
)
SELECT 
    instructor_name,
    academic_degree,
    active_sections,
    total_students,
    avg_student_grade,
    ROUND(AVG(avg_student_grade) OVER (), 2) AS university_avg_grade,
    ROUND(avg_student_grade - AVG(avg_student_grade) OVER (), 2) AS variance_from_uni_avg
FROM InstructorMetrics
ORDER BY total_students DESC, avg_student_grade DESC;


-- 3. TUITION PAYMENT COMPLIANCE & OUTSTANDING BALANCE TRACKING
-- Assumes standard full semester tuition is 250,000.00 AMD
-- Uses: LEFT JOIN, SUM(), CASE WHEN segmentation, and Running Total Window Function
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
    last_payment_date,
    CASE 
        WHEN remaining_balance = 0 THEN 'Paid in Full'
        WHEN remaining_balance > 0 AND total_paid > 0 THEN 'Partial Payment (Debt)'
        ELSE 'Unpaid'
    END AS payment_status,
    SUM(total_paid) OVER (ORDER BY last_payment_date ASC, student_id ASC) AS cumulative_tuition_collected
FROM StudentBalances
ORDER BY remaining_balance DESC, last_payment_date ASC;


-- 4. ATTENDANCE BEHAVIOR VS. ACADEMIC GRADE CORRELATION
-- Uses: Multiple CTEs, ENUM conditional counting, and JOINing attendance with grades
WITH AttendanceSummary AS (
    SELECT 
        student_id,
        scheduile_id,
        COUNT(*) AS total_sessions,
        SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) AS present_count,
        SUM(CASE WHEN status = 'Late' THEN 1 ELSE 0 END) AS late_count,
        SUM(CASE WHEN status = 'Absent' THEN 1 ELSE 0 END) AS absent_count,
        ROUND(
            SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
            1
        ) AS punctual_attendance_pct
    FROM attendance
    GROUP BY student_id, scheduile_id
)
SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.name AS course_name,
    a.punctual_attendance_pct,
    a.late_count,
    a.absent_count,
    e.grade,
    CASE 
        WHEN a.absent_count > 0 OR a.late_count > 0 THEN 'Attendance Warning'
        ELSE 'Perfect Attendance'
    END AS attendance_flag
FROM AttendanceSummary a
JOIN students s ON a.student_id = s.id
JOIN schedules sch ON a.scheduile_id = sch.id
JOIN courses c ON sch.course_id = c.id
JOIN enrollments e ON a.student_id = e.student_id AND a.scheduile_id = e.scheduile_id
ORDER BY e.grade DESC;


-- 5. UNSCHEDULED COURSES & DEPARTMENTAL UTILIZATION GAP ANALYSIS
-- Uses: LEFT JOIN with NULL filtering to detect courses in catalog with 0 active schedules
SELECT 
    d.name AS department_name,
    c.id AS course_id,
    c.name AS course_name,
    c.n_of_credits,
    COUNT(DISTINCT sch.id) AS scheduled_sections,
    COUNT(e.id) AS total_enrolled_students,
    CASE 
        WHEN COUNT(DISTINCT sch.id) = 0 THEN 'Unscheduled (Catalog Only)'
        WHEN COUNT(e.id) < 2 THEN 'Under-Enrolled'
        ELSE 'Active & Healthy'
    END AS course_status
FROM departments d
JOIN courses c ON d.id = c.department_id
LEFT JOIN schedules sch ON c.id = sch.course_id
LEFT JOIN enrollments e ON sch.id = e.scheduile_id
GROUP BY d.name, c.id, c.name, c.n_of_credits
ORDER BY scheduled_sections ASC, total_enrolled_students DESC;


-- 6. STUDENT AGE DEMOGRAPHICS & ACADEMIC STANDING OVERVIEW
-- Uses: TIMESTAMPDIFF() for exact age calculation, NTILE() quartiles, and risk classification
WITH StudentOverview AS (
    SELECT 
        s.id AS student_id,
        CONCAT(s.first_name, ' ', COALESCE(CONCAT(s.middle_name, ' '), ''), s.last_name) AS full_name,
        TIMESTAMPDIFF(YEAR, s.date_of_brith, '2026-09-01') AS age_at_enrollment,
        ROUND(AVG(e.grade), 2) AS avg_grade,
        MIN(e.grade) AS lowest_grade
    FROM students s
    JOIN enrollments e ON s.id = e.student_id
    GROUP BY s.id, full_name, age_at_enrollment
)
SELECT 
    student_id,
    full_name,
    age_at_enrollment,
    avg_grade,
    lowest_grade,
    NTILE(4) OVER (ORDER BY avg_grade DESC) AS performance_quartile,
    CASE 
        WHEN avg_grade >= 90 THEN 'Honors List'
        WHEN avg_grade < 75 OR lowest_grade < 65 THEN 'Academic Advising Needed'
        ELSE 'Good Standing'
    END AS standing
FROM StudentOverview
ORDER BY avg_grade DESC;