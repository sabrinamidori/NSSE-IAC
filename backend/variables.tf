variable "region" {
  default = "us-east-1"
}

variable "assume_role" {
  type = object({
    role_arn    = string
    external_id = string
  })

  default = {
    role_arn    = "arn:aws:iam::986647115127:role/terraform-role"
    external_id = "c56d948f-54f1-4f80-82ca-601c6c895877"
  }
}

variable "tags" {
  type = object({
    Project     = string
    Environment = string
  })
  default = {
    Project     = "nsse",
    Environment = "production"
  }
}

variable "remote_backend" {
  type = object({
    bucket = string,
    state_locking = object({
      dynamodb_table_name = string
      dynamodb_table_billing_mode = string
      dynamodb_table_hash_key = string
      dynamodb_table_hash_key_type = string
    })
  })

  default = {
    bucket = "sm-nsse-terraform-state-files"
    state_locking = {
      dynamodb_table_name = "sm-nsse-terraform-state-locking"
      dynamodb_table_billing_mode = "PAY_PER_REQUEST"
      dynamodb_table_hash_key = "LockID"
      dynamodb_table_hash_key_type = "S"
    }
  }
}
