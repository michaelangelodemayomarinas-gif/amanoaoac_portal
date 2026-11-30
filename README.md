# Amanoaoac Portal

Barangay e-services web application for Barangay Amanoaoac, Mapandan, Pangasinan.

**Stack:** Laravel 12 (backend) · React 19 + Inertia.js 2 (frontend SPA) · MySQL/MariaDB (database) · Tailwind CSS 4 · Framer Motion animations · Vite.

The UI follows the approved Figma redesign exactly — light and dark mode, Plus Jakarta Sans / Inter typography, barangay-seal watermarks, and smooth transitions from the splash screen onward.

## Quick start (XAMPP on Windows)

1. Extract the zip anywhere (e.g. `C:\Users\<you>\Amanoaoac Portal`). Use right-click → **Extract All** first; don't run it from inside the zip.
2. Double-click **`run-portal.bat`** (in this folder). It starts XAMPP MySQL automatically if it isn't running (Apache is not needed).
   - On first run it creates the `amanoaoac_portal` database, runs all migrations, and creates the admin accounts and default services/hotlines (no sample records).
   - It then starts the app and opens http://127.0.0.1:8000 in your browser.
3. Stop the app by closing the terminal window.

> Requires PHP 8.2+ (XAMPP 8.2 or newer). The script uses `C:\xampp\php\php.exe` automatically.

## Letting groupmates test together (same Wi-Fi)

Each PC that runs `run-portal.bat` has its **own database**, so uploads and requests made on one PC don't appear on another. To test together, run **`share-on-wifi.bat`** on one PC and let everyone else open the address it prints (e.g. `http://192.168.1.5:8000`) in their browser. Everyone then shares one database.

## Demo accounts

| Role | Login | Password |
| --- | --- | --- |
| Super Admin (Hon. Rolando Ramos) | username `ramos` | `amanoaoac2026` |
| Admin (Ricardo Dizon, Secretary) | username `rdizon` | `amanoaoac2026` |

Admin console: http://127.0.0.1:8000/admin/login

Citizens register on the Sign-up screen, get approved by an admin, and log in with their **email**.

## Email (Forgot Password)

Forgot Password works in two modes:

- **Email not set up yet (default):** the 6-digit code is shown on the "Enter the 6-digit code" screen, so the feature works on any PC even without internet. Use this for demos only.
- **Email set up:** run **`setup-email.bat`** once and enter the barangay Gmail address and a Gmail **App password** (Google Account → Security → 2-Step Verification → App passwords). It sends a test email to check the settings. From then on the code is e-mailed and no longer shown on screen. Restart with `START-PORTAL.bat`.

`reset-email.bat` switches email off again. To force a mode, add `OTP_ON_SCREEN=true` or `OTP_ON_SCREEN=false` to `.env`.

## Features

**Citizen portal** — splash screen, sign-up with purok verification workflow, login (mobile or email), home with pinned and latest announcements, an Announcements screen that shows every post one slide at a time, online document services (Barangay Clearance, Indigency, Residency ₱5, Business Clearance ₱50, First-Time Jobseeker, Lupon mediation) with request tracking, facility booking (covered court, tables & chairs, multi-purpose hall, meet an official) with real slot availability, citizen feedback with optional category/location and photo upload, emergency hotlines with go-bag checklist.

**Admin console** — dashboard with live stats, citizen approval and editing (Super Admin can delete), online service requests (approve → released, reject with remarks, reschedule pickup), in-app notifications for sign-ups/requests/bookings/feedback, announcements with image upload and urgent pinning, booking approve/reject/reschedule with reasons and a Past bookings tab, feedback inbox with assignment and replies, reports (calendar, monthly summary, CSV downloads, activity log), and admin-account management (Super Admin only). Log out is on the profile/Settings screen. Admins and citizens can reset a forgotten password with a 6-digit email code.

## Admin tools

- **Settings** (Super Admin): services & fees, hotlines, evacuation centers, and facility inventory.
- **Reports**: calendar of daily records, monthly summary, Download / Print menu, and a Download Reports screen.
- **Reports** (all admins): monthly summary, CSV downloads for Excel (requests, bookings, feedback, citizens masterlist, activity log), and Print / Save as PDF.
- **Activity log**: every approval, rejection, edit, and setting change is recorded with who did it and when.

## Security

- Each PC gets its own security key on first run (`run-portal.bat` generates `APP_KEY`).
- Shared copies run with `APP_ENV=production` and `APP_DEBUG=false`.
- Login is limited to 5 wrong attempts per minute per account.
- Temporary passwords (issued by an admin, or set by the Super Admin for a new official) must be changed on first login.
- Feedback photos are private: only the citizen who sent them and admins can open them.
- For a real public deployment, put the app behind HTTPS (hosting provider or a reverse proxy).

## Optional: email and SMS notifications

Notifications always appear in the bell menu. To also send them out, edit `.env`:

- **Email:** set `MAIL_MAILER=smtp` plus the `MAIL_*` lines (a Gmail "App password" works). Citizens with an email address get updates.
- **SMS:** set `SEMAPHORE_API_KEY` (from https://semaphore.co, a Philippine SMS gateway; paid per message). Citizens get status updates by text. Set `SMS_NOTIFY_ADMINS=true` to text admins too.

If the internet or the provider is down, the portal keeps working; the failure is only written to `storage/logs`.

## Project structure

```
app/Http/Controllers/     Auth, Resident, Admin controllers
app/Http/Middleware/      Inertia shares, role guards
app/Models/               User, Announcement, ServiceType, DocumentRequest,
                          Booking, Feedback, Hotline, EvacuationCenter
database/migrations/      Full MySQL schema
database/seeders/         Demo data matching the approved design
resources/js/Pages/       React screens (Splash, Auth/, Resident/, Admin/)
resources/js/Layouts/     Portal + auth layouts
resources/js/Components/  Shared UI kit (theme, icons, cards, badges, toasts)
resources/css/app.css     Tailwind v4 theme tokens (light/dark)
routes/web.php            All routes
```

## Development

```bash
composer install
npm install
cp .env.example .env && php artisan key:generate
php artisan migrate:fresh --seed
npm run dev          # Vite dev server (hot reload)
php artisan serve
```

Production assets are already built in `public/build/`, so `npm` is only needed if you change the frontend.

## Resetting data

```bash
php artisan migrate:fresh --seed
```
