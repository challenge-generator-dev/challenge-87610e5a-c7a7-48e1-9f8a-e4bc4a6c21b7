locals {
  ingress_rules_normalized = [
    for rule in var.ingress_rules : {
      description = try(rule.description, null)
      protocol    = try(rule.protocol, null) != null ? lower(rule.protocol) : "tcp"
      from_port = (
        try(rule.from_port, null) != null ? rule.from_port :
        try(rule.port, null) != null ? rule.port : 0
      )
      to_port = (
        try(rule.to_port, null) != null ? rule.to_port :
        try(rule.port, null) != null ? rule.port : 0
      )
      cidr_blocks = (
        try(rule.cidr_blocks, null) != null ? rule.cidr_blocks :
        try(rule.cidr_block, null) != null ? [rule.cidr_block] :
        try(rule.cidr_ipv4, null) != null ? [rule.cidr_ipv4] : []
      )
      ipv6_cidr_blocks = (
        try(rule.ipv6_cidr_blocks, null) != null ? rule.ipv6_cidr_blocks :
        try(rule.cidr_ipv6, null) != null ? [rule.cidr_ipv6] : []
      )
      prefix_list_ids = try(rule.prefix_list_ids, null) != null ? rule.prefix_list_ids : []
      security_groups = try(rule.security_groups, null) != null ? rule.security_groups : []
    }
  ]

  egress_rules_normalized = [
    for rule in var.egress_rules : {
      description = try(rule.description, null)
      protocol = (
        try(rule.protocol, null) != null ? lower(rule.protocol) :
        (try(rule.port, null) != null || try(rule.from_port, null) != null) ? "tcp" : "-1"
      )
      from_port = (
        try(rule.from_port, null) != null ? rule.from_port :
        try(rule.port, null) != null ? rule.port : 0
      )
      to_port = (
        try(rule.to_port, null) != null ? rule.to_port :
        try(rule.port, null) != null ? rule.port : 0
      )
      cidr_blocks = (
        try(rule.cidr_blocks, null) != null ? rule.cidr_blocks :
        try(rule.cidr_block, null) != null ? [rule.cidr_block] :
        try(rule.cidr_ipv4, null) != null ? [rule.cidr_ipv4] : []
      )
      ipv6_cidr_blocks = (
        try(rule.ipv6_cidr_blocks, null) != null ? rule.ipv6_cidr_blocks :
        try(rule.cidr_ipv6, null) != null ? [rule.cidr_ipv6] : []
      )
      prefix_list_ids = try(rule.prefix_list_ids, null) != null ? rule.prefix_list_ids : []
      security_groups = try(rule.security_groups, null) != null ? rule.security_groups : []
    }
  ]

  ingress_rules_present = length(var.ingress_rules) > 0
  egress_rules_present  = length(var.egress_rules) > 0

  ingress_does_not_allow_world = alltrue([
    for rule in local.ingress_rules_normalized :
    !contains(rule.cidr_blocks, "0.0.0.0/0") &&
    !contains(rule.ipv6_cidr_blocks, "::/0")
  ])

  ingress_tcp_ports_are_valid = alltrue([
    for rule in local.ingress_rules_normalized :
    rule.from_port >= 1 &&
    rule.from_port <= 65535 &&
    rule.to_port >= 1 &&
    rule.to_port <= 65535 &&
    rule.from_port <= rule.to_port
    if contains(["tcp", "6"], rule.protocol)
  ])

  egress_tcp_ports_are_valid = alltrue([
    for rule in local.egress_rules_normalized :
    rule.from_port >= 1 &&
    rule.from_port <= 65535 &&
    rule.to_port >= 1 &&
    rule.to_port <= 65535 &&
    rule.from_port <= rule.to_port
    if contains(["tcp", "6"], rule.protocol)
  ])
}

resource "aws_security_group" "notifications" {
  # TODO(reto): implementa este bloque
}