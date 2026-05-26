# Quick Setup Guide - Student Fee Management System

## ⚡ Quick Start (5 Minutes)

### Step 1: Database Setup (2 minutes)
```bash
# Start MySQL
mysql -u root -p

# Create database and import data
mysql -u root -p < database/init.sql
```

### Step 2: Configure (1 minute)
Edit `src/main/resources/hibernate.cfg.xml`:
```xml
<!-- Update these lines with your MySQL credentials -->
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password">your_password_here</property>
```

### Step 3: Build (1 minute)
```bash
cd student
mvn clean package
```

### Step 4: Deploy & Run (1 minute)

**Option A - Using Tomcat:**
```bash
# Copy WAR to Tomcat
cp target/student-fee-management.war /path/to/tomcat/webapps/

# Start Tomcat
cd /path/to/tomcat/bin
./startup.sh  # Linux/Mac
startup.bat   # Windows
```

**Option B - Using Maven Plugin:**
```bash
mvn tomcat7:run
```

### Step 5: Access Application
```
http://localhost:8080/student-fee-management/
```

---

## 🔐 Test Credentials

### Admin Access
- Username: `admin`
- Password: `admin123`
- URL: http://localhost:8080/student-fee-management/admin/login.jsp

### Student Access
- Email: `rahul.sharma@student.edu`
- Password: `student123`
- URL: http://localhost:8080/student-fee-management/student/login.jsp

---

## ✅ Testing the Auto-Calculate Feature

### Test Case 1: Add Payment
1. Login as Admin
2. Go to "Fee Records"
3. Find a record with status "PARTIAL" or "UNPAID"
4. Click "Add Payment"
5. Enter amount: 5000
6. Submit
7. ✅ **Verify**: Due amount automatically updated!

### Test Case 2: Multiple Payments
1. Add another payment to the same record
2. ✅ **Verify**: 
   - Due amount recalculated
   - Status changes when fully paid
   - Payment history shows all transactions

---

## 📊 Sample Data Included

The database comes pre-loaded with:
- ✅ 2 Admin users
- ✅ 5 Students
- ✅ 10 Fee records
- ✅ 9 Payment transactions

---

## 🐛 Common Issues & Fixes

### Issue: Can't connect to database
```bash
# Check MySQL is running
sudo systemctl status mysql  # Linux
net start mysql              # Windows

# Test connection
mysql -u root -p
```

### Issue: Port 8080 already in use
```bash
# Change Tomcat port in server.xml
# Or kill the process
netstat -ano | findstr :8080  # Windows
lsof -i :8080                 # Linux/Mac
```

### Issue: Maven build fails
```bash
# Clear Maven cache and rebuild
mvn clean
rm -rf ~/.m2/repository
mvn clean install -U
```

---

## 🎯 Key Features to Test

1. ✅ **CRUD Operations**
   - Add new student
   - Create fee record
   - Update student info
   - Delete incorrect entries

2. ✅ **Auto-Calculate Due** (Enhancement B)
   - Add payment → Due auto-updates
   - Multiple payments → Cumulative calculation
   - Status changes automatically

3. ✅ **Reports**
   - Fee Status Report (All records)
   - Pending Dues Report
   - Collection Summary

4. ✅ **Student Portal**
   - View all fee records
   - Check payment history
   - See real-time dues

---

## 📱 System Requirements

| Component | Minimum | Recommended |
|-----------|---------|-------------|
| JDK | 11 | 11 or higher |
| Maven | 3.6+ | Latest |
| MySQL | 8.0 | 8.0+ |
| Tomcat | 9.0 | 9.0+ |
| RAM | 2GB | 4GB |
| Disk | 500MB | 1GB |

---

## 🚀 Production Deployment Tips

1. **Security**
   - Change default passwords
   - Use environment variables for DB credentials
   - Enable HTTPS

2. **Performance**
   - Enable Hibernate second-level cache
   - Configure connection pooling (C3P0/HikariCP)
   - Optimize database indexes

3. **Monitoring**
   - Enable application logs
   - Set up database backups
   - Monitor memory usage

---

## 📞 Need Help?

1. Check `README.md` for detailed documentation
2. Review Tomcat logs: `tomcat/logs/catalina.out`
3. Check application logs
4. Verify database connection

---

## 🎓 Learning Resources

- **Hibernate**: https://hibernate.org/orm/documentation/
- **JSP**: https://docs.oracle.com/javaee/5/tutorial/doc/bnagx.html
- **Maven**: https://maven.apache.org/guides/
- **MySQL**: https://dev.mysql.com/doc/

---

**Happy Coding! 🎉**
