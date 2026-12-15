Desafio DIO: Força Bruta e Enumeração com Kali Linux e Medusa

Projeto prático de laboratório em ambiente controlado utilizando **Kali Linux**, **Medusa**, **Nmap**, **Enum4linux** e **DVWA** para documentar testes de autenticação, enumeração e medidas de prevenção.

> **Aviso:** Ambiente exclusivo para fins educacionais e auditoria autorizada em rede de laboratório.

## Ambiente e Estrutura do Repositório

- **Máquina atacante:** Kali Linux (`apache2` e `mariadb` ativos para ambiente web/DVWA)
- **Alvo de testes / rede:** Host de laboratório (`192.168.1.5`) e aplicação web local (`DVWA`)
- **Organização das pastas:**
- `wordlists/`: `users.txt` e `pass.txt`
- `scripts/`: comandos e anotações de execução (`comandos-testes.sh`)
- `configs/`: exemplos de configuração (ex.: `config.inc.php.example`)
- `images/`: capturas de tela dos testes

## Cenários Documentados

### 1. Reconhecimento e Força Bruta (FTP / Web - DVWA)
- Varredura de portas e serviços com `nmap` para identificar serviços ativos antes do teste.
- Testes automatizados de credenciais com `medusa` (`-M ftp` e `-M http`) utilizando as listas em `wordlists/users.txt` e `wordlists/pass.txt`.

### 2. Enumeração SMB / NetBIOS
- Testes de enumeração com `enum4linux -a` e `smbclient`.
- Em `192.168.1.5`, o serviço SMB recusou conexões (`NT_STATUS_CONNECTION_REFUSED`) / portas `139` e `445` sem serviço SMB ativo, e sessões nulas não foram permitidas — comportamentos registrados como evidência real da auditoria.

## Medidas de Mitigação

- **Senhas fortes e únicas:** eliminar senhas fracas ou padrão em contas de sistema, FTP, banco de dados e aplicações web.
- **Proteção contra tentativas repetidas:** aplicar bloqueio temporário, *rate limiting* ou *fail2ban* e exigir autenticação multifator (MFA) onde aplicável.
- **Segurança em aplicações web:** proteger formulários contra CSRF, ajustar o nível de segurança e validar entradas no lado do servidor.
- **Redução de superfície de ataque:** manter apenas portas e serviços estritamente necessários ativos, segmentar a rede de laboratório e restringir acessos SMB.
