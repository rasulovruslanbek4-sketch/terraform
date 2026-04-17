variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name (used for tagging)"
  type        = string
  default     = "my-webapp"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"  # Free tier eligible
}

variable "ami_id" {
  description = "Ubuntu 22.04 LTS AMI ID (us-east-1)"
  type        = string
  default     = "ami-0c7217cdde317cfec"  # Ubuntu 22.04 us-east-1
}

variable "key_name" {
  description = "AWS Key Pair name (must already exist in AWS)"
  type        = string
}

variable "private_key_path" {
  description = "Path to your local private key file"
  type        = string
  default     = "~/.ssh/id_rsa"
}

variable "server_user" {
  description = "SSH user for the server"
  type        = string
  default     = "ubuntu"
}

variable "allowed_ssh_cidr" {
  description = "Your IP for SSH access (e.g. 1.2.3.4/32)"
  type        = string
  default     = "0.0.0.0/0"  # Change to your IP for security!
}
