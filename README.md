# 🖥️ Lab Management System

একটি সম্পূর্ণ ল্যাব ম্যানেজমেন্ট সিস্টেম যা Node.js, Express, MySQL এবং Vanilla JavaScript দিয়ে তৈরি।

## 📋 Features

- ✅ User Authentication (Login/Logout)
- ✅ Dashboard with Statistics
- ✅ Floor Management
- ✅ Lab Management
- ✅ PC/Computer Management
- ✅ Problem Tracking System
- ✅ Responsive UI with Tailwind CSS

## 🛠️ Technology Stack

### Backend
- Node.js
- Express.js
- MySQL
- JWT (JSON Web Tokens)
- Bcrypt (Password Hashing)

### Frontend
- HTML5
- CSS3 (Tailwind CSS)
- Vanilla JavaScript
- Fetch API

## 📦 Installation & Setup

### Prerequisites

1. **Node.js** (v14 বা তার উপরে)
2. **MySQL** (v5.7 বা তার উপরে) - XAMPP, MAMP, বা standalone MySQL
3. **Git** (optional)

### Step 1: Database Setup

#### XAMPP ব্যবহার করলে:

1. XAMPP Control Panel খুলুন
2. **Apache** এবং **MySQL** start করুন
3. Browser এ `http://localhost/phpmyadmin` খুলুন
4. **SQL** tab এ যান
5. `lab_management_backend/db.sql` ফাইলের সম্পূর্ণ content কপি করে paste করুন
6. **Go** button এ ক্লিক করুন

#### Command Line ব্যবহার করলে:

```bash
# MySQL এ login করুন
mysql -u root -p

# Database তৈরি করুন এবং import করুন
mysql -u root -p < lab_management_backend/db.sql
```

### Step 2: Backend Configuration

1. Backend directory তে যান:
```bash
cd lab_management_backend
```

2. `.env` file তৈরি করুন:
```bash
# Windows
copy .env.example .env

# macOS/Linux
cp .env.example .env
```

3. `.env` file edit করুন এবং আপনার MySQL credentials দিন:
```env
PORT=3000
NODE_ENV=development
JWT_SECRET=LAB_MANAGEMENT_SECRET_KEY_2024

DB_HOST=localhost
DB_USER=root
DB_PASSWORD=        # আপনার MySQL password (XAMPP এ খালি রাখতে পারেন)
DB_NAME=lab_management_system
```

4. Dependencies install করুন:
```bash
npm install
```

### Step 3: Generate Admin Password Hash (Optional)

যদি admin password পরিবর্তন করতে চান:

1. `generate-hash.js` file তৈরি করুন:
```bash
node lab_management_backend/generate-hash.js
```

2. Generate হওয়া hash টি database এর `users` table এ update করুন

### Step 4: Start the Backend Server

```bash
# Backend directory থেকে
npm start

# অথবা development mode এর জন্য (auto-restart)
npm run dev
```

Server চালু হবে: `http://localhost:3000`

### Step 5: Open the Frontend

1. Project root directory থেকে `index.html` খুলুন
2. অথবা Live Server extension দিয়ে open করুন (VS Code)
3. অথবা একটি simple HTTP server চালান:

```bash
# Python 3
python -m http.server 8080

# Node.js http-server (global install প্রয়োজন)
npx http-server -p 8080
```

Frontend চালু হবে: `http://localhost:8080`

## 🔐 Default Login Credentials

```
Email: admin@lab.com
Password: admin123
```

## 📁 Project Structure

```
Lab_Management_System/
│
├── lab_management_backend/
│   ├── node_modules/
│   ├── db.sql                  # Database schema & data
│   ├── server.js               # Express backend
│   ├── package.json
│   ├── .env.example            # Environment variables template
│   └── .env                    # Your actual config (create this)
│
├── index.html                  # Login page
├── dashboard.html              # Dashboard page
├── labs.html                   # Labs listing
├── pcs.html                    # PCs listing
├── pc-details.html             # PC details
├── problems.html               # Problems listing
├── style.css                   # Custom styles
└── README.md                   # This file
```

## 🔌 API Endpoints

### Authentication
- `POST /api/login` - User login

### Dashboard
- `GET /api/dashboard/stats` - Get dashboard statistics
- `GET /api/dashboard/floors` - Get floors with lab & PC counts

### Labs
- `GET /api/labs/floor/:floorId` - Get labs by floor ID

### PCs
- `GET /api/pcs/lab/:labId` - Get PCs by lab ID
- `GET /api/pcs/details/:pcId` - Get PC details with problems

### Problems
- `GET /api/problems` - Get all active problems

## 🧪 Database Schema

### Tables:
1. **users** - User authentication
2. **floors** - Building floors
3. **labs** - Computer labs
4. **pcs** - Individual computers
5. **problems** - PC issues/problems

## 🚀 How to Use

1. **Login** - `index.html` দিয়ে login করুন
2. **Dashboard** - সব floors এর overview দেখুন
3. **Select Floor** - একটি floor এ ক্লিক করুন
4. **View Labs** - Floor এর সব labs দেখুন
5. **View PCs** - Lab এর সব PCs দেখুন
6. **PC Details** - যেকোনো PC এর বিস্তারিত দেখুন
7. **Problems** - সব active problems একসাথে দেখুন

## ⚠️ Common Issues & Solutions

### Backend না চললে:

1. MySQL চালু আছে কিনা check করুন
2. `.env` file সঠিকভাবে configured আছে কিনা check করুন
3. Database import হয়েছে কিনা check করুন
4. Port 3000 available আছে কিনা check করুন

```bash
# Check if port is in use
# Windows
netstat -ano | findstr :3000

# macOS/Linux
lsof -i :3000
```

### Frontend Backend এ connect করতে না পারলে:

1. Backend server চালু আছে কিনা check করুন
2. Browser console এ error দেখুন (F12)
3. CORS enable আছে (server.js এ already আছে)

### Login না হলে:

1. Database এ user exist করে কিনা check করুন:
```sql
SELECT * FROM users WHERE email = 'admin@lab.com';
```

2. Password hash সঠিক আছে কিনা check করুন
3. Browser console এ error message দেখুন

## 🔄 Update/Modify Data

### New User Add করতে:

```sql
INSERT INTO users (email, password_hash, role) 
VALUES ('newuser@lab.com', '$2a$10$...', 'admin');
```

### New Floor Add করতে:

```sql
INSERT INTO floors (name, description) 
VALUES ('Floor 5', 'Fifth floor labs');
```

### New Lab Add করতে:

```sql
INSERT INTO labs (name, floor_id, capacity) 
VALUES ('Lab 501', 5, 8);
```

## 📝 Development Notes

- সব API endpoints JWT authentication protected
- Password bcrypt দিয়ে hashed
- MySQL connection pooling enabled
- CORS enabled for frontend-backend communication

## 👨‍💻 Author

Created for Lab Management System

## 📄 License

ISC License

---

## 🆘 Support

যদি কোনো সমস্যা হয় তাহলে:
1. README ভালোভাবে পড়ুন
2. Error messages ভালোভাবে দেখুন
3. Console logs check করুন
4. Database data check করুন

