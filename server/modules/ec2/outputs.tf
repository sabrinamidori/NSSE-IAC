output "launch_template_name" {
  description = "The name of the launch template created for the EC2 instances."
  value       = aws_launch_template.this.name
  
}

output "auto_scaling_group_name" {
  description = "The name of the auto scaling groupcreated for the EC2 instances."
  value       = aws_autoscaling_group.this.name
  
}