# The game

Some bored gods are having fun at the expense of a kid, Quinpl, and threaten to turn him into a frog (the texts, in The texts). Each of the 52 stages is a closed room of block walls; you have to reach its door and press up in front of it.

## Stakes and walls

The game's tool is the stake (クイ). With button A (trigger 1 or SPACE) Quinpl throws the one in his hand in the direction of the stick (b02:8903); it flies 2 dots per frame and, if it hits a wall of tiles 0x50-0x6F, it sticks (b02:8BBD) for 60 frames. Stuck, it can be stood on: it is a step (b02:8CDB). And stepping on a stuck stake cracks the wall and, the second time, breaks it (b02:8EFD): that is how paths are opened. With button B (trigger 2 or GRAPH) he jumps (b02:879A).

There are five stakes, each with its uses when picked up (b02:9FA8) and its throw colour (b02:9FA3); the one in hand is chosen in the pause. Against enemies, a stake hitting them from behind stuns them (50 points, b03:A3A6); head-on it bounces.

## Items and marks

The stages hold items picked up on the way (b03:BCF5): more stakes of each kind, time, points, a life and the suit, which changes the player's drawings from 0 to 2 (b03:BDAB); with suit 2 a stake can stick on top of another (b02:8C05). Some are buried in the wall and come out when it breaks (b03:BC98). Stunned enemies sometimes drop one of the four marks (b03:B377, 200 points); with all four you go to the bonus stage (b03:B3E0).

## The pause

STOP opens a window with the items you carry (b02:99C0): the stick chooses and A picks (b02:9ED7). The fourth is &ldquo;leave the stage&rdquo;: it counts it as half cleared (b02:9F98).

## The clock, the lives and the second round

Each stage has a clock (b0:5BA8, one second every 0x60 frames); what is left, times 30, is the bonus (the BONUS &times;30 sign). You start with 2 spare lives (4 on the disk) and every 10,000 points give one (b0:5BDF). After stage 52 it starts again with the second round (0xE013): no clock, and another text at the end.

## The demos

The game has four demos (b0:441B), on stages 1, 15, 24 and 38. These GIFs are the cartridge playing by itself in our emulator; checked against openMSX on the player's position at each step (<code>tools/omsx_demos.tcl</code>). What they read as input has a story of its own (Curiosities).

| | |
|---|---|
| ![demo 1](imagenes/demo-0.gif) | ![demo 2](imagenes/demo-1.gif) |
| ![demo 3](imagenes/demo-2.gif) | ![demo 4](imagenes/demo-3.gif) |

## The bosses

Stages 10, 20, 30, 40 and 50 are boss stages, and 52 the final boss's (b0:529D loads its drawing from bank 0x16). Here each boss does its thing with its own code, 20 seconds with the player standing still (<code>tools/gif_juego.py jefes</code>; the rooms checked against openMSX's VRAM).

| | | |
|---|---|---|
| ![10](imagenes/jefe-10.gif) | ![20](imagenes/jefe-20.gif) | ![30](imagenes/jefe-30.gif) |
| ![40](imagenes/jefe-40.gif) | ![50](imagenes/jefe-50.gif) | ![52](imagenes/jefe-final.gif) |
