output "vpc_id" { #depois q criar a vpc, quero printar o id dela
  value       = aws_vpc.this.id
  
}

output "internet_gateway_id" { 
  value       = aws_internet_gateway.this.id
  
}

output "nat_gateway_id" { 
  value       = aws_nat_gateway.this[*].id
  
}

output "public_subnet_ids" { #depois q criar as subnets, quero printar os ids delas
  value       = aws_subnet.public[*].id
  
}

output "private_subnet_ids" { #depois q criar as subnets, quero printar os ids delas
  value       = aws_subnet.private[*].id
  
}
# para saber quais outputs podemos printar, podemos olhar a documentação do provedor aws: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc#attributes-reference