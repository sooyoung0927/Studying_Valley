
DROP DATABASE IF EXISTS studyingvally;
CREATE DATABASE studyingvally;

create user 'samsam'@'%' IDENTIFIED by 'samsam';
GRANT ALL PRIVILEGES ON studyingvally.* to 'samsam';

-- WANTED_LMS 사용

USE studyingvally;

-- SHOW TABLES: 현재 테이블 목록 확인.
SHOW TABLES; ;
