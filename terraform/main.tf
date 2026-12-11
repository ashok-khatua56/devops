provider "aws" {
	region = "eu-north-1"
}

resource "aws_instance" "my_ec2" {
	ami = "put here aws AMI ID"
	instance_type = "t3.micro"
	tags = {
		name = "MyFirstTerraformEC"
	}
}

# terraform init
# terraform plan
# terraform apply

# variables:
# =========
provider "aws" {
	rigion = var.aws_region
}

data "aws_ami" "amazon_linux" {
	most_recent = true
	owners = ["amazon"]

	filter {
		name = "name"
		values = ["amzn2-ami-hvm-*-x86_64_gp2"]
	}
}

resource "aws_instance" "my_ec2" {
	ami = data.aws_ami.amazon_linux.id
	instance_type = var.instance_type

	tag = {
		Name = var.instance_name
	}
}

# Conditional Expression And Locals:
===================================
provider "aws" {
	rigion = var.aws_region
}

data "aws_ami" "amazon_linux" {
	most_recent = true
	owners = ["amazon"]

	filter {
		name = "name"
		values = ["amzn2-ami-hvm-*-x86_64_gp2"]
	}
}

Locals{
	name_tag = var.instance_type == "t3.micro" ? "Micro Instance"
	: "Standard Instance"
}

resource "aws_instance" "my_ec2" {
	ami = data.aws_ami.amazon_linux.id
	instance_type = var.instance_type

	tag = {
		Name = local.name_tag
	}
}


# Depends On:
# =========
provider "aws" {
	rigion = var.aws_region
}

data "aws_ami" "amazon_linux" {
	most_recent = true
	owners = ["amazon"]

	filter {
		name = "name"
		values = ["amzn2-ami-hvm-*-x86_64_gp2"]
	}
}

resource "aws_s3_bucket" "my_bucket" {
	bucket = var.bucket_name

	tag = "MyS3Bucket"
}

resource "aws_instance" "my_ec2" {
	ami = data.aws_ami.amazon_linux.id
	instance_type = var.instance_type

	tag = {
		Name = var.instance_name
	}

	Depends_on = [
		aws_s3_bucket.my_bucket
	]
		
}

Registry:
========

