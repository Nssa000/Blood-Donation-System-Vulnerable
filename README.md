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

## Intended Vulnerability Mapping

| Severity | Vulnerability | Location | Learning Focus |
|---|---|---|---|
| Critical | SQL Injection in staff login | `/staff/login` in `app.py` | Authentication bypass and database exposure risk |
| High | SQL Injection in donor search | `/staff/donors?q=` in `app.py` | Unsafe dynamic SQL in search functions |
| High | Plaintext staff passwords | `medical_staff.password`, `schema.sql` | Weak credential storage |
| Medium | Broken access control / direct donor record access | `/staff/donor/<donor_id>` | Missing role/ownership controls |
| Medium | Stored XSS | Health screening `disease` and `remarks` fields | Unsafe output rendering |
| Medium | Missing CSRF protection | POST forms for screening, donation, blood record | Unauthorized state-changing requests |
| Medium | Debug mode enabled | `app.run(debug=True)` | Sensitive debugging exposure |
| Medium | Weak session cookie/security configuration | `SESSION_COOKIE_HTTPONLY=False`, `SESSION_COOKIE_SECURE=False` | Session protection weakness |
| Low | Verbose error messages and SQL query leakage | `error.html` | Information disclosure |

## Suggested Student Tasks

1. Register a new donor.
2. Login as medical staff.
3. View donor health and donation records.
4. Update screening results.
5. Update donation status.
6. Add a blood record into the blood bank queue.
7. Identify and document the intended vulnerabilities.
8. Propose secure coding fixes using OWASP ASVS or OWASP Top 10 references.
9. Run SAST using Semgrep.
10. Check outdated libraries using the Library Updates page.

## Suggested Secure Fixes

| Issue | Secure Fix |
|---|---|
| SQL Injection | Use parameterized queries for all database operations |
| Plaintext passwords | Use Argon2, bcrypt, or Werkzeug password hashing |
| Broken access control | Enforce role-based authorization on every sensitive route |
| Stored XSS | Remove unsafe rendering and rely on output encoding |
| Missing CSRF | Use Flask-WTF CSRF protection |
| Debug mode | Disable debug mode outside development |
| Weak session settings | Enable HttpOnly, Secure, and SameSite cookie protection |
| Verbose errors | Log detailed errors server-side only and show generic messages |

