# testqianrushi

最简单的 C 语言入门程序（本仓库只放代码，嵌入式资料/固件/手册不进 git）。

## 目录结构

```
qianrushi/                ← 本机仓库根（= 桌面「嵌入式」文件夹）
├── c/                    ← 所有 C 源码放这里
│   ├── studio.c          Hello World
│   └── test.c            练习：输出两行文本
├── Makefile              一条命令编译/运行/清理
├── README.md
└── .gitignore
```

## 编译运行

方式一（make，推荐）：

```bash
cd ~/Desktop/qianrushi
make            # 编译全部（生成 c/studio、c/test）
make run        # 运行 c/studio
make run-test   # 运行 c/test
make clean      # 删掉编译产物
```

方式二（clang 直接来）：

```bash
cd ~/Desktop/qianrushi
clang -Wall -Wextra -o c/studio c/studio.c
./c/studio
```

输出：

```
Hello, world!
This is a test program.
```

## 日常提交流程

本机已配置好：全局身份、SSH 密钥（`~/.ssh/id_ed25519`，已加入 GitHub 账号）、`main` 上游分支，`git push` 不会再要密码。

```bash
cd ~/Desktop/qianrushi
git status                  # 先看改了什么
git add -A
git commit -m "改了什么就写什么"
git push
git status                  # 确认没有 ahead，即已同步
```

在 VS Code 里：用「文件 → 打开文件夹」打开 `~/Desktop/qianrushi`，改完在源代码管理面板点一次「同步」，或提交时选 Commit & Push。

## 注意

`.gitignore` 已排除 `*.pdf` `*.zip` `*.bin` `*.hex` `*.elf` `Objects/` `Listings/` 等嵌入式常见大文件与编译产物。往这个目录里丢数据手册或 Keil 工程不会被误传；如果确实需要版本管理的资料，另开一个仓库。
