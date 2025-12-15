variable "ec2_instance_type" {
  default = "t3.micro"
  type = string
}
variable "ec2_root_storage_size" {
  default = 15
  type = number

}
variable "ec2-ami" {
  default = "ami-02b8269d5e85954ef"
  type = string
}
variable "env" {
  default = "prd"
  type = string
}