
FROM mysql:8.0.21

# Healthcheck để kiểm tra MySQL đã sẵn sàng chưa
HEALTHCHECK --interval=10s --timeout=3s --retries=5 CMD \
  mysqladmin ping -h localhost -u root -p$MYSQL_ROOT_PASSWORD || exit 1
