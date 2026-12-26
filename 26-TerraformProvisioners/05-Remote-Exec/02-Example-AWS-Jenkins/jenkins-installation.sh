
#!/bin/bash

set -e

echo "======================================"
echo "       Jenkins LTS Installation"
echo "======================================"

# Step 1: Update Ubuntu
echo "[1/7] Updating Ubuntu packages..."
sudo apt update -y
sudo apt upgrade -y

# Step 2: Install Java 21
echo "[2/7] Installing Java 21..."
sudo apt install -y fontconfig openjdk-21-jre curl

# Step 3: Verify Java
echo "[3/7] Verifying Java installation..."
java -version

# Step 4: Add Jenkins GPG key
echo "[4/7] Adding Jenkins repository key..."
sudo mkdir -p /etc/apt/keyrings

sudo curl -fsSL \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key \
  -o /etc/apt/keyrings/jenkins-keyring.asc

# Step 5: Add Jenkins LTS repository
echo "[5/7] Adding Jenkins LTS repository..."

echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" | \
sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# Step 6: Install Jenkins
echo "[6/7] Installing Jenkins..."
sudo apt update -y
sudo apt install -y jenkins

# Step 7: Enable and start Jenkins
echo "[7/7] Starting Jenkins service..."
sudo systemctl enable jenkins
sudo systemctl restart jenkins

# Display Jenkins status
echo ""
echo "======================================"
echo "       Jenkins Installation Status"
echo "======================================"

sudo systemctl --no-pager status jenkins

# Display initial admin password
echo ""
echo "======================================"
echo "       Jenkins Initial Password"
echo "======================================"

sudo cat /var/lib/jenkins/secrets/initialAdminPassword

echo ""
echo "======================================"
echo "Jenkins installation completed!"
echo "Access Jenkins at: http://SERVER-IP:8080"
echo "======================================"
