# INC-006 — Serviço Linux parado

## Cenário
Um serviço da aplicação não está respondendo.

## Objetivo
Conduzir diagnóstico reproduzível, seguro e baseado em evidências.

## Procedimento
### Console AWS
1. Confira EC2 Instance state e **Status checks**.
2. Verifique se a instância está na região/AZ esperada.
3. Se Systems Manager → Fleet Manager/Session Manager já estiver configurado, confirme managed node e conectividade. Não presuma que SSM está habilitado.
4. Verifique CloudWatch Logs somente se a aplicação/agente já envia logs.

### Linux
```bash
systemctl status NOME_DO_SERVICO --no-pager
journalctl -u NOME_DO_SERVICO -n 50 --no-pager
ss -tulpn
```

### Correção e validação
Descubra por que parou antes de iniciar novamente. Após autorização, a ação pode ser `sudo systemctl start NOME_DO_SERVICO`. Depois valide `systemctl is-active NOME_DO_SERVICO` e teste a porta/endpoint esperado. Não execute comando de alteração sem confirmar o nome do serviço.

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
