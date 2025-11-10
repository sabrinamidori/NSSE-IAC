data "aws_ami" "this" {
  most_recent      = true
  owners           = ["679593333241"] # Amazon's official account for public AMIs
  # architecture     = "x86_64"

  filter {
    name   = "name"
    values = ["debian-12*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}