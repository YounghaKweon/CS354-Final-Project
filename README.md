# Youth Soccer League Database

PostgreSQL database a league manager could use to track rosters, schedules, scores, cards and eliminations. Final project for Database Management Systems (CS354) at Calvin University. All data is made up.

## Schema

```mermaid
erDiagram
    team ||--o{ player : has
    team ||--o{ game_team : plays
    game ||--o{ game_team : includes
    player ||--o{ card : receives
    game ||--o{ card : "issued in"
    team ||--o| eliminated_teams : "may have"
```

## Design decisions

- `game_team` links games and teams, so one team's match history needs no `home_team_id OR away_team_id` conditions.
- `goals` is `NULL` for unplayed games, which keeps them distinct from a 0-0 draw.
- Win totals are not stored. They can be derived from `game_team` and would go stale when a score changes.
- Elimination details live in their own table, so active teams carry no empty columns.

## Run it

```bash
createdb soccer
psql -d soccer -f schema.sql -f data.sql
psql -d soccer -f queries.sql
```

## Not enforced yet

A card can be assigned to a player whose team is not in that game. A trigger would close this.
