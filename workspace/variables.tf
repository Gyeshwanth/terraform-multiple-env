variable "ami_id" {
  default = "ami-0055977a6e828a4f4"
}
variable "instance_type" {
 default = {
   "dev" = "t3.micro"
   "prod" ="t3.small"
 }
}



variable "sg_name" {
  default = "allow_all"
}

variable "sg_description" {
  default = "Allow TLS inbound traffic and all outbound traffic"
}
variable "sg_tags" {
  default = "allow-all"
}
variable "from_port" {
  default = 0
}

variable "to_port" {
  type = number
  default = 0
}
variable "cidr_blocks" {
  default = ["0.0.0.0/0"]
}

variable "instance_list" {
  type = list(string)
  default = ["mongodb", "mysql"]
}

variable "project" {
  default = "roboshop"
}



variable "common_tags"{
  default = {
    Project = "roboshop"
    Terraform = "true"
  }
}