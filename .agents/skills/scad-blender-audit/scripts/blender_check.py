#!/usr/bin/env python3
"""Auditoria geometrica e renderizacao 2x2 headless no Blender.

Executado pelo audit_pipeline.py via:
    blender --background --factory-startup --python blender_check.py -- \
        --stl <caminho.stl> --out-json <metricas.json> [--out-contact <2x2.png>]

Zero dependencias externas alem do proprio Blender (usa bpy, bmesh, mathutils, array).
Compativel com Blender 3.x e 4.x em Windows 11 e Linux headless (Cycles CPU).
"""

from __future__ import annotations

import argparse
import json
import math
import os
import sys
import tempfile
import time
from array import array
from collections import deque

import bmesh
import bpy
from mathutils import Vector

PETG_DENSITY_G_CM3 = 1.27


def parse_args() -> argparse.Namespace:
    argv = sys.argv
    if "--" in argv:
        argv = argv[argv.index("--") + 1 :]
    else:
        argv = []

    p = argparse.ArgumentParser(description="TT-Robot Blender headless mesh auditor")
    p.add_argument("--stl", required=True, help="Caminho do arquivo STL de entrada")
    p.add_argument("--out-json", required=True, help="Caminho do JSON de metricas")
    p.add_argument("--out-contact", default="", help="Caminho do contact sheet PNG 2x2")
    p.add_argument("--max-dim", type=float, default=240.0, help="Envelope maximo A1 (mm)")
    p.add_argument("--z-tol", type=float, default=0.05, help="Tolerancia de apoio em Z=0 (mm)")
    p.add_argument("--overhang-deg", type=float, default=50.0, help="Angulo limite de overhang a partir da vertical (graus)")
    p.add_argument("--tile-size", type=int, default=512, help="Resolucao de cada vista no contact sheet 2x2")
    p.add_argument("--samples", type=int, default=16, help="Amostras Cycles CPU por vista")
    return p.parse_args(argv)


def import_stl(filepath: str) -> bpy.types.Object:
    bpy.ops.wm.read_factory_settings(use_empty=True)
    if hasattr(bpy.ops.wm, "stl_import"):
        bpy.ops.wm.stl_import(filepath=filepath)
    else:
        bpy.ops.import_mesh.stl(filepath=filepath)

    meshes = [o for o in bpy.context.scene.objects if o.type == "MESH"]
    if not meshes:
        raise RuntimeError(f"Nenhum objeto mesh importado de {filepath}")
    return meshes[0]


def find_islands(bm: bmesh.types.BMesh) -> list[dict]:
    bm.verts.ensure_lookup_table()
    visited = set()
    islands = []

    for v in bm.verts:
        if v.index in visited:
            continue
        q = deque([v])
        visited.add(v.index)
        comp = []
        while q:
            cur = q.popleft()
            comp.append(cur)
            for e in cur.link_edges:
                other = e.other_vert(cur)
                if other.index not in visited:
                    visited.add(other.index)
                    q.append(other)

        xs = [p.co.x for p in comp]
        ys = [p.co.y for p in comp]
        zs = [p.co.z for p in comp]
        islands.append(
            {
                "verts": len(comp),
                "min_z": round(min(zs), 4),
                "max_z": round(max(zs), 4),
                "dims": [
                    round(max(xs) - min(xs), 3),
                    round(max(ys) - min(ys), 3),
                    round(max(zs) - min(zs), 3),
                ],
            }
        )

    islands.sort(key=lambda item: item["verts"], reverse=True)
    return islands


def analyze_mesh(obj: bpy.types.Object, max_dim: float, z_tol: float, overhang_deg: float) -> dict:
    bm = bmesh.new()
    bm.from_mesh(obj.data)
    bm.transform(obj.matrix_world)
    bm.normal_update()

    n_verts = len(bm.verts)
    n_edges = len(bm.edges)
    n_faces = len(bm.faces)

    if n_verts == 0 or n_faces == 0:
        bm.free()
        return {
            "empty": True,
            "ok": False,
            "errors": ["Malha STL vazia (0 vertices ou 0 faces)."],
            "warnings": [],
        }

    non_manifold_edges = sum(1 for e in bm.edges if not e.is_manifold)
    non_contiguous_edges = sum(1 for e in bm.edges if not e.is_contiguous)
    is_manifold = (non_manifold_edges == 0) and (non_contiguous_edges == 0)

    xs = [v.co.x for v in bm.verts]
    ys = [v.co.y for v in bm.verts]
    zs = [v.co.z for v in bm.verts]
    bmin = [min(xs), min(ys), min(zs)]
    bmax = [max(xs), max(ys), max(zs)]
    dims = [bmax[i] - bmin[i] for i in range(3)]
    max_extent = max(dims)
    min_z = bmin[2]
    max_z = bmax[2]

    # Ilhas conexas e deteccao de pecas flutuando
    islands = find_islands(bm)
    floating_islands = [isl for isl in islands if isl["min_z"] > z_tol]

    # Area real de apoio plano em Z = min_z e overhangs severos (> overhang_deg da vertical)
    overhang_nz_thresh = -math.sin(math.radians(overhang_deg))
    total_area_mm2 = 0.0
    base_contact_area_mm2 = 0.0
    overhang_area_mm2 = 0.0

    for f in bm.faces:
        area = f.calc_area()
        total_area_mm2 += area
        f_zs = [v.co.z for v in f.verts]
        f_min_z = min(f_zs)
        f_max_z = max(f_zs)
        nz = f.normal.z

        if f_max_z <= min_z + z_tol and nz < -0.95:
            base_contact_area_mm2 += area
        elif f_min_z > min_z + 0.35 and nz < overhang_nz_thresh:
            overhang_area_mm2 += area

    signed_vol_mm3 = bm.calc_volume(signed=True)
    normals_inverted = bool(is_manifold and signed_vol_mm3 < 0.0)
    volume_cm3 = abs(signed_vol_mm3) / 1000.0 if is_manifold else None

    mass_solid_g = round(volume_cm3 * PETG_DENSITY_G_CM3, 1) if volume_cm3 is not None else None
    # Faixa pratica Bambu Lab A1 (bico 0.4 mm, 3-4 paredes + 15-30% gyroid -> tipicamente 45-65% do solido)
    mass_est_low_g = round(mass_solid_g * 0.45, 1) if mass_solid_g is not None else None
    mass_est_high_g = round(mass_solid_g * 0.65, 1) if mass_solid_g is not None else None

    z0_ok = abs(min_z) <= z_tol
    has_flat_base = base_contact_area_mm2 >= 4.0
    fits_a1 = all(d <= max_dim + 1e-6 for d in dims)

    errors = []
    warnings = []

    if not is_manifold:
        errors.append(
            f"Malha nao-manifold (non_manifold_edges={non_manifold_edges}, non_contiguous={non_contiguous_edges})."
        )
    if normals_inverted:
        errors.append("Normais invertidas (volume assinado negativo).")
    if not z0_ok:
        errors.append(f"Base fora de Z=0 (min_Z={min_z:.4f} mm; tolerancia +/-{z_tol} mm).")
    if z0_ok and not has_flat_base:
        errors.append(f"Apoio plano insuficiente em Z=0 (area={base_contact_area_mm2:.2f} mm2 < 4.0 mm2).")
    if not fits_a1:
        errors.append(
            f"Excede limite Bambu Lab A1 ({dims[0]:.1f} x {dims[1]:.1f} x {dims[2]:.1f} mm > {max_dim:.0f} mm)."
        )
    if floating_islands:
        errors.append(
            f"Detectadas {len(floating_islands)} ilha(s) desconexa(s) flutuando acima de Z=0 "
            f"(min_Z={[i['min_z'] for i in floating_islands[:4]]})."
        )

    overhang_pct = (100.0 * overhang_area_mm2 / total_area_mm2) if total_area_mm2 > 0 else 0.0
    if overhang_area_mm2 > 25.0:
        warnings.append(
            f"Overhang >{overhang_deg:.0f} deg acima de Z=0.35: {overhang_area_mm2:.1f} mm2 ({overhang_pct:.1f}% da area) "
            "— confirmar no contact sheet se sao pontes curtas/rebaixos imprimiveis sem suporte."
        )
    if len(islands) > 1 and not floating_islands:
        warnings.append(
            f"STL contem {len(islands)} corpos separados (todos apoiados em Z=0 — esperado em bandejas/conjuntos multi-peca)."
        )

    bm.free()

    return {
        "empty": False,
        "ok": len(errors) == 0,
        "verts": n_verts,
        "edges": n_edges,
        "faces": n_faces,
        "is_manifold": is_manifold,
        "non_manifold_edges": non_manifold_edges,
        "non_contiguous_edges": non_contiguous_edges,
        "normals_inverted": normals_inverted,
        "bbox_min_mm": [round(v, 3) for v in bmin],
        "bbox_max_mm": [round(v, 3) for v in bmax],
        "dims_mm": [round(v, 2) for v in dims],
        "max_dim_mm": round(max_extent, 2),
        "fits_a1": fits_a1,
        "min_z_mm": round(min_z, 4),
        "max_z_mm": round(max_z, 3),
        "z0_ok": z0_ok,
        "base_contact_area_mm2": round(base_contact_area_mm2, 2),
        "has_flat_base": has_flat_base,
        "island_count": len(islands),
        "floating_island_count": len(floating_islands),
        "overhang_deg_threshold": overhang_deg,
        "overhang_area_mm2": round(overhang_area_mm2, 2),
        "overhang_pct": round(overhang_pct, 2),
        "volume_cm3": round(volume_cm3, 2) if volume_cm3 is not None else None,
        "mass_petg_solid_g": mass_solid_g,
        "mass_petg_est_range_g": [mass_est_low_g, mass_est_high_g] if mass_solid_g is not None else None,
        "errors": errors,
        "warnings": warnings,
    }


def point_camera_at(cam_obj: bpy.types.Object, target: Vector, up_axis: str = "Y") -> None:
    direction = target - cam_obj.location
    rot_quat = direction.to_track_quat("-Z", up_axis)
    cam_obj.rotation_euler = rot_quat.to_euler()


def setup_scene_and_render_2x2(
    obj: bpy.types.Object,
    metrics: dict,
    out_contact: str,
    tile_size: int,
    samples: int,
) -> float:
    t0 = time.time()
    scene = bpy.context.scene
    scene.render.engine = "CYCLES"
    scene.cycles.device = "CPU"
    scene.cycles.use_denoising = False
    scene.cycles.samples = samples
    scene.cycles.max_bounces = 4
    scene.cycles.diffuse_bounces = 2
    scene.cycles.glossy_bounces = 2
    scene.render.resolution_x = tile_size
    scene.render.resolution_y = tile_size
    scene.render.resolution_percentage = 100
    scene.render.image_settings.file_format = "PNG"
    scene.render.image_settings.color_mode = "RGBA"

    # Fundo claro neutro de estudio
    world = bpy.data.worlds.new("AuditWorld")
    scene.world = world
    world.use_nodes = True
    bg = world.node_tree.nodes.get("Background")
    if bg:
        bg.inputs[0].default_value = (0.91, 0.93, 0.96, 1.0)
        bg.inputs[1].default_value = 0.75

    # Material PETG grafite-azulado de alto contraste para leitura de furos e chanfros
    mat = bpy.data.materials.new("PETG_Audit")
    mat.use_nodes = True
    bsdf = mat.node_tree.nodes.get("Principled BSDF")
    if bsdf:
        bsdf.inputs["Base Color"].default_value = (0.16, 0.30, 0.46, 1.0)
        bsdf.inputs["Roughness"].default_value = 0.42
        if "Metallic" in bsdf.inputs:
            bsdf.inputs["Metallic"].default_value = 0.05
    obj.data.materials.clear()
    obj.data.materials.append(mat)

    # Centro e raio da peca
    bmin = Vector(metrics["bbox_min_mm"])
    bmax = Vector(metrics["bbox_max_mm"])
    center = (bmin + bmax) * 0.5
    dims = bmax - bmin
    radius = max(dims.length * 0.5, 5.0)

    # Mesa de referencia em Z = 0 (oculta na vista inferior)
    plate_size = max(max(dims.x, dims.y) * 1.45, 40.0)
    bpy.ops.mesh.primitive_plane_add(size=plate_size, location=(center.x, center.y, -0.05))
    plate = bpy.context.active_object
    plate.name = "BuildPlateZ0"
    pmat = bpy.data.materials.new("PlateMat")
    pmat.use_nodes = True
    pbsdf = pmat.node_tree.nodes.get("Principled BSDF")
    if pbsdf:
        pbsdf.inputs["Base Color"].default_value = (0.78, 0.80, 0.83, 1.0)
        pbsdf.inputs["Roughness"].default_value = 0.85
    plate.data.materials.append(pmat)

    # Iluminacao 3 pontos (inclusive por baixo para a vista da base Z=0)
    lights = [
        ("KeyLight", (1.2, -1.4, 1.8), 2.4),
        ("FillLight", (-1.5, 1.2, 1.1), 1.5),
        ("BottomLight", (0.4, -0.6, -1.8), 1.8),
    ]
    for lname, ldir, energy in lights:
        ldata = bpy.data.lights.new(lname, type="SUN")
        ldata.energy = energy
        ldata.angle = math.radians(15.0)
        lobj = bpy.data.objects.new(lname, ldata)
        scene.collection.objects.link(lobj)
        lobj.location = center + Vector(ldir).normalized() * (radius * 4.0)
        point_camera_at(lobj, center)

    # Camera ortografica para leitura dimensional limpa sem distorcao
    cam_data = bpy.data.cameras.new("AuditCam")
    cam_data.type = "ORTHO"
    cam_data.clip_start = 0.1
    cam_data.clip_end = max(radius * 20.0, 2000.0)
    cam = bpy.data.objects.new("AuditCam", cam_data)
    scene.collection.objects.link(cam)
    scene.camera = cam

    dist = radius * 3.5
    # 4 vistas: (nome, vetor_direcao_camera, up_axis, ortho_scale, mostrar_mesa)
    iso_scale = max(dims.length * 0.92, 12.0)
    front_scale = max(max(dims.x, dims.z) * 1.25, 12.0)
    bottom_scale = max(max(dims.x, dims.y) * 1.25, 12.0)

    views = [
        ("iso", Vector((1.0, -1.0, 0.85)).normalized(), "Y", iso_scale, True),
        ("front", Vector((0.0, -1.0, 0.12)).normalized(), "Y", front_scale, True),
        ("back", Vector((0.0, 1.0, 0.12)).normalized(), "Y", front_scale, True),
        ("bottom_z0", Vector((0.0, -0.001, -1.0)).normalized(), "Y", bottom_scale, False),
    ]

    tiles = {}
    tile_floats = tile_size * tile_size * 4
    with tempfile.TemporaryDirectory(prefix="ttrobot_tiles_") as tmpdir:
        for vname, vdir, up_ax, oscale, show_plate in views:
            plate.hide_render = not show_plate
            cam_data.ortho_scale = oscale
            cam.location = center + vdir * dist
            point_camera_at(cam, center, up_axis=up_ax)

            tile_path = os.path.join(tmpdir, f"{vname}.png")
            scene.render.filepath = tile_path
            bpy.ops.render.render(write_still=True)

            img = bpy.data.images.load(tile_path)
            buf = array("f", [0.0]) * tile_floats
            img.pixels.foreach_get(buf)
            tiles[vname] = buf
            bpy.data.images.remove(img)

    # Monta contact sheet 2x2 (Blender armazena linhas de baixo para cima):
    # Topo-esq: iso | Topo-dir: front
    # Base-esq: back | Base-dir: bottom_z0
    sep = 4
    full_w = tile_size * 2 + sep
    full_h = tile_size * 2 + sep
    canvas = array("f", [0.22, 0.22, 0.22, 1.0]) * (full_w * full_h)

    row_len = tile_size * 4
    full_row_len = full_w * 4
    placements = [
        ("iso", tile_size + sep, 0),
        ("front", tile_size + sep, tile_size + sep),
        ("back", 0, 0),
        ("bottom_z0", 0, tile_size + sep),
    ]
    for vname, row_off, col_off in placements:
        tbuf = tiles[vname]
        for y in range(tile_size):
            src = y * row_len
            dst = (row_off + y) * full_row_len + col_off * 4
            canvas[dst : dst + row_len] = tbuf[src : src + row_len]

    os.makedirs(os.path.dirname(os.path.abspath(out_contact)), exist_ok=True)
    out_img = bpy.data.images.new("ContactSheet2x2", width=full_w, height=full_h, alpha=True)
    out_img.pixels.foreach_set(canvas)
    out_img.filepath_raw = os.path.abspath(out_contact)
    out_img.file_format = "PNG"
    out_img.save()
    bpy.data.images.remove(out_img)

    return round(time.time() - t0, 2)


def main() -> int:
    args = parse_args()
    t_start = time.time()

    obj = import_stl(args.stl)
    metrics = analyze_mesh(obj, args.max_dim, args.z_tol, args.overhang_deg)

    if args.out_contact and not metrics.get("empty", False):
        render_sec = setup_scene_and_render_2x2(
            obj,
            metrics,
            args.out_contact,
            args.tile_size,
            args.samples,
        )
        metrics["contact_sheet"] = args.out_contact
        metrics["contact_sheet_layout"] = "TL:Isometrica | TR:Frente | BL:Costas | BR:Base Z=0"
        metrics["render_seconds"] = render_sec

    metrics["total_blender_seconds"] = round(time.time() - t_start, 2)

    os.makedirs(os.path.dirname(os.path.abspath(args.out_json)), exist_ok=True)
    with open(args.out_json, "w", encoding="utf-8") as fh:
        json.dump(metrics, fh, ensure_ascii=False, indent=2)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
