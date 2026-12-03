# Roteiro de Investigação de Incidentes (N1/SPOC -> N2)

## 1. Delimitação do Escopo
- Identificar se a falha é **pontual** (um registro/usuário) ou **sistêmica** (lote, filial ou serviço inteiro).
- Coletar identificador único da transação (`order_id`, `correlation_id`, chave fiscal ou timestamp exato).

## 2. Inspeção da Camada de Integração (APIs REST & Logs AWS)
- Validar o payload de entrada/saída: campos obrigatórios nulos, tipagem divergente ou encoding inválido.
- Filtrar logs na AWS pelo `correlation_id` ou janela de tempo para diferenciar erro de contrato (`4xx`) de indisponibilidade/timeout (`5xx`).

## 3. Auditoria de Estado no Banco de Dados (DBeaver / SQL)
- Consultar o status real persistido nas tabelas de origem e destino antes de solicitar qualquer reenvio.
- Garantir idempotência: verificar se o reprocessamento não gerará duplicidade financeira ou de estoque.

## 4. Documentação de Escalonamento
- Registrar no chamado (Jira/Kanban): **Contexto**, **Evidência de Log**, **Query Executada**, **Impacto Operacional** e **Ação Sugerida**.