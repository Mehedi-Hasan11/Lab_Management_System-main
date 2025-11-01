# 🚀 Quick Setup Guide - Lab Management System

## ধাপে ধাপে সেটআপ (Bangla)

### ১. MySQL Database Setup

#### Option A: XAMPP ব্যবহার করলে (সবচেয়ে সহজ)

1. **XAMPP Control Panel** খুলুন
2. **Apache** এবং **MySQL** start করুন
3. Browser এ যান: `http://localhost/phpmyadmin`
4. **SQL** tab এ ক্লিক করুন
5. নিচের path থেকে `db.sql` ফাইলটি খুলুন:
   ```
   Lab_Management_System/lab_management_backend/db.sql
   ```
6. সম্পূর্ণ content কপি করুন (Ctrl+A, Ctrl+C)
7. phpMyAdmin এর SQL textarea তে paste করুন (Ctrl+V)
8. **Go** button এ ক্লিক করুন
9. ✅ আপনার database তৈরি হয়ে গেছে!

#### Option B: Command Line ব্যবহার করলে

```bash
# MySQL তে login করুন
mysql -u root -p

# Database import করুন
source /Users/farazymaxit/Desktop/Lab_Management_System/lab_management_backend/db.sql
```

### ২. Backend Server চালু করা

Terminal খুলে নিচের commands run করুন:

```bash
# Backend directory তে যান
cd /Users/farazymaxit/Desktop/Lab_Management_System/lab_management_backend

# Server start করুন
npm start
```

আপনি দেখবেন:
```
Server running on http://localhost:3000
API Endpoints are ready!
```

### ৩. Frontend খোলা

**Option A: Direct File Open**
- `Lab_Management_System/index.html` file টিতে double click করুন

**Option B: VS Code Live Server (Recommended)**
1. VS Code এ project খুলুন
2. `index.html` file এ right click করুন
3. "Open with Live Server" select করুন
4. Browser এ automatic খুলবে: `http://localhost:5500`

**Option C: Simple HTTP Server**
```bash
# Project root এ যান
cd /Users/farazymaxit/Desktop/Lab_Management_System

# Python HTTP server
python3 -m http.server 8080

# অথবা Node.js http-server
npx http-server -p 8080
```

Then browser এ: `http://localhost:8080`

### ৪. Login করুন

```
Email: admin@lab.com
Password: admin123
```

---

## 🎯 Quick Checklist

- [ ] XAMPP/MySQL চালু আছে
- [ ] Database import হয়েছে (`lab_management_system` database দেখা যাচ্ছে phpMyAdmin এ)
- [ ] `.env` file তৈরি হয়েছে backend folder এ
- [ ] Backend server চালু আছে (Port 3000)
- [ ] Frontend খোলা আছে browser এ
- [ ] Login page দেখা যাচ্ছে

---

## ⚠️ সমস্যা হলে

### Backend Error: "Cannot connect to database"

**সমাধান:**
1. MySQL চালু আছে কিনা check করুন (XAMPP Control Panel)
2. `.env` file এ সঠিক credentials আছে কিনা check করুন:
   ```
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=           (খালি রাখুন XAMPP এর জন্য)
   DB_NAME=lab_management_system
   ```
3. Database import হয়েছে কিনা phpMyAdmin এ check করুন

### Frontend Error: "Failed to fetch" / "Network Error"

**সমাধান:**
1. Backend server চালু আছে কিনা check করুন
2. Terminal এ `npm start` command run করুন
3. `http://localhost:3000` এ response আসছে কিনা check করুন

### Login না হলে

**সমাধান:**
1. Email: `admin@lab.com` এবং Password: `admin123` সঠিকভাবে লিখেছেন কিনা check করুন
2. Browser Console খুলুন (F12) এবং error দেখুন
3. Backend terminal এ error আছে কিনা দেখুন

### Port 3000 already in use

**সমাধান:**
```bash
# Port kill করুন (macOS/Linux)
lsof -ti:3000 | xargs kill -9

# অথবা .env file এ PORT change করুন
PORT=3001
```

---

## 📊 Database Check করার জন্য

phpMyAdmin এ যান এবং এই query run করুন:

```sql
USE lab_management_system;

-- সব tables দেখুন
SHOW TABLES;

-- Data check করুন
SELECT COUNT(*) as total_floors FROM floors;
SELECT COUNT(*) as total_labs FROM labs;
SELECT COUNT(*) as total_pcs FROM pcs;
SELECT COUNT(*) as total_problems FROM problems;

-- Admin user check করুন
SELECT * FROM users;
```

আপনার দেখা উচিত:
- 4 Floors
- 14 Labs
- 112 PCs
- 9 Problems
- 1 User (admin)

---

## 🎉 সফল হলে

যদি সব কিছু ঠিকমতো কাজ করে, তাহলে আপনি:
1. ✅ Login করতে পারবেন
2. ✅ Dashboard দেখতে পারবেন (4 floors, 14 labs, 112 PCs)
3. ✅ Floor select করে labs দেখতে পারবেন
4. ✅ Lab select করে PCs দেখতে পারবেন
5. ✅ PC details এবং problems দেখতে পারবেন

---

**🆘 আরও সাহায্যের জন্য `README.md` দেখুন**

