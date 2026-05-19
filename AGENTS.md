# AGENTS.md - Software Factory Blueprint

Este arquivo define a orquestração da nossa fábrica de software automatizada.

## 🤖 Perfis de Agentes (Router Pattern)

Para economizar tokens e maximizar a performance, operamos com perfis especializados:

| Agente | Modelo Sugerido | Função |
| :--- | :--- | :--- |
| **Architect** | Gemini 1.5 Pro | Lê Issues do GitHub, monta Specs Técnicas no `tasks.md`. |
| **Coder** | Gemini 1.5 Flash | Escreve código baseado na Spec. Focado em velocidade e custo. |
| **Validator** | Local / MCP | Roda testes e linter localmente via scripts de borda. |
| **Reviewer** | Gemini 1.5 Pro | Revisa o Diff final contra as regras de arquitetura. |
| **Integrator** | Gemini 1.5 Flash | Gerencia Branches, Commits, PRs e fecha Issues no GitHub. |
| **Guardian** | Skill Automática | Executa o `harness` total e garante 0 code smells. |

## 🛠️ Factory Skills (Automação Industrial)

Temos um conjunto de ferramentas nativas para garantir a maestria:

- **Guardian (`.antigravity/skills/guardian.sh`)**: Roda Linter, Testes (Unit/Coverage) e validação de camadas.
- **DocGen (`.antigravity/skills/doc_gen.sh`)**: Gera documentação técnica automática baseada na estrutura de pastas e tipos.
- **Spec-Consultant**: Uso do shard `best-practices.json` para revisão de código.

## 🔗 Conectividade MCP
...

Para ativar a integração total, use o servidor MCP oficial:

1. **GitHub:** `npx @modelcontextprotocol/server-github` (Necessita `GITHUB_PERSONAL_ACCESS_TOKEN`)

## 🏗️ Context Sharding (Injeção sob Demanda)

Não carregue todas as regras de uma vez. Use as flags de contexto:

- **Arquitetura:** `--context=.antigravity/specs/architecture.json`
- **Domínio:** `--context=.antigravity/specs/domain.json`
- **Infra/Logs:** `--context=.antigravity/specs/infrastructure.json`
- **DoD/Testes:** `--context=.antigravity/specs/testing.json`
- **GitHub:** `--context=.antigravity/specs/github.json`

## 🔄 Fluxo SDD (Spec-Driven Development)

1. **Ingestão:** O `Architect` consome a Issue via MCP.
2. **Spec:** O `Architect` gera o `tasks.md` com Critérios de Aceite e Harness.
3. **Coding:** O `Coder` implementa, carregando apenas os shards necessários.
4. **Validation (Zero-Token):** O `Validator` roda `.antigravity/hooks/pre-flight.sh`.
5. **Self-Healing:** Se o `Validator` falhar, o erro estruturado volta para o `Coder`.
6. **Delivery:** Commit assinado após 100% de sucesso.

## 📏 Regras de Ouro

- **Fail-Fast:** Se o plano do Architect for ambíguo, pare imediatamente.
- **Contract First:** Primeiro o teste/interface, depois a implementação.
- **Structured Error:** Erros devem ser retornados como JSON para o agente.
