resource "aws_instance" "app_server" {
  ami           = local.approved_amis.al2023_6_18_arm64
  instance_type = "t9g.micro"

  tags = {
    Name = "learn-terraform"
  }
}