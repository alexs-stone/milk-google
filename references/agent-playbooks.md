# Agent-Specific Playbooks & Pitfall Checklists / 三大 Agent 专属执行手册与防坑清单

How **Google Antigravity (`agy`)**, **Claude Code (`claude`)**, and **OpenAI Codex CLI (`codex`)** each execute this skill cleanly, safely, and without quota/sandbox traps.
详细说明 **Google Antigravity (`agy`)**、**Claude Code (`claude`)** 与 **OpenAI Codex CLI (`codex`)** 在本技能下的正确调用方式、权限边界与防坑清单。

---

## 1. Google Antigravity (`agy`) Playbook

### Install Paths / 安装路径
- `~/.gemini/config/skills/google-ai-perks/SKILL.md`
- `~/.agents/skills/google-ai-perks/SKILL.md`

### 1× Quota Guardrail (CRITICAL) / 1× 配额保护红线
- **NEVER** create, register, or invoke custom agents (`~/.gemini/config/agents/*`, `.agents/agents/*`, plugin custom agents, or `--agent <custom>`), which incur **4× quota burn**.
- Only use the default agent or Antigravity's built-in subagents (`research`, `browser`, `self`, `image-generator`, `/swarm` default workers).

### Built-in `browser` Subagent for Google Flow & Web Claiming / 内置 `browser` 子代理流程
- Always invoke `invoke_subagent` with `TypeName: "browser"` and `Model: "flash"` (1× quota).
- **Do NOT run `gflow-cli` / `gflow`** on Antigravity workstations where system Chrome is omitted — use the built-in `browser` subagent instead.
- **Image upload staging**: Copy local reference frames to `<Artifact Directory Path>/browser_sandbox/uploads/<single-segment-filename>` (single filename segment, no nested folders) and pass only `<single-segment-filename>` to the `browser` subagent.
- **Human handoff**: On `console.cloud.google.com/freetrial/signup` (card entry), `me.developers.google.com/benefits`, Google login/2FA/Passkey, or any CAPTCHA / "unusual activity" check, **STOP immediately** and ask the user to complete it in the visible browser pane. Never attempt to bypass CAPTCHAs or payment gates.
- **Credit protection**: Remind the user to set **`AI Credit Overages` -> `Never`** in Antigravity settings so coding never burns Flow video credits.

### Antigravity Shell & Tool Checklist / 命令行检查清单
- Colab: `colab --auth=adc run --gpu T4 script.py` (never `colab repl` or bare `colab ssh`), followed by `colab --auth=adc sessions` check.
- GCP / SSH: `gcloud ... --quiet`, `--network-tier=STANDARD`, `--boot-disk-type=pd-standard`, `ssh-keygen -t ed25519 -N ""`, verify with `ssh -o BatchMode=yes <alias>`.
- PAL MCP: pin `mcp>=1.0.0,<2.0.0` if reinstalling `pal-mcp-server`; use `gemini-api` (`v0.5.0`) with `--dry-run` before sending paid requests.

---

## 2. Claude Code (`claude`) Playbook

### Install Path / 安装路径
- `~/.claude/skills/google-ai-perks/SKILL.md` (with `references/` alongside it; installed cleanly by `./install.sh --target claude`).

### Native Execution Model / 原生执行方式
- **No Antigravity lock-in**: Claude Code executes CLI workflows natively via its **`Bash`** tool, asking for explicit user confirmation before mutating cloud resources or installing tools:
  - Billable / stateful commands requiring user sign-off: `gcloud billing budgets create`, `gcloud compute instances create`, `gcloud compute instances add-metadata`, `uv tool install ...`.
  - Read-only / safe diagnostic commands: `gcloud config get-value project`, `colab --auth=adc sessions`, `colab usage`, `gflow doctor`, `gemini-api models`, `ssh -o BatchMode=yes <alias> "uptime"`.
- **Interactive Browser Handoff**: Since Claude Code operates primarily in the terminal, pause cleanly and give the user the exact URL and checklist for human-only web actions:
  1. `$300` Free Trial card verification: `https://console.cloud.google.com/freetrial/signup`
  2. Monthly `$100/$40/$10` benefit claim: `https://me.developers.google.com/benefits` (**Apply** -> billing account `01XXXX-XXXXXX-XXXXXX`)
  3. `$50/mo` Pre-Discount Budget Alert (if done via UI instead of CLI)
  4. `gcloud auth application-default login --scopes=...` (4 scopes) or `gflow auth login` when browser consent is needed.
- **Google Flow Options in Claude Code**:
  - If **system Chrome** is installed on the host: use `gflow-cli` (`gflow auth login`, `gflow credits list`, `gflow video ...`, `gflow image ...`).
  - If **Playwright / Chrome MCP** is configured: drive `https://flow.google.com/` via MCP with `outputs=1` and stop immediately on CAPTCHAs.
  - Otherwise: hand off prompt + parameters (`outputs=1`, `Veo 3.1 Fast`/`Quality`, `16:9`) to the user for manual Flow submission.

### Claude Code Non-Interactive Bash Guardrails / 非交互防卡死规范
- Always pass `--quiet` to `gcloud` creation/mutation commands.
- Always pass `-N ""` to `ssh-keygen` (and guard with `if [ ! -f ~/.ssh/id_ed25519 ]; then ...`) so it never prompts or overwrites.
- Always pass `-o BatchMode=yes` when testing SSH connectivity.
- Always use `colab run --gpu T4 script.py` (never `colab repl`, `colab auth`, `colab drivemount`, or bare `colab ssh`).

---

## 3. OpenAI Codex CLI (`codex`) Playbook

### Install Paths / 安装路径
- Primary cross-agent path: `~/.agents/skills/google-ai-perks/SKILL.md`
- Codex skills path: `~/.codex/skills/google-ai-perks/SKILL.md` (`./install.sh` installs to both `~/.agents/skills/` and `~/.codex/skills/` cleanly).

### Sandbox & Approval Awareness / 沙箱与审批边界（极其重要）
Codex CLI runs commands inside a sandboxed environment by default (network disabled, restricted filesystem writes, restricted keychain/browser access). **Flag these upfront before running**:

| Command / 操作 | Requires / 所需权限 | Codex Behavior & Guidance / Codex 处理建议 |
|---|---|---|
| `uv tool install ...` | Network + writes to `~/.local/share/uv` | Request escalation / host approval once; verify with `--version`. |
| `gcloud auth ...` / `gcloud compute ...` / `gcloud billing ...` | Network + writes to `~/.config/gcloud` + browser (for login) | Tell user to run `gcloud auth login` / `application-default login` on host if browser needed; request network approval for `gcloud ... --quiet`. |
| `colab --auth=adc ...` | Network + `~/.config/colab-cli` + `~/.config/gcloud/application_default_credentials.json` | **Prefer `--auth=adc` over `--auth=oauth2`** in Codex! `oauth2` relies on macOS Keychain (`keyring`) and browser consent which often fail inside sandboxed shells. |
| `gflow-cli` (`gflow`, `flow`) | Network + local system Chrome + `~/.local/share/gflow` | Only run if host has system Chrome AND user approves network/Chrome access; otherwise fall back to Playwright/Chrome MCP or manual browser handoff. |
| `ssh-keygen` / `~/.ssh/config` / `ssh -o BatchMode=yes` | Writes to `~/.ssh/` + outbound TCP/22 | Request approval before touching `~/.ssh/`; never print private keys (`id_ed25519`). |

### Codex Non-Interactive & Verification Checklist / Codex 防卡死与验证清单
- Non-interactive flags required: `ssh-keygen -t ed25519 -N ""`, `gcloud ... --quiet`, `ssh -o BatchMode=yes`, `colab --auth=adc run --gpu T4 script.py`.
- Never call `colab repl` or interactive `colab ssh` without `-- CMD`.
- Never read or print `.env*`, `~/.ssh/id_*` private keys, real emails, billing IDs, project IDs, or real IPs in skill outputs or logs.
