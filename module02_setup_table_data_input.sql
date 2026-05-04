SET FOREIGN_KEY_CHECKS = 0; -- 외래키 제약조건 무시 (안전한 초기화를 위해)

-- ==========================================
-- [1] 테이블 생성 스크립트
-- ==========================================

-- 1. admin 테이블
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin` (
    `admin_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '관리자 번호',
    `admin_id` VARCHAR(50) NOT NULL COMMENT '아이디',
    `admin_password` VARCHAR(255) NOT NULL COMMENT '비밀번호',
    PRIMARY KEY (`admin_no`)
) COMMENT = '관리자 정보';

-- 2. user 테이블
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
    `user_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '유저번호',
    `user_id` VARCHAR(50) NOT NULL COMMENT '아이디',
    `user_password` VARCHAR(255) NOT NULL COMMENT '비밀번호',
    `user_phone_number` VARCHAR(20) NOT NULL COMMENT '전화번호',
    `user_email` VARCHAR(100) NOT NULL COMMENT '이메일',
    `user_role` VARCHAR(20) NOT NULL COMMENT '유저역할 (예: STUDENT, TEACHER)',
    `user_nickname` VARCHAR(50) NOT NULL COMMENT '닉네임',
    `user_name` VARCHAR(50) NOT NULL COMMENT '이름',
    `user_status` VARCHAR(20) NOT NULL COMMENT '계정상태 (예: ACTIVE, INACTIVE)',
    `user_gender` VARCHAR(10) NOT NULL COMMENT '성별',
    PRIMARY KEY (`user_no`)
) COMMENT = '사용자 정보';

-- 3. course 테이블
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course` (
    `course_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '강의번호',
    `course_title` VARCHAR(255) NOT NULL COMMENT '강의제목',
    `course_description` TEXT NOT NULL COMMENT '강의 설명',
    `course_created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '개설시간',
    `course_status` VARCHAR(20) NOT NULL COMMENT '강의 오픈 여부 (예: OPEN, CLOSED)',
    `course_send_approve` TINYINT(1) NOT NULL COMMENT '승인요청여부 (0: 미요청, 1: 요청)',
    `user_no` BIGINT COMMENT '유저번호 (강사)',
    PRIMARY KEY (`course_id`)
) COMMENT = '강의 정보';

-- 4. chapter 테이블
DROP TABLE IF EXISTS `chapter`;
CREATE TABLE `chapter` (
    `chap_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '챕터번호',
    `chap_title` VARCHAR(255) NOT NULL COMMENT '챕터제목',
    `chap_desc` TEXT NOT NULL COMMENT '챕터 설명',
    `chap_url` VARCHAR(255) NOT NULL COMMENT '첨부파일/영상 경로',
    `course_id` BIGINT COMMENT '강의번호',
    PRIMARY KEY (`chap_no`)
) COMMENT = '챕터 정보';

-- 5. chapter_attempt 테이블
DROP TABLE IF EXISTS `chapter_attempt`;
CREATE TABLE `chapter_attempt` (
    `chapter_attempt_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '챕터수강아이디',
    `user_no` BIGINT COMMENT '유저번호',
    `chap_no` BIGINT COMMENT '챕터번호',
    PRIMARY KEY (`chapter_attempt_id`)
) COMMENT = '챕터 수강 기록';

-- 6. course_notice 테이블 (이름 변경)
DROP TABLE IF EXISTS `course_notice`;
CREATE TABLE `course_notice` (
    `course_notice_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '강의공지번호',
    `course_notice_title` VARCHAR(255) NOT NULL COMMENT '강의 제목',
    `course_notice_desc` TEXT NOT NULL COMMENT '강의 내용',
    `user_no` BIGINT COMMENT '유저번호',
    `course_id` BIGINT COMMENT '강의번호',
    PRIMARY KEY (`course_notice_no`)
) COMMENT = '강의별 공지사항';

-- 7. enrollment 테이블
DROP TABLE IF EXISTS `enrollment`;
CREATE TABLE `enrollment` (
    `enrollment_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '수강등록번호',
    `enrollment_process` DECIMAL(5,2) NOT NULL DEFAULT 0.00 COMMENT '수강진행률 (%)',
    `user_no` BIGINT COMMENT '유저번호',
    `course_id` BIGINT NOT NULL COMMENT '강의번호',
    PRIMARY KEY (`enrollment_no`)
) COMMENT = '수강 등록 내역';

-- 8. evaluations 테이블
DROP TABLE IF EXISTS `evaluations`;
CREATE TABLE `evaluations` (
    `evaluation_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '강의평번호',
    `evaluation_score` DECIMAL(3,1) NOT NULL COMMENT '강의평 점수 (예: 4.5)',
    `evaluation_desc` TEXT NOT NULL COMMENT '강의평내용',
    `course_id` BIGINT NOT NULL COMMENT '강의번호',
    `user_no` BIGINT COMMENT '유저번호',
    PRIMARY KEY (`evaluation_no`)
) COMMENT = '강의 평가';

-- 9. notice 테이블
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
    `notice_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '공지사항번호',
    `notice_title` VARCHAR(255) NOT NULL COMMENT '공지사항 제목',
    `notice_desc` TEXT NOT NULL COMMENT '공지사항 내용',
    PRIMARY KEY (`notice_no`)
) COMMENT = '전체 공지사항';

-- 10. question_course 테이블 (이름 변경)
DROP TABLE IF EXISTS `question_course`;
CREATE TABLE `question_course` (
    `question_course_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '강사질문함 번호',
    `question_course_title` VARCHAR(255) NOT NULL COMMENT '강사질문함 제목',
    `question_course_desc` TEXT NOT NULL COMMENT '강사질문함 내용',
    `user_no` BIGINT NOT NULL COMMENT '유저번호',
    `course_id` BIGINT COMMENT '강의번호',
    PRIMARY KEY (`question_course_no`)
) COMMENT = '강사 질문 게시판';

-- 11. question_tech 테이블 (이름, PK 변경)
DROP TABLE IF EXISTS `question_tech`;
CREATE TABLE `question_tech` (
    `question_tech_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '문의함번호',
    `question_title` VARCHAR(255) NOT NULL COMMENT '문의함 제목',
    `question_desc` TEXT NOT NULL COMMENT '문의함 내용',
    `course_id` BIGINT COMMENT '강의번호 (관련 있을 경우)',
    `user_no` BIGINT COMMENT '유저번호',
    PRIMARY KEY (`question_tech_no`)
) COMMENT = '기술/일반 문의함';

-- 12. question_tech_count 테이블 (이름, PK 변경)
DROP TABLE IF EXISTS `question_tech_count`;
CREATE TABLE `question_tech_count` (
    `question_tech_count_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '문의정보번호',
    `question_title` INT NOT NULL DEFAULT 0 COMMENT '문의함 횟수',
    `user_no` BIGINT COMMENT '유저번호',
    PRIMARY KEY (`question_tech_count_no`)
) COMMENT = '유저별 문의 횟수 관리';

-- 13. quiz 테이블
DROP TABLE IF EXISTS `quiz`;
CREATE TABLE `quiz` (
    `quiz_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '퀴즈번호',
    `quiz_title` VARCHAR(255) NOT NULL COMMENT '퀴즈 제목',
    `chap_no` BIGINT COMMENT '챕터번호',
    PRIMARY KEY (`quiz_no`)
) COMMENT = '챕터별 퀴즈';

-- 14. quiz_attempt 테이블 (점수 기준 변경)
DROP TABLE IF EXISTS `quiz_attempt`;
CREATE TABLE `quiz_attempt` (
    `quiz_attempt_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '퀴즈시험완료목록',
    `quiz_score` INT NOT NULL COMMENT '성적 (맞은 갯수)',
    `quiz_result` TINYINT(1) NOT NULL COMMENT '퀴즈 제출 여부 (0: 미제출, 1: 제출)',
    `quiz_no` BIGINT COMMENT '퀴즈번호',
    `user_no` BIGINT COMMENT '유저번호',
    PRIMARY KEY (`quiz_attempt_id`)
) COMMENT = '퀴즈 응시 기록';

-- 15. quiz_list 테이블
DROP TABLE IF EXISTS `quiz_list`;
CREATE TABLE `quiz_list` (
    `quiz_list_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '문제번호',
    `quiz_title` VARCHAR(255) NOT NULL COMMENT '문제 제목(내용)',
    `quiz_desc` TEXT NOT NULL COMMENT '문제 보기 및 상세설명',
    `quiz_answer` VARCHAR(255) NOT NULL COMMENT '문제답',
    `quiz_answer_desc` TEXT NOT NULL COMMENT '문제해설',
    `quiz_no` BIGINT COMMENT '소속 퀴즈번호', 
    PRIMARY KEY (`quiz_list_no`)
) COMMENT = '퀴즈 문항 목록';

-- 16. report 테이블
DROP TABLE IF EXISTS `report`;
CREATE TABLE `report` (
    `report_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '신고번호',
    `report_title` VARCHAR(255) NOT NULL COMMENT '신고제목',
    `report_desc` TEXT NOT NULL COMMENT '신고내용',
    `user_no` BIGINT COMMENT '유저번호 (신고자)',
    PRIMARY KEY (`report_no`)
) COMMENT = '신고 내역';

-- 17. report_count 테이블
DROP TABLE IF EXISTS `report_count`;
CREATE TABLE `report_count` (
    `report_count_no` BIGINT NOT NULL AUTO_INCREMENT COMMENT '신고정보관리번호',
    `report_count` INT NOT NULL DEFAULT 0 COMMENT '신고당한 횟수',
    `user_no` BIGINT NOT NULL COMMENT '유저번호 (대상자)',
    PRIMARY KEY (`report_count_no`)
) COMMENT = '유저별 신고당한 횟수 관리';


-- ==========================================
-- [2] 더미 데이터 스크립트
-- ==========================================

-- 1. admin (관리자 1명으로 수정)
INSERT INTO `admin` (`admin_no`, `admin_id`, `admin_password`) VALUES
(1, 'superadmin', 'admin123!');

-- 2. user (TEACHER 5명, STUDENT 10명 / 일부 INACTIVE 상태 추가)
INSERT INTO `user` (`user_no`, `user_id`, `user_password`, `user_phone_number`, `user_email`, `user_role`, `user_nickname`, `user_name`, `user_status`, `user_gender`) VALUES
(1, 'teacher01', 'pw123', '010-1111-0001', 't1@test.com', 'TEACHER', '김강사', '김철수', 'ACTIVE', 'M'),
(2, 'teacher02', 'pw123', '010-1111-0002', 't2@test.com', 'TEACHER', '이강사', '이영희', 'ACTIVE', 'F'),
(3, 'teacher03', 'pw123', '010-1111-0003', 't3@test.com', 'TEACHER', '박강사', '박민수', 'ACTIVE', 'M'),
(4, 'teacher04', 'pw123', '010-1111-0004', 't4@test.com', 'TEACHER', '최강사', '최수진', 'ACTIVE', 'F'),
(5, 'teacher05', 'pw123', '010-1111-0005', 't5@test.com', 'TEACHER', '정강사', '정동석', 'INACTIVE', 'M'), -- 정지/탈퇴 강사
(6, 'stu01', 'pw123', '010-2222-0001', 'stu1@test.com', 'STUDENT', '공부왕', '강학생', 'ACTIVE', 'M'),
(7, 'stu02', 'pw123', '010-2222-0002', 'stu2@test.com', 'STUDENT', '합격기원', '조학생', 'ACTIVE', 'F'),
(8, 'stu03', 'pw123', '010-2222-0003', 'stu3@test.com', 'STUDENT', '열공중', '윤학생', 'ACTIVE', 'M'),
(9, 'stu04', 'pw123', '010-2222-0004', 'stu4@test.com', 'STUDENT', '자격증', '장학생', 'ACTIVE', 'F'),
(10, 'stu05', 'pw123', '010-2222-0005', 'stu5@test.com', 'STUDENT', '코딩러', '임학생', 'ACTIVE', 'M'),
(11, 'stu06', 'pw123', '010-2222-0006', 'stu6@test.com', 'STUDENT', '웹마스터', '한학생', 'ACTIVE', 'F'),
(12, 'stu07', 'pw123', '010-2222-0007', 'stu7@test.com', 'STUDENT', '디자이너', '오학생', 'ACTIVE', 'M'),
(13, 'stu08', 'pw123', '010-2222-0008', 'stu8@test.com', 'STUDENT', '데이터맨', '서학생', 'ACTIVE', 'M'),
(14, 'stu09', 'pw123', '010-2222-0009', 'stu9@test.com', 'STUDENT', '프론트', '신학생', 'INACTIVE', 'F'), -- 휴면 학생
(15, 'stu10', 'pw123', '010-2222-0010', 'stu10@test.com', 'STUDENT', '백엔드', '권학생', 'INACTIVE', 'M'); -- 정지 학생

-- 3. course 
INSERT INTO `course` (`course_id`, `course_title`, `course_description`, `course_created_at`, `course_status`, `course_send_approve`, `user_no`) VALUES
(1, '자바 기초', '초보자를 위한 자바', '2023-01-01 10:00:00', 'OPEN', 1, 1),
(2, '스프링 부트', '스프링 부트 실전', '2023-01-02 10:00:00', 'OPEN', 1, 1),
(3, '파이썬 기초', '파이썬 데이터 분석', '2023-01-03 10:00:00', 'OPEN', 1, 2),
(4, '머신러닝 입문', 'AI와 머신러닝', '2023-01-04 10:00:00', 'CLOSED', 0, 2),
(5, 'HTML/CSS', '웹 퍼블리싱', '2023-01-05 10:00:00', 'OPEN', 1, 3),
(6, '자바스크립트', '동적 웹 만들기', '2023-01-06 10:00:00', 'OPEN', 1, 3),
(7, '리액트 실전', 'React.js 마스터', '2023-01-07 10:00:00', 'OPEN', 1, 4),
(8, '뷰 기초', 'Vue.js 기초', '2023-01-08 10:00:00', 'CLOSED', 1, 4),
(9, '오라클 DB', '데이터베이스 기초', '2023-01-09 10:00:00', 'OPEN', 1, 5),
(10, 'MySQL 튜닝', '쿼리 최적화', '2023-01-10 10:00:00', 'OPEN', 1, 5),
(11, '알고리즘', '코딩 테스트 대비', '2023-01-11 10:00:00', 'OPEN', 1, 1),
(12, '자료구조', '기본 자료구조', '2023-01-12 10:00:00', 'OPEN', 1, 2),
(13, '네트워크', 'CS 네트워크', '2023-01-13 10:00:00', 'CLOSED', 0, 3),
(14, '운영체제', 'CS 운영체제', '2023-01-14 10:00:00', 'OPEN', 1, 4),
(15, '도커/쿠버네티스', '인프라 구축', '2023-01-15 10:00:00', 'OPEN', 1, 5);

-- 4. chapter
INSERT INTO `chapter` (`chap_no`, `chap_title`, `chap_desc`, `chap_url`, `course_id`) VALUES
(1, '자바의 이해', '자바란 무엇인가', '/video/java_01.mp4', 1),
(2, '변수와 타입', '데이터 타입 설명', '/video/java_02.mp4', 1),
(3, '스프링 MVC', 'MVC 패턴 이해', '/video/spring_01.mp4', 2),
(4, '파이썬 설치', '환경 구축', '/video/py_01.mp4', 3),
(5, '회귀분석', '선형 회귀', '/video/ml_01.mp4', 4),
(6, 'HTML 태그', '기본 태그', '/video/html_01.mp4', 5),
(7, 'DOM 제어', 'JS로 DOM 다루기', '/video/js_01.mp4', 6),
(8, '리액트 훅', 'useState, useEffect', '/video/react_01.mp4', 7),
(9, '뷰 인스턴스', 'Vue 라이프사이클', '/video/vue_01.mp4', 8),
(10, 'SELECT문', '데이터 조회', '/video/db_01.mp4', 9),
(11, '인덱스 구조', 'B-Tree 인덱스', '/video/db_02.mp4', 10),
(12, '정렬 알고리즘', '버블, 선택, 삽입', '/video/algo_01.mp4', 11),
(13, '스택과 큐', '기본 자료구조 이해', '/video/ds_01.mp4', 12),
(14, 'TCP/IP', '프로토콜 이해', '/video/net_01.mp4', 13),
(15, '도커 컨테이너', '컨테이너 실행', '/video/docker_01.mp4', 15);

-- 5. chapter_attempt 
INSERT INTO `chapter_attempt` (`chapter_attempt_id`, `user_no`, `chap_no`) VALUES
(1, 6, 1), (2, 6, 2), (3, 7, 3), (4, 8, 4), (5, 9, 5),
(6, 10, 6), (7, 11, 7), (8, 12, 8), (9, 13, 9), (10, 14, 10),
(11, 15, 11), (12, 6, 12), (13, 7, 13), (14, 8, 14), (15, 9, 15);

-- 6. course_notice (테이블명 변경)
INSERT INTO `course_notice` (`course_notice_no`, `course_notice_title`, `course_notice_desc`, `user_no`, `course_id`) VALUES
(1, '개강 안내', '강의가 시작되었습니다.', 1, 1),
(2, '교재 안내', '교재 파일 첨부합니다.', 1, 2),
(3, '파이썬 실습', '실습 환경 설정 필독', 2, 3),
(4, '휴강 안내', '이번 주 휴강입니다.', 2, 4),
(5, '과제 제출', '과제 기한 엄수 바랍니다.', 3, 5),
(6, '시험 일정', '중간고사 일정입니다.', 3, 6),
(7, '리액트 Q&A', '질문은 게시판 이용', 4, 7),
(8, 'Vue 참고자료', '공식 문서 링크', 4, 8),
(9, '오라클 설치', '설치 가이드', 5, 9),
(10, '튜닝 주의사항', 'DB 백업 필수', 5, 10),
(11, '알고리즘 사이트', '백준, 프로그래머스', 1, 11),
(12, '자료구조 과제', '과제 안내', 2, 12),
(13, '네트워크 실습', '패킷 트레이서 설치', 3, 13),
(14, '운영체제 교재', '공룡책 참고', 4, 14),
(15, '도커 허브', '계정 생성 안내', 5, 15);

-- 7. enrollment
INSERT INTO `enrollment` (`enrollment_no`, `enrollment_process`, `user_no`, `course_id`) VALUES
(1, 100.00, 6, 1), (2, 50.50, 7, 2), (3, 20.00, 8, 3), (4, 0.00, 9, 4), (5, 80.00, 10, 5),
(6, 10.00, 11, 6), (7, 45.00, 12, 7), (8, 90.00, 13, 8), (9, 30.00, 14, 9), (10, 100.00, 15, 10),
(11, 75.00, 6, 11), (12, 60.00, 7, 12), (13, 0.00, 8, 13), (14, 15.00, 9, 14), (15, 95.00, 10, 15);

-- 8. evaluations
INSERT INTO `evaluations` (`evaluation_no`, `evaluation_score`, `evaluation_desc`, `course_id`, `user_no`) VALUES
(1, 5.0, '최고의 강의입니다!', 1, 6), (2, 4.5, '유익했습니다.', 2, 7),
(3, 4.0, '설명이 좋아요.', 3, 8), (4, 3.5, '조금 어렵네요.', 5, 10),
(5, 5.0, '실무에 도움됩니다.', 6, 11), (6, 4.5, '리액트 완벽 마스터', 7, 12),
(7, 4.0, '뷰 기초 다지기 좋음', 8, 13), (8, 3.0, 'DB는 역시 어려워요', 9, 14),
(9, 5.0, '명강의입니다.', 10, 15), (10, 4.5, '알고리즘 이해 쏙쏙', 11, 6),
(11, 4.0, '기본기 탄탄', 12, 7), (12, 2.5, '소리가 잘 안들려요', 1, 8),
(13, 5.0, '운영체제 정복!', 14, 9), (14, 4.5, '도커 신세계', 15, 10),
(15, 5.0, '강추합니다.', 2, 11);

-- 9. notice 
INSERT INTO `notice` (`notice_no`, `notice_title`, `notice_desc`) VALUES
(1, '사이트 오픈 안내', '환영합니다!'), (2, '점검 안내', '새벽 2시 점검'),
(3, '이벤트', '수강평 작성 이벤트'), (4, '서버 안정화', '안정화 완료'),
(5, '신규 강의', '다음달 신규 강의'), (6, '앱 출시', '모바일 앱 출시'),
(7, '이용약관 변경', '약관 변경 안내'), (8, '개인정보 처리방침', '처리방침 개정'),
(9, '결제 오류 안내', '복구 완료'), (10, '추석 연휴', '고객센터 휴무'),
(11, '설날 연휴', '고객센터 휴무'), (12, '수강권 할인', '기간 한정 세일'),
(13, '우수 수강생', '이달의 수강생 발표'), (14, '강사 모집', '신규 강사 채용'),
(15, '환불 규정', '환불 규정 안내');

-- 10. question_course (테이블명 변경)
INSERT INTO `question_course` (`question_course_no`, `question_course_title`, `question_course_desc`, `user_no`, `course_id`) VALUES
(1, '이해가 안가요', '이 부분 설명 좀..', 6, 1),
(2, '오류가 납니다', '에러코드 첨부', 7, 2),
(3, '파이썬 버전', '몇 버전 써야하나요?', 8, 3),
(4, '수학 지식', '선형대수 필수인가요?', 9, 4),
(5, 'CSS가 안먹혀요', '선택자 질문', 10, 5),
(6, '비동기 처리', 'Promise와 async 차이', 11, 6),
(7, '리액트 라우터', 'v6 업데이트 질문', 12, 7),
(8, '컴포넌트 통신', 'props 질문', 13, 8),
(9, '조인 질문', 'LEFT JOIN 헷갈려요', 14, 9),
(10, '인덱스 타는지', '실행계획 확인법', 15, 10),
(11, '시간복잡도', '이 코드 O(n) 맞나요?', 6, 11),
(12, '트리 탐색', 'DFS BFS 비교', 7, 12),
(13, '포트포워딩', '이해를 못했습니다', 8, 13),
(14, '데드락', '교착상태 예제', 9, 14),
(15, 'yaml 작성법', '띄어쓰기 오류', 10, 15);

-- 11. question_tech (테이블명 및 PK 변경)
INSERT INTO `question_tech` (`question_tech_no`, `question_title`, `question_desc`, `course_id`, `user_no`) VALUES
(1, '동영상 재생 오류', '화면이 까맣게 나와요', 1, 6),
(2, '결제 취소', '환불해주세요', NULL, 7),
(3, '수강기간 연장', '연장 가능한가요?', 3, 8),
(4, '아이디 찾기', '이메일 변경요청', NULL, 9),
(5, '영수증 발급', '어디서 하나요?', NULL, 10),
(6, '모바일 재생', '앱에서 끊겨요', 6, 11),
(7, '교재 다운로드', '파일이 안열림', 7, 12),
(8, '회원 탈퇴', '탈퇴 메뉴 못찾겠어요', NULL, 13),
(9, '비밀번호 변경', '링크가 만료됨', NULL, 14),
(10, '강사 지원', '자격 요건 문의', NULL, 15),
(11, '수료증 발급', '이름 수정해주세요', 11, 6),
(12, '수강 확인서', '도장 찍힌거 필요', NULL, 7),
(13, '화면 해상도', '1080p 안되나요', 13, 8),
(14, '자막 지원', '영어 자막 있나요', 14, 9),
(15, '포인트 사용', '결제시 포인트 미적용', NULL, 10);

-- 12. question_tech_count (테이블명 및 PK 변경)
INSERT INTO `question_tech_count` (`question_tech_count_no`, `question_title`, `user_no`) VALUES
(1, 1, 6), (2, 1, 7), (3, 1, 8), (4, 1, 9), (5, 1, 10),
(6, 1, 11), (7, 1, 12), (8, 1, 13), (9, 1, 14), (10, 1, 15),
(11, 2, 6), (12, 2, 7), (13, 2, 8), (14, 2, 9), (15, 2, 10);

-- 13. quiz
INSERT INTO `quiz` (`quiz_no`, `quiz_title`, `chap_no`) VALUES
(1, '자바 기본 퀴즈', 1), (2, '타입 복습', 2), (3, 'MVC 패턴 퀴즈', 3),
(4, '파이썬 기초 퀴즈', 4), (5, '회귀분석 기초', 5), (6, 'HTML 태그 맞추기', 6),
(7, 'DOM 이해도 평가', 7), (8, '리액트 훅 퀴즈', 8), (9, '뷰 인스턴스 퀴즈', 9),
(10, 'SQL 조회 퀴즈', 10), (11, '인덱스 퀴즈', 11), (12, '정렬 시간복잡도', 12),
(13, '자료구조 퀴즈', 13), (14, '네트워크 퀴즈', 14), (15, '도커 명령어', 15);

-- 14. quiz_attempt (맞은 갯수 기준으로 점수 0~10으로 수정)
INSERT INTO `quiz_attempt` (`quiz_attempt_id`, `quiz_score`, `quiz_result`, `quiz_no`, `user_no`) VALUES
(1, 10, 1, 1, 6), (2, 8, 1, 2, 6), (3, 9, 1, 3, 7),
(4, 7, 1, 4, 8), (5, 6, 1, 5, 9), (6, 10, 1, 6, 10),
(7, 8, 1, 7, 11), (8, 9, 1, 8, 12), (9, 5, 1, 9, 13),
(10, 10, 1, 10, 14), (11, 4, 1, 11, 15), (12, 0, 0, 12, 6),
(13, 10, 1, 13, 7), (14, 9, 1, 14, 8), (15, 8, 1, 15, 9);

-- 15. quiz_list 
INSERT INTO `quiz_list` (`quiz_list_no`, `quiz_title`, `quiz_desc`, `quiz_answer`, `quiz_answer_desc`, `quiz_no`) VALUES
(1, '자바 창시자', '자바를 개발한 사람은?', '제임스 고슬링', '썬 마이크로시스템즈의 제임스 고슬링입니다.', 1),
(2, '정수 타입', '가장 기본이 되는 정수 타입은?', 'int', '자바의 기본 정수형은 int입니다.', 2),
(3, '스프링 C', 'MVC에서 C의 약자는?', 'Controller', 'Model, View, Controller', 3),
(4, '출력 함수', '파이썬의 출력 함수는?', 'print()', '화면에 출력할 때 사용합니다.', 4),
(5, '회귀 선', '예측을 위한 선형식', 'y=wx+b', '가중치와 편향을 사용합니다.', 5),
(6, '링크 태그', '하이퍼링크를 만드는 태그는?', 'a', 'anchor의 약자입니다.', 6),
(7, 'ID 선택', 'id로 요소를 찾는 메서드는?', 'getElementById', 'DOM API입니다.', 7),
(8, '상태 관리', '리액트 상태관리 훅은?', 'useState', '가장 기본이 되는 훅입니다.', 8),
(9, '양방향 바인딩', '뷰의 양방향 바인딩 디렉티브는?', 'v-model', '폼 입력에 사용합니다.', 9),
(10, '모든 컬럼 조회', '모든 데이터를 조회하는 기호는?', '*', '별표를 사용합니다.', 10),
(11, '인덱스 목적', '인덱스를 사용하는 주 목적은?', '검색 속도 향상', '조회 성능을 높입니다.', 11),
(12, '버블 정렬', '버블정렬의 최악 시간복잡도는?', 'O(n^2)', '이중 for문을 사용합니다.', 12),
(13, 'LIFO', '나중에 들어온 것이 먼저 나가는 구조는?', 'Stack', '스택의 특징입니다.', 13),
(14, '포트 번호', 'HTTP의 기본 포트는?', '80', 'HTTPS는 443입니다.', 14),
(15, '도커 이미지', '도커 이미지를 만드는 파일은?', 'Dockerfile', '설정 스크립트 파일입니다.', 15);

-- 16. report 
INSERT INTO `report` (`report_no`, `report_title`, `report_desc`, `user_no`) VALUES
(1, '욕설 신고', '게시판에서 욕설 사용', 6), (2, '도배 신고', '질문게시판 도배', 7),
(3, '광고 신고', '불법 도박 사이트 홍보', 8), (4, '저작권 위반', '강의 무단 배포 링크', 9),
(5, '비방 신고', '강사 비방', 10), (6, '스팸 메일', '스팸 쪽지 발송', 11),
(7, '음란물 신고', '부적절한 프로필 사진', 12), (8, '명의 도용', '제 아이디를 사칭합니다', 13),
(9, '욕설 신고 2', '수강평에 욕설', 14), (10, '광고 신고 2', '홍보글', 15),
(11, '도배 신고 2', '같은 질문 10번 올림', 6), (12, '부적절 닉네임', '닉네임이 불쾌함', 7),
(13, '싸움 신고', '회원간 분쟁', 8), (14, '버그 악용', '포인트 버그 사용', 9),
(15, '기타 신고', '확인 부탁드립니다', 10);

-- 17. report_count 
INSERT INTO `report_count` (`report_count_no`, `report_count`, `user_no`) VALUES
(1, 1, 1), (2, 2, 2), (3, 0, 3), (4, 1, 4), (5, 0, 5),
(6, 3, 6), (7, 1, 7), (8, 0, 8), (9, 2, 9), (10, 0, 10),
(11, 1, 11), (12, 0, 12), (13, 4, 13), (14, 0, 14), (15, 1, 15);

SET FOREIGN_KEY_CHECKS = 1; -- 외래키 제약조건 복구