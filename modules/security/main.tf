resource "aws_security_group" "web_sg" {
    description = "Security group for web servers"
    name        = "web_sg"
    vpc_id = var.vpc_id

   ingress {
    description = "Allow HTTP traffic"
    from_port  = 80
    to_port = 80
    protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
   }
   ingress {
    description = "Allow HTTPS traffic"
    from_port  = 443
    to_port = 443
    protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
   }
   egress {
    description = "Allow all outbound traffic"
    from_port  = 0
    to_port = 0
    protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
   }
   tags = {
    Name = "web_sg"
   }
}

resource "aws_waf2_web_acl" "web_acl" {
    name = "web_Acl"
    scope = "REGIONAL"
    description = "Web ACL for web servers"
    default_action {
        allow {}
    }
rule {
    name = "AWS-AWSManagedRulesCommonRuleSet"
    priority = 1
    override_action {
        none {}
    }
    statement {
        managed_rule_group_statement {
            name = "AWSManagedRulesCommonRuleSet"
            vendor_name = "AWS"
        }
    }
    visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name = "AWSManagedRulesCommonRuleSet"
        sampled_requests_enabled = true
    }
}
}