resource "aws_key_pair" "my_key_pair" {
  key_name = "ssh-key"
  public_key = file("ssh-key.pub")
  tags = {
    environment=var.env
  }
}
resource aws_default_vpc default {
  
}
resource "aws_security_group" "my_security_group" {
  name= "automate-sg"
  description = "security group using terraform"
  vpc_id = aws_default_vpc.default.id
  
  #inbound rules
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
    description = "ssh open"
  }
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "http open"
  }
  ingress {
    from_port = 8000
    to_port = 8000
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
    description = "flask app"
  }
  #outbound rule
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
    description = "outside access"
  }
  tags = {
    name="${var.env}-automate-sg"
  }
}
 resource "aws_instance" "ec2-instance" {
    for_each = tomap({
      terra-micro="t3.micro"
      terra-small="t3.small" 
    })
    depends_on = [ aws_key_pair.my_key_pair,aws_security_group.my_security_group ]
    key_name = aws_key_pair.my_key_pair.key_name 
    security_groups = [ aws_security_group.my_security_group.name ]
    instance_type = each.value
    ami = var.ec2-ami
    user_data = file("install_nginx.sh")
    root_block_device {
      volume_size = var.env == "prd"? 20:var.ec2_root_storage_size
      volume_type = "gp3"

    }
    tags = {
        Name=each.key
        environment=var.env
    }
 }
