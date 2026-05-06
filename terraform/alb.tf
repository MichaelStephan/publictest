resource "aws_lb" "travelbooker" {
  name               = "travelbooker-prod-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = var.alb_security_groups
  subnets            = var.public_subnets

  access_logs {
    bucket  = aws_s3_bucket.alb_logs.id
    prefix  = "travelbooker-prod"
    enabled = true
  }

  tags = {
    Environment = "prod"
    Service     = "travelbooker"
  }
}

resource "aws_s3_bucket" "alb_logs" {
  bucket = "travelbooker-prod-alb-logs"

  tags = {
    Environment = "prod"
    Service     = "travelbooker"
  }
}

resource "aws_s3_bucket_policy" "alb_logs" {
  bucket = aws_s3_bucket.alb_logs.id
  policy = data.aws_iam_policy_document.alb_logs.json
}

data "aws_elb_service_account" "main" {}

data "aws_iam_policy_document" "alb_logs" {
  statement {
    effect = "Allow"
    principals {
      type        = "AWS"
      identifiers = [data.aws_elb_service_account.main.arn]
    }
    actions   = ["s3:PutObject"]
    resources = ["${aws_s3_bucket.alb_logs.arn}/travelbooker-prod/*"]
  }
}
