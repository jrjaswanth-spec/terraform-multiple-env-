resource "aws_instance" "terraform" {
    ami = "ami-0220d79f3f480ecf5"
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.tr_all.id]
    tags = merge(
      local.common_tags,
      {
        Name = "${local.common_name}-tfvars-multi-env"
      }
       
    )
}

resource "aws_security_group" "tr_all" {
  name   ="${local.common_name}-tfvars-multi-env"
  egress {
    from_port        = 0 # from port 0 to to port 0 means all ports
    to_port          = 0 
    protocol         = "-1" # -1 means all protocols
    cidr_blocks      = ["0.0.0.0/0"] # internet
  }

  ingress {
    from_port        = 0 # from port 0 to to port 0 means all ports
    to_port          = 0 
    protocol         = "-1" # -1 means all protocols
    cidr_blocks      = ["0.0.0.0/0"] # internet
  }

      tags = merge(
      local.common_tags,
      {
        Name = "${local.common_name}-tfvars-multi-env"
      }
       
    )

}