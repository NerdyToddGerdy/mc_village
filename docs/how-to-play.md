# How to play Block Village

You start with one person, Ada, in a forest clearing. She gathers wood and stone, crafts tools and builds the first houses. Travelers arrive when there's a bed for them, and the village grows from there.

You don't steer anyone's every swing. You **mark work** (trees to chop, sheep to hunt, ground to farm) and **place blueprints**, and residents take the jobs on themselves. When anything stalls, the game says why.

This guide covers the game as it plays today, from the founding to the Nether, enchanting and the freight chain. Every number in it is provisional and may change as the game is balanced.

**Your first hour:** follow the goals panel through [the founding](#the-founding-step-by-step) (tools, a house, a farm and a fire, a storehouse, a second house, a traveler), then the [village](#the-village) goals, then plan a first trip at the [expedition board](#expeditions). When something stalls, [the stuck list](#when-something-stalls) says why.

**Contents:** [Starting the game](#starting-the-game) · [The screen](#the-screen) · [The founding](#the-founding-step-by-step) · [Paths](#paths) · [Giving orders](#giving-orders) · [Residents](#residents) · [Lumberjacks and stonemasons](#lumberjacks-stonemasons-and-their-workstations) · [Materials and stockpiles](#materials-and-stockpiles) · [Crafting and tools](#crafting-and-tools) · [Building](#building) · [Food](#food) · [Expeditions](#expeditions) · [The meadow](#the-meadow) · [The road to the mine](#the-road-to-the-mine) · [The Nether](#the-nether) · [Enchanting](#enchanting) · [The portal line and the redstone chain](#the-portal-line-and-the-redstone-chain) · [New residents](#new-residents) · [When something stalls](#when-something-stalls) · [Controls](#controls) · [Saving and settings](#saving-and-settings)

## Starting the game

You need Godot 4.7 to run the game; the README's [Running the game](../README.md#running-the-game) section says how to install it and launch the game. It opens on the main menu: choose **Play** to start a new village, or **Load game** to carry on with a saved one.

## The screen

```
┌──────────────────────────────────────────────────────────────┐
│ Building 54 ▾  Food 6 meals ▾  Tools and armor 3 ▾  Jobs  ‖ 1× │
│ The founding  3 of 11                         Stuck 2 ▾     │
│ Next step and a hint                          ⚑ House …      │
│                                                              │
│                     the clearing                             │
│                                                              │
│ ┌ Selected ──────┐                       ┌ Craft panel ────┐ │
│ │ Ada            │                       └─────────────────┘ │
│ └────────────────┘     Gather ▸  Paint ▸  Build ▸  Craft     │
└──────────────────────────────────────────────────────────────┘
```

- **The top bar** runs across the whole screen and counts as its upper edge: every other panel sits below it. On the left, what's in the village, in groups: **Building**, **Food**, **Tools and armor**, **Animal goods** and **Ores**. A group shows up once one of its items has. **Food** counts meals on hand and raw meat still to cook, and turns yellow, and says "low", when there are fewer meals than residents. A worn tool says "low" too, and a powered redstone device has a raised white stud as well as its brighter red, so none of these rely on colour alone. Hover over a group, or click it to keep it open, for a list of each item with how much is lying loose; **Tools and armor** lists everyone's tools, armor and the spares. **Pin** an item there (up to 4) to keep its count in the bar on its own; pins are saved with your key bindings. **Book** opens the village book (see below).
- **Below that, at the left:** the **tutorial tab**, which names the chapter and the step you're on, such as "The founding · 4 Craft an axe and a pickaxe". Click it to drop down the step's hint and why, in a panel that's always the same size, with a **Book** button. It never opens by itself. Once both chapters are done the tab reads "The village ✓" and opens the village book.
- **Top right of the bar:** pause and speed, then **Skip**, the **gear** (the menu) and the **Log** button, and the **Stuck** tab, which hangs below the bar and opens the list of anything that can't go on and why. **Log** keeps the last 60 messages that popped up (arrivals, finds, a party's return), newest first with the game time, and says how many are new; a message about a person or place has a button to go there. Esc, a click elsewhere or the button closes it.
- **Bottom left:** whatever you've selected: a resident, a building, a tree, a farm plot.
- **Bottom right:** the **orders toolbar**, and the Craft panel when it's open. The **Build menu follows the founding book**: it starts with the crafting bench and adds each building as the book reaches it. A building's key does nothing until it shows.

**Other maps.** Expeditions go to places off the map, such as some old caves and a meadow. Once the village knows of one, a place button in the top bar shows where you are; click it for a list of **Village**, **Old caves** and the rest, and pick one (Tab cycles through them), and a dim line under it says what a party there is doing, or how long until it gets there. Each map keeps its own view. Stockpiles, farms and buildings stay in the village.

**The minimap.** Press **I** for a small map of the map in view, in the bottom right: ground, water, trees, buildings (blueprints outlined in blue), stockpile and farm, each resident as a dot in their tunic colour, a yellow square wherever something is stuck, and a white outline of what the camera sees. Click or drag on it to move the camera there. It follows the map switcher, so on the road or in the mine it shows that map.

Marks drawn on the world show what's been ordered. Chalk-white means selected, red means mine or hunt, green hatching is a stockpile, wheat rows are a farm, a blue dashed outline is a blueprint, and a yellow flag means something is stuck.

## The founding, step by step

The tutorial tab leads you through these steps. Each one unlocks the next.

The founding has three chapters, **Shelter**, **Food** and **Expanding**, and the tab names the chapter and the step you're on.

**Shelter**

1. **Chop a tree.** Choose **Gather → Mine** (or press **X**) and click a tree. Ada fells it by hand, slowly. A tree drops 4 to 6 logs. The logs lie where they fall: there's nothing to paint, and builders fetch them from the ground.
2. **Build a crafting bench.** Choose **Build → Crafting bench** (or press **T**) and click open ground. It takes 4 logs.
3. **Craft an axe and a pickaxe.** Open the bench (click it, or press **C**) and queue a wooden axe and a wooden pickaxe. The bench queues their planks and sticks first by itself, marked **A**. An axe chops 2.5× faster than bare hands.
4. **Break a boulder.** With a pickaxe, Ada can mine boulders for cobblestone. Each one gives 6.
5. **Hunt sheep for wool.** Choose **Gather → Hunt** (or press **G**) and mark sheep. Each one gives 1 wool and 1 raw mutton. The clearing's 3 sheep give the 3 wool a bed needs.
6. **Build Ada's house.** Choose **Build → House** (or press **H**), and press **R** to turn the door. It starts as a **tent** (6 planks and 3 wool), already a home with a bed, on a 5×5 plot kept clear from the start: a campfire ring, a crate and a sapling fill what the tent doesn't. See [Houses grow](#houses-grow).

**Food**

7. **Build a composter and paint its plots.** Choose **Build → Composter** (4 planks). It starts with farm plots round it; select it and click **Paint plots** to drag more within 3 cells. A farmer plants and harvests them: the village's steady food.
8. **Build a fireplace and cook a meal.** Choose **Build → Fireplace** (or press **K**). It costs 6 cobblestone. Queue bread or cooked mutton: a trip off the map needs a meal for the walk home.

**Expanding**

9. **Build a storehouse.** Choose **Build → Storehouse**, craft a chest at the bench (8 planks) and a hauler carries it in. Select it and **Paint more room** to widen it.
10. **Build an expedition board.** It's in the Build menu once Ada's house is up. The second bed needs more wool than the clearing has, and the board plans trips off the map.
11. **Fetch wool from the meadow.** Click the meadow's signpost on the west edge, or the board. Send Ada for wool, take as many meals as the fireplace has made, click **Start packing**, then **Depart**. The village waits while she's away.
12. **Build a second house.** Its bed is what brings a traveler.
13. **Welcome a traveler.** Tomas, a lumberjack, arrives a little while after the second bed is ready.
14. **Build Tomas a chopping block.** Choose **Build → Chopping block** near trees. Tomas fells the trees around it on his own, while Ada does everything else.

Each step shows a line under its hint saying **why** it matters.

### The village

When the founding is done, a fourth chapter, **The village**, follows in the same tab, each goal with a hint and a why:

1. **Give a second resident a workstation.** Build another workstation (a mason's bench, a toolsmith's bench and so on) and give someone that job from the Jobs board. Tomas's chopping block was the first.
2. **Send a Cartographer to find the old caves.** See [The Cartographer](#the-cartographer).
3. **Bring iron ore home from the old caves.** Plan a trip at the expedition board. Smelted with coal at the fireplace's furnace, iron makes tools that last more than twice as long as stone.

Each chapter ends with a short note in the book of what the village can do now. A village saved before the composter and storehouse became goals counts its founding as done, and its old stockpile and farm plots keep working.

When every chapter is done the tab reads **The village ✓**.

### The village book

The tutorial's **Book** button (or the tab itself, once the chapters are done) opens the village book under the tab. Its **Goals** page lists every step with its why. **Jobs** and **Residents** are the jobs board and the roster. The **Guide** tab holds a page for every building or zone: a list on the left in alphabetical order, the chosen page on the right: what it's for, who works it, what it grows into and what goes wrong without it. A page shows its name once its building can be built (the expedition board once Ada's house is up, the pen once the board is built, the road once a party has been to the old caves). Until then its row reads **???**, and choosing it gives a clue about what unlocks it. A page that has unlocked since you last looked is marked **new** in the list and on the Guide tab; clicking it clears the mark. Select a building and click **? About the…** to jump to its page. Esc or **Close** shuts the book.

**Moving a building.** Select a finished building and click **Move** on its panel. It follows the pointer like a new blueprint (the rotate key turns it), red where it can't go, with the reason in the hint; a click puts it down at once, with its queue, its stored items, its worker or its family and its work area. Houses move too. Trees and boulders where it lands are marked to clear, as for a new building. **Move** is greyed out, with the reason, while someone is working at the building, a delivery is on its way, or the expedition is using the board. The portal, its station, the dispatcher and the freight loader can't move: they're placed relative to each other.

## Paths

The ground wears where residents walk. Busy routes turn to worn grass, then a dirt path, then a darker packed path, and residents walk faster on paths and choose them when they're not much longer. A path that nobody walks any more slowly grows back to grass. Buildings, stockpiles and farms don't wear, and putting one on a path clears it. Only the village has paths, not the mine or the road.

## Giving orders

There are two ways to get work done.

**Mark work for anyone.** The toolbar's orders mark the world, and a resident whose job it is takes the work, or Ada, who does everything. Click to mark one thing, or drag a rectangle to mark many. Clicking something that's already marked unmarks it.

| Toolbar | Order | What it does |
|---|---|---|
| **Gather** (E) | Mine (X) | Fell trees and break boulders. Shift-drag marks only trees, Alt-drag (Option on a Mac) only boulders |
| | Chop trees | Trees only |
| | Break boulders | Boulders only. Breaking them needs a pickaxe |
| | Keep | Trees and boulders lumberjacks and stonemasons leave alone on their own rounds (a green ring). They're still worked if you mark them |
| | Hunt (G) | Sheep, cows and pigs. Shift-drag marks only the kind you start on. Shows while there are animals about |
| **Paint** (Z) | Pen | At the meadow only: a fenced pen for animals. In the village, storage and farms are painted from their buildings: a storehouse's **Paint more room** and a composter's **Paint plots** |
| **Build** (B) | Crafting bench (T), House (H), Fireplace (K), and each job's workstation | Place a blueprint. R turns it |
| **Craft** (C) | | Opens the Craft panel for your benches and fireplace |

While a toolbar menu is open, **1 to 9** pick its rows, so at the meadow Z then 1 paints a pen. The Gather and Paint buttons show the order that's on, such as "Gather: Hunt". Esc puts the order away.

**To erase** a composter's plots, switch its **Paint plots** on and start a drag on one of its plots. The cells that will go show in red, and wheat growing on them is lost. Stockpile cells and plots painted in a village from before the storehouse and the composter are still there, and still work.

**Right-click a tree, boulder or animal** for a ring of its orders, with or without anyone selected:
- **Chop**, **Break** or **Hunt** marks it for anyone (**Cancel** once it's marked).
- **Chop now**, **Break now** or **Hunt now** sends the residents you've selected straight to it. It only shows with someone selected, and it's greyed when they can't, with the reason below the ring ("Break now: Tomas has no pickaxe").
- **Chop all trees nearby** or **Break all nearby** marks everything of its kind within 4 cells.

Click a wedge, press 1 to 4, or hold the right button, drag to a wedge and let go. The middle names it and what it drops; click it to select it. Esc or a click outside closes the ring.

**On a touchscreen**, tap a tree for its ring, then tap a wedge. Tap the middle to select the tree, or outside the ring to close it. Sliding a finger pans the map instead.

**Order someone directly.** Select a resident and right-click the ground to send them there. **Shift + right-click** a tree, boulder or animal skips the ring and adds that order to the end of their list. Direct orders come before everything else, whatever their job. They still work while a Gather or Paint order is on.

## Night

A day lasts 12 minutes: about 7½ of day and 4½ of night. The top bar says "Day 3" and, at night, "· night". At night the light dims and turns blue; residents keep working, and nobody needs to sleep.

Once the village has **3 residents**, two things start:
- An **iron golem** appears by itself and patrols. It knocks out the night's mobs and never hurts anyone.
- Each night a small **wave of mobs** comes in from the edge: zombies, skeletons and spiders. The wave grows a little with the residents and with each Guard. Mobs go for residents and can **injure** them, but nobody dies: an injured resident rests like after any fall.

**Guards** (and Ada) go after mobs, and anyone else hits back, slowly, when one gets close. Mobs that are left slink away at dawn. What they drop (rotten flesh, bones, arrows, string) lies where they fell, and haulers carry it to a stockpile like anything else.

**In the caves.** From Level 2 down, creatures live in the caves, a different kind in each: slimes in the dripstone caves, drowned in the flooded cavern, husks in the deep cave. They strike anyone who comes near, so armor and a guard in the party matter. A cleared level stays quiet for a while, then they slowly come back while nobody is down there. Level 1 is safe. What they drop (slime balls, nautilus shells, husk dust) joins what the party carries home. From **Level 9** the caves become the **deep dark**: there are **no torches at all**, and it is **quiet**: every third block a party breaks wakes the sleeper nearest the sound (a zombie, standing in for something worse), which then comes for them. Until it wakes they stay asleep, so a party that digs only what it must meets few of them. The site report tells you before you go. At the bottom, **level 11**, the door opens onto the **ancient city**: a silent hall of old stone with four sleepers, five chests, gold, lapis, redstone and a hidden diamond. It has **no door down**, and the same quiet rule: every third block broken wakes a sleeper. It is the end of the caves.

## Residents

**Selecting.** Click a resident, or press **F** for the next one. Shift-drag a box to select several. Each resident wears their own tunic colour, and hovering over one or selecting them shows their name above their head.

**Going home.** Once the founding is done, a resident with nothing to do for 20 seconds walks back to their own house and waits by it, so idle people aren't left standing in the work area. They leave it, even on the way, for any work that turns up. Ada, and anyone without a house, stay where they are.

**The resident panel** shows:
- what they're doing;
- their axe and pickaxe, with uses left;
- what they're carrying;
- how hungry they are;
- any orders you've queued for them;
- their **Job**, with a dropdown to change it, and a button to the jobs board.

**Jobs.** Every resident has **one job**: Lumberjack, Stonemason, Haul, Build, Craft, Toolsmith, Farm, Cook or Hunt, or none. They do that job's work, and when there's none they carry loose things to the stockpile. A lumberjack chops trees, and a stonemason breaks boulders and mines ore. **Ada does everything**: whatever's waiting, bench and fireplace work first, then building, then farming, then marked trees, boulders and animals, then hauling. She covers any job nobody has, but she only fells what you've marked.

**The composter's plots.** A finished composter starts with up to 12 farm plots round it. Select it and click **Paint plots** to drag more over open grass **within 3 cells** of it (start the drag on one of its plots to take it away); a dashed square shows its reach. A plot belongs to one composter. If its composter is taken away, or the plot lies out of every composter's reach, it dries out, goes bare, and turns back to grass over about 3 minutes, unless another composter reaches it, which takes it over, so a new composter placed in time saves it. A water block sits on the composter for looks. Plots painted the old way, from the Paint menu, are never touched.

**Each job needs its workstation.** A resident works their job only from a workstation of their own, one resident to each, so two farmers need two composters. Until there's a free one they haul, and their job reads "Farmer (no composter)". Ada needs none.

| Job | Workstation | Cost |
|---|---|---|
| Lumberjack | Chopping block | 4 planks |
| Stonemason | Mason's bench | 2 planks, 4 cobblestone |
| Build | Builder's table | 4 planks, 2 logs |
| Craft | Crafting bench | 4 logs |
| Toolsmith | Toolsmith's bench | 4 planks, 3 cobblestone (tools are still made at the crafting bench) |
| Farm | Composter | 4 planks |
| Cook | Fireplace | 6 cobblestone |
| Hunt | Hunter's lodge | 6 logs, 2 planks |

A workstation's panel names who works from it ("Tomas's composter"). Giving someone a new job frees their old workstation.

**The village book** (click **Book** in the top bar) has tabs: **Goals** (the founding and village steps, with why each matters), **Jobs**, **Residents** (who needs a look first, who is idle, what each is doing; click a name to centre on them) and a page for every building. **J** opens it on the Jobs tab. **The jobs page** lists every resident.
- Click a resident's job (for example "Farmer, level 3 ▾") for the **job dropdown**. It lists each job with their level in it, best first, how many residents already have it, and whether a workstation for it is free. Choose one to give them that job.
- The board shows each resident's **level** in every job, with a thin bar of progress to the next. Their own job is lit.
- A column's header counts the residents with that job, and reads "nobody" in yellow when no one has it. When Ada is away, work of a job nobody has waits, and the stuck list says "No one is a farmer".
- **Hunters leave** sets how many wild animals of each kind in the village hunters spare, 2 to start, with − and +. A hunter with a lodge hunts on their own until only that many are left, and the stuck list then says "Hunter: herd at its floor". Animals you mark are hunted anyway, and penned ones are never hunted on a hunter's own.

New residents arrive in the job they're skilled at, and haul until its workstation is built.

**Skills** grow with practice. Every finished task earns a point in its job, and levels 2 to 5 come at 8, 25, 50 and 90 points. There is no top level: the curve goes on (level 6 at 123 points, level 10 at 335), and each level costs more than the last. Each level up to 5 works 15% faster; after that each adds a little less, so speed levels off at about 1.9 times. Some jobs also get better results:

| Job | Better result |
|---|---|
| Lumberjack | An extra log per tree, at levels 3 and 5, and one more at every fifth level from 10 |
| Stonemason | An extra cobblestone or ore per boulder or ore block, at levels 3 and 5 |
| Farm | An extra wheat per harvest, at levels 3 and 5 |
| Haul | Carries one more, at levels 3 and 5 |
| Craft | 5 planks from a log instead of 4, at level 4 and up |
| Cook | Bread from 2 wheat instead of 3, at level 4 and up |
| Toolsmith | Tools last 20% longer per level above 1 |

**New residents** arrive skilled in one job, at level 3, and the toast that announces them says which.

## Lumberjacks, stonemasons and their workstations

A lumberjack or stonemason works whatever you've marked first. With nothing marked, they find their own work around their **workstation**:
- **Chopping block** (4 planks) for lumberjacks, and **mason's bench** (2 planks, 4 cobblestone) for stonemasons. Build them from the Build menu. Each reserves room for a later upgrade.
- **Work area:** the ground it works, painted. A new one starts with the 8 cells around it, shown as a wash of colour while you place it or select it. Select it and choose **Paint area** to change it: drag to add ground, start a drag on painted ground to erase. Ground more than 12 cells from the workstation can't be painted, and two chopping blocks (or two mason's benches) can't share a cell: painting one takes it from the other.
- **The pile:** the cells beside it hold up to 20 logs or cobblestone. Gatherers carry what they cut there first, which saves the walk to the stockpile. Builders and crafters take from it like a stockpile, and anything over 20 goes to the stockpile.
- **Keep-stock target:** set in the workstation's panel ("Keep 20 logs", with − and +). Once the village has that many, its gatherers stop cutting so they don't strip the area for nothing.
- **Left alone:** trees and boulders marked **Keep**, and anything on a building or its reserved plot, a stockpile, farm or pen, or beside a house's door.
- **Processing:** a chopping block also saws planks, 5 from a log (the bench makes 4), and a mason's bench cuts cobblestone into **stone bricks**, 2 for 2. Each keeps a stock, set in its panel ("Keep 20 planks", with − and +), and its gatherer makes more while the village is short. Each also has a tab in the Craft panel, where you can queue more by hand. Stone bricks are for buildings still to come.
- **Replanting:** a felled tree drops a sapling, sometimes two. Lumberjacks plant saplings on open grass in their chopping block's area. A sapling grows into a full tree in about 5 minutes. Until then it can't be chopped.

The workstation's panel and the stuck list say what's holding it up: "No trees in the chopping block's area", "Target reached", "Full", or a stonemason with no pickaxe.

**The mineshaft.** Boulders never come back. Once every boulder on the map is gone, select a **mason's bench** and choose **Dig out a mineshaft** (the button says what's still missing: the boulders, or 6 stone bricks to cut at the bench first). Builders rebuild it with 8 planks and 6 stone bricks, and it keeps its stonemason, queue and work area. From then on the stonemason digs cobblestone from where it stands, slowly (1 every 12 seconds), until the village has as much as the bench is set to keep. It never gives coal or iron: for those, and for stone by the cartload, go to the old caves.

## Materials and stockpiles

Everything is carried. Felled trees drop logs where they stood, and broken boulders drop cobblestone. Residents carry up to 4 of one thing at a time.

Items stay where they fell until the village has a storehouse with a chest, and builders fetch them from the ground; anything lying on a blueprint or a farm plot is carried clear. Once there's a storehouse, residents with **Haul** on carry loose items into its chests. If it's full, the stuck list says so. (A village saved with painted stockpile cells keeps them: each cell holds up to 16.)

### Houses grow

A resident earns **one emerald** each time they gain a level in any job, from level 2 up, so someone who changes jobs earns faster than someone who stays in one. Emeralds show in their panel. When a resident has enough, a toast says so; select their house and click **Upgrade**. The emeralds are spent (**3** for the house, **6** for the building) and builders bring the materials like any stage. The house stays solid while it grows, and it keeps its resident, its bed and its door. A house placed before tiers is already the building and has no Upgrade button.

**Entrances.** A house's 5×5 plot is solid except its door, and the cell in front of the door must stay clear: the ghost shows both, the game refuses a spot where the door would be blocked, and no later building can be put in front of a door. Residents walk to the door when they go home.

**Torches.** At night the village is dark: work on ground no torch lights goes slower (70% speed), as in an unlit tunnel. Daytime is unchanged. Once the village has coal, craft **Torches** at the bench (1 coal and 1 stick make 4). Idle residents carry them to each new house's door step and set one down there, lighting 3 cells around it with a warm glow at night. Old houses get none until they're updated. Torches have no effect on mobs.

**Workstation entrances.** A job building (bench, fireplace, chopping block, composter and the rest) keeps its 3×3 plot open on the side it faces, and the cell just outside the plot on that side is its **entrance step**. The placement ghost shows it in blue, **R** turns it, a spot where the step would be blocked is refused, and nothing can later be put on an existing building's step. A tree or boulder on the step is cleared with the building. A crate and a young sapling flank the step until the plot grows. The plot stays walkable, because the work cell and the pile cells are inside it.

**Old houses.** A house from a save made before entrances has no door that residents can use. It shows as a dashed yellow outline, and its resident still eats and sleeps there but takes no work (the roster says *Waits for a new home*). Select the house and click **Update**: if the cell in front of its old door is clear, it becomes a house with an entrance where it stands, for free, and its resident goes back to work. Otherwise the button reads **Update: move it**, and you put the house down where a 5×5 and its entrance fit.

**The storehouse** (Build menu: 6 cobblestone, 12 planks and 4 logs) is the main storage once you have one. It holds nothing until you add chests. Craft a **chest** at the bench (8 planks) and a hauler carries it in. Each chest holds 9 stacks of anything. A storehouse starts 3 wide and holds 6 chests; a chest sits in every cell but the door's column, which is the aisle. Haulers fill the nearest storehouse with room first, and stockpiles take what doesn't fit. Residents fetch what's stored at its door, and its panel lists what's inside. The squares on each chest's lid show what it holds.

**More room.** Select a finished storehouse and click **Paint more room**, then drag over whole columns of three cells beside it, to the left or right of the door's column. Each column costs 2 cobblestone and 6 planks, is built like any building, and joins the storehouse when it's done: 3 wide, then up to 7 wide (18 chests), never deeper. The door never moves. A storehouse that has grown can't be moved. With no storehouse and no stockpile, loose items and harvested wheat are simply carried clear of the way to open ground.

**Growing the village.** The map isn't fixed: every 2 residents past the first two earn a **land claim**, and the top bar shows "1 land claim". Choose **Build → Claim land**, and the outline of a strip, 8 cells deep, shows along each edge; the one nearest the cursor is on offer, even with the cursor off the map. Click to stake it. A builder plants boundary stakes (4 sticks), and then the strip joins the village, with its own trees, boulders, berries and a few sheep. Claiming north or west moves everything with it, and the view stays put. The village stops at 64 cells a side.

The top bar counts what you have, with how much of it is still lying loose.

## Crafting and tools

Click a bench or fireplace, or press **C**, to open the **Craft panel**. With more than one, there's a tab for each. A recipe shows once the founding book has got to what it needs: the first bench lists planks, sticks and the wooden tools, and the rest arrive with the book (a finished founding shows them all).

The panel is laid out like a crafting table:
- **Recipe book** (left): one slot per recipe. A dimmed slot with a yellow corner means there isn't enough on hand for one.
- **Grid** (middle): the chosen recipe's ingredients in its pattern. A slot outlined in yellow is something the village is short of. The grid only shows the recipe; residents fetch the ingredients themselves.
- **Result** (right): what it makes. **− Queue n +** sets how many to queue.
- **Queue** (below): what's waiting to be made, first to last. Click a slot to remove it. **T** marks a toolsmith's spare and **A** an automatic ingredient.
- **On hand:** how many of each ingredient the village has.

| Recipe | Takes | Makes |
|---|---|---|
| Planks | 1 log | 4 planks |
| Sticks | 2 planks | 4 sticks |
| Wooden axe or pickaxe | 3 planks, 2 sticks | 1 tool, 10 uses |
| Stone axe or pickaxe | 3 cobblestone, 2 sticks | 1 tool, 25 uses |
| Iron axe or pickaxe | 3 iron ingots, 2 sticks | 1 tool, 60 uses |
| Leather cap, tunic, trousers or boots | 5, 8, 7 or 4 leather | 1 piece of armor, 8 uses |

Once Ada's house is finished, a bench queues the planks and sticks a recipe needs on its own.

**Tools.** Bare hands chop slowly and can't break stone. A wooden tool is faster, a stone one faster again, and an iron one fastest. Each use wears a tool down, and it breaks when it runs out.
- **With a toolsmith** (a resident whose job is Toolsmith; Ada doesn't count), the bench keeps one spare of each tool someone uses, made from the best material on hand: iron, then stone, then wood. A resident whose tool breaks walks over and picks up the spare.
- **Without one,** a resident whose tool breaks stops and says so. Queue a new one at the bench (Ada makes it), or make someone the toolsmith.
- **Equip** in the resident panel lists the tools lying about. Choose one, and the resident goes to fetch it and keeps it until it breaks.

**Leather armor.** A cap, a tunic, trousers and boots, made from the meadow's leather by anyone who crafts. A resident in the village puts on any piece lying about for a slot they haven't filled, and you can see it on them in brown. Armor turns aside a share of the injuries from hazards: 5% for the cap or the boots, 10% for the trousers, 15% for the tunic, 35% for all four. A full set also makes an injury half as likely to be serious. Each piece loses a use every time a hazard strikes, and wears out after 8. The resident panel's **Armor** row shows the guard and the uses left, and the expedition planner shows the party's armor.

## Building

Place a blueprint from the **Build** menu, and residents with **Build** on bring materials and put it up in stages. The site panel shows what the current stage still needs.

**Seeing what's being built.** The trees standing in front of a blueprint (up to 8 of them), or of a building that's stuck, fade to see-through on their own, as they do for whatever you've selected, so a site under a canopy isn't lost.

**Clearing the ground.** Whatever lies where a building goes is cleared first. Trees are felled and boulders broken, berry bushes are dug up, and loose items are carried off to a stockpile by haulers; nothing is built until the ground is bare. The hint while placing says what it will clear ("Clears 2 trees, 6 logs and a bush"), and the blueprint's panel and the stuck list say what's left, including "no room in a stockpile" if there's nowhere to put it. With no stockpile yet, loose items are carried to open ground beside the building. To get a bush's ground back without building on it, select the bush and click **Dig up**: someone with the Chop job digs it up by hand and its berries are left to be carried off. **Cancel digging** unmarks it. Berries are early food, so a bush that's gone doesn't grow back.

| Building | Stages and costs |
|---|---|
| Crafting bench | 4 logs |
| House (5×5 plot) | Tent: 6 planks and 3 wool. House: 4 cobblestone, 10 planks, 2 logs. Building: walls 4 cobblestone, 12 planks, 2 logs, then a roof of 12 planks. A house placed before tiers is the building and keeps its four stages |
| Fireplace | 6 cobblestone |
| Expedition board | 6 planks, 4 sticks. In the Build menu once the founding is done |

**R** turns a house's door while you're placing it. Trees, boulders, stockpile cells and farm plots in the way are cleared first.

The bench, the fireplace and the expedition board will grow into a workshop, a kitchen and a map room in a later version. Each one keeps a 3×3 plot around itself clear for that, shown as a faint dashed outline. You can't build, farm or stockpile on the plot, though residents walk across it. **R** turns which side of the building the plot sits on.

## Food

Residents get hungry. A full resident empties in about 6 minutes of game time.
- Below 40, their next job is to fetch the nearest food and eat it.
- Below 25 they're **Hungry** and work 25% slower.
- At 0 they're **Starving** and stop working until there's food.

| Food | Fills | Where it comes from |
|---|---|---|
| Berries | 15 | Six berry bushes around the clearing. Each holds 3 berries, and a berry grows back every 45 seconds |
| Raw mutton, beef or porkchop | 20 | Hunting sheep, cows and pigs. Residents eat raw meat only when there's nothing else |
| Bread | 50 | The fireplace, from 3 wheat |
| Cooked mutton, beef or porkchop | 60 | The fireplace, from 1 raw meat and 1 log of fuel |

**Farming.** A composter's plots are farmed by residents with **Farm** on: they plant each cell, the wheat ripens in 2 minutes, and a harvest gives 2 wheat. A plot is replanted once its wheat has been carried away: to a chest if there's a storehouse, else just clear of the plot.

**The fireplace** cooks whatever you queue. It also smelts: **Smelt iron** turns 1 iron ore and 1 coal into an iron ingot, for iron tools. It also has a standing order, **Keep 6 meals in stock**, which is on by default: while fewer than 6 bread and cooked meats are stored, cooks make whatever the wheat, raw meat and logs allow.

**Animals.** Six sheep roam the clearing at the start, enough wool for the first two beds. Each gives 1 wool and 1 raw mutton. After that, there are more at the **meadow**, off the map past the signpost on the left edge, with **cows** (1 leather and 2 raw beef each) and **pigs** (2 raw porkchops each) too. Getting there is an adventure: build an expedition board and plan a trip (see Expeditions).

## Expeditions

The **expedition board** is where expeditions are planned. Once it's built, the village has word of a **meadow** a short walk west, with sheep, cows and pigs. The **old caves** a short walk east, with stone and coal, have to be found first: see [The Cartographer](#the-cartographer). A village saved before surveys already knows everything it had.

### Leading animals home

Once the board is up, the Build menu offers a **hunter's lodge** and a **pen**. A pen is a 4×4 blueprint of fences, 12 sticks, raised by builders like any building; when it's done it's a pen with a gate and room for four animals. At the meadow, mark animals with the **Lead to a pen** order. A hunter who works a finished lodge goes to the meadow on their own whenever a village pen has room and animals are marked, takes up to three on a lead, and walks the road to the meadow and back where you can see them (switch to the road in the map switcher to watch), then pens them. The same hunter feeds a grown pair in a village pen a wheat each from the village's wheat, and a young one follows half a minute later, so the village herd grows once it has a pair. The village herd doesn't regrow: it's restocked from the meadow.

### The world map

The **corner map** is always in the bottom right corner, to the right of the Gather, Paint, Build and Craft buttons and level with them, so it never moves when a menu opens (**I** hides it). Press **P** or choose it in the controls to open the **world map**: the village at the centre, the land round it in eight sectors and three rings with fog over what hasn't been surveyed, the coast in blue and the places found as pins. The game pauses while it's open. Click a pin and **Plan a trip** closes the map and opens the expedition board on that place, where you pack; click a ring and **Send the Cartographer** surveys it. Esc closes it and the speed comes back. The map is drawn in blocky pixels like a Minecraft map, each surveyed sector in its land's colours (plains, snow, desert, jungle, swamp, dark forest) and the sea in blue; a party that is out shows as yellow dots on a dashed line from the village to its place, part-way along as it walks. On a short window the corner map shrinks so it stays clear of the top bar.

### The Cartographer

Build a **cartographer's table** (Build menu once the board is up: 6 planks) and give someone the **Cartographer** job from the Jobs board. Select the table and choose a **Survey**: the land round the village is eight sectors (the compass points) in three rings, near, middle and far. The Cartographer leaves for a time that grows with the ring (90, 180 and 300 seconds, quicker as they level) and is away from village work. Each survey that succeeds finds the next place: first the **old caves**, then a **ruined portal**, which the village needs found before it can build its own portal. Mobs can drive the surveyor back (10%, 25% or 40% by ring, less with armor): they come home hurt, the trip is lost and the ring stays unsurveyed. The south and south-west are the coast, which needs a boat. Far rings need the ring inside them surveyed first.

**The Location dropdown.** Select the board and it opens on the place you last planned for (the first one the first time), with a **Location** dropdown in its header showing it and its walk, such as "Meadow · ~15 s each way". On the expedition page, **Fill the party** takes the best fit among those who can go (the highest Stonemason level, or Hunt at the meadow) and **Unselect all** clears it. Open the dropdown to see everywhere the village knows of, one line each with its walk and whether anyone has been, and a flag where hazards are known; choose one to see its site report and planner. Each place also has a signpost on the village's edge facing it: click the meadow's signpost to open the board on it, or the old caves' for **Plan a trip to the old caves**. Only one expedition goes at a time, so while one is packing or out, the dropdown shows where the party is and the other places are listed but can't be chosen.

**Repeat last trip.** Once a trip has been planned to a place, the board shows **Repeat last trip** above the planner: one click fills in the same party, objective, Bring-back list, meals and return policy as last time. If someone in that party can't go now (hurt, or away) the next free resident goes in their place, and a message says who and why. The pens' sticks and wheat are worked out afresh. Check the plan and press **Start packing** as usual.

**The site report** (left) says what the village knows about the place: what it has been told, the walk there, and what can be gathered. Until someone has been, there are no estimates and no known hazards.

**Planning:**
- **Party:** choose 1 to 3 residents. Each shows their Stonemason level, pickaxe and hunger. Anyone who can't go, such as someone still walking in, says why.
- **Bring back, best first:** a ranked list of what this place can give. Each row has a tick (an item that's off is left behind), its name, how many you want (**Max** takes as much as fits), and ▲ ▼ to move it up or down. The party fills its packs in that order, marks the blocks (or animals) of the top row that still wants more, and when the packs are full and something better turns up, swaps out the lowest-priority cargo, which stays at the site as a stack. A place you have planned for remembers its list, and an item you learn it gives later joins at the bottom marked **New**. The old caves starts with coal then cobblestone, the meadow with wool, leather, then meat. "Target reached" means every row with an amount is packed; a row set to Max never blocks it.
- **Clear the level:** a toggle above the list, for the old caves. The party works every block of what's ticked, nearest the entrance first (never one under a known loose ceiling), whatever the amounts say. Once the level is cleared it digs to the door itself and goes down with no choice to make, and carries on down until the packs are full, the food runs low, or someone is badly hurt. The party panel shows how many blocks are left on the level.
- **Meals to take** and **spare pickaxes.** One meal each is kept for the walk home, unless you choose **Spend it**.
- **Packs:** each member carries 15 items. Supplies (yellow) and cargo (blue) share that room, so more food leaves less room for what they bring back.
- **Come home when:** the target is reached, the packs are full, or food runs low. Choose one or more. A serious injury always brings them home.

**What the old caves gives.** Deeper levels hold more, and each find shows on the level's report and the Bring back list once someone has seen it.
- **Diamonds.** From level 4 down the old caves hides a few blocks of **diamond ore**, found only when someone mines next to one (the game stops to tell you). Diamond ore can only be mined with an **iron pickaxe**; with less the stuck list says so. Once found, diamonds join the Bring back list (at the bottom, marked New) so you can rank them. Three diamonds and two sticks make a **diamond pickaxe** or **axe** at the bench, the best tools there are, and the toolsmith keeps a diamond spare when there are enough.
- **Gold, gravel and obsidian.** Deeper still, the old caves has **gold ore** (from level 2), **gravel** (from level 3) and **obsidian** (from level 5, beside a glowing lava pool nobody can walk into). Gold smelts at the fireplace with coal into gold ingots. Gravel sometimes gives a **flint**; a flint and an iron ingot make **flint and steel** at the bench. Obsidian can only be mined with a **diamond pickaxe**. All of them show up on the level's report and the Bring back list once someone has seen them.
- **Lapis and redstone.** From level 3 down, the old caves also holds **lapis ore** and **redstone ore**, in plain sight in the rock. Both need an **iron pickaxe** or better, and a block gives 3. They show on the level's report and the Bring back list once someone has seen them. Lapis is the common cost of enchanting; redstone powers the automation devices that come later.

**Packing.** **Start packing** doesn't send anyone yet. Residents with Haul on carry the meals and spare pickaxes to the board, where they stack up as crates. The party finishes what they're doing and helps get ready before they wait at the board: they carry meals and spare pickaxes to it too, and when there's none yet but a cook's, a toolsmith's or a crafter's work is queued for it, they lend a hand at the fireplace or bench. Only when there's nothing left they can do do they stand at the board, and they leave it again to carry something the moment it turns up. The planner shows what's packed and who's there, and the stuck list says what it's waiting for.

**Depart** sends them off once everything is packed and everyone is at the board. From then on they're out of village work. The board can plan only one expedition at a time. **Call off the expedition** before departure unpacks everything, and the supplies are hauled back to the stockpile.

**The road.** The party carries the packs to the signpost on the east edge of the village, then walks the **road to the mine**, a long strip of a map of its own (see below). Switch to it to watch them, or click the signpost to see who's on it and how long they have left. They don't work on the way, and they can eat from the packs if they get hungry. At the far end they go into the mine.

**At the mine** the party works by itself. It marks the blocks of what it was sent for, nearest first, mines them, and carries what it mines into its packs by the entrance. It eats from the packs, leaving the food for the walk home unless you chose Spend it. A broken pickaxe is swapped for a spare from the packs. You can mark more blocks with Gather while you're looking at the mine. The panel under the party line shows each member, the packs, the meals and how close they are to the target.

**Coming home.** The party heads home by itself when its return policy is met: the target reached, the packs full, or the food running low. You can also choose **Call the party home** at any time: it's in the bar under the tallies while you're looking at the mine, and on the board and each party member's panel. Back at the signpost, they set the cargo down and it's hauled to the stockpile before anything else. A report says what came back, what it cost and who was hurt, and the board shows it until the next expedition.

**Hazards.** Once someone has been to the old caves, its report lists the dangers:
- **Loose ceilings** over a few blocks, drawn with cracks. Mining one can bring it down on the miner. The party never marks these by itself; it's your call.
- **A ledge** in the dark tunnel to the deepest part, where someone can fall.
- **Dark tunnels**, where work is slower.

**Injuries.** An injured resident wears a white bandage, walks and works slower, and can't mine. Someone **seriously hurt** can't work, and the game stops for you to choose: **Retreat** (everyone heads home now) or **Press on** (they wait at the entrance while the rest keep working). Ada can be hurt, but never seriously. At home, the hurt rest in their own bed until they've healed: 2 minutes for an injury, 5 for a serious one, and slower without a bed of their own.

**The discovery.** There's something else in the old caves. When the party finds it, the game stops with three choices, each with its cost: **Keep mining**, **Investigate** (someone spends time and pickaxe uses surveying it, and you can send parties for it from then on), or **Mark it and return later** (the party heads home now). The find is remembered either way.

**Deeper levels.** At the far end of the old caves, a heavy wooden door is set in the rock, with a block of stone in front of it. **Dig to the door**, in the party's panel, marks the way. When someone reaches it, the game stops: **Go down now** (the door opens and the party works the level below instead), **Mark it for later** (the party heads home now) or **Keep mining here**. Every level has a door at its far end to the next one, and each stretch of depth has its own **underground biome** with its own rock and floor colours, named on the site report: the cave mouth (the old workings, level 1), the **dripstone cave** (levels 2 and 3), the **flooded cavern** (levels 4 and 5) and the **deep cave** (level 6 and down). A biome is a look for now; the hazards and ore are the same. and every floor is laid out differently: a winding cave, a hall of pillars, a maze of tunnels, a cavern split by a stream, a field of rubble. Deeper levels have more coal and iron, but they're darker, and cave-ins and falls are more likely. Once there's more than one level, the planner has a **Work level** row, and the site report lists every level with what's left and its door. The party walks down through each level above to get there, and carries its cargo back up the same way. A level's ore never comes back once mined.

## The meadow

The **meadow** is a short walk west, past the signpost on the village's left edge: open grass around a pond, with trees, a few old fences, and herds of sheep, cows and pigs. Plan a trip there from the board's Location dropdown, for wool, leather or meat. No spare pickaxes are needed.

The party carries the packs to the west signpost and walks the **road to the meadow**, a plain strip of its own map, about 15 seconds each way. It shows in the map switcher once the board is up, and you can switch to it to watch them go and come back. It has no obstacles and nothing to build on it. At the meadow they hunt the animals that give what they were sent for, nearest first, follow them as they wander, and pack the drops. Once they have enough, they pack anything else lying about, such as the leather from the cows they hunted for beef. A full party brings back as much as its packs hold. You can mark more animals with Hunt while you're looking at the meadow.

**Hazards** there are mild: an **angry bull** can hurt someone hunting a cow, and the **pond bank** is slippery. Neither injury is ever serious.

Each kind of wild animal grows back on its own, a few minutes at a time, up to the herd the meadow started with.

**Pens.** While you're looking at the meadow, **Paint ▸ Pen** drags out a fenced pen, from 4×4 to 8×8 with its fences, on open grass. It holds one animal for each cell inside, and its gate faces the way in. A party builds it with sticks from its packs, one stick a fence: the planner offers **Sticks for fences** and fills in what the pens need. Start a drag on a pen, or use its panel, to take it down.
- **Gather ▸ Lead to a pen** marks animals with a blue loop. The party walks each one into a finished pen with room.
- **Breeding:** the party feeds two grown animals of a kind in a pen a wheat each, from the **Wheat to feed pairs** you packed. A heart shows over them, and half a minute later there's a lamb, calf or piglet. The pair can be fed again after 5 minutes. Young ones are smaller, grow up in 4 minutes, and can't be hunted till then. All of this goes on whether or not anyone is there.
- **Tend the pens** is an objective of its own: the party builds, leads and feeds, then hunts only the penned animals over the number you choose to keep of each kind, and packs their drops.
- On any trip to the meadow, the party builds the pens and leads and feeds before it hunts, and never hunts penned animals for its objective. Wild animals regrow apart from the pens.

## The Nether fossil

A fourth route leaves the portal landing, through a new gap in its **west** wall: **scout** it like the others (the Scout objective lists it), and it reveals a **fossil ridge**, a bone-white dig in the Nether. Once it's scouted, a **Gather** mission can go there as well as to the quartz site. The ridge holds eight blocks of **Nether fossil**, each giving 2 bone, with a little quartz and glowstone, some lava to walk round, and a magma cube on the way. A village whose Nether you set up before this keeps its landing and gets the gap opened when it loads.

## The bastion remnant

A fifth Nether route leaves the landing through a gap in its **west** wall, lower down than the fossil's. **Scout** it and it reveals a **bastion remnant**, a hostile stronghold of the piglins. It is **fight only**: there's no bargaining (the piglin camp is the one that trades). Five **piglin brutes** stand in its halls and **come for anyone who walks in**, and they're tougher than the camp's piglins, so send Guards. A **Gather** mission goes there once it's scouted. It holds five blocks of **gold ore** and three **chests**, each with an enchanted book, and a brute drops gold ingots.

## The boatyard

**Build → Boatyard** (16 planks, 4 logs and 4 sticks, once the coast is open) builds the party's boat. It's needed for places **out on the sea**: a party sails from the dock along the **sea road**, a longer trip (about 25 seconds each way) than the meadow's walk, drawn as open water with the boat's deck. The planner says "Build a boatyard first" until one stands. The first three coastal places (buried treasure, a shipwreck, ocean ruins) are still walked. The **ocean monument**, found by a later coastal survey, is the first place that has to be sailed to: a prismarine hall far out, held by **four guardians** (so send a Guard), with gold and two chests.

## The coast

A new village has a **sea** along its south edge: three rows of water. It can't be walked, built on, farmed or made a stockpile, and the south edge can't be claimed, so the village grows north, east and west. A village founded before this keeps its land and has no sea.

Once the expedition board is built, **Build → Dock** (12 planks and 4 logs) lays a dock from the beach out over the water. There's only one, it can't be moved, and its far end is where a coastal party leaves from and comes home to. With a dock, the Cartographer can survey the **south and south-west sectors**, which find only coastal places (**buried treasure**, a **shipwreck** and **ocean ruins**, in that order); the other sectors find only places on land. Coastal trips work like the other structures: pack pickaxes and meals, mark what you want back, and the party digs from its packs. The ocean ruins' lapis wants an iron pickaxe. The trip itself is a walk along the same strip as the meadow's (about 15 s each way) for now: there are no boats yet.

## Another village

A small village of its own folk, to the west by the meadow's road. It's friendly: no guard needed, and nothing there to fear. The party digs a little coal, and **one villager is invited home** on each visit: they walk home behind the party, and **take a free bed** like any traveller (the planner warns when there's no free bed). It adds to the travellers who walk in on their own; it doesn't replace them. There are only **four** villagers, so it's four visits' worth. There's no trading yet.

## The End

Dig the **portal frame** in the stronghold (see above) and **the End** appears on the expedition board: a floating platform of pale stone, reached by the road to the old caves. It is **a fight and a commitment**: send guards with armor and swords, and expect more than one trip. **The dragon** (90 health, always after the party) **keeps its wounds between trips**, so a retreat leaves it hurt. There are edges on the platform; a fall costs the trip's supplies and injures, never a life. With the dragon down, **three bridge stones** show on the platform's east side: ask for End stone in the plan and dig the last one, and the bridge out to the islands is laid. Then an **End city** (towers, chests, gold and lapis, with guards) and an **End ship** (a hold with chests and a hostile crew) join the board. Beating the dragon is a reward that carries on, not an ending.

## Structures

After the old caves and the ruined portal, each further **Cartographer's survey** that succeeds finds the next **structure**: a desert well, a desert temple, a jungle temple, a fossil site, some trail ruins, a geode and **another village**, in that order. A found structure gets a red pin on the world map and a row on the expedition board, with what's said of it, what it holds and the walk there.

All of them work like the old caves: pack pickaxes and meals, mark what you want back, and the party digs from its packs. What's different is where they are, what they hold and what goes wrong:

| Structure | Way there | Holds | Danger |
|---|---|---|---|
| Desert well | west signpost, the meadow's strip (about 15 s) | gold ore, stone, a chest's enchanted book | old stone can come down |
| Desert temple | west | gold ore, two chests behind stone | old stone |
| Jungle temple | east signpost, the road to the mine (about 30 s) | redstone, lapis, a chest's book; **needs iron pickaxes** | trap rooms: old stone and ledges in the dark |
| Fossil site | west | coal, flint | old stone |
| Trail ruins | west | flint, four chests' books | old stone |
| Geode | east | lapis, gold ore; **needs iron pickaxes** | old stone |

Their rooms are lit only near their torches, and a digger can fall from a ledge in the dark.

**Places with creatures.** Further surveys find structures with zombies, skeletons or spiders inside: a **dungeon**, an **igloo cellar**, a **swamp hut**, a **pillager outpost**, some **trial chambers**, a **woodland mansion**, a **stronghold** and an **abandoned mineshaft**. When the last creature in the **stronghold** is down, a **portal frame** shows in its wall: ask for the End stone in the plan and dig it, and the party has found the way to the End (there is nowhere to go yet). They work like the others, but the creatures **come for the party** and the plan fights by default, so send someone who can fight (a Guard with a sword, or Ada). The planner warns when no one can, and the place's report lists what's inside. The party digs while the guards deal with what comes.

| Structure | Way there | Holds | Inside |
|---|---|---|---|
| Dungeon | west | coal, two chests | 2 zombies, a skeleton |
| Igloo cellar | east | flint, coal, two chests | a zombie |
| Swamp hut | west | coal, a chest | 2 spiders |
| Pillager outpost | east | gold ore, three chests | 3 skeletons |
| Trial chambers | west | gold, lapis, redstone, chests (**iron pickaxes**) | zombies, skeletons, a spider |
| Woodland mansion | east | gold, lapis, redstone, chests (**iron pickaxes**) | 2 zombies, 2 skeletons, a spider |
| Stronghold | east | gold ore, three chests | 2 skeletons, 2 zombies |
| Abandoned mineshaft | west | coal, flint, three chests | 3 cave spiders, a ledge in the dark |

## The road to the mine

The road between the village and the old caves is a map of its own: **Road to the mine** in the map switcher, once the expedition board has word of the mine. It's split into six segments, from the village edge to the slope below the mine.

**Surveying.** At first, only the segment by the village is known, and the rest is fog. The first party to walk the road reveals it as they go. After that, the **signpost** (in the village, or at either end of the road) shows the route: each segment with its length, its terrain and anything in the way, and how long the walk takes. The expedition planner uses that estimate too.

**Obstacles:**
- **The stream.** People wade across, slowly. **Build the bridge**, on the signpost's panel, places a plank bridge (12 planks). Residents with Build on carry the planks out from the village and build it. After that there's no more wading, and track can cross.
- **The rocky cut.** Three boulders stand on the line. **Clear the cut** marks them, and stonemasons (and Ada) walk out with their pickaxes to break them. You can also mark them yourself with Gather while looking at the road.

Residents who go out to work on the road walk back to the village when they're done, or when they get hungry.

**Rails and minecarts** are made at the bench from the old caves' iron: 6 iron ingots and a stick make 16 rails, and 5 iron ingots make a minecart. Both are Craft work.

**Planning the line.** Once the road has been walked, **Plan the line** on the signpost's panel shows what it would cost: the rails it takes (2 a segment), how many are on hand, the iron to craft the rest, and about how much time a round trip would save by cart. **Lay track** puts a track blueprint along every segment. Track is laid from the village end outward by the **track crew**, residents with Build on. They carry rails out to a **railhead** pile at the road's village end, then from there to the segment being laid, which fills in rail by rail. The stream's segment waits for the bridge, and the cut's for its boulders to be cleared. The stuck list says what the track needs: more rails, the bridge, the cut, or someone with Build on.

**Stations.** **Build the village station** and **Build the mine station** (6 planks and 4 cobblestone each) put a platform beside the line at each end. Once the village station is built, a minecart from the village is hauled out and parked there. Select a station to see how much of the line is laid, where the cart is and what's on its platform.

**Riding.** When the cart waits at the village station, both stations are built and the cut is clear, the next party rides. They get in at the road's end, ride the laid track fast, and push the cart at walking pace where there's no track yet. Coming home, their cargo is loaded into the cart at the mine and unloaded onto the village platform, faster than unpacking by hand at the signpost. Haulers carry it to the stockpile from there. With the whole line laid, the cart also adds 20 to the party's packs. The report says how long they spent on the road and how much time the cart saved. Mining at the old caves is no faster.

**Unpacking.** A party coming home on foot unpacks at the signpost, two items a second each, before it goes back to work.

## The Nether

Once the old caves has given obsidian, a portal leads to the Nether. Everything here is planned at the same expedition board.

- **The Nether portal.** Once obsidian has come home, the Build menu offers a **Nether portal**: a frame of 10 obsidian, with room in front for a party to gather. Builders carry the obsidian in and build it. A finished frame stays dark until someone lights it with **flint and steel**, which is put back with a use fewer. A lit portal shimmers violet. If it's stuck, the list says what it needs: "Portal frame needs 6 more obsidian" or "Needs flint and steel to light".
- **The Nether landing.** Once the portal is lit, the expedition board lists **Nether: portal landing**. Plan a trip to it like any other: the party packs on the staging area in front of the portal, walks through it, surveys the landing's three landmarks and comes home the same way. The board can plan one Overworld trip and one Nether trip at once. If the portal goes out while the party is through, a flint and steel in their packs relights it; without one they wait for the village to light it from this side. The landing is hot and red, with lava pools nobody walks into. It has **hazards**: stepping beside lava can burn someone, a patch of fire sets them alight (they step off it, and the burning stops a couple of seconds later), and a ledge can drop them. Residents go round the heat when there's a way. A burn is an injury like any other: they work slower and can't mine, and a serious one stops the game to ask whether to retreat. The stuck list says "Burned" when it was fire. The site report lists the hazards once someone's been there.
- **Guards.** **Guard** is a job on the Jobs board, with no workstation: a guard hauls at home and fights on expeditions. Craft an **iron sword** (2 iron ingots and a stick) and a guard takes it and keeps it; the toolsmith keeps a spare. An **iron chestplate** (8 iron ingots) turns aside more injuries than leather. If a guard is in the party with no sword to hand, the planner says "No sword for Bram".
- **Fights.** Creatures live on the Nether's maps, never in the village: **magma cubes** (hostile) and **zombified piglins** (neutral until hit) on the routes, and **skeletons** and **blazes** in the fortress. They come for people they notice. Guards (and Ada) fight them on their own and gain practice for each one brought down; everyone else moves away and goes back to work. A hit is an injury like a fall or a burn: armor turns some aside, and a knock-down stops the game to ask about the retreat. Nobody dies. By default the party avoids combat except in self-defense. What a creature drops (magma cream, bones, blaze rods) joins the Bring back list. The stuck list says "Nether party: fighting" while it goes on.
- **The shelter and cache.** The first Nether trip carries cobblestone and planks as well as meals, and the party builds a **shelter** on the landing before it comes home. Nobody lives there. Injured residents at the landing rest in it (slowly, like a resident with no bed). The planner's **Meals for the cache** sets aside meals the party leaves in the shelter; a later party that has run down its food eats from the cache and stays on instead of heading home. The site report shows what's in the cache, and the stuck list says "Shelter: needs 2 more planks" or "Cache: empty".
- **Scouting.** Three ways lead out of the landing, marked by posts at its edges: to the quartz site, the piglin camp and the fortress. They show as unknown until a party **scouts** one: plan a scouting trip, and the party walks the route to its far end, revealing it segment by segment with its lava, ledges and creatures. A scouted route's site becomes known. Posts turn yellow part-way and blue when done.
- **Objectives.** A Nether plan has an **objective**, picked in the planner: **Survey** (the first crossing), **Scout**, **Gather**, **Trade**, **Build**, **Fortress** or **Rescue**. Only places an objective can use are offered, and one with nowhere to go is greyed out, with the reason on hover ("No site to gather from: scout the route to the quartz site first"). Under the objective the planner tells you what's known of the dangers, the risks (no sword, no flint and steel for relighting the portal) and when the party comes home. Gather, Trade and Fortress each offer their site once its route is scouted.
- **The quartz site.** Scout the quartz route and the **Gather** objective offers the quartz site: a party crosses the landing, walks the route to the site, mines **nether quartz** (with a pickaxe) and **glowstone** (by hand), and comes home the same way. The site report shows what's left, which runs down as it's mined and doesn't come back.
- **Trading with the piglins.** Scout the piglin route and the **Trade** objective offers the piglin camp. Take **gold ingots** (from the deeper mine, smelted at the fireplace) and the party walks to the camp and trades down a **fixed table** shown in the planner and the site report: gold for obsidian, string, flint and fire resistance, the same every time. The rule is shown too: **piglins turn hostile if anyone in the party strikes one.** If it's broken they fight, and the trading stops. The report lists what was traded.
- **The fortress.** Scout the fortress route and the **Fortress** objective offers its entrance: nether brick halls with blazes and skeletons, so take guards (the planner warns without one). Blaze rods and bones they drop come home as cargo. At the far end is a **salvage chest** beside a sealed way deeper: the game stops once, and you choose to take the salvage and return, or take it and press on to clear the halls. The salvage can only be taken once; the way deeper stays sealed for later.
- **Stranded, and rescue.** Nobody dies in the Nether. A party that can't go on (its provisions gone, the portal dark with no flint and steel, or everyone seriously hurt) shelters and the game stops to tell you what's at stake. A **rescue window** of four minutes counts down in the expedition panel, with the party's supplies. Press **Plan a rescue** and send a party with provisions: it can set out even when both parties are out. If it reaches them in time, everyone comes home with their cargo. If not, the stranded party walks home on its own, slowly and hurt, and leaves its cargo and spare tools behind where they stood; a later trip can pick them up.
- **The Nether line.** Once the quartz route is scouted, the **Build** objective offers **the Nether line to the quartz site**. A party carries rails, planks, cobblestone and a minecart (set with the planner's steppers), builds a station at the landing, bridges the lava channel and the gap, lays track east, builds a station at the quartz site and parks the cart. The planner shows what's still to build and the time it saves. It can take more than one trip. If a bridge's planks are missing the stuck list says "Track: needs the lava channel bridged first". When it's done parties ride it both ways, faster, and safe from the creatures and lava beside the way; mining at the site is no faster.

## Enchanting

- **Enchanted books.** Each names one enchantment: Efficiency, Unbreaking, Protection or Fire protection. They turn up in the **fortress salvage** (Protection and Fire protection likelier), in **chests** in the deep mine from level 3 (Efficiency and Unbreaking likelier; any pickaxe breaks one open), and on the **piglins' table** (Efficiency 8 gold, Unbreaking 6). The first book you find stops the game to say what it teaches. Bring one home: an enchanting workshop learns its recipe for good.
- **The enchanting workshop.** Once a book has been found, the Build menu offers an **enchanting workshop**: 4 obsidian, 2 diamonds and 6 planks. **Enchanter** is a job on the Jobs board (Ada can do it too). An Enchanter carries a book from the stockpile to the workshop, which **learns that recipe for good** and uses the book up; a second copy of the same book isn't carried. Select the workshop to see which recipes it knows and what each costs. If no one has the job, the stuck list says so.
- **Enchanting.** Select the workshop: each recipe it knows lists the items in the stockpile it can go on. Click one to order it. An Enchanter fetches the item, the lapis and the ingredient, works it, and the enchanted item ("iron pickaxe of Efficiency", with a violet spark) comes out keeping its wear. **Efficiency** (2 lapis, 1 quartz) goes on axes and pickaxes; **Unbreaking** (2 lapis, 1 iron ingot) on tools, swords and armor; **Protection** (3 lapis, 2 iron ingots) and **Fire protection** (3 lapis, 1 magma cream) on armor. One enchantment to an item, and no rerolls. Residents prefer enchanted tools, and a party's packs can carry them. Efficiency makes a tool work 30% faster (on top of skill, and quite apart from any track), Unbreaking halves wear, Protection cuts creature injuries by 30% for each piece worn, and Fire protection halves harm from fire and lava. Each shows on the item's name: "Iron pickaxe · Efficiency (mines 30% faster)".

## The portal line and the redstone chain

- **The portal line.** Once the portal stands, the Build menu offers a **portal station**: 6 planks and 4 cobblestone, within a few cells of the portal. It reserves room for a freight loader. Then plan a **Build** trip to **the portal line from the landing**: the party carries 6 rails (and 6 planks and 4 cobblestone for a landing station, if there isn't one) and lays the track from the portal's far side to the station beside the shelter. The Nether line shares that station. A finished line is ridden: parties cross the landing faster.
- **The freight cart.** With the portal line finished, select the portal station and **Order a freight cart**: a hauler brings a minecart from the stockpile and parks it there. It carries goods, never people, through the portal to the shelter's cache (60 items at most) and comes back empty. **It never leaves without your approval**: press **Approve departure** when it's loaded. The stuck list says why it waits: "waiting for approval", "the portal is unlit", "the cache is full". You can see it run along the rails with its load stacked on it.
- **Redstone devices.** Once the portal station is planned, the Build menu offers a **cache sensor** and a **condition** (2 redstone dust, 1 quartz and 2 cobblestone each). A sensor reads the Nether cache from the village and is on while an item (meals, iron ingots, planks, cobblestone) is **below** a threshold you set with − / +. A condition passes a signal along only while a fact holds: the portal is lit, the freight cart is home, or the loader is idle. Select a device to see whether it's **on or off and why**, for example "On: Cache food 6 < 10, and the portal is lit". Its panel has **Wire to the …** buttons: a resident with Build on lays redstone dust from one device to the other (4 cells to a dust), and the signal runs once every cell is laid. **Cut** takes a line up. Press **O** for the redstone overlay: the world dims and the devices and dust stand out.
- **The freight loader.** With the portal station built, the Build menu offers a **freight loader** (3 redstone dust, 1 quartz, 4 cobblestone) on the station's reserved plot. Its panel holds the **freight list** (10 bread and 2 iron ingots to begin with; − / + change it, up to 30 items). Wire a condition into it: while it is powered and a freight cart waits at the station, residents carry the list from the stockpile onto the cart, and the loader turns on to say "loaded". Then approve the cart's departure. If it can't finish, the stuck list says why: "Loader: needs 6 more bread", "no freight cart at the station", "no one with Haul on".
- **The dispatcher.** A **dispatcher** (2 redstone dust, 1 quartz, 2 cobblestone) stands within a few cells of the portal station. Wire the loader into it. When the cart is loaded it **asks you to approve** the trip: a toast, and a line in the stuck list. The game does not pause. Select the portal station and press **Approve departure** to send the cart, or **Decline: unload it** to put the goods back in the stockpile (the chain then waits for the cache to recover before asking again). A whole chain: cache sensor (meals below 10) → condition (the portal is lit) → loader → dispatcher.

## New residents

A traveler arrives about 45 seconds after a house with a free bed is finished, one per free bed. A house is only free once its bed is built, so wool is what lets the village grow. After Tomas come Mira, Jonas, Elsa, Bram, Ines, Otto and Lena.

## When something stalls

Anything that can't go on gets a **yellow flag** on the map and an entry in the **stuck list**, with the reason in plain words, such as "Walls need 4 more planks", "Needs a pickaxe", "No one does Build" or "Starving: no food stored".
- Click an entry, or press **N**, to go to it.
- The entry that's been stuck longest is at the top.
- A standing order that's only short of materials, like the toolsmith's spare, goes in a dim **waiting** line instead, without a flag. So does an expedition that's still packing. It's advice, not a blocker.
- The **Stuck** tab hangs below the top bar at the right and is always there. It shows a count, with a yellow flag when something can't go on, and blue when only a choice is waiting for you. Click it to open the list under it, and again to close it. The list never opens by itself, and it lies over the expedition planner and the other panels instead of pushing them aside.
- A choice the game is waiting on you for, such as a loaded freight cart asking to leave, is not stuck. It gets its own **Needs you** section at the top of the list, with the buttons that answer it right there (**Approve departure**, **Decline**), in blue and with no flag on the map. The same line in the building's own panel is dim for the same reason.

## Controls

**On a controller (the Steam Deck).** **A** is the left click, **X** the right click and **B** is Esc. The **left stick pans**, the **right stick moves the cursor**, and the **triggers zoom**. The rest are ordinary shortcuts on buttons: **Y** Gather, **LB** Build, **RB** Craft, **Start** the menu, **Select** the world map, **L3** pause, **R3** the next resident, **Steam** switches between the village and a site, and the **D-pad** pans. On the Controls page, **Button** beside an action waits for a new controller button (B cancels; A, B and X can't be changed). Every order the keyboard reaches is on a menu you can open and click with the cursor.

Every key can be changed on the menu's **Controls** page. Esc and the mouse can't be changed.

| Key or mouse | Action |
|---|---|
| E / Z / B / C | Gather menu, Paint menu, Build menu, Craft panel |
| 1 to 9, with a menu open | Pick that row |
| Q E R Z X C V, with something selected | The selection panel's buttons, in order (see below) |
| 1 to 9, with a list open | Pick that entry (a job, a tool to equip) |
| X / G / P | Mine, Hunt, Farm plot, directly |
| T / H / K | Place a crafting bench, a house or a fireplace (every other building, the expedition board included, has no key by default, but you can set one on the Controls page) |
| R | Turn a building while placing it |
| Shift-drag / Alt-drag with Mine | Mark trees only, or boulders only |
| Click | Select a resident or anything else |
| Shift-drag | Select several residents |
| Right-click a tree, boulder or animal | Its orders, in a ring: click one, press 1–4, or drag to one and let go. Esc closes it |
| Tap a tree (touchscreen) | The same ring: tap an order, tap the middle to select the tree, or tap outside to close it |
| Right-click the ground | Walk the selected residents there |
| Shift + right-click | Queue an order after their current one, skipping the ring |
| J | Village book, on its Jobs page |
| F / N | Next resident, next stuck item. The camera goes there and the spot blinks yellow for a moment, over any trees |
| Y, held | See through every tree |
| Tab | Switch between the village, the old caves (and its levels), the road to it and the meadow, once they're known |
| Drag, W A S D, arrow keys | Pan |
| Mouse wheel, + / − | Zoom |
| Space / ~ | Pause or resume, pause |
| 1 / 2 / 3 | Game speed |
| Skip button | Skip ahead: run about 12× faster until something needs you |
| Esc | Close whatever is open, or open the menu |
| M / ? | Menu, Controls |
| I | Show or hide the minimap |


| O | Show or hide the redstone overlay |

The **gear** at the top right, at the end of the speed buttons, opens the same menu with a click. Its tooltip shows the menu key (M unless you've changed it), and Esc always works too.

**Panel keys.** When something is selected, the first seven buttons in its panel each show a small key: **Q E R Z X C V**, in the order the buttons appear. Click a tree and press **Q** to mark it for chopping, and **Q** again to cancel. A key that opens a list, such as a resident's job, then lets **1 to 9** pick an entry (and the speed keys wait). Buttons that remove something, like a farm plot's, arm on the key and act on the same key again; any other key puts them away. The selection stays after a key, so you see the panel change. With nothing selected these keys keep their usual meanings (**E** gather, **Z** paint, **X** mine, **C** craft), **F** still cycles residents, and **Esc** clears the selection. The panel keys can be changed on the Controls page, under Selection.

You can still give orders while the game is paused.

**Skipping ahead.** The **Skip** button beside the speeds runs the game about 12 times faster until something needs you: a choice, a message, a new problem in the stuck list, a freight cart that newly needs your say, or a party setting out or coming home, or ten game minutes with none of those. It then drops back to the speed it had and says why it stopped ("Skipped ahead 3:20: there is a message."). Picking a speed, pausing, or opening the menu ends it.

## Saving and settings

The menu (the **gear** at the top right, or Esc) has five save slots. A save made during the founding is labelled with the next step. After the founding, it's labelled with facts about the village, such as "4 residents, 3 houses, 18 meals".

**Autosave.** The game also saves itself, to a file of its own that never takes one of the five slots: every 5 minutes of play, when a party sets out or comes home, when you choose **Start over** or **Quit**, and when you close the window. **Load game** lists it as **Autosave** above the slots, with when it was made. A game younger than 2 minutes isn't autosaved, so a new game never replaces your village's autosave. Pausing stops the clock, since nothing changes. (In the browser the window closing can't be caught, so the 5-minute and party saves are what you have there.)

**Interface size**, on the menu, sets how big the panels and their text are drawn: 90, 100, 115 or 130%. It's saved along with your key bindings. On a screen as small as the Steam Deck's (1280x800, or 800x1280 upright) a first launch starts at **130%**, so the text is readable at arm's length; your own choice always wins. Older saves keep loading as the game changes.

**Colours**, on the menu, cycles Standard, Colour-blind safe and High contrast. Colour-blind safe moves the reds, greens, blues and yellows to hues a red-green colour-blind player can tell apart (orange marks, a teal stockpile); High contrast brightens the text and makes the panels solid. The choice is saved with the interface size and shows the next time the game starts. Nothing in the game is told by colour alone: stuck flags carry a "!", the Food tally says "low", and a redstone device's panel says On or Off, with a raised stud on the block.

On a phone the menu fills the screen at a readable size, whatever the interface size, and scrolls if it doesn't fit. The rest of the interface is still laid out for a bigger screen.

**Full screen.** In a browser that allows it, the menu's **Full screen** button, beside Interface size, fills the whole screen. Choose it again, or use your browser's way out, to leave.
