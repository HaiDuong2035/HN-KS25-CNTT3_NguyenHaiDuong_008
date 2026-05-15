-- PHẦN 1: DDL – THIẾT KẾ CSDL
-- Tạo database 
create database final;
use final;

-- Tạo bảng teams
create table teams (
	team_id int primary key auto_increment,
	team_name varchar(100) not null,
    founded_year int not null,
	stadium varchar(100) not null,
	ranking_position int not null default 0
);

-- Tạo bảng coaches
create table coaches (
	coach_id int primary key auto_increment,
	full_name varchar(100) not null,
	nationality varchar(50) not null,
	experience_years int default 0,
    team_id int,
    foreign key (team_id) references teams(team_id)
);

-- Tạo bảng players
create table players (
	player_id int primary key auto_increment,
	full_name varchar(100) not null,
    jersey_number int not null,
	position varchar(50) not null,
    salary decimal(12, 2) not null,
    team_id int,
    foreign key (team_id) references teams(team_id)
);

-- Tạo bảng matches
create table matches (
	match_id int primary key auto_increment,
    home_team_id int,
    foreign key (home_team_id) references teams(team_id),
    away_team_id int,
    foreign key (away_team_id) references teams(team_id),
    match_date datetime not null,
	stadium varchar(100) not null,
	match_status varchar(30) not null default 'Scheduled'
);

-- Tạo bảng player_statistics
create table player_statistics (
	stat_id int primary key auto_increment,
    player_id int,
    foreign key (player_id) references players(player_id),
    match_id int,
    foreign key (match_id) references matches(match_id),
    goal int default 0,
    assists int default 0,
    yellow_cards int default 0,
    rating_score decimal(3, 1) default 0
);

-- PHẦN 2: DML – INSERT, UPDATE, DELETE
-- Câu 1 – INSERT
-- Viết câu lệnh chèn dữ liệu cho tất cả các bảng, mỗi bảng tối thiểu 5 bản ghi.

-- Insert bảng teams
insert into teams values
(1, 'Manchester City', 1880, 'Etihad Stadium', 1),
(2, 'Real Madrid', 1902, 'Santiago Bernabeu', 2),
(3, 'Hanoi FC', 2006, 'Hang Day Stadium', 3),
(4, 'Saigon United', 2015, 'Thong Nhat Stadium', 5),
(5, 'Thép xanh Nam Định', 1979, 'Thiên Trường Stadium', 10);

-- Insert bảng coaches
insert into coaches values
(1, 'Pep Guardiola', 'Spanish', 15, 1),
(2, 'Carlo Ancelotti', 'Italian', 25, 2),
(3, 'Chu Đình Nghiêm', 'Vietnamese', 12, 3),
(4, 'Alexandre Polking', 'German-Brazilian', 10, 4),
(5, 'Park Hang-seo', 'Korean', 30, 5);

-- Insert bảng players
insert into players values
(1, 'Erling Haaland', 9, 'Forward', 450000000, 1),
(2, 'Kevin De Bruyne', 17, 'Midfielder', 400000000, 1),
(3, 'Nguyễn Quang Hải', 19, 'Midfielder', 60000000, 3),
(4, 'Kylian Mbappe', 7, 'Forward', 500000000, 2),
(5, 'Nguyễn Văn Quyết', 10, 'Forward', 55000000, 3);

-- Insert bảng matches
insert into matches values
(1, 1, 2, '2026-05-10 19:00', 'Etihad Stadium', 'Finished'),
(2, 3, 4, '2026-05-12 18:30', 'Hang Day Stadium', 'Finished'),
(3, 5, 1, '2026-05-15 20:00', 'Thien Truong Stadium', 'Scheduled'),
(4, 2, 3, '2026-05-20 21:00', 'Santiago Bernabeu', 'Scheduled'),
(5, 4, 5, '2026-05-25 17:00', 'Thong Nhat Stadium', 'Scheduled');

-- Insert bảng player_statistics
insert into player_statistics values
(1, 1, 1, 2, 1, 0, 9.5),
(2, 4, 1, 1, 0, 1, 8.2),
(3, 3, 2, 0, 2, 0, 8.5),
(4, 5, 2, 3, 0, 0, 9),
(5, 1, 4, 0, 0, 3, 5);

-- Câu 2 – UPDATE & DELETE
-- Yêu cầu:
-- Viết câu lệnh tăng 15% lương cho các cầu thủ:
	-- Có vị trí là Forward
	-- Và có rating_score trung bình lớn hơn 8.0
-- Viết câu lệnh xóa các bản ghi trong player_statistics thỏa mãn:
	-- Có số thẻ vàng lớn hơn 2
set sql_safe_updates = 0;

update players p
join player_statistics ps
	on p.player_id = ps.player_id
set p.salary = p.salary * 1.15
where p.position = 'Forward'
and  ps.rating_score > 8.0;

delete from player_statistics
where yellow_cards > 2;

set sql_safe_updates = 1;

-- PHẦN 3: TRUY VẤN CƠ BẢN
-- Câu 1
-- Liệt kê các thông tin cầu thủ gồm:
	-- full_name
	-- jersey_number
	-- position
-- của những cầu thủ có mức lương lớn hơn 50.000.000 hoặc chơi ở vị trí Midfielder.
select
	full_name,
    jersey_number,
    position
from players
where salary > 50000000 or position = 'Midfielder';

-- Câu 2
-- Liệt kê các thông tin đội bóng gồm:
	-- team_name
	-- stadium
-- của những đội có thứ hạng từ 1 đến 5 và tên sân vận động bắt đầu bằng chữ “S”.
select
	team_name,
    stadium
from teams
where ranking_position between 1 and 5 and stadium like 'S%';

-- Câu 3
-- Liệt kê các thông tin trận đấu gồm:
	-- match_id
	-- stadium
	-- match_date
-- trong đó danh sách được sắp xếp theo ngày thi đấu mới nhất và chỉ hiển thị 3 trận ở trang thứ hai.
select
	match_id,
    stadium,
    match_date
from matches
order by match_date desc
limit 3
offset 3;

-- PHẦN 4: TRUY VẤN NÂNG CAO
-- Câu 1
-- Liệt kê các thông tin cầu thủ gồm:
	-- họ tên cầu thủ
	-- tên đội bóng
	-- số bàn thắng
	-- số kiến tạo
-- với dữ liệu được lấy từ các bảng liên quan trong hệ thống.
select
	p.full_name,
    t.team_name,
    ps.goal,
    ps.assists
from player_statistics ps
join players p
	on ps.player_id = p.player_id
join teams t
	on p.team_id = t.team_id;

-- Câu 2
-- Liệt kê các thông tin đội bóng gồm:
	-- tên đội bóng
	-- tổng số bàn thắng của các cầu thủ thuộc đội đó
-- chỉ hiển thị những đội có tổng số bàn thắng lớn hơn 10.
select
	t.team_name,
    sum(ps.goal) as total_goal
from player_statistics ps
join players p
	on ps.player_id = p.player_id
join teams t
	on p.team_id = t.team_id
group by t.team_id;

-- Câu 3
-- Liệt kê các thông tin cầu thủ gồm:
	-- player_id
	-- full_name
	-- salary
-- của những cầu thủ có mức lương cao nhất trong toàn bộ hệ thống.
select
	player_id,
	full_name,
	salary
from players
where salary = (
	select max(salary)
    from players
);

-- PHẦN 5: INDEX & VIEW
-- Câu 1
-- Tạo một chỉ mục trên bảng players dựa trên hai thông tin:
	-- position
	-- salary
-- nhằm phục vụ việc tối ưu truy vấn.
create index idx_position_salary on players(position, salary);

-- Câu 2
-- Tạo một khung nhìn dữ liệu hiển thị:
	-- tên đội bóng
	-- tổng số cầu thủ
	-- tổng quỹ lương của đội bóng
-- trong đó không tính các cầu thủ có mức lương bằng 0.
create view vw_teams as
select
	t.team_name,
    count(p.player_id) as total_player,
    sum(p.salary) as total_salary
from players p
right join teams t
	on p.team_id = t.team_id
where p.salary <> 0
group by t.team_id;

-- PHẦN 6: TRIGGER
-- Câu 1
-- Viết một trigger sao cho khi thêm mới bản ghi vào bảng player_statistics mà:
	-- goals > 10
-- thì hệ thống tự động tăng lương của cầu thủ tương ứng thêm 5%.
delimiter //

create trigger before_player_statistics_insert

before insert on player_statistics

for each row

begin
	
    if new.goal > 10  then
		update players
		set salary = salary * 1.05
        where player_id = new.player_id;
	end if;
    
end //

delimiter ;

-- Test trigger after_player_statistics_insert
-- Với goal < 10
-- Thêm dữ liệu cho player 1 với 5 goal
insert into player_statistics (player_id, match_id, goal, assists, yellow_cards, rating_score)
values (1, 1, 5, 3, 1, 8.6);

-- Kiểm tra salary của player 1
select salary
from players
where player_id = 1;

-- Với goal > 10
-- Thêm dữ liệu cho player 1 với 12 goal
insert into player_statistics (player_id, match_id, goal, assists, yellow_cards, rating_score)
values (1, 1, 12, 3, 1, 8.6);

-- Kiểm tra salary của player 1
select salary
from players
where player_id = 1;

-- Câu 2 (5 điểm)
-- Viết một trigger sao cho khi trạng thái của một trận đấu trong bảng matches được cập nhật sang Finished thì:
-- hệ thống tự động thêm 1 vào ranking_position cho đội thắng trận.

-- Đã feedback: Không có chỉ số để xác định đội nào thắng trong trận đấu đó

-- PHẦN 7: STORED PROCEDURE
-- Câu 1
-- Viết một stored procedure nhận vào mã cầu thủ và trả về thông báo:
-- Excellent nếu số bàn thắng > 20
-- Good nếu số bàn thắng từ 10 đến 20
-- Average nếu số bàn thắng < 10
delimiter //

create procedure sp_rating_based_on_goals (
	in v_player_id int,
    out message enum('Excellent', 'Good', 'Average')
)

begin
	
    declare total_goal int;
    
    select sum(goal) into total_goal
    from player_statistics
    where player_id = v_player_id;
    
    if total_goal > 20 then
		set message = 'Excellent';
	elseif total_goal between 10 and 20 then
		set message = 'Good';
	else
		set message = 'Average';
	end if;
    
end //

delimiter ;

-- Test case
-- Tạo biến thông báo
set @message = '';

-- Trường hợp số bàn thắng > 20
-- Thêm bàn thắng cho player 1
insert into player_statistics (player_id, match_id, goal, assists, yellow_cards, rating_score)
values (1, 1, 12, 3, 1, 8.6);

-- Gọi procedure sp_rating_based_on_goals
call sp_rating_based_on_goals(1, @message);

-- In thông báo
select @message;

-- Trường hợp số bàn thắng từ 10 đến 20
-- Thêm bàn thắng cho player 2
insert into player_statistics (player_id, match_id, goal, assists, yellow_cards, rating_score)
values (2, 1, 15, 3, 1, 8.6);

-- Gọi procedure sp_rating_based_on_goals
call sp_rating_based_on_goals(2, @message);

-- In thông báo
select @message;

-- Trường hợp số bàn thắng < 10
-- Gọi procedure sp_rating_based_on_goals
call sp_rating_based_on_goals(3, @message);

-- In thông báo
select @message;

-- Câu 2
-- Viết một stored procedure để thực hiện việc chuyển cầu thủ sang đội bóng mới, gồm các bước sau:
-- Bước 1: Bắt đầu transaction.
-- Bước 2: Cập nhật đội bóng mới cho cầu thủ trong bảng players.
-- Bước 3: Ghi log chuyển nhượng vào bảng mới tên transfer_history.
-- Bước 4: Nếu toàn bộ quá trình thành công thì commit, nếu xảy ra lỗi ở bất kỳ bước nào thì rollback toàn bộ thao tác.

create table transfer_history (
	transfer_id int primary key auto_increment,
	player_id int,
    foreign key (player_id) references players(player_id),
	old_team int,
    foreign key (old_team) references teams(team_id),
	new_team int,
    foreign key (new_team) references teams(team_id),
    transfer_date date default(current_date())
);

delimiter //

create procedure sp_player_transfer (
	in v_player_id int,
    in v_new_team_id int
)

begin
	
    declare v_old_team_id int;
    
    select team_id into v_old_team_id
    from players
    where player_id = v_player_id;
	
    start transaction;
    
    update players
    set team_id = v_new_team_id
    where player_id = v_player_id;
    
    insert into transfer_history(player_id, old_team, new_team)
    values (v_player_id, v_old_team_id, v_new_team_id);
    
    if v_old_team_id = v_new_team_id then
		rollback;
	else
		commit;
	end if;
    
end //

delimiter ;

-- Test case
-- Chuyển cầu thủ 1 tại đội 1 sang đội 4
-- Gọi procedure sp_player_transfer
call sp_player_transfer(1, 4);

-- Kiểm tra đội hiện tại của players 1 
select team_id
from players
where player_id = 1;

-- Kiểm tra bảng transfer_history
select
	transfer_id,
    player_id,
    old_team,
    new_team,
    transfer_date
from transfer_history;