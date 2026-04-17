# 🚀 WebApp — Terraform + Ansible + Docker

Terraform va Ansible yordamida AWS EC2 serverda Docker + Nginx bilan web sayt deploy qilish loyihasi.

```
GitHub Push → Terraform (EC2 yaratish) → Ansible (Docker + Nginx o'rnatish) → 🌐 Sayt tayyor!
```

---

## 📁 Loyiha tuzilmasi

```
webapp-terraform-ansible/
├── .github/
│   └── workflows/
│       └── deploy.yml          # GitHub Actions CI/CD
├── terraform/
│   ├── main.tf                 # EC2, Security Group, Elastic IP
│   ├── variables.tf            # O'zgaruvchilar
│   ├── outputs.tf              # Chiqish qiymatlari
│   ├── terraform.tfvars.example
│   └── templates/
│       └── inventory.tpl       # Ansible inventory template
├── ansible/
│   ├── ansible.cfg             # Ansible konfiguratsiyasi
│   ├── site.yml                # Asosiy playbook
│   ├── group_vars/
│   │   └── all.yml             # Global o'zgaruvchilar
│   ├── inventory/              # Terraform tomonidan to'ldiriladi
│   └── roles/
│       ├── docker/             # Docker o'rnatish
│       │   └── tasks/main.yml
│       └── webserver/          # Sayt deploy qilish
│           ├── tasks/main.yml
│           ├── handlers/main.yml
│           ├── templates/
│           │   ├── docker-compose.yml.j2
│           │   └── nginx.conf.j2
│           └── files/html/
│               └── index.html  # Sayt fayllari
└── README.md
```

---

## ⚙️ Talablar

### Lokal mashina
| Dastur | Versiya |
|--------|---------|
| Terraform | >= 1.5.0 |
| Ansible | >= 9.0 |
| AWS CLI | >= 2.0 |
| Python | >= 3.10 |

### AWS
- AWS Account (Free Tier ishlaydi)
- IAM User (EC2, VPC huquqlari bilan)
- EC2 Key Pair (SSH kirish uchun)

---

## 🚀 Qo'lda ishga tushirish

### 1. Repository klonlash

```bash
git clone https://github.com/USERNAME/webapp-terraform-ansible.git
cd webapp-terraform-ansible
```

### 2. AWS sozlash

```bash
aws configure
# AWS Access Key ID:     <kiriting>
# AWS Secret Access Key: <kiriting>
# Default region:        us-east-1
# Default output format: json
```

### 3. Terraform sozlash

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
nano terraform.tfvars   # o'z qiymatlaringizni kiriting
```

`terraform.tfvars` faylida o'zgartiring:
```hcl
key_name         = "sizning-keypair-nomi"
private_key_path = "~/.ssh/sizning-key.pem"
allowed_ssh_cidr = "sizning-ip/32"   # whatismyip.com
```

### 4. Infratuzilma yaratish

```bash
terraform init
terraform plan
terraform apply
```

✅ Muvaffaqiyatli bo'lganda chiqadi:
```
server_ip  = "1.2.3.4"
server_url = "http://1.2.3.4"
ssh_command = "ssh -i ~/.ssh/key.pem ubuntu@1.2.3.4"
```

### 5. Ansible bilan deploy

```bash
cd ../ansible
ansible-playbook site.yml -v
```

### 6. Saytni tekshirish

```bash
curl http://SERVERNING_IP_SI
# yoki brauzerda oching: http://SERVERNING_IP_SI
```

---

## 🤖 GitHub Actions bilan avtomatik deploy

### GitHub Secrets sozlash

Repository → Settings → Secrets and variables → Actions:

| Secret nomi | Qiymati |
|-------------|---------|
| `AWS_ACCESS_KEY_ID` | AWS IAM access key |
| `AWS_SECRET_ACCESS_KEY` | AWS IAM secret key |
| `AWS_KEY_PAIR_NAME` | EC2 key pair nomi |
| `SSH_PRIVATE_KEY` | `.pem` fayl mazmuni (butun fayl) |

### Deploy jarayoni

```bash
git add .
git commit -m "feat: sayt yangilandi"
git push origin main
# → GitHub Actions avtomatik ishga tushadi!
```

### Destroy (serverlarni o'chirish)

GitHub → Actions → Deploy workflow → Run workflow → action: `destroy`

---

## 🛠️ Foydali buyruqlar

```bash
# Server holatini ko'rish
ssh -i ~/.ssh/key.pem ubuntu@SERVER_IP "docker compose -f /opt/webapp/docker-compose.yml ps"

# Loglarni ko'rish
ssh -i ~/.ssh/key.pem ubuntu@SERVER_IP "docker logs webapp"

# Nginx loglar
ssh -i ~/.ssh/key.pem ubuntu@SERVER_IP "tail -f /opt/webapp/logs/access.log"

# Faqat Ansible qayta ishlatish (Terraform'siz)
cd ansible && ansible-playbook site.yml --tags webserver

# Infratuzilmani o'chirish
cd terraform && terraform destroy
```

---

## 🔒 Xavfsizlik

- `terraform.tfvars` faylini **hech qachon** GitHub'ga push qilmang
- SSH portini faqat o'z IP'ingizga oching (`allowed_ssh_cidr`)
- Production uchun HTTPS (SSL/TLS) qo'shing

---

## 🗺️ Keyingi qadamlar

- [ ] **SSL/HTTPS** — Let's Encrypt + Certbot qo'shish
- [ ] **Domain** — Route53 yoki tashqi DNS ulash
- [ ] **Monitoring** — CloudWatch yoki Prometheus
- [ ] **Backup** — S3 ga avtomatik backup
- [ ] **CI/CD** — Test bosqichi qo'shish

---

## 📄 Litsenziya

MIT License — erkin foydalaning!
