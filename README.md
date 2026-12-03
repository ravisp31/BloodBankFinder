# BloodBankFinder — Blood Bank & Emergency Donor Finder

**BloodBankFinder** is a web application built with **ASP.NET Web Forms**, **C#**, **ADO.NET**, and **MS SQL Server**. It enables hospitals, patients, and blood banks to quickly locate eligible blood donors by blood group and location while allowing registered donors to manage their availability in real time.

## Key Features

- **Donor Registration & Authentication:**
  - Secure donor registration (`Register.aspx`) and login (`Login.aspx`) backed by SQL Server authentication and session management.
- **Emergency Blood Group & Location Search (`Default.aspx`):**
  - Filter active donors instantly by blood group (`A+`, `A-`, `B+`, `B-`, `O+`, `O-`, `AB+`, `AB-`) and city/district.
  - Displays donor contact details and real-time availability status for immediate emergency outreach.
- **Donor Dashboard & Availability Management (`Dashboard.aspx`):**
  - Registered donors can update their profile, toggle donation availability status, and track their donation readiness.
- **Parameterized ADO.NET & Stored Procedure Architecture:**
  - Built using `SqlConnection`, `SqlCommand`, `SqlDataReader`, and SQL Server stored procedures for fast, SQL-injection-safe database operations.

---
## Tech Stack

- **Backend:** C#, ASP.NET Web Forms (.NET Framework)
- **Data Access:** ADO.NET (`System.Data.SqlClient`) & SQL Server Stored Procedures
- **Database:** Microsoft SQL Server / LocalDB (`BloodBankDB`)
- **Frontend:** Web Forms (`.aspx`), HTML5, CSS3 (`Style.css`), JavaScript

---
##Project Structure

```text
BloodBankFinder/
├── BloodBankFinder/
│   ├── Default.aspx           # Public emergency blood group & donor search page
│   ├── Register.aspx          # New donor registration form
│   ├── Login.aspx             # Donor authentication page
│   ├── Dashboard.aspx         # Donor profile & availability management dashboard
│   ├── Style.css              # Custom responsive styling
│   └── Web.config             # SQL Server connection string configuration
├── BloodBankFinder.slnx       # Visual Studio Solution file
├── BloodbankDB.sql            # Primary database & table setup script
└── bloodbankmain.sql          # Stored procedures & seed/main SQL script
