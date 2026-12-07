# Política de Segurança da Informação e Controle de Acessos

* **Organização:** FinSaúde Tecnologia S.A.
* **Alinhamento Normativo:** ISO/IEC 27001:2022 (Controles de Acesso, Autenticação e Gestão de Identidades) e LGPD (Art. 46 — Segurança e Sigilo)
* **Escopo:** Colaboradores, prestadores de serviço, sistemas de telemedicina, bases de dados (`PostgreSQL`, `MongoDB`), ambiente analítico (`Data Warehouse`) e infraestrutura em nuvem (`AWS`)

---

## 1. Objetivo e Princípios Fundamentais
Estabelecer diretrizes para concessão, revisão, restrição e revogação de acessos a sistemas e informações da FinSaúde, garantindo confidencialidade, integridade e rastreabilidade.

* **Princípio do Menor Privilégio:** Todo usuário, serviço ou aplicação deve receber apenas os acessos estritamente necessários para executar suas funções legítimas.
* **Segregação de Funções (SoD):** Atividades críticas ou sensíveis devem ser divididas para evitar conflitos, fraudes ou concentração indevida de poder (ex.: separar administração de infraestrutura, desenvolvimento e aprovação de mudanças em produção).
* **Necessidade de Conhecer / Vínculo Legítimo:** O acesso a dados pessoais sensíveis (como prontuários clínicos em `medical_records`) exige vínculo funcional ou assistencial válido e auditável.

---

## 2. Autenticação e Gestão de Identidades
* **Autenticação Multifator (MFA):** Obrigatória para acesso remoto, console da nuvem (`AWS`), acessos administrativos/privilegiados e sistemas que contenham dados pessoais ou sensíveis.
* **Identidade Única e Proibição de Compartilhamento:** Contas de usuário são individuais e intransferíveis. O compartilhamento de credenciais ou senhas é proibido.
* **Contas de Serviço e Chaves:** Credenciais técnicas (`API keys`, tokens, chaves de acesso) devem ter escopo mínimo, rotação periódica e armazenamento seguro em cofres/gerenciadores de segredos (nunca hardcoded em código ou repositórios).

---

## 3. Controle de Acesso Baseado em Papéis (RBAC) e Níveis de Sensibilidade

| Perfil / Grupo | Escopo Típico de Acesso | Restrições e Guardrails |
| :--- | :--- | :--- |
| **Profissional de Saúde / Telemedicina** | Prontuários e registros vinculados ao atendimento ativo (`MongoDB` via aplicação autorizada) | Sem acesso irrestrito à base completa sem finalidade assistencial; proibida exportação em massa não autorizada |
| **Engenharia e Dados / BI** | Ambientes analíticos e bases/views autorizadas (`Data Warehouse`, views mascaradas/agregadas) | Sem acesso direto a dados clínicos brutos em produção ou dados reais em `QA/DEV`; queries e acessos auditados |
| **Administradores de TI / Cloud (`AWS`)** | Infraestrutura, redes, backups e políticas de segurança | Acesso privilegiado com MFA, just-in-time/elevação controlada quando aplicável e registro completo em logs imutáveis |
| **Suporte / Operações** | Ferramentas de atendimento e filas operacionais conforme necessidade | Sem acesso irrestrito a credenciais, segredos ou histórico clínico completo fora do escopo do chamado |

---

## 4. Ciclo de Vida do Acesso (Admissão, Mudança e Desligamento)
* **Admissão / Concessão:** Todo acesso deve ser provisionado mediante aprovação formal do gestor/dono do recurso e alinhado ao perfil do cargo.
* **Mudança de Função:** Transferências internas ou alterações de escopo exigem revisão imediata das permissões anteriores para evitar acúmulo indevido de privilégios.
* **Desligamento / Encerramento de Contrato:** A revogação de acessos deve ocorrer de forma célere (idealmente no mesmo dia/ato do desligamento), incluindo sessões ativas, tokens e acessos à nuvem.

---

## 5. Revisão Periódica, Auditoria e Não Conformidade
* **Revisão de Acessos:** As permissões — especialmente contas privilegiadas e acessos a dados sensíveis ou `Data Warehouse` — devem ser revisadas periodicamente (alinhado ao indicador `GOV-04`).
* **Logs e Rastreabilidade:** Eventos de autenticação, concessão/revogação de privilégios e acesso a dados críticos devem ser registrados de forma protegida contra adulteração.
* **Violações desta Política:** Tentativas de burlar controles, acessos indevidos ou falhas na guarda de credenciais estão sujeitas a revogação imediata, apuração interna e medidas disciplinares ou contratuais cabíveis.
