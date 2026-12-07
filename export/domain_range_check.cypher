// =====================================================================
// Step 2c: Domain / range validation against the RDFS ontology
// For every relationship type declared in the ontology (Property node with
// rdfs:domain and rdfs:range), check that the start node is an instance of
// the domain class and the end node an instance of the range class.
// Subclasses count: a King is a valid Character, a Battle is a valid Event
// (path INSTANCE_OF / subClassOf*0..).
// Returns one row per violation. 0 rows  =>  the graph respects the ontology.
// =====================================================================

MATCH (p:Property)-[:domain]->(d:Class),
      (p)-[:range]->(rg:Class)
WITH p.name AS relType, d.name AS domainCls, rg.name AS rangeCls
MATCH (a)-[rel]->(b)
WHERE type(rel) = relType
WITH relType, domainCls, rangeCls, a, b,
     EXISTS { (a)-[:INSTANCE_OF]->(:Class)-[:subClassOf*0..]->(:Class {name: domainCls}) } AS domainOk,
     EXISTS { (b)-[:INSTANCE_OF]->(:Class)-[:subClassOf*0..]->(:Class {name: rangeCls}) }  AS rangeOk
WHERE NOT domainOk OR NOT rangeOk
RETURN relType, a.name AS fromNode, labels(a) AS fromLabels,
       b.name AS toNode, labels(b) AS toLabels,
       CASE WHEN NOT domainOk THEN 'domain violation (expected ' + domainCls + ')' ELSE '' END AS domainProblem,
       CASE WHEN NOT rangeOk  THEN 'range violation (expected '  + rangeCls  + ')' ELSE '' END AS rangeProblem;


// ---------------------------------------------------------------------
// Coverage summary: how many relationships of each declared type were checked
// ---------------------------------------------------------------------
MATCH (p:Property)
OPTIONAL MATCH ()-[rel]->() WHERE type(rel) = p.name
RETURN p.name AS relType, count(rel) AS checked
ORDER BY relType;


// ---------------------------------------------------------------------
// OPTIONAL demo for the report: deliberately add a WRONG edge, see the
// violation, then remove it.  Robert is NOT a King node in our graph
// (he died before the war), so SERVES -> Robert breaks rdfs:range King.
// ---------------------------------------------------------------------
// MATCH (e:Character {name:'Eddard Stark'}), (r:Character {name:'Robert Baratheon'})
// CREATE (e)-[:SERVES {role:'Hand of the King', demo:true}]->(r);
// ... run the check above -> 1 range violation ...
// MATCH ()-[r:SERVES {demo:true}]->() DELETE r;
