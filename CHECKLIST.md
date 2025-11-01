# ✅ Lab Management System - Setup Checklist

## প্রি-রিকুইজিট চেক করুন

- [ ] Node.js installed আছে (check: `node --version`)
- [ ] npm installed আছে (check: `npm --version`)
- [ ] XAMPP/MySQL installed আছে
- [ ] Modern browser আছে (Chrome, Firefox, Edge, Safari)

---

## 🗄️ Database Setup

### XAMPP দিয়ে:

- [ ] XAMPP Control Panel খুলুন
- [ ] Apache start করুন
- [ ] MySQL start করুন
- [ ] Browser এ `http://localhost/phpmyadmin` খুলুন
- [ ] SQL tab এ যান
- [ ] `lab_management_backend/db.sql` file খুলুন
- [ ] সম্পূর্ণ SQL code কপি করুন
- [ ] phpMyAdmin এর SQL textarea তে paste করুন
- [ ] **Go** button এ click করুন
- [ ] Success message দেখা যাচ্ছে
- [ ] Left sidebar এ `lab_management_system` database দেখা যাচ্ছে
- [ ] Database expand করলে 5টি tables দেখা যাচ্ছে:
  - [ ] users
  - [ ] floors
  - [ ] labs
  - [ ] pcs
  - [ ] problems

### Database Verification:

- [ ] `users` table এ 1টি entry আছে (admin@lab.com)
- [ ] `floors` table এ 4টি entries আছে
- [ ] `labs` table এ 14টি entries আছে
- [ ] `pcs` table এ 112টি entries আছে
- [ ] `problems` table এ 9টি entries আছে

---

## ⚙️ Backend Configuration

- [ ] `.env` file exist করে `lab_management_backend/` folder এ
- [ ] `.env` file এ সঠিক credentials আছে:
  ```
  DB_HOST=localhost
  DB_USER=root
  DB_PASSWORD=          (XAMPP এর জন্য খালি)
  DB_NAME=lab_management_system
  ```
- [ ] `node_modules` folder exist করে (না থাকলে: `npm install`)

### Database Connection Test:

- [ ] Terminal খুলুন
- [ ] `cd lab_management_backend` command run করুন
- [ ] `npm test` command run করুন
- [ ] ✅ "DATABASE TEST SUCCESSFUL!" message দেখা যাচ্ছে
- [ ] Stats দেখা যাচ্ছে:
  - Floors: 4
  - Labs: 14
  - PCs: 112
  - Active Problems: 9
  - Users: 1

---

## 🚀 Backend Server

### Server Start:

**Option A - Script ব্যবহার করে (সহজ):**
- [ ] Windows: `start-server.bat` double click করুন
- [ ] Mac/Linux: Terminal এ `./start-server.sh` run করুন

**Option B - Manual:**
- [ ] Terminal খুলুন
- [ ] `cd lab_management_backend` command run করুন
- [ ] `npm start` command run করুন

### Server Verification:

- [ ] Terminal এ "Server running on http://localhost:3000" দেখা যাচ্ছে
- [ ] Terminal এ "API Endpoints are ready!" দেখা যাচ্ছে
- [ ] কোনো error message দেখা যাচ্ছে না
- [ ] Browser এ `http://localhost:3000` open করলে কিছু response আসছে

---

## 🌐 Frontend

### Open Frontend:

**Option A - Direct:**
- [ ] `index.html` file এ double click করুন

**Option B - Live Server (VS Code):**
- [ ] VS Code এ project open করুন
- [ ] `index.html` এ right click করুন
- [ ] "Open with Live Server" select করুন

**Option C - HTTP Server:**
- [ ] Terminal: `python3 -m http.server 8080`
- [ ] Browser: `http://localhost:8080`

### Frontend Verification:

- [ ] Login page দেখা যাচ্ছে
- [ ] "Lab Management System" heading আছে
- [ ] Email এবং Password input fields আছে
- [ ] "Sign In" button আছে
- [ ] Page properly load হচ্ছে (no console errors)

---

## 🔐 Login Test

- [ ] Email field এ টাইপ করুন: `admin@lab.com`
- [ ] Password field এ টাইপ করুন: `admin123`
- [ ] "Sign In" button এ click করুন
- [ ] Error message দেখা যাচ্ছে না
- [ ] Dashboard page এ redirect হচ্ছে

---

## 📊 Dashboard Test

- [ ] Dashboard page load হয়েছে
- [ ] Top stats cards দেখা যাচ্ছে:
  - [ ] Total Floors: 4
  - [ ] Total Labs: 14
  - [ ] Total PCs: 112
  - [ ] Active Problems: 9
- [ ] 4টি Floor cards দেখা যাচ্ছে
- [ ] Sidebar navigation দেখা যাচ্ছে
- [ ] "Welcome, Admin User" header দেখা যাচ্ছে

---

## 🧪 Feature Tests

### Navigate to Labs:

- [ ] Dashboard এ যেকোনো Floor card এ click করুন
- [ ] Labs page load হয়েছে
- [ ] Breadcrumb দেখা যাচ্ছে (Dashboard > Floor X)
- [ ] Labs list দেখা যাচ্ছে
- [ ] প্রতিটি lab এ PC count দেখা যাচ্ছে

### Navigate to PCs:

- [ ] যেকোনো Lab card এ click করুন
- [ ] PCs page load হয়েছে
- [ ] Breadcrumb দেখা যাচ্ছে
- [ ] PCs list/grid দেখা যাচ্ছে
- [ ] PC status দেখা যাচ্ছে (Active/Problem)

### View PC Details:

- [ ] যেকোনো PC এ click করুন
- [ ] PC details page load হয়েছে
- [ ] PC specifications দেখা যাচ্ছে:
  - Processor
  - Memory
  - Storage
  - OS
  - Last Maintenance
- [ ] Active problems (যদি থাকে) দেখা যাচ্ছে

### View All Problems:

- [ ] Sidebar এ "Problems" link এ click করুন
- [ ] Problems page load হয়েছে
- [ ] সব active problems list দেখা যাচ্ছে
- [ ] Problem details দেখা যাচ্ছে:
  - Description
  - Severity
  - PC name
  - Lab name
  - Floor name

### Logout:

- [ ] Sidebar এ "Logout" link এ click করুন
- [ ] Login page এ redirect হচ্ছে
- [ ] localStorage clear হয়েছে

---

## 🔍 Additional Verifications

### Backend API:

Test these URLs in browser (should get 401 Unauthorized without token):
- [ ] `http://localhost:3000/api/dashboard/stats`
- [ ] `http://localhost:3000/api/dashboard/floors`
- [ ] `http://localhost:3000/api/problems`

### Database Queries (phpMyAdmin):

```sql
-- Check all data
SELECT COUNT(*) FROM floors;    -- Should be 4
SELECT COUNT(*) FROM labs;      -- Should be 14
SELECT COUNT(*) FROM pcs;       -- Should be 112
SELECT COUNT(*) FROM problems WHERE status='Open';  -- Should be 9

-- Check admin user
SELECT * FROM users WHERE email='admin@lab.com';
```

- [ ] All queries return expected results

---

## 🎉 Final Check

If ALL of the above are checked ✅, your system is **fully functional**!

### What you should be able to do:

1. ✅ Login with admin credentials
2. ✅ View dashboard with real-time statistics
3. ✅ Browse all 4 floors
4. ✅ View all 14 labs
5. ✅ Check all 112 PCs
6. ✅ Monitor 9 active problems
7. ✅ View detailed PC information
8. ✅ Navigate between all pages seamlessly
9. ✅ Logout and login again

---

## 📝 Common Issues & Solutions

### ❌ Backend won't start

**Possible causes:**
- [ ] Port 3000 already in use
  - Solution: Change PORT in .env or kill the process
- [ ] MySQL not running
  - Solution: Start MySQL in XAMPP
- [ ] Database not imported
  - Solution: Import db.sql in phpMyAdmin
- [ ] Missing .env file
  - Solution: Copy from .env.example

### ❌ Frontend can't connect to backend

**Possible causes:**
- [ ] Backend server not running
  - Solution: Run `npm start` in backend folder
- [ ] Wrong API URL
  - Solution: Check API_URL in HTML files (should be http://localhost:3000/api)
- [ ] CORS issues
  - Solution: Backend already has CORS enabled, restart server

### ❌ Login fails

**Possible causes:**
- [ ] Wrong credentials
  - Solution: Use admin@lab.com / admin123
- [ ] User not in database
  - Solution: Check users table in phpMyAdmin
- [ ] Backend error
  - Solution: Check terminal for error messages

---

## 🆘 Need More Help?

1. 📖 Read `README.md` for complete documentation
2. 🚀 Check `SETUP_GUIDE.md` for detailed setup instructions
3. 🌐 Open `setup.html` in browser for visual guide
4. 📝 Review `START_HERE.txt` for quick start

---

## 📊 System Health Check Command

Run this to verify everything:

```bash
# Test database connection
cd lab_management_backend
npm test

# Start server
npm start
```

If both commands succeed, your system is ready! 🎉

---

**Last Updated:** October 26, 2024
**Version:** 1.0.0

