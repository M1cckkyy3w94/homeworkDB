-- group
-- student
-- teacher
-- pair             <--------
-- homework
-- subject
-- grade
-- event
-- user
--..........






CREATE TABLE schedule_items (
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    number tinyint NOT NULL,
    item_start time NOT NULL,
    item_end time NOT NULL,
    status tinyint DEFAULT(0) NOT NULL
);

CREATE TABLE subjects (
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    title nvarchar(256) NOT NULL,
    deleted_at datetime NULL
);

CREATE TABLE groups (
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    title nvarchar(128) NOT NULL,
    status tinyint DEFAULT(0) NOT NULL
    --- TODO...
);

-- TODO: HW
-- roles
-- permissions
-- role_user
-- permission_user
-- permission_role


CREATE TABLE users (
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    email varchar(32) UNIQUE NOT NULL,
    hash char(256) NOT NULL,
    deleted_at datetime NULL
    -- TODO roles vs permissions
);

CREATE TABLE teachers (
    id int PRIMARY KEY NOT NULL,
    first_name nvarchar(32) NOT NULL,
    last_name nvarchar(32) NOT NULL,
    -- ......

    CONSTRAINT FK_teacher_user FOREIGN KEY (id) REFERENCES users (id)
);

CREATE TABLE students (
    id int PRIMARY KEY NOT NULL,
    first_name nvarchar(32) NOT NULL,
    last_name nvarchar(32) NOT NULL,
    -- ......

    CONSTRAINT FK_student_user FOREIGN KEY (id) REFERENCES users (id)
);

--HW
------------------------------------------

CREATE TABLE roles( 
  id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
  title nvarchar(32) NOT NULL,
  descriptioon nvarchar(256) NOT NULL,
  roles_status tinyint NOT NULL
);

CREATE TABLE permisions(
    id int PRIMARY KEY IDENTITY(1, 1) NOT NULL,
    title nvarchar(64) NOT NULL,
    descriptions nvarchar(256) NOT NULL,
    permisions_status tinyint NOT NULL
);

CREATE TABLE role_user(
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    user_id int NOT NULL,
    role_id int NOT NULL,
    status_role tinyint NOT NULL,
    created_at date NOT NULL

    CONSTRAINT FK_role_user_user FOREIGN KEY(user_id) REFERENCES users(id),
    CONSTRAINT FK_role_user_role FOREIGN KEY(role_id) REFERENCES roles(id),

    CONSTRAINT UQ_role_user UNIQUE(user_id, role_id)
);

CREATE TABLE permisions_role(
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    role_id int NOT NULL,
    permisions_id int NOT NULL,
    status tinyint NOT NULL,

    CONSTRAINT FK_permisions_role_role FOREIGN KEY(role_id) REFERENCES roles(id),
    CONSTRAINT FK_permisions_role_permisions FOREIGN KEY(permisions_id) REFERENCES permisions(id),

    CONSTRAINT UQ_permisions_role UNIQUE(role_id, permisions_id)
);



----------------------------------------------

CREATE TABLE pairs (
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    pair_date date NOT NULL,
    schedule_item_id int NOT NULL,
    subject_id int NOT NULL,
    theme nvarchar(256) NOT NULL,
    teacher_id int,
    teacher_status tinyint,     -- online / offline


    CONSTRAINT FK_pairs_schedule_item FOREIGN KEY (schedule_item_id) REFERENCES schedule_items (id),
    CONSTRAINT FK_pairs_subject FOREIGN KEY (subject_id) REFERENCES subjects (id),
    CONSTRAINT FK_pairs_teacher FOREIGN KEY (teacher_id) REFERENCES teachers (id)

);

CREATE TABLE group_pair (
    group_id int NOT NULL,
    pair_id int NOT NULL,

    CONSTRAINT PK_group_pair PRIMARY KEY (group_id, pair_id),
    CONSTRAINT FK_group_pair_group FOREIGN KEY (group_id) REFERENCES groups (id),
    CONSTRAINT FK_group_pair_pair FOREIGN KEY (pair_id) REFERENCES pairs (id)
);

CREATE TABLE group_student (
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    group_id int NOT NULL,
    student_id int NOT NULL,
    status tinyint DEFAULT(0) NOT NULL,

    CONSTRAINT FK_group_student_group FOREIGN KEY (group_id) REFERENCES groups (id),
    CONSTRAINT FK_group_student_student FOREIGN KEY (student_id) REFERENCES students (id)
);

CREATE TABLE pair_student (
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    pair_id int NOT NULL,
    student_id int NOT NULL,
    status tinyint DEFAULT(0) NOT NULL, -- присутствует, опоздал, отсутствует
    is_online bit DEFAULT(0) NOT NULL,
    comment nvarchar(256) NULL,


    CONSTRAINT FK_pair_student_pair FOREIGN KEY (pair_id) REFERENCES pairs (id),
    CONSTRAINT FK_pair_student_student FOREIGN KEY (student_id) REFERENCES students (id)
);

CREATE TABLE pair_grades (
    id int PRIMARY KEY IDENTITY(1,1) NOT NULL,
    pair_student_id int NOT NULL,
    val tinyint NOT NULL,
    val_type tinyint NOT NULL,      -- классная / контрольная / тематическая

    CONSTRAINT CK_pair_grades_range CHECK (val >= 1 AND val <= 12),
    CONSTRAINT FK_pair_grades_pair_student FOREIGN KEY (pair_student_id) REFERENCES pair_student (id)
);