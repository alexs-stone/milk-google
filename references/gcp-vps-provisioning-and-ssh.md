# GCP Budget Guardrails, VPS Provisioning & Passwordless SSH / GCP 预算护栏、VPS 创建与免密 SSH

Always configure your **$50/mo pre-discount Budget Alert** **before** creating any Compute Engine VM.
务必在创建任何 Compute Engine VPS **之前**，先配置好 **$50/月 折前预算告警（Pre-Discount Budget Alert）**。

---

## 1. Step Zero: $50/mo Pre-Discount Budget Alert / 第一步：$50/月 折前预算告警

- **English**: Credits make your **Net** invoice `$0.00`. Unless you uncheck **Discounts** and **Promotions and other savings**, runaway egress or an oversized VM will drain your `$300` or `$100` credits silently without triggering alerts.
- **简体中文**：赠金抵扣后净账单为 `$0.00`。如果不取消勾选折扣与促销抵扣，异常流量或高配实例会悄悄烧光赠金而不会触发任何提醒。

### Option A: GCP Console UI / 控制台界面步骤
1. Open **Google Cloud Console -> Billing -> Budgets & alerts** (`结算 -> 预算和提醒`) for billing account `01XXXX-XXXXXX-XXXXXX`, and click **Create budget（创建预算）**.
2. **Name / 名称**: `monthly-50-pre-discount-guardrail` (Scope / 范围: All projects & All services / 所有项目与服务).
3. **Amount / 金额**: Target type = **Specified amount（指定金额）**, Monthly target = **`50`** (USD, or local currency equivalent such as `EUR 45` / 欧元等值).
4. **Credits / Savings (CRITICAL / 关键设置)**:
   - Under **Credits / 抵扣项目**, **UNCHECK（取消勾选）** both:
     - **Discounts**（折扣）
     - **Promotions and other savings**（促销及其他优惠/赠金）
   - This forces tracking on **gross / pre-discount（折前毛消费）** spend!
5. **Thresholds / 告警阈值**: Set alerts at **50%** (`$25`), **90%** (`$45`), and **100%** (`$50`) of **Actual** spend, notifying billing admins (`your-name@gmail.com`), then click **Finish（完成）**.

### Option B: Non-Interactive `gcloud` CLI / 非交互 CLI 命令
> Requires `gcloud` authenticated with `roles/billing.admin`. Confirm with the user before running. / 需要结算管理员权限，执行前先请用户确认。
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

| Spec / 规格 | Option A: Credit-Covered Tokyo `e2-medium` (Asia Low-Latency / 亚洲低延迟推荐) | Option B: US Always Free `e2-micro` (Zero-Credit Forever / 永久免费) |
|---|---|---|
| **Zone / Region** | `asia-northeast1-a` (Tokyo / 东京) | `us-west1-b` (Oregon, closest to Asia) / `us-central1-a` / `us-east1-b` (ONLY these 3 US regions! / 仅限美西俄勒冈/美中/美东三区) |
| **Machine Type** | `e2-medium` (**2 vCPU, 4 GB RAM**) | `e2-micro` (**Intel Xeon 2 shared vCPU / 0.25 baseline core, 1 GB RAM** + add **2 GB `/swapfile`**) |
| **OS Image** | Ubuntu 24.04 LTS (`ubuntu-2404-lts-amd64`) | Ubuntu 24.04 LTS (`ubuntu-2404-lts-amd64`) |
| **Boot Disk** | **30 GB Standard persistent disk (`pd-standard`)** | **30 GB Standard persistent disk (`pd-standard` HDD)** — `pd-balanced`/SSD breaks free tier! |
| **Network Tier** | **Standard** (**200 GB/mo free egress** vs costly Premium / 标准层级含每月 200 GB 免费出站) | **Standard** (**200 GB/mo standard egress**, excluding CN/AU direct; ephemeral IPv4 while running) |
| **Ops Agent** | **OFF** (saves RAM & Monitoring/Logging ingest cost / 关闭以省内存和日志费) | **OFF** |
| **Firewall** | Allow **HTTP (80)** + **HTTPS (443)** + SSH (22) | Allow **HTTP (80)** + **HTTPS (443)** + SSH (22) |
| **Monthly Cost** | **~$32.94/mo** (cleanly covered by `$300` trial or `$100/mo` credits / 赠金全额覆盖) | **$0/mo forever** after `FreeTrialUpgrade` (even after `$300` trial expires / 升级正式号后永久 `$0/月`) |

> **Cost Pitfalls to Avoid / 避坑提醒**:
> - Leaving **Network Service Tier = Premium** bills high per-GB egress from byte 1; always select **Standard** (`--network-tier=STANDARD`) for **200 GB/mo free egress**. / 默认高级网络（Premium）无 200 GB 免费出站，务必改为 **Standard**。
> - Leaving default **Balanced persistent disk (`pd-balanced`)** costs more and breaks Always Free eligibility on `e2-micro`; always pick **`pd-standard` (30 GB)**. / 务必把磁盘改为 **`pd-standard`**。
> - Keep **Ops Agent OFF** to avoid Cloud Monitoring/Logging ingestion fees and RAM overhead. / 取消勾选安装 Ops Agent。

---

## 3. Provisioning the VPS (Console UI + `gcloud` CLI) / 创建 VPS

### Console UI Walkthrough / 控制台界面创建步骤
1. Go to **Compute Engine -> VM instances -> Create instance** in project `my-gcp-project`. / 进入 **Compute Engine -> 虚拟机实例 -> 创建实例**。
2. **Name / 名称**: `vps-tokyo-e2m` (or `vps-us-free`).
3. **Region & Zone / 区域与可用区**: `asia-northeast1` (`asia-northeast1-a`) for Tokyo `e2-medium`, OR `us-west1`/`us-central1`/`us-east1` for Always Free `e2-micro`.
4. **Machine configuration / 机器配置**: Series **E2**, Machine type **`e2-medium`** (or **`e2-micro`**).
5. **OS and storage / 操作系统和存储**: Click **Change** -> **Ubuntu 24.04 LTS (x86/64)** -> Boot disk type: **Standard persistent disk (`pd-standard`)** -> Size: **30 GB**.
6. **Observability / 可观测性**: Uncheck **Install Ops Agent for Monitoring and Logging** (**OFF**). / 取消勾选安装 Ops Agent。
7. **Firewall / 防火墙**: Check **Allow HTTP traffic** and **Allow HTTPS traffic**. / 勾选允许 HTTP 与 HTTPS 流量。
8. **Networking / 网络接口**: Switch **Network Service Tier（网络服务层级）** from `Premium` to **Standard**.
9. **Security -> Manage Access / 安全与访问**: Paste your SSH public key (`ubuntu:ssh-ed25519 AAAA...`) before clicking **Create（创建）**.

### Non-Interactive `gcloud` CLI Commands / 非交互 `gcloud` CLI 命令
> All commands use `--quiet` so agents never hang on prompts. / 所有命令均带 `--quiet`，防止 Agent 交互阻塞。

**Create Tokyo `e2-medium` (~$32.94/mo credit-covered / 东京 `e2-medium`):**
```bash
gcloud compute firewall-rules list --project="my-gcp-project" --filter="name:(default-allow-http OR default-allow-https)"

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

**Create US Always Free `e2-micro` ($0/mo within free limits / 美国永久免费 `e2-micro`):**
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

Get the external IP (dummy output example: `203.0.113.10`) / 获取公网 IP：
```bash
gcloud compute instances describe "vps-tokyo-e2m" \
  --project="my-gcp-project" \
  --zone="asia-northeast1-a" \
  --format="get(networkInterfaces[0].accessConfigs[0].natIP)"
```

---

## 4. Passwordless SSH Setup & Verification / 免密 SSH 配置与验证

### Step 1: Ensure `~/.ssh` Exists & Generate `id_ed25519` Only If Missing / 确保目录存在并按需生成密钥
Ensure `$HOME/.ssh` exists **before** `ssh-keygen`, never overwrite existing keys, and pass `-N ""` to avoid passphrase TTY prompts. / 先创建 `~/.ssh` 再生成密钥；已有密钥绝不覆盖，使用 `-N ""` 避免交互卡死。
```bash
mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
if [ ! -f "$HOME/.ssh/id_ed25519" ]; then
  ssh-keygen -t ed25519 -N "" -C "your-name@gmail.com" -f "$HOME/.ssh/id_ed25519"
fi
chmod 600 "$HOME/.ssh/id_ed25519"
chmod 644 "$HOME/.ssh/id_ed25519.pub"
```

### Step 2: Inject Public Key Safely into Compute Engine Metadata / 无损注入公钥到实例元数据
Compute Engine `ssh-keys` format: `<linux_username>:<public_key_line>`. Read existing keys first so you **append** instead of overwriting! / 先读取已有 `ssh-keys` 再追加写入，防止覆盖原有公钥。
```bash
PUB_KEY="$(cat "$HOME/.ssh/id_ed25519.pub")"
SSH_USER="ubuntu"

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
> Console UI alternative / 控制台方式: **Compute Engine -> VM instances -> vps-tokyo-e2m -> Edit -> SSH Keys -> Add item**，填入 `ubuntu:ssh-ed25519 AAAA... your-name@gmail.com`。

### Step 3: Add `Host` Alias to `~/.ssh/config` / 添加 `~/.ssh/config` 主机别名
Replace `203.0.113.10` with your instance's real external IP (`natIP`). Including `StrictHostKeyChecking accept-new` ensures first-boot non-interactive connections record the new host key cleanly without a TTY prompt. / 将 `203.0.113.10` 替换为真实公网 IP；`StrictHostKeyChecking accept-new` 可避免新机器首次连接因确认指纹而报错。
```bash
if ! grep -q "^Host gcp-tokyo$" "$HOME/.ssh/config" 2>/dev/null; then
  cat >> "$HOME/.ssh/config" <<'EOF'

Host gcp-tokyo
  HostName 203.0.113.10
  User ubuntu
  IdentityFile ~/.ssh/id_ed25519
  IdentitiesOnly yes
  StrictHostKeyChecking accept-new
  ServerAliveInterval 60
  ServerAliveCountMax 3
EOF
  chmod 600 "$HOME/.ssh/config"
fi
```

### Step 4: Verify Non-Interactive Passwordless Login / 非交互验证免密登录
Pass both `-o BatchMode=yes` and `-o StrictHostKeyChecking=accept-new` so brand-new VMs succeed non-interactively on the very first run while still failing fast if auth fails:
同时传入 `-o BatchMode=yes` 与 `-o StrictHostKeyChecking=accept-new`，确保首次连接新 VM 无需人工输入 `yes` 且认证失败能立即返回错误：
```bash
ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=10 gcp-tokyo "uname -a && free -h && df -h /"
```
Expected result / 预期输出: prints Linux kernel info, ~4 GB RAM, and ~30 GB root disk with zero password or host-key prompt! / 无密码与指纹提示，直接返回系统、内存与磁盘信息。
