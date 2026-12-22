# INC-004 — Consumo elevado de memória

## Cenário
A aplicação está lenta ou o sistema apresenta pressão de memória.

## Objetivo
Conduzir diagnóstico reproduzível, seguro e baseado em evidências.

## Procedimento
### Console AWS
1. Em **EC2 → Instances → Monitoring**, observe métricas padrão e status checks.
2. Lembre-se: memória do sistema operacional não é métrica padrão do EC2.
3. Se o **CloudWatch Agent** já estiver configurado, abra **CloudWatch → Metrics** e localize as métricas de memória publicadas pelo agente.
4. Se não houver agente, documente essa limitação; não instale nem configure sem avaliar permissões, custo e aprovação.

### Linux
```bash
free -h
ps aux --sort=-%mem | head -n 10
vmstat 1 5
```

### Análise
Diferencie memória usada, disponível, cache e swap. Identifique processos com maior RSS e correlacione com horário/volume de requisições. Não reinicie o servidor como primeira ação.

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
