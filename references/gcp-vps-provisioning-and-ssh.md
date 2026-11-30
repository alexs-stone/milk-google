# GCP Budget Guardrails, VPS Provisioning & Passwordless SSH / GCP 预算护栏、VPS 创建与免密 SSH

Always configure your **$50/mo pre-discount Budget Alert** **before** creating any Compute Engine VM.
务必在创建任何 Compute Engine VPS **之前**，先配置好 **$50/月 折前预算告警（Pre-Discount Budget Alert）**。

---

## 1. Step Zero: $50/mo Pre-Discount Budget Alert / 第一步：$50/月 折前预算告警

Why pre-discount? Because credits make your **Net** invoice `$0.00`. If you do not uncheck **Discounts** and **Promotions and other savings**, a runaway VM or API loop will silently burn all your `$300` or `$100` credits before an alert ever fires.
为什么要选「折前」？因为赠金抵扣后净账单为 `$0.00`。如果不取消勾选折扣与促销抵扣，异常流量或高配实例会悄悄烧光赠金而不会触发告警。

### Option A: GCP Console UI / 控制台界面步骤
1. Open **Google Cloud Console -> Billing -> Budgets & alerts** for billing account `01XXXX-XXXXXX-XXXXXX`.
2. Click **Create budget**.
3. **Name**: `monthly-50-pre-discount-guardrail` (Scope: All projects & All services).
4. **Amount**: Target type = **Specified amount**, Monthly target = **`50`** (USD, or local currency equivalent such as `EUR 45` if your billing profile is in EUR).
5. **Credits / Savings (CRITICAL)**:
   - Under **Credits** (or **Include credits in cost**), **UNCHECK** both:
     - **Discounts** (折扣)
     - **Promotions and other savings** (促销及其他优惠/赠金)
   - This forces the budget to track **gross / pre-discount** spend!
6. **Actions / Thresholds**: Set alerts at **50%** (`$25`), **90%** (`$45`), and **100%** (`$50`) of **Actual** (and optionally Forecasted) spend, emailing billing admins (`your-name@gmail.com`).
7. Click **Finish**.

### Option B: Non-Interactive `gcloud` CLI / 非交互 CLI 命令
> Requires `gcloud` authenticated with billing admin permissions (`roles/billing.admin`). Confirm with user before running.
```bash
gcloud billing budgets create \
  --billing-account="01XXXX-XXXXXX-XXXXXX" \
  --display-name="monthly-50-pre-discount-guardrail" \
  --budget-amount="50USD" \
  --credit-types-treatment="EXCLUDE_ALL_CREDITS" \
  --threshold-rule=percent=0.50,basis=current-spend \
  --threshold-rule=percent=0.90,basis=current-spend \
  --threshold-rule=percent=1.00,basis=current-spend \
  --quiet
```

---

## 2. Choose Your VPS Tier / 选择 VPS 规格

| Spec / 规格 | Option A: Credit-Covered Tokyo `e2-medium` (Recommended for Asia / 亚洲低延迟推荐) | Option B: US Always Free `e2-micro` (Zero-Credit Forever / 永久免费) |
|---|---|---|
| **Zone / Region** | `asia-northeast1-a` (Tokyo / 东京) | `us-west1-b` / `us-central1-a` / `us-east1-b` (ONLY these 3 US regions!) |
| **Machine Type** | `e2-medium` (**2 vCPU, 4 GB RAM**) | `e2-micro` (2 shared vCPU, 1 GB RAM) |
| **OS Image** | Ubuntu 24.04 LTS (`ubuntu-2404-lts-amd64`) | Ubuntu 24.04 LTS (`ubuntu-2404-lts-amd64`) |
| **Boot Disk** | **30 GB Standard persistent disk (`pd-standard`)** | **30 GB Standard persistent disk (`pd-standard`)** |
| **Network Tier** | **Standard** (**200 GB/mo free egress** in region vs costly Premium) | **Standard** (Always Free egress cap applies to eligible US regions) |
| **Ops Agent** | **OFF** (saves RAM & Cloud Logging/Monitoring ingest cost) | **OFF** |
| **Firewall** | Allow **HTTP (80)** + **HTTPS (443)** + SSH (22) | Allow **HTTP (80)** + **HTTPS (443)** + SSH (22) |
| **Monthly Cost** | **~$32.94/mo** (cleanly covered by `$300` trial or `$100/mo` credits) | **$0/mo** within Always Free limits |

> **Cost Pitfalls to Avoid / 避坑提醒**:
> - Leaving **Network Service Tier = Premium** charges high per-GB egress from byte 1; always select **Standard** (`--network-tier=STANDARD`) to get **200 GB/mo free egress**!
> - Leaving default **Balanced persistent disk (`pd-balanced`)** costs more than **`pd-standard`** and is **NOT** Always Free eligible on `e2-micro`.
> - Checking **"Install Ops Agent"** adds memory pressure and billable Cloud Monitoring/Logging ingestion. Keep **Ops Agent OFF**.

---

## 3. Provisioning the VPS (Console UI + `gcloud` CLI) / 创建 VPS

### Console UI Walkthrough / 控制台界面创建步骤
1. Go to **Compute Engine -> VM instances -> Create instance** in project `my-gcp-project`.
2. **Name**: `vps-tokyo-e2m` (or `vps-us-free`).
3. **Region & Zone**:
   - Tokyo `e2-medium`: Region `asia-northeast1` (Tokyo), Zone `asia-northeast1-a`.
   - US Always Free `e2-micro`: Region `us-west1` (Oregon) / `us-central1` (Iowa) / `us-east1` (South Carolina).
4. **Machine configuration**: Series **E2**, Machine type **`e2-medium`** (or **`e2-micro`**).
5. **OS and storage**: Click **Change** -> OS: **Ubuntu**, Version: **Ubuntu 24.04 LTS (x86/64)** -> Boot disk type: **Standard persistent disk** (`pd-standard`) -> Size: **30 GB**.
6. **Observability**: Ensure **Install Ops Agent for Monitoring and Logging** is **UNCHECKED (OFF)**.
7. **Firewall**: Check **Allow HTTP traffic** and **Allow HTTPS traffic**.
8. **Networking -> Network interfaces -> External IPv4 / Network Service Tier**: Expand network interface settings and switch **Network Service Tier** from `Premium` to **Standard**.
9. **Security -> Manage Access**: Paste your SSH public key (see Section 4 below) before clicking **Create**.

### Non-Interactive `gcloud` CLI Commands / 非交互 `gcloud` CLI 命令
> All commands below use `--quiet` so agents never hang on confirmation prompts. Verify active project first with `gcloud config get-value project`.

**Create Tokyo `e2-medium` (~$32.94/mo credit-covered):**
```bash
# Ensure HTTP/HTTPS firewall rules exist (idempotent check first)
gcloud compute firewall-rules list --project="my-gcp-project" --filter="name:(default-allow-http OR default-allow-https)"

# Provision Tokyo e2-medium with pd-standard 30GB, Standard network tier, Ops Agent OFF
gcloud compute instances create "vps-tokyo-e2m" \
  --project="my-gcp-project" \
  --zone="asia-northeast1-a" \
  --machine-type="e2-medium" \
  --image-family="ubuntu-2404-lts-amd64" \
  --image-project="ubuntu-os-cloud" \
  --boot-disk-type="pd-standard" \
  --boot-disk-size="30GB" \
  --network-tier="STANDARD" \
  --tags="http-server,https-server" \
  --metadata="enable-oslogin=FALSE" \
  --quiet
```

**Create US Always Free `e2-micro` ($0/mo within free limits):**
```bash
gcloud compute instances create "vps-us-free" \
  --project="my-gcp-project" \
  --zone="us-west1-b" \
  --machine-type="e2-micro" \
  --image-family="ubuntu-2404-lts-amd64" \
  --image-project="ubuntu-os-cloud" \
  --boot-disk-type="pd-standard" \
  --boot-disk-size="30GB" \
  --network-tier="STANDARD" \
  --tags="http-server,https-server" \
  --metadata="enable-oslogin=FALSE" \
  --quiet
```

Retrieve the external IP after creation (dummy output example: `203.0.113.10`):
```bash
gcloud compute instances describe "vps-tokyo-e2m" \
  --project="my-gcp-project" \
  --zone="asia-northeast1-a" \
  --format="get(networkInterfaces[0].accessConfigs[0].natIP)"
```

---

## 4. Passwordless SSH Setup & Verification / 免密 SSH 配置与验证

### Step 1: Generate an Ed25519 Key Only If Missing / 仅在缺失时生成 Ed25519 密钥
Never overwrite an existing `~/.ssh/id_ed25519`! Use `-N ""` to avoid interactive passphrase prompts in agent shells.
```bash
if [ ! -f "$HOME/.ssh/id_ed25519" ]; then
  ssh-keygen -t ed25519 -N "" -C "your-name@gmail.com" -f "$HOME/.ssh/id_ed25519"
fi
chmod 700 "$HOME/.ssh"
chmod 600 "$HOME/.ssh/id_ed25519"
chmod 644 "$HOME/.ssh/id_ed25519.pub"
```

### Step 2: Inject Public Key into Compute Engine Metadata Safely / 安全注入公钥到实例或项目元数据
Format required by Compute Engine `ssh-keys` metadata: `<linux_username>:<public_key_line>`.
**Warning**: `add-metadata --metadata=ssh-keys=...` **overwrites** existing `ssh-keys` if you do not merge them first! Always read existing keys and append, or set on the dedicated instance first.
```bash
PUB_KEY="$(cat "$HOME/.ssh/id_ed25519.pub")"
SSH_USER="ubuntu"

# Read existing instance ssh-keys safely (empty if none), append new key, write via temp file
TMP_KEYS="$(mktemp)"
EXISTING_KEYS="$(gcloud compute instances describe "vps-tokyo-e2m" \
  --project="my-gcp-project" \
  --zone="asia-northeast1-a" \
  --format="value(metadata.items.filter(key:ssh-keys).extract(value).flatten())" 2>/dev/null || true)"

{
  [ -n "$EXISTING_KEYS" ] && printf '%s\n' "$EXISTING_KEYS"
  printf '%s:%s\n' "$SSH_USER" "$PUB_KEY"
} | awk 'NF && !seen[$0]++' > "$TMP_KEYS"

gcloud compute instances add-metadata "vps-tokyo-e2m" \
  --project="my-gcp-project" \
  --zone="asia-northeast1-a" \
  --metadata-from-file="ssh-keys=$TMP_KEYS" \
  --quiet

rm -f "$TMP_KEYS"
```
> Console UI alternative: **Compute Engine -> VM instances -> vps-tokyo-e2m -> Edit -> SSH Keys -> Add item** and paste `ubuntu:ssh-ed25519 AAAA... your-name@gmail.com` (or add under **Compute Engine -> Metadata -> SSH Keys** for project-wide access).

### Step 3: Add `Host` Alias to `~/.ssh/config` / 添加 `~/.ssh/config` 主机别名
Replace `203.0.113.10` with your instance's real external IP (`natIP`). Only append if the alias does not already exist:
```bash
if ! grep -q "^Host gcp-tokyo$" "$HOME/.ssh/config" 2>/dev/null; then
  cat >> "$HOME/.ssh/config" <<'EOF'

Host gcp-tokyo
  HostName 203.0.113.10
  User ubuntu
  IdentityFile ~/.ssh/id_ed25519
  IdentitiesOnly yes
  ServerAliveInterval 60
  ServerAliveCountMax 3
EOF
  chmod 600 "$HOME/.ssh/config"
fi
```

### Step 4: Verify Non-Interactive Passwordless Login / 非交互验证免密登录
Use `BatchMode=yes` so SSH fails fast instead of hanging on a password prompt:
```bash
ssh -o BatchMode=yes -o ConnectTimeout=10 gcp-tokyo "uname -a && free -h && df -h /"
```
Expected result: prints Linux kernel info, ~4 GB RAM (`3.8Gi`), and ~30 GB root disk with zero password prompt!
