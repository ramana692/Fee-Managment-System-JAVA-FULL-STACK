# Student Fee Management System

A comprehensive web-based application for managing student fee records using **Hibernate ORM** and **JSP**. The system allows college administrators to manage student fee records, process payments, and generate reports, while students can view their payment status and history.

## 🎯 Features

### Admin Features
- ✅ **Complete CRUD Operations** for fee records
- ✅ **Student Management** - Add, update, and view student records
- ✅ **Payment Processing** - Record payments with multiple payment modes
- ✅ **Auto-Calculate Due Amount** - Automatically updates due amount when payments are added
- ✅ **Fee Status Reports** - Generate comprehensive reports
- ✅ **Collection Summary** - View financial statistics and collection rates
- ✅ **Pending Dues Tracking** - Track unpaid and partially paid fees
- ✅ **Payment History** - View complete payment transaction history

### Student Features
- ✅ **Dashboard** - View overall fee status at a glance
- ✅ **Fee Records** - See all fee records with payment status
- ✅ **Payment History** - Detailed transaction history for each fee record
- ✅ **Real-time Updates** - Auto-calculated dues and status

### Enhancement: Auto-Calculate Due Feature
The system includes an **automatic due calculation** feature that:
- Dynamically updates the due amount whenever a new payment is added
- Automatically updates fee status (PAID, PARTIAL, UNPAID)
- Ensures accurate and real-time fee tracking
- Prevents overpayment by validating payment amounts

## 🏗️ Technology Stack

- **Backend**: Java (JDK 11+)
- **ORM Framework**: Hibernate 5.6.15
- **Web Framework**: JSP & Servlets
- **Database**: MySQL 8.0
- **Build Tool**: Maven
- **Server**: Apache Tomcat 9.0 or higher

## 📋 Prerequisites

Before running the application, ensure you have:

1. **JDK 11 or higher** installed
2. **Apache Maven** installed
3. **MySQL Server** (8.0 or higher) installed and running
4. **Apache Tomcat** (9.0 or higher) installed
5. **IDE** (Eclipse, IntelliJ IDEA, or VS Code with Java extensions)

## 🚀 Installation & Setup

### Step 1: Database Setup

1. Start MySQL Server
2. Run the initialization script:
   ```bash
   mysql -u root -p < database/init.sql
   ```
   Or manually execute the SQL script in MySQL Workbench/phpMyAdmin

3. Verify database creation:
   ```sql
   USE student_fee_db;
   SHOW TABLES;
   ```

### Step 2: Configure Database Connection

Edit `src/main/resources/hibernate.cfg.xml` and update the database credentials:

```xml
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password">your_password</property>
```

### Step 3: Build the Project

```bash
cd student
mvn clean install
```

### Step 4: Deploy to Tomcat

#### Option 1: Using Maven Tomcat Plugin
```bash
mvn tomcat7:deploy
```

#### Option 2: Manual Deployment
1. Copy the generated WAR file from `target/student-fee-management.war`
2. Paste it into Tomcat's `webapps` directory
3. Start Tomcat server

#### Option 3: Using IDE
- In Eclipse/IntelliJ: Right-click project → Run on Server → Select Tomcat

### Step 5: Access the Application

Open your browser and navigate to:
```
http://localhost:8080/student-fee-management/
```

## 👤 Default Login Credentials

### Admin Login
- **URL**: `http://localhost:8080/student-fee-management/admin/login.jsp`
- **Username**: `admin`
- **Password**: `admin123`

### Student Login
- **URL**: `http://localhost:8080/student-fee-management/student/login.jsp`
- **Email**: `rahul.sharma@student.edu`
- **Password**: `student123`

## 📁 Project Structure

```
student/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/college/
│   │   │       ├── entity/           # Entity classes (Student, FeeRecord, Payment, Admin)
│   │   │       ├── dao/              # Data Access Objects
│   │   │       ├── service/          # Business logic (FeeService, ReportService)
│   │   │       ├── servlet/          # Servlet controllers
│   │   │       └── util/             # Utility classes (HibernateUtil, PasswordUtil)
│   │   ├── resources/
│   │   │   └── hibernate.cfg.xml     # Hibernate configuration
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   └── web.xml           # Web application configuration
│   │       ├── admin/                # Admin JSP pages
│   │       ├── student/              # Student JSP pages
│   │       ├── css/                  # Stylesheets
│   │       └── index.jsp             # Landing page
├── database/
│   └── init.sql                      # Database initialization script
├── pom.xml                           # Maven configuration
└── README.md                         # This file
```

## 🔑 Key Components

### Entity Classes

1. **Student** - Represents student information
   - Fields: studentId, name, email, password, course, enrollmentNumber, yearOfStudy

2. **FeeRecord** - Represents fee records
   - Fields: feeRecordId, student, academicYear, semester, totalFees, amountPaid, dueAmount, status
   - Method: `calculateDueAmount()` - Auto-calculates due amount

3. **Payment** - Represents payment transactions
   - Fields: paymentId, feeRecord, amount, paymentDate, paymentMode, transactionId, receiptNumber

4. **Admin** - Represents admin users
   - Fields: adminId, username, password, fullName, email, role

### Service Layer

**FeeService** - Core business logic
- `addPayment()` - Adds payment and auto-calculates due amount
- `deletePayment()` - Removes payment and recalculates due
- `updateTotalFees()` - Updates fees and recalculates due
- `calculateTotalDues()` - Calculates total outstanding dues for a student
- `calculateTotalPaid()` - Calculates total amount paid by a student

**ReportService** - Report generation
- `generateFeeStatusReport()` - All fee records
- `generatePendingDuesReport()` - Pending dues only
- `calculateCollectionSummary()` - Financial statistics

### DAO Layer

- **StudentDAO** - CRUD operations for students
- **FeeRecordDAO** - CRUD operations for fee records
- **PaymentDAO** - CRUD operations for payments
- **AdminDAO** - CRUD operations for admin users

## 🔄 Auto-Calculate Due Feature Implementation

The enhancement feature is implemented in the `FeeService.addPayment()` method:

```java
public boolean addPayment(Long feeRecordId, BigDecimal amount, ...) {
    // Get fee record
    FeeRecord feeRecord = session.get(FeeRecord.class, feeRecordId);
    
    // Validate payment amount
    if (amount.compareTo(feeRecord.getDueAmount()) > 0) {
        throw new RuntimeException("Payment amount cannot exceed due amount");
    }
    
    // Create and save payment
    Payment payment = new Payment(...);
    session.save(payment);
    
    // AUTO-CALCULATE DUE AMOUNT
    BigDecimal newAmountPaid = feeRecord.getAmountPaid().add(amount);
    feeRecord.setAmountPaid(newAmountPaid);
    feeRecord.calculateDueAmount(); // Automatic calculation
    
    session.update(feeRecord);
}
```

The `FeeRecord.calculateDueAmount()` method:
```java
public void calculateDueAmount() {
    this.dueAmount = this.totalFees.subtract(this.amountPaid);
    updateStatus(); // Auto-updates status based on payment
}
```

## 📊 Database Schema

### Tables

1. **admins** - Admin user accounts
2. **students** - Student information
3. **fee_records** - Fee records for students
4. **payments** - Payment transactions

### Relationships

- `students` 1:N `fee_records` (One student has many fee records)
- `fee_records` 1:N `payments` (One fee record has many payments)

## 🎨 User Interface

The application features a clean, responsive design with:
- **Color-coded status badges** (PAID - Green, PARTIAL - Orange, UNPAID - Red)
- **Dashboard cards** with quick statistics
- **Data tables** with sorting and filtering
- **Forms** with validation
- **Responsive layout** for mobile devices

## 🧪 Testing the Application

### Test Scenario 1: Add a Payment
1. Login as Admin
2. Navigate to "Fee Records"
3. Click "Add Payment" on any pending record
4. Enter payment details
5. Submit - Due amount will be auto-calculated

### Test Scenario 2: View Student Dashboard
1. Login as Student
2. View fee status on dashboard
3. Click "View Details" to see payment history

### Test Scenario 3: Generate Reports
1. Login as Admin
2. Navigate to "Reports"
3. Select report type (Summary, Pending, etc.)
4. View and print reports

## 🛠️ Troubleshooting

### Issue: Database Connection Error
**Solution**: Verify MySQL is running and credentials in `hibernate.cfg.xml` are correct

### Issue: ClassNotFoundException
**Solution**: Run `mvn clean install` to download dependencies

### Issue: 404 Error
**Solution**: Check that the WAR file is deployed correctly in Tomcat's webapps folder

### Issue: Login not working
**Solution**: Ensure passwords are hashed correctly. Default passwords are pre-hashed in init.sql

## 🔒 Security Features

- **Password Hashing** - SHA-256 encryption for all passwords
- **Session Management** - Secure session handling
- **Input Validation** - Server-side validation for all forms
- **SQL Injection Prevention** - Parameterized queries via Hibernate
- **Access Control** - Role-based access (Admin vs Student)

## 📝 Future Enhancements

- Email notifications for payment confirmations
- PDF receipt generation
- Advanced search and filtering
- Multiple payment installment plans
- SMS notifications for due dates
- Role-based permissions (Super Admin, Accountant, etc.)
- Audit logs for all transactions

## 📄 License

This project is created for educational purposes as part of Set 7 assignment.

## 👥 Support

For issues or questions:
1. Check the troubleshooting section
2. Review the database initialization logs
3. Verify all prerequisites are met
4. Check Tomcat logs for detailed error messages

## 🎓 Assignment Details

**Set 7 - Part A**: Complete CRUD operations with Hibernate and JSP
**Set 7 - Part B**: Auto-calculate due amount feature for real-time fee tracking

---

**Developed with ❤️ using Hibernate ORM and JSP**
