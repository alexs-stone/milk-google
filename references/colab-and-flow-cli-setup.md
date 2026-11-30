# Colab CLI, Google Flow (`gflow-cli` vs Browser), AI Studio, `gemini-api` & PAL MCP / Colab、Flow、AI Studio 与 MCP 工具链指南

Covers Workflows 4, 5, and 6: **Google Colab Compute Units**, **Google Flow (`gflow-cli` vs Browser Automation)**, **AI Studio + `gemini-api` CLI**, **PAL MCP**, and **Agy Bar**.
涵盖流程 4、5、6：**Google Colab 算力单元**、**Google Flow（`gflow-cli` 与浏览器自动化对比）**、**AI Studio + `gemini-api` CLI**、**PAL MCP** 与 **Agy Bar**。

---

## 1. Workflow 4: Google Colab Compute Units (`google-colab-cli` v0.8.0+) / Colab 算力与 CLI

- **Included Perks / 权益额度**: Google AI Ultra includes **2,500 Compute Units (CU)**; Google AI Pro includes **500 CU** (plus Pro/Ultra GPU access).
- **Install / 安装**:
  ```bash
  uv tool install google-colab-cli
  # or: pip install google-colab-cli
  colab skill   # prints the full built-in colab-operator skill reference
  ```

### Authentication: OAuth2 vs. 4-Scope ADC / 认证方式：OAuth2 与四作用域 ADC
`colab` (`v0.8.0+`) supports `--auth={oauth2,adc}` (placed **before** the subcommand; default is `oauth2`):
- **OAuth2 (`--auth=oauth2`, interactive browser consent)**:
  - Great for local desktop checks: `colab whoami` and `colab usage` check active account, scopes, compute-unit burn rate, and remaining CU balance.
  - Caches token in the OS keyring (`keyring`). Requires a browser consent flow on first run (human step!).
- **4-Scope ADC (`--auth=adc`, recommended for headless / agent runs)**:
  - Re-mint Application Default Credentials with **all four required scopes**:
    ```bash
    gcloud auth application-default login \
      --scopes=openid,https://www.googleapis.com/auth/cloud-platform,https://www.googleapis.com/auth/userinfo.email,https://www.googleapis.com/auth/colaboratory
    ```
  - **Why all 4 scopes**: `userinfo.email` is required by `colab.research.google.com` (missing it causes `401`), `colaboratory` unlocks Colab backend APIs, and `openid` + `cloud-platform` are required by `gcloud` itself.
  - **Never confuse `colab auth` with CLI auth**: `colab auth -s <name>` injects *VM-side* credentials into a running kernel for GCS/BigQuery and is interactive/human-only. It does NOT fix CLI `401`/`403` errors!

### GPU Burn Rates & Ephemeral Agent Execution / GPU 消耗速率与非阻塞执行规范
| Accelerator / 加速卡 | Typical Burn Rate / 典型消耗速率 | Best Use Case / 适用场景 |
|---|---|---|
| **T4** | **~1.15 CU/h** | Lightweight inference, PyTorch smoke tests, fine-tuning small adapters |
| **L4** | **~1.94 CU/h** | Medium vision/audio/LLM workloads (24 GB VRAM) |
| **A100** | **~12 CU/h** | Heavy training/eval (burn through CU fast — monitor strictly!) |

> Check exact live rates for your account anytime with `colab usage`.

**Golden Agent Pattern — Ephemeral `colab run` (Never Leave GPUs Idle!)**:
```bash
# Provision T4 VM -> execute script.py -> stream stdout -> tear down VM automatically!
colab --auth=adc run --gpu T4 script.py
```
- **Why `colab run`?** It allocates a fresh VM, runs `script.py` (with proper exit-code propagation and clean stderr `[colab]` / stdout separation), and **tears down the VM automatically** even if the script fails.
- **FORBIDDEN in agents (TTY-blocking traps)**:
  - NEVER run `colab repl`, bare `colab ssh` (without `-- CMD`), `colab auth`, or `colab drivemount` from an agent — they expect a TTY and hang (or leak a billable VM).
- **Cleanup & Anti-Idle Check**:
  ```bash
  colab --auth=adc sessions          # inspect active server assignments
  colab --auth=adc stop -s <name>    # immediately stop any idle GPU VM
  ```

---

## 2. Workflow 5: Google Flow (25,000 CR/mo) — `gflow-cli` vs. Browser Automation

Google AI Ultra includes **25,000 monthly AI Credits** for **Google Flow** (`https://flow.google.com/`, Veo video & Imagen image generation).

### Install `gflow-cli` (`v0.106.0+`) / 安装 `gflow-cli`
```bash
uv tool install gflow-cli
# Exposes 3 CLI aliases: gflow, flow, gflow-cli
gflow --version
gflow doctor        # read-only health check (catalog, db, environment, credits)
gflow credits list  # read Flow credit balances without spending credits
```

### Critical Decision Matrix: `gflow-cli` vs. Built-in Browser Subagent / 何时用 `gflow-cli` vs 浏览器自动化

| Environment / 环境 | Recommended Path / 推荐方式 | Why / 原因 |
|---|---|---|
| **Local desktop with system Google Chrome installed** (typical **Claude Code** / **Codex CLI** macOS/Linux host) | **`gflow-cli`** (`gflow auth login`, `gflow credits`, `gflow video`, `gflow image`) — or **Playwright / Chrome MCP** | `gflow-cli` relies on local Chrome/CDP sessions (`gflow auth login` / `gflow auth renew`) for auth and browser-backed reads/actions. |
| **Antigravity (`agy`) headless / no-system-Chrome environments** | **Antigravity built-in `browser` subagent** (`Model: "flash"`) — **NEVER** call `gflow-cli` | When system Chrome is intentionally omitted, `gflow-cli` auth/browser fallback fails. The built-in `browser` subagent works natively with zero system Chrome and 1× quota! |
| **CAPTCHA / "Unusual activity" / Login challenge** | **STOP and hand over to human** in visible browser | Never attempt to bypass CAPTCHAs or anti-bot gates in any tool or agent. |

### Antigravity Built-in `browser` Subagent Staging Rule / Antigravity 浏览器子代理传图规范
The Antigravity `browser` subagent is sandboxed and **cannot** read arbitrary workspace paths directly:
1. Copy reference start/end frames into `<Artifact Directory Path>/browser_sandbox/uploads/<single-segment-filename>` (no subdirectories inside `uploads/`).
2. Pass only the bare `<single-segment-filename>` in the `browser` subagent prompt so it can upload via `setInputFiles` / `fileChooser.setFiles`.
3. Reuse the same `browser` subagent via `send_message` for follow-up shots instead of spawning extra sessions.

### Flow Cost & Content-Policy Guardrails / 积分保护与提示词合规护栏
1. **Disable `AI Credit Overages` (CRITICAL)**:
   - In **Antigravity Settings**, set **`AI Credit Overages`** to **`Never`**. Otherwise, heavy coding sessions can silently consume your 25,000/mo Flow video credits!
   - 在 Antigravity 设置中务必将 **`AI Credit Overages`** 设为 **`Never`**，防止写代码额度超限后静默消耗 Flow 视频积分！
2. **Keep `outputs = 1`**: Never generate 2–4 variants per prompt unless the user explicitly asks for multiple takes.
3. **Policy-safe prompting**: Avoid words that trigger false-positive safety blocks (`child`, `young teen`, `kid`, `trapped`, `blood`, distressing peril). Describe stylized characters neutrally by silhouette, wardrobe, lighting, motion, and camera framing (`[Style] + [Subject/Wardrobe] + [Action/Physics] + [Camera] + [Lighting] + [Audio]`).
4. **Pacing**: Wait 2–3 seconds between multi-shot submissions to avoid anti-bot triggers.

---

## 3. Workflow 6: AI Studio, `gemini-api` CLI (`v0.5.0`), PAL MCP & Agy Bar

### A. AI Studio Free Tier & `gemini-api` CLI (`v0.5.0`)
- Obtain a free-tier or billing-linked key at `https://aistudio.google.com/apikey`.
- Never hardcode keys or read/commit `.env*` files. Pass via environment variable or interactive `gemini-api configure`:
  ```bash
  export GEMINI_API_KEY="<your-key>"   # or run: gemini-api configure
  gemini-api models                    # offline curated model catalog (no spend)
  gemini-api generate --dry-run -m gemini-4-hydrogen "Hello"
  gemini-api generate --output-format json --usage -m gemini-4-neon "Summarize..."
  ```
- Remember the **Nov 16, 2026 rule**: if using a Cloud Billing-linked key for `gemini-4-neon` / `gemini-4-carbon`, ensure the billing account holds **`$100/$40/$10` Monthly Gen AI & Cloud Credits** (NOT only the `$300` Free Trial Welcome Credit).

### B. PAL MCP (`pal-mcp-server`) & `mcp>=1.0.0,<2.0.0` Constraint
- `pal-mcp-server` bridges Gemini / OpenAI / custom models into **Claude Code**, **Codex CLI**, and **Antigravity** via MCP.
- **Dependency Gotcha (`mcp>=1.0.0,<2.0.0`)**:
  - `pal-mcp-server` requires `mcp>=1.0.0` and breaks if an environment upgrades the `mcp` Python SDK to `2.x`. Pin **`mcp>=1.0.0,<2.0.0`** when installing or troubleshooting in isolated `uv` environments:
    ```bash
    uv tool install --with "mcp>=1.0.0,<2.0.0" pal-mcp-server
    ```
  - Configure `GEMINI_API_KEY` through your agent's secure MCP env config (never commit real keys or `.env*` files).

### C. Agy Bar (`https://github.com/ffreedomfree/agy-bar`)
- Native macOS 14+ Menu Bar app (~2.7 MB, zero third-party deps) built to monitor all of these perks in one glance:
  - Antigravity live weekly quotas (`agy -p "/usage" --output-format json`)
  - Multi-currency GCP `$300` / `$100` credits (`$`, `€`, `£`, `¥`, `HK$`, `NT$`) with `2026-11-16` **`VPS ✅/❌` and `API ✅/❌`** policy badges & pre-discount runway
  - Colab CU balance + active GPU anti-idle warnings (`colab whoami && colab usage`)
  - Google Flow credit tracking via headless CDP multi-account sync
