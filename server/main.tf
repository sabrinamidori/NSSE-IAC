terraform {
  # Backend configuration for storing Terraform state. Podemos usar a mesma tabela e o mesmo bucket do S3 que usamos para o networking, mas com um key diferente.
  # O DynamoDB é usado para o locking do estado do Terraform, evitando que múltiplos usuários façam alterações simultâneas.
  # O bucket e a tabela do DynamoDB devem ser criados antes de executar o Terraform
  # Para criar o bucket do S3 e a tabela do DynamoDB, podemos usar o seguinte comando:
  # aws s3api create-bucket --bucket sm-nsse-terraform-state-files --region us-east-1
  # aws dynamodb create-table --table-name sm-nsse-terraform-state-locking --attribute-definitions AttributeName=LockID,AttributeType=S --key-schema AttributeName=LockID,KeyType=HASH --billing-mode PAY_PER_REQUEST
  # Para mais informações, consulte a documentação do Terraform: https://www.terraform.io/docs/backends/types/s3.html
  # e do DynamoDB: https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Locking.html
  backend "s3" {
    bucket = "sm-nsse-terraform-state-files"
    key    = "server/terraform.tfstate"
    region = "us-east-1"
    encrypt = true
    dynamodb_table = "sm-nsse-terraform-state-locking"
  }
}

provider "aws" {
  region = var.region
  assume_role {
    role_arn    = var.assume_role.role_arn
    external_id = var.assume_role.external_id
  }
}
