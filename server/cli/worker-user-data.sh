 #!/bin/bash

# Enable logging
exec > >(tee /var/log/user-data.log|logger -t user-data -s 2>/dev/console) 2>&1
echo "Starting user data script execution..."

function install_ssm_agent() {
  echo "Installing SSM Agent..."
  
  # Update package manager
  apt-get update -y
  
  # Create temporary directory
  if [ ! -d "/tmp/ssm" ]; then
    mkdir -p /tmp/ssm
  fi

  cd /tmp/ssm 
  
  # Download SSM Agent for Debian/Ubuntu
  if [ ! -f "amazon-ssm-agent.deb" ]; then
    echo "Downloading SSM Agent..."
    wget https://s3.us-east-1.amazonaws.com/amazon-ssm-us-east-1/latest/debian_amd64/amazon-ssm-agent.deb
    
    if [ $? -ne 0 ]; then
      echo "Failed to download SSM Agent, trying alternative method..."
      # Alternative: use snap (most reliable for modern Ubuntu/Debian)
      snap install amazon-ssm-agent --classic
      if [ $? -eq 0 ]; then
        echo "SSM Agent installed via snap successfully"
        return 0
      fi
    fi
  fi
  
  # Install the deb package
  if [ -f "amazon-ssm-agent.deb" ]; then
    echo "Installing SSM Agent from deb package..."
    dpkg -i amazon-ssm-agent.deb
    
    if [ $? -ne 0 ]; then
      echo "Failed to install SSM Agent deb package, fixing dependencies..."
      apt-get install -f -y
      dpkg -i amazon-ssm-agent.deb
    fi
  fi
  
  # Start and enable SSM Agent service
  echo "Starting SSM Agent service..."
  systemctl start amazon-ssm-agent
  systemctl enable amazon-ssm-agent
  
  # Wait a moment and check service status
  sleep 5
  systemctl status amazon-ssm-agent
  
  if systemctl is-active --quiet amazon-ssm-agent; then
    echo "SSM Agent is running successfully"
  else
    echo "SSM Agent failed to start, checking logs..."
    journalctl -u amazon-ssm-agent -n 20
  fi
}

install_ssm_agent
echo "User data script execution completed."