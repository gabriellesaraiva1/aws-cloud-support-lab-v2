# INC-002 — Usuários e permissões

## Cenário
Um usuário não consegue acessar um recurso Linux ou uma operação AWS.

## Objetivo
Conduzir diagnóstico reproduzível, seguro e baseado em evidências.

## Procedimento
### Console AWS — identidade AWS
1. Abra **IAM → Users** (ou Roles, conforme o tipo de identidade).
2. Identifique a identidade usada pela aplicação/pessoa sem copiar credenciais.
3. Revise Groups, Permissions policies, inline policies, permissions boundary e tags.
4. Verifique se há role de instância associada em **EC2 → Instances → Security**.
5. Não conceda permissões amplas apenas para fazer o erro desaparecer.

### Linux — usuários locais
```bash
whoami
id
groups
getent passwd NOME_DO_USUARIO
sudo -l
ls -ld /caminho/do/recurso
namei -l /caminho/do/recurso
```
Substitua os exemplos pelos nomes e caminhos reais. Use `sudo -l` somente se tiver autorização.

### Análise
Diferencie identidade Linux local de identidade IAM. São sistemas de identidade separados. Registre qual recurso foi negado, qual identidade fez a tentativa e qual permissão mínima seria necessária.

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
