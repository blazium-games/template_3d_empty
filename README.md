# Empty 3D

![Empty 3D](https://raw.githubusercontent.com/blazium-games/template_3d_empty/master/docs/media/header.png)

![Empty 3D screenshot](https://raw.githubusercontent.com/blazium-games/template_3d_empty/master/docs/media/screenshot.png)

[Watch the preview (MP4)](https://github.com/blazium-games/template_3d_empty/blob/master/docs/media/preview.mp4)

A blank 3D root. Add a camera and mark it current before you build on this.

Follow-on scene: `scenes/stage.tscn`.

## What you get

- `scenes/opener.tscn`, an empty Node3D root with no camera. On purpose, it prints "No current camera" until you add one. Its only child is `Welcome` (`scenes/welcome.tscn`), a card that explains the next step. Delete that node when you start building.
- `scenes/stage.tscn`, an example follow-on scene: a current camera with a slow sway, a sun with shadows, a procedural sky with fog, a KayKit prototype floor, and a few props.
- One gate between them: the stage opens only after the root is marked ready and the light energy is between 0 and 4. A locked gate says why on the card and plays a short error tone.
- Pause on Escape (with a "Paused" veil), a volume clamp, launch events, crash reporting, and Autowork tests, already wired.

## How to play

1. Press Play. The opener is an empty view with a welcome card. F or left click is rejected, and the card says why.
2. Press Space to mark the root ready (a soft confirm tone).
3. Press F or left click. The card fades out and the example stage opens.
4. Escape pauses and resumes.

WASD and the left stick are mapped in the input map, but nothing reads them yet. Wire them up when you add a player.

## Where to start editing

- `scripts/rules.gd` holds the gate: `mark_root_ready`, `light_ready`, `may_stage`.
- `scripts/presenter.gd` reads Space and F, tells the welcome card what happened, and changes scene.
- `scenes/opener.tscn` is where your camera goes first. Once it has a current camera, the card says so.
- `scenes/welcome.tscn` and `scripts/welcome.gd` are the card (m5x7 font, Hub colours, sounds). The presenter still works if you delete it.
- `scenes/stage.tscn` is the scene to build out. `scripts/stage_view.gd` only sways the camera and fades in.
- `tools/capture/capture.tscn` replays the steps above with scripted input and prints a PASS line per rule. Run it with `blazium --path . res://tools/capture/capture.tscn`. Set `DEMO_NO_CAPTIONS=1` to hide its captions.

## Open

Download the editor from [blazium.app/download](https://blazium.app/download), or install it with:

```text
blazium-cli install latest-release
```

Open this folder and press Play. The main scene is `scenes/opener.tscn`.

## Controls

WASD or the left stick is mapped for movement (no node reads it yet). Space or the south gamepad button leaps. Escape or Start pauses. F, left click, or the west gamepad button is the primary action.

## Tests

From this folder, with `blazium` on your PATH:

```text
blazium --headless --path . -s res://run_tests.gd
python tools/check_names.py
```

Exit code 0 on both is the pass. Crash reporting is in [docs/crash-reporting.md](docs/crash-reporting.md). How to extend this starter is in [docs/engineer.md](docs/engineer.md).

Game MCP tools: `read_empty3d, reset_empty3d, set_halt, exercise_empty3d`. `exercise_*` calls one public rule method. Pass `action` and an `args` array. It is not eval. Headless Autowork does not start MCP unless you also pass `--enable-mcp`.

## Publish on Blazium Games

Games made from this starter can be published on [Blazium Games](https://blazium.games). Docs are at [docs.blazium.games](https://docs.blazium.games). Upload builds with `chauffeur` (the `@blazium-games/cli` package). The Blazium engine and the Blazium Games store are independent: a game on the store does not have to use the engine, and the engine does not require the store.

## Credits

Art, font, and sounds are CC0. See [assets/CREDITS.md](assets/CREDITS.md).

## Blazium Engine

[Blazium Engine](https://blazium.app) is the free MIT game engine. The editor belongs to it. `blazium-cli` installs editors, manages projects, remote-controls a running editor, and deploys to Steam and itch.io. Two lines ship: `blazium-dev` is the Godot 4.3+ line, and `blazium_4.8` is the Godot 4.8+ line. Hub, the crash reporter, skills, and subagents track `blazium_4.8`.

## Blazium Games

[Blazium Games](https://blazium.games) is a separate store, operated by Divine Games, Inc. It is the platform for playing and publishing games, applications, mods, and assets. A game on that store does not have to be made with the Blazium engine, and the engine does not require that store. `chauffeur` is the only upload tool for Blazium Games. Docs are at [docs.blazium.games](https://docs.blazium.games).

## Community

- Official website: [https://blazium.app/](https://blazium.app/)
- IndieDB blog: [https://www.indiedb.com/engines/blazium-engine](https://www.indiedb.com/engines/blazium-engine)
- Official community: [Discord](https://blazium.app/chat)
- Docs: [docs.blazium.app](https://docs.blazium.app)

## Platform

- Docs: [docs.blazium.app](https://docs.blazium.app) and [docs.blazium.games](https://docs.blazium.games)
- Skills: `npm install @blazium-engine/skills`
- Editor MCP: http://127.0.0.1:6506/mcp for scenes, scripts, and Autowork tools
- Game MCP: http://127.0.0.1:6507/mcp for this starter only
- CLI: [blazium-cli](https://github.com/blazium-games/blazium-cli) installs the editor. It is not the Games uploader.
- Hub: [BlaziumHub](https://github.com/blazium-games/blazium-hub) opens projects in the editor
- Launcher: [BlaziumLauncher](https://github.com/blazium-games/games_launcher) plays store games. It does not open this starter.
- Support: [blazium-games/support](https://github.com/blazium-games/support/issues). Status: [status.blazium.games](https://status.blazium.games)

Run one starter at a time. Every starter uses ports 6506 and 6507.

## Support

- Bugs in this starter: open an issue on this repository.
- Engine bugs: [blazium-games/blazium](https://github.com/blazium-games/blazium/issues).
- Store, account, or payment issues: [blazium-games/support](https://github.com/blazium-games/support/issues) or [blazium.games/support](https://blazium.games/support). Email [support@blazium.games](mailto:support@blazium.games) for account and payment problems. Do not post passwords, login codes, API keys, or payment details.
- Security reports: use the private advisory on [blazium-games/support](https://github.com/blazium-games/support/security/advisories/new). Do not open a public issue.
- Status: [status.blazium.games](https://status.blazium.games).

## License

Licensed under the MIT License. See [LICENSE](LICENSE).
