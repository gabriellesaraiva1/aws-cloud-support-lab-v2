# Guia de navegação — AWS Management Console

Acesse https://console.aws.amazon.com/ e confirme a **região** no seletor no canto superior direito. EC2, VPC e muitos outros recursos são regionais.

| Serviço | Caminho no Console | O que observar |
|---|---|---|
| EC2 | Services → Compute → EC2 → Instances | Instance state, status checks, AZ, tipo, IP, Security Groups |
| EC2 Monitoring | EC2 → Instances → selecionar instância → Monitoring | CPUUtilization e métricas básicas |
| EBS | EC2 → Elastic Block Store → Volumes | Estado, tamanho, tipo, AZ e anexação |
| Security Groups | EC2 → Network & Security → Security Groups | Regras inbound/outbound e origem/destino |
| VPC | Services → Networking & Content Delivery → VPC | VPCs, subnets, route tables, Internet Gateway, NACLs |
| IAM | Services → Security, Identity, & Compliance → IAM | Users, Groups, Roles, Policies e Access Analyzer |
| CloudWatch | Services → Management & Governance → CloudWatch | Metrics, Alarms, Logs |
| CloudTrail | Services → Management & Governance → CloudTrail → Event history | Eventos de gerenciamento e chamadas de API |
| Systems Manager | Services → Management & Governance → Systems Manager | Session Manager, Fleet Manager e Run Command, se configurados |

## Boas práticas

- Confira a região antes de concluir que um recurso não existe.
- Abra os detalhes do recurso correto e confira o ID, não apenas o nome.
- Comece por abas de leitura: Details, Monitoring, Status checks, Networking e Storage.
- Registre horário e fuso da ocorrência para correlacionar com CloudTrail e logs.
- Não altere regras de rede ou políticas IAM sem entender o impacto.
- Não habilite serviços/agentes pagos ou crie alarmes sem verificar custos e permissões.
