# 🚀 BOQ Backend - VPS Deployment & Management Guide

This repository contains the backend API for the BOQ Task Management system, fully configured for deployment on a **Hostinger VPS**.

---

## 🏗 System Architecture

*   **Runtime:** Node.js (v20)
*   **Framework:** NestJS
*   **Database:** PostgreSQL (v14)
*   **ORM:** Prisma
*   **Process Manager:** PM2
*   **Web Server:** Nginx (Reverse Proxy with SSL)
*   **Domain:** `https://api.testing-production.com`

---

## 📂 Project Structure (Critical Files)

*   `dist/`: Contains the compiled production code.
*   `prisma/`: Contains the database schema and migrations.
*   `.env`: **(Hidden/Critical)** Holds database credentials and CORS settings.
*   `vps-exec.js`: A local utility to run commands on the VPS without SSH.
*   `deploy.js`: An automation script to sync local changes to the VPS.

---

## 🛠 Local Development Setup

1.  **Install Dependencies:**
    ```bash
    npm install
    ```
2.  **Environment Variables:**
    Ensure your local `.env` file is configured correctly for your local database.
3.  **Run Locally:**
    ```bash
    npm run start:dev
    ```

---

## 🚢 Deployment Workflow (Local to VPS)

To deploy your latest changes from your local machine to the Hostinger VPS, follow these steps:

1.  **Push to GitHub:**
    Commit your changes and push them to the `main` branch of your GitHub repository.
2.  **Run Deploy Script:**
    Execute this command in your local terminal:
    ```bash
    node deploy.js
    ```

### **What the deploy script does:**
1.  Connects to the VPS via SSH.
2.  Pulls the latest code from GitHub.
3.  Installs any new `npm` packages.
4.  Regenerates the Prisma client.
5.  Restarts the **PM2** process (`boq-backend`).

---

## 📊 Monitoring & Maintenance

### **Viewing Live Logs**
To see what is happening on the server in real-time, run:
```bash
node vps-exec.js exec "pm2 logs boq-backend"
```

### **Checking Service Health**
To check if the backend is online:
```bash
node vps-exec.js exec "pm2 status"
```

### **Database Backups**
A database dump is stored on the VPS at `/root/backup.sql`. To download it locally:
```bash
node vps-exec.js get /root/backup.sql ./backup_current.sql
```

---

## 🔐 Security & Nginx

The VPS is secured with **SSL (Certbot)**. If you need to change how the domain handles requests, the Nginx config is located at:
`/etc/nginx/sites-available/boq-backend`

*Note: The server has a built-in rewrite rule to automatically add `/api` to requests if the frontend forgets it.*

---

## 🆘 Troubleshooting

*   **Error 404:** Check if PM2 is running (`pm2 status`).
*   **CORS Error:** Check the `FRONTEND_URL` inside the `.env` file on the VPS.
*   **Database Error:** Verify the `DATABASE_URL` and ensure Postgres is running.

---
*Maintained by Antigravity AI Assistant*

## 📝 Recent Changes
- **Date:** 2026-01-31
- **Feature:** Department Management (Phase 1)
- **Summary:** Added the ability for Admins to create and manage departments with role assignments.
- **Changes:**
  - Restored full `src` source code to the repository.
  - Updated `prisma/schema.prisma` with `roles Role[]` in `Department` model.
  - Updated `CreateDepartmentDto` and `DepartmentsService` to handle role persistence.
- **Database Impact:** New migration to add `roles` column to the `departments` table.
- **API Impact:** Enriched `POST /departments` to accept roles array.