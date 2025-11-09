// Seed de grafo para serviço de streaming
// Boas práticas: labels em singular (PascalCase), relações em UPPER_SNAKE_CASE, propriedades em camelCase.
// Execute este arquivo com cypher-shell ou Neo4j Browser.

////////////////////////////////////////////////////////////////////////
// 1) Constraints e índices (Neo4j 5+ syntax)
////////////////////////////////////////////////////////////////////////

// Usuário
CREATE CONSTRAINT user_id_unique IF NOT EXISTS FOR (u:User) REQUIRE u.userId IS UNIQUE;
CREATE CONSTRAINT user_email_unique IF NOT EXISTS FOR (u:User) REQUIRE u.email IS UNIQUE;
CREATE CONSTRAINT user_name_exists IF NOT EXISTS FOR (u:User) REQUIRE u.name IS NOT NULL;

// Conteúdo (filme/série)
CREATE CONSTRAINT content_id_unique IF NOT EXISTS FOR (c:Content) REQUIRE c.contentId IS UNIQUE;
CREATE CONSTRAINT content_title_exists IF NOT EXISTS FOR (c:Content) REQUIRE c.title IS NOT NULL;

// Gênero
CREATE CONSTRAINT genre_name_unique IF NOT EXISTS FOR (g:Genre) REQUIRE g.name IS UNIQUE;

// Pessoas (atores/diretores)
CREATE CONSTRAINT actor_id_unique IF NOT EXISTS FOR (a:Actor) REQUIRE a.actorId IS UNIQUE;
CREATE CONSTRAINT director_id_unique IF NOT EXISTS FOR (d:Director) REQUIRE d.directorId IS UNIQUE;

////////////////////////////////////////////////////////////////////////
// 2) Nós base
////////////////////////////////////////////////////////////////////////

// Gêneros
UNWIND [
  'Action','Adventure','Drama','Comedy','Sci-Fi','Thriller','Romance','Fantasy'
] AS genreName
MERGE (:Genre {name: genreName});

// Atores (subtipo de Person)
UNWIND [
  {actorId:'a1', name:'Alex Rivera',    bornYear:1982},
  {actorId:'a2', name:'Nina Costa',     bornYear:1988},
  {actorId:'a3', name:'Bruno Alves',    bornYear:1985},
  {actorId:'a4', name:'Maya Kim',       bornYear:1990},
  {actorId:'a5', name:'Omar Haddad',    bornYear:1979},
  {actorId:'a6', name:'Sofia Duarte',   bornYear:1992},
  {actorId:'a7', name:'Liam Chen',      bornYear:1984},
  {actorId:'a8', name:'Priya Nair',     bornYear:1987},
  {actorId:'a9', name:'Diego Martins',  bornYear:1983},
  {actorId:'a10',name:'Elena Petrova',  bornYear:1986},
  {actorId:'a11',name:'Marcus Silva',   bornYear:1978},
  {actorId:'a12',name:'Hana Ito',       bornYear:1991}
] AS actor
MERGE (p:Person:Actor {actorId: actor.actorId})
SET   p.name = actor.name,
      p.bornYear = actor.bornYear;

// Diretores (subtipo de Person)
UNWIND [
  {directorId:'d1', name:'Jordan Lee',    bornYear:1975},
  {directorId:'d2', name:'Camila Rocha',  bornYear:1980},
  {directorId:'d3', name:'Victor Park',   bornYear:1976},
  {directorId:'d4', name:'Helena Torres', bornYear:1972},
  {directorId:'d5', name:'Rafael Yamamoto',bornYear:1969},
  {directorId:'d6', name:'Ingrid Muller', bornYear:1977}
] AS director
MERGE (p:Person:Director {directorId: director.directorId})
SET   p.name = director.name,
      p.bornYear = director.bornYear;

// Usuários
UNWIND [
  {userId:'u1',  name:'Carla Souza',     email:'carla.souza@example.com'},
  {userId:'u2',  name:'Pedro Lima',      email:'pedro.lima@example.com'},
  {userId:'u3',  name:'Ana Duarte',      email:'ana.duarte@example.com'},
  {userId:'u4',  name:'Lucas Mendes',    email:'lucas.mendes@example.com'},
  {userId:'u5',  name:'Maria Carvalho',  email:'maria.carvalho@example.com'},
  {userId:'u6',  name:'Joao Pereira',    email:'joao.pereira@example.com'},
  {userId:'u7',  name:'Beatriz Santos',  email:'beatriz.santos@example.com'},
  {userId:'u8',  name:'Ricardo Alves',   email:'ricardo.alves@example.com'},
  {userId:'u9',  name:'Gabriela Freitas',email:'gabriela.freitas@example.com'},
  {userId:'u10', name:'Thiago Costa',    email:'thiago.costa@example.com'}
] AS user
MERGE (u:User {userId: user.userId})
SET   u.name = user.name,
      u.email = user.email,
      u.createdAt = datetime();

////////////////////////////////////////////////////////////////////////
// 3) Conteúdos: Filmes e Séries (todos com label :Content)
////////////////////////////////////////////////////////////////////////

// Filmes (≥6)
UNWIND [
  {contentId:'m1', title:'Eclipse Noir',     releasedYear:2021, durationMinutes:128},
  {contentId:'m2', title:'Quantum Drift',    releasedYear:2020, durationMinutes:115},
  {contentId:'m3', title:'Paper Hearts',     releasedYear:2019, durationMinutes:102},
  {contentId:'m4', title:'Neon Streets',     releasedYear:2022, durationMinutes:110},
  {contentId:'m5', title:'Silent Horizon',   releasedYear:2018, durationMinutes:124},
  {contentId:'m6', title:'Laughing Matter',  releasedYear:2023, durationMinutes:99}
] AS movie
MERGE (m:Content:Movie {contentId: movie.contentId})
SET   m.title = movie.title,
      m.releasedYear = movie.releasedYear,
      m.durationMinutes = movie.durationMinutes;

// Séries (≥4)
UNWIND [
  {contentId:'s1', title:'Iron Realm',     releasedYear:2022, seasons:2, episodes:16, episodeAvgMinutes:55},
  {contentId:'s2', title:'City of Echoes', releasedYear:2020, seasons:3, episodes:24, episodeAvgMinutes:50},
  {contentId:'s3', title:'Byte Hunters',   releasedYear:2021, seasons:1, episodes:10, episodeAvgMinutes:48},
  {contentId:'s4', title:'Chef\'s Quest',  releasedYear:2019, seasons:2, episodes:20, episodeAvgMinutes:45}
] AS series
MERGE (s:Content:Series {contentId: series.contentId})
SET   s.title = series.title,
      s.releasedYear = series.releasedYear,
      s.seasons = series.seasons,
      s.episodes = series.episodes,
      s.episodeAvgMinutes = series.episodeAvgMinutes;

////////////////////////////////////////////////////////////////////////
// 4) Relacionamentos: IN_GENRE, DIRECTED, ACTED_IN
////////////////////////////////////////////////////////////////////////

// Conteúdo -> Gênero
UNWIND [
  {contentId:'m1', genres:['Thriller']},
  {contentId:'m2', genres:['Sci-Fi','Action']},
  {contentId:'m3', genres:['Drama','Romance']},
  {contentId:'m4', genres:['Action','Thriller']},
  {contentId:'m5', genres:['Drama']},
  {contentId:'m6', genres:['Comedy']},
  {contentId:'s1', genres:['Fantasy','Adventure']},
  {contentId:'s2', genres:['Drama','Thriller']},
  {contentId:'s3', genres:['Sci-Fi','Adventure']},
  {contentId:'s4', genres:['Comedy']}
] AS row
MATCH (c:Content {contentId: row.contentId})
FOREACH (gName IN row.genres |
  MERGE (g:Genre {name: gName})
  MERGE (c)-[:IN_GENRE]->(g)
);

// Diretor -> Conteúdo
UNWIND [
  {contentId:'m1', directorId:'d1'},
  {contentId:'m2', directorId:'d2'},
  {contentId:'m3', directorId:'d3'},
  {contentId:'m4', directorId:'d2'},
  {contentId:'m5', directorId:'d4'},
  {contentId:'m6', directorId:'d6'},
  {contentId:'s1', directorId:'d5'},
  {contentId:'s2', directorId:'d4'},
  {contentId:'s3', directorId:'d3'},
  {contentId:'s4', directorId:'d1'}
] AS rel
MATCH (d:Director {directorId: rel.directorId})
MATCH (c:Content {contentId: rel.contentId})
MERGE (d)-[:DIRECTED]->(c);

// Ator -> Conteúdo
UNWIND [
  {contentId:'m1', actorIds:['a1','a2','a3']},
  {contentId:'m2', actorIds:['a4','a5','a6']},
  {contentId:'m3', actorIds:['a2','a7','a8']},
  {contentId:'m4', actorIds:['a1','a6','a9']},
  {contentId:'m5', actorIds:['a10','a11']},
  {contentId:'m6', actorIds:['a3','a12']},
  {contentId:'s1', actorIds:['a4','a8','a9']},
  {contentId:'s2', actorIds:['a2','a10','a11']},
  {contentId:'s3', actorIds:['a5','a7','a12']},
  {contentId:'s4', actorIds:['a6','a3']}
] AS cast
MATCH (c:Content {contentId: cast.contentId})
UNWIND cast.actorIds AS aid
MATCH (a:Actor {actorId: aid})
MERGE (a)-[:ACTED_IN]->(c);

////////////////////////////////////////////////////////////////////////
// 5) WATCHED com rating
////////////////////////////////////////////////////////////////////////

UNWIND [
  {userId:'u1',  watched:[{contentId:'m1',rating:5},{contentId:'m2',rating:4},{contentId:'s1',rating:5}]},
  {userId:'u2',  watched:[{contentId:'m3',rating:4},{contentId:'m4',rating:5},{contentId:'s2',rating:3}]},
  {userId:'u3',  watched:[{contentId:'m5',rating:5},{contentId:'s3',rating:4},{contentId:'m2',rating:3}]},
  {userId:'u4',  watched:[{contentId:'m6',rating:3},{contentId:'s4',rating:4},{contentId:'m1',rating:4}]},
  {userId:'u5',  watched:[{contentId:'s2',rating:5},{contentId:'m3',rating:4},{contentId:'m5',rating:4}]},
  {userId:'u6',  watched:[{contentId:'m4',rating:3},{contentId:'s1',rating:4},{contentId:'m6',rating:5}]},
  {userId:'u7',  watched:[{contentId:'s3',rating:5},{contentId:'m2',rating:4},{contentId:'m5',rating:3}]},
  {userId:'u8',  watched:[{contentId:'m1',rating:5},{contentId:'s4',rating:4},{contentId:'m4',rating:5}]},
  {userId:'u9',  watched:[{contentId:'m3',rating:3},{contentId:'m6',rating:4},{contentId:'s2',rating:4}]},
  {userId:'u10', watched:[{contentId:'s1',rating:5},{contentId:'s3',rating:4},{contentId:'m2',rating:5}]}
] AS row
MATCH (u:User {userId: row.userId})
UNWIND row.watched AS w
MATCH (c:Content {contentId: w.contentId})
MERGE (u)-[r:WATCHED]->(c)
SET r.rating = w.rating,
    r.watchedAt = date('2025-01-01'),
    r.progressPercent = 100;

////////////////////////////////////////////////////////////////////////
// Fim do seed
////////////////////////////////////////////////////////////////////////