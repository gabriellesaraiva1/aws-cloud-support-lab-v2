# Guia de troubleshooting AWS

## Sequência recomendada

1. Delimitar: qual usuário, recurso, região, horário e impacto?
2. Verificar saúde: estado, status checks, alarmes e eventos.
3. Verificar configuração: IAM, rede, armazenamento e dependências.
4. Coletar evidências: métricas, logs, eventos e comandos.
5. Formular hipótese e testar com a menor ação possível.
6. Corrigir com aprovação e plano de reversão.
7. Validar pelo mesmo caminho que falhou.
8. Documentar resultado e prevenção.

## Referência rápida

| Sintoma | Console AWS | Linux |
|---|---|---|
| EC2 inacessível | Instance state, status checks, SG, subnet, route table, NACL | `ss -tlnp`, `ip route`, `curl`, `getent` |
| CPU alta | EC2 Monitoring / CloudWatch CPUUtilization | `top`, `ps`, `uptime` |
| Memória alta | CloudWatch Agent/Logs se instalado | `free -h`, `ps`, `vmstat` |
| Disco cheio | EBS volume e CloudWatch Agent para filesystem | `df -h`, `du`, `lsblk` |
| Serviço parado | EC2 status/SSM, métricas e logs disponíveis | `systemctl`, `journalctl` |
| AccessDenied | IAM policy, role, permissions boundary, SCP e CloudTrail | `aws sts get-caller-identity`, erro CLI |

## Limites importantes de métricas

- Métricas padrão do EC2 incluem CPU, rede e status checks; **uso de memória e espaço livre do filesystem não são métricas padrão do EC2**. Para isso, é necessário configurar o CloudWatch Agent ou outro mecanismo de coleta.
- Métricas de EBS como operações e latência não equivalem a percentual de ocupação do filesystem.
- CloudTrail registra chamadas de API AWS; não substitui logs internos do Linux nem registra todo comando executado dentro da instância.
- `ping` pode falhar porque ICMP está bloqueado; isso, isoladamente, não prova indisponibilidade do serviço.
