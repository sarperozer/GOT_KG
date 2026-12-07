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

## How to run

**0. Neo4j.** Create a free [Neo4j Aura](https://console.neo4j.io) instance and note the URI, user and password. New Aura instances use the instance id as the user name and the database name.

**1. Build the LPG.** In Aura's Query tab, on an empty database, run **Part 1** of `export/full_export.cypher`.

**2. Load the ontology.**
```bash
pip install rdflib rdflib-neo4j neo4j
python ontology/build_ontology.py          # optional: rewrites got_ontology.ttl
python ontology/load_ontology_rdflib_neo4j.py
```
Set `NEO4J_URI`, `NEO4J_USER`, `NEO4J_PASSWORD` and, on new Aura instances, `NEO4J_DATABASE` first (PowerShell: `$env:NEO4J_URI = "..."`; macOS/Linux: `export NEO4J_URI="..."`).

**3. Link and infer.** Run **Parts 2 and 3** of `export/full_export.cypher`. Part 2's check must return 0 rows; Part 3 ends with a summary of the inferred edges.

**4. Validate.** Run `export/domain_range_check.cypher` (expected: 0 violations).

**5. Chatbot.** Open `chatbot/graphrag_chatbot.ipynb` in Google Colab, add your Neo4j credentials and an LLM key in Colab **Secrets**, choose `LLM_PROVIDER` and run all cells. See `chatbot/README.md`. For the chatbot alone, running all of `export/full_export.cypher` in one go is enough.

> No API keys or passwords are stored in this repository.
