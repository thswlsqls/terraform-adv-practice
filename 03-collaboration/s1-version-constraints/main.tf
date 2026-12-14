module "labels" {
  # 로컬 모듈의 provider 제약도 루트 모듈의 제약과 함께 계산된다.
  source = "./modules/labels"
  name   = "app"
}

output "label" {
  value = module.labels.id
}
