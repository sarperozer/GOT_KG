"""
Exports the whole knowledge graph (LPG + ontology + INSTANCE_OF + inferred edges)
as plain CREATE statements to full_export_apoc.cypher, next to this script.
Run after the full build (export/full_export.cypher + the ontology loader).

Usage (PowerShell):
    $env:NEO4J_URI = "neo4j+s://<id>.databases.neo4j.io"
    $env:NEO4J_USER = "<user>"
    $env:NEO4J_PASSWORD = "<password>"
    $env:NEO4J_DATABASE = "<database>"   # on new Aura instances: the instance id
    python export/export_graph.py
"""
import os
from neo4j import GraphDatabase

driver = GraphDatabase.driver(os.environ["NEO4J_URI"],
                              auth=(os.environ.get("NEO4J_USER", "neo4j"), os.environ["NEO4J_PASSWORD"]))
query = ("CALL apoc.export.cypher.all(null, {stream:true, format:'plain', "
         "useOptimizations:{type:'NONE'}}) "
         "YIELD cypherStatements RETURN cypherStatements")
with driver.session(database=os.environ.get("NEO4J_DATABASE", "neo4j")) as s:
    parts = [r["cypherStatements"] for r in s.run(query)]
driver.close()

out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "full_export_apoc.cypher")
with open(out, "w", encoding="utf-8") as f:
    f.write("\n".join(parts))
print("Saved", out)
