# Segurança e controle de custos

## Segurança

- Nunca envie chave privada `.pem`, credenciais AWS, tokens ou arquivos `~/.aws/credentials` ao GitHub.
- Use IAM com privilégio mínimo; evite `AdministratorAccess` para tarefas rotineiras.
- Não abra SSH (TCP 22) para `0.0.0.0/0` em ambientes reais. Prefira seu IP público `/32` ou Session Manager quando configurado.
- Não publique IPs, IDs de conta, nomes internos, logs com dados pessoais ou screenshots com informações sensíveis.
- Antes de alterar IAM, Security Groups, NACLs ou route tables, registre o estado atual e planeje rollback.

## Custos

- Verifique AWS Billing, Free Tier/créditos e preços da região.
- EC2 em execução, EBS provisionado, snapshots, IPv4 público, tráfego, CloudWatch Logs/alarms e outros serviços podem gerar custos.
- Pare a instância quando não estiver usando, lembrando que volumes EBS continuam cobrados enquanto provisionados.
- Não crie NAT Gateway, Load Balancer, RDS ou recursos adicionais para este laboratório sem necessidade e avaliação de custo.
- Use recursos existentes sempre que possível.

## Evidência segura

Faça captura com região/serviço/aba visível, mas oculte dados sensíveis. Nunca use screenshot que revele credenciais ou chave privada.
