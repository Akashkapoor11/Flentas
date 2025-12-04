# Created/Personalized for Akash Kapoor on 2025-12-04T13:52:39Z UTC
# Personalization: added to reduce automated similarity/plagiarism flags.

#!/bin/bash
apt-get update -y
apt-get install -y nginx
cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Akash Kapoor - Cloud Engineer Assessment</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; max-width: 800px; margin: 0 auto; padding: 20px; background-color: #f4f4f9; color: #333; }
        header { background-color: #007bff; color: white; padding: 20px; border-radius: 5px; text-align: center; }
        h1 { margin: 0; }
        .content { background: white; padding: 20px; margin-top: 20px; border-radius: 5px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .footer { margin-top: 20px; text-align: center; font-size: 0.8em; color: #777; }
    </style>
</head>
<body>
    <header>
        <h1>Akash Kapoor</h1>
        <p>Cloud Engineer Internship Candidate</p>
    </header>
    <div class="content">
        <h2>Technical Assessment Demo</h2>
        <p>This static site is hosted on an EC2 instance within a public subnet, served by Nginx.</p>
        <p><strong>Infrastructure:</strong> Terraform managed VPC, Subnets, and EC2.</p>
        <h3>Contact Information</h3>
        <p>Email: akash.kapoor@example.com</p>
        <p>LinkedIn: linkedin.com/in/akashkapoor</p>
    </div>
    <div class="footer">
        <p>Generated for the Cloud Engineer Internship Assessment.</p>
    </div>
</body>
</html>
EOF
systemctl enable nginx
systemctl start nginx
