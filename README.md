# 💰 Roommate Split Bill System

A comprehensive DBMS project for managing shared expenses among roommates - built with Python Tkinter and MySQL.

## 📋 Overview

The Roommate Split Bill System streamlines expense management for shared living spaces. It automatically calculates bill splits, tracks payments, and maintains real-time balance information for all roommates.

## ✨ Features

- 🏠 **Room Management** - Track multiple rooms with capacity and facilities
- 👥 **Roommate Profiles** - Store contact info and room assignments
- 💰 **Bill Tracking** - Add bills for electricity, water, rent, groceries, etc.
- ⚡ **Auto Split Calculation** - Automatically divides bills equally among roommates
- 💳 **Payment Recording** - Track who paid what with transaction references
- 📊 **Balance Dashboard** - Real-time view of who owes what
- 🔄 **Smart Triggers** - Auto-assign bills to new roommates
- 📝 **Lease Management** - Track lease agreements and deposits

## 🛠️ Tech Stack

- **Database:** MySQL 8.0
- **Frontend:** Python Tkinter
- **Language:** Python 3.8+
- **Connector:** mysql-connector-python

## 📂 Database Schema

### Core Tables:
1. **Room** - Room details (number, capacity, rent, address, facilities)
2. **Roommate** - Personal information and room assignment
3. **Lease** - Lease agreements with dates and deposits
4. **Bill** - Bill records with type, date, amount, status
5. **Payment** - Payment transactions with references
6. **SplitDetail** - Individual bill split calculations

### Advanced Features:
- **Triggers** - Auto-split bills for new roommates, update statuses
- **Stored Procedures** - `AddBillAndSplit()`, `RegisterPayment()`
- **Functions** - `CalculateEqualShare()` for equal distribution

## 🚀 Installation & Setup

### Prerequisites
- Python 3.8 or higher
- MySQL Server 8.0 or higher
- MySQL Workbench (recommended)

### Step 1: Clone Repository
```bash
git clone https://github.com/[reddyvaishnavii]/Roommate-Bill-Split-System.git
cd Roommate-Bill-Split-System
```

### Step 2: Install Dependencies
```bash
pip install -r requirements.txt
```

### Step 3: Setup Database
1. Open **MySQL Workbench**
2. Create a new connection (if needed)
3. Go to **Server** → **Data Import**
4. Select **Import from Self-Contained File**
5. Choose `schema.sql` from the project folder
6. Click **Start Import**

Alternatively, via command line:
```bash
mysql -u root -p < schema.sql
```

### Step 4: Configure Database Connection
Open `db_connect.py` and update your MySQL password:
```python
password="YOUR_MYSQL_PASSWORD_HERE"  # Change this line
```

### Step 5: Run Application
```bash
python main.py
```

## 📸 Screenshots

*Screenshots will be added here once available*

- Home Page with all tabs
- Roommate Management
- Bill Tracking Interface
- Payment Recording
- Balance Dashboard
- Split Details View

## 🗂️ Project Structure
```
Roommate-Bill-Split-System/
├── main.py                 # Main Tkinter GUI application
├── db_connect.py           # Database connection handler
├── schema.sql              # Complete database schema with sample data
├── requirements.txt        # Python dependencies
├── README.md              # This file
├── .gitignore             # Git ignore rules
├── screenshots/           # Application screenshots
└── docs/                  # Documentation and diagrams
    ├── ER_Diagram.jpg
    └── Schema_Diagram.jpg
```

## 💡 Usage Guide

### Adding a New Roommate
1. Navigate to **Roommates** tab
2. Click **Add** button
3. Fill in personal details (name, email, phone, DOB)
4. Assign Room ID and Lease ID
5. Click **OK** - System auto-assigns pending bills!

### Creating a Bill
1. Go to **Bills** tab
2. Click **Add** button
3. Enter bill type (Electricity, Water, etc.)
4. Set date and total amount
5. Enter Room ID
6. System automatically splits among roommates in that room!

### Recording a Payment
1. Open **Payments** tab
2. Click **Add**
3. Enter amount paid and payment method
4. Provide Roommate ID and Bill ID
5. Add transaction reference (optional)
6. System updates balances automatically!

### Checking Balances
1. Visit **Balances** tab
2. Click **Show Balances**
3. View who paid what vs. who owes what
4. Positive balance = overpaid, Negative = owes money

## 🔧 Database Features Implemented

### Triggers
- `AutoSplitForNewRoommate` - Assigns all pending bills when roommate joins
- `UpdateBillStatusAfterSplitUpdate` - Marks bill paid when all splits settled
- `UpdateTotalRentAfterRoomUpdate` - Updates lease rent on room changes

### Stored Procedures
```sql
CALL AddBillAndSplit('Electricity', '2025-10-01', 2000.00, 101);
CALL RegisterPayment(1, 5, 1000.00, 'UPI', 'TXN1234');
```

### Functions
```sql
SELECT CalculateEqualShare(2000.00, 101);  -- Returns share per roommate
```

## 👥 Team Members

- **[VAISHNAVI]** - PES1UG23AM342
- **[SOUNDARYA K]** - PES1UG23AM312

**Course:** Database Management Systems (DBMS)  
**Department:** Computer Science & Engineering  (Artificial Intelligence and Machine Learning)
**Institution:** PES University

## 📄 License

This project is created for educational purposes as part of DBMS coursework.

## 🐛 Known Issues / Future Enhancements

- [ ] Add custom split ratios (not just equal split)
- [ ] Implement expense categories and filtering
- [ ] Add date range filtering for bills
- [ ] Export reports to PDF/Excel
- [ ] Add email notifications for pending payments
- [ ] Multi-currency support

## 📞 Contact

For questions or suggestions, please contact:
- Email: [reddyavishnavi0123@gmail.com]
- GitHub: [@reddyvaishnavii](https://github.com/reddyvasihnavii)



⭐ If you found this project helpful, please give it a star!