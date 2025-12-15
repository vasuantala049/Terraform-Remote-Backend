# output "ec2_public_ip" {
#   value = aws_instance.ec2-instance[*].public_ip
# }
# output "ec2_public_dns" {
#   value = aws_instance.ec2-instance[*].public_dns
# }
# output "ec2_private_ip" {
#   value = aws_instance.ec2-instance[*].private_ip
# }
output "ec2-public-ip" {
  value = [
    for key in aws_instance.ec2-instance:key.public_ip
  ]
}
output "ec2-public-dns" {
  value = [
    for key in aws_instance.ec2-instance:key.public_dns
  ]
}