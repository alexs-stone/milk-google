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
- **English**: Effective **November 16, 2026**, the GCP **$300 Free Trial Welcome Credit covers infrastructure ONLY** (Compute Engine VPS, Cloud Run, Cloud Storage, Networking, GKE) and **explicitly excludes Gemini API (`generativelanguage.googleapis.com`) and Vertex AI**. If a project (`my-gcp-project`) is linked to a `$300`-only Free Trial billing account and upgraded (`FreeTrialUpgrade`), paid Gemini API / Vertex AI calls bill directly to your credit card!
- **简体中文**：自 **2026-11-16** 起，GCP **$300 新手试用赠金仅限基础设施（VPS/Compute Engine/Cloud Run/存储/网络等），不再抵扣 Gemini API 与 Vertex AI**。若账号已升级为正式版且只有 `$300` 试用赠金，调用付费 Gemini API / Vertex AI 会直接扣信用卡！

### Multi-Currency Trial Accounts / 多币种试用账号说明
- **English**: Google converts the $300 USD Welcome Credit into your billing profile's local currency at signup — for example, a Euro billing profile commonly shows **`EUR €257.47`** (or equivalent in `GBP`, `JPY`, `HKD`, `NT$`). That converted figure is normal and tracks the same infra-only Welcome Credit.
- **简体中文**：Google 会在开通试用时按结算档案币种折算 `$300` 等值额度（例如欧元区账号常见显示为 **`EUR €257.47`**，或等值 `GBP`、`JPY`、`HKD`、`NT$`），规则同样为仅限基础设施；可用 [Agy Bar](https://github.com/ffreedomfree/agy-bar) 自动跟踪多币种余额与可用天数。

---

## 3. Workflow 2: Monthly Gen AI & Cloud Credits ($100 / $40 / $10) / 每月开发者赠金

### Claiming Monthly (Stackable 12-Month Grants) / 每月领取与 12 个月叠加
- **English**:
  1. Open `https://me.developers.google.com/benefits` while signed into your Google AI Ultra / Pro account.
  2. Locate the **Google Cloud / Gen AI Monthly Credit** card (`$100/mo` for AI Ultra, `$40/mo` or `$10/mo` for eligible Pro/Developer tiers).
  3. Click **Apply** -> select your target Cloud Billing Account (`01XXXX-XXXXXX-XXXXXX`) -> confirm.
  4. **Repeat once every calendar month**: each claimed grant is **valid for 12 months** and **stackable** (claiming `$100` monthly accumulates overlapping credits up to ~$1,200/yr), and covers **BOTH** GCP/VPS infrastructure **AND** paid **Gemini API** (`gemini-4-neon`, `gemini-4-carbon`, `gemini-4-hydrogen`) + **Vertex AI**.
- **简体中文**：
  1. 登录 Google AI Ultra / Pro 账号并打开 `https://me.developers.google.com/benefits`。
  2. 找到 **Google Cloud / Gen AI Monthly Credit** 权益卡片（AI Ultra 为 `$100/月`，AI Pro / 开发者权益档位为 `$40/月` 或 `$10/月`）。
  3. 点击 **Apply** -> 选择目标结算账号 `01XXXX-XXXXXX-XXXXXX` -> 确认绑定。
  4. **每个自然月记得手动领取一次**：每次领取均享 **12 个月有效期** 且 **可逐月叠加**，同时覆盖 **VPS/云基础设施** 与 **付费 Gemini API（`gemini-4-neon`、`gemini-4-carbon`）+ Vertex AI**。

### Net vs. List Pricing & Priority Consumption / 净价 vs 标价与扣减优先级
- **English**:
  - **List cost vs. Net cost**: In Cloud Billing Reports, **List cost** is raw pre-credit usage price; **Net cost** is `List cost - Promotional credits` (`$0.00` while credits cover usage). Leaving default GCP budget filters enabled measures Net cost (`$0.00`) and **never alerts you** while credits burn! Always uncheck **Discounts** and **Promotions and other savings** in your `$50/mo` budget alert.
  - **Priority consumption**: GCP checks **scope eligibility** first (Gemini API / Vertex AI can *only* draw from `$100/$40/$10` Gen AI & Cloud grants, never from post-Nov-16-2026 `$300` infra-only Free Trial), then normally drains eligible overlapping infra credits by scope specificity and earliest expiration (verify in **Billing -> Credits**).
- **简体中文**：
  - **标价（List）vs 净价（Net）**：Cloud Billing 报表中 **List** 为未扣赠金的原始消耗，**Net** 为抵扣后实付（`$0.00`）。默认预算按 Net 统计会导致赠金烧光前毫无预警，因此设置 `$50/月` 预算告警时**必须取消勾选 Discounts 与 Promotions/Other savings**。
  - **扣减优先级**：系统先校验**适用范围**（Gemini API / Vertex AI 只能扣 `$100/$40/$10` 全能赠金，不能扣 `$300` 试用赠金），同为可用的基础设施消费（如 `$32.94/月` 东京 `e2-medium`）通常优先消耗限定范围且最早过期的赠金（可在 **Billing -> Credits** 核对实际余量）。

---

## 4. AI Studio Free Tier vs. Billing-Linked Paid API / AI Studio 免费层与付费 API 路由

- **English**:
  1. **AI Studio Free Tier** (`https://aistudio.google.com/apikey`): Zero-cost rate-limited prototyping key with no Cloud Billing charges (review Google's Free Tier vs. Paid Tier data-logging terms before sending sensitive code).
  2. **Billing-Linked Paid Tier**: Link project `my-gcp-project` to the billing account holding **`$100/mo` Gen AI & Cloud Credits** (NOT a `$300`-only Free Trial account!) for higher RPM/TPM quotas, paid-tier privacy, and frontier models (`gemini-4-carbon`, `gemini-4-neon`).
  3. **CLI & Monitoring Verification**: Inspect models offline with `gemini-api models` (`gemini-api` `v0.5.0`), preview calls with `gemini-api generate --dry-run ...`, and track multi-currency credits, `2026-11-16` `VPS ✅/❌` + `API ✅/❌` badges, and pre-discount runway in **[Agy Bar](https://github.com/ffreedomfree/agy-bar)**.
- **简体中文**：
  1. **AI Studio 免费层**（`https://aistudio.google.com/apikey`）：零费用、带速率限制的原型开发 Key，不走 Cloud Billing；发送敏感数据前注意免费层与付费层的数据日志条款差异。
  2. **绑定结算的付费层**：仅将项目 `my-gcp-project` 关联到拥有 **`$100/月` Gen AI & Cloud 赠金** 的结算账号（切勿只绑 `$300` 试用赠金），即可使用更高配额与旗舰模型（`gemini-4-carbon`、`gemini-4-neon`）。
  3. **CLI 与监控验证**：使用 `gemini-api models`（`v0.5.0`）离线查看模型列表、用 `--dry-run` 预演调用，并通过 **[Agy Bar](https://github.com/ffreedomfree/agy-bar)** 实时查看多币种赠金、`2026-11-16` `VPS ✅/❌` 与 `API ✅/❌` 权限标识及折前可用天数。
