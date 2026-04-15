# VPC 정보
output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "VPC CIDR 블록"
  value       = aws_vpc.main.cidr_block
}

# Subnet 정보
output "public_subnet_id" {
  description = "Public Subnet ID"
  value       = aws_subnet.public.id
}

output "private_app_subnet_id" {
  description = "Private App Subnet ID"
  value       = aws_subnet.private_app.id
}

output "private_db_subnet_id" {
  description = "Private DB Subnet ID"
  value       = aws_subnet.private_db.id
}

# NAT Gateway 정보
output "nat_gateway_ip" {
  description = "NAT Gateway Public IP"
  value       = aws_eip.nat.public_ip
}

# Web Server 정보
output "web_server_id" {
  description = "Web Server Instance ID"
  value       = aws_instance.web.id
}

output "web_server_public_ip" {
  description = "Web Server Public IP"
  value       = aws_instance.web.public_ip
}

output "web_server_private_ip" {
  description = "Web Server Private IP"
  value       = aws_instance.web.private_ip
}

# App Server 정보
output "app_server_id" {
  description = "App Server Instance ID"
  value       = aws_instance.app.id
}

output "app_server_private_ip" {
  description = "App Server Private IP (Public IP 없음)"
  value       = aws_instance.app.private_ip
}

# DB Server 정보
output "db_server_id" {
  description = "DB Server Instance ID"
  value       = aws_instance.db.id
}

output "db_server_private_ip" {
  description = "DB Server Private IP (Public IP 없음)"
  value       = aws_instance.db.private_ip
}

# ============================================================
# SSH 접속 명령어
# ============================================================

output "ssh_web_server" {
  description = "Web Server SSH 접속 명령어"
  value       = "ssh -i ~/.ssh/${var.key_name}.pem ubuntu@${aws_instance.web.public_ip}"
}

output "ssh_app_server_via_web" {
  description = "App Server SSH 접속 (Web을 경유)"
  value       = <<-EOT
    1단계: Web Server 접속
    ssh -i ~/.ssh/${var.key_name}.pem ubuntu@${aws_instance.web.public_ip}
    
    2단계: Web에서 App으로 접속
    ssh ubuntu@${aws_instance.app.private_ip}
  EOT
}

output "ssh_db_server_via_web" {
  description = "DB Server SSH 접속 (Web을 경유)"
  value       = <<-EOT
    1단계: Web Server 접속
    ssh -i ~/.ssh/${var.key_name}.pem ubuntu@${aws_instance.web.public_ip}
    
    2단계: Web에서 DB로 접속
    ssh ubuntu@${aws_instance.db.private_ip}
  EOT
}

# ============================================================
# 웹 서버 접속 URL
# ============================================================

output "web_server_url" {
  description = "Web Server 접속 URL"
  value       = "http://${aws_instance.web.public_ip}"
}

# ============================================================
# 보안 그룹 정보
# ============================================================

output "web_security_group_id" {
  description = "Web Security Group ID"
  value       = aws_security_group.web.id
}

output "app_security_group_id" {
  description = "App Security Group ID"
  value       = aws_security_group.app.id
}

output "db_security_group_id" {
  description = "DB Security Group ID"
  value       = aws_security_group.db.id
}

# ============================================================
# 전체 아키텍처 요약
# ============================================================

output "architecture_summary" {
  description = "3-Tier 아키텍처 요약"
  value       = <<-EOT
    ========================================
    3-TIER ARCHITECTURE SUMMARY
    ========================================
    
    네트워크 구성:
    - VPC CIDR: ${aws_vpc.main.cidr_block}
    - Public Subnet:  ${aws_subnet.public.cidr_block}
    - Private App:    ${aws_subnet.private_app.cidr_block}
    - Private DB:     ${aws_subnet.private_db.cidr_block}
    
    Web Tier (Public):
    - Instance ID: ${aws_instance.web.id}
    - Public IP:   ${aws_instance.web.public_ip}
    - Private IP:  ${aws_instance.web.private_ip}
    - 역할: Nginx 웹 서버 + Bastion Host
    
    App Tier (Private):
    - Instance ID: ${aws_instance.app.id}
    - Private IP:  ${aws_instance.app.private_ip}
    - 역할: WAS (Tomcat/Node.js)
    
    DB Tier (Private):
    - Instance ID: ${aws_instance.db.id}
    - Private IP:  ${aws_instance.db.private_ip}
    - 역할: MySQL 데이터베이스
    
    보안 정책:
    - Web: 인터넷 → 80, 443 허용
    - App: Web → 8080, 3000 허용
    - DB:  App → 3306, 5432 허용
    
    ========================================
  EOT
}
