output "arn" {
  description = "The ARN of the hosted zone."
  value       = aws_route53_zone.default[0].arn
}

output "zone_id" {
  description = "The Hosted Zone ID."
  value       = aws_route53_zone.default[0].zone_id
}

output "name_servers" {
  description = "A list of name servers in associated (or default) delegation set."
  value       = aws_route53_zone.default[0].name_servers
}

output "primary_name_server" {
  description = "The Route 53 name server that created the SOA record."
  value       = aws_route53_zone.default[0].primary_name_server
}
