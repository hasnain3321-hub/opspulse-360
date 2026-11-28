output "public_ip" {
  value = aws_instance.opspulse.public_ip
}

output "website_url" {
  value = "http://${aws_instance.opspulse.public_ip}"
}

output "instance_id" {
  value = aws_instance.opspulse.id
}
