# key pair make and login
resource "aws_key_pair" "my_key" {
  key_name   = "terra-key-ec2-ansible"
  public_key = file("terra-key-ansible.pub")
}
# VPC  and security groups
data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "my_sg" {
  name   = "terra-sg-ec2"
  description = "this will add a TF generated security group"
  vpc_id = data.aws_vpc.default.id # interpolation

  # inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open"
  }
    # HTTP access
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP access"
  }

  # outbound rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access"
  }
}

# EC2 Instance
resource "aws_instance" "my_terra-ec2" {
  for_each = tomap({
     srb-ansible-master = "ami-02254f23edf01d2b6", #ubuntu
     srb-ansible-1 = "ami-02254f23edf01d2b6", #ubuntu
     srb-ansible-2 = "ami-0866e0e2b09f899d8", #Redhat
     srb-ansible-3 = "ami-0717b6e82876e98bf"  #CentOs
  })

  depends_on = [
    aws_security_group.my_sg, aws_key_pair.my_key
  ]

  ami                    = each.value 
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]

  root_block_device {
      volume_size = 10
      volume_type = "gp3"
  }
  tags = {
    Name = each.key 
  }

}
