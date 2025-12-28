packer {
  required_plugins {
    amazon = {
      version = ">=1.8.0"
      source  = "github.com/hashicorp/amazon"
    }
  }
}

# Builder Syntax
source "amazon-ebs" "ubuntu" {
  region        = "ap-south-1"
  instance_type = "t2.micro"
  source_ami    = "ami-02b8269d5e85954ef"
  ssh_username  = "ubuntu"
  ami_name      = "my-first-packer-image"
}

build {
  name    = "my-first-build"
  sources = ["source.amazon-ebs.ubuntu"]
  
# Provisioner Syntax
  provisioner "shell" {
    inline = [
      "sudo apt update",
      "sudo apt install -y nginx",
      "sudo systemctl enable nginx",
      "sudo systemctl start nginx"
    ]
  }

}




