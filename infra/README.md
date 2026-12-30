# Server infrastructure (Hetzner Cloud)

One Ubuntu VPS running the headless server, with Caddy terminating TLS (`wss://<domain>` -> `127.0.0.1:8080`).

`terraform apply` creates billable resources.

```bash
export HCLOUD_TOKEN=...   # never commit
terraform -chdir=infra init
terraform -chdir=infra apply -var domain=game.example.com -var "ssh_public_key=$(cat ~/.ssh/id_ed25519.pub)"
```

Then point the domain's A/AAAA records at the `ipv4`/`ipv6` outputs. Caddy gets the certificate once DNS resolves.

To update the game: `cd /opt/game && sudo -u game git pull && sudo -u game HOME=/var/lib/game godot --headless --import && sudo systemctl restart game`
