# 🚀 Terraform AWS ALB + ASG Lab Documentation

## 📌 Objective

Build a **real-world style AWS infrastructure** using Terraform that simulates how production systems handle traffic:

* Create a custom **VPC**
* Use **public and private subnets**
* Deploy an **Application Load Balancer (ALB)**
* Route traffic via **Target Group**
* Run backend servers using **Auto Scaling Group (ASG)**

---

## 🧠 Core Architecture

```
Internet
   ↓
Application Load Balancer (Public Subnets)
   ↓
Target Group
   ↓
EC2 Instances (Private Subnets via ASG)
```

---

## 🧱 Components Explained

### 1. VPC (Virtual Private Cloud)

* Acts as a **private network** in AWS.
* All resources (ALB, EC2) live inside it.
* CIDR range defines IP space (e.g., `10.0.0.0/16`).

---

### 2. Subnets

| Type           | Purpose                              |
| -------------- | ------------------------------------ |
| Public Subnet  | Exposed to internet (ALB lives here) |
| Private Subnet | Internal only (EC2 lives here)       |

* Created across **multiple Availability Zones** for high availability.

---

### 3. Internet Gateway (IGW)

* Allows communication between VPC and the internet.
* Attached to VPC.
* Used by public subnets via route table.

---

### 4. Route Table

* Controls where traffic goes.
* Example:

  * `0.0.0.0/0 → IGW` → internet access

---

### 5. Security Groups

| Resource | Rule                          |
| -------- | ----------------------------- |
| ALB SG   | Allow HTTP (80) from internet |
| EC2 SG   | Allow HTTP only from ALB      |

👉 This ensures:

* Users → ALB ✅
* Direct access to EC2 ❌

---

### 6. Application Load Balancer (ALB)

* Entry point for users.
* Receives HTTP requests.
* Distributes traffic across backend servers.

---

### 7. Target Group

* Logical group of EC2 instances.
* ALB forwards traffic here.
* Performs **health checks**.

---

### 8. Listener

* Attached to ALB.
* Defines:

  ```
  Port 80 → forward to target group
  ```

---

### 9. Launch Template

* Blueprint for EC2 instances.
* Includes:

  * AMI
  * Instance type
  * User data (nginx install)

---

### 10. Auto Scaling Group (ASG)

* Maintains desired number of EC2 instances.
* Automatically:

  * Replaces failed instances
  * Scales based on demand

---

## 🔄 Traffic Flow (End-to-End)

1. User opens browser
2. Request hits **ALB**
3. ALB listener forwards request
4. Target group selects EC2 instance
5. EC2 processes request (nginx)
6. Response returns to user

---

## 🔐 Security Design

* ALB is **publicly accessible**
* EC2 instances are in **private subnet**
* EC2 only accepts traffic from ALB (not internet)

---

## 🧠 Terraform Concepts Learned

### 1. Provider

Defines AWS connection:

```hcl
provider "aws" {
  region = "us-east-1"
}
```

---

### 2. Modules

* Code is split into:

  ```
  modules/vpc
  modules/alb
  modules/asg
  ```

* Benefits:

  * Reusability
  * Clean structure
  * Separation of concerns

---

### 3. Variables

Used as **inputs to modules**:

```hcl
variable "vpc_id" {}
```

👉 Value passed from root module.

---

### 4. Outputs

Used to **export values from modules**:

```hcl
output "alb_sg_id" {
  value = aws_security_group.alb_sg.id
}
```

👉 Enables communication between modules.

---

### 5. Dependency Flow

```
VPC → Subnets → ALB → Target Group → ASG → EC2
```

Terraform automatically manages order.

---

### 6. Terraform Workflow

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

---

## ⚠️ Key Lessons

### 1. Modules are isolated

* Cannot access internal resources directly
* Must use **outputs**

---

### 2. Root module controls wiring

* Pass values between modules
* Acts as orchestrator

---

### 3. Infrastructure = System Design

* Not just code
* Must understand **traffic flow**

---

### 4. Cost Awareness

* Avoid expensive services (NAT, RDS)
* Always run:

  ```bash
  terraform destroy
  ```

---

## 🧠 Final Understanding

This lab represents a **simplified production system**:

* High availability (multi-AZ)
* Scalability (ASG)
* Security (private subnets)
* Load distribution (ALB)

---

## 🚀 Next Improvements (Future Work)

* Add HTTPS (TLS)
* Add NAT Gateway for private outbound
* Add CloudWatch monitoring
* Add CI/CD pipeline
* Use remote backend (S3 + DynamoDB)

---

## 🧠 Final Thought

This project is not about Terraform syntax.

It is about understanding:

```
How real-world systems handle traffic reliably
```

Terraform is just the tool to build it.

---
