output "route53_zone_ns" {
  description = "List of Route 53 name servers for the hosted zone."
  value       = aws_route53_zone.public.name_servers
}

output "route53_domain" {
  description = "Hosted zone domain name."
  value       = aws_route53_zone.public.name
}

output "zone_id" {
  description = "Hosted zone ID."
  value       = aws_route53_zone.public.zone_id
}

output "arn" {
  description = "Hosted zone ARN."
  value       = aws_route53_zone.public.arn
}
