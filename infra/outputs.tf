output "ipv4" {
  description = "Point the domain's A record here."
  value       = hcloud_server.game.ipv4_address
}

output "ipv6" {
  description = "Point the domain's AAAA record here."
  value       = hcloud_server.game.ipv6_address
}
