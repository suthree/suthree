# GitHub 个人主页

本仓维护公开的 README.md，简要介绍工程方向，引导读者查看主站、案例和订阅入口。保持内容简洁，链接只指向公开资源，禁止第三方动态统计卡片和徽章墙。

提交前检查工作区和 Git 历史，避免泄露私有地址、内部仓库链接、工单、凭据或宿主路径。不得为通过门禁而关闭脱敏规则。

## 本地验证

需要 Bash、Git 和 Node.js。从已审阅的脚本目录手动安装 `check-repo-hygiene` 到 `PATH`。门禁不会自动安装工具。缺少该命令时会提示并跳过卫生检查，命令执行失败则阻断门禁。

三种模式均检查 Git 差异、README.md 和脱敏规则，无需数据库。

```bash
bash scripts/gate.sh --fast
bash scripts/gate.sh --skip-db
bash scripts/gate.sh
```
