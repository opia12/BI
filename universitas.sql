CREATE TABLE departments (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(100)
);

CREATE TABLE students (
student_id INT PRIMARY KEY,
student_name VARCHAR(100),
entry_year INT,
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE lecturers (
lect_id INT PRIMARY KEY,
lect_name VARCHAR(100),
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE courses (
course_id INT PRIMARY KEY,
course_code VARCHAR(20) UNIQUE,
course_title VARCHAR(150),
credits INT,
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE classes (
class_id INT PRIMARY KEY,
course_id INT,
lect_id INT,
semester VARCHAR(10), -- misal: '2025-1'
FOREIGN KEY (course_id) REFERENCES courses(course_id),
FOREIGN KEY (lect_id) REFERENCES lecturers(lect_id)
);

CREATE TABLE rooms (
room_id INT PRIMARY KEY,
room_name VARCHAR(50),
capacity INT
);

CREATE TABLE schedules (
schedule_id INT PRIMARY KEY,
class_id INT,
room_id INT,
day_of_week VARCHAR(10), -- Mon..Sun (silakan sesuaikan)
start_time TIME,
end_time TIME,
FOREIGN KEY (class_id) REFERENCES classes(class_id),
FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE enrollments (
student_id INT,
class_id INT,
grade VARCHAR(2), -- contoh: 'A','B','C', NULL bila belum nilai
PRIMARY KEY (student_id, class_id),
FOREIGN KEY (student_id) REFERENCES students(student_id),
FOREIGN KEY (class_id) REFERENCES classes(class_id)
);

CREATE TABLE prerequisites (
course_id INT,
prereq_id INT,
PRIMARY KEY (course_id, prereq_id),
FOREIGN KEY (course_id) REFERENCES courses(course_id),
FOREIGN KEY (prereq_id) REFERENCES courses(course_id)
);

CREATE TABLE lecturer_supervisions (
lect_id INT,
supervisor_id INT,
PRIMARY KEY (lect_id, supervisor_id),
FOREIGN KEY (lect_id) REFERENCES lecturers(lect_id),
FOREIGN KEY (supervisor_id) REFERENCES lecturers(lect_id)
);

INSERT INTO departments VALUES
(10,'Sistem Informasi Kelautan'),
(20,'Ilmu Komputer'),
(30,'Biologi Kelautan');

SELECT * FROM departments

INSERT INTO students VALUES
(2103118,'Roni Antonius Sinabutar',2021,10),
(2103120,'Salsa Aurelia',2021,10),
(2204101,'Rakhil Syakira Yusuf',2022,10),
(2205205,'Adit Pratama',2022,20),
(2306102,'Nadia Putri',2023,20),
(2307107,'Bima Mahesa',2023,30);

SELECT * FROM students

INSERT INTO lecturers VALUES
(501, 'Willdan',10),
(502,'Supriadi',10),
(503,'Ayang',20),
(504,'Alam',30),
(505,'Luthfi',10);

SELECT * FROM lecturers

INSERT INTO courses VALUES
(1001,'KL202','Algoritma & Pemrograman',3,10),
(1002,'KL218','Sistem Basis Data',3,10),
(1003,'CS101','Pengantar Ilmu Komputer',2,20),
(1004,'CS205','Basis Data Lanjut',3,20),
(1005,'MB110','Biologi Laut Dasar',2,30),
(1006,'KL305','SIG Kelautan',3,10);

SELECT * FROM courses

INSERT INTO classes VALUES
(9001,1002,501,'2025-1'), -- SBD oleh Willdan
(9002,1001,502,'2025-1'), -- Algo oleh Supriadi
(9003,1003,503,'2025-1'), -- Pengantar IK oleh Ayang
(9004,1005,504,'2025-1'), -- Biologi Laut Dasar oleh Alam
(9005,1004,503,'2025-1'), -- Basis Data Lanjut oleh Ayang
(9006,1006,505,'2025-1'); -- SIG Kelautan oleh Luthfi

SELECT * FROM classes

INSERT INTO rooms VALUES
(1,'Lab Big Data',30),
(2,'Ruang Kuliah 201',40),
(3,'Lab Komputasi 1',25),
(4,'Aula 3',100);

SELECT * FROM rooms

INSERT INTO schedules VALUES
(7001,9001,3,'Monday','08:00','10:30'),
(7002,9002,2,'Tuesday','10:00','12:00'),
(7003,9003,2,'Wednesday','08:00','10:00'),
(7004,9004,4,'Thursday','13:00','15:00'),
(7005,9005,3,'Friday','09:00','11:30'),
(7006,9006,1,'Monday','13:00','15:30');

SELECT * FROM schedules

INSERT INTO enrollments VALUES
(2103118,9001,'A'),
(2103118,9002,'B'),
(2103120,9001,'B'),
(2103120,9006,'A'),
(2204101,9001,NULL),
(2204101,9005,NULL),
(2205205,9003,'A'),
(2306102,9003,'B'),
(2306102,9005,NULL),
(2307107,9004,'A');

SELECT * FROM enrollments

INSERT INTO prerequisites VALUES
(1004,1002), -- Basis Data Lanjut mensyaratkan Sistem Basis Data
(1006,1001); -- SIG Kelautan mensyaratkan Algoritma & Pemrograman

SELECT * FROM prerequisites

INSERT INTO lecturer_supervisions VALUES
(501,505), -- Willdan dibina oleh Luthfi
(502,501), -- Supriadi dibina oleh Willdan
(503,501), -- Ayang dibina oleh Willdan
(504,505); -- Alam dibina oleh Luthfi

SELECT * FROM lecturer_supervisions

-- 1. Nama mahasiswa dan nama departemennya --
SELECT students.student_name, departments.dept_name
FROM students
INNER JOIN departments ON students.dept_id = departments.dept_id;

-- 2. Daftar kelas beserta mata kuliah dan dosen pengajarnya. --
SELECT classes.class_id, courses.course_title, lecturers.lect_name
FROM classes
INNER JOIN courses ON classes.course_id = courses.course_id
INNER JOIN lecturers ON classes.lect_id = lecturers.lect_id;

-- 3. Mahasiswa yang mengambil kelas ‘Sistem Basis Data’ (1002). --
SELECT students.student_name, courses.course_title
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN courses ON classes.course_id = courses.course_id
WHERE courses.course_id = 1002;

-- 4. Jadwal lengkap kelas (hari, jam, ruang) untuk tiap mata kuliah. --
SELECT courses.course_title, schedules.day_of_week, schedules.start_time, schedules.end_time, rooms.room_name
FROM schedules
INNER JOIN classes ON schedules.class_id = classes.class_id
INNER JOIN courses ON classes.course_id = courses.course_id
INNER JOIN rooms ON schedules.room_id = rooms.room_id;

-- 5. Jumlah mahasiswa per departemen yang terdaftar di semester ‘2025-1’. --
SELECT departments.dept_name, COUNT(DISTINCT students.student_id) AS jumlah_mahasiswa
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN departments ON students.dept_id = departments.dept_id
WHERE classes.semester = '2025-1'
GROUP BY departments.dept_name;

-- 6. Kelas yang diajar oleh dosen satu departemen dengan mata kuliah yang diajarkan. --
SELECT classes.class_id, lecturers.lect_name, courses.course_title
FROM classes
INNER JOIN lecturers ON classes.lect_id = lecturers.lect_id
INNER JOIN courses ON classes.course_id = courses.course_id
WHERE lecturers.dept_id = courses.dept_id;

-- 7. Mahasiswa SIK (dept 10) yang mengambil kelas di luar dept-nya. --
SELECT DISTINCT students.student_name, courses.course_title
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN courses ON classes.course_id = courses.course_id
WHERE students.dept_id = 10 AND courses.dept_id <> 10;

-- 8. Mata kuliah beserta prasyaratnya (self-join pada courses via prerequisites). --
SELECT courses.course_title AS mata_kuliah, prereq.course_title AS prasyarat
FROM prerequisites
INNER JOIN courses ON prerequisites.course_id = courses.course_id
INNER JOIN courses AS prereq ON prerequisites.prereq_id = prereq.course_id;

-- 9. Daftar dosen dan dosen pembinanya (self-join lecturers). -- 
SELECT lecturers.lect_name AS dosen, supervisor.lect_name AS pembina
FROM lecturer_supervisions
INNER JOIN lecturers ON lecturer_supervisions.lect_id = lecturers.lect_id
INNER JOIN lecturers AS supervisor ON lecturer_supervisions.supervisor_id = supervisor.lect_id;

-- 10. Kelas yang belum memiliki nilai untuk sebagian mahasiswa (grade NULL). --
SELECT DISTINCT classes.class_id, courses.course_title
FROM enrollments
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN courses ON classes.course_id = courses.course_id
WHERE enrollments.grade IS NULL;

-- 11. Mahasiswa yang tidak mengambil kelas ‘SIG Kelautan’ (1006) namun satu departemen dengan MK itu. --
SELECT students.student_name
FROM students
WHERE students.dept_id = (SELECT dept_id FROM courses WHERE course_id = 1006)
AND students.student_id NOT IN (
    SELECT enrollments.student_id
    FROM enrollments
    INNER JOIN classes ON enrollments.class_id = classes.class_id
    WHERE classes.course_id = 1006
);

-- 12. Jumlah kelas per hari beserta total kapasitas ruang yang dipakai hari itu. --
SELECT schedules.day_of_week, COUNT(schedules.class_id) AS jumlah_kelas, SUM(rooms.capacity) AS total_kapasitas
FROM schedules
INNER JOIN rooms ON schedules.room_id = rooms.room_id
GROUP BY schedules.day_of_week;

-- 13. Daftar mahasiswa dan total SKS yang sedang ditempuh (berdasarkan kelas yang diambil). --
SELECT students.student_name, SUM(courses.credits) AS total_sks
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN courses ON classes.course_id = courses.course_id
GROUP BY students.student_name;

-- 14. Mata kuliah lintas prodi: course dept ≠ lecturer dept pada kelas berjalan. --
SELECT courses.course_title, lecturers.lect_name
FROM classes
INNER JOIN courses ON classes.course_id = courses.course_id
INNER JOIN lecturers ON classes.lect_id = lecturers.lect_id
WHERE courses.dept_id <> lecturers.dept_id;

-- 15. Kelas beserta jumlah peserta & kapasitas ruang, dan status ‘PENUH’ jika jumlah ≥ kapasitas. --
SELECT classes.class_id, courses.course_title, COUNT(enrollments.student_id) AS jumlah_peserta,
       rooms.capacity,
       CASE WHEN COUNT(enrollments.student_id) >= rooms.capacity THEN 'PENUH' ELSE 'TERSEDIA' END AS status
FROM enrollments
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN courses ON classes.course_id = courses.course_id
INNER JOIN schedules ON classes.class_id = schedules.class_id
INNER JOIN rooms ON schedules.room_id = rooms.room_id
GROUP BY classes.class_id, courses.course_title, rooms.capacity;

-- 16. Riwayat KRS tiap mahasiswa dalam semester ‘2025-1’ (urut nama mhs, lalu course_code). --
SELECT students.student_name, courses.course_code, courses.course_title
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN courses ON classes.course_id = courses.course_id
WHERE classes.semester = '2025-1'
ORDER BY students.student_name, courses.course_code;

-- 17. Daftar mata kuliah yang menjadi prasyarat untuk setidaknya satu mata kuliah lain. --
SELECT DISTINCT prereq.course_title AS mata_kuliah_prasyarat
FROM prerequisites
INNER JOIN courses AS prereq ON prerequisites.prereq_id = prereq.course_id;

-- 18. Dosen pembina beserta jumlah dosen yang dibinanya. --
SELECT supervisor.lect_name AS pembina, COUNT(lecturer_supervisions.lect_id) AS jumlah_dibina
FROM lecturer_supervisions
INNER JOIN lecturers AS supervisor ON lecturer_supervisions.supervisor_id = supervisor.lect_id
GROUP BY supervisor.lect_name;

-- 19. Mahasiswa + kelas + ruang jika kelasnya hari ‘Monday’. --
SELECT students.student_name, courses.course_title, rooms.room_name
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN courses ON classes.course_id = courses.course_id
INNER JOIN schedules ON classes.class_id = schedules.class_id
INNER JOIN rooms ON schedules.room_id = rooms.room_id
WHERE schedules.day_of_week = 'Monday';

-- 20. Mata kuliah yang diambil mahasiswa dari departemen berbeda (cross-dept enrollment). --
SELECT DISTINCT students.student_name, courses.course_title
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.student_id
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN courses ON classes.course_id = courses.course_id
WHERE students.dept_id <> courses.dept_id;

-- 21. Semua dosen beserta kelas yang diajar (jika tidak mengajar, tetap tampil). --
SELECT lecturers.lect_name, classes.class_id, courses.course_title
FROM lecturers
LEFT JOIN classes ON lecturers.lect_id = classes.lect_id
LEFT JOIN courses ON classes.course_id = courses.course_id;

-- 22. Semua mata kuliah beserta kelasnya pada semester ‘2025-1’ (yang belum dibuka kelasnya tetap tampil). --
SELECT courses.course_title, classes.class_id
FROM courses
LEFT JOIN classes ON courses.course_id = classes.course_id AND classes.semester = '2025-1';

-- 23. Pasangan mata kuliah & prasyaratnya dalam satu baris, termasuk yang tidak punya prasyarat (tampilkan NULL). --
SELECT courses.course_title AS mata_kuliah, prereq.course_title AS prasyarat
FROM courses
LEFT JOIN prerequisites ON courses.course_id = prerequisites.course_id
LEFT JOIN courses AS prereq ON prerequisites.prereq_id = prereq.course_id

UNION

SELECT courses.course_title AS mata_kuliah, prereq.course_title AS prasyarat
FROM courses
RIGHT JOIN prerequisites ON courses.course_id = prerequisites.course_id
RIGHT JOIN courses AS prereq ON prerequisites.prereq_id = prereq.course_id;


-- 24. Daftar mahasiswa yang mengambil kelas dosen pembinanya (join berantai + self-join). --
SELECT DISTINCT students.student_name, lecturers.lect_name AS dosen, supervisor.lect_name AS pembina
FROM enrollments
INNER JOIN classes ON enrollments.class_id = classes.class_id
INNER JOIN lecturers ON classes.lect_id = lecturers.lect_id
INNER JOIN lecturer_supervisions ON lecturers.lect_id = lecturer_supervisions.lect_id
INNER JOIN lecturers AS supervisor ON lecturer_supervisions.supervisor_id = supervisor.lect_id
INNER JOIN students ON enrollments.student_id = students.student_id
WHERE students.dept_id = lecturers.dept_id;

-- 25. Cek bentrok ruang: pasangan kelas di ruang yang sama pada hari & rentang waktu yang tumpang tindih. --
SELECT a.class_id AS class1, b.class_id AS class2, a.day_of_week, a.start_time, a.end_time
FROM schedules AS a
INNER JOIN schedules AS b
ON a.room_id = b.room_id
AND a.day_of_week = b.day_of_week
AND a.class_id < b.class_id
AND a.start_time < b.end_time
AND b.start_time < a.end_time;


-- SHOFIA NABILA --
 --   231000   --
  --  SIK 5B  --
