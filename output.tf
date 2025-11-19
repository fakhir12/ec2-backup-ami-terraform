output "snapshot_id" {
  value = module.ec2_snapshot_ami.snapshot_id
}

output "ami_id" {
  value = module.ec2_snapshot_ami.ami_id
}
