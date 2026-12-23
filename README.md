# Task Management Web App

**A PHP and MySQL application for keeping a personal task list, with accounts, filtering and CSV export.**

Each user registers, signs in and works with their own tasks. The project was written in plain PHP, without a framework, to practise the full request cycle: forms, validation, sessions, SQL and server-rendered pages.

**Status:** learning project, for local use only. It contains [known security problems](#known-limitations) and must not be put on a public server.

**Stack:** PHP · MySQL / MariaDB · HTML · CSS · Font Awesome

![Task list with filters and export](docs/screenshots/task-list.png)

## Features

- **Accounts.** Registration checks for duplicate emails and requires eight characters with upper case, lower case, a digit and a symbol. Passwords are stored with `password_hash()`.
- **Sessions.** Every task page includes `authentication.php`, which redirects visitors who are not signed in.
- **Tasks.** Create, view, edit and delete. Each task has a description, detail, start and end dates, priority, day and category.
- **Filtering.** Seven fields can be combined.
- **CSV export.** Downloads the task list as `tasks.csv`, which opens in Excel.
- **Pagination.** Ten tasks per page.

| Sign in | Create a task |
|---|---|
| ![Sign-in form](docs/screenshots/login.png) | ![Create task form](docs/screenshots/create-task.png) |

## How it works

```mermaid
flowchart TD
    R["register.php"] --> L["login.php"]
    L -->|"session starts"| T["read.php: list, filter, export"]
    T --> C["create.php"]
    T --> U["update.php"]
    T --> D["delete.php"]
    C --> T
    U --> T
    D --> T
    T --> O["logout.php"]
    G["authentication.php"] -.->|"guards"| T
    G -.-> C
    G -.-> U
    G -.-> D
```

### Database

```mermaid
erDiagram
    registeration ||--o{ tasks : owns
    priority ||--o{ tasks : ranks
    days ||--o{ tasks : schedules
    category ||--o{ tasks : groups
    tasks {
        int id PK
        varchar task_description
        text task_detail
        date start_date
        date end_date
        int priority_id FK
        int days_id FK
        int task_id FK "category"
        int registeration_id FK "owner"
    }
```

Priority, day and category are lookup tables, so the options on the forms change without editing PHP.

## Setup

**You need:** [XAMPP](https://www.apachefriends.org/), or PHP with the `mysqli` extension and MySQL.

1. Copy the project into `htdocs` as a folder named exactly `task_web_app`. One link uses that path.

   ```bash
   git clone https://github.com/LaraibBashir/task_web_app.git
   ```

2. Start Apache and MySQL, then import `database/schema.sql` in phpMyAdmin, or run:

   ```bash
   mysql -u root < database/schema.sql
   ```

3. Open `http://localhost/task_web_app/register.php`, create an account and sign in.

The code connects as `root` with an empty password, which is the XAMPP default. On Linux, table names are case-sensitive and `create.php` refers to `Category`, so change it to `category` there.

> The original database export was lost. `database/schema.sql` was rebuilt from the queries in the code, and its priority, day and category values are samples.

## Testing

There are no automated tests. The main flow was checked with a browser automation script on PHP 8.3 and MariaDB 10.11 in December 2026:

| Check | Result |
|---|---|
| Register, sign in, reject a wrong password | Works |
| Create, edit and delete a task | Works |
| Filter by description | Works |
| Export all tasks, or filtered by priority | Works |
| Export while a text or date filter is filled in | **Fails**: the query uses column names that do not exist |
| Save a task containing an apostrophe | **Fails**: SQL syntax error |
| Open another user's task by changing the ID in the address | **Succeeds, and should not** |

## Known limitations

- **SQL injection.** Registration and sign-in use prepared statements, but the task pages build SQL from raw input. The apostrophe failure above is a symptom.
- **Missing ownership checks.** `update.php` and `delete.php` do not check who owns a task.
- **No output escaping or CSRF protection.** Stored text is printed as is, and deletion is a plain link.
- **Page count covers all users' tasks**, so some page links can be empty.
- **Phone and ID numbers are stored as integers**, which drops leading zeros.
- **Repeated code.** Connection settings appear in each page.

## What I learned

<!-- CONFIRM: drafted from the code, not from your own words. Rewrite in your voice before publishing. -->

Password hashing and session guards protect the front door, but every query behind it needs the same care. The two styles sit side by side here: the prepared statements in `login.php` handle any input, while the concatenated queries in `create.php` break on an apostrophe. Next time I would start with one shared database module, use prepared statements throughout and check ownership in every query.

## Next steps

1. Use prepared statements and ownership checks on all task pages.
2. Correct the export query and escape all output.
3. Move the connection into one configuration file outside version control.

## Author

**Laraib Bashir**, Software Engineering student, Sir Syed University of Engineering & Technology, Karachi. Built in September 2024.
