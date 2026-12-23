-- Schema for the Task Management Web App.
--
-- The original database export was not kept in the repository, so this file was
-- reconstructed from the queries in the PHP source. Table and column names
-- (including the spelling "registeration") match the code exactly.
-- The rows in the lookup tables are sample values; change them freely.

CREATE DATABASE IF NOT EXISTS mydatabase
  CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE mydatabase;

CREATE TABLE IF NOT EXISTS registeration (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  name      VARCHAR(100) NOT NULL,
  email     VARCHAR(150) NOT NULL UNIQUE,
  age       INT          NOT NULL,
  city      VARCHAR(100) NOT NULL,
  cnic      BIGINT       NOT NULL,  -- register.php binds this as an integer
  contact   BIGINT       NOT NULL,  -- register.php binds this as an integer
  password  VARCHAR(255) NOT NULL   -- password_hash() output
);

CREATE TABLE IF NOT EXISTS priority (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  priority  VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS days (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  days  VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS category (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  task  VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS tasks (
  id                INT AUTO_INCREMENT PRIMARY KEY,
  task_description  VARCHAR(255) NOT NULL,
  task_detail       TEXT         NOT NULL,
  start_date        DATE         NOT NULL,
  end_date          DATE         NOT NULL,
  priority_id       INT          NOT NULL,
  days_id           INT          NOT NULL,
  task_id           INT          NOT NULL,  -- references category.id
  registeration_id  INT          NOT NULL,  -- owner of the task
  FOREIGN KEY (priority_id)      REFERENCES priority(id),
  FOREIGN KEY (days_id)          REFERENCES days(id),
  FOREIGN KEY (task_id)          REFERENCES category(id),
  FOREIGN KEY (registeration_id) REFERENCES registeration(id)
);

INSERT INTO priority (priority) VALUES ('High'), ('Medium'), ('Low');
INSERT INTO days (days) VALUES
  ('Monday'), ('Tuesday'), ('Wednesday'), ('Thursday'), ('Friday');
INSERT INTO category (task) VALUES ('Study'), ('Work'), ('Personal');
