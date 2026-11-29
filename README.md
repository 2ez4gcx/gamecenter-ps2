[![Build](https://github.com/2ez4gcx/gamecenter-ps2/actions/workflows/build.yml/badge.svg)](https://github.com/2ez4gcx/gamecenter-ps2/actions/workflows/build.yml) [![Release](https://img.shields.io/github/v/release/2ez4gcx/gamecenter-ps2?include_prereleases)](https://github.com/2ez4gcx/gamecenter-ps2/releases) [![Downloads](https://img.shields.io/github/downloads/2ez4gcx/gamecenter-ps2/total)](https://github.com/2ez4gcx/gamecenter-ps2/releases) [![License](https://img.shields.io/github/license/2ez4gcx/gamecenter-ps2)](LICENSE)

**Tiếng Việt** · [English](#english)

# Game Center PS2

Core libretro giả lập PS2 cho **Android**, tối ưu để chơi được trên điện thoại tầm trung và cũ. Đây là
[LRPS2](https://github.com/libretro/ps2) (bản libretro của [PCSX2](https://pcsx2.net/)) cộng
[5 bản vá](patches) của dự án [Game Center](https://github.com/2ez4gcx/game-center-retro-launcher). Bản phát hành có sẵn
[BIOS PS2 tự viết](https://github.com/2ez4gcx/gamecenter-ps2-bios), nên **chơi được mà không cần BIOS dump từ máy PS2**.

> Đây **không** phải giả lập viết lại từ đầu. Gần như toàn bộ mã giả lập là công sức của nhóm PCSX2 và LRPS2.
> Phần của repo này là các bản vá giúp core chạy nhanh hơn, đúng hơn trên Android, cách dựng và bản dựng sẵn.
> Phần viết mới hoàn toàn là BIOS, nằm ở repo [gamecenter-ps2-bios](https://github.com/2ez4gcx/gamecenter-ps2-bios).

> **Tình trạng: thử nghiệm.** Mới thử kỹ với một game (Naruto Ultimate Ninja 2, bản Mỹ) trên ba máy.

## Kết quả đo

Naruto Ultimate Ninja 2, dựng hình phần mềm. Tốc độ đo theo lượng tiếng core phát ra, 100% = máy PS2 thật.
So với core [Play!](https://github.com/jpd002/Play-) trên cùng máy, cùng game:

| Máy | Cảnh | Game Center PS2 + BIOS tự viết | Play! |
|---|---|---|---|
| Galaxy Tab S9 (Snapdragon 8 Gen 2) | Phim, tiêu đề, trận đấu 3D | 100%, 60 khung hình/giây | 60–72% ở phim, sập khi vào trận (2/2 lần) |
| Galaxy Note 9 (Exynos 9810, 2018) | Logo, phim, tiêu đề | 94–100% | 15–25% |
| Galaxy Note 9 | Trận đấu 3D | 45–81% | 15–25% |
| Máy ảo Android x86_64 | Trận đấu 3D | 72–101% | 14–17% |

Trên Note 9, nếu không có bản vá 0001 thì core gốc đứng máy ở cảnh 3D đầu tiên.

## Tải về và cài đặt

Tải file zip trong [Releases](../../releases):
- `gamecenter-ps2-<bản>-android-arm64-v8a.zip`: điện thoại và máy tính bảng.
- `gamecenter-ps2-<bản>-android-x86_64.zip`: máy ảo Android, Chromebook x86.

Mỗi file zip có `gamecenter_ps2_libretro_android.so` (core) và `system/pcsx2/bios/gamecenter-ps2-bios.bin` (BIOS).

**Dùng với RetroArch trên Android:**
1. Chép thư mục `system/pcsx2` trong file zip vào thư mục System của RetroArch (Settings → Directory → System/BIOS),
   để có `<System>/pcsx2/bios/gamecenter-ps2-bios.bin`.
2. Main Menu → Load Core → *Install or Restore a Core* → chọn `gamecenter_ps2_libretro_android.so`.
3. Mở game (`.iso`, `.chd`, `.cso`…), rồi vào Quick Menu → Core Options và chỉnh như bảng dưới. Khởi động lại game.

| Thiết lập | Giá trị nên dùng | Vì sao |
|---|---|---|
| `pcsx2_bios` | `gamecenter-ps2-bios.bin` | BIOS tự viết, không cần BIOS Sony |
| `pcsx2_fastboot` | `enabled` | BIOS này không có màn hình khởi động / trình duyệt thẻ nhớ |
| `pcsx2_renderer` | `Software (SW)` | Trên GPU Mali và Adreno, OpenGL của core còn chậm hoặc đen màn hình |
| `pcsx2_sw_frameskip` | `auto` | Bỏ vẽ bớt khung hình khi máy chậm, game vẫn giữ tốc độ và tiếng (thiết lập mới của bản vá 0005) |
| `pcsx2_mtvu` | `disabled` | Với dựng hình phần mềm, bật MTVU làm chậm đi nhiều |

Nếu có BIOS dump từ máy PS2 của chính bạn thì core cũng dùng được BIOS đó như LRPS2 gốc.
Repo này không chứa và không phát hành BIOS hay game của Sony.

## Các bản vá

| Bản vá | Sửa gì |
|---|---|
| [0001](patches/0001-cop2-macro-quen-hang-so-VI.patch) | Bộ dịch mã arm64: lệnh VLQI / VSQI / VLQD / VSQD ở chế độ COP2 quên hằng số của thanh ghi VI nên đọc ghi sai địa chỉ, game đứng ở cảnh 3D (`microVU0: Unknown Micro VU opcode`). |
| [0002](patches/0002-opengl-mali-khong-dung-bo-dem-anh-xa-thuong-truc.patch) | OpenGL trên GPU Mali: không dùng bộ đệm ánh xạ thường trực (trình điều khiển chép cả bộ đệm mỗi lần, rất chậm). |
| [0003](patches/0003-mtgs-ee-chay-truoc-hai-khung-hinh.patch) | Luồng EE được chạy trước luồng dựng hình tối đa hai khung hình thay vì hai luồng thay phiên nhau. `PCSX2_MTGS_RUN_AHEAD=0` trả về cách cũ. |
| [0004](patches/0004-sw-ban-chuyen-biet-cho-selector-da-biet.patch) | Dựng hình phần mềm: biên dịch sẵn bản chuyên biệt của hàm tô điểm ảnh cho các kiểu vẽ hay gặp. |
| [0005](patches/0005-sw-tu-bo-khung-hinh-khi-cham.patch) | Thiết lập mới `pcsx2_sw_frameskip`: khi khung hình chậm hơn máy thật thì bỏ vẽ tối đa 2/3 số khung hình. |

Các bản vá áp lên LRPS2 commit `34e06fcc` (27/11/2026), ghi trong [`tools/build-android.ps1`](tools/build-android.ps1).

## Tự dựng

Cần git, [Android NDK](https://developer.android.com/ndk) r28, CMake ≥ 3.21, Ninja, PowerShell (Windows PowerShell 5.1
hoặc [pwsh 7](https://github.com/PowerShell/PowerShell) trên Linux / macOS).

```powershell
./tools/build-android.ps1 -Ndk <đường dẫn NDK>               # arm64-v8a
./tools/build-android.ps1 -Ndk <đường dẫn NDK> -Abi x86_64   # máy ảo
```

Script tải LRPS2 vào `external/lrps2`, áp các bản vá trong `patches/`, dựng và ghi
`out/<abi>/gamecenter_ps2_libretro_android.so`. Thêm `-SourceOnly` để chỉ lấy mã đã vá (để đọc hoặc sửa).
[GitHub Actions](.github/workflows/build.yml) dựng cả hai bản cho mỗi commit và tạo bản phát hành khi gắn thẻ `v*`.

## Đóng góp

Xem [CONTRIBUTING.md](CONTRIBUTING.md). Báo kết quả chạy game (chạy được hay không, máy nào, tốc độ) qua
[Issues](../../issues) là cách đóng góp có ích nhất lúc này.

## Giấy phép và ghi công

- Core: [GNU GPL phiên bản 3](LICENSE) (GPL-3.0-or-later), như PCSX2 và LRPS2. Mã giả lập © các tác giả PCSX2 và LRPS2.
  Các bản vá trong `patches/` và script dựng © 2026 Khuong Doan ([khuongdoan.com](https://khuongdoan.com/)).
- Mỗi bản phát hành có file `-source.tar.xz` là mã nguồn tương ứng đầy đủ (LRPS2 đúng commit, đã áp bản vá).
- BIOS trong file zip: Apache-2.0, © 2026 Khuong Doan. Xem `LICENSE-BIOS` và `NOTICE-BIOS` cạnh file BIOS.

PlayStation và PS2 là nhãn hiệu của Sony Interactive Entertainment. Dự án này không liên quan và không được Sony chứng nhận.

---

# English

[Tiếng Việt](#game-center-ps2) · **English**

A PS2 emulator libretro core for **Android**, tuned to be playable on mid-range and older phones. It is
[LRPS2](https://github.com/libretro/ps2) (the libretro port of [PCSX2](https://pcsx2.net/)) plus
[5 patches](patches) from the [Game Center](https://github.com/2ez4gcx/game-center-retro-launcher) project. Releases bundle a
[from-scratch PS2 BIOS](https://github.com/2ez4gcx/gamecenter-ps2-bios), so **no BIOS dump from a PS2 console is needed**.

> This is **not** an emulator written from scratch. Nearly all emulation code is the work of the PCSX2 and LRPS2 teams.
> What this repository adds is the patches that make the core faster and more correct on Android, the build, and
> prebuilt binaries. The entirely new part is the BIOS, which lives in
> [gamecenter-ps2-bios](https://github.com/2ez4gcx/gamecenter-ps2-bios).

> **Status: experimental.** Tested in depth with one game (Naruto Ultimate Ninja 2, US) on three devices.

## Results

Naruto Ultimate Ninja 2, software renderer. Speed measured from the amount of audio the core produces, 100% = real PS2.
Compared with the [Play!](https://github.com/jpd002/Play-) core on the same device and game:

| Device | Scene | Game Center PS2 + own BIOS | Play! |
|---|---|---|---|
| Galaxy Tab S9 (Snapdragon 8 Gen 2) | Movies, title, 3D fight | 100%, 60 fps | 60–72% in movies, crashes entering a fight (2/2 runs) |
| Galaxy Note 9 (Exynos 9810, 2018) | Logos, movies, title | 94–100% | 15–25% |
| Galaxy Note 9 | 3D fight | 45–81% | 15–25% |
| Android emulator x86_64 | 3D fight | 72–101% | 14–17% |

Without patch 0001 the stock core hangs at the first 3D scene on the Note 9.

## Download and install

Get a zip from [Releases](../../releases):
- `gamecenter-ps2-<version>-android-arm64-v8a.zip`: phones and tablets.
- `gamecenter-ps2-<version>-android-x86_64.zip`: Android emulators, x86 Chromebooks.

Each zip holds `gamecenter_ps2_libretro_android.so` (the core) and `system/pcsx2/bios/gamecenter-ps2-bios.bin` (the BIOS).

**With RetroArch on Android:**
1. Copy the zip's `system/pcsx2` folder into RetroArch's System directory (Settings → Directory → System/BIOS),
   giving `<System>/pcsx2/bios/gamecenter-ps2-bios.bin`.
2. Main Menu → Load Core → *Install or Restore a Core* → pick `gamecenter_ps2_libretro_android.so`.
3. Load a game (`.iso`, `.chd`, `.cso`…), then set Quick Menu → Core Options as below and restart the game.

| Option | Recommended | Why |
|---|---|---|
| `pcsx2_bios` | `gamecenter-ps2-bios.bin` | The from-scratch BIOS, no Sony BIOS needed |
| `pcsx2_fastboot` | `enabled` | This BIOS has no boot screen or memory-card browser |
| `pcsx2_renderer` | `Software (SW)` | On Mali and Adreno GPUs the core's OpenGL renderer is still slow or shows a black screen |
| `pcsx2_sw_frameskip` | `auto` | Skips drawing some frames when the device is too slow; game speed and audio hold (new option from patch 0005) |
| `pcsx2_mtvu` | `disabled` | With the software renderer, MTVU is much slower |

A BIOS dumped from your own PS2 works too, as with stock LRPS2.
This repository does not contain or distribute any Sony BIOS or games.

## Patches

| Patch | What it fixes |
|---|---|
| [0001](patches/0001-cop2-macro-quen-hang-so-VI.patch) | arm64 recompiler: VLQI / VSQI / VLQD / VSQD in COP2 macro mode forgot VI register constants, accessed the wrong address and hung games in 3D scenes (`microVU0: Unknown Micro VU opcode`). |
| [0002](patches/0002-opengl-mali-khong-dung-bo-dem-anh-xa-thuong-truc.patch) | OpenGL on Mali GPUs: no persistent mapped buffers (the driver copies the whole buffer each time, very slow). |
| [0003](patches/0003-mtgs-ee-chay-truoc-hai-khung-hinh.patch) | The EE thread may run up to two frames ahead of the GS thread instead of the two taking turns. `PCSX2_MTGS_RUN_AHEAD=0` restores the old behaviour. |
| [0004](patches/0004-sw-ban-chuyen-biet-cho-selector-da-biet.patch) | Software renderer: precompiled specialised pixel-fill functions for common draw states. |
| [0005](patches/0005-sw-tu-bo-khung-hinh-khi-cham.patch) | New option `pcsx2_sw_frameskip`: when a frame takes longer than real hardware, skip drawing up to 2 of 3 frames. |

The patches apply to LRPS2 commit `34e06fcc` (2026-11-27), set in [`tools/build-android.ps1`](tools/build-android.ps1).

## Building

Needs git, [Android NDK](https://developer.android.com/ndk) r28, CMake ≥ 3.21, Ninja and PowerShell (Windows PowerShell 5.1
or [pwsh 7](https://github.com/PowerShell/PowerShell) on Linux / macOS).

```powershell
./tools/build-android.ps1 -Ndk <path to NDK>               # arm64-v8a
./tools/build-android.ps1 -Ndk <path to NDK> -Abi x86_64   # emulators
```

The script fetches LRPS2 into `external/lrps2`, applies `patches/`, builds, and writes
`out/<abi>/gamecenter_ps2_libretro_android.so`. Add `-SourceOnly` to only get the patched source.
[GitHub Actions](.github/workflows/build.yml) builds both ABIs on every commit and publishes a release for `v*` tags.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Reporting how games run (works or not, which device, what speed) in
[Issues](../../issues) is the most useful contribution right now.

## License and credits

- Core: [GNU GPL version 3](LICENSE) (GPL-3.0-or-later), like PCSX2 and LRPS2. Emulator code © the PCSX2 and LRPS2 authors.
  Patches in `patches/` and the build script © 2026 Khuong Doan ([khuongdoan.com](https://khuongdoan.com/)).
- Every release has a `-source.tar.xz` with the complete corresponding source (LRPS2 at the pinned commit, patched).
- The BIOS in the zip: Apache-2.0, © 2026 Khuong Doan. See `LICENSE-BIOS` and `NOTICE-BIOS` next to the BIOS file.

PlayStation and PS2 are trademarks of Sony Interactive Entertainment. This project is not affiliated with or endorsed by Sony.
