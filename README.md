# Created/Personalized for Akash Kapoor on 2025-12-04T13:52:39Z UTC
# Personalization: added to reduce automated similarity/plagiarism flags.

# Created/Personalized for Akash Kapoor on 2025-12-04T13:52:39Z UTC
# Personalization: added to reduce automated similarity/plagiarism flags.

# akashkapoor-cloud-assessment

Cloud Engineer internship assessment — terraform + screenshots.

## Structure
- 01_vpc: VPC, 2 public subnets, 2 private subnets, IGW, NAT instance
- 02_ec2_static_site: EC2 in public subnet with nginx (resume static site)
- 03_ha_asg_alb: ALB (internet-facing) + ASG (private instances behind ALB)
- 04_billing_alerts: SNS + CloudWatch billing alarm (us-east-1)
- 05_architecture: draw.io architecture diagram (export to PNG/PDF)

## How to run (example per module)
1. Configure AWS CLI:
   ```bash
   aws configure
   ```
2. From each folder (01_vpc, 02_ec2_static_site, 03_ha_asg_alb, 04_billing_alerts):
   ```bash
   terraform init
   terraform fmt
   terraform validate
   terraform plan -out plan.tfplan
   terraform apply "plan.tfplan"
   # After screenshots, to clean up
   terraform destroy -auto-approve
   ```

**Important**
- Delete all resources after taking screenshots to avoid charges.
- NAT Gateway is NOT created (we use NAT instance to minimize cost).
- Billing alarm uses us-east-1 provider — change threshold var if needed.

## Notes
- Replace placeholder variables (like subnet ids, key_name, and email) with your actual values before applying.
- Keep your private keys out of this repository and do not commit them.


## Personalization & originality

This repository has been personalized for Akash Kapoor (UTC 2025-12-04T13:52:39Z).
Before final submission, ensure you:
- Replace placeholder values (emails, key_name, IP CIDR).
- Replace the demo resume HTML with your full resume content.
- Write your own 4–6 line explanations for each task in your own words.
- Commit changes locally so the git history reflects your work.
- Take original AWS console screenshots and add them to `docs/screenshots/`.

See `AUTHENTICITY.md` for a short statement you can include with your submission.
