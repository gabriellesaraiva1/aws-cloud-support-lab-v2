# INC-005 — Filesystem com pouco espaço

## Cenário
O cliente relata falha ao gravar arquivos ou alerta de disco cheio.

## Objetivo
Conduzir diagnóstico reproduzível, seguro e baseado em evidências.

## Procedimento
### Console AWS
1. **EC2 → Instances → Storage**: identifique o volume EBS anexado e seu tamanho.
2. Abra **EC2 → Volumes** e confira volume state, size, type e instância anexada.
3. Verifique métricas de EBS disponíveis, mas não confunda IOPS/throughput com espaço livre do filesystem.
4. Uso do filesystem requer métrica do CloudWatch Agent ou coleta dentro do Linux.

### Linux
```bash
df -h
df -i
lsblk
sudo du -xhd1 /var 2>/dev/null | sort -h
```

### Análise e correção
Identifique filesystem e diretório que cresceu. Verifique logs, arquivos temporários e retenção. Não apague arquivos desconhecidos. Aumentar EBS pode exigir expansão de partição/filesystem e não resolve automaticamente o crescimento de arquivos.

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
