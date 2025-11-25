sudo apt update && sudo apt upgrade
sudo apt install ansible -y
ansible --version
mkdir -p ansible_development
cd ansible_development/
mkdir -p group_vars/all
mkdir -p group_vars/dev
mkdir -p group_vars/staging
mkdir -p group_vars/production
mkdir -p templates
mkdir -p secrets
ls
ls group_vars/
ansible-vault create group_vars/all/vault.yml
cat group_vars/all/vault.yml
clear
nano inventory.yml
nano group_vars/dev/vars.yml
nano group_vars/staging/vars.yml
nano group_vars/production/vars.yml
nano .gitignore
nano secrets/dev.env
nano secrets/staging.env
nano secrets/prod.env
nano templates/nginx-api.conf.j2
nano templates/nginx-frontend.conf.j2
nano templates/cloudwatch-config.json.j2
nano site.yml
ls
cd ansible_development/
nano site.yml
ansible dev -i inventory.yml -m ping --ask-vault-pass
ansible-vault edit group_vars/all/vault.yml
ansible dev -i inventory.yml -m ping --ask-vault-pass
which sshpass || echo "sshpass not found"
sudo apt update && sudo apt install sshpass -y
ansible dev -i inventory.yml -m ping --ask-vault-pass
ls
nano inventory.yml 
ansible dev -i inventory.yml -m ping --ask-vault-pass
ansible dev -i inventory.yml -m ping --ask-vault-pass -vvv
nano /tmp/ansible-deploy-key.pem
nano inventory.yml 
chmod 600 /tmp/ansible-deploy-key.pem
nano inventory.yml 
ansible dev -i inventory.yml -m ping
ansible-vault view group_vars/all/vault.yml |   grep -A 1000 "^vault_deployment_key:" |   sed 's/vault_deployment_key: |//' |   sed 's/^  //' |   sed '/^$/d' |   sed '/^#/d' > /tmp/ansible-deploy-key.pem
chmod 600 /tmp/ansible-deploy-key.pem
ansible dev -i inventory.yml -m ping
cat inventory.yml 
ansible dev -i inventory.yml -m ping --ask-vault-pass
cat /home/ubuntu/ansible_development/group_vars/all/vault.yml | head -5
ansible-vault encrypt /home/ubuntu/ansible_development/group_vars/all/vault.yml
echo "openSchool123" > ~/.vault_pass
chmod 666 ~/.vault_pass
ansible dev -i inventory.yml -m ping --vault-password-file ~/.vault_pass
ls
ls -al
nano .gitignore 
ansible staging -i inventory.yml -m ping --vault-password-file ~/.vault_pass
ansible production -i inventory.yml -m ping --vault-password-file ~/.vault_pass
# Extract key from vault before running playbook
ansible-vault view group_vars/all/vault.yml --vault-password-file ~/.vault_pass |   grep -A 1000 "^vault_deployment_key:" |   sed 's/vault_deployment_key: |//' |   sed 's/^  //' |   sed '/^$/d' |   sed '/^#/d' > /tmp/ansible-deploy-key.pem &&   chmod 600 /tmp/ansible-deploy-key.pem
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano group_vars/dev/vars.yml
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
nano site.yml 
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
clear
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
ls
rm site.yml 
clear
cd ansible_development/
ls
nano site.yml
ansible-playbook site.yml   -i inventory.yml   --limit dev   --vault-password-file ~/.vault_pass
