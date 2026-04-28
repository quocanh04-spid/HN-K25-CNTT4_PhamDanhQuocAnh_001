
create database myDatabase;
use myDatabase;

-- Yeu cau 1
create table Games(
game_id varchar(5) primary key ,
game_name varchar(100) unique not null,
genre varchar(50) not null,
developer varchar(100) not null
);

create table Matches(
match_id varchar(5) primary key ,
arena_name varchar(50) not null,
start_time datetime not null,
game_id varchar(5) not null,
foreign key (game_id) references Games(game_id),
entry_fee decimal(10,2) not null 
);

create table Players (
player_id varchar(5) primary key,
nickname varchar(100) not null,
email varchar(100) not null unique,
rank_level varchar(50) not null
); 

create table Registrations (
reg_id int primary key auto_increment,
team_name varchar(50) not null,
status varchar(20) ,
match_id varchar(5) not null,
foreign key (match_id) references Matches(match_id),
player_id varchar(5) not null,
foreign key (player_id) references Players(player_id)
);

-- Yeu cau 2
insert into Games (game_id, game_name, genre, developer)
values 
('G01', 'League of Legends', 'MOBA', 'Riot'),
('G02', 'Valorant', 'FPS', 'Riot'),
('G03', 'DOTA', 'MOBA', 'Valve'),
('G04', 'CS2', 'FPS', 'Valve');

insert into Matches (match_id, game_id, arena_name, start_time, entry_fee)
values
('S01', 'G01', 'Stadium A', '2025-11-10 18:00:00', 500000.00),
('S02', 'G02', 'Stadium B', '2025-11-10 20:00:00', 300000.00),
('S03', 'G01', 'Stadium A', '2025-11-11 09:00:00', 200000.00),
('S04', 'G04', 'Online Server', '2025-11-12 14:00:00', 150000.00);

insert into Players (player_id, nickname, email, rank_level)
values
('P01', 'Faker', 'faker@t1.com', 'Challenger'),
('P02', 'TenZ', 'tenz@sentinals.com', 'Radiant'),
('P03', 'S1mple', 'simple@navi.com', 'Global Elite');

insert into Registrations ( match_id, player_id, team_name, status)
values
('S01', 'P01', 'T1', 'Confirmed'),
('S02', 'P02', 'Sentinels', 'Confirmed'),
('S01', 'P03', 'NAVI', 'Canceled'),
('S04', 'P01', 'T1', 'Confirmed'),
('S03', 'P02', 'MixTeam', 'Pending');

-- Yeu cau 3
update Matches
set entry_fee = entry_fee * 1.15
where match_id = 'S01';

-- Yeu cau 4
update Players
set rank_level = 'Legendary'
where nickname = 'Faker';

-- Yeu cau 5
delete from Registrations
where status = 'Canceled';

-- Yeu cau 6
alter table Matches
add check (entry_fee >= 0);

-- Yeu cau 7
alter table Registrations 
alter column status set default 'Pending';

-- Yeu cau 8
alter table Players
add column nationality varchar(50);

-- Yeu cau 9
select game_id, game_name, developer
from Games
where genre = 'MOBA';

-- Yeu cau 10
select nickname, email
from Players
where nickname like '%e%';

-- Yeu cau 11
select match_id, arena_name, start_time
from Matches
order by start_time desc;

-- Yeu cau 12
select match_id, arena_name, start_time
from Matches
order by entry_fee asc
limit 3;

-- Yeu cau 13
select game_name, genre
from Games
limit 2 offset 1;

-- Yeu cau 14
update Matches
set entry_fee = entry_fee * 0.8
where arena_name = 'Online Server';

-- Yeu cau 15
update Players
set nickname = upper(nickname);

-- Yeu cau 16
delete from Registrations
where match_id in 
(
select match_id
from Matches
where entry_fee = 0
);

-- Yeu cau 17
select  r.reg_id, n.nickname, g.game_name, t.team_name
from Registrations r
join Players p on r.player_id = p.player_id
join Matches m on r.match_id = m.match_id
join Games g on r.game_id = g.game_id
where r.status = 'Confirmed';

-- Yeu cau 18
select game_name, start_time
from Games g 
left join Matches m on g.game_id = m.game_id;

-- Yeu cau 19
select status, count(*) as total_registrations
from Registrations
group by status;

-- Yeu cau 20
select nickname, count(match_id) as total_matches
from Registrations r
join Players p on r.player_id = p.player_id
group by nickname
having count(match_id) >= 2;

-- Yeu cau 21
select match_id, arena_name, entry_fee
from Matches
where entry_fee < 
(
select avg(entry_fee)
from Matches
);