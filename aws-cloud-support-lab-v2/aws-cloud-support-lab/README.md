# AWS Cloud Support Lab — Professional Edition

Laboratório prático de suporte e troubleshooting em AWS, Linux e redes.

> **Objetivo:** demonstrar um fluxo de atendimento técnico: receber o chamado, coletar evidências, investigar no AWS Management Console e/ou Linux, identificar a causa raiz, corrigir com segurança, validar e documentar.

## Escopo

- Amazon EC2 e Amazon Linux 2023
- AWS Management Console
- IAM e políticas de acesso
- VPC, subnets, route tables, Security Groups e Network ACLs
- EBS e armazenamento
- Amazon CloudWatch (métricas, alarmes e logs)
- AWS CloudTrail (histórico de ações da conta)
- Linux via SSH: processos, memória, disco, serviços e logs
- AWS CLI (somente quando necessário)

## Os oito incidentes

| ID | Incidente | Console AWS | Linux/CLI |
|---|---|---|---|
| 001 | Inspeção inicial do servidor | EC2, status checks, volumes e Security Groups | `whoami`, `uname`, `uptime`, `df`, `free` |
| 002 | Usuários e permissões | IAM: usuários, grupos, roles e políticas | `id`, `groups`, `getent`, permissões de arquivos |
| 003 | CPU elevada | EC2 Monitoring, CloudWatch e alarmes | `top`, `ps`, `uptime` |
| 004 | Memória elevada | CloudWatch; agente para memória do SO | `free`, `ps`, `vmstat` |
| 005 | Disco cheio | EBS, volumes e CloudWatch | `df`, `du`, `lsblk` |
| 006 | Serviço Linux parado | EC2 status checks, Systems Manager quando configurado | `systemctl`, `journalctl`, `ss` |
| 007 | Falha de conectividade | VPC, route tables, Security Groups, NACLs | `ip`, `ss`, `ping`, `curl`, `getent` |
| 008 | IAM AccessDenied | IAM, policy simulator, CloudTrail | `aws sts get-caller-identity`, `aws ...` |

## Fluxo padrão de atendimento

1. **Receber:** registrar impacto, horário, recurso/ID, região e mensagem de erro.
2. **Investigar:** começar por verificações de leitura no Console e no terminal.
3. **Correlacionar:** comparar métricas, eventos, logs e configuração.
4. **Causa raiz:** registrar a evidência que confirma a causa, sem adivinhar.
5. **Corrigir:** propor a menor alteração necessária; pedir aprovação quando aplicável.
6. **Validar:** repetir o teste que falhava e confirmar o estado saudável.
7. **Documentar:** preencher o relatório do incidente e guardar evidências sem segredos.

## Pré-requisitos

- Conta AWS e acesso ao Console.
- Instância EC2 de laboratório já existente (Amazon Linux 2023, se possível).
- Acesso SSH com chave privada guardada localmente.
- AWS CLI opcional.
- Região correta selecionada no Console.

**Custo e segurança:** não crie recursos adicionais sem necessidade. EC2, EBS, endereços IPv4 públicos, CloudWatch, snapshots e tráfego podem gerar cobranças conforme a configuração e o uso. Confira o Free Tier/créditos e a página de Billing antes de iniciar. Ao terminar, pare ou remova somente recursos de laboratório que não serão mais usados. Nunca compartilhe chave `.pem`, senha, access key, secret key, tokens, IP público sensível ou dados pessoais em capturas públicas.

## Como usar

1. Abra um incidente em `incidents/`.
2. Leia o cenário e o impacto.
3. Execute primeiro as verificações de leitura no Console AWS.
4. Conecte-se à EC2 e execute os comandos Linux indicados, quando aplicável.
5. Registre os resultados em `templates/incident-report.md`.
6. Só faça mudanças depois de entender a causa e avaliar o risco.
7. Salve capturas anonimizadas em `evidence/INC-00X/`.

## Estrutura

```text
aws-cloud-support-lab/
├── README.md
├── docs/
│   ├── architecture.md
│   ├── console-navigation.md
│   ├── troubleshooting-guide.md
│   ├── security-and-cost.md
│   └── lessons-learned.md
├── incidents/
│   ├── 001-linux-server-inspection/
│   ├── 002-user-permissions/
│   ├── 003-cpu-investigation/
│   ├── 004-memory-investigation/
│   ├── 005-disk-space/
│   ├── 006-service-failure/
│   ├── 007-network-connectivity/
│   └── 008-iam-access-denied/
├── scripts/
│   ├── server_health.sh
│   └── disk_monitor.sh
├── templates/
│   └── incident-report.md
└── evidence/
    └── README.md
```

## Como apresentar no GitHub

- Suba os arquivos e a documentação, não credenciais.
- Adicione evidências reais e anonimizadas dos exercícios que você efetivamente executou.
- Marque claramente o que foi **executado**, **simulado** ou **documentado**.
- Não afirme experiência profissional em produção: apresente como laboratório hands-on.
- Atualize este README com região, arquitetura realmente utilizada, limitações e resultados medidos.

## Critério de conclusão

Um incidente só está concluído quando há: sintoma reproduzível, evidência da investigação, causa raiz sustentada por evidência, correção segura, teste pós-correção e relatório preenchido.
