Google Colab CLI 설치 도구 — 한국어 안내
======================================

대상
----
이 파일은 Google Colab 웹사이트가 아니라 공식 Google Colab CLI
(google-colab-cli) 설치 도우미입니다.

공식 프로젝트:
https://github.com/googlecolab/google-colab-cli

현재 공식 지원 운영체제
------------------------
- macOS: 지원
- Linux: 지원
- Windows: 공식 미지원

설치
----
macOS:
1. install-colab-cli-macos.command 파일을 더블 클릭합니다.
2. Terminal이 열리면 설치가 진행됩니다.
3. 설치 완료 후 Terminal에서 `colab version`을 실행해 확인합니다.

Linux:
1. 터미널에서 이 폴더로 이동합니다.
2. `bash install-colab-cli-linux.sh`를 실행합니다.
3. 설치 완료 후 `colab version`을 실행해 확인합니다.

설치 방식
---------
설치 스크립트가 uv가 없는 경우 공식 uv 설치 스크립트를 실행한 뒤,
다음 명령으로 PyPI의 공식 패키지를 설치합니다.

uv tool install --upgrade google-colab-cli

직접 설치하려면
---------------
uv tool install google-colab-cli
또는
pip install google-colab-cli

빠른 시작
---------
colab new
echo 'print("Hello from Google Colab!")' | colab exec
colab stop

주의
----
- 브라우저는 다운로드한 파일을 사용자 동의 없이 자동 실행하지 않습니다.
  다운로드한 스크립트를 직접 실행해야 합니다.
- Windows는 공식 프로젝트에서 아직 지원하지 않습니다.
- Colab CLI는 원격 Colab 런타임을 생성하고 사용할 수 있습니다.
  런타임 생성 및 사용에는 계정 자격/권한 및 사용 조건이 적용됩니다.
- 이 설치 도우미는 Google 공식 배포물이 아닙니다. 패키지는 공식 PyPI에서
  내려받으며, 설치 전에 스크립트 내용을 확인할 수 있습니다.
- 라이선스: 공식 프로젝트 Apache-2.0
