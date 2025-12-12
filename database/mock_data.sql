USE course_db;

-- 1. Create Teachers
INSERT INTO users (username, password, role, full_name) VALUES 
('t_smith', 'pass123', 'TEACHER', 'John Smith'),
('t_jones', 'pass123', 'TEACHER', 'Sarah Jones'),
('t_wilson', 'pass123', 'TEACHER', 'Mike Wilson');

-- 2. Create Students
INSERT INTO users (username, password, role, full_name) VALUES 
('s_alice', 'pass123', 'STUDENT', 'Alice Baker'),
('s_bob', 'pass123', 'STUDENT', 'Bob Charlie'),
('s_dave', 'pass123', 'STUDENT', 'Dave Evans'),
('s_emma', 'pass123', 'STUDENT', 'Emma Foster');

-- 3. Create Courses (Assigned to Teachers)
-- We need to get IDs dynamically usually, but since we just reset the DB, we can assume auto-inc logic or use subqueries for safety.
-- Using subqueries for robustness.

INSERT INTO courses (course_code, course_name, description, teacher_id) VALUES 
('CS101', 'Intro to CS', 'Basic programming concepts in Java', (SELECT id FROM users WHERE username='t_smith')),
('CS102', 'Data Structures', 'Advanced data organization', (SELECT id FROM users WHERE username='t_smith')),
('WEB200', 'Web Engineering', 'Servlets, JSP and Modern Web', (SELECT id FROM users WHERE username='t_jones')),
('DB300', 'Database Systems', 'SQL and Relational Design', (SELECT id FROM users WHERE username='t_jones')),
('AI400', 'Artificial Intelligence', 'Machine learning basics', (SELECT id FROM users WHERE username='t_wilson'));

-- 4. Enroll Students
INSERT INTO enrollments (student_id, course_id) VALUES
((SELECT id FROM users WHERE username='s_alice'), (SELECT id FROM courses WHERE course_code='CS101')),
((SELECT id FROM users WHERE username='s_alice'), (SELECT id FROM courses WHERE course_code='WEB200')),
((SELECT id FROM users WHERE username='s_bob'), (SELECT id FROM courses WHERE course_code='CS101')),
((SELECT id FROM users WHERE username='s_dave'), (SELECT id FROM courses WHERE course_code='DB300'));
