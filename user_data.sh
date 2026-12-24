#!/bin/bash
dnf install -y httpd php php-mysqli

# ALB 상태 확인용 페이지
echo OK > /var/www/html/health.html

# 이 EC2가 있는 가용 영역
TOKEN=$(curl -s -X PUT http://169.254.169.254/latest/api/token -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/placement/availability-zone > /var/www/az.txt

# DB 접속 정보 (웹에서 볼 수 없는 위치에 저장)
cat > /var/www/db.php << 'EOF'
<?php
const DB_WRITER = '${db_writer}';
const DB_READER = '${db_reader}';
const DB_NAME   = '${db_name}';
const DB_USER   = '${db_user}';
const DB_PASS   = '${db_pass}';
EOF
chown root:apache /var/www/db.php
chmod 640 /var/www/db.php

# 웹 페이지: 방문 기록을 DB에 저장하고 횟수를 표시
cat > /var/www/html/index.php << 'EOF'
<?php
require '/var/www/db.php';
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
$host = gethostname();
$az   = trim(file_get_contents('/var/www/az.txt'));
echo "<meta charset='utf-8'><h1>3 Tier Web-DB</h1>";
echo "<p>WEB: $host ($az)</p>";
try {
    $w = mysqli_init();
    $w->options(MYSQLI_OPT_CONNECT_TIMEOUT, 5);
    $w->real_connect(DB_WRITER, DB_USER, DB_PASS, DB_NAME);
    $w->query('CREATE TABLE IF NOT EXISTS visits (id INT AUTO_INCREMENT PRIMARY KEY, host VARCHAR(100), at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)');
    $s = $w->prepare('INSERT INTO visits (host) VALUES (?)');
    $s->bind_param('s', $host);
    $s->execute();
    $count  = $w->query('SELECT COUNT(*) FROM visits')->fetch_row()[0];
    $writer = $w->query('SELECT @@aurora_server_id')->fetch_row()[0];

    $r = mysqli_init();
    $r->options(MYSQLI_OPT_CONNECT_TIMEOUT, 5);
    $r->real_connect(DB_READER, DB_USER, DB_PASS, DB_NAME);
    $reader = $r->query('SELECT @@aurora_server_id')->fetch_row()[0];

    echo "<p>DB 쓰기: $writer</p><p>DB 읽기: $reader</p><p>방문 횟수: $count</p>";
} catch (Throwable $e) {
    error_log($e->getMessage());
    echo '<p>DB 연결 실패: DB가 아직 준비 중일 수 있습니다.</p>';
}
EOF

systemctl enable --now php-fpm httpd
