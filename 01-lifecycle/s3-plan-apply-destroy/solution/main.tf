resource "random_integer" "suffix" {
  min = 10000
  max = 99999
}

resource "aws_s3_bucket" "logs" {
  bucket        = "tfadv-logs-${random_integer.suffix.result}"
  force_destroy = true
}

variable "reports" {
  type    = list(string)
  default = ["daily", "weekly", "monthly"]
}

resource "aws_s3_object" "report" {
  # count 인덱스가 보고서 목록의 각 항목을 버킷 객체 하나로 만든다.
  count   = length(var.reports)
  bucket  = aws_s3_bucket.logs.id
  key     = "reports/${var.reports[count.index]}.txt"
  content = "report: ${var.reports[count.index]}"
}
