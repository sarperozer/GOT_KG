"""
Builds the small RDFS ontology for the War of the Five Kings graph with rdflib
and writes it to got_ontology.ttl.

Class and property local names are IDENTICAL to the Neo4j labels and
relationship types (Character, King, MEMBER_OF, FOUGHT_IN, ...) so that the
ontology nodes can be matched to the graph by name.

Usage:  pip install rdflib  &&  python build_ontology.py
"""
from rdflib import Graph, Namespace, Literal, RDF, RDFS

GOT = Namespace("http://inf528.example.org/got#")

g = Graph()
g.bind("got", GOT)
g.bind("rdfs", RDFS)

# ----------------------------- Classes ---------------------------------
classes = {
    "Character": "A person who takes part in the War of the Five Kings.",
    "King":      "A character who claimed a crown during the war.",
    "House":     "A noble house of Westeros.",
    "Location":  "A castle, city, river, forest or other place in Westeros.",
    "Event":     "Something that happened during (or triggered) the war.",
    "Battle":    "An armed engagement between opposing sides.",
}
for name, comment in classes.items():
    g.add((GOT[name], RDF.type, RDFS.Class))
    g.add((GOT[name], RDFS.label, Literal(name)))
    g.add((GOT[name], RDFS.comment, Literal(comment, lang="en")))

# ----------------------------- Subclasses ------------------------------
g.add((GOT.King, RDFS.subClassOf, GOT.Character))
g.add((GOT.Battle, RDFS.subClassOf, GOT.Event))

# ------------------- Properties with domain and range ------------------
# (property, domain, range, comment)
properties = [
    ("MEMBER_OF",     "Character", "House",     "Character belongs to a noble house."),
    ("PARENT_OF",     "Character", "Character", "Parent -> child."),
    ("MARRIED_TO",    "Character", "Character", "Marriage (symmetric in meaning)."),
    ("SEATED_AT",     "House",     "Location",  "Ancestral seat of a house."),
    ("RULES_FROM",    "King",      "Location",  "Seat of power of a claimed king."),
    ("SWORN_TO",      "House",     "House",     "Vassal house -> liege house."),
    ("ALLIED_WITH",   "House",     "House",     "Alliance between houses (symmetric in meaning)."),
    ("SERVES",        "Character", "King",      "Character serves a king."),
    ("FOUGHT_IN",     "Character", "Battle",    "Character fought in a battle (edge property 'side')."),
    ("TOOK_PLACE_AT", "Event",     "Location",  "Where an event happened."),
    ("PART_OF",       "Event",     "Event",     "Sub-event of a larger event."),
    ("TRIGGERED",     "Event",     "Event",     "Event caused another event."),
    ("KILLED",        "Character", "Character", "Character killed (or had killed) another."),
    ("ORCHESTRATED",  "Character", "Event",     "Character planned / ordered an event."),
    ("VICTIM_OF",     "Character", "Event",     "Character died / suffered in an event."),
    ("CAPTURED",      "Character", "Character", "Character took another prisoner."),
    ("SEIZED",        "Character", "Location",  "Character took control of a place."),
    # relationships created by the inference rules
    ("ENEMY_OF",      "Character", "Character", "INFERRED: opposing sides of the same battle."),
    ("SIBLING_OF",    "Character", "Character", "INFERRED: characters with a common parent."),
    ("BETRAYED",      "Character", "King",
     "INFERRED (rule R5): a SERVES k and (a ORCHESTRATED an event k was VICTIM_OF, "
     "or a KILLED k, or a SEIZED the location k RULES_FROM)."),
]
for name, dom, rng, comment in properties:
    p = GOT[name]
    g.add((p, RDF.type, RDF.Property))
    g.add((p, RDFS.label, Literal(name)))
    g.add((p, RDFS.comment, Literal(comment, lang="en")))
    g.add((p, RDFS.domain, GOT[dom]))
    g.add((p, RDFS.range, GOT[rng]))

if __name__ == "__main__":
    import os
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "got_ontology.ttl")
    g.serialize(out, format="turtle")
    print(f"Wrote got_ontology.ttl with {len(g)} triples "
          f"({len(classes)} classes, {len(properties)} properties).")
