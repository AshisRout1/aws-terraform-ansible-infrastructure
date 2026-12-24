output "instance_id" {
  value       = aws_instance.this.id
  description = "ID of the EC2 instance."
}

output "public_ip" {
  value       = aws_instance.this.public_ip
  description = "Public IPv4 address, if assigned."
}

