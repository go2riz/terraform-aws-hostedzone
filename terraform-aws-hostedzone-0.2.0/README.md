# terraform-aws-hostedzone (fork upgrade for Terraform 1.x)

This module creates a **public** Amazon Route 53 hosted zone.

## Usage

```hcl
module "hostedzone" {
  source        = "git::https://github.com/<YOUR_ORG>/terraform-aws-hostedzone.git?ref=<TAG_OR_COMMIT>"
  route53_domain = "dev.example.com"

  # optional
  comment       = "dev hosted zone"
  force_destroy = false
  tags = {
    Environment = "dev"
  }
}
```

## Inputs

- `route53_domain` (string, required): Domain name for the hosted zone (no trailing dot).
- `comment` (string, optional): Hosted zone comment.
- `force_destroy` (bool, optional): Delete non-default record sets when destroying the zone.
- `tags` (map(string), optional): Tags to apply.

## Outputs

- `route53_zone_ns`: List of assigned name servers.
- `route53_domain`: Hosted zone domain name.
- `zone_id`: Hosted zone ID.
- `arn`: Hosted zone ARN.
