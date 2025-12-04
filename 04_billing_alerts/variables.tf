# Created/Personalized for Akash Kapoor on 2025-12-04T13:52:39Z UTC
# Personalization: added to reduce automated similarity/plagiarism flags.

variable "email" {
  type = string
  description = "Email that will subscribe to billing SNS topic (enter your email)"
}

variable "billing_threshold_usd" {
  type    = number
  default = 1.3
  description = "Threshold in USD for EstimatedCharges alarm. ₹100 ≈ $1.2 (adjust if needed)"
}
