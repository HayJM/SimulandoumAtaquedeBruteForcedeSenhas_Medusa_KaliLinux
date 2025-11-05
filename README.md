Posição: 1 — Entrega: README.md + wordlists + scripts + configs

# Desafio: Ataques de Força Bruta com Medusa (Ambiente Controlado)

**Resumo curto**  
Implementação e documentação de ataques de força bruta em ambiente controlado (Kali Linux + Metasploitable/DVWA) usando **Medusa**, com exemplos, wordlists simples, scripts de automação e recomendações de mitigação. Todos os testes devem ser feitos **apenas** em ambientes de laboratório sob seu controle.

---

## Estrutura do repositório
```
/ (raiz)
├─ README.md            <- este arquivo
├─ wordlists/
│  ├─ users.txt
│  └─ passwords.txt
├─ scripts/
│  ├─ medusa_ftp.sh
│  ├─ medusa_smb.sh
│  └─ web_form_brute_hydra.sh
└─ configs/
   └─ virtualbox_network_notes.txt
```

---

## Objetivo
- Demonstrar uso do **Medusa** (e um script auxiliar com **hydra** para formulários web) para realizar testes de força bruta em serviços FTP, SMB e formulário web em **ambiente controlado**.
- Fornecer wordlists simples para demonstração.
- Documentar comandos, validação e recomendações de mitigação.

---

## Requisitos (ambiente)
- Kali Linux (VM)
- Metasploitable2 (ou outra VM vulnerável), DVWA instalado para testes de formulário web
- VirtualBox (rede: *Host-only* ou *Internal Network* para isolar o laboratório)
- Medusa instalado (`sudo apt update && sudo apt install medusa -y`)
- Hydra (opcional para brute-force de formulários web): `sudo apt install hydra -y`

> ⚠️ **Importante:** Execute **apenas** em VMs isoladas e sob seu controle. Ataques contra redes/serviços de terceiros são ilegais.

---

## Wordlists (pequenas, para demonstração)
- `wordlists/users.txt` — nomes de usuários a testar.
- `wordlists/passwords.txt` — senhas candidatas.

### Conteúdo de exemplo (fornecido)
- `wordlists/users.txt` contém 35 usuários comuns, incluindo contas de sistema, administrativas e genéricas
- `wordlists/passwords.txt` contém 36 senhas comumente utilizadas (use apenas no laboratório)

---

## Scripts rápidos (uso)
**1) FTP (Medusa)**  
`./scripts/medusa_ftp.sh <TARGET_IP> <PORT>`

Exemplo:
```bash
chmod +x scripts/medusa_ftp.sh
./scripts/medusa_ftp.sh 192.168.56.101 21
```

**2) SMB / Password spraying (Medusa)**  
`./scripts/medusa_smb.sh <TARGET_IP>`

Exemplo:
```bash
chmod +x scripts/medusa_smb.sh
./scripts/medusa_smb.sh 192.168.56.101
```

**3) Formulário Web (DVWA) — Hydra (exemplo auxiliar)**  
`./scripts/web_form_brute_hydra.sh <TARGET_URL> <FORM_PATH> <USER>`

Exemplo:
```bash
chmod +x scripts/web_form_brute_hydra.sh
./scripts/web_form_brute_hydra.sh http://192.168.56.102 /dvwa/login.php admin
```

---

## Validação das credenciais encontradas
- FTP: tente conectar via `ftp <IP>` ou `curl --user user:pass ftp://<IP>/`
- SMB: teste com `smbclient -L //<IP> -U user%password`
- Web: acesse o formulário e autentique com as credenciais obtidas

---

## Recomendações de mitigação (resumo)
- Utilizar **senhas fortes** e políticas de senha (comprimento mínimo, complexidade).
- Habilitar **MFA** onde possível.
- Implementar **limitação de tentativas / bloqueio temporário** por IP/usuário.
- Monitorar logs e alertar sobre múltiplas tentativas de autenticação.
- Aplicar patches e reduzir serviços desnecessários.

---

## Referências / materiais de estudo
- Documentação Medusa: `man medusa`
- Hydra docs: `man hydra`
- Materiais do curso DIO sobre brute force e lab Kali/Metasploitable

---

## Notas finais
Este repositório fornece ferramentas educacionais e scripts de automação para **testes em ambiente controlado**. Ajuste as wordlists e parâmetros conforme necessário para evitar falso-positivos ou impactos na VM alvo.
