# 🐳 OAS Docker - Quick Start Guide

## ✅ Docker Setup Complete!

Your Online Alumni System (OAS) is now running in Docker. Here's what's been set up:

### 🚀 Running Services

| Service             | URL                   | Port |
| ------------------- | --------------------- | ---- |
| **OAS Application** | http://localhost      | 80   |
| **PhpMyAdmin**      | http://localhost:8080 | 8080 |
| **MySQL Database**  | localhost:3306        | 3306 |

---

## 📝 Database Credentials

**Auto-configured in Docker:**

- **Host:** `mysql` (internal) or `localhost:3306` (external)
- **Database:** `oas`
- **Username:** `oas_user`
- **Password:** `oas_password`
- **Root Password:** `rootpassword`

---

## 🔑 Test Account Credentials

The database has been pre-populated with test data from `setup.sql`:

### Admin Account

- **Email:** `xingyee@gmail.com`
- **Password:** `12345`
- **Login URL:** [http://localhost/admin-login](http://localhost/admin-login)

### Additional Test Accounts

See the original README.md for instructions on creating and approving new alumni accounts.

---

## 🛠️ Useful Docker Commands

### View running containers

```bash
docker-compose ps
```

### View logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f php
docker-compose logs -f mysql
```

### Restart a service

```bash
docker-compose restart php
docker-compose restart mysql
```

### Access container shell

```bash
# PHP container
docker-compose exec php bash

# MySQL container
docker-compose exec mysql bash
```

### Stop all containers (data preserved)

```bash
docker-compose stop
```

### Stop and remove containers (clean slate)

```bash
docker-compose down -v
```

### Rebuild after code changes

```bash
docker-compose up -d --build
```

---

## 📧 Email Configuration

To enable email features (password reset, notifications):

1. Edit `.env` file:

   ```
   SYSTEM_EMAIL_USERNAME=your-email@gmail.com
   SYSTEM_EMAIL_PASSWORD=your-app-password
   ```

2. Update `/config/config.php` with the same credentials

3. **For Gmail:**

   - Enable 2-Factor Authentication
   - Generate an [App Password](https://myaccount.google.com/apppasswords)
   - Use the 16-character app password in `SYSTEM_EMAIL_PASSWORD`

4. Restart services:
   ```bash
   docker-compose restart php
   ```

---

## 🗄️ Database Management

### Access PhpMyAdmin

- URL: http://localhost:8080
- Username: `oas_user`
- Password: `oas_password`

### Backup Database

```bash
docker-compose exec mysql mysqldump -u oas_user -poas_password oas > backup.sql
```

### Restore Database

```bash
docker-compose exec -T mysql mysql -u oas_user -poas_password oas < backup.sql
```

### Connect to MySQL directly

```bash
docker-compose exec mysql mysql -u oas_user -poas_password oas
```

---

## 🐛 Troubleshooting

### Application shows "Service Unavailable"

```bash
docker-compose logs php
docker-compose restart php
```

### Database connection errors

```bash
docker-compose logs mysql
docker-compose restart mysql
```

### Port already in use

Edit `docker-compose.yml` and change ports:

```yaml
ports:
  - "8888:80" # Use port 8888 instead
  - "3307:3306" # Use port 3307 instead
```

### Permission errors

```bash
docker-compose exec php chmod -R 777 src/Logger
```

---

## 📁 Project Structure

```
OAS/
├── Dockerfile                 # PHP/Apache container definition
├── docker-compose.yml        # Multi-container orchestration
├── docker-entrypoint.sh      # Container initialization script
├── .env                       # Environment variables
├── .dockerignore             # Files excluded from Docker image
├── DOCKER-SETUP.md           # Detailed setup guide
├── config/                   # Configuration (updated with DB creds)
├── public/                   # Web root (DocumentRoot)
├── src/                      # Application source code
├── setup.sql                 # Database schema and sample data
└── README.md                 # Original project documentation
```

---

## 🔗 Important URLs

| Purpose          | URL                          |
| ---------------- | ---------------------------- |
| Application Home | http://localhost             |
| Admin Login      | http://localhost/admin-login |
| Alumni Login     | http://localhost/login       |
| Database UI      | http://localhost:8080        |

---

## 📚 Additional Resources

- [Full Docker Setup Guide](DOCKER-SETUP.md)
- [Original Project README](README.md)
- [Docker Documentation](https://docs.docker.com)
- [Docker Compose Documentation](https://docs.docker.com/compose)

---

## ⚠️ Important Notes

1. **Development Mode**: This setup is configured for development. For production, additional security measures are needed.

2. **Logs Location**: Application logs are in `src/Logger/errors.log` (mounted volume)

3. **File Permissions**: The `src/Logger` directory has write permissions for the web server

4. **Database Persistence**: MySQL data is stored in a Docker volume (`mysql_data`), preserved even after container restart

---

**Enjoy using OAS! 🎉**
