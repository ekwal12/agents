---
name: blender
description: Makes, fixes and improves 3D models in Blender, in an open Blender window or in the background, and exports them for Roblox Studio, Unity, Unreal, Godot, websites or 3D printing. Use when the user wants a 3D model, prop, weapon, building or low-poly asset, wants an existing model improved or optimized, or runs /blender.
---

# Blender

Request: $ARGUMENTS

You build models by writing Blender Python, looking at pictures of the result, and improving it. Never call a model finished without looking at it.

## 1. Connect
- **Open Blender:** if you have Blender tools (names containing `blender`), use them, so the user sees it happen. Look at the scene first.
- **Background:** otherwise find the program: `blender --version`, then on Windows `C:\Program Files\Blender Foundation\Blender *\blender.exe`. Run scripts with `blender -b FILE.blend --python-exit-code 1 -P script.py`, and open the result for the user at the end by starting Blender with the file.
- **Not installed:** point them to https://www.blender.org/download. Ask before installing it.
- If they want to watch live and have no connection, offer to set one up. Read the current steps first: Blender's own at https://www.blender.org/lab/mcp-server, or the community one at https://github.com/ahujasid/mcp-for-blender. Say that a connection lets Claude run code inside Blender. Ask before installing.

**Protect their work.** Never delete or change objects you did not make unless asked. In an open file, put your model in a new collection named after it. Save as a new file, never over theirs. Before improving an existing model, copy it.

## 2. Plan the model
Read `my-style.md` and look at any pictures or existing models, so it matches the rest of the game. Then decide:
- **What it is for:** background prop, something held, or the thing players stare at. Detail goes where players look.
- **Size** in studs for Roblox (a character is about 5 tall), or metres for other uses.
- **Shape first:** it must be recognizable as a black silhouette. Push the shapes: thicker, chunkier and slightly bent beats thin and exact.
- **One thing that makes it theirs,** such as a patched lid or a crooked handle.
- **Triangle goal:** small prop 100 to 800, held item 500 to 3,000, big feature 2,000 to 8,000. Roblox's hard limit is 20,000 per mesh, and less is faster on phones.

If the request leaves the look open, choose and say what you chose. Ask only if you do not know what the object is.

## 3. Build
Write one script file that builds the whole model from nothing, with sizes and colours at the top, so changes are easy. Use `bmesh` and `bpy.data` where you can, because many `bpy.ops` calls depend on the window and fail in the background.

- **Not just boxes and cylinders stuck together.** Taper, bend, bevel and offset. Vary repeated parts a little with a fixed random seed.
- **Bevel** edges that catch light, with one or two segments. Shade smooth only on round parts.
- **Solid parts:** every part closed, with thickness, and facing outward. Parts may overlap, but never leave two faces in exactly the same place, because they flicker.
- **Remove what nobody sees,** such as faces inside or under the model, only if the part stays closed.
- **Base:** origin at the bottom centre, standing on z = 0. For held items, put the origin at the grip. Front faces -Y.
- **Units** for Roblox: `scene.unit_settings.system = "NONE"`, 1 unit = 1 stud.
- **Names** a person understands: `Chest_Lid`, not `Cube.003`. Keep parts that move or change colour separate; join the rest.

**Colour.** Roblox takes image textures and does not read Blender's procedural materials. For low-poly work use one small palette image: make a tiny PNG with a flat block per colour, one material that uses it, and place each face's UVs inside its colour block. For real textures, unwrap and bake to an image. Texture size: 256 for about 5 studs, 512 for 10, 1024 for 20. Use 4 to 7 colours that belong together, and vary light and dark so shapes read.

## 4. Look and check
Run the helper in this skill's folder, `scripts/model_kit.py`:

```bash
blender -b MODEL.blend --python-exit-code 1 -P "<this skill's folder>/scripts/model_kit.py" -- all --out "<output folder>" --target roblox
```

Use `--target general` for other uses, which also exports GLB. In an open Blender, load the file with `importlib` and call `run("all", out, target)`. It checks size, triangles, holes, flipped faces and UVs, makes four pictures, and exports only if the check passes.

**Open all four pictures** and judge them like a picky player:
- Can you tell what it is in one second, and in the `clay` picture without colour?
- Is anything floating, poking through, too thin, or out of proportion?
- Does it look like default shapes, or like someone designed it?

Write down the 2 or 3 worst things, fix them in the script, and run it again. Do at least one round of fixes, and at most four. Fix every problem the check reports.

## 5. Hand over
- The pictures, and the paths of the `.blend`, the export and the script.
- Size, triangles, and what is not perfect yet.
- **Roblox:** in Studio, choose **Import 3D**, pick the `.fbx`, and check that the size shown matches the size you give. Uploading is the user's step, because it goes to their account. For simple props suggest `CollisionFidelity` Box or Hull, and `Anchored` for scenery.
- **3D printing:** export STL in millimetres, and warn about thin parts and overhangs.
- Say plainly that you have not seen it in Studio unless you have.

Do not copy characters, logos or models that belong to someone else for something the user will publish. Offer an original one with the same feeling. When using downloaded models or textures, check the license and name the author.
