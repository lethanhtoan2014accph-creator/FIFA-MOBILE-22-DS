# FIFA MOBILE 22 (DS) - fan-made homebrew, not affiliated with EA Sports
Status: Phase 1-2 scaffold. Card/OVR/tier logic and Spring Showdown event logic are tested on host;
the Nintendo DS build has NOT been compiled yet.

## Rules
Max card level 30, max OVR 100. Visual = event + OVR tier (60-69, 70-79, 80-89, 90-99, 100) + card type.

## Test logic on PC
g++ -std=c++17 -Iinclude tests/test_cards.cpp src/card_system.cpp src/card_visual.cpp src/event_system.cpp -o t && ./t

## Build .nds
Install devkitPro (devkitARM + libnds), then: export DEVKITARM=/opt/devkitpro/devkitARM; make
Output: FIFA-Mobile-22.nds (run in melonDS/DeSmuME or copy to SD).

## Models
Own FIFA 11 ROM is needed for models. Put it in extra/ and use tools/ndsls.py (list/extract).
No EA assets are included in this repo.

## EA SPORTS intro
Put your own FIFA 11 DS ROM in extra/ and run make: tools/extract_intro.py creates build/intro_assets.h
and the game shows the EA SPORTS logo at start (A, START or touch skips). Without a ROM the game starts
with no intro. The logo is never stored in this repo.
