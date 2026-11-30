# Agent-Specific Playbooks & Pitfall Checklists / 三大 Agent 专属执行手册与防坑清单

How **Google Antigravity (`agy`)**, **Claude Code (`claude`)**, and **OpenAI Codex CLI (`codex`)** each execute this skill cleanly, safely, and without quota/sandbox traps.
详细说明 **Google Antigravity (`agy`)**、**Claude Code (`claude`)** 与 **OpenAI Codex CLI (`codex`)** 在本技能下的正确调用方式、权限边界与防坑清单。

---

## 1. Google Antigravity (`agy`) Playbook / Antigravity 执行手册

### Install Paths / 安装路径
- `~/.gemini/config/skills/google-ai-perks/SKILL.md`
- `~/.agents/skills/google-ai-perks/SKILL.md`

### 1× Quota Guardrail (CRITICAL) / 1× 配额保护红线
- **English**: **NEVER** create, register, or invoke custom agents (`~/.gemini/config/agents/*`, `.agents/agents/*`, plugin custom agents, or `--agent <custom>`), which incur **4× quota burn**. Delegate only to the default agent or built-in subagents (`research`, `browser`, `self`, `image-generator`, `/swarm` default workers).
- **简体中文**：**严禁**创建、注册或调用任何自定义 Agent（`~/.gemini/config/agents/*`、`.agents/agents/*`、插件自定义 Agent 或 `--agent <custom>`），它们会触发 **4× 配额消耗**；仅允许使用默认 Agent 或内置子代理。

### Built-in `browser` Subagent for Flow & Web Claiming / 内置 `browser` 子代理规范
- **English**:
  - Invoke `invoke_subagent` with `TypeName: "browser"` and `Model: "flash"` (1× quota).
  - **Do NOT run `gflow-cli` / `gflow`** when system Chrome is omitted on the host — use the built-in `browser` subagent instead.
  - **Upload staging**: Copy local frames to `<Artifact Directory Path>/browser_sandbox/uploads/<single-segment-filename>` (single filename segment, no nested folders) and pass only `<single-segment-filename>` in the prompt.
  - **Human handoff**: On `console.cloud.google.com/freetrial/signup` (card entry), `me.developers.google.com/benefits`, Google login/2FA/Passkey, or any CAPTCHA / "unusual activity" check, **STOP immediately** and hand over to the user in the visible browser pane.
  - **Credit protection**: Set **`AI Credit Overages` -> `Never`** in Antigravity settings so coding never drains Flow video credits.
- **简体中文**：
  - 使用 `invoke_subagent`（`TypeName: "browser"`、`Model: "flash"`，1× 标准配额）操作 `flow.google.com`。无系统 Chrome 时严禁调用 `gflow-cli`。
  - 本地图片必须先复制到 `<Artifact Directory Path>/browser_sandbox/uploads/<single-segment-filename>`（单层文件名），再向子代理传入纯文件名。
  - 遇到绑卡、点领赠金、2FA/Passkey 或验证码时**立即停止并交由用户处理**；并在设置中把 **`AI Credit Overages`** 设为 **`Never`**。

### Antigravity Shell & Tool Checklist / 命令行检查清单
- Colab: `colab --auth=adc run --gpu T4 script.py` (never `colab repl` or bare `colab ssh`), followed by `colab --auth=adc sessions` check.
- GCP / SSH: `gcloud ... --quiet`, `--network-tier=STANDARD`, `--boot-disk-type=pd-standard`, `mkdir -p ~/.ssh && ssh-keygen -t ed25519 -N ""`, verify via `ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new <alias>`.
- PAL MCP / CLI: pin `mcp>=1.0.0,<2.0.0` for `pal-mcp-server`; use `gemini-api` (`v0.5.0`) with `--dry-run` (never run interactive `gemini-api configure` from an agent).

---

## 2. Claude Code (`claude`) Playbook / Claude Code 执行手册

### Install Path / 安装路径
- `~/.claude/skills/google-ai-perks/SKILL.md` (with `references/` alongside it; installed cleanly by `./install.sh --target claude`).

### Native Execution Model / 原生执行方式
- **English**:
  - **Zero Antigravity lock-in**: Execute CLI workflows natively via **`Bash`**, requesting explicit user confirmation before billable or stateful cloud mutations (`gcloud billing budgets create`, `gcloud compute instances create`, `gcloud compute instances add-metadata`, `uv tool install`). Read-only diagnostics (`gcloud config get-value project`, `colab --auth=adc sessions`, `colab usage`, `gflow doctor`, `gemini-api models`) can run cleanly as checks.
  - **Interactive browser handoff**: Pause cleanly and give the user exact URLs for human-only browser actions (`console.cloud.google.com/freetrial/signup` card verification, `me.developers.google.com/benefits` monthly Apply, UI `$50/mo` budget setup, `gcloud auth application-default login` 4-scope consent, or `gflow auth login`).
  - **Google Flow options**: Use `gflow-cli` if **system Chrome** is installed on the host, **Playwright / Chrome MCP** if configured, or hand off prompt + parameters (`outputs=1`, `Veo 3.1 Fast`/`Quality`, `16:9`) for manual Flow submission.
- **简体中文**：
  - **无 Antigravity 绑定**：通过原生 **`Bash`** 工具执行非交互命令；涉及扣费或改状态的操作（建预算、建 VPS、改元数据、装工具）前先向用户确认。
  - **浏览器操作移交**：绑卡试⽤、每月领赠金、OAuth 网页授权或验证码统一暂停并给出明确步骤交由用户完成。
  - **Flow 方案**：本机装有 Chrome 时可用 `gflow-cli`；否则走 Playwright / Chrome MCP 或将优化后的提示词交给用户手动提交（保持 `outputs=1`）。

### Claude Code Non-Interactive Bash Guardrails / 非交互防卡死规范
- Always pass `--quiet` to `gcloud` creation/mutation commands. / `gcloud` 变更命令必带 `--quiet`。
- Run `mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"` first, and pass `-N ""` to `ssh-keygen` only if `~/.ssh/id_ed25519` is missing. / 先建目录，仅在缺失时用 `-N ""` 生成密钥。
- Verify SSH with `ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new <alias>` so first-boot VMs never hang or fail on host key prompts. / 验证 SSH 必带 `BatchMode=yes` 与 `StrictHostKeyChecking=accept-new`。
- Always use `colab --auth=adc run --gpu T4 script.py` (never `colab repl`, `colab auth`, `colab drivemount`, or bare `colab ssh`), and use `GEMINI_API_KEY` env/MCP config instead of interactive `gemini-api configure`. / 严禁调用任何会阻塞 TTY 的交互命令。

---

## 3. OpenAI Codex CLI (`codex`) Playbook / Codex CLI 执行手册

### Install Paths / 安装路径
- Primary cross-agent path: `~/.agents/skills/google-ai-perks/SKILL.md`
- Codex skills path: `~/.codex/skills/google-ai-perks/SKILL.md` (`./install.sh` installs to both `~/.agents/skills/` and `~/.codex/skills/` cleanly).

### Sandbox & Approval Awareness / 沙箱与审批边界（极其重要）
Codex CLI runs commands inside a sandboxed environment by default (network disabled, restricted filesystem writes, restricted keychain/browser access). **Flag these upfront before running**:
Codex CLI 默认运行在沙箱中（禁网、限制目录写入、限制钥匙串与浏览器访问），运行以下操作前务必先说明所需权限并请求批准：

| Command / 操作 | Requires / 所需权限 | Codex Behavior & Guidance / Codex 处理建议 |
|---|---|---|
| `uv tool install ...` | Network + writes to `~/.local/share/uv` | Request escalation / host approval once; verify with `--version`. / 申请网络与安装目录权限一次即可。 |
| `gcloud auth ...` / `gcloud compute ...` / `gcloud billing ...` | Network + writes to `~/.config/gcloud` + browser (for login) | Have user run browser `gcloud auth` login on host; request network approval for `gcloud ... --quiet`. / 登录交由宿主机浏览器，命令加 `--quiet`。 |
| `colab --auth=adc ...` | Network + `~/.config/colab-cli` + ADC JSON | **Prefer `--auth=adc` over `--auth=oauth2`** in Codex! `oauth2` uses macOS Keychain (`keyring`) and browser consent which often fail inside sandboxes. / **优先用 `--auth=adc`**，避免沙箱钥匙串失败。 |
| `gflow-cli` (`gflow`, `flow`) | Network + local system Chrome + `~/.local/share/gflow` | Only run if host has system Chrome AND approval is granted; otherwise fall back to Playwright/Chrome MCP or manual browser handoff. / 仅在宿主机有 Chrome 且获批时使用。 |
| `ssh-keygen` / `~/.ssh/config` / `ssh` | Writes to `~/.ssh/` + outbound TCP/22 | Request approval before writing `~/.ssh/`; run `mkdir -p ~/.ssh` first; never print private keys (`id_ed25519`). / 申请写 `~/.ssh/` 与 TCP/22 出站权限，严禁输出私钥。 |

### Codex Non-Interactive & Verification Checklist / Codex 防卡死与验证清单
- Non-interactive flags required: `mkdir -p ~/.ssh`, `ssh-keygen -t ed25519 -N ""`, `gcloud ... --quiet`, `ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new`, `colab --auth=adc run --gpu T4 script.py`. / 所有命令均使用非交互标志。
- Never call `colab repl`, `colab auth`, `colab drivemount`, interactive `gemini-api configure`, or bare `colab ssh`. / 严禁调用 TTY 阻塞命令。
- Never read or print `.env*`, `~/.ssh/id_*` private keys, real emails, billing IDs, project IDs, or real IPs. / 严禁读取或泄露任何真实密钥与个人敏感信息。
