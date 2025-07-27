data "aws_vpc" "this" {
  # id = var.vpc.name # não deu erro, mas posso remover o id e usar o name, mas é melhor usar o id para evitar problemas de ambiguidade
  # O id é o ID da VPC, que é único e não muda, enquanto o name é apenas uma tag que pode ser alterada. 
  # O id é mais confiável para identificar a VPC.
  # Se você quiser usar o name, pode usar o seguinte filtro:
  filter {
    name = "tag:Name"
    values = [var.vpc.name]
  } # This assumes the VPC is identified by its name tag
}