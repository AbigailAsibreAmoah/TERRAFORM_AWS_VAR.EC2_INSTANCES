resource "aws_instance" "My_app_server" {
  ami           = "ami-0de716d6197524dd9"
  instance_type = "t3.micro"

  count = 3

  tags = { 
    Name = "Abigail_Instance_${count.index + 1}"
  }
}
