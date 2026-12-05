# testqianrushi

最简单的 C 语言入门程序。

## 文件

- `studio.c` —— 源码（Hello World）
- `c/test.c` —— 练习源码（输出两行文本）
- `Makefile` —— 一条命令编译/运行/清理

## 编译运行

方式一（clang 直接来）：

```bash
clang -Wall -Wextra -o studio studio.c
./studio
```

方式二（c 目录里的练习程序）：

```bash
clang -Wall -Wextra -o /tmp/test c/test.c
/tmp/test
```

方式三（make）：

```bash
make run     # 编译并执行
make clean   # 删掉可执行文件
```

输出：

```
Hello, world!
This is a test program.
```

## 日常提交流程

本机已配置好：全局身份、SSH 密钥（`~/.ssh/id_ed25519`，已加入 GitHub 账号）、`main` 上游分支，`git push` 不会再要密码。

```bash
cd ~/Desktop/qianrushi/testqianrushi
git add -A
git commit -m "说明这次的改动"
git push
```

在 VS Code 里：用「文件 → 打开文件夹」打开 `~/Desktop/qianrushi/testqianrushi` 目录，改完在源代码管理面板点一次「同步」，或提交时选 Commit & Push。
