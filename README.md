# Terraform + Ansible EC2 Nginx Deployment

This repository demonstrates how to provision and configure multiple **AWS EC2 instances** using **Terraform** and **Ansible**. It automates the creation of **3 EC2 instances** and installs **Nginx** on them using Ansible.  

This setup is ideal for learning **Infrastructure as Code (IaC)** and automating server configuration.

---

## Overview

- **Terraform**: Used for infrastructure provisioning. Creates EC2 instances and security groups.
- **Ansible**: Used for configuration management. Installs Nginx on the created instances.
- **Goal**: 3 web servers running Nginx, ready to serve content, all deployed in an automated, repeatable way.

**Key Concepts Covered:**
1. Infrastructure as Code (IaC)
2. Automated provisioning with Terraform
3. Configuration management with Ansible
4. Integration of Terraform and Ansible

---

## Prerequisites

Make sure you have the following installed:

- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/intro_installation.html)
- [AWS CLI](https://aws.amazon.com/cli/) configured with your credentials
- SSH key pair for connecting to EC2 instances
- Git

---

### 1. Clone the repository
```bash
git clone https://github.com/sam-osung/Automated-EC2-Nginx-Deployment-with-Terraform-Ansible.git
```

### 2. Provision EC2 Instances with Terraform
Navigate to the Terraform directory:
```bash
cd 00-TERRAFORM
```

Initialize Terraform:
```bash
terraform init
```

Preview the infrastructure:
```bash
terraform plan
```

Apply the configuration to create EC2 instances:
```bash
terraform apply
```
Type `yes` when prompted.  

Terraform will output the public IPs of the EC2 instances.

---

### 3. Generate SSH Key on the Ansible Control Node (if you don’t have one)
```bash
ssh-keygen 
```
Press Enter to accept default paths.  
Add a passphrase if desired, or leave empty for no passphrase.

---

### 4. Set up SSH Access to EC2 Instances
Copy your public key to the EC2 instances:
```bash
ssh-copy-id -f -i ~/.ssh/<publickey> -o "IdentityFile=~/<EC2 instance Key.pem>" ubuntu@<INSTANCE-PUBLIC-IP>
```
Replace `<INSTANCE-PUBLIC-IP>` with the public IP from Terraform output.
Replace ` <EC2 instance Key.pem> ` with your ec2 instance key pair.
Replace ` <public key> ` with the .pub key from Ansible Conrol Node.
Repeat for all three instances.

---

### 5. Update Ansible Inventory
Navigate to the Ansible folder:
```bash
cd ../01-ANSIBLE
```

Edit `inventory.ini` with the public IPs from Terraform using the simplified format:
```
ubuntu@YOUR_EC2_IP_1
ubuntu@YOUR_EC2_IP_2
ubuntu@YOUR_EC2_IP_3
```

---

### 6. Test Connection with Ansible Ping
Before running the playbook, verify connectivity:
```bash
ansible -i inventory.ini -m ping all
```
You should see `pong` responses from all three instances.

---

### 7. Run the Ansible Playbook
```bash
ansible-playbook -i inventory.ini main.yaml
```
Ansible will connect to each EC2 instance and install Nginx.  

After completion, Nginx should be running on all three servers.

---

### 8. Verify Nginx Installation
Open a browser and navigate to the public IPs of your EC2 instances. You should see the Nginx default page.

---

### 9. Clean Up
To destroy the EC2 instances and avoid AWS charges:
```bash
cd 00-TERRAFORM
terraform destroy
```
Type `yes` when prompted.

---

### Notes
- Ensure the AWS Security Group allows SSH (port 22) and HTTP (port 80).
- Assumes Ubuntu-based EC2 instances.
