output "snapshot_id" {
  value = aws_ebs_snapshot.root.id
}

output "ami_id" {
  value = aws_ami_from_instance.backup.id
}
