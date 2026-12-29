# suthree 个人主页入口

维护公开 `README.md`，引导访问主站与公开项目展厅。

## 冲突裁决优先级（`A > B`）
1. **100% 脱敏（零私有域名/IP/工单/内部仓链接/宿主路径）> 展示细节完整性**
2. **纯静态文字与公开直链 > 第三方动态统计卡片或外部徽章墙**
3. **脱敏门禁硬拦截 > 为过审放宽扫描规则**

## 本地三档门禁
依赖 Bash、Git、Node.js 与 `PATH` 中的 `check-repo-hygiene`：
```bash
bash scripts/gate.sh --fast
bash scripts/gate.sh --skip-db
bash scripts/gate.sh
```
