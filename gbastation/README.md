# WoPlay · Flycast

Switch 上请通过支持进程句柄的 Homebrew Loader 启动 WoPlay，再从游戏库进入游戏。直接打开核心 NRO 时可能缺少动态重编译所需的进程句柄。

Switch 的游戏目录为 `WoPlay/roms/dc`、`WoPlay/roms/naomi` 和 `WoPlay/roms/atomiswave`。固件分别放在 `WoPlay/bios/dreamcast`、`WoPlay/bios/naomi` 和 `WoPlay/bios/atomiswave`。DC 使用外部 BIOS 时需要 dc_boot.bin，街机分别需要 naomi.zip 和 awbios.zip。

按 ZL + ZR 打开 Switch 暂停菜单，按右摇杆 + A 或 B 快速保存或读取第一档。即时存档保留 .stateN、.png 和 .disc，合并游戏使用会话中的主盘文件名。按游戏分配的 VMU 和街机 EEPROM 使用游戏存档目录，共用 VMU 按本地玩家和机种分开。纹理位于 `WoPlay/system/flycast/textures/<游戏 ID>`。Windows 通过 WoPlay 的桌面宿主启动，按 F1 打开菜单，使用独立 .state 存档。

## 构建

在仓库根目录初始化递归子模块。在 devkitPro 环境中运行 `bash gbastation/build-switch.sh`。使用 SDK 的 native/package.py 打包 build_tico/tico-flycast.nro。Windows 使用 MinGW64。

```bash
cmake -G Ninja -S . -B build/wo-win -DLIBRETRO=ON -DWOPLAY_DESKTOP_BIOS=ON -DCMAKE_BUILD_TYPE=Release
cmake --build build/wo-win
cmake -G Ninja -S woplay-sdk/tools/cores/native -B build/desktop -DCMAKE_BUILD_TYPE=Release
cmake --build build/desktop --target woplay-desktop flycast_woplay
```

使用 SDK 的 native/windows_package.py，传入 woplay-desktop.exe、flycast_libretro.dll、RetroArch 运行环境与许可文件。启动时需要前端 assets 目录。
