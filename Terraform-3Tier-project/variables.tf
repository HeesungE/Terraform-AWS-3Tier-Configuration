# 프로젝트 이름
variable "project_name" {
  description = "프로젝트 이름 (모든 리소스 이름에 접두사로 사용)"
  type        = string
  default     = "3tier"
}

# AWS 리전
variable "aws_region" {
  description = "AWS 리전"
  type        = string
  default     = "ap-northeast-2"  # 서울
}

# AMI ID (Ubuntu 22.04)
variable "ami_id" {
  description = "EC2 인스턴스 AMI ID (Ubuntu 22.04 LTS)"
  type        = string
  default     = "ami-0c9c942bd7bf113a2"  # 서울 리전
}

# 인스턴스 타입
variable "instance_type" {
  description = "EC2 인스턴스 타입"
  type        = string
  default     = "t3.small"  # 2 vCPU, 2GB RAM
}

# SSH 키페어 이름
variable "key_name" {
  description = "SSH 접속용 키페어 이름"
  type        = string
  default     = "heesung-key.pem"  # 반드시 변경 필요!
}

# VPC CIDR 블록
variable "vpc_cidr" {
  description = "VPC CIDR 블록"
  type        = string
  default     = "10.0.0.0/16" 
}

# Public Subnet CIDR
variable "public_subnet_cidr" {
  description = "Public Subnet CIDR (Web Server용)"
  type        = string
  default     = "10.0.1.0/24" 
}

# Private App Subnet CIDR
variable "private_app_subnet_cidr" {
  description = "Private Subnet CIDR (App Server용)"
  type        = string
  default     = "10.0.2.0/24"   
}

# Private DB Subnet CIDR
variable "private_db_subnet_cidr" {
  description = "Private Subnet CIDR (DB Server용)"
  type        = string
  default     = "10.0.3.0/24"  
}

# SSH 허용 IP (보안 강화)
variable "allowed_ssh_cidr" {
  description = "SSH 접속 허용 IP 대역 (본인 IP로 제한 권장)"
  type        = list(string)
  default     = ["0.0.0.0/0"]  # 모든 IP 허용 (실습용) / 실무에서는 본인 IP만 허용 변경
  # example: ["123.456.789.0/32"]  # 특정 IP만 허용
}
