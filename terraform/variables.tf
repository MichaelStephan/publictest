variable "alb_security_groups" {
  description = "Security groups for the ALB"
  type        = list(string)
}

variable "public_subnets" {
  description = "Public subnets for the ALB"
  type        = list(string)
}
