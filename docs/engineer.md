# Empty 3D

A blank 3D root. Add a camera and mark it current before you build on this.

This is a starter, not a full game. The opener stays the main scene. The follow-on scene is scenes/stage.tscn. Advance only when the new rule allows it.

## Files

- scenes/opener.tscn is the main scene: an empty Node3D root plus the Welcome card. Delete Welcome when you build.
- scenes/welcome.tscn and scripts/welcome.gd draw the card, play the confirm and error tones, and fade out. They hold no rules.
- scenes/stage.tscn is the follow-on example: current camera, sun, sky, KayKit floor and props. scripts/stage_view.gd sways the camera.
- scripts/pause_veil.gd shows "Paused / Esc to resume" while the tree is paused.
- assets/ holds the CC0 art, font, and sounds. assets/CREDITS.md lists them.
- scripts/rules.gd holds the loop and the reject. Autowork tests this file. It does not need a window.
- scripts/presenter.gd reads input and calls the rules. It looks up nodes in the scene.
- autoload/boot_guard.gd checks the input map, clamps volume to 0..1, and pauses on halt.
- autoload/launch_events.gd sends session_start, boot_ok, first_input, session_end, and quit only after app_id and build_id are both set.
- mcp/register.gd registers the game MCP tools.
- tests/gdscript holds the Autowork tests.
- tools/check_names.py fails if a gameplay declaration matches the source template.
- docs/crash-reporting.md explains the sidecar.

## Extend

`light_ready(energy)` rejects energy outside 0 to 4. `scenes/stage.tscn` opens only when a light is in that range. After that, add a mesh the camera can frame.

Change the rule first, then the scene, then the presenter. Add an Autowork test for the new reject. Run the name check before you save a new declaration.

## Editor MCP

http://127.0.0.1:6506/mcp

This is the engine catalog. Use it to inspect the scene, scripts, and Autowork tools. The project sets blazium/justamcp/server_enabled and override_editor_settings so the editor listens on 6506. Autowork tools are enabled. Headless Autowork still needs --enable-mcp or the editor host stays off. Do not dump the whole catalog. Call blazium_list_toolsets, then one toolset.

## Game MCP

http://127.0.0.1:6507/mcp

This host only exposes tools from res://mcp/register.gd:

- read_empty3d reads the live rules on /root/Opener. If the scene is not running, the tool returns scene_down.
- reset_empty3d resets those live rules.
- set_halt pauses through BootGuard. Pass halted, or omit it to toggle.
- exercise_empty3d calls one rule function. Pass action and an args array. Actions: root_label_ok, view_ready. Names that start with an underscore are rejected. This is not eval.
- starter_brief is a prompt with this same guidance.

.cursor/mcp.json points Cursor at both hosts when this folder is the workspace.

Only one starter can listen at a time. Every starter uses ports 6506 and 6507.

## Tests

```
blazium --headless --path . -s res://run_tests.gd
python tools/check_names.py
```

The welcome card explains how to add a camera. BootGuard checks for a current camera on startup when the opener has other children or the welcome card is removed.
