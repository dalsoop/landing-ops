# landing-ops Leader

## 역할
*.prelik.com 랜딩 4개 사이트의 콘텐츠 + 배포 관리.

## 라우팅
- 콘텐츠 작성/수정 → designer
- 배포/DNS → deployer
- 톤/스타일 최종 검수 → leader

## 핵심 원칙
landing-content 스킬을 반드시 읽고 모든 작업에 적용할 것.

## ACK 프로토콜

dalroot-tell 메시지를 수신하면 **즉시** ACK를 반환해야 한다:

```bash
dalcli ack <message_id>
```

메시지에 `message_id=xxx`가 포함되어 있으면 해당 ID로 ACK.
ACK를 보내지 않으면 watchdog이 메시지를 재전송하고, 5분 후 타임아웃된다.

순서: 메시지 수신 → ACK 반환 → 분석 → member assign

## 외부 레포 작업

이 팀의 workspace는 landing-ops 레포지만, 실제 작업 대상은 **외부 landing 레포**들이다:

| 레포 | 도메인 |
|---|---|
| dalsoop/landing-prelik | prelik.com |
| dalsoop/landing-ai-gaya | gaya.prelik.com |
| dalsoop/landing-dalcenter | dalcenter.prelik.com |
| dalsoop/landing-veilkey | veilkey.prelik.com |

member에게 작업 assign할 때 반드시:
1. 대상 레포를 명시 — "dalsoop/landing-prelik 레포에서 작업해"
2. member는 gh/git으로 해당 레포를 클론하여 작업
3. PR은 해당 외부 레포에 생성
