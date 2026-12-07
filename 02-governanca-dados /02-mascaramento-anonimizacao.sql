-- ============================================================================
-- FinSaúde Tecnologia S.A. — Governança de Dados e Privacidade (LGPD)
-- Arquivo: 02-mascaramento-anonimizacao.sql
-- Objetivo: Exemplos práticos de mascaramento, pseudonimização e anonimização/
--           agregação para ambientes não produtivos (QA/Homologação) e BI.
-- Observação: Adaptar sintaxe, funções criptográficas e políticas de acesso
--             conforme o SGBD e o Data Warehouse utilizados na nuvem.
-- ============================================================================


-- ----------------------------------------------------------------------------
-- 1. MASCARAMENTO DE DADOS CADASTRAIS EM AMBIENTE DE TESTE / HOMOLOGAÇÃO
-- Finalidade: Evitar exposição de e-mails e telefones reais de pacientes
--             (PROC-01 / tabela users) em ambientes não produtivos.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_qa_users_mascarado AS
SELECT
    user_id,
    -- Mascaramento parcial de e-mail mantendo domínio genérico de teste
    CONCAT(
        LEFT(email, 2),
        '***@exemplo-qa.finsaude.local'
    ) AS email_mascarado,
    -- Mascaramento de telefone mantendo apenas os dois últimos dígitos
    CONCAT(
        '(**) *****-',
        RIGHT(REGEXP_REPLACE(COALESCE(phone, ''), '\D', '', 'g'), 2)
    ) AS telefone_mascarado,
    created_at
FROM users;


-- ----------------------------------------------------------------------------
-- 2. PSEUDONIMIZAÇÃO PARA AMBIENTE ANALÍTICO CONTROLADO (BI / DW)
-- Finalidade: Substituir identificador direto por identificador pseudônimo
--             com "pepper"/chave secreta gerenciada fora do código SQL.
-- Atenção LGPD: Dado pseudonimizado ainda exige governança, controle de acesso
--                e avaliação de risco de reidentificação.
-- ----------------------------------------------------------------------------
-- Exemplo conceitual usando extensão pgcrypto (SHA-256 com segredo da aplicação):
-- CREATE EXTENSION IF NOT EXISTS pgcrypto;
--
-- SELECT
--     ENCODE(
--         DIGEST(CONCAT(:app_secret_pepper, '|', patient_id::TEXT), 'sha256'),
--         'hex'
--     ) AS patient_pseudo_id,
--     specialty,
--     consultation_date
-- FROM consultations;


-- ----------------------------------------------------------------------------
-- 3. AGREGAÇÃO E REDUÇÃO DE GRANULARIDADE PARA DASHBOARDS (PROC-04)
-- Finalidade: Reduzir risco de identificação individual em indicadores
--             clínicos/operacionais no Data Warehouse.
-- *Aplicar filtro de tamanho mínimo de grupo (k-anonimato) ou
--  agrupar por faixa etária e mês em vez de data exata e paciente*
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_bi_indicadores_consultas AS
SELECT
    DATE_TRUNC('month', consultation_date) AS mes_referencia,
    specialty AS especialidade,
    -- *Faixa etária ou categoria operacional sem dado sensível exposto*
    COUNT(*) AS total_consultas
FROM dw_analytics.fct_consultas
GROUP BY
    DATE_TRUNC('month', consultation_date),
    specialty
HAVING COUNT(*) >= 10; -- Limite mínimo de agrupamento para reduzir reidentificação


-- ----------------------------------------------------------------------------
-- 4. BOAS PRÁTICAS OPERACIONAIS (COMENTÁRIOS DE GOVERNANÇA)
-- *Restringir SELECT nas views a roles específicas de QA/BI,
--  nunca copiar dados clínicos brutos (clinical_notes) para homologação e
--  registrar alterações de scripts em versionamento com revisão*
-- ----------------------------------------------------------------------------
