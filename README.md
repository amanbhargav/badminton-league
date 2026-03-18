# 🏸 Badminton League App

A simple Ruby on Rails web application to manage a **badminton league**.
It allows adding players, recording matches, and tracking rankings via a leaderboard.

---

## How to Run the Project

### Requirements

- Ruby 3.0
- Bundler
- SQLite3

### Setup and Run

```bash
# Install dependencies
bundle install

# Create database and run migrations (2 migrations)
bin/rails db:create
bin/rails db:migrate

# Start the server
bin/rails server
```
Then open http://localhost:3000/ in your browser.

---
### Usage
**Player Management**

	1. Add a Player: /players/new → enter player name → submit

	2. Deactivate a Player (Soft Delete): Click "Delete" on /players → sets active: false

	3. View Players: /players → lists all active players

**Match Management**

	1. Add a Match: /matches/new → select winner and loser → submit

	2. View Matches: /matches → shows all matches with winner and loser

**Leaderboard**

	1. View Leaderboard: /leaderboard → shows players sorted by wins

	2. Wins/Losses: Automatically tracked with counter caches

---
### Notes
- **Soft Delete**: Players are never fully deleted; matches remain intact

- **Counter Cache**: wins_count and losses_count are automatically updated when matches are created, updated, or deleted

- **Leaderboard Accuracy**: Only active players are considered in listings by default

- **Validations**: Player names are unique (case-insensitive) among active players
---
