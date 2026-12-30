resource "hcloud_ssh_key" "admin" {
  name       = "lowpoly-forge-admin"
  public_key = var.ssh_public_key
}

# 8080 is deliberately absent: the game server is reachable only through the proxy.
resource "hcloud_firewall" "game" {
  name = "lowpoly-forge"

  dynamic "rule" {
    for_each = toset(["80", "443"])
    content {
      direction  = "in"
      protocol   = "tcp"
      port       = rule.value
      source_ips = ["0.0.0.0/0", "::/0"]
    }
  }

  dynamic "rule" {
    for_each = length(var.ssh_source_cidrs) > 0 ? [1] : []
    content {
      direction  = "in"
      protocol   = "tcp"
      port       = "22"
      source_ips = var.ssh_source_cidrs
    }
  }
}

resource "hcloud_server" "game" {
  name         = "lowpoly-forge"
  image        = "ubuntu-24.04"
  server_type  = var.server_type
  location     = var.location
  ssh_keys     = [hcloud_ssh_key.admin.id]
  firewall_ids = [hcloud_firewall.game.id]

  user_data = templatefile("${path.module}/cloud-init.yaml.tftpl", {
    domain        = var.domain
    repo_url      = var.repo_url
    repo_ref      = var.repo_ref
    godot_version = var.godot_version
    godot_sha512  = var.godot_sha512
  })
}
