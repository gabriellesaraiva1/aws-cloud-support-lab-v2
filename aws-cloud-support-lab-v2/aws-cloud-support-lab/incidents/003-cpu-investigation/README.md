# INC-003 — CPU elevada na instância EC2

## Cenário
O cliente relata lentidão e suspeita de CPU elevada.

## Objetivo
Conduzir diagnóstico reproduzível, seguro e baseado em evidências.

## Procedimento
### Console AWS
1. **EC2 → Instances**: confirme instância, estado e região.
2. Abra **Monitoring** e examine `CPUUtilization` no intervalo do incidente.
3. Se houver alarme CloudWatch, abra **CloudWatch → Alarms** e registre estado/histórico.
4. Correlacione o horário com deploys, tarefas agendadas e eventos relevantes.
5. Não aumente o tipo da instância antes de identificar o processo e avaliar a necessidade.

### Linux
```bash
uptime
top
ps aux --sort=-%cpu | head -n 10
```

### Análise e correção
Identifique processo, usuário, duração e padrão. Se for processo legítimo, avalie carga e capacidade; se for anormal, investigue logs/aplicação com o responsável. Não finalize processos de produção sem autorização.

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
