CREATE DATABASE IF NOT EXISTS construction_mgmt_new;
USE construction_mgmt_new;

CREATE TABLE designer (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(255),
  birth_year INT,
  gender TINYINT DEFAULT 0,
  hometown VARCHAR(255),
  residence VARCHAR(255)
);

INSERT INTO designer VALUES
(1, 'tran van an', 1960, 1, 'da nang', '12 le loi'),
(2, 'pham thi hoa', 1975, 0, 'hue', '45 hung vuong'),
(3, 'le minh tuan', 1980, 1, 'ha noi', '78 giai phong'),
(4, 'ngo thi lan', 1968, 0, 'can tho', '22 nguyen trai');


CREATE TABLE project (
  id INT AUTO_INCREMENT PRIMARY KEY,
  project_name VARCHAR(255),
  location VARCHAR(255),
  city VARCHAR(100),
  budget FLOAT,
  start_date DATE,
  investor_id INT,
  builder_id INT
);

INSERT INTO project VALUES
(1, 'trung tam thuong mai', '12 ly thuong kiet', 'ha noi', 500, '2000-05-10', 1, 1),
(2, 'khu vui choi', '45 nguyen hue', 'da nang', 300, '2001-06-15', 2, 2),
(3, 'nha o cao cap', '78 le loi', 'hcm', 800, '2002-07-20', 3, 1);

-- ========================
-- Table: builder (thay contractor)
-- ========================
CREATE TABLE builder (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  phone VARCHAR(50),
  address VARCHAR(255)
);

INSERT INTO builder VALUES
(1, 'cong ty xd a', '0901234567', 'ha noi'),
(2, 'cong ty xd b', '0912345678', 'da nang');

-- ========================
-- Table: investor (thay host)
-- ========================
CREATE TABLE investor (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  address VARCHAR(255)
);

INSERT INTO investor VALUES
(1, 'tap doan abc', 'ha noi'),
(2, 'cong ty xyz', 'da nang'),
(3, 'ong nguyen van a', 'hcm');

-- ========================
-- Table: staff (thay worker)
-- ========================
CREATE TABLE staff (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  birth_year INT,
  experience_year INT,
  skill VARCHAR(100)
);

INSERT INTO staff VALUES
(1, 'nguyen van b', 1985, 2005, 'xay dung'),
(2, 'tran van c', 1990, 2010, 'dien'),
(3, 'le thi d', 1988, 2008, 'son');

-- ========================
-- Table: design_assignment (thay design)
-- ========================
CREATE TABLE design_assignment (
  project_id INT,
  designer_id INT,
  bonus FLOAT,
  PRIMARY KEY (project_id, designer_id)
);

INSERT INTO design_assignment VALUES
(1, 1, 20),
(1, 2, 15),
(2, 3, 10);

-- ========================
-- Table: work_log (thay work)
-- ========================
CREATE TABLE work_log (
  project_id INT,
  staff_id INT,
  work_date DATE,
  quantity INT,
  PRIMARY KEY (project_id, staff_id)
);

INSERT INTO work_log VALUES
(1, 1, '2000-05-12', 10),
(1, 2, '2000-05-15', 8),
(2, 3, '2001-06-20', 12);