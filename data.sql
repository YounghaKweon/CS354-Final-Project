INSERT INTO team (team_id, name) VALUES
  (1, 'GRAND RAPIDS FC'),
  (2, 'CALVIN KNIGHTS FC'),
  (3, 'HUNGRY DOG FC'),
  (4, 'ELIMINATE ELIMINATIONS FC'),
  (5, 'CHICAGO BULLS FC'),
  (6, 'DETROIT LIONS FC');

INSERT INTO game (game_id, game_date) VALUES
  (1, '2026-01-01 15:00:00'),
  (2, '2026-01-14 17:00:00'),
  (3, '2026-01-20 19:00:00'),
  (4, '2026-03-10 18:00:00'),
  (5, '2026-03-15 20:00:00');

INSERT INTO game (game_id, game_date, is_playoff) VALUES
  (6, '2026-04-02 18:00:00', FALSE),
  (7, '2026-04-18 20:00:00', FALSE),
  (8, '2026-04-25 19:00:00', FALSE),
  (9, '2026-05-01 17:00:00', FALSE),
  (10, '2026-05-10 15:00:00', FALSE),
  (11, '2026-05-15 18:00:00', TRUE), -- start of playoffs
  (12, '2026-05-20 20:00:00', TRUE),
  (13, '2026-05-25 19:00:00', TRUE),
  (14, '2026-06-01 17:00:00', TRUE),
  (15, '2026-06-10 15:00:00', TRUE),
  (16, '2026-06-15 18:00:00', TRUE), -- semifinal
  (17, '2026-06-20 20:00:00', TRUE), -- grand final
  (18, '2026-12-12 18:00:00', FALSE); -- new season


INSERT INTO player (player_id, team_id, name, back_number, position) VALUES
  (1, 1, 'John Smith', 1, 'Goalkeeper'),
  (2, 1, 'Mike Johnson', 2, 'Defender'),
  (3, 1, 'David Brown', 3, 'Midfielder'),
  (4, 1, 'Chris Davis', 4, 'Forward'),
  (5, 2, 'James Wilson', 1, 'Goalkeeper'),
  (6, 2, 'Robert Miller', 2, 'Defender'),
  (7, 2, 'William Moore', 3, 'Midfielder'),
  (8, 2, 'Richard Taylor', 4, 'Forward'),
  (9, 3, 'Joseph Anderson', 1, 'Goalkeeper'),
  (10, 3, 'Charles Thomas', 2, 'Defender'),
  (11, 3, 'Daniel Jackson', 3, 'Midfielder'),
  (12, 3, 'Matthew White', 4, 'Forward'),
  (13, 4, 'Anthony Harris', 1, 'Goalkeeper'),
  (14, 4, 'Mark Martin', 2, 'Defender'),
  (15, 4, 'Donald Thompson', 3, 'Midfielder'),
  (16, 4, 'Steven Garcia', 4, 'Forward'),
  (17, 5, 'Paul Martinez', 1, 'Goalkeeper'),
  (18, 5, 'Andrew Robinson', 2, 'Defender'),
  (19, 5, 'Joshua Clark', 3, 'Midfielder'),
  (20, 5, 'Kenneth Rodriguez', 4, 'Forward'),
  (21, 6, 'Kevin Lewis', 1, 'Goalkeeper'),
  (22, 6, 'Brian Lee', 2, 'Defender'),
  (23, 6, 'George Walker', 3, 'Midfielder'),
  (24, 6, 'Edward Hall', 4, 'Forward');

INSERT INTO game_team (game_id, team_id, goals) VALUES
  (1,  1, 2),    (1,  2, 1),
  (2,  3, 0),    (2,  4, 3),
  (3,  5, 1),    (3,  6, 1),
  (4,  1, 0),    (4,  3, 2),
  (5,  2, 3),    (5,  4, 0),
  (6,  1, 1),    (6,  5, 2),
  (7,  2, 0),    (7,  6, 1),
  (8,  3, 3),    (8,  4, 1),
  (9,  1, 2),    (9,  2, 2),
  (10, 5, 0),    (10, 6, 3),
  (11, 1, 1),    (11, 5, 0),
  (12, 2, 2),    (12, 4, 1),
  (13, 1, 3),    (13, 4, 1),
  (14, 2, 2),    (14, 5, 1),
  (15, 1, 1),    (15, 2, 0),
  (16, 6, 2),    (16, 1, 1),
  (17, 6, 3),    (17, 5, 1),
  (18, 6, NULL), (18, 1, NULL);

INSERT INTO card (card_id, player_id, game_id, color) VALUES
  (1,  2,  1, 'Yellow'),
  (2,  3,  1, 'Red'),
  (3,  5,  5, 'Yellow'),
  (4,  6,  7, 'Yellow'),
  (5,  8,  9, 'Red'),
  (6,  9,  2, 'Yellow'),
  (7,  11, 4, 'Yellow'),
  (8,  12, 4, 'Red'),
  (9,  14, 5, 'Yellow'),
  (10, 15, 5, 'Red');

INSERT INTO eliminated_teams (team_id, reason, eliminated_date) VALUES
  (3, 'Finished last in regular season',           '2026-05-10'),
  (4, 'Lost in quarterfinal round',                '2026-05-25'),
  (2, 'Lost in quarterfinal elimination match',    '2026-06-10'),
  (1, 'Lost in semifinal to Detroit Lions FC', '2026-06-15'),
  (5, 'Lost in grand final to Detroit Lions FC',   '2026-06-20');

-- Score recorded after the initial load
UPDATE game_team SET goals = 1 WHERE game_id = 18 AND team_id = 6;

-- Red card overturned on appeal
DELETE FROM card WHERE card_id = 10;
