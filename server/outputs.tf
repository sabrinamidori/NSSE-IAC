output "key_pair_private_key" {
    # This output provides the private key of the EC2 key pair as a sensitive value (not printable).
  sensitive = true
  value = tls_private_key.this.private_key_pem
}