variable "route53_domain" {
  type        = string
  description = "Domain name for the public Route 53 hosted zone (e.g., example.com)."

  validation {
    condition     = length(trimspace(var.route53_domain)) > 0 && !can(regex("\\.$", trimspace(var.route53_domain)))
    error_message = "route53_domain must be a non-empty domain name without a trailing dot (e.g., example.com)."
  }
}

variable "comment" {
  type        = string
  description = "Optional comment for the hosted zone."
  default     = null
}

variable "force_destroy" {
  type        = bool
  description = "Whether to delete all record sets (except default SOA/NS) when destroying the hosted zone."
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the hosted zone."
  default     = {}
}
