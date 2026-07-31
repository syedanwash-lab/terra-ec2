variable "ec2_instance_name" {
  description = "The variable holds EC2 instance name"
  type        = string
  default     = "Anvash-server"
}

variable "ec2_volume_size" {
  description = "The variable holds EC2 volume size"
  type        = number
  default     = 20
}

variable "ec2_instance_state" {
  description = "The variable holds EC2 instance state"
  type        = string
  default     = "running"
}