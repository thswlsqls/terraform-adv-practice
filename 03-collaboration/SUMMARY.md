# 03. 협업 워크플로 핵심 정리

목표 3(3a 버전 관리 · 3b 원격 state · 3c 자동화 · 3d 구성 간 데이터 공유)을 S1~S3 실습으로 복습합니다. 실습은 Terraform 1.6 기준입니다.

## 시나리오와 구현 위치

| 시나리오 | 주제 | 현재 코드 구성 |
|---|---|---|
| [S1 버전 제약과 lock](s1-version-constraints/README.md) | Terraform/provider/module 제약, lock 갱신과 플랫폼 해시 | 루트 구성과 `modules/labels/` 하위 모듈; `.terraform-version` 및 `.terraform.lock.hcl` |
| [S2 S3 원격 state](s2-remote-state/README.md) | 로컬 state 이전, DynamoDB 잠금, 자동화용 plan/apply 흐름 | `bootstrap/`은 버전 관리·암호화된 S3 state bucket과 DynamoDB 테이블을 준비하고, `app/`은 관리 대상 S3 object를 생성하는 별도 root. backend 설정 파일과 `ci.sh`는 과제에서 작성 |
| [S3 state 간 데이터 공유](s3-share-data/README.md) | `terraform_remote_state`, CLI workspace, 태그 기반 조회 | `network/` root가 VPC 정보를 출력하고, `app/` root가 네트워크 정보를 읽어 workspace별 EC2를 관리; backend 설정은 별도 HCL 파일 |

## 주요 구현 포인트

- S1의 lock 파일은 AWS 및 random provider 버전과 체크섬을 기록하며, lock은 provider에 적용되고 Registry 모듈 버전은 기록하지 않습니다.
- S2의 S3 backend 잠금은 DynamoDB 테이블을 사용합니다. `bootstrap/`을 먼저 적용해야 하며, 과제에서 `app/backend.hcl`과 `app/ci.sh`를 작성합니다. `app/` state를 옮긴 뒤에는 원격 state를 기준으로 plan/apply합니다.
- S3는 `terraform_remote_state`로 network root의 출력값을 읽고, dev/prod CLI workspace로 서로 다른 인스턴스 크기를 관리합니다. app security group은 태그 조회로 전환해 state 출력 전체에 대한 결합을 줄입니다.
- S2 backend와 S3의 두 backend는 코드와 backend HCL을 분리하는 부분 구성을 사용합니다. 경로와 잠금 테이블은 실습 README의 설정 지침을 따릅니다.

## 실행 순서

1. S1은 AWS 리소스 없이 버전 제약과 lock 파일을 다룹니다.
2. S2는 `bootstrap/`을 먼저 만들고 `app/`의 로컬 state를 S3로 이전합니다.
3. S3는 S2에서 만든 state bucket을 재사용합니다. 완료 후 app workspace를 prod, dev 순으로 정리하고 network와 bootstrap을 삭제합니다.

실제 과제, 채점 명령, 비용 및 정리 절차는 각 시나리오의 `README.md`에 있습니다. 해설은 각 `SOLUTION.md`를 참고하세요.
