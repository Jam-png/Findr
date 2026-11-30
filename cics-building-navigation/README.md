# Findr — CICS Building Navigation and Reporting System

Findr is a full-stack web application for browsing the CICS building directory and submitting facility or technical reports.

This version replaces the old XAMPP/MySQL database with **Supabase (PostgreSQL + Storage)**. It puts static website files in `public/` and exports the Express app from the root `index.js` for Vercel detection. The browser does not connect directly to Supabase. It calls the Express API, and the server uses a private Supabase key. This keeps database credentials and administrator registration secrets out of frontend JavaScript.

## Features

- Student and administrator registration/login
- Password hashing with bcrypt
- HTTP-only authentication cookie (JWT)
- Searchable building, floor, and room directory
- Administrator-only building/floor/room create, update, and delete API routes
- Problem reports and status tracking
- Optional report image uploads to a private Supabase Storage bucket
- Signed image links for viewing report attachments
- Dashboard counts endpoint
- Rate-limited registration and login endpoints
- Vercel-compatible Express entry point and static assets

## Technology

- Frontend: HTML, CSS, vanilla JavaScript
- Backend: Node.js + Express
- Database: Supabase PostgreSQL
- File storage: Supabase Storage
- Hosting: Vercel (Express app + public static assets)
- Authentication: bcrypt password hashes + server-signed HTTP-only JWT cookie

---

# Part 1 — Create your Supabase project

1. Open [Supabase](https://supabase.com/) and sign in or create an account.
2. Select **New project**.
3. Choose an organization, enter a project name such as `findr-cics`, create a strong database password, and select a region near your users (for example, Singapore if available).
4. Wait until the project is ready.
5. Open **Project Settings → API Keys** (the exact menu label can vary).
6. Copy:
   - **Project URL**
   - A server-side **Secret key** (`sb_secret_...`) or the legacy `service_role` key.
7. Keep the secret key private. Never paste it into `public/js/app.js`, HTML, GitHub, screenshots, or a public message.

The server-side key has elevated database access and bypasses Row Level Security. It belongs only in local `.env` or Vercel's protected Environment Variables.

## Part 2 — Create the database tables

1. In your Supabase project, open **SQL Editor**.
2. Choose **New query**.
3. Open this project's `supabase/schema.sql` file in VS Code.
4. Copy the entire file and paste it into the Supabase SQL Editor.
5. Click **Run**.
6. Open **Table Editor** and confirm these tables exist:
   - `users`
   - `buildings`
   - `floors`
   - `rooms`
   - `reports`
7. Check the `buildings`, `floors`, and `rooms` tables for the sample directory rows.

Note: Supabase is not MySQL/XAMPP. It uses PostgreSQL. The setup script is SQL because PostgreSQL needs table definitions and seed data; you run it once in Supabase's SQL Editor, not in phpMyAdmin. This script creates sample directory data only. It does not automatically copy any old accounts or reports from your previous local MySQL database.

## Part 3 — Create the private image bucket

1. In Supabase, open **Storage**.
2. Click **New bucket**.
3. Name it exactly `report-images`.
4. Turn **Public bucket** OFF (keep it private).
5. Create the bucket.

The backend uploads report images with its server-only key and generates temporary signed URLs for authorized report viewers. The browser never receives the Supabase secret key.

## Part 4 — Configure the project on your computer

Requirements: install Node.js 22 or later. XAMPP is no longer needed for this version.

1. Extract the ZIP file.
2. Open the extracted `cics-building-navigation` folder in VS Code. It is the folder containing `package.json`.
3. In the project root, make a copy of `.env.example` and name the copy `.env`.
   - In VS Code, right-click `.env.example` → Copy, then right-click the project folder → Paste, and rename the copy to `.env`.
   - Make sure the filename is `.env`, not `.env.txt`.
4. Fill in `.env` with your own values:

```env
PORT=3000
NODE_ENV=development
SUPABASE_URL=https://YOUR-PROJECT-REF.supabase.co
SUPABASE_SERVICE_ROLE_KEY=YOUR_SUPABASE_SECRET_OR_SERVICE_ROLE_KEY
JWT_SECRET=PASTE_A_RANDOM_SECRET_AT_LEAST_32_CHARACTERS_LONG
ADMIN_REGISTRATION_CODE=MAKE_YOUR_OWN_PRIVATE_ADMIN_CODE
SUPABASE_STORAGE_BUCKET=report-images
```

5. Replace the Supabase URL and secret key with the values from your Supabase project.
6. Replace `JWT_SECRET` with a long random value. You can generate one in a terminal with:

```bash
node -e "console.log(require('crypto').randomBytes(48).toString('hex'))"
```

7. Set your own private administrator registration code. Do not use the example text as your real code.
8. Save `.env`.
9. Open VS Code Terminal → New Terminal and make sure the terminal is in the folder containing `package.json`.
10. Install packages:

```bash
npm install
```

11. Check JavaScript syntax:

```bash
npm run check
```

12. Start Findr:

```bash
npm start
```

13. Open [http://localhost:3000](http://localhost:3000).
14. Test student registration and login, room search, report submission, and report history. Test image upload after confirming the private bucket exists.

You do not need XAMPP or phpMyAdmin for this Supabase version.

---

# Part 5 — Upload the project to GitHub

## A. Create a GitHub repository

1. Sign in at [GitHub](https://github.com/).
2. Click **New repository**.
3. Name it `findr-cics-building-navigation`.
4. Choose **Private** while developing (recommended for a school project).
5. Do not initialize it with a README, `.gitignore`, or license because this project already contains those files.
6. Click **Create repository**.

## B. Push the code from VS Code

Open the VS Code terminal at the project root (the folder containing `package.json`) and run these commands one at a time. Replace `YOUR-GITHUB-USERNAME` with your GitHub username and use the repository URL GitHub gives you.

```bash
git init
git add .
git status
git commit -m "Migrate Findr to Supabase"
git branch -M main
git remote add origin https://github.com/YOUR-GITHUB-USERNAME/findr-cics-building-navigation.git
git push -u origin main
```

Before `git commit`, inspect `git status`. Confirm `.env` is NOT listed. The `.gitignore` in this project excludes `.env`, dependency folders, and Vercel local files. Never force-add `.env`.

If Git says `remote origin already exists`, run:

```bash
git remote set-url origin https://github.com/YOUR-GITHUB-USERNAME/findr-cics-building-navigation.git
git push -u origin main
```

## GitHub repository structure

```text
findr-cics-building-navigation/
├── backend/
│   ├── db.js
│   └── server.js
├── public/
│   ├── css/
│   │   └── style.css
│   ├── js/
│   │   └── app.js
│   └── index.html
├── supabase/
│   └── schema.sql
├── .env.example
├── .gitignore
├── index.js
├── package.json
└── README.md
```

Do not commit `.env`, real user data, private images, or database backups.

---

# Part 6 — Deploy Findr to Vercel

1. Open [Vercel](https://vercel.com/) and sign in using GitHub.
2. Click **Add New → Project**.
3. Import `findr-cics-building-navigation` from GitHub.
4. Keep the project **Root Directory** set to `./` (the repository root).
5. Vercel detects the root `index.js` Express entry point. Static files are in `public/`, which Vercel serves through its CDN. No custom build command or output directory is required for this project. Vercel documents that Express apps run as a Function and static assets should be placed in `public/`.
6. Before deploying, open **Environment Variables** and add all of these values:

| Name | Value |
|---|---|
| `SUPABASE_URL` | Your Supabase Project URL |
| `SUPABASE_SERVICE_ROLE_KEY` | Your Supabase server-side Secret/service_role key |
| `JWT_SECRET` | A new random secret, at least 32 characters |
| `ADMIN_REGISTRATION_CODE` | Your own private administrator code |
| `SUPABASE_STORAGE_BUCKET` | `report-images` |
| `NODE_ENV` | `production` |

Do not add `PORT` on Vercel; the platform supplies the port/runtime.

7. Make sure the variables are enabled for **Production** (and Preview too if you want to test preview deployments).
8. Click **Deploy**.
9. When deployment finishes, open the Vercel-provided URL.
10. Test the API health check by opening `https://YOUR-VERCEL-DOMAIN/api/health`. It should return JSON containing `"ok": true`.
11. Test registration, login, room search, report submission, image upload, and admin report-status updates.

If you change environment variables later, redeploy the project so the new values are applied.

## Part 7 — Create the first administrator

1. Make sure `ADMIN_REGISTRATION_CODE` is configured in Vercel Environment Variables.
2. Redeploy if you added or changed it after the first deployment.
3. Open the Findr website and choose **Create an account**.
4. Select **Administrator**.
5. Enter the exact private administrator registration code configured in Vercel.
6. Create the account and sign in using the Admin Login tab.
7. Do not share the administrator registration code with ordinary users. Anyone who knows it can attempt to register as an administrator.

For a real public deployment, consider removing public administrator registration after creating the authorized administrator accounts and using a controlled admin-provisioning process.

---

# Troubleshooting

### `Missing SUPABASE_URL or SUPABASE_SERVICE_ROLE_KEY`
Check that both variables exist in local `.env` or Vercel Environment Variables. Check spelling and remove surrounding quotes/spaces. Restart locally or redeploy on Vercel after changes.

### `Invalid administrator registration code`
The code entered must exactly match `ADMIN_REGISTRATION_CODE` in the environment where the backend is running. It is case-sensitive. On Vercel, check the Production environment variable and redeploy.

### `relation does not exist` or table not found
The Supabase schema script has not been run in the correct Supabase project's SQL Editor, or it did not finish successfully. Re-run `supabase/schema.sql` and inspect the SQL Editor result.

### Report image upload fails
Confirm the Storage bucket exists and is named `report-images`, is private, and the backend has the correct server-side secret key. Confirm the image is JPG, PNG, WEBP, or GIF and is no larger than 5 MB.

### Vercel page loads but API fails
Open `/api/health`, inspect the Vercel deployment function logs, and verify all environment variables are set for the deployment environment. Check that the root `index.js` exports the Express app and that static assets are inside `public/`.

### Login does not persist
The production site must use HTTPS (Vercel does). Confirm `NODE_ENV=production` is configured and that the browser allows cookies for the site. The authentication cookie is HTTP-only and is not stored in localStorage.

---

# Important project limitations

- The sample CICS rooms and floors are illustrative. Verify every room, floor, and location with the actual campus before presenting Findr as an official directory.
- The current room tiles are a searchable directory-style floor display, not a measured architectural floor plan or turn-by-turn indoor positioning system.
- The Forgot Password link displays a contact-administrator message; email-based password reset is not implemented.
- Administrator building/floor/room CRUD API routes exist, but the starter frontend does not yet include a complete visual CRUD management screen.
- This starter uses custom password authentication rather than Supabase Auth. Passwords are hashed with bcrypt and sessions use an HTTP-only signed JWT cookie.
- The service-role/secret key bypasses RLS. It must stay on the backend only. The SQL script enables RLS and creates no public table policies intentionally.
- The code is a migration starter and has not been verified against your personal Supabase project or deployed Vercel account. Complete the setup and test every workflow before sharing it with real users.
- Existing accounts/reports in the old XAMPP database are not automatically migrated. Export and migrate them separately if you need to preserve them.

## License
For academic/project use. Add your institution's required license or attribution before public distribution.

