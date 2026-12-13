# 04. 모듈 핵심 정리

목표 4(4a 모듈 작성 · 4b 모듈 사용 · 4c 모듈 리팩터링과 버저닝 · 4d 기존 구성의 모듈 전환)를 S1~S3 실습으로 복습합니다. AWS 실습은 Terraform 1.6 기준입니다.

## 시나리오와 구현 위치

| 시나리오 | 주제 | 현재 코드 구성 |
|---|---|---|
| [S1 루트 구성 리팩터링](s1-refactor-into-module/README.md) | 기존 EC2, SG, 규칙을 재사용 모듈로 이동하고 여러 인스턴스 생성 | 루트 시작 구성은 `main.tf`; 완성 모듈은 `solution/modules/web-server/`의 `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf` |
| [S2 Registry 모듈](s2-registry-modules/README.md) | 공개 S3 bucket 모듈의 버전·입력·출력 사용 | 루트 시작 구성 및 완성 예시는 `main.tf`, `solution/main.tf`; Registry 모듈 출력으로 S3 object 연결 |
| [S3 모듈 버저닝](s3-module-versioning/README.md) | Git 태그 기반 모듈 배포와 MINOR/MAJOR 변경 | `setup.sh`가 로컬 `module-repo`와 consumer 구성을 준비하며, Terraform 소비자 구성은 `consumer/`에 위치 |

## 주요 구현 포인트

- S1의 완성 구성은 루트 리소스를 `module.web` 호출로 옮기고 `for_each`로 blue/green 인스턴스를 만듭니다. `moved` 블록이 기존 루트 리소스 주소를 blue 모듈 주소로 연결해 기존 인스턴스 교체를 방지합니다.
- 재사용 모듈은 `provider` 블록을 직접 선언하지 않고, 입력 변수와 출력으로 호출자와 인터페이스를 구성합니다.
- S2는 `terraform-aws-modules/s3-bucket/aws`를 사용하고 버킷 출력값을 object 리소스와 출력에 연결합니다. 모듈 버전은 `version` 인자로 제한합니다.
- S3는 로컬 Git 모듈 저장소의 태그를 `source`의 `ref`로 고정합니다. MINOR 변경의 주소 이동은 모듈 내부 `moved` 블록으로 처리하고, 입력 이름을 바꾸는 MAJOR 변경은 새 인터페이스로 업그레이드합니다.

시작 구성과 완성 구성은 과제 풀이를 위해 분리되어 있습니다. 정확한 수정 과제, 기대 plan, 채점 명령, 리소스 정리 방법은 각 시나리오의 `README.md` 및 `SOLUTION.md`를 참고하세요.
