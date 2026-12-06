# 와우 애드온 다운로드 페이지

https://heronoah.github.io/wow-addons-page/

포에버 클라이언트용으로 직접 만든 애드온을 받는 정적 페이지입니다.

## 구성

- `index.html` 페이지 본문
- `downloads/` 애드온 zip (`build.sh`가 만듭니다. 직접 고치지 않습니다)
- `build.sh` 애드온 폴더를 zip으로 묶습니다

## 애드온을 고쳤을 때 갱신

1. 애드온 원본은 비공개 저장소 `WoW-Addons`의 `Addons/`에 있습니다. 거기서 `./sync.sh export`를 실행해 게임 폴더의 최신판을 가져옵니다.
2. 이 저장소에서 `./build.sh`를 실행합니다. 원본 위치가 다르면 `ADDON_SRC=<경로> ./build.sh`로 지정합니다.
3. `git add -A && git commit -m "chore: 애드온 갱신" && git push`를 실행합니다.
4. 1~2분 뒤 페이지에 반영됩니다.

## 새 애드온 추가

`WoW-Addons/Addons/`에 애드온 폴더를 넣고 `./build.sh`를 다시 실행하면 개별 zip과 `all-my-addons.zip`에 자동으로 들어갑니다. 페이지에 버튼을 따로 넣으려면 `index.html`에 링크를 추가합니다.

## 주의

- 공개 저장소입니다. 설정(WTF)이나 채팅 기록, 다른 사람이 만든 애드온 본체를 넣지 않습니다.
- 갓존슨 프로필은 갓존슨 통합 애드온(`GodJohnsonGoldBorder`)이 먼저 설치되어 있어야 동작합니다.
