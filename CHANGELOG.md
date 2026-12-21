# AndoMaps changelog

## 2.61
- Flight times now match your character. AndoMaps measures how fast your flight path actually moves on your next flight and uses that from then on, so Frequent Flier's 20% faster flights (and any other speed bonus) count when picking a route. Until a character has flown once, it uses the normal speed.

## 2.6
- Route to pins now works. On Forever the game's map pin stores its position differently from other clients, so AndoMaps never read it. This also fixes:
  - `/am pin` and the Map pin button.
  - The in-world marker showing the AndoMaps compass.
- Works with OpenMap: a pin you drop on OpenMap's map (Ctrl-click) starts a route there too, as long as OpenMap's "Follow new pins" option is on (it is by default).

## 2.59
- The pointer around the compass badge now shows. It used the minimap arrow art, which draws nothing on Forever, and sat under the badge. It now uses the game's own navigation-marker arrow, drawn above the badge.
- The flight path popup showed a stray backslash-n between "This trip now" and "With them"; they're on two lines again.

## 2.58
- The grey "Where to?" hint now stays in the empty search box while you're typing in it, not only when it's unfocused.

## 2.57
- "Route to pins" moved into the row with the other checkboxes, so the window is back to its smaller size.

## 2.56
- The Teleports checkbox is gone. Mages use their teleports whenever they have the runes for them.
- With no runes, the route goes without teleports, and chat says how much longer that takes, e.g. "No runes in your bags: this trip takes 4m 10s longer than casting Teleport: Stormwind would." The status line also says "no runes for teleports".

## 2.55
- Route to pins: drop a pin on the world map (Ctrl-click) or click a pin someone shared in chat, and AndoMaps routes there by itself, no typing needed. It's on by default, and the new "Route to pins" checkbox in the window turns it off.

## 2.54
- With no route, the window folds down to the search box, the buttons and the settings, without the big help panel. The list opens again as soon as you pick a destination or press Dungeons or Raids. The top edge stays put.

## 2.53
- Bigger arrow around the compass badge.

## 2.52
- The on-screen arrow is restyled after the game's navigation marker. It's now a round AndoMaps compass badge with a small gold arrow circling it toward the next stop. The arrow is green when you're heading straight at it and red when it's behind you.
- For flights, boats and other rides, the badge shows that step's icon, cut round inside the gold rim.

## 2.51
- The game's in-world marker now guides you along the route, showing the AndoMaps compass in place of the default icon. The game still draws the gold edge arrow and the distance under it.
- The "Map pin" option is now called "Marker" and is turned on for everyone once. Turn it off in the window if you'd rather keep your own map pin.
- Quests, your own pins and your corpse keep the game's usual icon.

## 2.5
- Your route now shows under the quest tracker, like a block of the quest log. It sits under Questie's list when Questie is on, otherwise under the game's tracker.
  - The header shows the time and walking distance left.
  - Each step has its icon and time; the current step is highlighted and counts down the yards to go.
  - Click a step to jump to it, click the header to collapse it, and right-click the header to open the AndoMaps window.
  - Shift-drag the header to move it anywhere; Shift-right-click puts it back under the quest tracker.
  - `/am tracker` hides or shows it.

## 2.47
- City of Dalaran's dungeon entrance is now at its real spot in Silverpine Forest (69.3, 45.6).

## 2.46
- Teleport: Dalaran now lands you at Dalaran's main gate (19.7, 73.2 in Alterac Mountains).
- New `/am pos` command: prints your exact position, so you can report a spot that's off.

## 2.45
- When you're walking a step and enter a new zone or area, the route is planned again from where you are. This stops the arrow pointing back at a waypoint you went past or around (reported on the way to Dalaran). It happens at most every 5 seconds, never during flights, boats or other rides, and quietly keeps the old route if the new plan fails.

## 2.44
- Routes now work from inside dungeons and raids. The game hides your position there, so AndoMaps plans from the instance's entrance. The first step tells you to leave by the entrance, and the arrow picks up as soon as you're outside.
- If the route starts with your hearthstone or a teleport, there's no need to walk out first, so that step is skipped.

## 2.43
- Listed under an "Ando's AddOns" header in the AddOns list.

## 2.42
- The flight path popup's buttons match the new journal-style buttons.

## 2.41
- Closer to the Dungeon Journal look:
  - Flat dark buttons with bronze edges and gold text instead of red ones.
  - A dark search box with a magnifier.
  - A centred title and a gold divider line.
  - Each step in the list is its own framed bar, and the current step is edged in gold.

## 2.4
- **New look in the style of the Dungeon Journal:** the AndoMaps window now has the stone background and gold border, a title bar with the compass and a gold title, and a brown parchment panel behind the route list. The search suggestions match it.
- `/am fptips test` shows the "get this flight path" popup, so you can see it without needing a route that triggers it.

## 2.31
- **Mages:** Forever's Teleport: Dalaran (Alliance, level 50) is used in routes. It's set to land at Dalaran's main door until the exact spot is checked.

## 2.3
- **Druids:** Teleport: Moonglade is used in routes when it's quicker, and the druid-only Nighthaven flight masters are part of the flight network.
- Every boat dock now uses its exact position from OpenMap's Forever data, and the Southshore, Mulgore and Zephras Isle docks have corrected map positions.
- Checked against Forever's data: all boats, zeppelins, airships and mage teleports are covered.

## 2.21
- The "get this flight path" popup has a new look in the style of the Dungeon Journal: a gold-bordered stone frame with a gryphon header and a parchment panel. It shows the trip time now and with the flight path, and how much quicker that is. It can be dragged, and Escape closes it.

## 2.2
- **Forever's new boats and airships are used in routes:**
  - Stormwind Harbor to Auberdine (Alliance), which with the Rut'theran boat makes Stormwind to Darnassus far quicker.
  - The Menethil boat's new loop: Menethil Harbor to Southshore to Auberdine and back to Menethil.
  - Steamwheedle Port (Tanaris) to Powderfuse Port (Riverglades).
  - Airships to Zephras Isle from Alterac Mountains and from Mulgore.
- These docks use the exact positions from OpenMap's Forever data.
- Airship steps get their own icon.

## 2.19
- The minimap button's icon sits dead centre in its gold ring, where Blizzard's own minimap buttons put theirs.

## 2.18
- New minimap button icon: the compass rose on a full blue face, framed by the minimap ring, instead of a smaller round compass sitting off-centre inside it.

## 2.17
- The world map button sits further in from the map's right edge, clear of the carved border.
- **Shift+drag** the world map button to move it anywhere on the map; it remembers the spot. Shift+right-click puts it back.

## 2.16
- The world map button's shadow is centred, so the compass no longer looks lopsided.

## 2.15
- The world map button is now the AndoMaps compass on its own, with a soft shadow and a glow on hover, instead of a small emblem inside a minimap ring.
- Zeppelin steps show a zeppelin icon.

## 2.14
- Added this changelog. Each release now shows its changes on CurseForge and GitHub.

## 2.13
- First automatic release to CurseForge.

## 2.12
- The minimap button and addon compartment icon are now a simple gold compass.

## 2.11
- New AndoMaps logo and emblem icon on the minimap and world map buttons.

## 2.1
- Engineering transporters: the **Ultrasafe Transporter: Gadgetzan** (Gnomish) and **Dimensional Ripper - Everlook** (Goblin) are used in routes when they're in your bags and off cooldown.
- The Teleports checkbox now also shows for engineers carrying a transporter.

## 2.05
- Zeppelin steps get a zeppelin icon where the client has one.
- `/am icons` shows which flight, boat and zeppelin icons are in use.

## 2.03
- Boat steps show a ship instead of a spyglass.

## 2.02
- The "get this flight path" tip is now a popup: **Go get it**, **Not now** or **Don't ask again**. `/am fptips reset` brings dismissed tips back.

## 2.01
- Flights show a gryphon icon.

## 2.0
- **Flight path tips:** when a flight path you don't have would make a trip much faster, AndoMaps says so and offers to route you there.
- `/am missing` lists the flight paths you still need; the status line shows how many.
- `/am fptips` turns the tips on or off.

## 1.92
- Fixed: routes could never fly to Mount Hyjal or the Riverglades. Their flight paths now use their real names (Summit of Eternity, Tainted Foothills, Farholde Keep, Rog'mar).

## 1.91
- Blackmaw Hold and Shaper's Terrace are listed as raids.

## 1.9
- **Raids** has its own list.
- **Nearest bank and auction house:** the Bank and AH buttons, or type `bank` / `ah`.

## 1.8
- Added WoW Forever's new instances: The Hall of Thanes, Ruins of Lordaeron, Excavation Site: Wetlands, City of Dalaran, The Drowned City, Krol'dok Stronghold, Alcaz Prison, Blackmaw Hold and Shaper's Terrace.

## 1.7
- Mage city teleports and portals are used when they're faster.

## 1.6
- The world map button moved to the top right.

## 1.5
- Click the world map button, then anywhere on the map, to route to that spot.

## 1.4
- The window layers properly: click windows behind it to bring them forward, and click it to bring it back.

## 1.3
- The window can be resized by dragging its bottom-right corner.

## 1.2
- **Auto-fly:** picks the right flight at the flight master. Hold Shift to choose yourself.

## 1.1
- World map button and Alt+click routing; minimap button and addon compartment entry.

## 1.0
- First release: quickest routes by foot, flight path, boat, zeppelin, tram and Hearthstone, with dungeon and raid entrances, an arrow and a step list.
