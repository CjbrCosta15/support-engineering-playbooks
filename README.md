# Support Engineering Playbooks & SQL Auditing

Repositório técnico com roteiros de investigação de incidentes em produção, correlação de logs em nuvem (AWS), validação de integrações REST e consultas SQL de auditoria.

## Estrutura

- `troubleshooting/roteiro-investigacao-incidentes.md`: Metodologia estruturada de diagnóstico (Sintoma -> Payload -> Logs AWS -> Estado no Banco -> Causa Raiz).
- `sql/auditoria-integridade-dados.sql`: Consultas genéricas para detecção de divergência entre cabeçalho e itens, registros órfãos e falhas de sincronização entre ERPs e APIs.

## Stack de Referência

- **Bancos de Dados:** SQL Server, MySQL, PostgreSQL (via DBeaver)
- **Integrações & Observabilidade:** APIs REST (JSON payloads, HTTP status codes), Logs AWS
- **Gestão & Operação:** Triagem N1/SPOC, escalonamento N2 com evidências reproduzíveis, controle de SLA

## Autor

**Gabriel Costa** — [Portfólio](https://cjbrcosta15.github.io/) | [LinkedIn](https://www.linkedin.com/in/gabriel-costa-17bb7bb3/)