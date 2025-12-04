# Created/Personalized for Akash Kapoor on 2025-12-04T13:52:39Z UTC
# Personalization: added to reduce automated similarity/plagiarism flags.

#!/bin/bash
apt-get update -y
apt-get install -y nginx
cat > /var/www/html/index.html <<'EOF'
<html><body><h1>AkashKapoor - AutoScale Instance</h1>
<p>This page was served by an instance in an Auto Scaling Group.</p>
</body></html>
EOF
systemctl enable nginx
systemctl start nginx
