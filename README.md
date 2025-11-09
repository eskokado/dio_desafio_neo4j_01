# DIO — Desafio Neo4j (Streaming)

Este projeto contém o modelo de grafo e um script Cypher para criar constraints e popular um banco Neo4j com usuários, conteúdos (filmes e séries), gêneros e relacionamentos.

Arquivos principais:
- `docs/graph_model.md`: diagrama ASCII do modelo.
- `scripts/seed_graph.cypher`: script com constraints e carga de dados.
- `.env.example`: variáveis necessárias para conexão, sem valores reais.

Como executar (PowerShell / Windows):
1. Crie um arquivo `.env` local (não versionado) com as variáveis do `.env.example`.
2. Exporte as variáveis no terminal (PowerShell) ou configure no seu ambiente.
3. Rode:

```
cypher-shell -a $env:NEO4J_URI -u $env:NEO4J_USERNAME -p $env:NEO4J_PASSWORD -f scripts/seed_graph.cypher
```

Ou abra o Neo4j Browser e cole o conteúdo de `scripts/seed_graph.cypher` diretamente.

Cuidados e boas práticas:
- Não commitar `.env` nem segredos.
- Use databases distintos para `dev`, `test` e `prod`.
- Revise e ajuste nomes/IDs conforme integração com seu catálogo real.