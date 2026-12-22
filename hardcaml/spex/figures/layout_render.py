# KLayout macro (klayout -z -r): draw the metal of a GDS to a PNG, no annotation. Run by figures/layout.py.
import json
import pya

# Metal1 to Metal4
LAYERS = [(8, 0, 0x20406A), (10, 0, 0x3A6EA5), (30, 0, 0x2F7F6B), (50, 0, 0x9A7428)]
view = pya.LayoutView()
view.set_config("background-color", "#000000")
view.set_config("grid-visible", "false")
view.set_config("text-visible", "false")
view.load_layout(gds, True)
view.clear_layers()
for layer, datatype, colour in LAYERS:
    p = pya.LayerPropertiesNode()
    p.source_layer, p.source_datatype = layer, datatype
    p.fill_color = p.frame_color = colour
    p.dither_pattern = 0
    p.width = 0
    p.transparent = True
    view.insert_layer(view.end_layers(), p)
view.max_hier()
x0, y0, x1, y1 = (float(v) for v in box.split(","))
w = int(width)
view.save_image_with_options(png, w, round(w * (y1 - y0) / (x1 - x0)), 0, 2, 0, pya.DBox(x0, y0, x1, y1), False)

cells = []
for inst in view.active_cellview().layout().top_cell().each_inst():
    b = inst.dbbox()
    cells.append((inst.cell.name, round(b.left, 3), round(b.bottom, 3), round(b.right, 3), round(b.top, 3)))
with open(out, "w") as f:
    json.dump(cells, f)
