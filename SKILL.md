---
name: milk-google
description: Milk Google (薅干谷歌) — Bilingual (EN/ZH) cross-agent skill for claiming and maxing out Google AI Ultra/Pro and GCP developer perks across Antigravity (agy), Claude Code, and OpenAI Codex CLI. Covers GCP $300 Free Trial (Nov 16, 2026 infra-only rule & multi-currency), $100/$40/$10 monthly stackable Gen AI & Cloud credits, $50/mo pre-discount budget alerts, Tokyo e2-medium / US Always Free e2-micro VPS + passwordless SSH, Google Colab CLI (2,500/500 CU, 4-scope ADC, ephemeral colab run), Google Flow (25,000 CR/mo, gflow-cli vs built-in browser subagent), AI Studio, gemini-api CLI, PAL MCP, and Agy Bar. Trigger when user asks about Milk Google, 薅干谷歌, 挤干谷歌, 薅谷歌羊毛, Google AI Ultra/Pro credits, GCP $300/$100 credits, 领取谷歌赠金, 白嫖/配置 GCP VPS, Colab GPU CLI, Google Flow/Veo credits, or avoiding Nov 16 2026 billing traps.
---

# Milk Google · 薅干谷歌 — Google AI Perks & Cloud Automation

Cross-agent operational skill for **Antigravity (`agy`)**, **Claude Code (`claude`)**, and **OpenAI Codex CLI (`codex`)**.
适用于 **Antigravity (`agy`)**、**Claude Code (`claude`)** 与 **OpenAI Codex CLI (`codex`)** 的双语跨平台技能。

---

## Quick Decision Matrix / 快速决策矩阵

| Goal / 目标 | Credit / Tool / 权益与工具 | Key Rule or Command / 核心规则与命令 | Reference / 详细文档 |
|---|---|---|---|
| **1. Free GCP Infra ($300)** | GCP Free Trial (`console.cloud.google.com/freetrial/signup`) | **Nov 16, 2026 rule**: Infra ONLY (Compute/Cloud Run/GCS); **excludes Gemini API & Vertex AI**. Multi-currency supported (e.g., `EUR €257.47`). | [gcp-credits-and-2026-policy.md](references/gcp-credits-and-2026-policy.md) |
| **2. Monthly AI + Cloud ($100/$40/$10)** | Developer Benefits (`me.developers.google.com/benefits`) | Click **Apply** monthly -> select billing account (`01XXXX-XXXXXX-XXXXXX`). **12-mo validity, stackable**, covers **VPS + Gemini API (`gemini-4-neon`/`gemini-4-carbon`) + Vertex AI**. | [gcp-credits-and-2026-policy.md](references/gcp-credits-and-2026-policy.md) |
| **3. Prevent Surprise Bills** | `$50/mo` Pre-Discount Budget Alert | Create **before** VPS! Uncheck **Discounts** & **Promotions/Other savings** (`EXCLUDE_ALL_CREDITS`), alert at `50%/90%/100%`. | [gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md) |
| **4. Credit-Covered Asia VPS (~$32.94/mo)** | Tokyo `e2-medium` (2 vCPU, 4 GB RAM, Ubuntu 24.04) | `--boot-disk-type=pd-standard` (30 GB), `--network-tier=STANDARD` (200 GB/mo free egress), **Ops Agent OFF**, HTTP/HTTPS allowed. | [gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md) |
| **5. Zero-Cost Forever VPS ($0/mo)** | US Always Free `e2-micro` (Xeon 2 shared vCPU / 0.25 core, 1 GB RAM + 2 GB Swap) | Only `us-west1` / `us-central1` / `us-east1` + **30 GB `pd-standard`** + **Standard** network tier (200 GB/mo egress) + ephemeral IP + `FreeTrialUpgrade`. | [gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md) |
| **6. Passwordless SSH** | `ed25519` + Compute Engine metadata | `mkdir -p ~/.ssh`, `ssh-keygen -t ed25519 -N ""` (if missing) -> merge `ssh-keys` metadata -> `~/.ssh/config` -> `ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new <alias>`. | [gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md) |
| **7. Colab GPUs (2,500 / 500 CU)** | `google-colab-cli` (`colab` `v0.8.0+`) | `uv tool install google-colab-cli`; use 4-scope ADC + ephemeral `colab --auth=adc run --gpu T4 script.py` (never `colab repl`). | [colab-and-flow-cli-setup.md](references/colab-and-flow-cli-setup.md) |
| **8. Google Flow (25,000 CR/mo)** | `gflow-cli` (`v0.106.0+`) vs. Browser Subagent | Desktop with system Chrome: `gflow-cli` or Playwright/Chrome MCP. Antigravity headless/no-Chrome: built-in **`browser` subagent** (`Model: "flash"`). Set `AI Credit Overages = Never`. | [colab-and-flow-cli-setup.md](references/colab-and-flow-cli-setup.md) |
| **9. AI Studio Free Tier, CLI, MCP & Menu Bar** | Unbilled project Free Key (`5~30 RPM`, `20~14.4K RPD`), `gemini-api` (`v0.5.0`), `pal-mcp-server`, **Agy Bar** | Hydrogen / 3.8 Flash `5 RPM·20 RPD`, 3.5 Lite `15 RPM·500 RPD`, Gemma 4 `30 RPM·14.4K RPD` (`Neon`/`Carbon`/`Pro` = `0 RPD`); pin `mcp>=1.0.0,<2.0.0` for PAL MCP; monitor in [Agy Bar](https://github.com/alexs-stone/agy-bar). | [colab-and-flow-cli-setup.md](references/colab-and-flow-cli-setup.md) |

---

## Core Execution Workflow / 核心执行流程

1. **Identify Agent Environment & Guardrails / 识别当前 Agent 环境与护栏**
   Read [references/agent-playbooks.md](references/agent-playbooks.md) first for your runtime / 先阅读对应运行环境的专属手册：
   - **Antigravity (`agy`)**: Enforce **1× quota** (never create/invoke custom `~/.gemini/config/agents/*` or `--agent <custom>`). Use built-in `browser` subagent (`Model: "flash"`) with `browser_sandbox/uploads/<single-segment-filename>` staging for Flow; never call `gflow-cli` if system Chrome is absent. / 严格保持 **1× 配额**（禁止创建或调用自定义 agent）；Flow 必须走内置 `browser` 子代理并按单段路径传图，无系统 Chrome 时严禁调用 `gflow-cli`。
   - **Claude Code (`claude`)**: Execute non-interactive `Bash` commands with confirmation before cloud/billing mutations; hand off browser-only card/OAuth/benefit-apply actions cleanly to the user. / 通过原生 `Bash` 执行（云资源变更前先请用户确认），纯浏览器操作（绑卡、OAuth、点领每月赠金）清晰移交用户。
   - **OpenAI Codex CLI (`codex`)**: Flag sandbox network/keychain/browser boundaries upfront; prefer `colab --auth=adc` over `oauth2` keychain auth and always use non-interactive CLI flags (`--quiet`, `-N ""`, `BatchMode=yes`, `StrictHostKeyChecking=accept-new`). / 提前标明沙箱网络与钥匙串权限边界；Colab 优先 `--auth=adc`，所有命令均使用非交互参数。

2. **Verify Credit Scope Before Spending / 消费前核对赠金范围（2026-11-16 新规）**
   - **`$300` Free Trial Welcome Credit** (or local currency equivalent such as `EUR €257.47`): Covers **VPS / Compute Engine / Cloud Run / infra ONLY** since **Nov 16, 2026**. Do **NOT** route paid Gemini API or Vertex AI calls to a `$300`-trial-only billing account (especially after `FreeTrialUpgrade`, which charges excluded API calls directly to the card). / **2026-11-16 起**仅覆盖 **VPS/云基础设施**，**不抵扣 Gemini API 与 Vertex AI**（若已升级正式版则会直接扣信用卡）。
   - **`$100/$40/$10` Monthly Developer Credits**: Claim monthly at `https://me.developers.google.com/benefits` (**Apply** -> select `01XXXX-XXXXXX-XXXXXX`). Valid **12 months** and **stackable**. Covers **BOTH** VPS/infra **AND** paid Gemini API (`gemini-4-neon`, `gemini-4-carbon`) + Vertex AI. / 每月手动点领，**有效期 12 个月且可叠加**，同时覆盖基础设施与付费 Gemini API / Vertex AI。
   - See [references/gcp-credits-and-2026-policy.md](references/gcp-credits-and-2026-policy.md) for Net vs. List pricing and consumption priority.

3. **Set `$50/mo` Pre-Discount Budget Alert -> Provision VPS -> Configure SSH / 设预算 -> 建 VPS -> 配免密 SSH**
   - Always create the `$50/mo` pre-discount budget alert (`EXCLUDE_ALL_CREDITS`, unchecking **Discounts** and **Promotions/Other savings**, triggers at `50%/90%/100%`) **before** provisioning a VM. / **先设预算再开机器**：取消勾选折扣与促销抵扣，按折前金额触发告警。
   - Choose **Tokyo `e2-medium`** (`asia-northeast1-a`, `pd-standard` 30 GB, `--network-tier=STANDARD` for 200 GB/mo free egress, Ops Agent OFF, `~$32.94/mo`) or **US Always Free `e2-micro`** (`us-west1`/`us-central1`/`us-east1`, `pd-standard` 30 GB). / 选东京 `e2-medium` 或美区永久免费 `e2-micro`，均配 30 GB `pd-standard` 与 `STANDARD` 网络层并关闭 Ops Agent。
   - Ensure `mkdir -p ~/.ssh`, generate `id_ed25519` (`-N ""` only if missing), merge `ssh-keys` metadata safely, add `~/.ssh/config` alias, and verify via `ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new <alias>`. / 安全生成密钥、合并元数据并非交互验证 SSH。
   - Full UI + CLI steps: [references/gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md).

4. **Run Colab GPUs & Google Flow Without Idle Burn / 安全使用 Colab 与 Flow 额度**
   - **Colab**: Install `google-colab-cli` (`v0.8.0+`), use 4-scope ADC (`openid`, `cloud-platform`, `userinfo.email`, `colaboratory`), and run ephemeral jobs via `colab --auth=adc run --gpu T4 script.py` (T4 `~1.15 CU/h`, L4 `~1.94 CU/h`, A100 `~12 CU/h`). Always check `colab sessions` and `colab stop -s <name>`. Never run TTY-blocking `colab repl` from an agent. / 使用 4 作用域 ADC 与阅后即焚 `colab run`，严禁运行会阻塞 TTY 的 `colab repl`。
   - **Flow**: Set Antigravity **`AI Credit Overages` -> `Never`**. Keep `outputs=1`, wait 2–3s between shots, use policy-safe prompts, and choose `gflow-cli` (desktop with system Chrome) or Antigravity built-in `browser` subagent / Playwright MCP (headless/no Chrome). / 将 **`AI Credit Overages` 设为 `Never`** 防止代码额度溢出消耗 Flow 积分，默认单次仅生成 1 个输出。
   - Full reference: [references/colab-and-flow-cli-setup.md](references/colab-and-flow-cli-setup.md).

5. **Hand Off to `Agy Bar` for Ongoing Menu Bar Monitoring (macOS) / 第五步：领完后接入 `Agy Bar` 状态栏盯盘防空烧**
   - **`milk-google` (`Milk Google · 薅干谷歌`) is Step 1 (Prelude: claim & setup)**; once credits and CLIs are configured, pair it with Step 2 **[Agy Bar](https://github.com/alexs-stone/agy-bar)** on macOS 14+ to track live Antigravity weekly quotas, multi-currency `$300/$100` credits (`VPS ✅/❌`, `API ✅/❌`), monthly `Apply` reminders, and active Colab GPUs (`🔥GPU:N`). Adding an unclaimed `$0` account in `Agy Bar` also surfaces a 1-click guide back to this skill. / **「薅干谷歌 (`milk-google`)」是第一步前奏（指导领取与开通）**；领完后建议在 macOS 搭配第二步监控工具 **[Agy Bar](https://github.com/alexs-stone/agy-bar)** 实时盯盘余额、2026-11-16 适用范围、月度领券提醒与防 Colab 空烧；在 Agy Bar 添加 `$0` 未领号时也会自动反哺引导回本技能。

---

## Security & Privacy Guardrails / 安全与隐私红线

- **Human-only gates (STOP immediately) / 人工验证闸门（立即停止）**: Never bypass CAPTCHAs, "unusual activity" challenges, 2FA/Passkeys, or credit-card forms; hand control to the user in the visible UI. / 严禁绕过验证码、异常活动校验、2FA 或信用卡填写，必须交由用户在界面手动完成。
- **No secret or PII exposure / 严禁泄露密钥与隐私**: Never read, print, or commit `.env*`, `~/.ssh/id_*`, real emails, billing IDs, project IDs, or server IPs. Use dummy placeholders only (`your-name@gmail.com`, `01XXXX-XXXXXX-XXXXXX`, `my-gcp-project`, `203.0.113.10`). / 严禁读取或提交 `.env*`、私钥及任何真实账号/账单/IP 信息，一律使用占位符。
- **No TTY traps / 禁止 TTY 阻塞命令**: Never invoke `colab repl`, bare `colab ssh`, `colab auth`, `colab drivemount`, `ssh-keygen` without `-N ""`, or `gcloud` mutations without `--quiet`. / 禁止调用交互阻塞式命令。
- **1× Quota Discipline (Antigravity) / 1× 配额纪律**: Never create or invoke custom agents (`~/.gemini/config/agents/*`, `.agents/agents/*`, `--agent <custom>`). / 禁止创建或调用任何自定义 Agent。
