# pesquisa por subnetsno terraform aws provider / datasource
data "aws_subnets" "private_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.this.id] # subnets privadas
  }
  filter {
    name   = "map-public-ip-on-launch" # pesquisa os atributos na aws. Há um link no provider do terraform que mostra os atributos disponíveis
    values = [false] # filtra pelas subnets privadas definidas na variável vpc
  }
}