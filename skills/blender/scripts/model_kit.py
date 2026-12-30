"""Preview, check and export the models in a .blend file. Runs inside Blender's own Python.

blender -b MODEL.blend --python-exit-code 1 -P model_kit.py -- ACTION [--out DIR] [--target roblox|general]
ACTION: check, preview, export, all

In an open Blender: import this file and call run("all", "C:/path/out", "roblox").
Nothing here changes the open scene; export and preview work on temporary copies.
"""
import json
import math
import os
import sys

import bmesh
import bpy
from mathutils import Vector

ROBLOX_MAX_TRIS = 20000


def meshes():
    return [o for o in bpy.context.scene.objects if o.type == "MESH" and not o.hide_render]


def evaluated_bmesh(obj):
    """The mesh as exported: modifiers on, in world space."""
    graph = bpy.context.evaluated_depsgraph_get()
    ev = obj.evaluated_get(graph)
    mesh = ev.to_mesh()
    bm = bmesh.new()
    bm.from_mesh(mesh)
    bm.transform(obj.matrix_world)
    ev.to_mesh_clear()
    return bm


def bounds(objs):
    pts = []
    for o in objs:
        bm = evaluated_bmesh(o)
        pts += [v.co.copy() for v in bm.verts]
        bm.free()
    if not pts:
        return Vector((0, 0, 0)), Vector((0, 0, 0))
    return (Vector([min(p[i] for p in pts) for i in range(3)]), Vector([max(p[i] for p in pts) for i in range(3)]))


def check(target="roblox"):
    problems, warnings, info = [], [], []
    objs = meshes()
    if not objs:
        problems.append("No visible mesh in the scene.")
    for o in objs:
        bm = evaluated_bmesh(o)
        tris = sum(len(f.verts) - 2 for f in bm.faces)
        size = [round(max(v.co[i] for v in bm.verts) - min(v.co[i] for v in bm.verts), 3) for i in range(3)] if bm.verts else [0, 0, 0]
        info.append({"name": o.name, "triangles": tris, "size_xyz": size, "materials": [s.material.name if s.material else None for s in o.material_slots]})
        name = o.name
        if target == "roblox" and tris > ROBLOX_MAX_TRIS:
            problems.append(f"{name}: {tris} triangles, Roblox allows {ROBLOX_MAX_TRIS} per mesh.")
        holes = sum(1 for e in bm.edges if e.is_boundary or e.is_wire)
        if holes:
            (problems if target == "roblox" else warnings).append(f"{name}: not watertight, {holes} open edges.")
        messy = sum(1 for e in bm.edges if len(e.link_faces) > 2)
        if messy:
            problems.append(f"{name}: {messy} edges are shared by more than 2 faces.")
        flipped = sum(1 for e in bm.edges if len(e.link_faces) == 2 and not e.is_contiguous)
        if flipped:
            problems.append(f"{name}: {flipped} edges between faces that point opposite ways (flipped normals).")
        elif not holes and bm.faces and bm.calc_volume(signed=True) < 0:
            problems.append(f"{name}: the mesh is inside out.")
        flat = sum(1 for f in bm.faces if f.calc_area() < 1e-9)
        if flat:
            warnings.append(f"{name}: {flat} faces have no area.")
        ngons = sum(1 for f in bm.faces if len(f.verts) > 4)
        if ngons:
            warnings.append(f"{name}: {ngons} faces have more than 4 sides. Export turns them into triangles.")
        if bm.faces and not bm.loops.layers.uv:
            warnings.append(f"{name}: no UV map, so image textures will not work.")
        if any(abs(s - 1) > 1e-4 for s in o.scale):
            warnings.append(f"{name}: scale is not applied. Export applies it.")
        if not o.material_slots or not any(s.material for s in o.material_slots):
            warnings.append(f"{name}: no material.")
        bm.free()
    lo, hi = bounds(objs)
    return {
        "ok": not problems,
        "problems": problems,
        "warnings": warnings,
        "total_triangles": sum(i["triangles"] for i in info),
        "whole_size_xyz": [round(hi[i] - lo[i], 3) for i in range(3)],
        "lowest_point_z": round(lo.z, 3),
        "objects": info,
    }


def preview(out, size=640):
    """Four pictures: front, side, back corner and a clay view that shows the shape without colour."""
    os.makedirs(out, exist_ok=True)
    src = bpy.context.scene
    scene = bpy.data.scenes.new("model_kit_preview")
    made, files = [], []
    clay = bpy.data.materials.new("model_kit_clay")
    clay.diffuse_color = (0.6, 0.6, 0.6, 1)
    try:
        for o in meshes():
            scene.collection.objects.link(o)
        lo, hi = bounds(meshes())
        mid = (lo + hi) / 2
        radius = max((hi - lo).length / 2, 0.01)
        world = bpy.data.worlds.new("model_kit_world")
        world.use_nodes = True
        bg = world.node_tree.nodes.get("Background")
        if bg:
            bg.inputs[0].default_value = (0.75, 0.8, 0.88, 1)
            bg.inputs[1].default_value = 0.7
        scene.world = world
        sun = bpy.data.objects.new("model_kit_sun", bpy.data.lights.new("model_kit_sun", "SUN"))
        sun.data.energy = 3
        sun.data.angle = 0.1
        sun.rotation_euler = (math.radians(50), 0, math.radians(35))
        cam = bpy.data.objects.new("model_kit_cam", bpy.data.cameras.new("model_kit_cam"))
        cam.data.clip_end = radius * 100
        cam.data.clip_start = radius / 100
        for o in (sun, cam):
            scene.collection.objects.link(o)
            made.append(o)
        scene.camera = cam
        scene.render.engine = "CYCLES"
        scene.cycles.samples = 24
        scene.cycles.use_denoising = False
        scene.render.resolution_x = scene.render.resolution_y = size
        scene.render.image_settings.file_format = "PNG"
        scene.view_settings.view_transform = "Standard"
        dist = radius / math.sin(cam.data.angle / 2) * 1.08
        views = {"front": (0.45, -1, 0.35), "side": (1, 0.02, 0.1), "back": (-0.7, 1, 0.6), "clay": (0.45, -1, 0.35)}
        for name, d in views.items():
            d = Vector(d).normalized()
            cam.location = mid + d * dist
            cam.rotation_euler = (-d).to_track_quat("-Z", "Y").to_euler()
            scene.view_layers[0].material_override = clay if name == "clay" else None
            scene.render.filepath = os.path.join(out, f"{name}.png")
            bpy.ops.render.render(write_still=True, scene=scene.name)
            files.append(scene.render.filepath)
    finally:
        if bpy.context.window:
            bpy.context.window.scene = src
        world = scene.world
        bpy.data.scenes.remove(scene)
        for o in made:
            data = o.data
            bpy.data.objects.remove(o)
            (bpy.data.cameras if isinstance(data, bpy.types.Camera) else bpy.data.lights).remove(data)
        if world:
            bpy.data.worlds.remove(world)
        bpy.data.materials.remove(clay)
    return files


def export(out, target="roblox"):
    os.makedirs(out, exist_ok=True)
    name = bpy.path.display_name_from_filepath(bpy.data.filepath) or "model"
    chosen = meshes() + [o for o in bpy.context.scene.objects if o.type in {"ARMATURE", "EMPTY"}]
    active, old = bpy.context.view_layer.objects.active, [o for o in bpy.context.scene.objects if o.select_get()]
    for o in bpy.context.scene.objects:
        o.select_set(o in chosen)
    files = []
    try:
        fbx = os.path.join(out, name + ".fbx")
        # Roblox: FBX unit scale, textures embedded, no leaf bones, no baked animation.
        bpy.ops.export_scene.fbx(filepath=fbx, use_selection=True, apply_scale_options="FBX_SCALE_UNITS", path_mode="COPY", embed_textures=True, add_leaf_bones=False, bake_anim=False, use_mesh_modifiers=True, use_triangles=True)
        files.append(fbx)
        if target != "roblox":
            glb = os.path.join(out, name + ".glb")
            bpy.ops.export_scene.gltf(filepath=glb, export_format="GLB", use_selection=True, export_apply=True)
            files.append(glb)
    finally:
        for o in bpy.context.scene.objects:
            o.select_set(o in old)
        bpy.context.view_layer.objects.active = active
    return [{"file": f, "kilobytes": round(os.path.getsize(f) / 1024)} for f in files]


def run(action="all", out="model_out", target="roblox"):
    out = os.path.abspath(out)
    result = {"check": check(target)}
    if action in ("preview", "all"):
        result["pictures"] = preview(out)
    if action == "export" or (action == "all" and result["check"]["ok"]):
        result["exported"] = export(out, target)
    elif action == "all":
        result["exported"] = "Skipped: fix the problems first."
    print("MODEL_KIT " + json.dumps(result, indent=1))
    return result


if __name__ == "__main__" and "--" in sys.argv:
    args = sys.argv[sys.argv.index("--") + 1 :]
    opt = lambda k, d: args[args.index(k) + 1] if k in args else d
    run(args[0] if args else "all", opt("--out", "model_out"), opt("--target", "roblox"))
