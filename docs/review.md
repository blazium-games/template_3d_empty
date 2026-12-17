# Review: Empty 3D (phase 2)

## What was missing or weak

- The opener was a flat grey void with no text at all. A new user saw nothing and had no hint that the empty root is intentional or what to add next; the only guidance was the "No current camera" error in the output panel.
- Rule feedback was invisible: F before Space, or a light outside 0 to 4, silently did nothing. Only the capture driver's captions explained it.
- scenes/stage.tscn was a grey box floor, a grey cube, and a flat colour background (no sky, no shadows). It did not show off what a lit 3D scene looks like.
- No sound, no font, no transitions, no pause indicator, no "Made with Blazium" line.
- README media links were relative (broken in the downloaded zip), there was no header, no credits, no publish section.

## What changed

- Opener stays an empty Node3D with no camera, by design. Its only child is `Welcome` (scenes/welcome.tscn): a Hub-coloured card (#231C37 panel, #AD41DE accent bar, m5x7 font) that says the root is empty on purpose and that the next step is to add a Camera3D and tick Current. It also lists the two example-stage steps with check marks, a notice line for every accept/reject, "Esc pauses", and "Made with Blazium". If a current camera exists, the card says so.
- Feedback: Space ticks the first line with a flash and a soft confirm tone; a locked gate names the failing rule (root not ready, or light energy outside 0 to 4) in red, shakes the card, and plays a quiet error tone; opening the stage plays a confirm tone and fades out.
- Project default clear colour is the Hub base colour, so the empty view is on brand instead of grey.
- Stage: procedural sky, ACES tonemap, SSAO, light glow and fog; sun with shadows (energy 1.5, inside the rule range); a 5x5 KayKit Prototype Bits floor; StageMark is now a prototype cube; a target stand, decorated pallet, barrel and two boxes as example props. The current camera sways slowly (scripts/stage_view.gd) and the scene fades in. A small note card names the scene. Sky reflections are off because KayKit's 0.4 roughness otherwise washed the colours out.
- Pause veil ("Paused / Esc to resume") in both scenes.
- Capture driver: m5x7 captions, DEMO_NO_CAPTIONS=1 switch for a clean header frame.
- README: absolute media URLs, header, publish section, credits. docs/engineer.md lists the new files. docs/.gdignore added.
- Rules, tests, MCP tools, node names (Opener, Follow, RigEye, SunLamp, Deck, StageMark) are unchanged.

## Still left

- The opener has no 3D content on purpose; the user still has to add the camera themselves (that is the starter's lesson).
- The OpenSound tone is cut slightly short by the scene change (the welcome card is freed); it is about 0.45 s of a 0.6 s tone.
- WASD / left stick are still mapped but unread, as before.
- Engine importer prints `ERROR: Parameter "t" is null.` once per KayKit .gltf on the first headless import (known 0.6.927 importer bug); the second import is clean and models render.
