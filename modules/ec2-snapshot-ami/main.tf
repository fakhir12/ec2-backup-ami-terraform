# Reference existing EC2 instance directly by ID
data "aws_instance" "target" {
  instance_id = var.instance_id
}

# Snapshot of root volume
resource "aws_ebs_snapshot" "root" {
  volume_id   = tolist(data.aws_instance.target.root_block_device)[0].volume_id
  description = "Root volume snapshot for ${var.instance_id}"
  tags = {
    BackupTarget = var.instance_id
  }
}

# AMI from existing instance
resource "aws_ami_from_instance" "backup" {
  name               = "${var.instance_id}-backup-ami"
  description        = "AMI backup created from instance ${var.instance_id}"
  source_instance_id = var.instance_id
  depends_on         = [aws_ebs_snapshot.root]
}
