variable "region" {
  /* description = "AWS region"
  type        = string */
  default     = "us-east-1"
}

variable "assume_role" {
  type = object({
    role_arn    = string,
    external_id = string
  })

  default = {
    role_arn    = "arn:aws:iam::986647115127:role/terraform-role"
    external_id = "c56d948f-54f1-4f80-82ca-601c6c895877"
  }
}
/*
variable "tags" {
  description = "Tags to apply to all resources"
  type = object({
    Project     = string
    Environment = string
  })
  default = {
    Project     = "nsse"
    Environment = "production"
  }
} */
variable "vpc" {
  type = object({
    name = string
    cidr_block = string
    internet_gateway_name = string
    public_route_table_name = string
    nat_gateway_name = string
    eip_name = string
    private_route_table_name = string
    public_subnets = list(object({ #verificar na documentação os possíveis arguments reference para o public_subnets
      name                    = string
      cidr_block              = string
      availability_zone       = string
      map_public_ip_on_launch = bool
    }))
    private_subnets = list(object({ #verificar na documentação os possíveis arguments reference para o public_subnets
      name                    = string
      cidr_block              = string
      availability_zone       = string
      map_public_ip_on_launch = bool
    }))
  })
  default = {
    name                      = "nsse-vpc"
    cidr_block                = "10.0.0.0/24"
    internet_gateway_name     = "internet-gateway"
    public_route_table_name   = "public-route-table"
    nat_gateway_name          = "nat-gateway"
    eip_name                  = "nat-gateway-eip"
    private_route_table_name  = "private-route-table"
    public_subnets = [ {
      name                    = "public-us-east-1a"
      cidr_block              = "10.0.0.0/27"
      availability_zone       = "us-east-1a"
      map_public_ip_on_launch = true
    }, 
    {
      name                    = "public-us-east-1b"
      cidr_block              = "10.0.0.64/27"
      availability_zone       = "us-east-1b"
      map_public_ip_on_launch = true
    } ]
   private_subnets = [ {
      name                    = "private-us-east-1a"
      cidr_block              = "10.0.0.32/27"
      availability_zone       = "us-east-1a"
      map_public_ip_on_launch = false
    }, 
    {
      name                    = "private-us-east-1b"
      cidr_block              = "10.0.0.96/27"
      availability_zone       = "us-east-1b"
      map_public_ip_on_launch = false
    } ]
  }
}