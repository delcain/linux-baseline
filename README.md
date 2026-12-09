# linux-baseline

Padronização do Bash para servidores Cuidado Digital.

## Instalação

```bash
git clone git@github.com:delcain/linux-baseline.git
cd linux-baseline
sudo bash install.sh
```

Suporte previsto: Amazon Linux 2023, Debian 13 e Ubuntu. Abra uma nova sessão SSH após instalar. O instalador instala bash-completion e git, sem atualizar todo o sistema. Não altera SSH, firewall ou Docker. O histórico é persistente; evite digitar segredos na linha de comando.

## Remoção

```bash
sudo bash uninstall.sh
```

Remove apenas a configuração gerenciada e restaura eventual arquivo anterior. Pacotes instalados são mantidos.

## Validação

```bash
bash tests/check.sh
```

Versão inicial em validação; teste em homologação antes de produção.
