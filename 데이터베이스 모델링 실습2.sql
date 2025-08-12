/*
	날짜 : 2025/08/12
    이름 : 이다은
	내용 : 데이터베이스 모델링 실습2
*/

-- 사용자 추가
create user 'university'@'%' identified by '1234';
grant all privileges on university.* to 'university'@'%'; 
-- university db의 모든 권한을 university% user에게 준다!
flush privileges;


-- 데이터 입력

insert into student values ('20101001', 10, 'P10101', '정우성', '760121-1234567', '010-1101-7601', null, '서울');
insert into student values ('20101002', 10, 'P10101', '이정재', '750611-1234567', '010-1102-7506', null, '서울');
insert into student values ('20111011', 11, 'P11103', '전지현', '890530-1234567', '010-1103-8905', 'jjh@naver.com' , null);
insert into student values ('20111013', 11, 'P11103', '이나영', '790413-1234567', '010-2101-7904', 'lee@naver.com', '대전');
insert into student values ('20111014', 11, 'P11104', '원빈', '660912-1234567', '010-2104-6609', 'one@daum.net', '대전');
insert into student values ('21221010', 22, 'P22110', '장동건', '790728-1234567', '010-3101-7907', 'jang@naver.com', '대구');
insert into student values ('21231002', 23, 'P23102', '고소영', '840615-1234567', '010-4101-8406', 'goso@daum.net' , null);
insert into student values ('22311011', 31, 'P31104', '김연아', '651021-1234567', '010-5101-6510', 'yuna@daum.net', '대구');
insert into student values ('22311014', 31, 'P31104', '유재석', '721128-1234567', '010-6101-7211', null, '부산');
insert into student values ('22401001', 40, 'P40101', '강호동', '920907-1234567', '010-7103-9209', null, '부산');
insert into student values ('22401002', 40, 'P40101', '조인성', '891209-1234567', '010-7104-8912', 'join@gmail.com', '광주');
insert into student values ('22421003', 42, 'P42103', '강동원', '770314-1234567', '010-8101-7703', 'dong@naver.com', '광주');


insert into professor values ('P10101', 10, '김유신', '750120-1234567', '010-1101-1976', 'kimys@hg.ac.kr', '서울');
insert into professor values ('P10102', 10, '계백', '740610-1234567', '010-1102-1975', 'gaeback@hg.ac.kr', '서울');
insert into professor values ('P11101', 11, '김관창', '880529-1234567', '010-1103-1989', 'kwanch@hg.ac.kr', '대전');
insert into professor values ('P11103', 11, '김춘추', '780412-1234567', '010-2101-1979', 'kimcc@hg.ac.kr', null);
insert into professor values ('P11104', 11, '이사부', '650911-1234567', '010-2104-1966', 'leesabu@hg.ac.kr', '대전');
insert into professor values ('P22110', 22, '장보고', '780727-1234567', '010-3101-1979', 'jangbg@hg.ac.kr', '대구');
insert into professor values ('P23102', 23, '선덕여왕', '830614-1234567', '010-4101-1984', 'gueen@hg.ac.kr', null);
insert into professor values ('P31101', 31, '강감찬', '641020-1234567', '010-5101-1965', 'kang@hg.ac.kr', '대구');
insert into professor values ('P31104', 31, '신사임당', '711127-1234567', '010-6101-1972', 'sinsa@hg.ac.kr', '부산');
insert into professor values ('P40101', 40, '이이', '910906-1234567', '010-7103-1992', 'leelee@hg.ac.kr', '부산');
insert into professor values ('P40102', 40, '이황', '881208-1234567', '010-7104-1989', 'hwang@hg.ac.kr', null);
insert into professor values ('P42103', 42, '송상현', '760313-1234567', '010-8101-1977', 'ssh@hg.ac.kr', '광주');

insert into Department values (10, '국어국문학과', '051-510-1010');
insert into Department values (11, '영어영문학과', '051-510-1011');
insert into Department values (20, '경영학과', '051-510-1020');
insert into Department values (21, '경제학과', '051-510-1021');
insert into Department values (22, '정치외교학과', '051-510-1022');
insert into Department values (23, '사회복지학과', '051-510-1023');
insert into Department values (30, '수학과', '051-510-1030');
insert into Department values (31, '통계학과', '051-510-1031');
insert into Department values (32, '생명과학과', '051-510-1032');
insert into Department values (40, '기계공학과', '051-510-1040');
insert into Department values (41, '전자공학과', '051-510-1041');
insert into Department values (42, '컴퓨터공학과', '051-510-1042');

insert into Course values ('101001', 'P10101', '대학 글쓰기', 2, 100, '본102');
insert into Course values ('101002', 'P10102', '한국어음운론', 3, 300, '본102');
insert into Course values ('101003', 'P10102', '한국현대문학사', 3, 300, '본103');
insert into Course values ('111011', 'P11103', '중세영문학', 3, 200, '본201');
insert into Course values ('111012', 'P11104', '영미시', 3, 200, '본201');
insert into Course values ('231110', 'P23102', '사회복지학개론', 2, 180, '별관103');
insert into Course values ('311002', 'P31101', '통계의 이해', 2, 160, '별관303');
insert into Course values ('311003', 'P31104', '기초 통계학', 3, 600, '별관303');
insert into Course values ('401019', 'P40101', '기계역학', 3, 600, '공학관 102');
insert into Course values ('421012', 'P42103', '데이터베이스', 3, 800, '공학관 103');

insert into enrollment (stdNo, csNo, proNo) values ('20101001', '101001', 'P10101');
insert into enrollment (stdNo, csNo, proNo) values ('20101001', '101002', 'P10102');
insert into enrollment (stdNo, csNo, proNo) values ('20111013', '111011', 'P11103');
insert into enrollment (stdNo, csNo, proNo) values ('21231002', '231110', 'P23102');
insert into enrollment (stdNo, csNo, proNo) values ('22401001', '401019', 'P40101');
insert into enrollment (stdNo, csNo, proNo) values ('22401001', '421012', 'P42103');
insert into enrollment (stdNo, csNo, proNo) values ('20101001', '101003', 'P10102');
insert into enrollment (stdNo, csNo, proNo) values ('22421003', '311003', 'P31104');
insert into enrollment (stdNo, csNo, proNo) values ('22421003', '421012', 'P42103');
insert into enrollment (stdNo, csNo, proNo) values ('20111013', '111012', 'P11104');

-- 문제1
select stdno, stdName, stdHp, d.depNo, depName
from student s
join department d on d.depno = s.depno;

-- 문제2
select proNo, proName, proHp, p.depNo, depName
from professor p
join department d on p.depno = d.depno;

-- 문제3
select csNo, csName, p.proName, p.proHp
from course c
join professor p on p.proNo = c.proNo;

-- 문제4
select csNo, csName, p.proNo, p.proHp, p.proName, d.depNo, d.depName
from course c
join professor p on p.prono = c.prono
join department d on p.depNo = d.depNo;

-- 문제5
select e.stdNo, s.stdName, e.csNo, c.csName, p.proNo, p.proName
from enrollment e
join student s on s.stdNo = e.stdNo
join course c on c.csNo = e.csNo
join professor p on p.proNo = e.proNo;

-- 문제6
update Enrollment set scoreAttd=ceil(rand()*100), scoreMid=ceil(rand()*100), scoreFinal=ceil(rand()*100)
where stdNo!='500000';

-- 문제7
update Enrollment set scoreTotal = (scoreAttd+scoreMid+scoreFinal)/3
where stdNo!='80';

-- 문제8
update Enrollment set scoreGrade = (
	case
		when scoreTotal>=90 then 'A'
        when scoreTotal>=80 then 'B'
        when scoreTotal>=70 then 'C'
        when scoreTotal>=60 then 'D'
        when scoreTotal>=50 then 'E'
        else 'F'
    end
)
where stdNo!='90';

-- 문제9
select scoreTotal as "가장 큰 총점" from Enrollment
order by scoreTotal desc
Limit 1;

-- 문제10
select s.stdname, avg(scoreTotal) as "총점 평균"
from enrollment e
join student s on s.stdNo = e.stdNo
group by stdname
Having stdname="정우성";

