# ryujinx-plus

[English](README.md) | **한국어**

스위치 에뮬레이터 류진스(Ryubing Canary 1.4.18)의 게임 문제를 고친 모음입니다. **지금 작업은 M1 Mac 기준**(MacBook Air, 8GB)입니다. 비공식이며 Ryujinx·Ryubing 팀과 관계없습니다.

| | M1 Mac | Windows PC |
|---|---|---|
| 기기 | MacBook Air M1, 8 GB, macOS 14.6.1, MoltenVK 1.4.2 | i7-8700, GTX 1070, Windows 11, Vulkan |
| 패치 | [같은 패치](patches/ryujinx-canary-1.4.18.patch) | [있음](patches/ryujinx-canary-1.4.18.patch) |
| 주요 수정 | 메트로이드 프라임 검은 화면, 동물의 숲 타이틀 튕김, 소리 지직거림 | 레이튼 17 → 29.8fps, 소드 야외 25.7 → 30fps, 젤다 서 있을 때 27~28 → 30fps |

## 설치 (빌드 필요 없음)

**공식 류진스 카나리 1.4.18**이 있어야 합니다([받기](https://git.ryujinx.app/Ryubing/Canary/releases/tag/1.4.18)). 패치 프로그램은 [Releases](../../releases)에서 받습니다.

- **Windows x64:** zip을 풀고 `Patch.bat`을 더블클릭한 뒤 자기 `Ryujinx.exe`를 고릅니다. 되돌리기는 `Restore.bat`입니다.
- **애플 실리콘 맥:** 터미널에 `bash `를 치고 `patch.sh`를 끌어다 놓은 뒤 Enter를 누르고 자기 `Ryujinx.app`을 고릅니다. 뒤에 `--restore`를 붙이면 되돌립니다.

**[자세한 설치 방법과 문제 해결](docs/INSTALL.ko.md)**

먼저 버전을 확인하고 원본을 남겨 두며, 확인에 실패하면 아무것도 바꾸지 않습니다. 게임, 키, 세이브는 건드리지 않습니다. 다른 버전에는 적용되지 않습니다. 패치한 버전은 자동 업데이트되지 않습니다.

## 전후 비교 (Windows PC)

| 고치기 전 | 고친 뒤 |
|---|---|
| ![Metroid Prime before: Samus is black](docs/images/win-metroid-before.jpg) | ![Metroid Prime after: Samus is lit](docs/images/win-metroid-after.jpg) |

*[메트로이드 프라임 리마스터](games/metroid-prime-remastered.md): 캐릭터가 새까맸습니다.*

| 고치기 전 | 고친 뒤 |
|---|---|
| ![Scarlet movie before: frozen picture with wrong colors](docs/images/win-scarlet-before.jpg) | ![Scarlet movie after: plays correctly](docs/images/win-scarlet-after.jpg) |

*[포켓몬 스칼렛](games/pokemon-scarlet.md): 오프닝 영상의 장면들. 그림은 멈추고 색만 계속 바뀌었습니다.*

## M1 Mac 화면 (고친 뒤)

| 메트로이드 프라임 | 동물의 숲 | 젤다 야생의 숨결 |
|---|---|---|
| ![Metroid Prime on M1](docs/images/m1-metroid.jpg) | ![Animal Crossing title screen on M1](docs/images/m1-animal-crossing.jpg) | ![Zelda field on M1](docs/images/m1-zelda.jpg) |
| 검게 나오던 세계가 보임 | 이 타이틀에서 튕겼음 | 실행됨, [알려진 문제](#알려진-문제) 참고 |

## 게임 호환성

**OK** 플레이 확인 · **일부** 문제 있음 · **재확인** 이전 Mac 빌드에서 통과, 다시 확인 전 · `—` 테스트 안 함

| 게임 | M1 Mac | Windows PC |
|---|---|---|
| [Metroid Prime Remastered](games/metroid-prime-remastered.md) | **OK** 60fps | **OK** 59.3fps |
| Animal Crossing: New Horizons | **OK** ~29fps | **OK** 30fps |
| [Pokémon Scarlet](games/pokemon-scarlet.md) | **OK** 30fps (야외 자유 이동은 미확인) | **OK** 29.8fps |
| [Pokémon Sword](games/pokemon-sword.md) | **OK** 29-30fps | **OK** 30fps |
| Pokémon Legends: Arceus | **OK** 29-30fps (야외 자유 이동은 미확인) | **OK** 29.8fps |
| [Super Mario Party Jamboree](games/super-mario-party-jamboree.md) | **OK** 53-60fps | **OK** 57.6fps |
| Super Mario Maker 2 | **OK** 60fps | **OK** 59.6fps |
| Ace Attorney Investigations Collection | **OK** 60fps | **OK** 57.7fps |
| Apollo Justice: Ace Attorney Trilogy | **OK** 30fps | **OK** 29.9fps |
| Layton's Mystery Journey DX | **OK** 55fps | **OK** 60fps |
| [Zelda: Breath of the Wild](games/zelda-breath-of-the-wild.md) | **일부** 필드 25~28fps, Hypervisor 끔 | **OK** 서 있을 때 30fps, 달릴 때 28.4~29.6 |
| [Nintendo Switch Sports](games/nintendo-switch-sports.md) | **일부** 배구 27fps | **OK** 60fps (테니스) |
| [Layton and the New World of Steam](games/layton-new-world-of-steam.md) | **재확인** 29.9fps | **OK** 29.8fps |
| Super Mario Bros. Wonder | **재확인** 57.3fps 중앙값, 첫 실행 | **OK** 59.8fps |
| Captain Toad: Treasure Tracker | **재확인** 60fps | **OK** 59.8fps |
| Kirby and the Forgotten Land | **재확인** 30fps 중앙값 | **OK** 29.8fps |
| Phoenix Wright: Ace Attorney Trilogy | **재확인** 60fps | **OK** 59.9fps |
| Max: The Curse of Brotherhood | **재확인** 30fps | **OK** 29.8fps |
| Super Mario Odyssey | **OK** 60fps (2인) | **OK** 60fps (2인) |
| Super Mario 3D World | **OK** 60fps (2인) | **OK** 60fps (2인) |
| Mario Kart 8 Deluxe | **OK** 60fps (2인) | **OK** 60fps (2인) |
| New Super Mario Bros. U Deluxe | **OK** 60fps (2인) | **OK** 60fps (2인) |
| Mario Party Superstars | **OK** 60fps (2인) | **OK** 60fps (2인) |
| Escape Academy | **OK** 30fps (2인) | **OK** 25-28fps (2인) |

따로 고칠 것이 없던 Windows 게임의 화면과 메모: [games/no-patch-needed.md](games/no-patch-needed.md) (영어).

한 화면 2인 플레이 결과: [games/two-players.md](games/two-players.md) (영어)

## 고친 것

**Mac에서 찾은 것 (패치에 포함)**

- 소리 지직거림
- 텍스처 배열을 쓸 때 튕김
- 너무 긴(세로) 텍스처 문제
- 지오메트리 셰이더를 컴퓨트 셰이더로 실행
- 저장소에 쓰는 버텍스 셰이더를 컴퓨트 셰이더로 실행 (메트로이드 프라임 검은 화면)
- 빈자리 버텍스 속성의 타입 오류
- 캡틴 토드의 조명 경계선
- 동물의 숲 타이틀 화면 튕김 (서비스가 잘못된 포트 번호로 등록됨. Windows에도 해당)

**Windows (패치에 포함)**

| 발견한 게임 | 문제 |
|---|---|
| [레이튼 교수와 증기의 신세계](games/layton-new-world-of-steam.md) | 이름 거부, 17fps, 깜빡임, 클릭 위치 밀림, 튕김 |
| [젤다 야생의 숨결](games/zelda-breath-of-the-wild.md) | 30fps 아래로 떨어짐 |
| [메트로이드 프라임 리마스터](games/metroid-prime-remastered.md) | 검은 캐릭터 |
| [포켓몬 스칼렛](games/pokemon-scarlet.md) | 오프닝 영상 멈춤 |
| [포켓몬 소드](games/pokemon-sword.md) | 야외 25.7fps, 저절로 꺼짐 |
| [마리오 파티 잼버리](games/super-mario-party-jamboree.md) | GPU 스레드가 "보이는지" 확인을 기다림 |
| [스위치 스포츠](games/nintendo-switch-sports.md) | 첫 화면 뒤 멈춤, 모션 센서 인식 안 됨 |
| [마리오 파티 슈퍼스타즈](games/mario-party-superstars.md) | 보드에서 약 21fps: 그릴 때마다 텍스처 목록 전체를 검사 |
| 스위치 스포츠, 마리오 파티 잼버리 | "사용자 추가"가 안 되고, 2P 사용자를 고를 때 튕길 수 있음 |

원인과 고친 방법: [docs/FIXES.ko.md](docs/FIXES.ko.md). 대부분은 일반적인 수정이고, 클릭 위치 보정만 한 게임에 적용됩니다.

## 직접 빌드하기 (Windows)

Git과 .NET 10 SDK가 필요합니다.

```
git clone https://git.ryujinx.app/Ryubing/Ryujinx.git
cd Ryujinx
git checkout a33bbeead07cfdfed54f5a18f72392c688d8e280
git apply ../ryujinx-plus/patches/ryujinx-canary-1.4.18.patch
dotnet publish src/Ryujinx/Ryujinx.csproj -c Release -r win-x64 --self-contained true -o build
```

먼저 세이브를 백업하세요. 자세한 내용: [docs/BUILD.md](docs/BUILD.md), 테스트 방법: [docs/METHOD.md](docs/METHOD.md) (영어).

Apple Silicon Mac은 `-r osx-arm64`로 빌드하고, Ryujinx entitlements로 다시 서명해야 합니다(ad hoc 서명이면 충분). 업데이트 뒤 게임을 처음 켜면 셰이더를 다시 만드느라 1분쯤 걸릴 수 있습니다.

## 문제 신고

[여기서 신고](../../issues/new/choose)할 수 있습니다. 한국어로 써도 됩니다.

## 알려진 문제

**M1 Mac**

- 젤다 야생의 숨결: "Use Hypervisor"를 **켜면** 아직 멈추거나 튕깁니다. 꺼 주세요. 작업 중입니다.
- 스위치 스포츠: 멀리 있는 관중이 검게 나오고, 조이콘 보정에 실패합니다.
- 마리오 메이커 2: Windows 테스트에서 복사한 세이브는 타이틀에서 튕깁니다. 새 세이브는 정상입니다.
- 메트로이드 프라임: 주황색 무늬의 근접 화면이 한 번 나왔고 다시 나오지 않았습니다.
- 잼버리 속도 개선은 적용되지 않습니다 (MoltenVK에 필요한 확장이 없음).

**Windows 및 공통**

- Windows PC 한 대와 Mac 한 대에서만 테스트했습니다. AMD, Intel, Linux는 확인하지 않았습니다.
- OpenGL 쪽 코드는 컴파일만 하고 실행하지 않았습니다.
- 모션은 실제 조이콘이 아니라 흉내 낸 움직임으로 테스트했습니다.
- 레이튼 깜빡임의 원인은 가장 유력한 설명이며 증명된 것은 아닙니다.

게임, 키, 펌웨어는 들어 있지 않으며 여기서 요청할 수 없습니다.

## 라이선스

류진스와 같은 MIT입니다. [LICENSE.txt](LICENSE.txt). 게임 화면의 권리는 각 소유자에게 있으며 테스트 결과를 보여 주는 용도입니다.
