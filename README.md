# Game of Thrones – The War of the Five Kings: Knowledge Graph + GraphRAG Chatbot

INF 528 – Advanced Topics in Computer Engineering, Assignment 4 (Topic 6).

**LPG + ontology + inference = knowledge graph**, then a Text2Cypher GraphRAG chatbot on top of it.

| | |
|---|---|
| Nodes | 46 (8 House, 12 Location, 18 Character incl. 5 King, 8 Event incl. 3 Battle) |
| Explicit relationships | 104 (17 types), written by hand |
| Ontology | RDFS: 6 classes, 2 `rdfs:subClassOf`, 20 properties with `rdfs:domain` / `rdfs:range` |
| Inferred relationships | 33, marked `inferred: true` (rules R1–R5), e.g. opposite sides of a battle → `ENEMY_OF`, a servant acting against his king → `BETRAYED` |

## Repository

```
export/
  full_export.cypher        # all CREATE statements: Part 1 LPG, Part 2 INSTANCE_OF, Part 3 inference rules
  domain_range_check.cypher # validates every relationship against rdfs:domain / rdfs:range
  export_graph.py           # optional: writes full_export_apoc.cypher, a snapshot of the final graph
ontology/
  build_ontology.py         # builds the RDFS ontology with rdflib
  got_ontology.ttl          # the ontology (Turtle)
  load_ontology_rdflib_neo4j.py  # loads the .ttl into Neo4j with rdflib-neo4j
chatbot/
  graphrag_chatbot.ipynb    # Colab notebook: question → LLM → Cypher → Neo4j → LLM
  README.md                 # quick start for the chatbot only
```

# GraphRAG Chatbot – Quick Start
 
Question → LLM writes Cypher → Neo4j → LLM answers from the result, saying whether the answer comes from explicit or inferred relationships.
 
1. **Create a free [Neo4j Aura](https://console.neo4j.io) instance.** Note the URI, user and password (new instances use the instance id as the user name).
2. **Run all of `export/full_export.cypher` once, on an empty database** (Aura's Query tab). That covers Parts 1 and 3; Part 2 just does nothing without the ontology, which is harmless.
3. **Open `graphrag_chatbot.ipynb` in Google Colab, add the secrets, and run it.** In the 🔑 Secrets panel add `NEO4J_URI`, `NEO4J_USER`, `NEO4J_PASSWORD` and `GEMINI_API_KEY` (or `OPENAI_API_KEY` / `ANTHROPIC_API_KEY`), turn on **Notebook access**, set `LLM_PROVIDER`, then **Runtime → Run all**. `LLM_PROVIDER = 'manual'` works without an API key.
 
Results of our test run: `test_results.md`.

> No API keys or passwords are stored in this repository.
