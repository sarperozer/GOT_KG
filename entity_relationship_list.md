# Appendix 1 – Flat entity / relationship list

Source text: *War of the Five Kings* articles on A Wiki of Ice and Fire and the Game of Thrones Wiki (TV canon, seasons 1–4). Years are AC.

## Entities (46)

| Label | Entities |
|---|---|
| House (8) | House Stark, House Lannister, House Baratheon, House Greyjoy, House Tyrell, House Tully, House Frey, House Bolton |
| Location (12) | Winterfell, Casterly Rock, King's Landing, Dragonstone, Storm's End, Pyke, Highgarden, Riverrun, The Twins, The Dreadfort, Green Fork of the Trident, Whispering Wood |
| Character:King (5) | Joffrey Baratheon, Robb Stark, Stannis Baratheon, Renly Baratheon, Balon Greyjoy |
| Character (13) | Robert Baratheon, Steffon Baratheon, Tywin Lannister, Jaime Lannister, Cersei Lannister, Tyrion Lannister, Eddard Stark, Catelyn Stark, Walder Frey, Roose Bolton, Theon Greyjoy, Davos Seaworth, Margaery Tyrell |
| Event (5) | War of the Five Kings, Death of Robert Baratheon, Execution of Eddard Stark, Assassination of Renly Baratheon, Red Wedding |
| Event:Battle (3) | Battle of the Green Fork, Battle of the Whispering Wood, Battle of the Blackwater |

## Relationships (104 explicit, 17 types)

**MEMBER_OF (18)**
- Joffrey Baratheon, Stannis Baratheon, Renly Baratheon, Robert Baratheon, Steffon Baratheon -- MEMBER_OF --> House Baratheon
- Robb Stark, Eddard Stark, Catelyn Stark {by: marriage} -- MEMBER_OF --> House Stark
- Catelyn Stark {by: birth} -- MEMBER_OF --> House Tully
- Tywin, Jaime, Cersei, Tyrion Lannister -- MEMBER_OF --> House Lannister
- Balon Greyjoy, Theon Greyjoy -- MEMBER_OF --> House Greyjoy
- Walder Frey --> House Frey · Roose Bolton --> House Bolton · Margaery Tyrell --> House Tyrell

**PARENT_OF (11)**
- Steffon Baratheon -- PARENT_OF --> Robert, Stannis, Renly Baratheon
- Tywin Lannister -- PARENT_OF --> Jaime, Cersei, Tyrion Lannister
- Cersei Lannister -- PARENT_OF --> Joffrey Baratheon
- Robert Baratheon {legal father} -- PARENT_OF --> Joffrey Baratheon
- Eddard Stark, Catelyn Stark -- PARENT_OF --> Robb Stark
- Balon Greyjoy -- PARENT_OF --> Theon Greyjoy

**MARRIED_TO (4)**: Robert → Cersei · Eddard → Catelyn · Renly → Margaery · Joffrey → Margaery

**SEATED_AT (8)**: Stark → Winterfell · Lannister → Casterly Rock · Baratheon → Storm's End · Greyjoy → Pyke · Tyrell → Highgarden · Tully → Riverrun · Frey → The Twins · Bolton → The Dreadfort

**RULES_FROM (5)**: Joffrey → King's Landing · Robb → Winterfell · Stannis → Dragonstone · Renly → Storm's End · Balon → Pyke

**SWORN_TO (2)**: House Bolton → House Stark · House Frey → House Tully

**ALLIED_WITH (6, one direction only)**: Stark → Tully · Frey → Stark (broken) · Tyrell → Baratheon · Tyrell → Lannister · Frey → Lannister · Bolton → Lannister

**SERVES (9)**: Tywin, Tyrion, Cersei, Jaime → Joffrey · Davos → Stannis · Roose, Walder, Theon, Catelyn → Robb

**FOUGHT_IN (11, with `side`)**
- Battle of the Green Fork: Roose Bolton (Stark) vs Tywin, Tyrion Lannister (Lannister)
- Battle of the Whispering Wood: Robb Stark, Theon Greyjoy (Stark) vs Jaime Lannister (Lannister)
- Battle of the Blackwater: Stannis Baratheon, Davos Seaworth (Stannis) vs Tyrion, Tywin, Joffrey (Lannister)

**TOOK_PLACE_AT (7)**: Green Fork battle → Green Fork of the Trident · Whispering Wood battle → Whispering Wood · Blackwater → King's Landing · Red Wedding → The Twins · Assassination of Renly → Storm's End · Execution of Eddard → King's Landing · Death of Robert → King's Landing

**PART_OF (6)**: the three battles, Red Wedding, Assassination of Renly, Execution of Eddard → War of the Five Kings
**TRIGGERED (1)**: Death of Robert Baratheon → War of the Five Kings

**KILLED (4)**: Stannis → Renly · Roose → Robb · Joffrey → Eddard (ordered) · Tyrion → Tywin
**ORCHESTRATED (5)**: Walder, Roose, Tywin → Red Wedding · Stannis → Assassination of Renly · Joffrey → Execution of Eddard
**VICTIM_OF (5)**: Robb, Catelyn → Red Wedding · Renly → Assassination of Renly · Eddard → Execution of Eddard · Robert → Death of Robert
**CAPTURED (1)**: Robb Stark → Jaime Lannister
**SEIZED (1)**: Theon Greyjoy → Winterfell

## Inferred relationships (33, `inferred: true`)

| Rule | New edges | Result |
|---|---|---|
| R1 rdfs9 subclass | 8 INSTANCE_OF | 5 kings → Character, 3 battles → Event |
| **R2 opposing sides → ENEMY_OF** | **10** | Roose–Tywin, Roose–Tyrion, Robb–Jaime, Theon–Jaime, Stannis–Tyrion, Stannis–Tywin, Stannis–Joffrey, Davos–Tyrion, Davos–Tywin, Davos–Joffrey |
| R3 symmetric ALLIED_WITH | 6 | Tully→Stark, Stark→Frey, Baratheon→Tyrell, Lannister→Tyrell, Lannister→Frey, Lannister→Bolton |
| R4 common parent → SIBLING_OF | 6 | Robert–Stannis, Robert–Renly, Stannis–Renly, Jaime–Cersei, Jaime–Tyrion, Cersei–Tyrion |
| R5 servant acts against his king → BETRAYED | 3 | Walder Frey → Robb (orchestrated Red Wedding), Roose Bolton → Robb (orchestrated Red Wedding, killed Robb), Theon Greyjoy → Robb (seized Winterfell) |
