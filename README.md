# ☁️ Terraform AWS Infrastructure Project

## 📌 Project Overview

This project demonstrates how to provision *cloud infrastructure on AWS using Terraform (Infrastructure as Code)*.

The objective is to automate the creation of a complete cloud environment including networking and compute resources.

Infrastructure is created automatically using Terraform configuration files instead of manual setup in the AWS console.

---

# 🏗️ Architecture

The infrastructure created by this project includes:

Internet → Internet Gateway → VPC → Subnet → EC2 Instance

Components provisioned:

* VPC  
* Public Subnet  
* Internet Gateway  
* Route Table  
* Security Group  
* EC2 Instance

This architecture simulates a *basic production-ready AWS environment*.

---

# 🛠️ Technologies Used

| Technology | Purpose |
|------------|--------|
| Terraform | Infrastructure as Code |
| AWS EC2 | Compute Instance |
| AWS VPC | Network Infrastructure |
| Git | Version Control |
| GitHub | Code Repository |
| Linux | Server Environment |

---

# 📂 Project Structure


terraform-aws-infrastructure
│
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── .gitignore
└── README.md


---

# ⚙️ Infrastructure Provisioning

## 1️⃣ Initialize Terraform

bash
terraform init


This command downloads the AWS provider and initializes Terraform.

---

## 2️⃣ Validate Configuration

bash
terraform validate


Ensures Terraform files are correctly configured.

---

## 3️⃣ Plan Infrastructure

bash
terraform plan


Shows which resources Terraform will create.

---

## 4️⃣ Apply Infrastructure

bash
terraform apply


Terraform creates the AWS resources automatically.

---

# 💻 Resources Created

The Terraform configuration provisions:

| Resource | Description |
|--------|-------------|
| VPC | Virtual private cloud network |
| Subnet | Public subnet |
| Internet Gateway | Internet access |
| Security Group | Firewall rules |
| EC2 Instance | Linux server |

---

# 🔒 Security Configuration

The Security Group allows:

* SSH access (port 22)  
* HTTP access (port 80)

This simulates a common configuration used in cloud deployments.

---

# 📊 DevOps Concepts Demonstrated

This project demonstrates key DevOps practices:

* Infrastructure as Code  
* Cloud automation  
* Terraform provisioning  
* AWS infrastructure design  
* Version-controlled infrastructure

---

# 📚 Future Improvements

Possible improvements to this project:

* Use *Terraform modules*  
* Implement *remote state (S3 + DynamoDB)*  
* Deploy application automatically  
* Integrate with *CI/CD pipelines*

---

# 👩‍💻 Author

Rayane Santana  

DevOps Engineer in training 🚀

GitHub:  
https://github.com/SantRhay

LinkedIn:  https://www.linkedin.com/in/rayane-santana-dev/

---

# ⭐ If you like this project

Give the repository a *star* and follow for more DevOps projects.
