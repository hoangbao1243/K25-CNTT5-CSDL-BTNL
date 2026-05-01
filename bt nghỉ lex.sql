SELECT 
    s.student_name,
    s.student_id,
    YEAR(s.date_of_birth) AS birth_year,
    c.course_name,
    i.instructor_name,
    g.score
FROM Students s
LEFT JOIN Enrollments e 
    ON s.student_id = e.student_id
LEFT JOIN Courses c 
    ON e.course_id = c.course_id
LEFT JOIN Instructors i 
    ON c.instructor_id = i.instructor_id
LEFT JOIN Grades g 
    ON s.student_id = g.student_id 
    AND c.course_id = g.course_id
WHERE 
    YEAR(s.date_of_birth) = 2005
    OR c.course_name = 'Lập trình Web'
    OR c.course_id IS NOT NULL
ORDER BY 
    CASE 
        WHEN c.course_name = 'Lập trình Web' THEN g.score 
    END DESC,
    s.student_name;