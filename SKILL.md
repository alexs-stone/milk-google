---
name: google-ai-perks
description: Bilingual (EN/ZH) cross-agent skill for claiming and automating Google AI Ultra/Pro and GCP developer perks across Antigravity (agy), Claude Code, and OpenAI Codex CLI. Covers GCP $300 Free Trial (Nov 16, 2026 infra-only rule & multi-currency), $100/$40/$10 monthly stackable Gen AI & Cloud credits, $50/mo pre-discount budget alerts, Tokyo e2-medium / US Always Free e2-micro VPS + passwordless SSH, Google Colab CLI (2,500/500 CU, 4-scope ADC, ephemeral colab run), Google Flow (25,000 CR/mo, gflow-cli vs built-in browser subagent), AI Studio, gemini-api CLI, PAL MCP, and Agy Bar. Trigger when user asks about Google AI Ultra/Pro credits, GCP $300/$100 credits, 领取谷歌赠金, 白嫖/配置 GCP VPS, Colab GPU CLI, Google Flow/Veo credits, or avoiding Nov 16 2026 billing traps.
---

# Google AI Perks & Cloud Automation / 谷歌 AI 权益与云自动化指南

Cross-agent operational skill for **Antigravity (`agy`)**, **Claude Code (`claude`)**, and **OpenAI Codex CLI (`codex`)**.
适用于 **Antigravity (`agy`)**、**Claude Code (`claude`)** 与 **OpenAI Codex CLI (`codex`)** 的双语跨平台技能。

---

## Quick Decision Matrix / 快速决策矩阵

| Goal / 目标 | Credit / Tool / 权益与工具 | Key Rule or Command / 核心规则与命令 | Reference / 详细文档 |
|---|---|---|---|
| **1. Free GCP Infra ($300)** | GCP Free Trial (`console.cloud.google.com/freetrial/signup`) | **Nov 16, 2026 rule**: Infra ONLY (Compute/Cloud Run/GCS); **excludes Gemini API & Vertex AI**. Multi-currency supported (e.g., `EUR €257.47`). | [gcp-credits-and-2026-policy.md](references/gcp-credits-and-2026-policy.md) |
| **2. Monthly AI + Cloud ($100/$40/$10)** | Developer Benefits (`me.developers.google.com/benefits`) | Click **Apply** monthly -> select billing account (`01XXXX-XXXXXX-XXXXXX`). **12-mo validity, stackable**, covers **VPS + Gemini API (`gemini-4-neon`/`gemini-4-carbon`) + Vertex AI**. | [gcp-credits-and-2026-policy.md](references/gcp-credits-and-2026-policy.md) |
| **3. Prevent Surprise Bills** | `$50/mo` Pre-Discount Budget Alert | Create **before** VPS! Uncheck **Discounts** & **Promotions/Other savings** (`EXCLUDE_ALL_CREDITS`), alert at `50%/90%/100%`. | [gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md) |
| **4. Credit-Covered Asia VPS (~$32.94/mo)** | Tokyo `e2-medium` (2 vCPU, 4 GB, Ubuntu 24.04) | `--boot-disk-type=pd-standard` (30 GB), `--network-tier=STANDARD` (200 GB/mo free egress), **Ops Agent OFF**, HTTP/HTTPS allowed. | [gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md) |
| **5. Zero-Cost Forever VPS** | US Always Free `e2-micro` | Only `us-west1` / `us-central1` / `us-east1` + **30 GB `pd-standard`** + Standard network tier. | [gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md) |
| **6. Passwordless SSH** | `ed25519` + Compute Engine metadata | `ssh-keygen -t ed25519 -N ""` (only if missing) -> merge `ssh-keys` metadata -> `~/.ssh/config` alias -> verify `ssh -o BatchMode=yes <alias>`. | [gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md) |
| **7. Colab GPUs (2,500 / 500 CU)** | `google-colab-cli` (`colab` `v0.8.0+`) | `uv tool install google-colab-cli`; use 4-scope ADC + ephemeral `colab --auth=adc run --gpu T4 script.py` (never `colab repl`). | [colab-and-flow-cli-setup.md](references/colab-and-flow-cli-setup.md) |
| **8. Google Flow (25,000 CR/mo)** | `gflow-cli` (`v0.106.0+`) vs. Browser Subagent | Desktop with system Chrome: `gflow-cli` or Playwright/Chrome MCP. Antigravity headless/no-Chrome: built-in **`browser` subagent** (`Model: "flash"`). Set `AI Credit Overages = Never`. | [colab-and-flow-cli-setup.md](references/colab-and-flow-cli-setup.md) |
| **9. AI Studio, CLI, MCP & Menu Bar** | `gemini-api` (`v0.5.0`), `pal-mcp-server`, **Agy Bar** | Pin `mcp>=1.0.0,<2.0.0` for PAL MCP; use `--dry-run` on `gemini-api`; monitor everything in [Agy Bar](https://github.com/ffreedomfree/agy-bar). | [colab-and-flow-cli-setup.md](references/colab-and-flow-cli-setup.md) |

---

## Core Execution Workflow / 核心执行流程

1. **Identify Agent Environment & Guardrails / 识别当前 Agent 环境与护栏**
   Read [references/agent-playbooks.md](references/agent-playbooks.md) first for your runtime:
   - **Antigravity (`agy`)**: Enforce **1× quota** (never create/invoke custom `~/.gemini/config/agents/*` or `--agent <custom>`). Use built-in `browser` subagent (`Model: "flash"`) with `browser_sandbox/uploads/<single-segment-filename>` staging for Flow; never call `gflow-cli` if system Chrome is absent.
   - **Claude Code (`claude`)**: Execute non-interactive `Bash` commands with confirmation before cloud/billing mutations; hand off browser-only card/OAuth/benefit-apply actions cleanly to the user.
   - **OpenAI Codex CLI (`codex`)**: Flag sandbox network/keychain/browser boundaries upfront; prefer `colab --auth=adc` over `oauth2` keychain auth and always use non-interactive CLI flags (`--quiet`, `-N ""`, `BatchMode=yes`).

2. **Verify Credit Scope Before Spending / 消费前核对赠金范围（2026-11-16 新规）**
   - **`$300` Free Trial Welcome Credit** (or local currency equivalent such as `EUR €257.47`): Covers **VPS / Compute Engine / Cloud Run / infra ONLY** since **Nov 16, 2026**. Do **NOT** route paid Gemini API or Vertex AI calls to a `$300`-trial-only billing account (especially after `FreeTrialUpgrade`, which charges excess/excluded API calls directly to the card).
   - **`$100/$40/$10` Monthly Developer Credits**: Claim monthly at `https://me.developers.google.com/benefits` (**Apply** -> select `01XXXX-XXXXXX-XXXXXX`). Valid **12 months** and **stackable**. Covers **BOTH** VPS/infra **AND** paid Gemini API (`gemini-4-neon`, `gemini-4-carbon`) + Vertex AI.
   - See [references/gcp-credits-and-2026-policy.md](references/gcp-credits-and-2026-policy.md) for Net vs. List pricing and credit consumption priority.

3. **Set `$50/mo` Pre-Discount Budget Alert -> Provision VPS -> Configure SSH / 设预算 -> 建 VPS -> 配免密 SSH**
   - Always create the `$50/mo` pre-discount budget alert (`EXCLUDE_ALL_CREDITS`, unchecking **Discounts** and **Promotions/Other savings**, triggers at `50%/90%/100%`) **before** provisioning a VM.
   - Choose **Tokyo `e2-medium`** (`asia-northeast1-a`, `pd-standard` 30 GB, `--network-tier=STANDARD` for 200 GB/mo free egress, Ops Agent OFF, `~$32.94/mo`) or **US Always Free `e2-micro`** (`us-west1`/`us-central1`/`us-east1`, `pd-standard` 30 GB).
   - Configure `id_ed25519` (`-N ""` only if missing), merge `ssh-keys` metadata safely, add `~/.ssh/config` alias, and verify via `ssh -o BatchMode=yes <alias>`.
   - Full UI + CLI steps: [references/gcp-vps-provisioning-and-ssh.md](references/gcp-vps-provisioning-and-ssh.md).

4. **Run Colab GPUs & Google Flow Without Idle Burn / 安全使用 Colab 与 Flow 额度**
   - **Colab**: Install `google-colab-cli` (`v0.8.0+`). Use 4-scope ADC (`openid`, `cloud-platform`, `userinfo.email`, `colaboratory`). Run ephemeral jobs via `colab --auth=adc run --gpu T4 script.py` (T4 `~1.15 CU/h`, L4 `~1.94 CU/h`, A100 `~12 CU/h`). Always check `colab sessions` and `colab stop -s <name>`. Never run TTY-blocking `colab repl` from an agent.
   - **Flow**: Set Antigravity **`AI Credit Overages` -> `Never`**. Keep `outputs=1`, wait 2–3s between shots, use policy-safe prompts, and choose `gflow-cli` (desktop with system Chrome) or Antigravity built-in `browser` subagent / Playwright MCP (headless/no Chrome).
   - Full reference: [references/colab-and-flow-cli-setup.md](references/colab-and-flow-cli-setup.md).

---

## Security & Privacy Guardrails / 安全与隐私红线

- **Human-only gates (STOP immediately)**: Never attempt to bypass CAPTCHAs, "unusual activity" challenges, 2FA/Passkeys, or credit-card / payment verification forms. Hand control to the user in the visible UI.
- **No secret or PII exposure**: Never read, print, or commit `.env*` files, private SSH keys (`~/.ssh/id_*`), real user emails, billing account IDs, project IDs, or server IPs. Always use dummy placeholders (`your-name@gmail.com`, `01XXXX-XXXXXX-XXXXXX`, `my-gcp-project`, `203.0.113.10`).
- **No TTY traps**: Never invoke interactive commands (`colab repl`, bare `colab ssh`, `colab auth`, `colab drivemount`, `ssh-keygen` without `-N ""`, or `gcloud` mutations without `--quiet`) from unattended agent shells.
- **1× Quota Discipline (Antigravity)**: Never create or invoke custom agents (`~/.gemini/config/agents/*`, `.agents/agents/*`, `--agent <custom>`).
