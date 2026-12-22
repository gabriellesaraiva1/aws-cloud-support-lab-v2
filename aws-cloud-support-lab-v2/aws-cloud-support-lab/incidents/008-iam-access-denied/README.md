# INC-008 — IAM AccessDenied

## Cenário
Uma chamada AWS retorna AccessDenied ou AccessDeniedException.

## Objetivo
Conduzir diagnóstico reproduzível, seguro e baseado em evidências.

## Procedimento
### Console AWS
1. Identifique a identidade e o serviço/ação/recurso negado.
2. Abra **IAM → Users/Roles** e revise políticas anexadas e inline.
3. Verifique permissions boundary, session policy, trust policy e tags/conditions.
4. Considere SCPs do AWS Organizations e políticas de endpoint VPC, se aplicável.
5. Use **IAM Policy Simulator** como apoio; ele não substitui a validação real de todas as condições/contextos.
6. Em **CloudTrail → Event history**, filtre pelo horário, evento e usuário/role para localizar a chamada negada quando o evento estiver disponível.

### AWS CLI (se instalada e autorizada)
```bash
aws sts get-caller-identity
aws configure list
```
Não execute `aws configure` nem cole credenciais no terminal compartilhado. Para o comando que falhou, registre serviço, ação, recurso e mensagem de erro, removendo dados sensíveis.

### Correção
Conceda apenas a ação e o recurso necessários, com condições apropriadas e aprovação. Verifique se a negação vem de política explícita, boundary, SCP, session policy ou endpoint policy. Depois repita a operação e valide no CloudTrail quando aplicável.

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
