# Inventário de Processos de Negócio (Escopo Inicial LGPD)

| ID | Área / Departamento | Nome do Processo | Sistema / Base Principal | Titulares Envolvidos | Tratamento de Dado Sensível? |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **PROC-01** | Produto / Onboarding | Cadastro e autenticação de pacientes no app | App Mobile / PostgreSQL (`users`) | Pacientes | Não (apenas cadastral e credenciais) |
| **PROC-02** | Operações Clínicas | Realização de teleconsulta e registro de prontuário eletrônico | Portal Médico / PostgreSQL + MongoDB | Pacientes e Médicos | **Sim** (saúde, sintomas, diagnóstico, prescrição) |
| **PROC-03** | Financeiro / Billing | Processamento de pagamento e análise de parcelamento | API Pagamentos / Gateway Externo | Pacientes | Não (dados financeiros e score de crédito) |
| **PROC-04** | Dados & BI | Extração de indicadores clínicos e financeiros para dashboards | Data Warehouse / Power BI | Pacientes e Médicos | **Sim** (se não houver anonimização prévia) |
| **PROC-05** | Suporte / CX | *[Preencher: ex. Atendimento de solicitações e reclamações via CRM]* | *[Sistema]* | *[Titulares]* | *[Sim/Não]* |
| **PROC-06** | Marketing / Growth | *[Preencher: ex. Envio de campanhas e lembretes de retorno médico]* | *[Sistema]* | *[Titulares]* | *[Sim/Não]* |
| **PROC-07** | Recursos Humanos | *[Preencher: ex. Admissão e folha de pagamento de colaboradores]* | *[Sistema]* | *[Titulares]* | *[Sim/Não]* |
| **PROC-08** | Segurança / TI | *[Preencher: ex. Monitoramento de logs de acesso e prevenção a fraudes]* | *[Sistema]* | *[Titulares]* | *[Sim/Não]* |
