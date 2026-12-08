output "ec2_public_ip" {
  value = {
    for name, instance in aws_instance.my_terra-ec2 :
    name => {
      name      = instance.tags["Name"]
      public_ip = instance.public_ip
    }  
  }
}
