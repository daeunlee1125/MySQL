/*
	날짜 : 2025/08/08
    이름 : 이다은
    내용 : 3장 제약조건 실습
*/

-- 실습 3-1
create table user2 (
	uid varchar(10) primary key, -- 오라클에서는 (10)이게 바이트고 MYSQL에서는 length임
    name varchar(10),
    birth char(10),
    addr varchar(50)
);

-- 실습 3-2
insert into user2 values ('a101', '김유신', '1999-09-19', '김해시');

-- 실습 3-3
create table user3 (
	uid varchar(10) primary key,
    name varchar(10),
    birth char(10),
    hp char(13) unique, -- 중복된 값 비허용! null값은 허용임
    addr varchar(50)
);

-- 실습 3-4
insert into user3 values ('a101', '김유신', '1999-09-19', '010-1234-1001', '김해시');
insert into user3 values ('a102', '김춘추', '1999-09-20', '010-1234-1002', '경주시');
insert into user3 values ('a103', '장보고', '1998-01-20', null, '완도시');
insert into user3 values ('a104', '강감찬', '1997-01-20', null, '서울시');
select * from user3;

-- 실습 3-5
create table Parent (
	pid varchar(10) primary key,
    name varchar(10),
    birth char(10),
    addr varchar(100)
);
create table Child (
	cid varchar(10) primary key,
    name varchar(10),
    hp char(13) unique,
    parent varchar(10),
    foreign key (parent) references parent (pid) -- 존재하지 않는 pid값 입력을 차단
);

-- 실습 3-6
insert into parent values ('p101', '홍길동', '1999-09-09', '부산시');
insert into child values ('c101', '홍아들', '010-1234-2001', 'p101');
insert into child values ('c102', '김아들', '010-1234-3001', 'p110'); -- 부모 없어서 외래키 제약조건 에러남
select * from parent;
select * from child;

-- 실습 3-7
create table user4 (
	uid varchar(10) primary key,
    name varchar(10) not null,
    gender char(1),
    age int default 1,
    hp char(13) unique, 
    addr varchar(100)
);

-- 실습 3-8
insert into user4 values ('a101', '김유신', 'M', 23, '010-1223-0001', '김해시');
insert into user4 values ('a102', '신사임당', 'F', 21, null, '강릉시');
select * from user4;

-- 실습 3-9
create table user5 (
	seq int primary key auto_increment,
    name varchar(10) not null,
    gender char(1) check (gender in ('F', 'M')),
    age int default 1 check (age>0 and age<100),
    addr varchar(20)
);

-- 실습 3-10
insert into user5 (name, gender, age, addr) values ('김유신', 'M', 23, '김해시');
insert into user5 (name, gender, age, addr) values ('신사임당', 'F', 21, '강릉시');
delete from user5 where seq=2;

insert into user5 (name, gender, age, addr) values ('허난설헌', 'F', 21, '광주시');
select * from user5;
-- seq 2번 삭제하고 다시 넣으면 seq 3으로 들어감!