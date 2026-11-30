# Blood Donation System - Intentionally Vulnerable Web Application

This is a Flask + PostgreSQL web application for an Advanced Software Security / VAPT lab. It has a proper browser-based GUI using Bootstrap, not a terminal-only interface.

> Important: This application intentionally contains vulnerabilities. Run it only in a local lab or isolated VM.

## Main Users

1. Donor
   - Registers once using personal information.
   - Can return for multiple donation activities.

2. Medical Staff
   - Logs in before using the system.
   - Views donor health and donation records.
   - Updates health screening information.
   - Updates current donation status.
   - Registers collected blood details into the blood bank queue.

## Technology Stack

- Python 3
- Flask
- PostgreSQL
- psycopg2
- Bootstrap 5

## Setup

### 1. Create PostgreSQL database

```sql
CREATE DATABASE blood_donation;
```

### 2. Import the schema and seed data

```bash
psql -U postgres -d blood_donation -f schema.sql
```

### 3. Create virtual environment

```bash
python -m venv venv
```

Windows:

```bash
venv\Scripts\activate
```

Linux/macOS:

```bash
source venv/bin/activate
```

### 4. Install libraries

```bash
pip install -r requirements.txt
```

### 5. Configure database connection

Set environment variables if your PostgreSQL settings are different:

```bash
set DB_HOST=localhost
set DB_NAME=blood_donation
set DB_USER=postgres
set DB_PASS=postgres
set DB_PORT=5432
```

For Linux/macOS, use `export` instead of `set`.

### 6. Run the web application

```bash
python app.py
```

Open:

```text
http://127.0.0.1:5000
```

## Default Staff Accounts

| Username | Password | Role |
|---|---|---|
| nurse01 | Password123 | nurse |
| doctor01 | Doctor123 | doctor |

## Library Update Check Requirement

This application includes a library update checking feature:

- Web GUI: `Staff Login > Library Updates`
- Script: `python scripts/check_updates.py`

It uses:

```bash
python -m pip list --outdated
```

This allows students to observe dependency maintenance as part of secure software development.



