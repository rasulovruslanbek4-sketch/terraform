.PHONY: help init plan apply destroy deploy ansible check clean

help: ## Barcha buyruqlarni ko'rish
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

# ─── Terraform ───────────────────────────────────────────
init: ## Terraform init
	cd terraform && terraform init

plan: ## Terraform plan
	cd terraform && terraform plan

apply: ## Infratuzilma yaratish
	cd terraform && terraform apply -auto-approve

destroy: ## Infratuzilmani o'chirish
	cd terraform && terraform destroy -auto-approve

output: ## Terraform chiqishlarini ko'rish
	cd terraform && terraform output

# ─── Ansible ─────────────────────────────────────────────
ansible: ## Ansible playbook ishlatish
	cd ansible && ansible-playbook site.yml -v

ansible-check: ## Ansible dry-run (o'zgartirmasdan tekshirish)
	cd ansible && ansible-playbook site.yml --check

ping: ## Serverlarga ping
	cd ansible && ansible webservers -m ping

# ─── To'liq deploy ───────────────────────────────────────
deploy: apply ansible ## Terraform + Ansible (to'liq deploy)
	@echo ""
	@echo "✅ Deploy tugadi!"
	@cd terraform && echo "🌐 Sayt: http://$$(terraform output -raw server_ip)"

# ─── Tekshirish ──────────────────────────────────────────
check: ## Sayt ishlayaptimi tekshirish
	@IP=$$(cd terraform && terraform output -raw server_ip 2>/dev/null); \
	if [ -n "$$IP" ]; then \
		curl -sf http://$$IP > /dev/null && echo "✅ Sayt ishlayapti: http://$$IP" || echo "❌ Sayt ishlamayapti"; \
	else \
		echo "⚠️  Server IP topilmadi. Avval 'make apply' ishlatng."; \
	fi

logs: ## Docker loglarni ko'rish
	@IP=$$(cd terraform && terraform output -raw server_ip 2>/dev/null); \
	KEY=$$(cd terraform && terraform output -raw ssh_command 2>/dev/null | awk '{print $$3}'); \
	ssh -i $$KEY ubuntu@$$IP "docker logs webapp --tail 50"

# ─── Tozalash ────────────────────────────────────────────
clean: ## Terraform temp fayllarini o'chirish
	rm -rf terraform/.terraform terraform/tfplan
	find . -name "*.retry" -delete
	find . -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null; true
