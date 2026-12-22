# INC-001 — Inspeção inicial do servidor EC2

## Cenário
O suporte recebe um chamado pedindo a avaliação inicial de uma instância Linux.

## Objetivo
Conduzir diagnóstico reproduzível, seguro e baseado em evidências.

## Procedimento
### Console AWS
1. Abra **EC2 → Instances** e confirme a região correta.
2. Selecione a instância e confira Instance state, Instance type, Availability Zone e Platform details.
3. Abra **Status checks** e registre os resultados dos checks de sistema e de instância.
4. Em **Monitoring**, observe CPU e tráfego de rede no período do chamado.
5. Em **Storage**, confira os volumes EBS anexados.
6. Em **Security**, registre os Security Groups associados; não altere regras nesta etapa.

### Linux via SSH
```bash
whoami
hostname
cat /etc/os-release
uname -r
uptime
free -h
df -h
lsblk
```

### Análise
Compare o horário do chamado com uptime, status checks e métricas. Registre o que está saudável e o que exige investigação. Não faça correções sem um sintoma concreto.

## Evidências a guardar
- Captura do Console AWS mostrando serviço/aba e dados relevantes, com informações sensíveis ocultadas.
- Saída dos comandos relevantes, sem credenciais ou dados pessoais.
- Relatório preenchido usando `templates/incident-report.md`.

## Critério de resolução
A causa raiz deve estar sustentada por evidência; a correção deve ser autorizada; o teste pós-correção deve confirmar a recuperação.

## Status do exercício
- [ ] Ainda não executado
- [ ] Investigação realizada
- [ ] Causa raiz identificada
- [ ] Correção aplicada (ou simulada/documentada)
- [ ] Validação concluída
- [ ] Relatório e evidências adicionados

> Marque apenas as etapas realmente concluídas. Se não houve alteração real na AWS, descreva como simulação.
