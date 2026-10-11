data "cloudflare_email_security_domain" "email_security_domain_lookup" {
  for_each = var.email_security_domain_lookup

  account_id = each.value.account_id
  domain_id  = each.value.domain_id
  filter     = each.value.filter
}

