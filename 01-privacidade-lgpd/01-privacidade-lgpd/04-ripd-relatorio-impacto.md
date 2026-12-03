# RIPD — Relatório de Impacto à Proteção de Dados Pessoais

* **Organização:** FinSaúde Tecnologia S.A.
* **Processo Avaliado:** `PROC-02` — Realização de teleconsulta e registro de prontuário eletrônico
* **Classificação do Tratamento:** Dados pessoais sensíveis de saúde (Art. 5º, II e Art. 11 da LGPD)

---

## 1. Descrição do Tratamento e Necessidade
O processo abrange a realização de consultas médicas remotas e o registro de informações clínicas (sintomas, hipóteses diagnósticas, prescrições e histórico do paciente) em bases em nuvem (`PostgreSQL` e `MongoDB`) com apoio de provedor de vídeo.

* **Finalidade:** Viabilizar o atendimento médico à distância e manter o registro clínico do paciente.
* **Justificativa da Necessidade:** O registro clínico estruturado é indispensável para continuidade do cuidado, segurança do paciente e cumprimento de deveres legais/sanitários ligados ao prontuário médico.

---

## 2. Análise de Bases Legais e Princípios da LGPD
* **Base Legal Principal:** Tutela da saúde, em procedimento realizado por profissionais de saúde ou serviços de saúde (Art. 11, II, `f` da LGPD).
* **Princípios Aplicados:**
  * **Finalidade e Adequação:** Dados clínicos utilizados estritamente para o atendimento e gestão assistencial.
  * **Necessidade (Minimização):** Coleta limitada ao necessário para o ato médico e registro clínico.
  * **Segurança e Prevenção:** Uso de criptografia, controle de acesso baseado em função (RBAC) e trilhas de auditoria.

---

## 3. Identificação de Riscos aos Titulares e Medidas Mitigadoras

| ID Risco | Cenário de Risco | Impacto Potencial ao Titular | Probabilidade Inicial | Controles e Salvaguardas Adotadas |
| :--- | :--- | :--- | :--- | :--- |
| **RIPD-R01** | Acesso indevido a prontuários por usuários sem vínculo assistencial com o paciente | Exposição de dados sensíveis de saúde, constrangimento e discriminação | Média | RBAC estrito por vínculo de atendimento, MFA obrigatório e logs de acesso |
| **RIPD-R02** | Interceptação ou vazamento durante transmissão/armazenamento de dados de consulta | Vazamento de informações médicas e financeiras associadas | Média | TLS em trânsito, criptografia em repouso (AES-256) e cláusulas de confidencialidade/DPA |
| **RIPD-R03** | *Exclusão ou perda de indisponibilidade de registros clínicos* | *Preencher impacto ao paciente/atendimento* | *Alta* | *Backups criptografados, testes de restauração e retenção legal* |
| **RIPD-R04** | *Uso indevido de dados clínicos em ambientes de teste/BI sem proteção* | impacto ao titular* | *Alta* | *Proibição de dado sensível em homologação e anonimização/mascaramento* |

---

## 4. Parecer Conclusivo de Privacidade e Governança
* **Avaliação do Risco Residual:** *Moderado* após a aplicação dos controles técnicos, contratuais e de acesso listados*
* **Condições para Continuidade / Próximos Passos:** *Revisão periódica de permissões, testes de intrusão/segurança na API e registro formal de incidentes quando aplicável*
