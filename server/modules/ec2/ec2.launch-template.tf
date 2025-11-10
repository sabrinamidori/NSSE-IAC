resource "aws_launch_template" "this" {
  name                    = var.launch_template.name
  disable_api_stop        = var.launch_template.disable_api_stop #proteção contra paradas acidentais
  disable_api_termination = var.launch_template.disable_api_termination
  instance_type           = var.launch_template.instance_type #pesquisa na aws os tipos de instâncias disponíveis, t3.micro é a mais barata
  #key_name                = aws_key_pair.this.key_name # não tem mais como acessar, vamos criar numa variável
  key_name                = var.launch_template.key_name # data.ec2.key-pair.tf não tem mais como acessar, vamos criar numa variável  
  #image_id                = data.aws_ami.this.image_id # data.ec2.ami.tf
  image_id                = var.launch_template.image_id # vamos criar numa variável
  #vpc_security_group_ids  = [aws_security_group.allow_ssh.id] # data.ec2.security-groups.tf 
  vpc_security_group_ids  = var.launch_template.vpc_security_group_ids # vamos criar numa variável
  instance_initiated_shutdown_behavior = var.launch_template.instance_initiated_shutdown_behavior
  user_data                            = var.launch_template.user_data # base64encode("#!/bin/bash\necho 'Hello, World!' > /var/tmp/hello.txt") # script que será executado na instância ao ser criada, pode ser usado para instalar pacotes, configurar serviços, etc. Kubernets

  block_device_mappings {
    device_name = "/dev/xvda" # "/dev/sdf" trocando para o nome do disco root para mantermos apenas 1 volume. "/dev/xvda" é o nome a q minha AMI está sempre utilizando - Debian12
    # referenciando o  "/dev/xvda", ele vai ser inteligente pra não criar um volume novo

    ebs { # elastic block store = disco da instância ec2
      volume_size           = var.launch_template.ebs.size # tamanho do disco em GB
      delete_on_termination = var.launch_template.ebs.delete_on_termination # em produção é melhor deixar false, para evitar perda de dados
    }
  }
#vamos trabalhar com instância burstable, que são mais baratas, mas podem ter performance variável. Não precisamos nos preocupar com credit specification

  iam_instance_profile {
    #name = aws_iam_instance_profile.instance_profile.name
    name = var.instance_profile_name
  }

# metadata_options: traz diversas informações sobre a instância, que pode ser acessada via cUrl . pesquisar por retrieve instance metadata na AWS. Já é habilitado por padrão.

  tag_specifications {
    resource_type = "instance"

    tags = var.tags
  }

  # user_data = filebase64("${path.module}/example.sh") # script que será executado na instância ao ser criada, pode ser usado para instalar pacotes, configurar serviços, etc. Kubernets
}