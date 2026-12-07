# Matriz de Riscos e Controles de Segurança da Informação (GRC)

* **Organização:** FinSaúde Tecnologia S.A.
* **Framework de Referência:** ISO/IEC 27001:2022, ISO/IEC 27701 e LGPD
* **Escopo:** Infraestrutura em nuvem (`AWS`), bases transacionais (`PostgreSQL`, `MongoDB`), ambiente analítico (`Data Warehouse`) e operação de telemedicina

---

## 1. Critérios de Avaliação de Risco
* **Probabilidade (1 a 5):** 1 (Rara) | 2 (Improvável) | 3 (Moderada) | 4 (Provável) | 5 (Quase Certa)
* **Impacto (1 a 5):** 1 (Insignificante) | 2 (Menor) | 3 (Moderado) | 4 (Maior) | 5 (Crítico — regulatório, assistencial ou financeiro grave)
* **Nível de Risco (`Probabilidade × Impacto`):**
  * `1 a 4`: Baixo
  * `5 a 9`: Médio
  * `10 a 15`: Alto
  * `16 a 25`: Crítico

---

## 2. Matriz de Riscos, Controles e Tratamento

| ID | Cenário de Risco | Ativo / Processo | Prob. | Imp. | Risco Inerente | Controles Existentes / Recomendados (ISO 27001) | Risco Residual | Estratégia e Plano de Ação |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- | :---: | :--- |
| **RSK-01** | Acesso não autorizado a prontuários clínicos (`medical_records`) por credencial comprometida ou privilégio excessivo | MongoDB / Telemedicina (`PROC-02`) | 4 | 5 | **20 (Crítico)** | RBAC granular por vínculo assistencial, MFA obrigatório, criptografia KMS em repouso, TLS 1.3 em trânsito e logs imutáveis (CloudTrail/SIEM) | **6 (Médio)** | **Mitigar:** Revisão trimestral de acessos privilegiados (`GOV-04`) e alerta automático para consultas fora do horário/volume atípico |
| **RSK-02** | Exposição de dados pessoais reais de pacientes em ambientes de teste/homologação (`QA/DEV`) | PostgreSQL / Pipelines CI/CD (`PROC-01`) | 4 | 4 | **16 (Crítico)** | Proibição formal de dados produtivos em QA, uso de views mascaradas (`vw_qa_users_mascarado`) e dados sintéticos | **4 (Baixo)** | **Mitigar:** Validação automatizada no pipeline de deploy para bloquear dumps não mascarados (`GOV-02`) |
| **RSK-03** | Reidentificação de pacientes no Data Warehouse por cruzamento de CID e data exata de consulta | Data Warehouse (`PROC-04`) | 3 | 5 | **15 (Alto)** | Pseudonimização com *pepper* segregado, views agregadas com `HAVING COUNT(*) >= 10` e segregação de funções | **6 (Médio)** | **Mitigar:** Auditoria semestral nas queries de BI e controle de exportação de relatórios brutos |
| **RSK-04** | Falha ou atraso no atendimento de solicitações de titulares (DSAR), gerando sanção administrativa | Portal de Privacidade / Atendimento (`PROC-05`) | 3 | 4 | **12 (Alto)** | Fluxo padronizado de triagem, validação de identidade e painel de monitoramento de SLA (`GOV-03`) | **4 (Baixo)** | **Mitigar:** Automação de alertas quando o ticket atingir 70% do prazo limite |
| **RSK-05** | Indisponibilidade ou sequestro de dados (Ransomware) em bancos críticos de telemedicina | AWS / PostgreSQL e MongoDB | 3 | 5 | **15 (Alto)** | Backups automatizados imutáveis (Object Lock), isolamento de rede (VPC privada), WAF e gestão contínua de vulnerabilidades | **6 (Médio)** | **Mitigar / Transferir:** Testes semestrais de restauração (DRP) e avaliação de seguro cibernético |
| **RSK-06** | Vazamento ou compartilhamento indevido de dados por terceiros (gateways de pagamento ou parceiros clínicos) | Integrações API (`PROC-03`) | 3 | 4 | **12 (Alto)** | Due diligence de segurança antes da contratação, DPA (Data Processing Agreement), tokenização de cartão e chaves API rotacionadas | **6 (Médio)** | **Mitigar:** Reavaliação anual de fornecedores críticos e restrição de escopo mínimo nas APIs |

---

## 3. Governança e Revisão Contínua
* **Periodicidade de Revisão:** Trimestral pelo Comitê de Privacidade e Segurança da Informação, ou extraordinariamente após incidentes graves, mudanças de arquitetura em nuvem ou lançamento de novos produtos digitais.
* **Rastreabilidade:** Todos os riscos com classificação **Alta** ou **Crítica** possuem dono definido (Risk Owner), prazo de implementação de controles e indicadores vinculados no painel de Governança (`02-governanca-dados/03-indicadores-governanca-bi.md`).
