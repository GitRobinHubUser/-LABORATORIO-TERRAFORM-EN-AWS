@'
cuenta           = "cuenta"
proyecto         = "proyecto"
key_name         = "nombrekeypair"
private_key_path = "./nombrekeypair.pem"
vpc_id           = "vpc-xxxxxxxx"

tags = {
  "tag1" = "valor"
}

ec2_config = {
  instance_1 = {
    role_name     = "nombredelrolacrear"
    ami           = "ami-xxxxxxxxxxxxxxxxx"
    instance_type = "t3.micro"
    subnet_id     = "subnet-xxxxxxxx"
    policy_arn    = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
    policy_arn1   = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
    tagsec2 = {
      Name     = "instancia-ec2-1"
      "a-tag1" = "valor-ec2"
    }
    root_block_device = {
      volume_size = 80
      volume_type = "gp3"
      iops        = 3000
    }
  }
}

sg_config = {
  instance_1 = {
    name                 = "ause-sg-cuenta-proyecto"
    description          = "Descripcion para grupo de seguridad"
    vpc_id               = "vpc-xxxxxxxx"
    projectsecuritygroup = "sgproyect"
    ingress_rules = [
      { from_port = 3389, to_port = 3389, protocol = "tcp", cidr_blocks = ["10.0.0.0/8"] },
      { from_port = 0, to_port = 65535, protocol = "tcp", cidr_blocks = ["10.215.3.51/32"] }
    ]
  }
}
'@ | Set-Content -LiteralPath "terraform.tfvars" -Encoding UTF8