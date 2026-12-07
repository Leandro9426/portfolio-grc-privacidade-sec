# Contexto Organizacional — FinSaúde Tecnologia S.A.

## 1. Visão Geral do Negócio
A **FinSaúde Tecnologia S.A.** é uma *health-fintech* brasileira de médio porte (180 colaboradores) que opera uma plataforma digital integrada de **telemedicina** e **pagamentos/parcelamento de procedimentos médicos** via aplicativo mobile e portal web.

## 2. Ecossistema Tecnológico e Infraestrutura
* **Arquitetura:** Microsserviços hospedados em nuvem pública (AWS - região `sa-east-1` São Paulo).
* **Banco de Dados:** PostgreSQL (transacional), MongoDB (logs de atendimento e anexos) e Data Warehouse para Business Intelligence.
* **Integrações Externas (Operadores):** Gateway de pagamentos, provedor de vídeo para teleconsulta, serviço de envio de SMS/e-mail transacional e plataforma de CRM/suporte.

## 3. Categorias de Titulares de Dados
1. **Pacientes (Clientes Finais):** Dados cadastrais, financeiros e **dados pessoais sensíveis referentes à saúde** (Art. 5º, II da LGPD).
2. **Profissionais de Saúde (Médicos Parceiros):** Dados cadastrais, registro profissional (CRM), dados bancários para repasse e logs de acesso.
3. **Colaboradores Internos:** Dados trabalhistas, biométricos (controle de acesso físico) e registros de auditoria de sistemas.

## 4. Desafios Regulatórios e de Risco Identificados
* Alto volume de **dados pessoais sensíveis** (prontuários, diagnósticos, prescrições) combinados com **dados financeiros** (cartão tokenizado, histórico de crédito).
* Necessidade de segregação rigorosa de acesso entre equipes de suporte, engenharia, produto e BI.
* Compartilhamento contínuo de dados via APIs com operadores terceiros.
