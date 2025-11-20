provider "aws" {
  region="ap-south-1"
}

module "ec2_instance" {
source = "./ec2_instances"

ami-value           = "ami-02b8269d5e85954ef"
instance_type_value = "t2.micro"
subnet_id_value     = "subnet-0a181b2cd20a69461"

}
/*output "module_ec2_public_ip" {
  value = module.ec2_instance.ec2_public_ip
}

*/