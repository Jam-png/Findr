# Findr | CICS Building Guide

**A Web-Based CICS Building Navigation and Reporting System**

Findr is a web-based navigation and reporting system designed to help students, faculty, and staff navigate the CICS building more easily. It provides an interactive building guide where users can search for rooms, locate facilities, explore floor layouts, and report issues or concerns within the building.

The system also provides administrative features that allow authorized administrators to manage submitted reports and monitor reported concerns.

## Features

### For Users
- **User Authentication** – Register and log in using an email and password.
- **Password Recovery** – Recover access to an account.
- **Interactive Building Map** – Explore the CICS building through an interactive map.
- **Room Directory** – Search and browse available rooms and facilities.
- **Floor Navigation** – Navigate different floors of the building.
- **Problem Reporting** – Submit reports about issues or concerns within the building.

### For Administrators
- **Admin Dashboard** – Access and manage administrative functions.
- **Report Management** – View and manage reports submitted by users.
- **Report Monitoring** – Monitor reported building concerns.

## Technologies Used

| Technology | Purpose |
|---|---|
| HTML5 | Structures the web pages |
| CSS3 | Handles styling and responsive layouts |
| JavaScript | Provides interactive functionality |
| Node.js | Runs the backend environment |
| Express.js | Handles server-side requests and routes |
| Supabase | Provides database and authentication services |
| SQL | Manages database structure and queries |
| Vercel | Deployment and hosting platform |
| Git & GitHub | Version control and source code management |

## Project Structure

```text
Findr/
│
├── backend/
│   ├── db.js
│   ├── email.js
│   └── server.js
│
├── public/
│   ├── index.html
│   ├── css/
│   │   └── style.css
│   └── js/
│       └── app.js
│
├── supabase/
│   ├── schema.sql
│   ├── cics-building-map.sql
│   ├── add-auth-user-link.sql
│   └── supabase-auth-migration.sql
│
├── scripts/
│   └── migrate-auth-users.js
│
├── uploads/
│
├── package.json
├── .env.example
├── .gitignore
└── README.md
```

## Installation and Setup

Follow these instructions to run Findr on your local machine.

### 1. Clone the Repository

```bash
git clone https://github.com/Jam-png/Findr.git
```

### 2. Navigate to the Project Directory

```bash
cd Findr
```

### 3. Install Dependencies

```bash
npm install
```

### 4. Configure Environment Variables

Create a `.env` file in the root directory using `.env.example` as your reference.

Add the required Supabase credentials and other environment variables specified in the example file.

**Important:** Never share or commit your private API keys, passwords, or environment variables to GitHub.

### 5. Configure the Database

Set up your Supabase project and configure the required database tables and authentication settings using the SQL files provided in the `supabase/` directory.

### 6. Run the Project

Start the development server:

```bash
npm start
```

### 7. Open the Application

Once the server is running, open your browser and visit:

```text
http://localhost:3000
```

## Available Commands

| Command | Description |
|---|---|
| `npm install` | Installs project dependencies |
| `npm run check` | Runs the project's configured checks |
| `npm start` | Starts the application server |

## Deployment

Findr uses Vercel for deployment.

To deploy the application:

1. Push the latest project changes to GitHub.
2. Import the Findr repository into Vercel.
3. Configure the required environment variables in Vercel.
4. Verify the Supabase configuration.
5. Deploy the application.
6. Test the deployed website to ensure its features work correctly.

## Project Purpose

Findr aims to improve accessibility and convenience within the CICS building by providing a centralized platform for building navigation and issue reporting.

Through its interactive map, room directory, and reporting functionality, the system helps users locate important facilities while allowing administrators to monitor and manage building-related concerns.

## Repository

**GitHub:** https://github.com/Jam-png/Findr

---

**Findr | CICS Building Guide**

*Making campus navigation easier, one location at a time.*