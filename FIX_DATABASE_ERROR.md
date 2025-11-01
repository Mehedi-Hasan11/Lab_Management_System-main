# 🔧 Database Connection Error - সমাধান

## ❌ আপনার সমস্যা:

```
Error Code: ECONNREFUSED
⚠️  MySQL SERVER IS NOT RUNNING!
```

---

## ✅ সমাধান (3 মিনিটে):

### ধাপ ১: MySQL চালু করুন

#### XAMPP ব্যবহার করলে:

1. **XAMPP Control Panel** খুলুন
   - Windows: Start Menu → XAMPP Control Panel
   - Mac: Applications → XAMPP → manager-osx

2. **MySQL** এর পাশে **Start** button এ ক্লিক করুন

3. অপেক্ষা করুন যতক্ষণ না:
   - Status **"Running"** হয়
   - Port দেখায় (সাধারণত 3306)
   - Background সবুজ হয়

4. ✅ MySQL চালু হয়েছে!

#### Visual Guide:

```
XAMPP Control Panel:
┌─────────────────────────────────────────┐
│  Module    Status    Port    Action     │
├─────────────────────────────────────────┤
│  Apache    Running   80      [Stop]     │
│  MySQL     Stopped   3306    [START] ←  │  ← এখানে ক্লিক করুন!
│  ...                                     │
└─────────────────────────────────────────┘
```

---

### ধাপ ২: Database Import করুন

1. **Browser** খুলে যান: `http://localhost/phpmyadmin`

2. **SQL** tab এ ক্লিক করুন

3. নতুন একটি tab/window এ খুলুন:
   ```
   Lab_Management_System/lab_management_backend/db.sql
   ```

4. **সম্পূর্ণ file** এর content কপি করুন (Ctrl+A → Ctrl+C)

5. phpMyAdmin এর **SQL textarea** তে paste করুন (Ctrl+V)

6. নিচে **Go** button এ ক্লিক করুন

7. Success message দেখবেন:
   ```
   ✓ X queries executed successfully
   ```

8. Left sidebar এ **lab_management_system** database দেখা যাবে

---

### ধাপ ৩: Connection Test করুন

Terminal এ run করুন:

```bash
cd lab_management_backend
npm test
```

**আপনার দেখা উচিত:**

```
==============================================
Lab Management System - Database Connection Test
==============================================

📋 Configuration:
   Host: localhost
   User: root
   Database: lab_management_system
   Password: (empty)

🔄 Connecting to database...
✅ Database connection successful!

📊 Checking database tables and data...

   Floors: 4
   Labs: 14
   PCs: 112
   Active Problems: 9
   Users: 1

✅ All tables are accessible and contain data!

👤 Admin User Found:
   Email: admin@lab.com
   Role: admin
   Password: admin123 (default)

==============================================
✅ DATABASE TEST SUCCESSFUL!
==============================================

🚀 You can now start the server with: npm start
```

---

### ধাপ ৪: Server চালু করুন

```bash
npm start
```

**আপনার দেখা উচিত:**

```
Server running on http://localhost:3000
API Endpoints are ready!
```

---

### ধাপ ৫: Login করুন

1. `index.html` খুলুন browser এ
2. Email: `admin@lab.com`
3. Password: `admin123`
4. **Sign In** button এ ক্লিক করুন
5. ✅ Dashboard এ redirect হবে!

---

## 🎯 Quick Checklist:

- [ ] XAMPP খোলা আছে
- [ ] MySQL "Running" status দেখাচ্ছে
- [ ] phpMyAdmin খোলা যাচ্ছে (`http://localhost/phpmyadmin`)
- [ ] `lab_management_system` database exist করে
- [ ] Database এ 5টি tables আছে (users, floors, labs, pcs, problems)
- [ ] `npm test` command success দেখাচ্ছে
- [ ] Backend server চালু আছে (port 3000)
- [ ] Login করতে পারছি

---

## ⚠️ আরও সমস্যা হলে:

### Problem 1: XAMPP Start হচ্ছে না

**Solution:**
```
1. XAMPP সম্পূর্ণ close করুন
2. Task Manager এ mysql process kill করুন
3. XAMPP আবার খুলুন
4. MySQL Start করুন
```

### Problem 2: Port 3306 already in use

**Solution:**
```
1. XAMPP Config → MySQL → Service Settings
2. Port 3306 থেকে 3307 change করুন
3. .env file এ update করুন: DB_HOST=localhost:3307
4. MySQL restart করুন
```

### Problem 3: phpMyAdmin খোলা যাচ্ছে না

**Solution:**
```
1. Apache চালু আছে কিনা check করুন (XAMPP)
2. Browser এ: http://localhost/phpmyadmin
3. না খুললে Apache restart করুন
```

### Problem 4: Database import error

**Solution:**
```
1. phpMyAdmin → Databases → Create database
2. Database name: lab_management_system
3. Collation: utf8mb4_general_ci
4. তারপর SQL tab এ db.sql import করুন
```

---

## 📞 Still Having Issues?

Run the database test to see exact error:

```bash
cd lab_management_backend
npm test
```

The error message will tell you exactly what's wrong!

---

## 🎉 Success!

যদি সব কিছু ঠিকমতো কাজ করে তাহলে:

1. ✅ MySQL চালু
2. ✅ Database imported
3. ✅ Backend server running
4. ✅ Login successful
5. ✅ Dashboard দেখা যাচ্ছে

**Congratulations! আপনার Lab Management System সফলভাবে চালু হয়েছে!** 🚀

---

**Date:** October 26, 2024

