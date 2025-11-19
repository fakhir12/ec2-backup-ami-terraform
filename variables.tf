variable "instance_id" {
  description = "Existing EC2 instance ID to back up"
  type        = string
}
variable "aws_region" {
  description = "AWS region to deploy resources in"
  type        = string

}