# Milk Google · 薅干谷歌

> **Milk Google (`milk-google`)** — Bilingual (EN + 简体中文) Cross-Agent Skill for **OpenAI Codex CLI**, **Claude Code**, and **Google Antigravity (`agy`)** to claim, stack, and safely max out every **Google AI Ultra / Pro & GCP Developer Perk** without surprise bills.
>
> **薅干谷歌（`milk-google`）**——双语跨平台 Agent 技能，支持 **OpenAI Codex CLI**、**Claude Code** 与 **Google Antigravity (`agy`)**。手把手带你把 **Google AI Ultra / Pro 与 GCP 开发者全套权益**一滴不剩领满用透，同时配齐防反撸折前预算护栏。

Companion menu bar monitor / 配套 macOS 状态栏监控工具: **[Agy Bar (`alexs-stone/agy-bar`)](https://github.com/alexs-stone/agy-bar)**

---

## 🧭 Two-Stage Ecosystem: Prelude → Monitor / 完整两步闭环：前奏薅干 → 状态栏盯盘

| Stage / 阶段 | Project / 项目 | Role / 定位 | Best For / 适用人群 |
|---|---|---|---|
| **Stage 1 · Prelude 📍**<br>*(Current Repo / 当前前奏)* | **[Milk Google · 薅干谷歌](https://github.com/alexs-stone/milk-google)** | **AI-Guided Claiming & Setup**<br>前奏技能：手把手把权益领满、设预算并开通免密 VPS | **Haven't claimed your `$300` / `$100` credits yet?** Install this skill into `agy` / `claude` / `codex` first.<br>**还没领 `$300 + $100` 赠金或没开 VPS？** 先装「薅干谷歌」让 AI 带你领齐用透！ |
| **Stage 2 · Daily Monitor 👉**<br>*(Next Step / 领完必装)* | **[Agy Bar](https://github.com/alexs-stone/agy-bar)** | **macOS 14+ Menu Bar Tracker**<br>日常盯盘：菜单栏实时看余额、2026-11-16 范围与防空烧 | **Already claimed (or tracking multiple accounts)?** Watch balances, expiry countdowns, Colab `🔥GPU:N` alerts & unclaimed `$0` onboarding.<br>**已领完权益或多号切换？** 菜单栏一眼盯盘防空烧，加 `$0` 新号自动回跳「薅干谷歌」！ |

---

## What This Skill Covers / 涵盖能力

1. **GCP `$300` Free Trial & Nov 16, 2026 Policy / GCP $300 试用与 2026-11-16 新规**
   - Card verification & Free Trial protection mode vs. `FreeTrialUpgrade` behavior. / 信用卡验证、试用保护模式与升级正式账号（`FreeTrialUpgrade`）的区别。
   - **Nov 16, 2026 rule**: `$300` Welcome Credit covers **infra only** (VPS/Compute Engine/Cloud Run) and **excludes Gemini API & Vertex AI**; multi-currency notes (e.g., `EUR €257.47`). / **2026-11-16 起** `$300` 试用赠金**仅限基础设施**，不再抵扣 Gemini API 与 Vertex AI；含多币种折算说明（如 `EUR €257.47`）。
2. **`$100` / `$40` / `$10` Monthly Gen AI & Cloud Credits / 每月开发者赠金**
   - Monthly claim on `https://me.developers.google.com/benefits` (**12-month validity, stackable**), covering **both VPS/infra and paid Gemini API (`gemini-4-neon`, `gemini-4-carbon`) + Vertex AI**, plus Net vs. List pricing & priority consumption. / 每月领取、**12 个月有效期且可逐月叠加**，同时覆盖 **VPS 基础设施与付费 Gemini API / Vertex AI**，含净价 vs 标价与扣减优先级说明。
3. **`$50/mo` Pre-Discount Budget Guardrail + VPS + Passwordless SSH / $50 折前预算、VPS 与免密 SSH**
   - Pre-discount budget alerts (`EXCLUDE_ALL_CREDITS` / uncheck Discounts & Promotions, `50%/90%/100%`). / 创建 VPS 前先设 `$50/月` 折前预算告警（取消勾选折扣与促销抵扣）。
   - Credit-covered **Tokyo `e2-medium`** (`~$32.94/mo`, 2 vCPU, 4 GB RAM, `pd-standard` 30 GB, `--network-tier=STANDARD` for 200 GB/mo free egress, Ops Agent OFF) vs. **US Always Free `e2-micro`** (`$0/mo` forever after `FreeTrialUpgrade`: Xeon 2 shared vCPU / 0.25 baseline core, `1 GB` RAM + recommended `2 GB` Swap, `30 GB pd-standard` standard HDD, `Standard` 200 GB/mo egress, `us-west1` / `us-central1` / `us-east1`). / 东京 `e2-medium`（2C4G 赠金全额覆盖）与美区永久免费 `e2-micro`（Xeon 2 共享核/0.25 基线 + 1GB 内存 + 推荐 2GB Swap + 30GB `pd-standard` 标准盘 + Standard 200GB 流量）双方案。
   - Safe `mkdir -p ~/.ssh`, `id_ed25519` generation, Compute Engine `ssh-keys` metadata merge, `~/.ssh/config` alias, and `ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new` verification. / 安全生成 `id_ed25519`、无损合并 `ssh-keys` 元数据、配置 `~/.ssh/config` 与首登免交互验证。
4. **Google Colab (`2,500 CU` / `500 CU`) & `google-colab-cli` (`v0.8.0+`) / Colab 算力与 CLI**
   - 4-scope ADC (`openid`, `cloud-platform`, `userinfo.email`, `colaboratory`) vs. OAuth2, GPU burn rates (`T4 ~1.15`, `L4 ~1.94`, `A100 ~12 CU/h`), and ephemeral `colab --auth=adc run --gpu T4 script.py` without TTY-blocking traps. / 4 作用域 ADC 与 OAuth2 对比、GPU 消耗速率与 `colab run` 阅后即焚防挂机规范。
5. **Google Flow (`25,000 CR/mo`) — `gflow-cli` (`v0.106.0+`) vs. Browser Subagent / Flow 积分与浏览器路由**
   - Clear routing: `gflow-cli` (when local system Chrome is installed) vs. Antigravity built-in `browser` subagent (`Model: "flash"`, `browser_sandbox/uploads/` staging) vs. Playwright / Chrome MCP. / 明确区分桌面端有 Chrome（`gflow-cli`）与 Antigravity 无头环境（内置 `browser` 子代理 + 单段路径传图）。
   - Disabling Antigravity **`AI Credit Overages = Never`**, `outputs=1`, and policy-safe prompting. / 关闭 **`AI Credit Overages = Never`** 防止写代码误烧 Flow 视频积分。
6. **AI Studio Free Tier Quotas, `gemini-api` CLI (`v0.5.0`), PAL MCP (`mcp>=1.0.0,<2.0.0`) & Agy Bar / 免费层配额表、MCP 与状态栏监控**
   - Unbilled-project Free Tier rate limits (`Gemini 4 Hydrogen` / `3.8 Flash`: `5 RPM · 250K TPM · 20 RPD`; `3.5 Flash Lite`: `15 RPM · 500 RPD`; `Gemma 4`: `30 RPM · 14.4K RPD`; `Embedding 1/2`: `1,000 RPD`; `Neon`/`Carbon`/`Pro` = `0 RPD` paid-only), `gemini-api --dry-run`, PAL MCP dependency pin (`mcp>=1.0.0,<2.0.0`), and live macOS menu bar tracking via Agy Bar. / 独立无绑卡项目 AI Studio 免费层完整限速表（Hydrogen/Flash 20次/天、Flash Lite 500次/天、Gemma 4 1.44万次/天、Embedding 1000次/天；Neon/Carbon/Pro 免费层为 0）、`gemini-api --dry-run`、PAL MCP 锁版本及 Agy Bar 实时看板。

---

## 1-Line Install / 一键安装

```bash
# Install to all supported agent directories (~/.agents, ~/.codex, ~/.claude, ~/.gemini/config)
# 一键安装到 Codex CLI、Claude Code 与 Antigravity 全部技能目录
git clone https://github.com/alexs-stone/milk-google.git /tmp/milk-google && /tmp/milk-google/install.sh && rm -rf /tmp/milk-google
```

Or target a single agent / 或按需单独安装某一个 Agent：

```bash
./install.sh --target codex   # ~/.agents/skills/milk-google + ~/.codex/skills/milk-google
./install.sh --target claude  # ~/.claude/skills/milk-google
./install.sh --target agy     # ~/.gemini/config/skills/milk-google + ~/.agents/skills/milk-google
./install.sh --dry-run        # Preview without writing files / 仅预览不写入
```

### Quick-Start Prompt (Paste to Your Agent) / 安装后直接发给 Agent 的唤醒词

```text
# English:
Use the milk-google skill to guide me step-by-step through claiming my GCP $300 Free Trial, monthly $100/$40/$10 Gen AI & Cloud credits, Colab CU & Flow credits, and setting up a $50/mo pre-discount budget alert + passwordless SSH VPS.

# 简体中文:
请使用 milk-google（薅干谷歌）技能，一步步检查并指导我领取 GCP $300 试用赠金、每月 $100/$40/$10 开发者赠金、Colab 算力与 Flow 积分，并配置 $50/月折前预算告警与免密 SSH VPS。
```

---

## Repository Layout / 目录结构

```text
milk-google/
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

Pair this skill with **[Agy Bar](https://github.com/alexs-stone/agy-bar)** — a ~2.7 MB zero-dependency native macOS 14+ Menu Bar app that tracks your Antigravity quotas, multi-currency GCP `$300/$100` credits with `2026-11-16` `VPS ✅/❌` and `API ✅/❌` policy badges, Colab active GPU warnings, and Google Flow credit balances in real time. **Loop closure:** when a user adds a new `$0` account inside Agy Bar before claiming credits, Agy Bar automatically surfaces a 1-click onboarding card to copy this skill's install command or starter prompt.

搭配 **[Agy Bar](https://github.com/alexs-stone/agy-bar)**（约 2.7 MB 零依赖原生 macOS 菜单栏应用），实时监控 Antigravity 配额、多币种 GCP `$300/$100` 赠金与 `2026-11-16` 政策标签（`VPS ✅/❌`、`API ✅/❌`）、Colab 活跃 GPU 提醒以及 Google Flow 积分余额。**双向闭环**：在 Agy Bar 中添加还没领赠金的新账号（`$0`）时，应用内会直接弹出引导卡片，一键复制本 Skill 安装命令或唤醒词，带你完成领取后再切回 Agy Bar 盯盘。

---

## License / 开源协议

MIT — see [LICENSE](LICENSE).
