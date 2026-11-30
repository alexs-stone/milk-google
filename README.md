# google-ai-perks-skill

> **Bilingual (EN + 简体中文) Cross-Agent Skill** for **OpenAI Codex CLI**, **Claude Code**, and **Google Antigravity (`agy`)** to claim, protect, and automate all **Google AI Ultra / Pro & GCP Developer Perks**.
>
> **双语跨平台 Agent 技能**：适用于 **OpenAI Codex CLI**、**Claude Code** 与 **Google Antigravity (`agy`)**，一站式领取、保护与自动化 **Google AI Ultra / Pro 与 GCP 开发者全套权益**。

Companion menu bar monitor / 配套 macOS 状态栏监控工具: **[Agy Bar (`ffreedomfree/agy-bar`)](https://github.com/ffreedomfree/agy-bar)**

---

## What This Skill Covers / 涵盖能力

1. **GCP `$300` Free Trial & Nov 16, 2026 Policy / GCP $300 试用与 2026-11-16 新规**
   - Card verification & Free Trial protection mode vs. `FreeTrialUpgrade` behavior. / 信用卡验证、试用保护模式与升级正式账号（`FreeTrialUpgrade`）的区别。
   - **Nov 16, 2026 rule**: `$300` Welcome Credit covers **infra only** (VPS/Compute Engine/Cloud Run) and **excludes Gemini API & Vertex AI**; multi-currency notes (e.g., `EUR €257.47`). / **2026-11-16 起** `$300` 试用赠金**仅限基础设施**，不再抵扣 Gemini API 与 Vertex AI；含多币种折算说明（如 `EUR €257.47`）。
2. **`$100` / `$40` / `$10` Monthly Gen AI & Cloud Credits / 每月开发者赠金**
   - Monthly claim on `https://me.developers.google.com/benefits` (**12-month validity, stackable**), covering **both VPS/infra and paid Gemini API (`gemini-4-neon`, `gemini-4-carbon`) + Vertex AI**, plus Net vs. List pricing & priority consumption. / 每月领取、**12 个月有效期且可逐月叠加**，同时覆盖 **VPS 基础设施与付费 Gemini API / Vertex AI**，含净价 vs 标价与扣减优先级说明。
3. **`$50/mo` Pre-Discount Budget Guardrail + VPS + Passwordless SSH / $50 折前预算、VPS 与免密 SSH**
   - Pre-discount budget alerts (`EXCLUDE_ALL_CREDITS` / uncheck Discounts & Promotions, `50%/90%/100%`). / 创建 VPS 前先设 `$50/月` 折前预算告警（取消勾选折扣与促销抵扣）。
   - Credit-covered **Tokyo `e2-medium`** (`~$32.94/mo`, `pd-standard` 30 GB, `--network-tier=STANDARD` for 200 GB/mo free egress, Ops Agent OFF) vs. **US Always Free `e2-micro`**. / 东京 `e2-medium`（赠金全额覆盖）与美国永久免费 `e2-micro` 双方案（含 UI 与 `--quiet` CLI）。
   - Safe `mkdir -p ~/.ssh`, `id_ed25519` generation, Compute Engine `ssh-keys` metadata merge, `~/.ssh/config` alias, and `ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new` verification. / 安全生成 `id_ed25519`、无损合并 `ssh-keys` 元数据、配置 `~/.ssh/config` 与首登免交互验证。
4. **Google Colab (`2,500 CU` / `500 CU`) & `google-colab-cli` (`v0.8.0+`) / Colab 算力与 CLI**
   - 4-scope ADC (`openid`, `cloud-platform`, `userinfo.email`, `colaboratory`) vs. OAuth2, GPU burn rates (`T4 ~1.15`, `L4 ~1.94`, `A100 ~12 CU/h`), and ephemeral `colab --auth=adc run --gpu T4 script.py` without TTY-blocking traps. / 4 作用域 ADC 与 OAuth2 对比、GPU 消耗速率与 `colab run` 阅后即焚防挂机规范。
5. **Google Flow (`25,000 CR/mo`) — `gflow-cli` (`v0.106.0+`) vs. Browser Subagent / Flow 积分与浏览器路由**
   - Clear routing: `gflow-cli` (when local system Chrome is installed) vs. Antigravity built-in `browser` subagent (`Model: "flash"`, `browser_sandbox/uploads/` staging) vs. Playwright / Chrome MCP. / 明确区分桌面端有 Chrome（`gflow-cli`）与 Antigravity 无头环境（内置 `browser` 子代理 + 单段路径传图）。
   - Disabling Antigravity **`AI Credit Overages = Never`**, `outputs=1`, and policy-safe prompting. / 关闭 **`AI Credit Overages = Never`** 防止写代码误烧 Flow 视频积分。
6. **AI Studio, `gemini-api` CLI (`v0.5.0`), PAL MCP (`mcp>=1.0.0,<2.0.0`) & Agy Bar / 免费 API、MCP 与状态栏监控**
   - Free Tier vs. Billing-linked API key routing, `gemini-api --dry-run`, PAL MCP dependency pin (`mcp>=1.0.0,<2.0.0`), and live macOS menu bar tracking via Agy Bar. / AI Studio 免费层与付费路由、`gemini-api --dry-run`、PAL MCP 依赖锁版本及 Agy Bar 实时看板。

---

## 1-Line Install / 一键安装

```bash
# Install to all supported agent directories (~/.agents, ~/.codex, ~/.claude, ~/.gemini/config)
# 一键安装到 Codex CLI、Claude Code 与 Antigravity 全部技能目录
git clone https://github.com/ffreedomfree/google-ai-perks-skill.git /tmp/google-ai-perks-skill && /tmp/google-ai-perks-skill/install.sh && rm -rf /tmp/google-ai-perks-skill
```

Or target a single agent / 或按需单独安装某一个 Agent：

```bash
./install.sh --target codex   # ~/.agents/skills/google-ai-perks + ~/.codex/skills/google-ai-perks
./install.sh --target claude  # ~/.claude/skills/google-ai-perks
./install.sh --target agy     # ~/.gemini/config/skills/google-ai-perks + ~/.agents/skills/google-ai-perks
./install.sh --dry-run        # Preview without writing files / 仅预览不写入
```

---

## Repository Layout / 目录结构

```text
google-ai-perks-skill/
├── SKILL.md                                  # Cross-agent skill entry point (<450 lines)
├── README.md                                 # Bilingual overview & 1-line install
├── install.sh                                # Multi-agent installer (--dry-run / --target / --symlink)
├── LICENSE                                   # MIT License
└── references/
    ├── gcp-credits-and-2026-policy.md        # $300 Free Trial, $100/$40/$10 Monthly Credits, Nov 16 2026 rules
    ├── gcp-vps-provisioning-and-ssh.md       # $50 pre-discount budget, Tokyo e2-medium / US e2-micro, SSH
    ├── colab-and-flow-cli-setup.md           # Colab CLI, Flow (gflow-cli vs browser), gemini-api, PAL MCP, Agy Bar
    └── agent-playbooks.md                    # Dedicated playbooks for Antigravity, Claude Code & Codex CLI
```

---

## Companion Tool: Agy Bar / 配套监控：Agy Bar

Pair this skill with **[Agy Bar](https://github.com/ffreedomfree/agy-bar)** — a ~2.7 MB zero-dependency native macOS 14+ Menu Bar app that tracks your Antigravity quotas, multi-currency GCP `$300/$100` credits with `2026-11-16` `VPS ✅/❌` and `API ✅/❌` policy badges, Colab active GPU warnings, and Google Flow credit balances in real time.

搭配 **[Agy Bar](https://github.com/ffreedomfree/agy-bar)**（约 2.7 MB 零依赖原生 macOS 菜单栏应用），实时监控 Antigravity 配额、多币种 GCP `$300/$100` 赠金与 `2026-11-16` 政策标签（`VPS ✅/❌`、`API ✅/❌`）、Colab 活跃 GPU 提醒以及 Google Flow 积分余额。

---

## License / 开源协议

MIT — see [LICENSE](LICENSE).
