# 🏥 LIMS — Life Insurance Management System

A web-based **Life Insurance Management System** built with **PHP** and **MySQL**. It enables insurance companies to manage agents, clients, insurance policies, nominees, and premium payments through a clean, role-based web interface.

---

## 📋 Table of Contents

- [Project Overview](#project-overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [User Roles](#user-roles)
- [Project Structure](#project-structure)
- [Database Schema](#database-schema)
- [Pages & Modules](#pages--modules)
- [Installation & Setup](#installation--setup)
- [Default Login Credentials](#default-login-credentials)
- [Access Control](#access-control)
- [Database Triggers & Audit Logging](#database-triggers--audit-logging)
- [Stored Procedures](#stored-procedures)
- [Screenshots / UI Overview](#screenshots--ui-overview)
- [Known Issues & Notes](#known-issues--notes)

---

## Project Overview

LIMS is a PHP-based management portal for life insurance companies. It supports two types of users:

- **Agents / Admin** — manage clients, nominees, payments, and view all policies
- **Clients** — log in to view their own profile, policy details, agent info, nominees, and payment history

The system uses **PHP sessions** for authentication and **MySQL** (via MariaDB/phpMyAdmin) for persistent data storage.

---

## Features

| Feature | Description |
|---|---|
| 🔐 Role-based Login | Separate dashboards for Agents/Admin and Clients |
| 👤 Agent Management | Add, edit, delete agents (Admin only) |
| 🧑‍💼 Client Management | Full CRUD for client records with photo upload |
| 📄 Policy Management | View all available insurance policies |
| 🏷️ Nominee Management | Add, edit, delete nominees per client |
| 💳 Payment Tracking | Record and track premium payment receipts |
| 🔍 Search | Search clients and nominees by ID, name, or phone |
| 📊 Dashboard Counters | Home page shows total client, payment, and policy counts |
| 📜 Audit Logs | Database-level triggers log all insert/update/delete actions |
| 📦 Stored Procedures | Pre-built procedures for gender-wise and agent-wise client counts |

---

## Technology Stack

| Layer | Technology |
|---|---|
| **Backend** | PHP 7.2+ |
| **Database** | MySQL / MariaDB 10.4+ |
| **Frontend** | HTML5, CSS3, Bootstrap 3, Font Awesome 4 |
| **Fonts** | Google Fonts (Open Sans) |
| **Local Server** | XAMPP / WAMP / LAMP |
| **DB Admin** | phpMyAdmin 5.0+ |
| **Session Mgmt** | PHP native sessions |

---

## User Roles

### 🛡️ Admin (`Subham`)
- A special hardcoded super-user with agent credentials (`agent_id = 'Subham'`)
- Can **add, edit, and delete Agents**
- Can view agent passwords
- Unrestricted edit access on all clients, nominees, and payments

### 🧑‍💼 Agent
- Logs in with their `agent_id` and `agent_password`
- Can add new clients and nominees
- Can edit and manage **only the clients assigned to them**
- Can add and edit payment records for their clients

### 👤 Client
- Logs in with their `client_id` and `client_password`
- Redirected to a read-only personal dashboard (`clientHome.php`)
- Can view their own profile, policy, agent, nominees, and payment history

---

## Project Structure

```
lims/
│
├── index.php               # Login page (entry point)
├── login.php               # Login authentication handler
├── logout.php              # Session destroy & redirect
├── logout_templete.php     # Logout template helper
├── connection.php          # MySQL database connection config
├── header.php              # Sidebar nav (agent/admin view) with session guard
│
├── home.php                # Agent dashboard with counters + search
├── search.php              # Search clients and nominees
│
├── agent.php               # List all agents
├── addAgent.php            # Form: add new agent (Admin only)
├── editAgent.php           # Form: edit an agent
├── insertAgent.php         # Handler: INSERT agent into DB
├── updateAgent.php         # Handler: UPDATE agent in DB
├── deleteAgent.php         # Handler: DELETE agent from DB
│
├── client.php              # List all clients
├── addClient.php           # Form: add client + initial nominee
├── editClient.php          # Form: edit existing client
├── insertClient.php        # Handler: INSERT client (+ nominee + file upload)
├── updateClient.php        # Handler: UPDATE client in DB
├── deleteClient.php        # Handler: DELETE client from DB
├── clientStatus.php        # Admin/Agent view of a specific client's full status
├── clientHome.php          # Client self-service dashboard (read-only)
│
├── nominee.php             # List all nominees
├── addNominee.php          # Form: add a new nominee to a client
├── editNominee.php         # Form: edit existing nominee
├── insertNominee.php       # Handler: INSERT nominee into DB
├── updateNominee.php       # Handler: UPDATE nominee in DB
├── deleteNominee.php       # Handler: DELETE nominee from DB
│
├── policy.php              # List all policies (read-only)
│
├── payment.php             # List all payments
├── addPayment.php          # Form: record a new payment
├── editPayment.php         # Form: edit a payment record
├── insertPayment.php       # Handler: INSERT payment into DB
├── updatePayment.php       # Handler: UPDATE payment in DB
├── deletePayment.php       # Handler: DELETE payment from DB
│
├── login.jpeg              # Background image for login page
│
├── assets/
│   ├── css/
│   │   ├── bootstrap.css   # Bootstrap 3 framework
│   │   ├── font-awesome.css# Font Awesome 4 icons
│   │   ├── basic.css       # Custom base styles
│   │   └── custom.css      # Custom dashboard/sidebar styles
│   ├── js/                 # JavaScript assets
│   ├── fonts/              # Web fonts
│   └── img/
│       └── user.png        # Default user avatar in sidebar
│
└── database/
    └── lims (2).sql        # Full SQL dump: schema + seed data + triggers + procedures
```

---

## Database Schema

The database name is `lims`. It contains the following tables:

### `agent`
| Column | Type | Description |
|---|---|---|
| `agent_id` | VARCHAR(50) PK | Unique agent identifier / login username |
| `agent_password` | VARCHAR(30) | Plain-text password |
| `name` | VARCHAR(50) | Agent's full name |
| `branch` | VARCHAR(50) | Branch/office location |
| `phone` | VARCHAR(50) | Contact number |

### `client`
| Column | Type | Description |
|---|---|---|
| `client_id` | VARCHAR(200) PK | Unique client ID (generated via `time()`) |
| `client_password` | VARCHAR(30) | Plain-text password |
| `name` | VARCHAR(50) | Client's full name |
| `sex` | VARCHAR(20) | Gender (male/female) |
| `birth_date` | VARCHAR(20) | Date of birth |
| `marital_status` | VARCHAR(20) | Marital status |
| `nid` | VARCHAR(50) | National ID number |
| `phone` | VARCHAR(20) | Phone number (10 digits) |
| `address` | VARCHAR(50) | Residential address |
| `policy_id` | VARCHAR(50) | FK → policy.policy_id |
| `agent_id` | VARCHAR(20) | FK → agent.agent_id |
| `image` | VARCHAR(200) | Uploaded profile image filename |

### `policy`
| Column | Type | Description |
|---|---|---|
| `policy_id` | VARCHAR(50) PK | Policy identifier (e.g. 1000, 1001, 1002) |
| `term` | VARCHAR(50) | Policy duration (e.g. "10 year", "15 Years") |
| `health_status` | VARCHAR(50) | Total coverage amount |
| `system` | VARCHAR(50) | Monthly premium amount |
| `payment_method` | VARCHAR(50) | Accepted payment methods |
| `coverage` | VARCHAR(50) | Coverage percentage |
| `age_limit` | VARCHAR(20) | Maximum eligible age |

**Seeded Policies:**

| Policy ID | Term | Total Amount | Monthly | Coverage | Age Limit |
|---|---|---|---|---|---|
| 1000 | 10 Years | ₹5,00,000 | ₹3,000 | 100% | 50 |
| 1001 | 15 Years | ₹10,00,000 | ₹6,500 | 95% | 50 |
| 1002 | 20 Years | ₹20,00,000 | ₹13,000 | 98% | 65 |

### `nominee`
| Column | Type | Description |
|---|---|---|
| `nominee_id` | VARCHAR(200) PK | Unique ID (generated as `time()-rand()`) |
| `client_id` | VARCHAR(100) | FK → client.client_id |
| `name` | VARCHAR(50) | Nominee's name |
| `sex` | VARCHAR(20) | Gender |
| `birth_date` | VARCHAR(50) | Date of birth |
| `nid` | VARCHAR(50) | National ID |
| `relationship` | VARCHAR(20) | Relationship to client |
| `priority` | VARCHAR(20) | Claim priority order |
| `phone` | VARCHAR(50) | Contact number |

### `payment`
| Column | Type | Description |
|---|---|---|
| `recipt_no` | VARCHAR(20) PK | Receipt number (generated via `time()_rand()`) |
| `client_id` | VARCHAR(50) | FK → client.client_id |
| `month` | VARCHAR(50) | Payment month/date |
| `amount` | VARCHAR(50) | Amount paid |
| `due` | VARCHAR(50) | Remaining due amount |
| `fine` | VARCHAR(50) | Late fine amount |
| `agent_id` | VARCHAR(30) | Agent who recorded payment |

### `log_client` (Audit Log)
| Column | Type | Description |
|---|---|---|
| `id` | INT(11) PK AUTO_INCREMENT | Log entry ID |
| `client_id` | VARCHAR(15) | Client affected |
| `action` | VARCHAR(10) | 'inserted', 'updated', 'deleted' |
| `cdate` | DATE | Date of action |

### `log_agent` (Audit Log)
| Column | Type | Description |
|---|---|---|
| `id` | INT(11) PK AUTO_INCREMENT | Log entry ID |
| `Agent_id` | VARCHAR(20) | Agent affected |
| `action` | VARCHAR(20) | 'Inserted', 'Deleted' |
| `cdate` | DATE | Date of action |

---

## Pages & Modules

### Authentication
| File | Purpose |
|---|---|
| `index.php` | Login form (styled with background image `login.jpeg`) |
| `login.php` | Authenticates against `agent` table first, then `client` table. Agents → `home.php`, Clients → `clientHome.php` |
| `logout.php` | Destroys session and redirects to `index.php` |
| `header.php` | Included on all agent pages — renders top navbar ("We Care") and sidebar (Agents, Clients, Policy, Nominee, Payments, Logout). If session user is not an agent, redirects to `clientHome.php` |

### Dashboard
| File | Purpose |
|---|---|
| `home.php` | Displays live counts of total clients, payment records, and policies. Includes a search bar to query clients/nominees. |
| `search.php` | Performs a LIKE search across `client` (by client_id, name, phone) and `nominee` (by nominee_id, name) tables, displays results in tables with links to client status. |

### Agent Module
| File | Purpose |
|---|---|
| `agent.php` | Lists all agents (ID, name, branch, phone). Admin sees password column and Edit button. |
| `addAgent.php` | Form to add a new agent (Admin only). |
| `insertAgent.php` | Inserts agent record into `agent` table. |
| `editAgent.php` | Pre-filled edit form for an agent. |
| `updateAgent.php` | Updates agent record. |
| `deleteAgent.php` | Deletes an agent record. |

### Client Module
| File | Purpose |
|---|---|
| `client.php` | Lists all clients with ID, name, birth date, NID, phone, address. Provides "Client Status" link and role-gated Edit link. |
| `addClient.php` | Combined form to add a client **and** their first nominee simultaneously. Auto-generates client ID via `time()` and nominee ID via `time().'-'.mt_rand()`. Supports profile image upload. |
| `insertClient.php` | Handles client + nominee INSERT + file upload. |
| `editClient.php` | Pre-filled form to edit an existing client. |
| `updateClient.php` | Updates client record. |
| `deleteClient.php` | Deletes a client record. |
| `clientStatus.php` | Admin/Agent detailed view: shows client info (with photo), their policy plan, their assigned agent, all nominees, and all payment receipts. Provides Edit/Delete/Add controls (role-gated). |
| `clientHome.php` | Client self-service page. Read-only view of their own profile, policy, agent, nominees, and payment history. No sidebar navigation. |

### Policy Module
| File | Purpose |
|---|---|
| `policy.php` | Lists all policies (ID, term, total amount, per-month premium, claim settlement %, age limit, payment method). Read-only — no add/edit from UI. |

### Nominee Module
| File | Purpose |
|---|---|
| `nominee.php` | Lists all nominees in the system with a "Client Status" link. |
| `addNominee.php` | Form to add a nominee to a specific client (accessed from clientStatus page). |
| `insertNominee.php` | Inserts nominee record. |
| `editNominee.php` | Pre-filled edit form for a nominee. |
| `updateNominee.php` | Updates nominee record. |
| `deleteNominee.php` | Deletes nominee record. |

### Payment Module
| File | Purpose |
|---|---|
| `payment.php` | Lists all payment records (receipt no, client ID, month, amount, due, fine). Role-gated Edit link. |
| `addPayment.php` | Form to record a new payment receipt for a client. |
| `insertPayment.php` | Inserts payment record. |
| `editPayment.php` | Form to edit an existing payment record. |
| `updatePayment.php` | Updates payment record. |
| `deletePayment.php` | Deletes a payment record. |

---

## Installation & Setup

### Prerequisites

- [XAMPP](https://www.apachefriends.org/) / WAMP / LAMP stack
- PHP **7.2** or higher
- MySQL / MariaDB **10.4** or higher
- A web browser

### Steps

1. **Clone / Copy the Project**
   ```
   Copy the entire `lims/` folder to your web server's document root:
   - XAMPP: C:\xampp\htdocs\lims\
   - WAMP:  C:\wamp64\www\lims\
   ```

2. **Start Services**
   - Start **Apache** and **MySQL** from your XAMPP/WAMP control panel.

3. **Import the Database**
   - Open **phpMyAdmin**: `http://localhost/phpmyadmin`
   - Create a new database named **`lims`**
   - Click **Import** and select the file:
     ```
     lims/database/lims (2).sql
     ```
   - Click **Go** to execute the SQL dump.

4. **Configure the Database Connection**

   Open `connection.php` and update if needed:
   ```php
   $servername = "localhost";
   $username   = "root";
   $password   = "";        // Set your MySQL root password if any
   $dbname     = "lims";
   ```

5. **Access the Application**
   ```
   http://localhost/lims/
   ```

---

## Default Login Credentials

### Admin / Super-User
| Field | Value |
|---|---|
| Username | `Subham` |
| Password | `12345` |

### Sample Agent Accounts
| Agent ID | Password | Name | Branch |
|---|---|---|---|
| `10` | `100` | Rohan Jaiswal | Purnia |
| `11` | `100` | Karan Kumar | Bagha Ka Sher |
| `12` | `100` | Sahid Akthar | Gadwa |
| `16` | `1234` | Sumukh | Bangalore |

### Sample Client Accounts
| Client ID | Password | Name |
|---|---|---|
| `1610914827` | `1001` | Aman Agarwal |
| `1610916769` | `1002` | Lionel Messi |
| `1610917918` | `1006` | Nithya Menen |

---

## Access Control

The system uses role-based access enforced in PHP via `$_SESSION["username"]` checks:

| Action | Admin (`Subham`) | Agent (own clients) | Agent (other's clients) | Client |
|---|---|---|---|---|
| View all clients | ✅ | ✅ | ✅ | ❌ |
| Add client | ✅ | ✅ | ✅ | ❌ |
| Edit own client | ✅ | ✅ | ❌ (disabled link) | ❌ |
| Delete client | ✅ | ✅ | ❌ | ❌ |
| Add/edit nominee | ✅ | ✅ (own) | ❌ | ❌ |
| Add/edit payment | ✅ | ✅ (own) | ❌ | ❌ |
| Add/edit agents | ✅ only | ❌ | ❌ | ❌ |
| View Agent passwords | ✅ only | ❌ | ❌ | ❌ |
| View own profile | N/A | N/A | N/A | ✅ |

> Ownership is determined by matching `agent_id` column in the `client`/`payment` tables against the logged-in session username.

---

## Database Triggers & Audit Logging

The database uses **MySQL triggers** to automatically log key operations into audit tables.

### Client Triggers → `log_client`
| Trigger | Event | Action Logged |
|---|---|---|
| `insertlog` | AFTER INSERT on `client` | `'inserted'` |
| `updatelog` | AFTER UPDATE on `client` | `'updated'` |
| `deletelog` | BEFORE DELETE on `client` | `'deleted'` |

### Agent Triggers → `log_agent`
| Trigger | Event | Action Logged |
|---|---|---|
| `insert_agent_log` | AFTER INSERT on `agent` | `'Inserted'` |
| `Delete_agent_log` | BEFORE DELETE on `agent` | `'Deleted'` |

Every trigger records the entity's ID, the action type, and the current date (`now()`).

---

## Stored Procedures

Two stored procedures are included in the SQL dump:

| Procedure | Description | SQL |
|---|---|---|
| `countgender` | Groups and counts clients by gender | `SELECT sex, COUNT(*) FROM client GROUP BY sex` |
| `Sold_by_agent` | Groups and counts clients by their assigned agent | `SELECT agent_id, COUNT(*) FROM client GROUP BY agent_id` |

To call them from phpMyAdmin or MySQL CLI:
```sql
CALL countgender();
CALL Sold_by_agent();
```

---

## Screenshots / UI Overview

### Application Flow

```
index.php (Login)
     │
     ├── Agent/Admin ──────────────────────────────────────────────┐
     │        │                                                     │
     │    home.php (Dashboard)                               header.php
     │        ├── agent.php → add/edit/delete agents               │
     │        ├── client.php → add/edit/delete clients             │
     │        │       └── clientStatus.php (full client view)      │
     │        ├── policy.php (view policies)                       │
     │        ├── nominee.php → add/edit/delete nominees           │
     │        ├── payment.php → add/edit/delete payments           │
     │        └── search.php (search clients & nominees)           │
     │                                                             │
     └── Client ───────────────────────────────────────────────────┘
              │
          clientHome.php (read-only personal dashboard)
              ├── Personal Info
              ├── Policy Details
              ├── Agent Info
              ├── Nominee List
              └── Payment History
```

### Key UI Components
- **Navbar** — "We Care" branding with sidebar navigation (agent view)
- **Sidebar** — Icons for Agents, Clients, Policy, Nominee, Payments, Logout
- **Dashboard Cards** — Colored boxes showing total clients, payments, policies
- **Responsive Tables** — Alternating-row-shaded data tables throughout
- **Search Bar** — Available on home and search pages

---

## Known Issues & Notes

> [!WARNING]
> **SQL Injection Vulnerability** — All database queries in this project use raw string concatenation (e.g., `"WHERE client_id='$client_id'"`). This is **not safe for production**. Use **PDO prepared statements** or **MySQLi parameterized queries** before deploying publicly.

> [!WARNING]
> **Plain-text Passwords** — Passwords for both agents and clients are stored as plain text in the database. For production use, implement **`password_hash()`** and **`password_verify()`**.

> [!NOTE]
> **Client ID Generation** — New client IDs are generated using PHP's `time()` function (Unix timestamp), which makes them unique per-second. Rapid successive inserts could theoretically collide.

> [!NOTE]
> **Image Upload Path** — Client profile images are referenced via `../project/uploads/` in `clientStatus.php`, which assumes a specific folder structure outside the `lims/` directory. Create the `uploads/` folder if profile photos are needed.

> [!NOTE]
> **Hardcoded Admin** — The admin account username `Subham` is hardcoded throughout multiple PHP files for privilege checks. To change the admin username, update all occurrences across: `agent.php`, `client.php`, `clientStatus.php`, `payment.php`, and `header.php`.

---

## License

This project is intended for **educational purposes** and portfolio demonstration. Use at your own risk in production environments after addressing the security considerations noted above.

---

*Built with PHP & MySQL | Bootstrap 3 | Font Awesome 4 | Google Fonts*
