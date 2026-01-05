desafio_final.cypher

// 1. Criar Usuários (Azul)
CREATE (:Usuario {nome: 'Rodrigo Melo'}), (:Usuario {nome: 'Juliana Ferraz'}), 
       (:Usuario {nome: 'Thiago Alves'}), (:Usuario {nome: 'João Silva'}), 
       (:Usuario {nome: 'Ana Costa'}), (:Usuario {nome: 'Beatriz Souza'}), 
       (:Usuario {nome: 'Maria Oliveira'}), (:Usuario {nome: 'Lucas Lima'}), 
       (:Usuario {nome: 'Pedro Santos'}), (:Usuario {nome: 'Camila Rocha'});

// 2. Criar Filmes (Verde) e Séries (Vermelho)
CREATE (:Filme {titulo: 'Matrix'}), (:Filme {titulo: 'Cidade de Deus'}), 
       (:Filme {titulo: 'O Auto da Compadecida'}), (:Filme {titulo: 'Interestelar'}), 
       (:Filme {titulo: 'Inception'}), (:Serie {titulo: 'Breaking Bad'}), 
       (:Serie {titulo: 'Stranger Things'}), (:Serie {titulo: 'The Crown'}), 
       (:Serie {titulo: 'Dark'}), (:Serie {titulo: 'O Urso'});

// 3. Criar Gêneros (Rosa)
CREATE (:Genero {nome: 'Ficção Científica'}), (:Genero {nome: 'Drama'}), 
       (:Genero {nome: 'Ação'}), (:Genero {nome: 'Comédia'});

// 4. Criar Atores (Amarelo) e Diretores (Roxo)
CREATE (:Ator {nome: 'Keanu Reeves'}), (:Ator {nome: 'Louis Hofmann'}), 
       (:Ator {nome: 'Claire Foy'}), (:Ator {nome: 'Wagner Moura'}),
       (:Diretor {nome: 'Christopher Nolan'}), (:Diretor {nome: 'Lana Wachowski'}),
       (:Diretor {nome: 'Baran bo Odar'}), (:Diretor {nome: 'Vince Gilligan'});

// 5. Relacionamentos Exemplares (Baseados na sua imagem)
MATCH (u:Usuario {nome: 'João Silva'}), (s:Serie {titulo: 'Dark'}) 
CREATE (u)-[:ASSISTIU {nota: 5}]->(s);

MATCH (a:Ator {nome: 'Louis Hofmann'}), (s:Serie {titulo: 'Dark'}) 
CREATE (a)-[:ATUOU_EM]->(s);

MATCH (d:Diretor {nome: 'Baran bo Odar'}), (s:Serie {titulo: 'Dark'}) 
CREATE (d)-[:DIRIGIU]->(s);

MATCH (s:Serie {titulo: 'Dark'}), (g:Genero {nome: 'Ficção Científica'}) 
CREATE (s)-[:PERTENCE_AO_GENERO]->(g);