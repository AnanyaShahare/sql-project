CREATE database Cricket;

use Cricket;


CREATE TABLE odi_cricket_data (
    player_name VARCHAR(100),
    role VARCHAR(50),
    total_runs INT,
    strike_rate VARCHAR(50), 
    total_balls_faced INT,
    total_wickets_taken INT,
    total_runs_conceded INT,
    total_overs_bowled INT,
    total_matches_played INT,
    matches_played_as_batter INT,
    matches_played_as_bowler INT,
    matches_won INT,
    matches_lost INT,
    player_of_match_awards INT,
    team VARCHAR(50),
    average VARCHAR(50), 
    percentage VARCHAR(10)
);

desc table odi_cricket_data;
select * from odi_cricket_data;

show variables like 'local_infile';

set global local_infile=1;

load data infile 'C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\ODI_data.csv'
into table odi_cricket_data
fields terminated by ','
lines terminated by '\n'
ignore 1 rows;

select player_name,role,
CASE
When role = 'Batter' then 'Batsman'
when role = 'Bowler' then 'Bowler'
Else 'All-Rounder'
End as Player_category
From odi_cricket_data;

select player_name,total_runs,
Case
when total_runs >= 10000 then 'Legend'
when total_runs between 5000 and 9999 then 'Great_Player'
when total_runs between 1000 and 4999 then 'Average'
Else 'Newcomer'
end as Player_class
from odi_cricket_data;


select player_name,total_wickets_taken,
case
when total_wickets_taken >=300 then 'Elite Bowler'
when total_wickets_taken between 100 and 299 then 'Experienced Bowler'
when total_wickets_taken between 50 and 99 then 'Developing Bowler'

else 'Part-Time Bowler'
end as bowling_category
from odi_cricket_data;


select player_name,matches_won,
case 
when matches_won >=300 then 'Match Winner'
when matches_won between 200 and 299 then 'Consistent Performer'
when matches_won between 100 and 199 then 'Contributor'
else 'Less Impactful'
end as Match_Impact
from odi_cricket_data;

select player_name,player_of_match_awards ,
case
when player_of_match_awards >= 30 then 'Superstar'
when player_of_match_awards between 15 and 20 then 'Key Player' 
when player_of_match_awards between 5 and 14 then 'Occasional Star'

else'Rare Winner'
end as award_category
from odi_cricket_data; 

select player_name,team,strike_rate