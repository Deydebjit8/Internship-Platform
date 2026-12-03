# XAMPP MySQL setup (Windows + VS Code)

> **Version requirement:** Django 6.1 needs MariaDB 10.11+ or MySQL 8.4+. XAMPP 8.2.12 and older bundle MariaDB 10.4.x, which Django rejects. Check your version first (phpMyAdmin home page, or `C:\xampp\mysql\bin\mysql.exe -u root -e "SELECT VERSION();"`). If it is older, upgrade MariaDB or use the default `DB_ENGINE=sqlite`.

1. Open **XAMPP Control Panel** and click **Start** beside **MySQL**. Apache is not required for Django.
2. Open http://localhost/phpmyadmin/ and create a database named `online_learning_platform` using collation `utf8mb4_unicode_ci`.
   - Alternatively, in phpMyAdmin → SQL, run: `CREATE DATABASE online_learning_platform CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;`
3. In the project root, open `.env` and set:

```env
DB_ENGINE=mysql
MYSQL_DATABASE=online_learning_platform
MYSQL_USER=root
MYSQL_PASSWORD=
MYSQL_HOST=127.0.0.1
MYSQL_PORT=3306
```

4. If you configured a password for the XAMPP `root` account, put it in `MYSQL_PASSWORD`. Do not publish or commit `.env`.
5. In VS Code terminal run:

```bat
.venv\Scripts\python.exe manage.py check
.venv\Scripts\python.exe manage.py migrate
.venv\Scripts\python.exe manage.py createsuperuser
.venv\Scripts\python.exe manage.py runserver
```

6. Visit http://127.0.0.1:8000/ and admin at http://127.0.0.1:8000/admin/.

## Troubleshooting
- **Can't connect / error 2003:** ensure MySQL is green/running in XAMPP and port 3306 matches `MYSQL_PORT`.
- **Access denied:** verify the MySQL username/password in `.env`.
- **Unknown database:** create `online_learning_platform` in phpMyAdmin first.
- **Port conflict:** check XAMPP MySQL's configured port and update `MYSQL_PORT`.
- The Python project uses Django's MySQL backend with PyMySQL; XAMPP Apache is not needed to serve Django.
