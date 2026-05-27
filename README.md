# Split the Bill

A Ruby on Rails web application for tracking and splitting shared expenses on group trips. When a group of people travel together, keeping track of who paid for what — and who owes whom — can quickly become a headache. Split the Bill handles all of that automatically.

---

## Features

### User Accounts
- Sign up with a unique username and password (securely hashed with bcrypt)
- Log in and out with session-based authentication
- All pages require login — no anonymous access
- Edit or delete your own account

### Trip Management
- Create trips with a name, start date, and end date
- Add participants by username when creating a trip
- View a dashboard of all your trips (duration, participants, expense link)
- Admins can view every trip across all users

### Expense Tracking
- Add expenses to any trip you participate in — each expense records a description, amount, date, and who paid
- View all expenses for a trip in a sortable table
- Delete expenses you no longer need

### Automatic Expense Splitting & Settlement
Each trip's detail page shows:

| Section | What it shows |
|---|---|
| **Balance Summary** | How much each participant spent and whether they owe money or are owed money |
| **Settlements** | The minimum set of transactions needed to settle all debts (e.g., "Alice pays Bob $24.00") |

Expenses are split equally among all trip participants. The settlement algorithm uses a greedy approach to minimize the total number of transactions.

### Admin Panel
Users with the admin flag can view all trips across the system at `/admin`.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Ruby on Rails 7.2 |
| Database | SQLite 3 |
| Authentication | bcrypt (`has_secure_password`) |
| Frontend | Hotwire (Turbo + Stimulus), Sprockets |
| Web Server | Puma |
| Testing | Minitest, Capybara, Selenium |
| Linting | RuboCop (Rails Omakase) |
| Security | Brakeman |

---

## Data Model

```
users
  name (unique, 3–30 chars)
  password_digest
  admin (boolean)

trips
  name (5–50 chars)
  start_date
  end_date

trip_participants
  trip_id → trips
  user_id → users

expenses
  trip_id → trips
  user_id → users   ← the person who paid
  description
  amount (decimal)
  date
```

---

## Getting Started

### Prerequisites
- Ruby (see `.ruby-version`)
- Bundler
- SQLite3

### Setup

```bash
# Install dependencies
bundle install

# Set up the database
bin/rails db:create db:migrate

# (Optional) Seed sample data
bin/rails db:seed

# Start the server
bin/rails server
```

Then open [http://localhost:3000](http://localhost:3000).

### Running Tests

```bash
bin/rails test
```

### Linting & Security

```bash
bin/rubocop     # style checks
bin/brakeman    # security scan
```

---

## Usage

1. **Sign up** at `/signup` and create an account.
2. **Create a trip** at `/trips/new` — enter a name, dates, and the usernames of everyone going (one per line). Those users must already have accounts.
3. **Add expenses** — from the trip page, click "View Expenses" then "Add Expense". Record who paid, how much, a description, and the date.
4. **View the balance** — the trip detail page shows each participant's total spent, how much they owe or are owed, and the exact payments needed to settle everything.

---

## Project Structure

```
app/
  controllers/
    application_controller.rb   # auth helpers, login guard
    trips_controller.rb
    expenses_controller.rb
    users_controller.rb
    sessions_controller.rb
    admin_controller.rb
  models/
    user.rb                     # validations, has_secure_password
    trip.rb                     # total_spent, total_owed, settlements
    expense.rb
    trip_participant.rb
  views/
    trips/                      # index, show, new, edit
    expenses/                   # index, new
    users/                      # new, show, edit, index
    sessions/                   # new (login form)
config/
  routes.rb
db/
  schema.rb
  migrate/
```

---

## Authors

Project 6 — Group 6
