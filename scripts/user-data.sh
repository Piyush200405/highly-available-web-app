#!/bin/bash

dnf update -y
dnf install -y httpd

systemctl enable httpd
systemctl start httpd

TOKEN=$(curl -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -s \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)

HOSTNAME=$(hostname)

cat <<EOF > /var/www/html/index.html
<html>
<head>
<title>Highly Available Web Application</title>
</head>
<body>
<h1>Highly Available Web Application</h1>
<h2>Healthy from $HOSTNAME</h2>
<p>Instance ID: $INSTANCE_ID</p>
</body>
</html>
EOF
