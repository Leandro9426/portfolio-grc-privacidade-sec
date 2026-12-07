# Indicadores de Governança de Dados e Privacidade (KPIs / BI)

* **Organização:** FinSaúde Tecnologia S.A.
* **Público-Alvo do Painel:** Comitê de Privacidade e Segurança da Informação, DPO, Engenharia de Dados e Diretoria Executiva

---

## 1. Objetivo do Painel de Governança
Consolidar métricas operacionais e de conformidade para monitoramento contínuo da saúde dos dados, aderência à LGPD e redução de riscos em ambientes transacionais (`PostgreSQL`, `MongoDB`) e analíticos (`Data Warehouse`).

---

## 2. Catálogo de Indicadores (KPIs)

| ID | Indicador | Fórmula / Critério de Medição | Meta / Limite Aceitável | Fonte de Dados | Frequência |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **GOV-01** | **Cobertura de Classificação de Dados** | `(Campos críticos/sensíveis catalogados ÷ Total de campos mapeados) × 100` | `>= 95%` | Catálogo de Dados / Dicionário | Mensal |
| **GOV-02** | **Conformidade de Ambientes Não Produtivos** | `(Bases QA/DEV com dados mascarados ou sintéticos ÷ Total de bases QA/DEV) × 100` | `100%` | Pipelines CI/CD e Auditoria de Banco | Quinzenal |
| **GOV-03** | **SLA de Atendimento DSAR (Titulares)** | `(Solicitações respondidas dentro do prazo ÷ Total de solicitações recebidas) × 100` | `>= 98%` | Portal de Privacidade / Tickets | Semanal |
| **GOV-04** | **Revisão de Acessos Privilegiados (RBAC)** | `(Contas com acesso a prontuários/DW revisadas no ciclo ÷ Total de contas ativas) × 100` | `100%` | IAM / Logs de Auditoria | Trimestral |
| **GOV-05** | **Aderência à Política de Retenção e Descarte** | `(Registros expirados descartados/anonimizados no prazo ÷ Total elegível) × 100` | `>= 95%` | Jobs de Retenção / ROPA | Mensal |

---

## 3. Estrutura Visual Sugerida para o Dashboard (BI)
1. **Visão Executiva (Cards no Topo):** Taxa de conformidade LGPD/Governança, total de solicitações DSAR no mês, SLA médio de resposta (em dias) e incidentes críticos abertos.
2. **Bloco de Riscos e Controles Técnicos:** Gráfico de evolução de revisão de acessos (`GOV-04`) e status de mascaramento em ambientes de teste/homologação (`GOV-02`).
3. **Bloco de Ciclo de Vida e Titulares:** Distribuição de pedidos DSAR por tipo (acesso, correção, eliminação, revogação) e volume de registros anonimizados/descartados por processo (`PROC-01` a `PROC-08`).

---

## 4. Gatilhos de Ação e Escalonamento
* **SLA DSAR abaixo de 95% (`GOV-03`):** Alerta automático ao DPO e redistribuição de fila entre Jurídico, Dados e Suporte.
* **Detecção de dado pessoal real em QA/DEV (`GOV-02` < 100%):** Bloqueio imediato do ambiente de teste, purga da base e abertura de registro de incidente interno.
* **Acesso anômalo a prontuários ou DW:** Revogação temporária da credencial, investigação via logs imutáveis e reporte ao Comitê de Segurança.
