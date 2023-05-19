variable "zone_id" {
  description = "The ID of the hosted zone to contain this record."
  type        = string
  nullable    = false
}

variable "name" {
  description = "The name of the record."
  type        = string
  nullable    = false
}

variable "type" {
  description = <<EOF
    The type of DNS record. Valid values are:
    [`A`, `AAAA`, `CAA`, `CNAME`, `DS`, `MX`, `NAPTR`, `NS`, `PTR`, `SOA`, `SPF`, `SRV`, `TXT`]
  EOF
  type        = string
  nullable    = false
}

variable "ttl" {
  description = <<EOF
    The TTL of the record. Must be ommitted for Alias records, defaults to 300 seconds for non-alias records.
  EOF
  type        = number
  default     = null
}

variable "records" {
  description = <<EOF
    (Required for non-alias records) A list of records.
  EOF
  type        = list(string)
  default     = null
}

variable "set_identifier" {
  description = <<EOF
    Unique identifier to differentiate records with routing policies. Required if using one of:
    - `cidr_routing_policy`
    - `failover_routing_policy`
    - `geolocation_routing_policy`
    - `latency_routing_policy`
    - `multivalue_answer_routing_policy`
    - `weighted_routing_policy`
  EOF
  type        = string
  default     = null
}

variable "health_check_id" {
  description = "The health check the record should be associated with."
  type        = string
  default     = null
}

variable "allow_overwrite" {
  description = <<EOF
    Allow creation of this record in Terraform to overwrite an existing record, if any.
    This does not affect the ability to update the record in Terraform and does not
    prevent other resources within Terraform or manual Route 53 changes outside
    Terraform from overwriting this record.
  EOF
  type        = bool
  default     = null
}

variable "alias" {
  description = <<EOF
    (Optional) A block indicating an alias record. Conflicts with `ttl` and `records`.
  EOF
  type = object({
    name                   = string
    zone_id                = string
    evaluate_target_health = bool
  })
  default = null
}

variable "cidr_routing_policy" {
  description = <<EOF
    (Optional) A block indicating a routing policy based on the IP network ranges of requestors.
    Conflicts with any other routing policy.
  EOF
  type = object({
    collection_id = string
    location_name = string
  })
  default = null
}

variable "failover_routing_policy" {
  description = <<EOF
    (Optional) A block indicating the routing behavior when associated health checks fail.
    Conflicts with any other routing policy.
  EOF
  type = object({
    type = string
  })
  default = null
}

variable "geolocation_routing_policy" {
  description = <<EOF
    (Optional) A block indicating a routing policy based on the geolocation of the requestor.
    Conflicts with any other routing policy.
  EOF
  type = object({
    continent   = optional(string)
    country     = optional(string)
    subdivision = optional(string)
  })
  default = null
}

variable "latency_routing_policy" {
  description = <<EOF
    (Optional) A block indicating a routing policy based on the latency between the requestor and an AWS region.
    Conflicts with any other routing policy.
  EOF
  type = object({
    region = string
  })
  default = null
}

variable "multivalue_answer_routing_policy" {
  description = <<EOF
    Set to `true` to indicate a multivalue answer routing policy.
    Conflicts with any other routing policy.
  EOF
  type        = bool
  default     = null
}

variable "weighted_routing_policy" {
  description = <<EOF
    (Optional) A block indicating a weighted routing policy.
    Conflicts with any other routing policy.
  EOF
  type = object({
    weight = number
  })
  default = null
}

variable "tags" {
  description = <<EOF
    A mapping of tags to assign to the zone.
  EOF
  type        = map(string)
  default     = null
}
