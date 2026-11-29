**Tiếng Việt** · [English](#contributing-english)

# Đóng góp

Cảm ơn bạn đã quan tâm. Mọi trao đổi dùng tiếng Việt hoặc tiếng Anh đều được.

## Báo kết quả chạy game

Mở [issue mới](../../issues/new/choose) theo mẫu "Báo kết quả game". Ghi: tên game và vùng (mã đĩa như `SLUS-21575`),
máy (tên, chip), bản core, BIOS dùng (BIOS tự viết hay BIOS dump của bạn), thiết lập đã đổi, chạy tới đâu, tốc độ.
Nếu game đứng hoặc sập, kèm log của RetroArch (Settings → Logging, bật *Log to file*).

**Không** đính kèm BIOS của Sony, file game hay link tải chúng. Issue có những thứ đó sẽ bị xóa.

## Gửi bản vá

Repo này giữ thay đổi dưới dạng file `.patch` áp lên LRPS2 ở commit ghi trong `tools/build-android.ps1`.

1. `./tools/build-android.ps1 -Ndk <NDK> -SourceOnly` để có mã đã vá trong `external/lrps2`.
2. Sửa trong `external/lrps2`, dựng thử bằng `./tools/build-android.ps1 -Ndk <NDK>` (script áp lại bản vá từ đầu,
   nên hãy xuất thay đổi ra file trước): `git -C external/lrps2 diff > patches/0006-ten-ngan.patch`.
   Mỗi file vá chỉ chứa một thay đổi, so với trạng thái sau các bản vá có số nhỏ hơn.
3. Ghi trong pull request: sửa gì, đo trên máy nào, trước/sau ra sao, game nào đã thử.

Thay đổi cũng có ích cho LRPS2 gốc thì nên gửi thẳng lên [libretro/ps2](https://github.com/libretro/ps2) và theo quy tắc
trong `AGENTS.md` của repo đó (mã mới viết bằng C89, mỗi bản sửa kèm bài kiểm tra). Khi đã vào LRPS2, bản vá ở đây sẽ được bỏ.

## Giấy phép đóng góp

Đóng góp vào repo này theo GPL-3.0-or-later như phần còn lại của core. Đóng góp cho BIOS gửi ở repo
[gamecenter-ps2-bios](https://github.com/2ez4gcx/gamecenter-ps2-bios) (Apache-2.0).
Không gửi mã, dữ liệu hay thông tin lấy từ BIOS hoặc SDK của Sony.

---

# Contributing (English)

[Tiếng Việt](#đóng-góp) · **English**

Thanks for your interest. Vietnamese or English are both fine.

## Reporting how a game runs

Open a [new issue](../../issues/new/choose) with the "Game report" template. Include the game and region (disc code such
as `SLUS-21575`), device (name, chip), core version, BIOS used (the from-scratch one or your own dump), changed options,
how far it gets and how fast. For hangs and crashes, attach the RetroArch log (Settings → Logging, enable *Log to file*).

Do **not** attach Sony BIOS files, game files or links to them. Issues containing them will be deleted.

## Sending a patch

This repository keeps its changes as `.patch` files applied to LRPS2 at the commit set in `tools/build-android.ps1`.

1. `./tools/build-android.ps1 -Ndk <NDK> -SourceOnly` gives you the patched source in `external/lrps2`.
2. Edit in `external/lrps2` and test-build with `./tools/build-android.ps1 -Ndk <NDK>` (the script re-applies patches
   from scratch, so export your change first): `git -C external/lrps2 diff > patches/0006-short-name.patch`.
   Each patch holds one change, relative to the state after the lower-numbered patches.
3. In the pull request, say what it changes, which device you measured on, before/after numbers, and which games you tried.

Changes that also help upstream LRPS2 are best sent to [libretro/ps2](https://github.com/libretro/ps2) directly,
following that repository's `AGENTS.md` (new code in C89, every fix with a test). Once merged upstream, the patch here is dropped.

## Licensing of contributions

Contributions here are under GPL-3.0-or-later, like the rest of the core. BIOS contributions go to
[gamecenter-ps2-bios](https://github.com/2ez4gcx/gamecenter-ps2-bios) (Apache-2.0).
Never submit code, data or information taken from Sony's BIOS or SDK.
