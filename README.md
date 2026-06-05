# Typing Balloon Game - 8086 Assembly

DOS-style typing game written in 8086 assembly language. Balloons rise on screen with letters inside them, and the player types the matching key to pop the correct balloon before time runs out.

## Highlights

- 8086 real-mode `.COM` program with `org 0x0100`.
- Keyboard-driven gameplay using BIOS keyboard interrupts.
- Text-mode graphics using BIOS video interrupts.
- Difficulty selection with Easy and Hard modes.
- Light and dark visual themes.
- Score, timer, combo multiplier, pause/resume, restart, and exit flows.
- Decorative clouds, stars, balloon animations, splash screen, instruction screen, and game-over screen.
- PC speaker background music toggle.

## Tech Stack

- 8086 Assembly
- BIOS interrupts
- DOS `.COM` executable format
- DOSBox-compatible runtime

## Build

If using NASM:

```bash
nasm -f bin typing_balloon_game.asm -o typing_balloon_game.com
```

Then run the generated `.COM` file in DOSBox:

```text
typing_balloon_game.com
```

## Controls

| Action | Key |
| --- | --- |
| Pop balloon | Matching letter shown inside balloon |
| Pause | `Esc` |
| Toggle music | `9` |
| Resume | `R` |
| Exit to menu | `E` |

## Notes

This was built as a systems/programming project to practice low-level screen drawing, keyboard input, timer logic, pseudo-random spawning, and state management without a high-level game engine.

## Author

Muhammad Faizan Ali, BSCS student at FAST NUCES Lahore.
