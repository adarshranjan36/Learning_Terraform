#!/bin/bash
apt update -y
apt install nginx -y
systemctl start nginx
systemctl enable nginx

echo <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>My First EC2 Website</title>
    <style>
        body {
            background-color: #1e293b;
            color: white;
            font-family: Arial;
            text-align: center;
            padding-top: 100px;
        }
        h1 {
            color: #38bdf8;
        }
    </style>
</head>
<body>
    <h1>Welcome to My Website!</h1>
    <h2>Successfully Deployed on AWS EC2</h2>
    <p>This webpage is running using Nginx and Terraform User Data.</p>
</body>
</html>
EOF

systemctl restart nginx