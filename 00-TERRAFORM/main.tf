provider "aws" {
  region = "us-east-1"
}


resource "aws_instance" "example" {
  count         = 3
  ami           = "ami-0ecb62995f68bb549"
  instance_type = "t2.micro"
  key_name      = "ansible terraform"

  tags = {
    Name = "MyServer-${count.index + 1}"
  }
}
