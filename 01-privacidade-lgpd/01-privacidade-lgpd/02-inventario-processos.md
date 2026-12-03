# Inventário de Processos de Negócio (Escopo Inicial LGPD)

| ID | Área / Departamento | Nome do Processo | Sistema / Base Principal | Titulares Envolvidos | Tratamento de Dado Sensível? |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **PROC-01** | Produto / Onboarding | Cadastro e autenticação de pacientes no app | App Mobile / PostgreSQL (`users`) | Pacientes | Não (apenas cadastral e credenciais) |
| **PROC-02** | Operações Clínicas | Realização de teleconsulta e registro de prontuário eletrônico | Portal Médico / PostgreSQL + MongoDB | Pacientes e Médicos | **Sim** (saúde, sintomas, diagnóstico, prescrição) |
| **PROC-03** | Financeiro / Billing | Processamento de pagamento e análise de parcelamento | API Pagamentos / Gateway Externo | Pacientes | Não (dados financeiros e score de crédito) |
| **PROC-04** | Dados & BI | Extração de indicadores clínicos e financeiros para dashboards | Data Warehouse / Power BI | Pacientes e Médicos | **Sim** (se não houver anonimização prévia) |
| **PROC-05** | Suporte / CX | Atendimento de reclamações e reclamações via CRM | Plataforma de CRM / Base de Tickets | Pacientes e Médicos | **Sim** (caso haja relato de saúde ou queixa clínica no atendimento) |
| **PROC-06** | Marketing / Growth | Envio de campanhas e lembretes de retorno médico | Plataforma de CRM / Automação de E-mail | Pacientes | **Não** (foco em dados de contacto e engajamento) |
| **PROC-07** | Recursos Humanos | Admissão e folha de pagamento de colaboradores | Sistema de RH / Folha / Controle de Acesso | Colaboradores | **Sim** (se houver biometria de acesso ou dados de saúde ocupacional/atestados) |
| **PROC-08** | Segurança / TI | Monitoramento de logs de acesso e prevenção a fraudes | SIEM / Registos de Aplicação e Nuvem | Pacientes, Médicos e Colaboradores | **Não** (foco em eventos técnicos, IP, identificadores e acessos) |
