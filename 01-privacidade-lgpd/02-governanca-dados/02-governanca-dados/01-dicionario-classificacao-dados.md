# Dicionário de Dados e Matriz de Classificação da Informação

* **Organização:** FinSaúde Tecnologia S.A.
* **Escopo:** Bases transacionais (`PostgreSQL`, `MongoDB`) e ambiente analítico (`Data Warehouse`)

---

## 1. Níveis de Classificação da Informação
* **Público:** Informações divulgadas externamente sem risco ao negócio ou aos titulares (ex.: conteúdos institucionais públicos).
* **Interno:** Informações de uso operacional cotidiano da FinSaúde, sem dado pessoal sensível ou alto impacto regulatório/financeiro.
* **Confidencial:** Informações internas relevantes, dados pessoais comuns ou dados de negócio cujo acesso indevido gera impacto operacional, financeiro ou reputacional.
* **Restrito / Crítico (LGPD Sensível):** Dados pessoais sensíveis (Art. 5º, II da LGPD, como dados de saúde, biometria ou atestados), credenciais/chaves ou informações de altíssimo impacto regulatório e assistencial.

---

## 2. Dicionário de Dados e Classificação por Campo

| Sistema / Repositório | Tabela / Coleção | Campo / Atributo | Tipo de Dado | Classificação | Dado Pessoal / Sensível (LGPD) | Tratamento / Controle Recomendado |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **PostgreSQL** | `users` | `email` | String | Confidencial | Dado pessoal (identificação/contato) | Criptografia em trânsito (TLS) e em repouso; RBAC; mascaramento em logs/BI |
| **PostgreSQL** | `users` | `password_hash` | String (Hash) | Restrito / Crítico | Credencial de autenticação | Hash forte com salt (ex.: Argon2/bcrypt); nunca exibir ou exportar |
| **PostgreSQL** | `payments` | `card_token` | String (Token) | Confidencial | Dado financeiro / transacional | Tokenização via gateway; segregação de ambiente financeiro; RBAC |
| **MongoDB** | `medical_records` | `clinical_notes` | Texto / JSON | Restrito / Crítico | **Sim** (dado sensível de saúde — Art. 5º, II) | Acesso restrito por vínculo assistencial; MFA; criptografia; logs imutáveis |
| **MongoDB** | `medical_records` | `prescription_items` | Array / Objeto | Restrito / Crítico | **Sim** (dado sensível de saúde — Art. 5º, II) | Mesmo controle do prontuário; retenção conforme regra clínica/sanitária |
| **Data Warehouse** | `dw_analytics.fct_consultas` | `patient_pseudo_id` | String / UUID | *[Preencher: ex. Confidencial]* | *[Preencher: Dado pseudonimizado / atenção à reidentificação]* | *[Preencher: ex. Chave de pseudonimização separada; acesso restrito a analistas autorizados]* |
| **Data Warehouse** | `dw_analytics.fct_consultas` | `diagnosis_code` | String (CID) | *[Preencher: ex. Restrito / Crítico]* | *[Preencher: Sim — dado sensível de saúde quando vinculado a titular]* | *[Preencher: ex. Agregação mínima para evitar reidentificação; views controladas]* |
| **PostgreSQL / RH** | `hr_employees` | `biometric_template` | Binário / Hash | *[Preencher: ex. Restrito / Crítico]* | *[Preencher: Sim — dado biométrico sensível (Art. 5º, II)]* | *[Preencher: ex. Restrito a controle de acesso/RH; não replicar para ambientes de teste/BI]* |

---

## 3. Regras de Governança e Ciclo de Vida
* **Ambientes não produtivos (DEV / QA / Homologação):** *Preencher: ex. Proibido usar dados reais de pacientes ou dados sensíveis; utilizar dados anonimizados ou massa sintética*
* **Compartilhamento com BI e Analytics:** *Priorizar dados agregados ou anonimizados; quando houver pseudonimização ou dado sensível, aplicar controle de acesso e revisão de finalidade*
* **Retenção e Descarte:** *Respeitar prazos legais/regulatórios e o ROPA; executar descarte seguro ou anonimização ao fim do ciclo*
