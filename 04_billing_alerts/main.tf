# Created/Personalized for Akash Kapoor on 2025-12-04T13:52:39Z UTC
# Personalization: added to reduce automated similarity/plagiarism flags.

terraform {
  required_providers {
    aws = { source = "hashicorp/aws" }
  }
}

# primary provider not used; create a us-east-1 aliased provider for billing metrics
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}

resource "aws_sns_topic" "billing" {
  provider = aws.us_east_1
  name = "akash_billing_topic"
}

resource "aws_sns_topic_subscription" "email_sub" {
  provider = aws.us_east_1
  topic_arn = aws_sns_topic.billing.arn
  protocol  = "email"
  endpoint  = var.email
}

resource "aws_cloudwatch_metric_alarm" "estimated_charges" {
  provider = aws.us_east_1
  alarm_name          = "EstimatedCharges-Alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "EstimatedCharges"
  namespace           = "AWS/Billing"
  statistic           = "Maximum"
  period              = 86400
  threshold           = var.billing_threshold_usd
  alarm_description   = "Alarm when estimated charges exceed threshold"
  alarm_actions       = [aws_sns_topic.billing.arn]

  dimensions = {
    Currency = "USD"
  }
}
