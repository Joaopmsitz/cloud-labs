#!/bin/bash

# AWS SimuLearn - Lab 02
# Cloud First Steps
# EC2 User Data - Instance Metadata Web Page

yum update -y
yum install -y httpd
yum install -y git

# Retrieve IMDSv2 session token
TOKEN=$(curl -fsS -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

# Retrieve EC2 instance metadata
META_INST_ID=$(curl -fsS \
  "http://169.254.169.254/latest/meta-data/instance-id" \
  -H "X-aws-ec2-metadata-token: $TOKEN")

META_INST_TYPE=$(curl -fsS \
  "http://169.254.169.254/latest/meta-data/instance-type" \
  -H "X-aws-ec2-metadata-token: $TOKEN")

META_INST_AZ=$(curl -fsS \
  "http://169.254.169.254/latest/meta-data/placement/availability-zone" \
  -H "X-aws-ec2-metadata-token: $TOKEN")

# Generate dynamic HTML page
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Amazon EC2 Status</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            color: #324e63;
            text-align: center;
            padding: 50px 20px;
        }
        .card {
            background: white;
            max-width: 500px;
            margin: auto;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.12);
        }
        h1 { color: #6944ff; }
        .value {
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>Your EC2 Instance is running!</h1>
        <p>Instance Id</p>
        <div class="value">${META_INST_ID}</div>
        <p>Instance Type</p>
        <div class="value">${META_INST_TYPE}</div>
        <p>Availability Zone</p>
        <div class="value">${META_INST_AZ}</div>
    </div>
</body>
</html>
EOF

# Start Apache
service httpd start