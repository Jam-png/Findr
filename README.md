# 🧭 Findr — CICS Building Guide

<p align="center">
  <img src="https://img.shields.io/badge/Project-Findr-blue?style=for-the-badge&logo=googlemaps&logoColor=white" />
  <img src="https://img.shields.io/badge/Platform-Web%20Based-00A86B?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Status-Developed-success?style=for-the-badge" />
</p>

<h3 align="center">📍 Find your way. Explore with ease. Report with confidence.</h3>

<p align="center">
  A smarter way to navigate the <b>CICS Building</b>.
</p>

---

## 🌟 About Findr

Ever had trouble finding a classroom, office, or facility inside the CICS building?

**Findr** is a web-based building navigation and reporting system designed to make exploring the CICS building easier, faster, and more convenient.

With an interactive building guide, users can locate rooms, explore different floors, find important facilities, and report building-related concerns — all in one platform!

Whether you're a student, faculty member, or staff, Findr helps you find what you're looking for.

## ✨ Key Features

### 👥 User Features

| Feature | Description |
|---|---|
| 🔐 User Authentication | Secure account registration and login. |
| 🔑 Password Recovery | Recover access to your account. |
| 🗺️ Interactive Building Map | Explore the CICS building through an interactive map. |
| 🚪 Room Directory | Search and locate classrooms, offices, and facilities. |
| 🏢 Floor Navigation | Browse the different floors of the building. |
| 📢 Problem Reporting | Submit concerns and report issues within the building. |

### 🛠️ Admin Features

| Feature | Description |
|---|---|
| 📊 Admin Dashboard | Access administrative tools and system information. |
| 📋 Report Management | View and manage user-submitted reports. |
| 🔎 Report Monitoring | Monitor building concerns and reported issues. |

## 💻 Technologies Used

Findr combines different web technologies to provide an interactive and functional experience.

<p align="center">
  <img src="https://skillicons.dev/icons?i=html,css,js,nodejs,express,supabase,git,github,vercel" />
</p>

| Technology | Purpose |
|---|---|
| 🌐 HTML5 | Structures the web pages. |
| 🎨 CSS3 | Handles the design and responsive layouts. |
| ⚡ JavaScript | Adds interactive functionality. |
| 🟢 Node.js | Provides the backend runtime environment. |
| 🚀 Express.js | Handles server-side requests and routes. |
| 🗄️ Supabase | Provides database and authentication services. |
| 📝 SQL | Manages database structure and queries. |
| ▲ Vercel | Hosts and deploys the application. |
| 🔧 Git & GitHub | Manages source code and version control. |

## 📁 Project Structure

```text
Findr/
│
├── 📂 backend/
│   ├── db.js
│   ├── email.js
│   └── server.js
│
├── 📂 public/
│   ├── index.html
│   ├── 📂 css/
│   │   └── style.css
│   └── 📂 js/
│       └── app.js
│
├── 📂 supabase/
│   ├── schema.sql
│   ├── cics-building-map.sql
│   ├── add-auth-user-link.sql
│   └── supabase-auth-migration.sql
│
├── 📂 scripts/
│   └── migrate-auth-users.js
│
├── 📂 uploads/
│
├── 📄 package.json
├── 📄 .env.example
├── 📄 .gitignore
└── 📄 README.md
```

## ⚙️ Getting Started

Want to explore Findr on your local machine? Follow these steps!

### 📌 Prerequisites

Make sure you have the following installed:

- [Node.js](https://nodejs.org/)
- [Git](https://git-scm.com/)
- A [Supabase](https://supabase.com/) account

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/Jam-png/Findr.git
```

### 2️⃣ Open the Project Folder

```bash
cd Findr
```

### 3️⃣ Install Dependencies

```bash
npm install
```

### 4️⃣ Set Up Environment Variables

Create a `.env` file in the root directory using `.env.example` as your reference.

Add the required Supabase credentials and other configuration values.

> ⚠️ **Reminder:** Never upload your `.env` file or expose private API keys and passwords on GitHub.

### 5️⃣ Configure Supabase

1. Create a Supabase project.
2. Configure the required database tables.
3. Run the SQL scripts provided in the `supabase/` directory as appropriate.
4. Configure authentication settings and other required services.

### 6️⃣ Run Findr

Start the application using:

```bash
npm start
```

### 7️⃣ Open in Your Browser

Visit the following address:

```text
http://localhost:3000
```

🎉 **You're all set!** You can now explore Findr locally.

## 🚀 Deployment

Findr uses **Vercel** for application deployment.

To deploy:

1. Push your latest changes to GitHub.
2. Import the repository into Vercel.
3. Configure the required environment variables.
4. Verify your Supabase database and authentication settings.
5. Deploy your application.
6. Test the deployed website and its features.

## 🎯 Project Goals

Findr aims to:

- 🧭 Make navigating the CICS building easier.
- 🔍 Help users quickly locate rooms and facilities.
- 🏢 Provide an accessible building directory.
- 📢 Give users a convenient way to report building concerns.
- 🛠️ Help administrators monitor and manage submitted reports.

## 🔗 Project Repository

<p align="center">
  <a href="https://github.com/Jam-png/Findr">
    <img src="https://img.shields.io/badge/GitHub-Explore%20Findr-181717?style=for-the-badge&logo=github" />
  </a>
</p>

**Repository:** [github.com/Jam-png/Findr](https://github.com/Jam-png/Findr)

---

<p align="center">
  🧭 <b>FINDR</b>
  <br/>
  <i>Find your way. Every space, one guide.</i>
  <br/><br/>
  Made with ❤️ for the CICS Community.
</p>