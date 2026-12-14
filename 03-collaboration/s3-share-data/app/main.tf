terraform {
  backend "s3" {
    key = "share-app/terraform.tfstate"
  }
}

variable "state_bucket" {
  type = string
}

data "aws_ami" "al2023" {
  # 최신 버전을 선택하되, 이름과 아키텍처 필터로 인스턴스 호환성을 맞춘다.
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

# TODO: network state 읽기, workspace별 instance_type, aws_instance.app
