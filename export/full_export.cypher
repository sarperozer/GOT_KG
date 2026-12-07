// Full build script: LPG + INSTANCE_OF + inference
// Run on an EMPTY database, once (it uses CREATE).
// Full knowledge graph: run part 1, then ontology/load_ontology_rdflib_neo4j.py,
// then parts 2 and 3. For the chatbot only, the whole file can run in one go.

// ===================== Part 1: LPG (CREATE statements) =====================
// =====================================================================
// INF 528 – Assignment 4  |  Topic 6: Game of Thrones – The War of the Five Kings
// Step 1: Labeled Property Graph (LPG)  –  hand-written CREATE statements
// Source text: "War of the Five Kings" (A Wiki of Ice and Fire / Game of Thrones Wiki)
// Canon: HBO TV series (seasons 1–4). Years are in AC (After Conquest).
// NOTE: No classes / ontology here. This is ONLY an LPG.
// Run once on an EMPTY database:   MATCH (n) DETACH DELETE n;
// =====================================================================

CREATE
// ---------------------------- Houses (8) ------------------------------
  (stark:House     {name:'House Stark',     words:'Winter Is Coming',     sigil:'Direwolf',     region:'The North'}),
  (lannister:House {name:'House Lannister', words:'Hear Me Roar!',        sigil:'Lion',         region:'The Westerlands'}),
  (baratheon:House {name:'House Baratheon', words:'Ours Is the Fury',     sigil:'Crowned stag', region:'The Stormlands'}),
  (greyjoy:House   {name:'House Greyjoy',   words:'We Do Not Sow',        sigil:'Kraken',       region:'The Iron Islands'}),
  (tyrell:House    {name:'House Tyrell',    words:'Growing Strong',       sigil:'Rose',         region:'The Reach'}),
  (tully:House     {name:'House Tully',     words:'Family, Duty, Honor',  sigil:'Trout',        region:'The Riverlands'}),
  (frey:House      {name:'House Frey',                                    sigil:'Two towers',   region:'The Riverlands'}),
  (bolton:House    {name:'House Bolton',    words:'Our Blades Are Sharp', sigil:'Flayed man',   region:'The North'}),

// ---------------------------- Locations (12) --------------------------
  (winterfell:Location     {name:'Winterfell',                type:'Castle',        region:'The North'}),
  (casterlyRock:Location   {name:'Casterly Rock',             type:'Castle',        region:'The Westerlands'}),
  (kingsLanding:Location   {name:"King's Landing",            type:'City',          region:'The Crownlands'}),
  (dragonstone:Location    {name:'Dragonstone',               type:'Island castle', region:'The Crownlands'}),
  (stormsEnd:Location      {name:"Storm's End",               type:'Castle',        region:'The Stormlands'}),
  (pyke:Location           {name:'Pyke',                      type:'Island castle', region:'The Iron Islands'}),
  (highgarden:Location     {name:'Highgarden',                type:'Castle',        region:'The Reach'}),
  (riverrun:Location       {name:'Riverrun',                  type:'Castle',        region:'The Riverlands'}),
  (theTwins:Location       {name:'The Twins',                 type:'Castle',        region:'The Riverlands'}),
  (dreadfort:Location      {name:'The Dreadfort',             type:'Castle',        region:'The North'}),
  (greenFork:Location      {name:'Green Fork of the Trident', type:'River',         region:'The Riverlands'}),
  (whisperingWood:Location {name:'Whispering Wood',           type:'Forest',        region:'The Riverlands'}),

// ---------------------------- The five kings (5) ----------------------
  (joffrey:Character:King {name:'Joffrey Baratheon', title:'King of the Andals and the First Men',
                           claim:'Iron Throne, as eldest son of Robert', status:'Deceased'}),
  (robb:Character:King    {name:'Robb Stark', title:'King in the North', alias:'The Young Wolf',
                           claim:'Independence of the North and the Riverlands', status:'Deceased'}),
  (stannis:Character:King {name:'Stannis Baratheon', title:'King of the Andals and the First Men (claimant)',
                           claim:"Iron Throne, as Robert's elder brother", status:'Deceased'}),
  (renly:Character:King   {name:'Renly Baratheon', title:'King of the Andals and the First Men (claimant)',
                           claim:"Iron Throne, as Robert's popular younger brother", status:'Deceased'}),
  (balon:Character:King   {name:'Balon Greyjoy', title:'King of the Iron Islands',
                           claim:'Independence of the Iron Islands', status:'Deceased'}),

// ---------------------------- Other characters (13) -------------------
  (robert:Character   {name:'Robert Baratheon',  title:'King of the Andals and the First Men (died before the war)', status:'Deceased'}),
  (steffon:Character  {name:'Steffon Baratheon', title:"Lord of Storm's End", status:'Deceased'}),
  (tywin:Character    {name:'Tywin Lannister',   title:'Lord of Casterly Rock; Hand of the King', status:'Deceased'}),
  (jaime:Character    {name:'Jaime Lannister',   title:'Lord Commander of the Kingsguard', alias:'Kingslayer', status:'Deceased'}),
  (cersei:Character   {name:'Cersei Lannister',  title:'Queen Regent', status:'Deceased'}),
  (tyrion:Character   {name:'Tyrion Lannister',  title:'Acting Hand of the King', alias:'The Imp', status:'Alive'}),
  (eddard:Character   {name:'Eddard Stark',      title:'Lord of Winterfell; Hand of the King', alias:'Ned', status:'Deceased'}),
  (catelyn:Character  {name:'Catelyn Stark',     title:'Lady of Winterfell', status:'Deceased'}),
  (walder:Character   {name:'Walder Frey',       title:'Lord of the Crossing', status:'Deceased'}),
  (roose:Character    {name:'Roose Bolton',      title:'Lord of the Dreadfort', status:'Deceased'}),
  (theon:Character    {name:'Theon Greyjoy',     title:'Prince of the Iron Islands', status:'Deceased'}),
  (davos:Character    {name:'Davos Seaworth',    title:'The Onion Knight', status:'Alive'}),
  (margaery:Character {name:'Margaery Tyrell',   title:'Queen', status:'Deceased'}),

// ---------------------------- Events (8) ------------------------------
  (war:Event           {name:'War of the Five Kings', type:'War', startYear:298, endYear:300}),
  (robertDeath:Event   {name:'Death of Robert Baratheon', type:'Death', year:298, episode:'S1E7'}),
  (nedExecution:Event  {name:'Execution of Eddard Stark', type:'Execution', year:298, episode:'S1E9'}),
  (renlyDeath:Event    {name:'Assassination of Renly Baratheon', type:'Assassination', year:299, episode:'S2E5'}),
  (redWedding:Event    {name:'Red Wedding', type:'Massacre', year:299, episode:'S3E9'}),
  (bGreenFork:Event:Battle      {name:'Battle of the Green Fork', year:298, episode:'S1E9', outcome:'Lannister victory'}),
  (bWhisperingWood:Event:Battle {name:'Battle of the Whispering Wood', year:298, episode:'S1E9', outcome:'Stark victory; Jaime Lannister captured'}),
  (bBlackwater:Event:Battle     {name:'Battle of the Blackwater', year:299, episode:'S2E9', outcome:'Lannister-Tyrell victory'}),

// =====================================================================
// RELATIONSHIPS
// =====================================================================

// ---- MEMBER_OF (Character -> House) ----
  (joffrey)-[:MEMBER_OF]->(baratheon),
  (robb)-[:MEMBER_OF]->(stark),
  (stannis)-[:MEMBER_OF]->(baratheon),
  (renly)-[:MEMBER_OF]->(baratheon),
  (balon)-[:MEMBER_OF]->(greyjoy),
  (robert)-[:MEMBER_OF]->(baratheon),
  (steffon)-[:MEMBER_OF]->(baratheon),
  (tywin)-[:MEMBER_OF]->(lannister),
  (jaime)-[:MEMBER_OF]->(lannister),
  (cersei)-[:MEMBER_OF]->(lannister),
  (tyrion)-[:MEMBER_OF]->(lannister),
  (eddard)-[:MEMBER_OF]->(stark),
  (catelyn)-[:MEMBER_OF {by:'marriage'}]->(stark),
  (catelyn)-[:MEMBER_OF {by:'birth'}]->(tully),
  (walder)-[:MEMBER_OF]->(frey),
  (roose)-[:MEMBER_OF]->(bolton),
  (theon)-[:MEMBER_OF]->(greyjoy),
  (margaery)-[:MEMBER_OF]->(tyrell),

// ---- PARENT_OF (Character -> Character) ----
  (steffon)-[:PARENT_OF]->(robert),
  (steffon)-[:PARENT_OF]->(stannis),
  (steffon)-[:PARENT_OF]->(renly),
  (tywin)-[:PARENT_OF]->(jaime),
  (tywin)-[:PARENT_OF]->(cersei),
  (tywin)-[:PARENT_OF]->(tyrion),
  (cersei)-[:PARENT_OF]->(joffrey),
  (robert)-[:PARENT_OF {note:'legal (presumed) father'}]->(joffrey),
  (eddard)-[:PARENT_OF]->(robb),
  (catelyn)-[:PARENT_OF]->(robb),
  (balon)-[:PARENT_OF]->(theon),

// ---- MARRIED_TO (Character -> Character) ----
  (robert)-[:MARRIED_TO]->(cersei),
  (eddard)-[:MARRIED_TO]->(catelyn),
  (renly)-[:MARRIED_TO {year:299}]->(margaery),
  (joffrey)-[:MARRIED_TO {year:300, episode:'S4E2'}]->(margaery),

// ---- SEATED_AT (House -> Location) ----
  (stark)-[:SEATED_AT]->(winterfell),
  (lannister)-[:SEATED_AT]->(casterlyRock),
  (baratheon)-[:SEATED_AT]->(stormsEnd),
  (greyjoy)-[:SEATED_AT]->(pyke),
  (tyrell)-[:SEATED_AT]->(highgarden),
  (tully)-[:SEATED_AT]->(riverrun),
  (frey)-[:SEATED_AT]->(theTwins),
  (bolton)-[:SEATED_AT]->(dreadfort),

// ---- RULES_FROM (King -> Location) ----
  (joffrey)-[:RULES_FROM]->(kingsLanding),
  (robb)-[:RULES_FROM]->(winterfell),
  (stannis)-[:RULES_FROM]->(dragonstone),
  (renly)-[:RULES_FROM {note:'crowned at Highgarden with Tyrell support'}]->(stormsEnd),
  (balon)-[:RULES_FROM]->(pyke),

// ---- SWORN_TO (House -> House, vassal -> liege) ----
  (bolton)-[:SWORN_TO]->(stark),
  (frey)-[:SWORN_TO]->(tully),

// ---- ALLIED_WITH (House -> House)  — stored in ONE direction only ----
  (stark)-[:ALLIED_WITH {basis:'marriage of Eddard and Catelyn'}]->(tully),
  (frey)-[:ALLIED_WITH {basis:'marriage pact for crossing the Twins', status:'broken at the Red Wedding'}]->(stark),
  (tyrell)-[:ALLIED_WITH {basis:'marriage of Renly and Margaery'}]->(baratheon),
  (tyrell)-[:ALLIED_WITH {basis:"after Renly's death; Margaery betrothed to Joffrey"}]->(lannister),
  (frey)-[:ALLIED_WITH {basis:'secret pact for the Red Wedding'}]->(lannister),
  (bolton)-[:ALLIED_WITH {basis:'secret pact for the Red Wedding'}]->(lannister),

// ---- SERVES (Character -> King) ----
  (tywin)-[:SERVES {role:'Hand of the King'}]->(joffrey),
  (tyrion)-[:SERVES {role:'Acting Hand of the King'}]->(joffrey),
  (cersei)-[:SERVES {role:'Queen Regent'}]->(joffrey),
  (jaime)-[:SERVES {role:'Lord Commander of the Kingsguard'}]->(joffrey),
  (davos)-[:SERVES {role:'Advisor and fleet commander'}]->(stannis),
  (roose)-[:SERVES {role:'Bannerman'}]->(robb),
  (walder)-[:SERVES {role:'Bannerman'}]->(robb),
  (theon)-[:SERVES {role:'Ward and advisor'}]->(robb),
  (catelyn)-[:SERVES {role:'Advisor and envoy'}]->(robb),

// ---- FOUGHT_IN (Character -> Battle), side = which camp ----
  (roose)-[:FOUGHT_IN  {side:'Stark',     role:'Commander'}]->(bGreenFork),
  (tywin)-[:FOUGHT_IN  {side:'Lannister', role:'Commander'}]->(bGreenFork),
  (tyrion)-[:FOUGHT_IN {side:'Lannister', role:'Fighter'}]->(bGreenFork),
  (robb)-[:FOUGHT_IN   {side:'Stark',     role:'Commander'}]->(bWhisperingWood),
  (theon)-[:FOUGHT_IN  {side:'Stark',     role:'Fighter'}]->(bWhisperingWood),
  (jaime)-[:FOUGHT_IN  {side:'Lannister', role:'Commander (captured)'}]->(bWhisperingWood),
  (stannis)-[:FOUGHT_IN {side:'Stannis',  role:'Commander'}]->(bBlackwater),
  (davos)-[:FOUGHT_IN  {side:'Stannis',   role:'Fleet commander'}]->(bBlackwater),
  (tyrion)-[:FOUGHT_IN {side:'Lannister', role:'Defence commander'}]->(bBlackwater),
  (tywin)-[:FOUGHT_IN  {side:'Lannister', role:'Relief force commander'}]->(bBlackwater),
  (joffrey)-[:FOUGHT_IN {side:'Lannister', role:'King on the walls'}]->(bBlackwater),

// ---- TOOK_PLACE_AT (Event -> Location) ----
  (bGreenFork)-[:TOOK_PLACE_AT]->(greenFork),
  (bWhisperingWood)-[:TOOK_PLACE_AT]->(whisperingWood),
  (bBlackwater)-[:TOOK_PLACE_AT]->(kingsLanding),
  (redWedding)-[:TOOK_PLACE_AT]->(theTwins),
  (renlyDeath)-[:TOOK_PLACE_AT {note:"Renly's camp at the siege"}]->(stormsEnd),
  (nedExecution)-[:TOOK_PLACE_AT]->(kingsLanding),
  (robertDeath)-[:TOOK_PLACE_AT]->(kingsLanding),

// ---- PART_OF / TRIGGERED (Event -> Event) ----
  (bGreenFork)-[:PART_OF]->(war),
  (bWhisperingWood)-[:PART_OF]->(war),
  (bBlackwater)-[:PART_OF]->(war),
  (redWedding)-[:PART_OF]->(war),
  (renlyDeath)-[:PART_OF]->(war),
  (nedExecution)-[:PART_OF]->(war),
  (robertDeath)-[:TRIGGERED]->(war),

// ---- KILLED (Character -> Character) ----
  (stannis)-[:KILLED {method:'Shadow creature conjured by Melisandre', year:299}]->(renly),
  (roose)-[:KILLED {method:'Stabbed at the Red Wedding', year:299}]->(robb),
  (joffrey)-[:KILLED {method:'Ordered his execution', year:298}]->(eddard),
  (tyrion)-[:KILLED {method:'Crossbow', year:300, episode:'S4E10'}]->(tywin),

// ---- BETRAYED is NOT stored here: it is deduced by inference rule R5
//      (Part 3 below) from SERVES + ORCHESTRATED/VICTIM_OF,
//      KILLED and SEIZED/RULES_FROM.

// ---- ORCHESTRATED / VICTIM_OF (Character -> Event) ----
  (walder)-[:ORCHESTRATED]->(redWedding),
  (roose)-[:ORCHESTRATED]->(redWedding),
  (tywin)-[:ORCHESTRATED]->(redWedding),
  (stannis)-[:ORCHESTRATED]->(renlyDeath),
  (joffrey)-[:ORCHESTRATED]->(nedExecution),
  (robb)-[:VICTIM_OF]->(redWedding),
  (catelyn)-[:VICTIM_OF]->(redWedding),
  (renly)-[:VICTIM_OF]->(renlyDeath),
  (eddard)-[:VICTIM_OF]->(nedExecution),
  (robert)-[:VICTIM_OF]->(robertDeath),

// ---- CAPTURED / SEIZED ----
  (robb)-[:CAPTURED {event:'Battle of the Whispering Wood', year:298}]->(jaime),
  (theon)-[:SEIZED {year:299, episode:'S2E6'}]->(winterfell);

// Totals: 46 nodes (8 House, 12 Location, 18 Character of which 5 King, 8 Event of which 3 Battle)
//         104 relationships of 17 types   (check with the queries below)
// MATCH (n) RETURN count(n);
// MATCH ()-[r]->() RETURN count(r);

// ===================== Part 2: INSTANCE_OF links =====================
// =====================================================================
// Step 2b: Connect every graph node to its ontology class (INSTANCE_OF)
// Run AFTER Part 1 and AFTER ontology/load_ontology_rdflib_neo4j.py
// Each node is linked to its MOST SPECIFIC class only; the superclass link
// (King -> Character, Battle -> Event) is produced by inference rule R1.
// =====================================================================

MATCH (n:King) WHERE NOT n:Resource
MATCH (c:Class {name:'King'})
MERGE (n)-[:INSTANCE_OF]->(c);

MATCH (n:Character) WHERE NOT n:King AND NOT n:Resource
MATCH (c:Class {name:'Character'})
MERGE (n)-[:INSTANCE_OF]->(c);

MATCH (n:House) WHERE NOT n:Resource
MATCH (c:Class {name:'House'})
MERGE (n)-[:INSTANCE_OF]->(c);

MATCH (n:Location) WHERE NOT n:Resource
MATCH (c:Class {name:'Location'})
MERGE (n)-[:INSTANCE_OF]->(c);

MATCH (n:Battle) WHERE NOT n:Resource
MATCH (c:Class {name:'Battle'})
MERGE (n)-[:INSTANCE_OF]->(c);

MATCH (n:Event) WHERE NOT n:Battle AND NOT n:Resource
MATCH (c:Class {name:'Event'})
MERGE (n)-[:INSTANCE_OF]->(c);

// Sanity check: every graph node must have exactly one INSTANCE_OF (expect 0 rows)
MATCH (n) WHERE NOT n:Resource AND NOT (n)-[:INSTANCE_OF]->()
RETURN labels(n) AS unlinked, n.name AS name;

// ===================== Part 3: inference rules R0–R5 =====================
// =====================================================================
// Step 2d: Inference rules. Every relationship created here gets
//          inferred: true  and  rule: '<rule id>'
// Run AFTER Part 2
// =====================================================================

// R0 – mark all hand-written (explicit) graph relationships as inferred:false
//      (makes provenance queries in the chatbot simple)
MATCH (a)-[r]->(b)
WHERE NOT a:Resource AND NOT b:Resource AND r.inferred IS NULL
SET r.inferred = false;
MATCH (a)-[r:INSTANCE_OF]->() WHERE r.inferred IS NULL SET r.inferred = false;


// R1 – RDFS subclass entailment (rdfs9):
//      x INSTANCE_OF C  and  C subClassOf D   =>  x INSTANCE_OF D
//      Expected: 5 kings -> Character, 3 battles -> Event  = 8 new edges
MATCH (n)-[:INSTANCE_OF]->(:Class)-[:subClassOf*1..]->(sup:Class)
WHERE NOT (n)-[:INSTANCE_OF]->(sup)
MERGE (n)-[r:INSTANCE_OF]->(sup)
ON CREATE SET r.inferred = true, r.rule = 'R1-rdfs9-subClassOf'
RETURN count(r) AS r1_created;


// R2 – MAIN RULE: opposing sides of the same battle  =>  ENEMY_OF
//      a FOUGHT_IN b (side s1),  c FOUGHT_IN b (side s2),  s1 <> s2
//      One undirected edge per pair (ENEMY_OF is symmetric).
//      Expected: 10 new edges
MATCH (a:Character)-[fa:FOUGHT_IN]->(b:Battle)<-[fc:FOUGHT_IN]-(c:Character)
WHERE fa.side <> fc.side AND elementId(a) < elementId(c)
WITH a, c, collect(DISTINCT b.name) AS battles
MERGE (a)-[e:ENEMY_OF]-(c)
ON CREATE SET e.inferred = true, e.rule = 'R2-opposing-sides-of-battle', e.battles = battles
RETURN count(e) AS r2_created;


// R3 – symmetric completion of ALLIED_WITH
//      a ALLIED_WITH b  =>  b ALLIED_WITH a     (copies basis/status)
//      Expected: 6 new edges
MATCH (a:House)-[r:ALLIED_WITH]->(b:House)
WHERE NOT (b)-[:ALLIED_WITH]->(a)
MERGE (b)-[n:ALLIED_WITH]->(a)
ON CREATE SET n += properties(r), n.inferred = true, n.rule = 'R3-symmetric-ALLIED_WITH'
RETURN count(n) AS r3_created;


// R4 – common parent  =>  SIBLING_OF (one undirected edge per pair)
//      Expected: 6 new edges (Robert/Stannis/Renly, Jaime/Cersei/Tyrion)
MATCH (p:Character)-[:PARENT_OF]->(a:Character),
      (p)-[:PARENT_OF]->(b:Character)
WHERE elementId(a) < elementId(b)
WITH a, b, collect(DISTINCT p.name) AS parents
MERGE (a)-[s:SIBLING_OF]-(b)
ON CREATE SET s.inferred = true, s.rule = 'R4-common-parent', s.commonParents = parents
RETURN count(s) AS r4_created;


// R5 – BETRAYAL: a servant who acts against the king he serves  =>  BETRAYED
//      a SERVES k  and at least one of:
//        (i)   a ORCHESTRATED an event that k was VICTIM_OF
//        (ii)  a KILLED k
//        (iii) a SEIZED the place k RULES_FROM
//      The edge keeps the evidence that produced it.
//      Expected: 3 new edges (Walder Frey, Roose Bolton, Theon Greyjoy -> Robb Stark)
MATCH (a:Character)-[:SERVES]->(k:King)
WITH a, k,
     [(a)-[:ORCHESTRATED]->(e:Event)<-[:VICTIM_OF]-(k) | 'orchestrated ' + e.name] +
     [(a)-[:KILLED]->(k)                               | 'killed ' + k.name] +
     [(a)-[:SEIZED]->(l:Location)<-[:RULES_FROM]-(k)   | 'seized ' + l.name] AS evidence
WHERE size(evidence) > 0
MERGE (a)-[b:BETRAYED]->(k)
ON CREATE SET b.inferred = true, b.rule = 'R5-servant-acts-against-king', b.evidence = evidence
RETURN a.name AS traitor, k.name AS king, evidence;


// ---- Summary of everything that was inferred ----
MATCH ()-[r]->() WHERE r.inferred = true
RETURN type(r) AS relType, r.rule AS rule, count(*) AS n
ORDER BY rule;

// Re-run the domain/range check (export/domain_range_check.cypher) now:
// ENEMY_OF, SIBLING_OF and BETRAYED are declared in the ontology, so the inferred
// edges are validated too (expected: still 0 violations).
