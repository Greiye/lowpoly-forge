variable "domain" {
  description = "DNS name clients connect to (wss://<domain>)."
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key for root access."
  type        = string
}

variable "ssh_source_cidrs" {
  description = "CIDRs allowed to SSH. Empty closes port 22."
  type        = list(string)
  default     = []
}

variable "server_type" {
  description = "Must be sold in var.location: hil and ash carry cpx11-cpx51 and ccx, not cx or cax."
  type        = string
  default     = "cpx11"
}

variable "location" {
  type    = string
  default = "hil" # Hillsboro, US West
}

variable "repo_url" {
  description = "Public git URL of the project."
  type        = string
  default     = "https://github.com/Greiye/lowpoly-forge.git"
}

variable "repo_ref" {
  description = "Branch or tag to run."
  type        = string
  default     = "main"
}

variable "godot_version" {
  type    = string
  default = "4.7.2"
}

variable "godot_sha512" {
  description = "SHA-512 of Godot_v<version>-stable_linux.x86_64.zip."
  type        = string
  default     = "9aa00f7a605200940bce3027a567b782f49bd8e940dd06ae9e987bd65aee1b1467edd56ed84fcdcbdd44354bf613bdbb4e5d2913e925850368e150c59ed54c65"
}
