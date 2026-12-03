-- ============================================================================
-- Auditoria Generica de Integracao & Integridade de Dados (SQL Server / MySQL)
-- Objetivo: Identificar divergencias operacionais antes do reprocessamento
-- ============================================================================

-- 1. Detectar pedidos com divergencia entre valor do cabecalho e soma dos itens
SELECT
    o.order_id,
    o.external_reference,
    o.total_amount AS header_total,
    COALESCE(SUM(i.quantity * i.unit_price), 0) AS calculated_total,
    (o.total_amount - COALESCE(SUM(i.quantity * i.unit_price), 0)) AS diff_amount
FROM orders o
LEFT JOIN order_items i ON i.order_id = o.order_id
WHERE o.created_at >= CURRENT_DATE - INTERVAL '7' DAY
GROUP BY o.order_id, o.external_reference, o.total_amount
HAVING ABS(o.total_amount - COALESCE(SUM(i.quantity * i.unit_price), 0)) > 0.01;

-- 2. Rastrear eventos de integracao presos em fila ou com falha recorrente
SELECT
    event_type,
    http_status,
    COUNT(*) AS total_occurrences,
    MIN(created_at) AS first_seen,
    MAX(created_at) AS last_seen
FROM integration_events
WHERE status IN ('ERROR', 'RETRY_PENDING')
GROUP BY event_type, http_status
ORDER BY total_occurrences DESC;

-- 3. Identificar duplicidade de chave de negocio em janela recente
SELECT
    external_reference,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY external_reference
HAVING COUNT(*) > 1;