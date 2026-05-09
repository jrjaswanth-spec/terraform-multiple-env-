resource "aws_instance" "terraform" {
    ami = "ami-0220d79f3f480ecf5"
    instance_type = lookup(var.instance_type, terraform.workspace )
    vpc_security_group_ids = [aws_security_group.tr_all.id]
    tags = merge(
      local.common_tags,
      {
        Name = "${local.common_name}-workspace"
      }
       
    )
}

resource "aws_security_group" "tr_all" {
  name   ="${local.common_name}-workspace"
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
        Name = "${local.common_name}-workspace"
      }
       
    )

}