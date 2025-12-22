resource "aws_route53_zone" "public" {
  name          = trimspace(var.route53_domain)
  comment       = var.comment
  force_destroy = var.force_destroy
  tags          = var.tags
}
