 /*output "ec2-public-ip" {
  value = aws_instance.ec2-label.public_ip
}
*/

/*output "module_ec2_public_ip" {
  value = module.ec2_instance.ec2_public_ip
}
*/

output "ec2_public_ip" {
  value = aws_instance.ec2-label.public_ip
}

