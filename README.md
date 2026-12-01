# linux-cross-builder

用 GNU 交叉工具链生成静态 ELF，在 QEMU 用户模式实机执行目标程序。

运行 `./run.sh arm64 hello.c hello.arm64`。目标可选 arm64、riscv64。编译、ELF machine 校验和用户态执行均为必须通过的步骤。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。
