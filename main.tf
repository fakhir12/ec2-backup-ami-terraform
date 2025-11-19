module "ec2_snapshot_ami" {
  source      = "./modules/ec2-snapshot-ami"
  instance_id = var.instance_id

}
