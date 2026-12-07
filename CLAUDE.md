# wow-addons-page

포에버 클라이언트용으로 직접 만든 애드온을 zip으로 내려받는 정적 페이지이다. GitHub Pages(https://heronoah.github.io/wow-addons-page/)로 서비스한다.

## 상태
- 마지막 커밋: 2026-12-06
- 진행 중

## 스택
- 정적 HTML (`index.html`)
- bash 스크립트로 zip 생성

## 실행
```bash
./build.sh                    # 애드온 폴더를 downloads/ 의 zip 으로 묶는다
ADDON_SRC=<경로> ./build.sh   # 원본 위치가 다를 때
```

## 구조
- `index.html` — 페이지 본문
- `downloads/` — 애드온 zip (`build.sh` 가 만든다)
- `build.sh` — 애드온 폴더를 개별 zip 과 `all-my-addons.zip` 으로 묶는다

## 규칙
- `downloads/` 의 zip 은 직접 고치지 않고 `build.sh` 로 다시 만든다.
- 애드온 원본은 비공개 저장소 WoW-Addons 의 `Addons/` 에 있다.
- 공개 저장소이다. 설정(WTF)과 채팅 기록, 다른 사람이 만든 애드온 본체를 넣지 않는다.
- 새 애드온 버튼은 `index.html` 에 링크를 직접 추가한다.
