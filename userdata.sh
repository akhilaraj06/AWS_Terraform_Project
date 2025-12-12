#!/bin/bash
apt update
apt install -y apache2 awscli

# Get the instance ID
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

# Create the HTML file with the instance ID
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>Akhila Portfolio</title>
  <style>
    @keyframes colorChange {
      0% { color: red; }
      50% { color: green; }
      100% { color: blue; }
    }
    h1 { animation: colorChange 2s infinite; }
  </style>
</head>
<body>
  <h1>Akhila Portfolio Server</h1>
  <h2>Instance ID: <span style="color:green">${INSTANCE_ID}</span></h2>
  <p>Welcome to Akhila's Portfolio</p>
</body>
</html>
EOF

# Start Apache and enable on boot
systemctl start apache2
systemctl enable apache2
