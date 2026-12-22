# Arquitetura do laboratório

## Visão lógica

```mermaid
flowchart LR
    A[Analista de Cloud Support] --> B[AWS Management Console]
    A --> C[SSH / Terminal Linux]
    B --> D[EC2]
    B --> E[IAM]
    B --> F[VPC]
    B --> G[CloudWatch]
    B --> H[CloudTrail]
    C --> D
    D --> I[Amazon Linux 2023]
    I --> J[Processos, serviços, disco e logs]
    G --> K[Métricas e alarmes]
    H --> L[Eventos de API]
```

## Componentes e responsabilidades

| Componente | Uso no laboratório |
|---|---|
| EC2 | Instância Linux investigada |
| EBS | Volume raiz e volumes anexados |
| Security Group | Firewall stateful associado à interface/instância |
| VPC/Subnet | Rede virtual e segmento da instância |
| Route table | Rotas da subnet |
| Network ACL | Controle stateless no nível da subnet |
| IAM | Identidades, roles e políticas |
| CloudWatch | Métricas, alarmes e logs |
| CloudTrail | Registro de chamadas de API da conta |

## Fluxo de investigação

O Console AWS fornece contexto da infraestrutura; o terminal fornece contexto interno do sistema operacional. CloudWatch e CloudTrail ajudam a correlacionar sintomas e alterações. Nenhuma ferramenta isolada prova a causa em todos os cenários.

## Região e arquitetura real

Preencha após conferir sua conta:

- Região usada: `PREENCHER`
- ID da instância de laboratório: `PREENCHER (não publicar se for sensível)`
- Sistema operacional: `Amazon Linux 2023`
- Tipo de instância: `PREENCHER`
- VPC/subnet: `PREENCHER`
- Volume EBS: `PREENCHER`

Não copie identificadores, endereços ou detalhes de conta para um repositório público sem avaliar a exposição.
