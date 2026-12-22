# INC-007 — Falha de conectividade

## Cenário
O cliente não consegue acessar a instância ou a aplicação.

## Objetivo
Conduzir diagnóstico reproduzível, seguro e baseado em evidências.

## Procedimento
### Console AWS
1. **EC2 → Instances → Networking**: confira VPC, subnet, IP e Security Groups.
2. Abra o Security Group e valide inbound/outbound: protocolo, porta, origem/destino. Security Groups são stateful.
3. **VPC → Subnets → Route table**: confirme rota e associação da subnet.
4. Revise Network ACL da subnet; NACLs são stateless e precisam permitir ida e retorno.
5. Verifique Internet Gateway/NAT conforme o caminho esperado. Não crie NAT Gateway para teste sem avaliar custo.
6. Se disponível, use VPC Reachability Analyzer para analisar o caminho entre origem e destino.

### Linux
```bash
ip addr
ip route
ss -tulpn
getent hosts NOME_DNS
curl -I --connect-timeout 5 https://DESTINO
ping -c 4 IP_OU_HOST
```

### Análise
`ping` pode ser bloqueado por regra de rede; falha de ICMP não prova que TCP/HTTPS está indisponível. Teste a porta e o protocolo usados pela aplicação. Restrinja regras ao menor CIDR necessário; não abra portas para `0.0.0.0/0` como solução padrão.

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
