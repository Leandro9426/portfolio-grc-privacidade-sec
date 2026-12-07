# Fluxo de Atendimento aos Direitos dos Titulares (DSAR)

* **Organização:** FinSaúde Tecnologia S.A.
* **Base Legal / Normativa:** Lei Geral de Proteção de Dados (LGPD — Lei nº 13.709/2018, especialmente Arts. 17 a 20) e diretrizes da ANPD.

---

## 1. Direitos Cobertos pelo Fluxo
* Confirmação da existência de tratamento e acesso aos dados.
* Correção de dados incompletos, inexatos ou desatualizados.
* Anonimização, bloqueio ou eliminação de dados desnecessários, excessivos ou tratados em desconformidade.
* Portabilidade de dados a outro fornecedor de serviço ou produto, observados segredos comercial e industrial.
* Eliminação dos dados pessoais tratados com consentimento (exceto nas hipóteses do Art. 16 da LGPD).
* Informação sobre entidades públicas e privadas com as quais o controlador realizou uso compartilhado de dados.
* Informação sobre a possibilidade de não fornecer consentimento e sobre as consequências da negativa.
* Revogação do consentimento.

---

## 2. Etapas do Fluxo Operacional

```mermaid
flowchart TD
    A[Titular envia solicitação via canal oficial] --> B[Registro do ticket e geração de protocolo]
    B --> C[Verificação de identidade e legitimidade]
    C --> D{Solicitação válida e completa?}
    D -- Não --> E[Solicitar complementação ao titular]
    E --> C
    D -- Sim --> F[Triagem: Privacidade / Jurídico + TI / Dados / Áreas envolvidas]
    F --> G[Análise de exceções legais: retenção obrigatória, prontuário, segurança]
    G --> H[Execução da ação nos sistemas e operadores]
    H --> I[Validação da execução e registro de evidência/auditoria]
    I --> J[Resposta clara ao titular e encerramento do protocolo]
