variable "project_name" {
  description = "Name of my project"
  type        = string
  default     = "DevOps-Lab"
}
variable "ssh_allowed_cidr" {
  description = "Your public IP address allowed to SSH into EC2"
  type        = string
}
variable "public_key" {
  description = "SSH public key for the EC2 instance"
  type        = string
}