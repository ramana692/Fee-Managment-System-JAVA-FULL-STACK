# Student Fee Management System - Configuration Notes

## Database Configuration

### Default Settings (hibernate.cfg.xml)
- Database: student_fee_db
- Username: root
- Password: root
- URL: jdbc:mysql://localhost:3306/student_fee_db

### Production Settings
For production deployment, update the following:
1. Change database password
2. Set `hibernate.hbm2ddl.auto` to `validate` instead of `update`
3. Disable `hibernate.show_sql`
4. Enable connection pooling

## Security Configuration

### Password Hashing
- Algorithm: SHA-256
- All passwords are hashed before storage
- Default admin password hash: 240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9
- Default student password hash: 6ca13d52ca70c883e0f0bb101e425a89e8624de51db2d2392593af6a84118090

### Session Configuration
- Session timeout: 30 minutes (configured in web.xml)
- Session management: Thread-local

## Application URLs

### Development
- Base URL: http://localhost:8080/student-fee-management/
- Admin Login: /admin/login.jsp
- Student Login: /student/login.jsp

### Production
Update these in your deployment:
- Base URL: https://your-domain.com/fee-management/
- Enable HTTPS
- Configure SSL certificates

## Hibernate Configuration Options

### Performance Tuning
```xml
<!-- Connection Pool Size -->
<property name="hibernate.connection.pool_size">10</property>

<!-- Enable Second Level Cache -->
<property name="hibernate.cache.use_second_level_cache">true</property>
<property name="hibernate.cache.region.factory_class">
    org.hibernate.cache.ehcache.EhCacheRegionFactory
</property>

<!-- Batch Processing -->
<property name="hibernate.jdbc.batch_size">20</property>
<property name="hibernate.order_inserts">true</property>
<property name="hibernate.order_updates">true</property>
```

### Logging Configuration
```xml
<!-- SQL Logging -->
<property name="hibernate.show_sql">true</property>
<property name="hibernate.format_sql">true</property>

<!-- Use logging framework -->
<property name="hibernate.use_sql_comments">true</property>
```

## Database Backup

### MySQL Backup Command
```bash
# Full backup
mysqldump -u root -p student_fee_db > backup_$(date +%Y%m%d).sql

# Backup specific tables
mysqldump -u root -p student_fee_db students fee_records payments admins > backup.sql

# Restore
mysql -u root -p student_fee_db < backup.sql
```

## Email Configuration (Future Enhancement)

For email notifications, add these properties:
```properties
mail.smtp.host=smtp.gmail.com
mail.smtp.port=587
mail.smtp.auth=true
mail.smtp.starttls.enable=true
mail.username=your-email@gmail.com
mail.password=your-app-password
```

## File Upload Configuration (Future Enhancement)

For document uploads:
```properties
upload.directory=/var/www/uploads
upload.max.file.size=5MB
upload.allowed.extensions=pdf,jpg,png
```

## Report Configuration

### Report Generation Settings
- Default page size: A4
- Date format: dd-MMM-yyyy
- Currency symbol: ₹
- Decimal precision: 2

## System Roles

### Admin Roles
1. SUPER_ADMIN - Full system access
2. ADMIN - Standard admin operations
3. ACCOUNTANT - Fee and payment management only

### Student Role
- VIEW - Can only view their own records
- No modification permissions

## Deployment Checklist

- [ ] Update database credentials
- [ ] Change default passwords
- [ ] Set hibernate.hbm2ddl.auto to validate
- [ ] Disable SQL logging in production
- [ ] Configure proper connection pooling
- [ ] Set up database backups
- [ ] Enable HTTPS
- [ ] Configure email settings
- [ ] Set up error pages
- [ ] Configure logging
- [ ] Test all CRUD operations
- [ ] Test auto-calculate feature
- [ ] Verify report generation
- [ ] Load test the application

## Monitoring

### Database Monitoring
```sql
-- Check table sizes
SELECT 
    table_name AS 'Table',
    ROUND(((data_length + index_length) / 1024 / 1024), 2) AS 'Size (MB)'
FROM information_schema.TABLES
WHERE table_schema = 'student_fee_db'
ORDER BY (data_length + index_length) DESC;

-- Check connection count
SHOW STATUS WHERE variable_name = 'Threads_connected';
```

### Application Monitoring
- Monitor heap memory usage
- Track session count
- Monitor database connection pool
- Track response times

## Troubleshooting

### Common Issues

1. **OutOfMemoryError**
   - Increase JVM heap size: -Xmx512m
   - Check for memory leaks

2. **Too many connections**
   - Increase MySQL max_connections
   - Optimize connection pool settings

3. **Slow queries**
   - Add database indexes
   - Optimize HQL queries
   - Enable query cache

4. **Session timeout**
   - Increase session timeout in web.xml
   - Implement session activity tracking

## Performance Benchmarks

Expected performance (on standard hardware):
- Login response: < 500ms
- Fee record list: < 1s for 1000 records
- Payment processing: < 300ms
- Report generation: < 2s for 500 records

## Version History

- v1.0 - Initial release with CRUD operations
- v1.1 - Added auto-calculate due feature
- v1.2 - Enhanced reports and UI improvements

## Support

For technical support:
- Check logs in tomcat/logs/
- Review Hibernate logs
- Verify database connectivity
- Check web.xml configuration
