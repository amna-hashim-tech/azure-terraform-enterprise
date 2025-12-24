#!/bin/bash

# Update system packages
apt-get update -y

# Install nginx
apt-get install -y nginx

# Create a simple HTML page
cat > /var/www/html/index.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>Azure Infrastructure Demo</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: #f5f5f5;
        }
        .container {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .header {
            color: #0078d4;
            text-align: center;
        }
        .info {
            background-color: #e7f3ff;
            padding: 20px;
            border-radius: 5px;
            margin: 20px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1 class="header">Azure Enterprise Infrastructure</h1>
        <h2>Server: ${server_name}</h2>
        <div class="info">
            <h3>Infrastructure Details:</h3>
            <ul>
                <li>Multi-environment Terraform deployment</li>
                <li>Load balanced web servers</li>
                <li>Network security groups</li>
                <li>Azure SQL Database backend</li>
                <li>Monitoring and logging enabled</li>
            </ul>
        </div>
        <p><strong>Deployment Date:</strong> $(date)</p>
        <p><strong>Server Hostname:</strong> $(hostname)</p>
    </div>
</body>
</html>
EOF

# Start and enable nginx
systemctl start nginx
systemctl enable nginx

# Configure nginx to start on boot
systemctl restart nginx