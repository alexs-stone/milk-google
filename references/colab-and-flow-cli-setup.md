# Colab CLI, Google Flow (`gflow-cli` vs Browser), AI Studio, `gemini-api` & PAL MCP / Colab、Flow、AI Studio 与 MCP 工具链指南

Covers Workflows 4, 5, and 6: **Google Colab Compute Units**, **Google Flow (`gflow-cli` vs Browser Automation)**, **AI Studio + `gemini-api` CLI**, **PAL MCP**, and **Agy Bar**.
涵盖流程 4、5、6：**Google Colab 算力单元**、**Google Flow（`gflow-cli` 与浏览器自动化对比）**、**AI Studio + `gemini-api` CLI**、**PAL MCP** 与 **Agy Bar**。

---

## 1. Workflow 4: Google Colab Compute Units (`google-colab-cli` v0.8.0+) / Colab 算力与 CLI

- **Included Perks / 权益额度**: Google AI Ultra includes **2,500 Compute Units (CU)**; Google AI Pro includes **500 CU** (plus Pro/Ultra GPU access). / AI Ultra 含 **2,500 CU**，AI Pro 含 **500 CU**。
- **Install / 安装**:
  ```bash
  uv tool install google-colab-cli
  # or / 或: pip install google-colab-cli
  colab skill   # prints built-in colab-operator docs / 查看内置技能说明
  ```

### Authentication: OAuth2 vs. 4-Scope ADC / 认证方式：OAuth2 与四作用域 ADC
`colab` (`v0.8.0+`) supports `--auth={oauth2,adc}` (placed **before** the subcommand; default is `oauth2`):
`colab` 支持前置全局参数 `--auth={oauth2,adc}`（默认 `oauth2`）：
- **OAuth2 (`--auth=oauth2`, interactive browser consent / 桌面交互授权)**:
  - Useful for local desktop checks: `colab whoami` and `colab usage` inspect active account, scopes, burn rate, and remaining CU balance. Caches token in the OS keyring (`keyring`) and requires browser consent on first run (human step). / 适合本地桌面端查看账号、速率与余量；Token 存系统钥匙串，首次需浏览器授权。
- **4-Scope ADC (`--auth=adc`, recommended for headless / agent runs / 无头与 Agent 推荐)**:
  - Re-mint Application Default Credentials with **all four required scopes** (human login step): / 使用以下四个完整作用域生成 ADC：
    ```bash
    gcloud auth application-default login \
      --scopes=openid,https://www.googleapis.com/auth/cloud-platform,https://www.googleapis.com/auth/userinfo.email,https://www.googleapis.com/auth/colaboratory
    ```
  - **Why all 4 scopes / 缺一不可的原因**: `userinfo.email` prevents `401` on `colab.research.google.com`, `colaboratory` unlocks Colab APIs, and `openid` + `cloud-platform` are required by `gcloud`.
  - **Never confuse `colab auth` with CLI auth / 切勿混淆 `colab auth`**：`colab auth -s <name>` injects *VM-side* GCP creds into a kernel (interactive/human-only) and does NOT fix CLI `401`/`403` errors!

### GPU Burn Rates & Ephemeral Agent Execution / GPU 消耗速率与非阻塞执行规范
| Accelerator / 加速卡 | Typical Burn Rate / 典型消耗速率 | Best Use Case / 适用场景 |
|---|---|---|
| **T4** | **~1.15 CU/h** | Lightweight inference, PyTorch smoke tests, small adapters / 轻量推理与测试 |
| **L4** | **~1.94 CU/h** | Medium vision/audio/LLM workloads (24 GB VRAM) / 中等显存训练与推理 |
| **A100** | **~12 CU/h** | Heavy training/eval (monitors strictly!) / 重型训练（消耗极快） |

> Check exact live rates anytime with `colab usage`. / 随时运行 `colab usage` 核对实时扣费速率。

**Golden Agent Pattern — Ephemeral `colab run` (Never Leave GPUs Idle!) / 黄金模式：阅后即焚 `colab run`**:
```bash
# Provision T4 VM -> execute script.py -> stream stdout -> tear down VM automatically!
# 自动申请 T4 -> 执行脚本 -> 返回输出 -> 结束后自动销毁释放，零闲置浪费！
colab --auth=adc run --gpu T4 script.py
```
- **FORBIDDEN in agents (TTY-blocking traps) / Agent 严禁调用的阻塞命令**:
  - NEVER run `colab repl`, bare `colab ssh` (without `-- CMD`), `colab auth`, or `colab drivemount` — they expect a TTY and hang (or leak a billable VM). / 严禁调用上述交互命令，会卡死并持续扣 CU。
- **Cleanup & Anti-Idle Check / 清理与防挂机检查**:
  ```bash
  colab --auth=adc sessions          # inspect active VMs / 查看活跃会话
  colab --auth=adc stop -s <name>    # stop idle GPU VM immediately / 立即停机释放
  ```

---

## 2. Workflow 5: Google Flow (25,000 CR/mo) — `gflow-cli` vs. Browser Automation

Google AI Ultra includes **25,000 monthly AI Credits** for **Google Flow** (`https://flow.google.com/`, Veo video & Imagen image generation).
Google AI Ultra 每月赠送 **25,000 AI 积分** 用于 **Google Flow**（Veo 视频与 Imagen 图像生成）。

### Install `gflow-cli` (`v0.106.0+`) / 安装 `gflow-cli`
```bash
uv tool install gflow-cli
# Exposes 3 aliases / 提供三个命令别名: gflow, flow, gflow-cli
gflow --version
gflow doctor        # read-only health check / 只读环境与直连体检
gflow credits list  # read Flow credit balances without spending / 查询积分余额（零消耗）
```

### Critical Decision Matrix: `gflow-cli` vs. Built-in Browser Subagent / 何时用 `gflow-cli` vs 浏览器自动化

| Environment / 运行环境 | Recommended Path / 推荐方案 | Why / 原因 |
|---|---|---|
| **Local desktop with system Google Chrome installed** (typical **Claude Code** / **Codex CLI** host) | **`gflow-cli`** (`gflow auth login`, `gflow credits`, `gflow video`, `gflow image`) — or **Playwright / Chrome MCP** | `gflow-cli` relies on local Chrome/CDP sessions (`gflow auth login` / `gflow auth renew`) for auth and browser-backed fallback. / `gflow-cli` 依赖本地系统 Chrome 完成登录与浏览器回退。 |
| **Antigravity (`agy`) headless / no-system-Chrome environments** | **Antigravity built-in `browser` subagent** (`Model: "flash"`) — **NEVER** call `gflow-cli` | Without system Chrome, `gflow-cli` browser auth/fallback fails. Built-in `browser` subagent runs natively at 1× quota! / 无系统 Chrome 时调用 `gflow-cli` 会失败，应走内置 `browser` 子代理。 |
| **CAPTCHA / "Unusual activity" / Login challenge** | **STOP and hand over to human** in visible browser / **立即停机交由用户手动处理** | Never attempt to bypass CAPTCHAs or anti-bot gates. / 严禁尝试任何绕过验证码操作。 |

### Antigravity Built-in `browser` Subagent Staging Rule / Antigravity 浏览器子代理传图规范
The Antigravity `browser` subagent is sandboxed and **cannot** read arbitrary workspace paths directly:
Antigravity 内置 `browser` 子代理处于沙箱中，无法直接读取任意工作区路径：
1. Copy reference start/end frames into `<Artifact Directory Path>/browser_sandbox/uploads/<single-segment-filename>` (single filename segment, no nested subdirectories). / 先把首尾帧图片复制到该上传目录（单层文件名，不可套子目录）。
2. Pass only the bare `<single-segment-filename>` in the `browser` subagent prompt for `setInputFiles` / `fileChooser.setFiles`. / 仅在提示词中传入纯文件名。
3. Reuse the same `browser` subagent via `send_message` for follow-up shots. / 后续镜头通过 `send_message` 复用同一子代理会话。

### Flow Cost & Content-Policy Guardrails / 积分保护与提示词合规护栏
1. **Disable `AI Credit Overages` (CRITICAL)**: Set **`AI Credit Overages` -> `Never`** in Antigravity settings so coding sessions never silently drain your 25,000/mo Flow video credits! / 在 Antigravity 设置中务必将 **`AI Credit Overages`** 设为 **`Never`**，防止写代码超额时静默扣光 Flow 视频积分！
2. **Keep `outputs = 1`**: Never burn 2–4 takes unless explicitly asked. / 默认单次输出 `outputs = 1`。
3. **Policy-safe prompting**: Avoid trigger words (`child`, `young teen`, `kid`, `trapped`, `blood`, distressing peril); structure neutrally (`[Style] + [Subject/Wardrobe] + [Action/Physics] + [Camera] + [Lighting] + [Audio]`) and wait 2–3s between submissions. / 规避敏感触发词，连续提交间隔 2–3 秒。

---

## 3. Workflow 6: AI Studio, `gemini-api` CLI (`v0.5.0`), PAL MCP & Agy Bar

### A. AI Studio Free Tier Quotas (2026 Verified) & `gemini-api` CLI (`v0.5.0`) / AI Studio 免费层实测配额与 `gemini-api` CLI
- **Isolation Rule / 物理防反撸隔离原则**: Always create a dedicated GCP project **with NO billing account attached** at `https://aistudio.google.com/apikey` for Free Tier keys so calls can never spill onto a credit card. Quotas apply **per GCP project** (multiple keys in one project share the pool) and reset daily at **midnight Pacific Time**. Note that Free Tier inputs/outputs may be used by Google for product improvement (use Paid Tier for confidential code/data). / 务必在 AI Studio 新建**不绑结算卡的独立项目**获取免费 Key（按项目计池，太平洋时间每日午夜重置；注意免费层输入默认可能用于改进产品，敏感数据请走月度赠金付费层）。

| Model Family / 模型系列 | Free Tier RPM | Free Tier TPM | Free Tier RPD (Daily / 每日请求上限) | Notes / 适用场景 |
|---|---|---|---|---|
| **`gemini-4-hydrogen`**, **`gemini-3.8-flash`** (`3.6` / `3` / `2.5 Flash`) | **5 RPM** | **250K TPM** | **20 RPD** | Default CLI / high-quality low-frequency queries / 日常高质轻量调用 |
| **`gemini-3.5-flash-lite`**, **`gemini-3.1-flash-lite`** | **15 RPM** | **250K TPM** | **500 RPD** | Best free workhorse for cron bots, RSS & earnings extraction / 定时脚本与摘要首选 |
| **`gemma-4-26b`**, **`gemma-4-31b`** | **30 RPM** | **16K TPM** | **14,400 RPD** | High-volume batch classification & text cleaning / 高频分类与清洗大水喉 |
| **`gemini-embedding-1` / `2`** | **100 RPM** | **30K TPM** | **1,000 RPD** | Zero-cost personal RAG & vector indexing / 个人 RAG 向量库 |
| **`gemini-3.8-live`** (Multimodal Live API) | **Unlimited** | **65K TPM** | **Unlimited** | Real-time bidirectional voice/video (`2.5 Native Audio`: `1M TPM`) |
| **`gemini-decision-1`** / **`flash-tts`** / **`3.5-transcribe`** | `200` / `3` / `3` RPM | `50K` / `10K` / `10K` | **`10,000` / `10` / `25` RPD** | Calibrated decisions, speech synthesis & transcription |
| **`gemini-4-carbon`**, **`gemini-4-neon`**, **`gemini-4-argon`**, **`3.1 / 2.5 Pro`**, **`Omni 1.2`**, **`Genie 4`**, **`Nano Banana`**, **`Gemini 3+ Search/Maps Grounding`** | **0** | **0** | **0 (Paid Only)** | Must route to billing-linked project backed by **`$100/$40/$10` Monthly Credits** / 免费层为 0，必须走月赠金项目 |

- **Auth note for agents**: `gemini-api configure` is **human-interactive** (prompts in terminal). Agents should rely on an already-configured host `GEMINI_API_KEY` environment variable or MCP env config, and test safely with `--dry-run`:
  `gemini-api configure` 为**人工交互式向导**；Agent 应直接通过环境中的 `GEMINI_API_KEY` 或 MCP 配置调用，并使用 `--dry-run` 预演：
  ```bash
  export GEMINI_API_KEY="<your-key>"   # human sets on host; agents never read .env*
  gemini-api models                    # offline curated catalog (zero spend / 零费用)
  gemini-api generate --dry-run -m gemini-4-hydrogen "Hello"
  gemini-api generate --output-format json --usage -m gemini-4-neon "Summarize..."
  ```
- Remember the **Nov 16, 2026 rule**: billing-linked keys for `gemini-4-neon` / `gemini-4-carbon` require **`$100/$40/$10` Monthly Gen AI & Cloud Credits** (NOT `$300`-only Free Trial). / 付费模型必须绑定含 `$100/$40/$10` 全能赠金的结算账号。

### B. PAL MCP (`pal-mcp-server`) & `mcp>=1.0.0,<2.0.0` Constraint / PAL MCP 依赖约束
- `pal-mcp-server` bridges Gemini / OpenAI / custom models into **Claude Code**, **Codex CLI**, and **Antigravity**.
- **Dependency Gotcha (`mcp>=1.0.0,<2.0.0`)**: Pin **`mcp>=1.0.0,<2.0.0`** when installing or troubleshooting in isolated `uv` environments so a `mcp` 2.x upgrade does not break `pal-mcp-server`:
  安装或排查 `pal-mcp-server` 时务必锁定 **`mcp>=1.0.0,<2.0.0`**，避免 `mcp 2.x` 破坏兼容性：
  ```bash
  uv tool install --with "mcp>=1.0.0,<2.0.0" pal-mcp-server
  ```

### C. Agy Bar (`https://github.com/alexs-stone/agy-bar`) / 配套 macOS 菜单栏监控
- Native macOS 14+ Menu Bar app (~2.7 MB, zero third-party deps) acting as the **Step 2 Daily Monitor** after you claim perks with **Milk Google (`milk-google`)**: / 使用 **「薅干谷歌 (`milk-google`)」** 领完权益后的 **第二步日常盯盘工具**（约 2.7 MB 零依赖原生 macOS 菜单栏应用）：
  - Closed-loop onboarding: if you add a brand-new or `$0` unclaimed account in Agy Bar, it automatically surfaces a 1-click callout to copy the `milk-google` install command or starter prompt back to Step 1. / 双向闭环：在 Agy Bar 中添加未领赠金的 `$0` 账号时，会自动弹出引导卡片一键复制 `milk-google`（薅干谷歌）安装命令或唤醒词带你完成领取。
  - Antigravity live weekly quotas (`agy -p "/usage" --output-format json`)
  - Multi-currency GCP `$300` / `$100` credits (`$`, `€`, `£`, `¥`, `HK$`, `NT$`) with `2026-11-16` **`VPS ✅/❌` and `API ✅/❌`** policy badges & pre-discount runway
  - Colab CU balance + active GPU anti-idle warnings (`colab whoami && colab usage`)
  - Google Flow credit balances via headless CDP multi-account sync
