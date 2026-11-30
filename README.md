# google-ai-perks-skill

> **Bilingual (EN + 简体中文) Cross-Agent Skill** for **OpenAI Codex CLI**, **Claude Code**, and **Google Antigravity (`agy`)** to claim, protect, and automate all **Google AI Ultra / Pro & GCP Developer Perks**.
>
> **双语跨平台 Agent 技能**：适用于 **OpenAI Codex CLI**、**Claude Code** 与 **Google Antigravity (`agy`)**，一站式领取、保护与自动化 **Google AI Ultra / Pro 与 GCP 开发者全套权益**。

Companion menu bar monitor / 配套 macOS 状态栏监控工具: **[Agy Bar (`ffreedomfree/agy-bar`)](https://github.com/ffreedomfree/agy-bar)**

---

## What This Skill Covers / 涵盖能力

1. **GCP `$300` Free Trial & Nov 16, 2026 Policy**
   - Card verification & Free Trial protection mode vs. `FreeTrialUpgrade` behavior.
   - **Nov 16, 2026 rule**: `$300` Welcome Credit covers **infra only** (VPS/Compute Engine/Cloud Run) and **excludes Gemini API & Vertex AI**; multi-currency notes (e.g., `EUR €257.47`).
2. **`$100` / `$40` / `$10` Monthly Gen AI & Cloud Credits**
   - Monthly claim on `https://me.developers.google.com/benefits` (**12-month validity, stackable**), covering **both VPS/infra and paid Gemini API (`gemini-4-neon`, `gemini-4-carbon`) + Vertex AI**, plus Net vs. List pricing & priority consumption.
3. **`$50/mo` Pre-Discount Budget Guardrail + VPS + Passwordless SSH**
   - Pre-discount budget alerts (`EXCLUDE_ALL_CREDITS` / uncheck Discounts & Promotions, `50%/90%/100%`).
   - Credit-covered **Tokyo `e2-medium`** (`~$32.94/mo`, `pd-standard` 30 GB, `--network-tier=STANDARD` for 200 GB/mo free egress, Ops Agent OFF) vs. **US Always Free `e2-micro`**.
   - Safe `id_ed25519` generation, Compute Engine `ssh-keys` metadata merge, `~/.ssh/config` alias, and `ssh -o BatchMode=yes` verification.
4. **Google Colab (`2,500 CU` / `500 CU`) & `google-colab-cli` (`v0.8.0+`)**
   - 4-scope ADC (`openid`, `cloud-platform`, `userinfo.email`, `colaboratory`) vs. OAuth2, GPU burn rates (`T4 ~1.15`, `L4 ~1.94`, `A100 ~12 CU/h`), and ephemeral `colab run --gpu T4 script.py` without TTY-blocking traps.
5. **Google Flow (`25,000 CR/mo`) — `gflow-cli` (`v0.106.0+`) vs. Browser Subagent**
   - Clear routing: `gflow-cli` (when local system Chrome is installed) vs. Antigravity built-in `browser` subagent (`Model: "flash"`, `browser_sandbox/uploads/` staging) vs. Playwright / Chrome MCP.
   - Disabling Antigravity **`AI Credit Overages = Never`**, `outputs=1`, and policy-safe prompting.
6. **AI Studio, `gemini-api` CLI (`v0.5.0`), PAL MCP (`mcp>=1.0.0,<2.0.0`) & Agy Bar**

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
