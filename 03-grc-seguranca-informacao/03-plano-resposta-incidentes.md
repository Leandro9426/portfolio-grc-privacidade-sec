# Playbook de Resposta a Incidentes de Segurança e Vazamento de Dados

* **Organização:** FinSaúde Tecnologia S.A.
* **Alinhamento Normativo:** ISO/IEC 27035, ISO/IEC 27001:2022 e LGPD (Art. 48 e regulamentação da ANPD sobre comunicação de incidentes)
* **Escopo:** Incidentes cibernéticos, indisponibilidade crítica, acessos indevidos e eventos com potencial comprometimento de dados pessoais ou sensíveis (`PostgreSQL`, `MongoDB`, `Data Warehouse` e infraestrutura `AWS`)

---

## 1. Classificação de Severidade do Incidente

| Nível | Critério / Impacto | Exemplos na FinSaúde | SLA de Mobilização |
| :--- | :--- | :--- | :--- |
| **SEV-1 (Crítico)** | Comprometimento confirmado ou forte indício de vazamento/alteração de dados pessoais sensíveis em larga escala, indisponibilidade total da telemedicina ou ransomware | Acesso não autorizado em massa a `medical_records`, sequestro de bancos produtivos, exfiltração de credenciais/dados de pacientes | **Imediato (até 30 min)** |
| **SEV-2 (Alto)** | Exposição pontual de dados pessoais, comprometimento de conta privilegiada sem exfiltração confirmada ou falha grave de controle | Exposição de e-mails/telefones de um subconjunto de usuários, credencial de IAM comprometida e já bloqueada, dado real detectado em `QA` | **Até 2 horas** |
| **SEV-3 (Médio)** | Tentativas bloqueadas de intrusão, falhas operacionais contidas sem impacto a titulares ou vulnerabilidades altas sem exploração identificada | Varredura anômala bloqueada pelo WAF, falha temporária em job de retenção sem exposição externa | **Até 8 horas** |
| **SEV-4 (Baixo)** | Eventos rotineiros de segurança ou alertas informativos sem impacto operacional ou regulatório | Tentativa isolada de login inválido bloqueada por MFA | **Até 24 horas** |

---

## 2. Fases do Ciclo de Resposta a Incidentes

### Fase 1: Preparação e Detecção
* Monitoramento contínuo via logs centralizados (`CloudTrail`, `SIEM`, alertas de banco de dados e WAF) e canais internos de reporte rápido de incidentes.
* Preservação imediata de evidências (snapshots, logs imutáveis, hashes de arquivos e linha do tempo cronológica) antes de qualquer alteração destrutiva.

### Fase 2: Triagem e Contenção
* **Classificação inicial:** Definir severidade (`SEV-1` a `SEV-4`), sistemas afetados e se há envolvimento de dados pessoais ou sensíveis (`PROC-01` a `PROC-08`).
* **Contenção imediata:**
  * Revogar tokens, sessões ativas e chaves de acesso comprometidas;
  * Isolar instâncias ou segmentos de rede afetados na `AWS` (Security Groups / NACLs);
  * Bloquear endpoints, integrações de terceiros ou ambientes não produtivos (`QA/DEV`) expostos.

### Fase 3: Erradicação e Recuperação
* Eliminar a causa raiz (correção de vulnerabilidade, rotação completa de segredos, remoção de artefatos maliciosos e revisão de regras IAM/RBAC).
* Restaurar sistemas e bases a partir de backups íntegros e validados, monitorando atentamente a estabilidade e o comportamento pós-recuperação.

### Fase 4: Avaliação Regulatória e Comunicação (LGPD / ANPD)
* **Análise conjunta (DPO + Segurança + Jurídico):** Avaliar se o incidente pode acarretar **risco ou dano relevante aos titulares**, considerando:
  * Natureza e categoria dos dados (especialmente **dados sensíveis de saúde** — Art. 5º, II);
  * Volume de titulares afetados e facilidade de identificação;
  * Medidas técnicas de proteção aplicadas previamente (ex.: criptografia forte, tokenização ou anonimização efetiva).
* **Comunicação à ANPD e aos Titulares:**
  * Caso configurado risco ou dano relevante, preparar e protocolar a comunicação formal à **ANPD** e aos **titulares afetados** dentro do prazo regulatório vigente (incluindo descrição do ocorrido, dados afetados, riscos, medidas técnicas adotadas e orientações práticas aos pacientes).
  * Mesmo quando não houver obrigatoriedade de notificação externa, manter o **registro interno detalhado do incidente** para fins de prestação de contas (accountability).

### Fase 5: Lições Aprendidas e Melhoria Contínua
* Realizar reunião de *Post-Mortem* em até **5 dias úteis** após o encerramento de incidentes `SEV-1` ou `SEV-2`.
* Atualizar a **Matriz de Riscos (`01-matriz-riscos-controles.md`)**, o **ROPA** (se aplicável), os runbooks técnicos e os treinamentos internos.

---

## 3. Matriz de Responsabilidades (RACI Simplificada)

| Atividade | Segurança / Infra (`AWS`) | Engenharia / Dados | DPO / Privacidade | Jurídico | Diretoria Executiva |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Contenção técnica e preservação de logs | **R / A** | **C** | **I** | **I** | **I** |
| Identificação de tabelas/campos afetados | **C** | **R / A** | **C** | **I** | **I** |
| Avaliação de impacto aos titulares (LGPD) | **C** | **C** | **R / A** | **C** | **I** |
| Decisão e envio de comunicação à ANPD/Titulares | **I** | **I** | **R** | **A** | **C** |
| Comunicação institucional / crise externa | **I** | **I** | **C** | **C** | **R / A** |

*(Legenda: **R** = Responsável pela execução | **A** = Aprovador | **C** = Consultado | **I** = Informado)*
