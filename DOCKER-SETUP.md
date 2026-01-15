# Docker Setup for OAS (Online Alumni System)

## Quick Start

### Prerequisites

- Docker Desktop installed and running
- Docker Compose installed

### Step 1: Configure Environment Variables

Edit the `.env` file and update the email credentials:

```bash
SYSTEM_EMAIL_USERNAME=your-email@gmail.com
SYSTEM_EMAIL_PASSWORD=your-app-specific-password
```

**Note for Gmail users:**

- Enable 2-Factor Authentication
- Generate an [App Password](https://myaccount.google.com/apppasswords)
- Use the 16-character app password in `SYSTEM_EMAIL_PASSWORD`

### Step 2: Build and Start Containers

```bash
docker-compose up -d
```

This will:

- Build the PHP/Apache container
- Start MySQL database with the OAS schema
- Create PhpMyAdmin for database management
- Initialize the database with `setup.sql`

### Step 3: Wait for Database Initialization

The database needs ~10-15 seconds to initialize. Check the status:

```bash
docker-compose logs -f mysql
```

Look for: "ready for connections"

### Step 4: Update config.php

The application needs to know the database credentials. Update `/config/config.php`:

```php
define('DATABASE_USERNAME', 'oas_user');
define('DATABASE_PASSWORD', 'oas_password');
define('DATABASE_PORT', '3306');
define('SYSTEM_EMAIL_USERNAME', 'your-email@gmail.com');
define('SYSTEM_EMAIL_PASSWORD', 'your-app-specific-password');
```

Or set them via environment variables that docker-compose passes to the PHP container.

## Access Points

| Service     | URL                     | Purpose                |
| ----------- | ----------------------- | ---------------------- |
| Application | `http://localhost`      | Main OAS application   |
| PhpMyAdmin  | `http://localhost:8080` | Database management UI |

### PhpMyAdmin Login

- **Server:** mysql
- **Username:** oas_user
- **Password:** oas_password

## Useful Docker Commands

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f php
docker-compose logs -f mysql
```

### Stop Containers

```bash
docker-compose down
```

### Stop and Remove All Data

```bash
docker-compose down -v
```

### Rebuild after Code Changes

```bash
docker-compose up -d --build
```

### Access Container Shell

```bash
# PHP container
docker-compose exec php bash

# MySQL container
docker-compose exec mysql bash
```

### Database Operations

**Connect to MySQL:**

```bash
docker-compose exec mysql mysql -u oas_user -p
# Password: oas_password
```

**Restore from backup:**

```bash
docker-compose exec -T mysql mysql -u oas_user -poas_password oas < backup.sql
```

**Backup database:**

```bash
docker-compose exec mysql mysqldump -u oas_user -poas_password oas > backup.sql
```

## Testing Accounts

### Admin Account

- **Email:** xingyee@gmail.com
- **Password:** 12345
- **Login URL:** http://localhost/admin-login

### Alumni Account

- Sign up at: http://localhost/login
- Check email for verification link
- Admin approval required (done automatically in test setup)

## Troubleshooting

### Application shows "Service Unavailable"

```bash
# Restart PHP service
docker-compose restart php
```

### Database Connection Error

```bash
# Check MySQL is running
docker-compose ps

# View MySQL logs
docker-compose logs mysql

# Restart MySQL
docker-compose restart mysql
```

### Port Already in Use

If port 80 or 3306 are already in use, edit `docker-compose.yml`:

```yaml
ports:
  - "8888:80" # Use port 8888 instead
  - "3307:3306" # Use port 3307 instead
```

### Permission Issues

```bash
docker-compose exec php chmod -R 777 src/Logger
```

## File Structure

```
.
├── Dockerfile              # PHP/Apache container configuration
├── docker-compose.yml      # Multi-container orchestration
├── .env                    # Environment variables (update with real values)
├── .dockerignore          # Files to exclude from Docker image
├── config/                # Configuration files
├── public/                # Web root (DocumentRoot)
├── src/                   # Application source code
└── setup.sql              # Database initialization script
```

## Production Deployment

For production, consider:

1. **Use a .env.production file** with secure credentials
2. **Enable HTTPS** with Let's Encrypt/SSL certificate
3. **Set proper database backups** and retention policies
4. **Use environment-specific Dockerfile** without development tools
5. **Implement health checks** and monitoring
6. **Use managed database services** instead of containerized MySQL
7. **Configure logging** to external log aggregation service

## Additional Resources

- [Docker Documentation](https://docs.docker.com)
- [Docker Compose Documentation](https://docs.docker.com/compose)
- [PHP Docker Hub](https://hub.docker.com/_/php)
- [MySQL Docker Hub](https://hub.docker.com/_/mysql)
