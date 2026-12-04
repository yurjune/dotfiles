# Hammerspoon 입력 소스 관리

## [nvim.lua](nvim.lua)

Neovim에서 삽입 모드를 나오면 입력 소스를 저장하고 영어로 바꿔 일반 모드 명령을 입력할 수 있게 합니다.
일반 편집 버퍼에서 삽입 모드로 돌아오면 저장해 둔 입력 소스를 복원해 이전 언어로 계속 입력할 수 있습니다.
Neovim이 전환 시점을 정하고 `hs -c`로 요청을 보내면 Hammerspoon이 macOS 입력 소스의 저장·전환·복원을 처리합니다.

## [app-focus.lua](app-focus.lua)

지정된 앱으로 포커스가 옮겨오면 영어 입력 소스로 전환해 앱에 들어갈 때의 입력 상태를 맞춥니다.
전환 기준은 macOS 앱의 활성화입니다.

## [ghostty-hotkey.lua](ghostty-hotkey.lua)

Ghostty에서 지정된 단축키를 사용하면 영어 입력 소스로 전환하면서 키 입력을 Ghostty에 그대로 전달합니다.
단축키를 뗀 뒤에도 영어가 유지됩니다.

## [ghostty-control.lua](ghostty-control.lua)

한글 입력 중에도 Ghostty의 터미널 단축키를 쓸 수 있도록 기존 입력 소스를 저장하고 잠시 영어로 전환합니다.
단축키 사용을 마치면 저장한 입력 소스로 복원해 이전 언어로 계속 입력할 수 있습니다.

`Ctrl+Space`는 macOS에, `Ctrl+S`는 herdr에 맡깁니다. 영어로 전환한 뒤 `Ctrl`을 누른 채 `Cmd`나 `Alt`를 추가하면 복원을
취소합니다.

## [herdr.lua](herdr.lua)

Ghostty에서 Herdr 기본 세션의 pane 포커스가 바뀔 때마다 영어 입력 소스(ABC)로 전환합니다. 키보드나 마우스로
pane을 옮긴 뒤 영어로 바로 입력할 수 있으며, Ctrl 단축키를 떼어도 영어가 유지됩니다.
