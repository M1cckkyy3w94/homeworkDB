
CREATE TABLE teachers(
	id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
	name varchar(32) NOT NULL
);

CREATE TABLE groups(
	id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
	title varchar(60) NOT NULL
);

CREATE TABLE group_teacher_status(
	id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
	title varchar(32) NOT NULL,
	slug varchar(32) UNIQUE NOT NULL,
	comment varchar(128) NULL,
	translit varchar(32) NOT NULL
);

CREATE TABLE group_teachers(
	id int IDENTITY(1,1),
	group_id int NOT NULL,
	teachers_id int NOT NULL,
	start_date date NOT NULL,
	end_date date NULL,
	status_id int NOT NULL

	CONSTRAINT PK_group_teacher PRIMARY KEY(id),

	CONSTRAINT UQ_group_teacher UNIQUE(group_id, teachers_id),

	CONSTRAINT FK_group_teacher_group FOREIGN KEY (group_id) REFERENCES  groups(id),
	CONSTRAINT FK_group_teacher_teacher FOREIGN KEY (teachers_id) REFERENCES  teachers(id),
	CONSTRAINT FK_group_teacher_status FOREIGN KEY(status_id) REFERENCES group_teacher_status(id)
);

INSERT INTO teachers (name) VALUES
('Иван Иванов'),
('Петр Петров'),
('Сергей Сергеев'),
('Анна Смирнова');

INSERT INTO groups (title) VALUES
('Группа A'),
('Группа B'),
('Группа C');

INSERT INTO group_teacher_status (title, slug, comment, translit) VALUES
('Активный', 'active', 'Преподаватель работает в группе', 'aktivnyy'),
('Неактивный', 'inactive', 'Преподаватель больше не ведет группу', 'neaktivnyy'),
('В отпуске', 'vacation', 'Временно отсутствует', 'otpusk');


INSERT INTO group_teachers (group_id, teachers_id, start_date, end_date, status_id) VALUES
-- Иван (id = 1)
(1, 1, '2024-01-01', NULL, 1),
(2, 1, '2024-02-01', '2025-02-01', 2),
(3, 1, '2024-03-01', NULL, 1),

-- Петр (id = 2)
(2, 2, '2024-02-01', NULL, 1),
(3, 2, '2024-03-01', NULL, 3),

-- Сергей (id = 3)
(1, 3, '2023-05-01', NULL, 1),

-- Анна (id = 4)
(3, 4, '2022-01-01', '2023-01-01', 2);


SELECT
    t.name				AS[Name_Teacher],
    gt.start_date		AS[Start_Date],
    gt.group_id			AS[GroupId],
	g.title				AS[Group_Title],
    gts.slug			AS[Status_Slug],
    gts.comment			AS[Status_Comment]
FROM group_teachers gt
JOIN group_teacher_status gts ON gt.status_id = gts.id
JOIN teachers t ON gt.teachers_id = t.id
JOIN groups g ON gt.group_id = g.id
WHERE gt.teachers_id = 1
  AND gts.slug = 'active'
  AND gt.end_date IS NULL;

-- Получить информацию об активных группах преподователя с id=12


DROP TABLE group_teachers;
DROP TABLE group_teacher_status;
DROP TABLE groups;
DROP TABLE teachers;