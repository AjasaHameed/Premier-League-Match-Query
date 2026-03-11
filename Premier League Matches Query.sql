create table matches (
season_end_year int, week int, date date, home_team text,
home_goal int, away_goals int, away_team text, result text
)
-- Premier League Matches 1993-2023 Data set From Kaggle--
--View the data--
select * from matches 

--display of all matches played in the 2022–2023 season--
select * from matches 
where season_end_year between 2022 and 2023

--List all matches where Manchester City played at home--
select * from matches 
where home_team ='Manchester City'

--Find all matches with more than 5 total goals--
select * from matches 
where home_goal>5 or away_goals>5;

select * from matches 
where (home_goal + away_goals) > 5

--Show matches that ended in a draw.--
select * from matches 
where home_goal = away_goals

--Show matches where the away team scored more than 3 goals..--
select * from matches 
where away_goals >3

--Total number of matches played per season.--
select season_end_year, count(home_team) as No_matches from matches 
group by season_end_year
order by season_end_year ASC

--Total Home goals scored per season.--

select season_end_year, sum(home_goal) from matches 
group by season_end_year
order by season_end_year ASC

--Total Home goals scored by team per season.--

select season_end_year, home_team, sum(home_goal) from matches 
group by season_end_year, home_team
order by season_end_year ASC

--Average goals per match per season.--
select season_end_year, home_team, AVG(home_goal) from matches 
group by season_end_year, home_team
order by season_end_year ASC

--Total home wins vs away wins vs draws (overall).--
select season_end_year, result AS wins, count(result) from matches 
group by season_end_year, result
order by season_end_year ASC

--Which team has scored the most home goals?--
select home_team, sum(home_goal) from matches 
group by home_team
order by home_team
limit 5

--Which team has conceded the most away goals?--
select away_team, sum(away_goals) from matches 
group by away_team
order by away_team
limit 5

--Average goals scored by each team per season.--
select season_end_year home_team, AVG(home_goal) from matches 
group by season_end_year, home_team
order by season_end_year ASC

























