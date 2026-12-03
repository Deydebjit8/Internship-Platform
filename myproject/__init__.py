# Use PyMySQL as the MySQL DB-API driver (pure Python; no compiler needed).
import pymysql

# Django checks the mysqlclient version; PyMySQL reports its own (1.x) version.
pymysql.version_info = (2, 2, 1, 'final', 0)
pymysql.install_as_MySQLdb()
