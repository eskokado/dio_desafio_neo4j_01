# Diagrama em Mermaid — Nós, Relacionamentos e Propriedades

Este arquivo contém dois diagramas em Mermaid: um de classes (para propriedades dos nós) e um de fluxo (para visualizar as relações).

```mermaid
classDiagram
    class User {
      +string userId
      +string name
      +string email
      +datetime createdAt
    }

    class Content {
      +string contentId
      +string title
      +int releasedYear
    }

    class Movie {
      +int durationMinutes
    }
    class Series {
      +int seasons
      +int episodes
      +int episodeAvgMinutes
    }

    class Genre {
      +string name
    }

    class Person {
      +string name
      +int bornYear
    }
    class Actor {
      +string actorId
    }
    class Director {
      +string directorId
    }

    %% Herança / especialização
    Content <|-- Movie
    Content <|-- Series
    Person <|-- Actor
    Person <|-- Director

    %% Relações principais (rótulos à direita)
    User --> Content : WATCHED [rating, watchedAt, progressPercent]
    Actor --> Content : ACTED_IN
    Director --> Content : DIRECTED
    Content --> Genre : IN_GENRE
```

```mermaid
flowchart LR
    U[User\nuserId, name, email, createdAt]
    C[Content\ncontentId, title, releasedYear]
    M[Movie\ndurationMinutes]
    S[Series\nseasons, episodes, episodeAvgMinutes]
    G[Genre\nname]
    A[Actor\nactorId, name, bornYear]
    D[Director\ndirectorId, name, bornYear]

    %% especialização por múltiplos labels
    C --- M
    C --- S

    %% relacionamentos
    U ==> |WATCHED\n(rating, watchedAt, progressPercent)| C
    A ==> |ACTED_IN| C
    D ==> |DIRECTED| C
    C ==> |IN_GENRE| G
```

Notas:
- O diagrama representa Content como nó base, especializado por Movie e Series.
- WATCHED carrega metadados essenciais para recomendações.
- Actor e Director são subtipos de Person, preservando propriedades comuns (name, bornYear).