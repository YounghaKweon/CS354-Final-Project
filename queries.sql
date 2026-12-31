-- 1. Which players received disciplinary cards, what team do they play for, and on what date did the game occur?
SELECT c.card_id, p.name AS player_name, t.name AS team_name, c.color, g.game_date
FROM card c
JOIN player p ON c.player_id = p.player_id
JOIN team t ON p.team_id = t.team_id
JOIN game g ON c.game_id = g.game_id
ORDER BY g.game_date, c.card_id;

-- 2. Which teams have not been eliminated from the tournament, showing elimination details for those that have?
SELECT t.team_id, t.name AS team_name, e.eliminated_date, e.reason
FROM team t
LEFT JOIN eliminated_teams e ON t.team_id = e.team_id
ORDER BY e.eliminated_date NULLS FIRST, t.team_id;

-- 3. Which teams have scored 8 or more total goals across all completed games?
SELECT t.team_id, t.name AS team_name, COUNT(gt.goals) AS games_played, SUM(gt.goals) AS total_goals
FROM team t
JOIN game_team gt ON t.team_id = gt.team_id
WHERE gt.goals IS NOT NULL
GROUP BY t.team_id, t.name
HAVING SUM(gt.goals) >= 8
ORDER BY total_goals DESC;

-- 4. Which players have never received a yellow or red card?
WITH carded_players AS (
  SELECT DISTINCT player_id
  FROM card
)
SELECT p.player_id, p.name AS player_name, t.name AS team_name, p.position
FROM player p
JOIN team t ON p.team_id = t.team_id
WHERE p.player_id NOT IN (SELECT player_id FROM carded_players)
ORDER BY t.name, p.back_number;

-- 5. How do all teams rank by total goals scored across completed matches?
SELECT t.name AS team_name,
       COALESCE(SUM(gt.goals), 0) AS total_goals,
       RANK() OVER (ORDER BY COALESCE(SUM(gt.goals), 0) DESC) AS goal_rank
FROM team t
LEFT JOIN game_team gt ON t.team_id = gt.team_id
GROUP BY t.team_id, t.name
ORDER BY goal_rank, t.name;

-- 6. What was the scoreline of every playoff match?
SELECT g.game_id, g.game_date, t.name AS team_name, gt.goals
FROM game g
JOIN game_team gt ON g.game_id = gt.game_id
JOIN team t ON gt.team_id = t.team_id
WHERE g.is_playoff = TRUE
ORDER BY g.game_date, g.game_id, gt.goals DESC;

-- 7. Which games are currently scheduled without recorded scores yet?
SELECT g.game_id, g.game_date, t.name AS team_name
FROM game g
JOIN game_team gt ON g.game_id = gt.game_id
JOIN team t ON gt.team_id = t.team_id
WHERE gt.goals IS NULL
ORDER BY g.game_date, t.name;

-- 8. How many yellow and red cards has each team accumulated?
SELECT t.name AS team_name,
       COUNT(CASE WHEN c.color = 'Yellow' THEN 1 END) AS yellow_cards,
       COUNT(CASE WHEN c.color = 'Red' THEN 1 END) AS red_cards,
       COUNT(c.card_id) AS total_cards
FROM team t
LEFT JOIN player p ON t.team_id = p.team_id
LEFT JOIN card c ON p.player_id = c.player_id
GROUP BY t.team_id, t.name
ORDER BY total_cards DESC, t.name;
