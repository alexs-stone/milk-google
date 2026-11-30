# GCP Credits & Nov 16, 2026 Policy Guide / GCP 赠金与 2026-11-16 新规详解

Bilingual guide for claiming, stacking, and routing **GCP $300 Free Trial** and **Google AI Ultra/Pro Monthly Gen AI & Cloud Credits ($100 / $40 / $10)** without surprise bills.
本文档提供 **GCP $300 试用赠金** 与 **Google AI Ultra/Pro 每月开发者赠金（$100 / $40 / $10）** 的完整领取、叠加、计费路由与防踩坑指南。

---

## 1. Credit Programs at a Glance / 两大赠金体系对比

| Attribute / 属性 | GCP $300 Free Trial (Welcome Credit) | Google AI Ultra/Pro Monthly Credits ($100 / $40 / $10) |
|---|---|---|
| **Claim URL / 领取入口** | `https://console.cloud.google.com/freetrial/signup` | `https://me.developers.google.com/benefits` |
| **Eligibility / 适用账号** | New GCP billing accounts (one-time per billing profile) / 新建 GCP 结算账号 | Google AI Ultra (`$100/mo`), AI Pro / Developer tiers (`$40/mo` or `$10/mo`) |
| **Validity / 有效期** | 90 days (standard Free Trial window) / 90 天 | **12 months per monthly grant (stackable!) / 每次领取有效期 12 个月（可逐月叠加）** |
| **VPS / Compute / Infra** | ✅ Covered (`Compute Engine`, `Cloud Run`, `GCS`, etc.) / 支持基础设施 | ✅ Covered (`Compute Engine`, `Cloud Run`, `GCS`, etc.) / 支持基础设施 |
| **Gemini API & Vertex AI** | ❌ **EXCLUDED since Nov 16, 2026** / **2026-11-16 起不再覆盖** | ✅ **Covered** (paid `gemini-4-neon`, `gemini-4-carbon`, `Vertex AI`) / **覆盖** |
| **Multi-Currency / 多币种** | Converted to billing profile currency (e.g., `EUR €257.47`) / 按结算币种折算 | Granted in USD equivalent or billing currency / 按账号结算币种入账 |

---

## 2. Workflow 1: Claiming the GCP $300 Free Trial / 领取 GCP $300 试用赠金

### English Steps
1. Sign in to Google Cloud with your target account (e.g., `your-name@gmail.com`) and open `https://console.cloud.google.com/freetrial/signup`.
2. Select your country/currency profile and complete **card / billing verification** (human-only step: an agent must **stop** and hand over to the user for card/OTP entry).
3. Verify the billing account (`01XXXX-XXXXXX-XXXXXX`) appears in **Billing -> Overview -> Credits**.
4. **Understand Free Trial Protection Mode vs. Paid Upgrade (`FreeTrialUpgrade`)**:
   - By default, a new account stays in **Free Trial protection mode**: Google will **not** auto-charge your card when the $300 expires or if you hit trial limits (certain quotas like GPUs/high-core VMs are restricted).
   - Clicking **Upgrade** (`Activate full account` / `FreeTrialUpgrade`) unlocks full GCP quotas and removes trial restrictions, **but** any usage not covered by an active credit (or exceeding credits) will charge your card automatically.
   - **Rule**: Keep Free Trial protection mode ON unless you explicitly need full-account quotas or attach a `$100/mo` stackable developer grant and set a `$50/mo` pre-discount budget alert first.

### 简体中文步骤
1. 使用目标账号（如 `your-name@gmail.com`）打开 `https://console.cloud.google.com/freetrial/signup`。
2. 选择国家/地区与结算币种，完成**信用卡/账单验证**（必须由用户本人手动操作，Agent 遇到银行卡/验证码页面必须**立即停止并交由用户处理**）。
3. 进入 **Billing（结算）-> Overview -> Credits**，确认新结算账号 `01XXXX-XXXXXX-XXXXXX` 已收到试用赠金。
4. **区分试用保护模式（Free Trial Protection）与正式升级（`FreeTrialUpgrade`）**：
   - 默认处于**试用保护模式**：赠金用完或到期不会自动扣信用卡，但会限制部分配额（例如 GPU 或高配机型）。
   - 点击 **Upgrade（升级正式账号 / `FreeTrialUpgrade`）** 会解除配额限制，但此后**所有未被有效赠金覆盖的费用都会直接扣卡**。
   - **安全原则**：在建立 `$50/mo` 折前预算告警之前不要盲目升级；即使升级，也应搭配可覆盖 API 的每月开发者赠金与低配 VPS 规格。

### CRITICAL Nov 16, 2026 Policy Rule / 2026 年 11 月 16 日关键新规
- **What changed**: Effective **November 16, 2026**, the GCP **$300 Free Trial Welcome Credit covers infrastructure ONLY** (Compute Engine VPS, Cloud Run, Cloud Storage, Networking, GKE) and **explicitly excludes Gemini API (`generativelanguage.googleapis.com`) and Vertex AI**.
- **Consequence**:
  - If a project (`my-gcp-project`) is linked to a billing account that **only** has the `$300` Free Trial Welcome Credit, paid **Gemini API** and **Vertex AI** calls are **NOT** covered by that `$300` — if your account is upgraded (`FreeTrialUpgrade`), those calls bill directly to your credit card!
  - Always check your credit scope before linking a Gemini API key to a GCP billing account. Use **AI Studio Free Tier** for free prototyping, or attach **$100/$40/$10 Monthly Gen AI & Cloud Credits** for paid Gemini API (`gemini-4-neon`, `gemini-4-carbon`) and Vertex AI.
- **关键结论（中文）**：自 **2026-11-16** 起，GCP **$300 新手试用赠金仅限基础设施（VPS/Compute Engine/Cloud Run/存储等），不再抵扣 Gemini API 与 Vertex AI**。若账号已升级为正式版且只有 $300 赠金，调用付费 Gemini API / Vertex AI 会直接扣信用卡！

### Multi-Currency Trial Accounts / 多币种试用账号说明
- Google converts the $300 USD Welcome Credit into your billing profile's local currency at signup — for example, a Euro billing profile commonly shows **`EUR €257.47`** (or equivalent in `GBP`, `JPY`, `HKD`, `NT$`).
- That converted figure is expected and behaves identically to the $300 USD infra-only Welcome Credit. Track both the currency symbol and credit scope when estimating runway (or monitor automatically with [Agy Bar](https://github.com/ffreedomfree/agy-bar)).

---

## 3. Workflow 2: Monthly Gen AI & Cloud Credits ($100 / $40 / $10) / 每月开发者赠金

### Claiming Monthly (Stackable 12-Month Grants) / 每月领取与 12 个月叠加
1. Open `https://me.developers.google.com/benefits` while signed into your Google AI Ultra / Pro account.
2. Locate the **Google Cloud / Gen AI Monthly Credit** card (`$100/mo` for AI Ultra, `$40/mo` or `$10/mo` for eligible Pro/Developer tiers).
3. Click **Apply** -> select your target Cloud Billing Account (`01XXXX-XXXXXX-XXXXXX`) -> confirm.
4. **Repeat once every calendar month**:
   - Each claimed grant is **valid for 12 months** from activation.
   - **Stackable**: Claiming `$100` every month accumulates up to ~$1,200/yr in active overlapping credit balance on the same billing account!
   - **Dual coverage**: Unlike the `$300` Welcome Credit, these monthly developer grants cover **BOTH** GCP/VPS infrastructure **AND** paid **Gemini API** (`gemini-4-neon`, `gemini-4-carbon`, `gemini-4-hydrogen`) + **Vertex AI**.

### Net vs. List Pricing & Priority Consumption / 净价 vs 标价与扣减优先级
- **List cost vs. Net cost**:
  - In Cloud Billing Reports, **List cost (未折前标价)** is the raw usage price before credits; **Net cost (净账单)** is `List cost - Promotional credits` (which shows `$0.00` while credits cover usage).
  - **Trap**: If you leave default GCP budget filters enabled, GCP measures **Net cost ($0.00)** and **never alerts you** while your credits are burning down! Always configure your `$50/mo` budget alert with **Discounts** and **Promotions/Other savings** unchecked (see `references/gcp-vps-provisioning-and-ssh.md`).
- **Priority consumption**:
  - When multiple credits exist on one billing account (`01XXXX-XXXXXX-XXXXXX`), GCP evaluates **scope eligibility** first (e.g., Gemini API / Vertex AI usage can *only* draw from the `$100/$40/$10` Gen AI & Cloud grants, never from the post-Nov-16-2026 `$300` infra-only Free Trial), and for overlapping eligible infra usage (like a `$32.94/mo` Tokyo `e2-medium` VPS), credits are consumed by **scope specificity and earliest expiration** (normally draining the 90-day `$300` infra credit before the 12-month `$100` grants, though you should always verify in **Billing -> Credits**).

---

## 4. AI Studio Free Tier vs. Billing-Linked Paid API / AI Studio 免费层与付费 API 路由

1. **AI Studio Free Tier** (`https://aistudio.google.com/apikey`):
   - Zero-cost prototyping API key with rate limits. No Cloud Billing charges.
   - Note Google's Free Tier terms regarding prompt/data logging vs. Paid Tier data privacy.
2. **Billing-Linked Paid Tier (Funded by `$100/$40/$10` Monthly Credits)**:
   - Link the AI Studio project (`my-gcp-project`) to the billing account holding your **`$100/mo` Gen AI & Cloud Credits** (NOT a `$300`-only Free Trial account!).
   - Unlocks higher RPM/TPM quotas, zero-data-retention paid-tier terms, and frontier models (`gemini-4-carbon`, `gemini-4-neon`, `gemini-4-hydrogen`).
3. **CLI & Monitoring Verification / CLI 与监控验证**:
   - Inspect available models offline with `gemini-api models` (`gemini-api` `v0.5.0`) and preview calls safely with `gemini-api generate --dry-run ...`.
   - Monitor multi-currency credit balances, `2026-11-16` `VPS ✅/❌` and `API ✅/❌` eligibility badges, and pre-discount burn runway natively in macOS menu bar with **Agy Bar** (`https://github.com/ffreedomfree/agy-bar`).
