# GraphRAG Chatbot – Quick Start

A Text2Cypher chatbot over the *War of the Five Kings* knowledge graph:

**question → LLM writes Cypher → Neo4j runs it → LLM answers from the result only**

Every answer ends with a sentence saying whether it comes from **explicit** (hand-written) relationships, **inferred** ones (created by the inference rules) or a **mix** of both. This label is decided by the code, from the `inferred` flag on each relationship, not by the LLM.

This page covers the chatbot only. The full project (ontology, validation, export) is described in the main `README.md`.

## 1. Put the graph in Neo4j

You need a Neo4j database (a free [Neo4j Aura](https://console.neo4j.io) instance works) that holds the graph **with the inferred relationships**. Pick one option.

**Option A – one file (simplest).** In Aura's Query tab, on an **empty** database, paste and run all of `export/full_export.cypher`. It contains the LPG (Part 1), the INSTANCE_OF links (Part 2) and the inference rules (Part 3), in order.

- Without the ontology loaded, the INSTANCE_OF part links nothing, and its check lists all 46 nodes as unlinked. That is expected and does not affect the chatbot, which ignores ontology links.
- Run it only once. It uses `CREATE`, so a second run duplicates every node. To start again: `MATCH (n) DETACH DELETE n`.

**Option B – full snapshot.** If `export/full_export_apoc.cypher` exists, run it on an empty database. It restores the complete knowledge graph, ontology included.

In every option, R1 (the subclass rule) needs the ontology and creates nothing without it. The chatbot answers the same either way.

Check: `MATCH ()-[r]->() WHERE r.inferred = true RETURN type(r), count(*)` should list ENEMY_OF 10, ALLIED_WITH 6, SIBLING_OF 6, BETRAYED 3 (plus INSTANCE_OF 8 with Option B).

## 2. Open the notebook in Google Colab

Open `chatbot/graphrag_chatbot.ipynb` in [Google Colab](https://colab.research.google.com) (File → Upload notebook).

## 3. Add your secrets

Click the 🔑 **Secrets** icon in Colab's left sidebar and add:

| Name | Value |
|---|---|
| `NEO4J_URI` | e.g. `neo4j+s://<id>.databases.neo4j.io` |
| `NEO4J_USER` | your Neo4j user (new Aura instances use the instance id, not `neo4j`) |
| `NEO4J_PASSWORD` | your Neo4j password |
| `GEMINI_API_KEY` *or* `OPENAI_API_KEY` *or* `ANTHROPIC_API_KEY` | the key for the LLM you choose |

Turn on **Notebook access** for each secret. Keys stay in your Google account and are never saved in the notebook file.

## 4. Choose the LLM and run

In the second code cell set `LLM_PROVIDER` to `'gemini'`, `'openai'`, `'anthropic'` or `'manual'`, then choose **Runtime → Run all**.

`'manual'` needs no API key: the notebook prints each prompt, you paste it into any chat (ChatGPT, Claude, Gemini), then paste the reply back and type `END` on its own line.

Model names are set in `MODELS` in the same cell; change them if your account offers different ones.

## What the notebook does

| Section | What happens |
|---|---|
| 1. LLM wrapper | One `call_llm()` function for all providers, plus manual mode |
| 2. Graph schema | Reads labels, relationship types and properties live from Neo4j (ontology nodes excluded) and adds semantic notes, e.g. "match symmetric relationships without direction" |
| 3. Text2Cypher | Prompt with schema, rules and 3 example queries; a regex rejects any write clause |
| 4. Run + provenance | Runs the query; if Neo4j returns an error, the error goes back to the LLM (up to 2 retries); the code labels the result explicit / inferred / mixed |
| 5. Grounded answer | A second LLM call writes the answer from the result only and ends with the provenance sentence |
| 6. Test suite | 15 questions of 6 types; saves `test_results.csv` and `test_results.md` |
| 7. Before / after | The Jaime Lannister enemies query on explicit edges only vs. the full graph |
| 8. Interactive mode | Ask your own questions; press Enter on an empty line to stop |

## Example questions

- *Which characters belong to House Lannister?* – explicit
- *Who betrayed Robb Stark, and how?* – inferred (rule R5)
- *Who were the enemies of Stannis Baratheon?* – inferred (rule R2)
- *Which houses were allied with House Lannister?* – mixed
- *How is Theon Greyjoy connected to Tywin Lannister?* – path-finding

## Troubleshooting

| Error | Fix |
|---|---|
| `AuthError` / unauthorized | Wrong user or password. On new Aura instances the user is the instance id. |
| `ServiceUnavailable` | The free Aura instance is paused. Click **Resume** in the Aura console and wait a minute. |
| `DatabaseNotFound … 'neo4j'` | Your instance's database is not named `neo4j`. Add `database='<instance id>'` to each `driver.session(...)` call in the notebook. |
| Secret returns `None` | **Notebook access** is off for that secret, or the name is misspelled (names are case-sensitive). |
| Answers say the graph has no data | The inference rules were not run, or the graph is empty. Repeat step 1. |
