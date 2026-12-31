DROP TABLE IF EXISTS card, game_team, eliminated_teams, player, game, team;

CREATE TABLE team (
  team_id INTEGER PRIMARY KEY,
  name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE game (
  game_id INTEGER PRIMARY KEY,
  game_date TIMESTAMP NOT NULL,
  is_playoff BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE player (
  player_id INTEGER PRIMARY KEY,
  team_id INTEGER NOT NULL REFERENCES team(team_id),
  name VARCHAR(80) NOT NULL,
  back_number INTEGER NOT NULL CHECK (back_number BETWEEN 1 AND 99),
  position VARCHAR(30) NOT NULL CHECK (position IN ('Goalkeeper', 'Defender', 'Midfielder', 'Forward')),
  UNIQUE (team_id, back_number)  -- a player can be a member of only one team, and each team can have only one player with a given back number
);

CREATE TABLE game_team (
  game_id INTEGER NOT NULL REFERENCES game(game_id),
  team_id INTEGER NOT NULL REFERENCES team(team_id),
  goals INTEGER CHECK (goals >= 0),
  PRIMARY KEY (game_id, team_id)
);

CREATE TABLE card (
  card_id INTEGER PRIMARY KEY,
  player_id INTEGER NOT NULL REFERENCES player(player_id),
  game_id INTEGER NOT NULL REFERENCES game(game_id),
  color VARCHAR(10) NOT NULL CHECK (color IN ('Yellow', 'Red'))
);

CREATE TABLE eliminated_teams (
  team_id INTEGER PRIMARY KEY REFERENCES team(team_id),
  reason TEXT NOT NULL,
  eliminated_date DATE NOT NULL DEFAULT CURRENT_DATE
);
