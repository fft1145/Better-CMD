<div align="center">

# Better CMD · bcmd

**Windows 增强命令行工具 / An enhanced command-line tool for Windows**

> 由 **fft 工作室 - Fungame Craft 总项目组** 开发
> Developed by **fft Studio - Fungame Craft Main Project Group**

**版本 / Version:** `v26.10.2`

<https://fgame12.netlify.app>

</div>

---

## 📖 项目简介 / Overview

**中文**

Better CMD（简称 **bcmd**）是对 Windows 原生 `cmd` 的全面增强重写，使用 **C++17** 编写、单文件可编译，同时提供三种使用方式：

- **传统控制台模式** — 保留 cmd 习惯命令，输入即用；
- **Win32 GUI 按钮界面** — 把常用命令做成可视化按钮，鼠标点选即可执行，零学习成本；
- **Web 界面** — 启动内嵌 HTTP 服务器，浏览器中操作并实时同步到本地电脑，界面现代、可自定义。

**English**

Better CMD (short for **bcmd**) is a complete re-implementation and enhancement of the native Windows `cmd`. Written in **C++17** and compilable from a single source file, it offers three ways to work:

- **Traditional console mode** — keeps familiar cmd commands, type and run;
- **Win32 GUI button interface** — turns common commands into clickable buttons, zero learning curve;
- **Web interface** — spins up a built-in HTTP server; operate in the browser and sync actions to your local machine in real time, with a modern, customizable UI.

---

## ✨ 功能特性 / Features

Better CMD 内置 **100+ 条命令**，覆盖文件、网络、系统、进程、媒体、加密、抓包等场景。
Better CMD ships with **100+ commands** covering files, networking, system, processes, media, cryptography, packet capture, and more.

| 类别 / Category | 命令示例 / Example commands |
| --- | --- |
| 文件 / 目录 · File / Dir | `dir` `cd` `md` `rd` `del` `copy` `move` `ren` `type` `tree` `find` `more` `sort` `fc` |
| 网络 · Network | `ping` `tracert` `nslookup` `ipconfig` `netstat` `route` `arp` `getmac` `whois` `dig` `portscan` `ssh` `wget` `httpserver` `proxy` |
| 系统 / 进程 · System / Process | `systeminfo` `tasklist` `taskkill` `shutdown` `chkdsk` `vol` `service` `startup` `hwinfo` `sysmon` `diskusage` `procmon` `schedule` `logview` |
| 计算与编码 · Math / Encoding | `calc` `rand` `scicalc` `base64` `md5` `sha256` `uuid` `passgen` `checksum` `hexdump` `json` `regex` `convert` |
| 媒体 / 实用工具 · Media / Utilities | `screenshot` 截图 · screenshot、`record` 录音 · record、`picture` 截图录屏、`translate` 翻译 · translate、`weather` 天气 · weather、`colorpick` 取色、`qrcode` 二维码 · QR code、`barcode` 条形码、`vcard` 名片、`osk` 屏幕键盘、`rdp` 远程桌面、`ftp`、`sql` (SQLite)、`sendmail` 邮件、`chat` 聊天、`ai` AI 对话 |
| 文本处理 · Text processing | `split` 分割、`merge` 合并、`wc` 统计、`linesort` 行排序、`uniq` 去重、`dirdiff` 目录比较、`tail` `head` |
| 压缩 / 加密 · Archive / Crypto | `zip` `unzip` `encrypt` `decrypt` `sync` 同步 |
| 抓包 · Packet capture | `BP`（基于 pktmon，需管理员 / based on pktmon, requires admin） |
| 其他 · Others | `clip` 剪贴板、`timer` 倒计时、`todo` 任务、`notes` 笔记、`alias` 别名、`bench` 性能测试、`ide` / `edit` 用 IDE 打开、`author` 关于、`help` 帮助、`exit` 退出 |

> ⚠️ 危险命令（如 `format`）已被显式拦截阻止，避免误操作。
> Dangerous commands such as `format` are explicitly blocked to prevent accidents.

---

## 🔐 授权与防盗版机制 / Authorization & Anti-Piracy

**中文**

本程序**必须先运行前置文件 `bcmd_prerequisite_files.exe`**，再启动主程序 `bcmd.exe`：

1. 前置文件读取本机 IP + 当日日期，生成一个**随机密钥**并写入本地 `miyao.txt`；
2. 密钥格式为 `fftstudio-fgamecc-<日期>-<随机段>-<IP>`；
3. 程序退出 / 窗口关闭 / Ctrl+C 时自动删除该密钥文件；
4. 密钥同时存于**服务端**，主程序启动时联网校验；
5. 密钥每次随机生成，作者本人亦无法预知；作者持有的「万能密钥」仅在其 IP 下生效。

> 因此**请勿尝试解包逆向**——没有合法密钥将无法通过校验。

**English**

You **must run the prerequisite file `bcmd_prerequisite_files.exe` first**, then launch the main program `bcmd.exe`:

1. The prerequisite reads the local IP + the current date, generates a **random key**, and writes it to a local file `miyao.txt`;
2. The key format is `fftstudio-fgamecc-<date>-<random>-<IP>`;
3. The key file is automatically deleted when the program exits / the window closes / on Ctrl+C;
4. The key is also stored **server-side**, and the main program verifies it online at startup;
5. The key is regenerated randomly each time — even the author cannot predict it. The author's "master key" only works under the author's IP.

> Therefore **do NOT attempt to unpack or reverse-engineer** the files — without a valid key, verification will fail.

---

## 📁 目录结构 / Directory Structure

```text
BetterCMD/
├── bcmd.cpp / bcmd.exe / bcmd.rc / bcmd.res / bcmd.ico   # 主程序源码与可执行文件 / Main source & executable
├── build_main.bat                                        # 主程序编译脚本 / Build script for main program
├── gui.html                                              # Web 界面 / Web UI (no recompile needed)
├── miyao.txt                                             # 运行时生成的密钥文件 / Runtime-generated key file
├── .vscode/                                              # 编辑器配置 / Editor config
├── BetterCMD/project/
│   ├── bcmd_prerequisite_files.cpp / .exe                # 前置文件：生成随机密钥 / Prerequisite: generates the key
│   └── ...
└── 使用教程/                                              # 中文版 / English 使用说明 · Tutorials (ZH / EN)
```

---

## 🛠️ 编译方式 / Build (MinGW / MSYS2)

```bash
# 前置文件 / Prerequisite
g++ -std=c++17 -static -O2 bcmd_prerequisite_files.cpp -o bcmd_prerequisite_files.exe

# 主程序 / Main program
g++ -std=c++17 -mwindows -O2 -static -static-libstdc++ -static-libgcc bcmd.cpp bcmd.res -o bcmd.exe \
    -lws2_32 -liphlpapi -lpsapi -lwinhttp -lshlwapi -lwinmm -lcomctl32 \
    -lgdi32 -luser32 -ladvapi32 -lshell32 -lpowrprof -lwtsapi32 -ldwmapi
```

- **中文**：调试时去掉 `-mwindows` 即可看到控制台输出。日志位于 `logs/bcmd_gui.log`。
- **English**: Remove `-mwindows` for debugging to see console output. Logs are written to `logs/bcmd_gui.log`.

> 💡 修改 `gui.html` 无需重新编译 exe——它是独立文件，放在 exe 同目录即可。
> 💡 Editing `gui.html` needs no recompile — it is a standalone file placed next to the exe.

---

## 🚀 使用步骤 / Usage

**中文**

1. 先运行 `bcmd_prerequisite_files.exe` 获取密钥；
2. 再运行 `bcmd.exe` 启动主程序；
3. 选择运行模式：
   - **传统控制台**：输入命令（如 `help`）即可；
   - **Win32 GUI**：点选按钮执行常用命令；
   - **Web 界面**：在浏览器中操作，操作实时同步到本地电脑；
4. 输入 `help` 查看全部命令，或直接点击界面按钮操作。

**English**

1. Run `bcmd_prerequisite_files.exe` first to obtain the key;
2. Then run `bcmd.exe` to launch the main program;
3. Choose a mode:
   - **Console**: just type a command (e.g. `help`);
   - **Win32 GUI**: click buttons to run common commands;
   - **Web UI**: operate in the browser, actions sync to your local machine in real time;
4.类型`help` to list all commands, or simply click the UI buttons.

---

## 💻 平台 / Platform

- **中文**：仅支持 **Windows**（依赖 Win32 API / WinHTTP / pktmon 等）。
  目前的项目文件（exe）仅支持 **x64 Windows 系统**，其他系统请自行编译。
- **English**: **Windows only** (relies on Win32 API / WinHTTP / pktmon, etc.).
  The current binaries (exe) only support **x64 Windows**; other systems should compile from source.

---

## 👤 作者 / Author

**fft 工作室 - Fungame Craft 总项目组**
fft Studio - Fungame Craft Main Project Group

🌐 <https://fgame12.netlify.app>

---

## 📜 许可 / License

- **中文**：本项目为开源软件。
- **English**: This is open-source software.
