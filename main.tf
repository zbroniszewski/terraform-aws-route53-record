resource "aws_route53_record" "default" {
  count = module.this.enabled ? 1 : 0

  zone_id                          = var.zone_id
  name                             = var.name
  type                             = var.type
  records                          = var.records
  ttl                              = var.ttl
  multivalue_answer_routing_policy = var.multivalue_answer_routing_policy
  set_identifier                   = var.set_identifier
  health_check_id                  = var.health_check_id
  allow_overwrite                  = var.allow_overwrite

  dynamic "alias" {
    for_each = var.alias != null ? [var.alias] : []
    content {
      name                   = alias.name
      zone_id                = alias.zone_id
      evaluate_target_health = alias.evaluate_target_health
    }
  }

  dynamic "cidr_routing_policy" {
    for_each = var.cidr_routing_policy != null ? [var.cidr_routing_policy] : []
    content {
      collection_id = cidr_routing_policy.collection_id
      location_name = cidr_routing_policy.location_name
    }
  }

  dynamic "failover_routing_policy" {
    for_each = var.failover_routing_policy != null ? [var.failover_routing_policy] : []
    content {
      type = failover_routing_policy.type
    }
  }

  dynamic "geolocation_routing_policy" {
    for_each = var.geolocation_routing_policy != null ? [var.geolocation_routing_policy] : []
    content {
      continent   = geolocation_routing_policy.continent
      country     = geolocation_routing_policy.country
      subdivision = geolocation_routing_policy.subdivision
    }
  }

  dynamic "latency_routing_policy" {
    for_each = var.latency_routing_policy != null ? [var.latency_routing_policy] : []
    content {
      region = latency_routing_policy.region
    }
  }

  dynamic "weighted_routing_policy" {
    for_each = var.weighted_routing_policy != null ? [var.weighted_routing_policy] : []
    content {
      weight = weighted_routing_policy.weight
    }
  }

  tags = merge(
    module.this.tags,
    var.tags
  )
}
