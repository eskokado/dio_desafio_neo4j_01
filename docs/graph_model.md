# Modelo de Grafo — Serviço de Streaming

Este diagrama textual descreve o modelo proposto, com boas práticas de nomenclatura em Neo4j:

```
(:User)
   -[:WATCHED {rating, watchedAt, progressPercent}]-> (:Content:Movie | :Content:Series)
                                                    \-[:IN_GENRE]-> (:Genre)

(:Person:Actor)   -[:ACTED_IN]-> (:Content)
(:Person:Director)-[:DIRECTED]-> (:Content)
```

Principais decisões de modelagem:
- Labels em singular e PascalCase: `User`, `Content`, `Movie`, `Series`, `Genre`, `Person`, `Actor`, `Director`.
- Especialização de conteúdo por múltiplos labels: todo conteúdo possui `:Content` e é refinado com `:Movie` ou `:Series`.
- Relacionamentos em UPPER_SNAKE_CASE: `WATCHED`, `ACTED_IN`, `DIRECTED`, `IN_GENRE`.
- Propriedades em camelCase com IDs externos claros: `userId`, `contentId`, `actorId`, `directorId`.
- `WATCHED` carrega metadados essenciais para recomendação: `rating` (1–5), `watchedAt` (Date) e `progressPercent` (0–100).

Atributos principais por nó:
- User: `userId`, `name`, `email`, `createdAt`.
- Content (complementado por Movie ou Series): `contentId`, `title`, `releasedYear` e métricas específicas (ex.: `durationMinutes` para Movie; `seasons`, `episodes`, `episodeAvgMinutes` para Series).
- Genre: `name`.
- Actor/Director (subtipos de Person): `actorId`/`directorId`, `name`, `bornYear`.

Consultas comuns facilitadas pelo modelo:
- Buscar conteúdos por gênero: `(c:Content)-[:IN_GENRE]->(g:Genre {name: 'Sci-Fi'})`.
- Recomendações similares por atores/diretores compartilhados.
- Agregar avaliações via `WATCHED.rating`.