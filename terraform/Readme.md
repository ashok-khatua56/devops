#Terraform is IAC(Infrastucture As Code) tool like CloudFormation in AWS

Installation:
============
wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform

Work Flow:
=========
1>Make a .tf file and write your Terraform code
2>Run terraform init -> To set up the project
3>Run terraform plan -> To preview what will be created
4->Run terraform apply -> To create the resources
5->Run terraform destroy (Optinal) -> To delete everything

.tfstate file:
============
This file stores the actually state of your infrastructure and keep 
track of what resource exist like their IDs, properties, etc.Terraform 
uses it to decide what to create, update, or delete. This file is the
brain of terraform, without this file terraform has no idea what`s 
already deployed.It prevents duplication, accidental deletion and 
mismatch.It`s like a single source of truth for your infra. 

.backup file:
============
If terraform.tfstate file is accidental deleted then terraform.tfstate.backup file s taking care of your infra.

.lock.hcl file:
==============
This file contains version control file.
It is a JSON file.

Locals:
======
Locals are likr temporary variables used inside your code and make your 
code cleaner, reusable, and more readable.
They are not passed as input(like variables), but defined and used 
lacally.
It is used for avoid repeating long values again and again.
Centralized logic (e.g., tags, naming patterns) and combine multiple 
values or results.

# aws sts get-caller-identity ----to check the credential identity

Workspaces:
==========
terraform workspace list
terraform workspace new dev/stage/prod
terraform workspace select dev
terraform workspace show
Override via environment variable. For CI/CD pipelines or automated scripts, set the TF_WORKSPACE environment variable (e.g., export TF_WORKSPACE=staging) instead of running interactive CLI commands.

	
