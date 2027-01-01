# Proportional type and 1px instrument geometry on a shared 1024x768 plane.
module oculus.guest.paint
import oculus.guest.card
import oculus.guest.draw

# The raster corner radius is limited to 127 pixels. Coalesce equal
# chords from the poles inward instead, keeping every pixel in one band.
fn exec_anomalous_oculus_instrument_disc(cx: i64, cy: i64, radius: i64, field: i64)
    let mut row = radius
    let mut edge: i64 = 0
    let mut end_row = radius
    while row > 0 do
        row = row - 1
        let half = exec_anomalous_oculus_card_dial_span(radius, row, edge)
        if half != edge then
            if edge != 0 then
                let depth = end_row - 1 - row
                exec_anomalous_oculus_draw_box(cx - edge, cy - end_row, edge * 2, depth, field)
                exec_anomalous_oculus_draw_box(cx - edge, cy + row + 1, edge * 2, depth, field)
            end if
            end_row = row + 1
            edge = half
        end if
    end while
    exec_anomalous_oculus_draw_box(cx - edge, cy - end_row, edge * 2, end_row * 2, field)
end fn

# One fill per tapered row and one for the full-width body. The field
# never covers a cutout, even when another translucent card is underneath.
pub fn exec_anomalous_oculus_instrument_frame(kind: i64, box: i64, tone: i64, preview: i64)
    let x = exec_anomalous_oculus_card_x(box)
    let y = exec_anomalous_oculus_card_y(box)
    let w = exec_anomalous_oculus_card_width(box)
    let h = exec_anomalous_oculus_card_height(box)
    let cut = exec_anomalous_oculus_card_frame_cut(kind)
    let field = exec_anomalous_oculus_theme_field()
    let mut opacity = box >> 40
    if preview != 0 then opacity = 191 end if
    exec_anomalous_oculus_draw_layer(x, y, w, h, opacity)
    if kind == 1 then
        let r = exec_anomalous_oculus_card_dial_radius(box)
        let cx = x + w / 2
        let cy = y + h / 2
        exec_anomalous_oculus_instrument_disc(cx, cy, r, field)
        exec_anomalous_oculus_canvas_glow(cx, cy, r - 3, r - 3, exec_anomalous_oculus_theme_edge(), 164)
        if preview != 0 then
            exec_anomalous_oculus_draw_layer(x, y, w, h, 255)
            exec_anomalous_oculus_canvas_glow(cx, cy, r - 3, r - 3, tone, 73)
        end if
        exec_anomalous_oculus_draw_rounded(cx - 15, cy - r + 6, 30, 4, 2, tone)
        return
    end if
    exec_anomalous_oculus_draw_box(x, y + cut, w, h - 2 * cut, field)
    let mut depth: i64 = 0
    while depth < cut do
        let inset = exec_anomalous_oculus_card_frame_inset(cut, depth)
        exec_anomalous_oculus_draw_box(x, y + depth, w - inset, 1, field)
        exec_anomalous_oculus_draw_box(x + inset, y + h - 1 - depth, w - inset, 1, field)
        depth = depth + 1
    end while
    if preview != 0 then exec_anomalous_oculus_draw_layer(x, y, w, h, 255) end if
    if cut == 0 then
        if preview == 0 then exec_anomalous_oculus_draw_corners(x, y, w, h, tone)
        else
            exec_anomalous_oculus_draw_border(x, y, w, h, tone)
            exec_anomalous_oculus_draw_corners(x + 3, y + 3, w - 6, h - 6, tone)
        end if
        return
    end if

    # Extend the square marks to the angled edges in a drop preview.
    let right = x + w - 1
    let bottom = y + h - 1
    let mut across: i64 = 10
    let mut down: i64 = 10
    if preview != 0 then
        across = w - cut
        down = h - cut
    end if
    exec_anomalous_oculus_draw_box(x, y, across, 1, tone)
    exec_anomalous_oculus_draw_box(x, y, 1, down, tone)
    exec_anomalous_oculus_draw_box(x + w - across, bottom, across, 1, tone)
    exec_anomalous_oculus_draw_box(right, y + h - down, 1, down, tone)
    # A diagonal has antialiased neighbours. Move its centreline one
    # pixel inward so no coverage lands in the click-through triangle.
    exec_anomalous_oculus_draw_stroke(right - cut - 1, y, right, y + cut + 1, tone)
    exec_anomalous_oculus_draw_stroke(x, bottom - cut - 1, x + cut + 1, bottom, tone)
end fn

pub fn exec_anomalous_oculus_instrument_name(kind: i64) -> text
    if kind == 0 then return "GEOMETRY" end if
    if kind == 1 then return "SESSION" end if
    if kind == 2 then return "POINTER" end if
    return "KEYBOARD"
end fn

pub fn exec_anomalous_oculus_instrument_header(x: i64, y: i64, kind: i64)
    let name = exec_anomalous_oculus_instrument_name(kind)
    exec_anomalous_oculus_text_tracked(x + 22, y + 19, 11, exec_anomalous_oculus_theme_ink(), name, 85)
    let left = x + 22 + exec_anomalous_oculus_text_measure(name, 11, 85)
    exec_anomalous_oculus_text_label(left + 9, y + 19, 11, exec_anomalous_oculus_theme_dim(), "/")
    let mut unit = "PX"
    if kind == 1 then unit = "INPUT" end if
    if kind == 3 then unit = "SET 1" end if
    exec_anomalous_oculus_text_tracked(left + 23, y + 19, 11, exec_anomalous_oculus_theme_dim(), unit, 58)
end fn

fn exec_anomalous_oculus_instrument_reading(x: i64, y: i64, caption: text, value: i64)
    exec_anomalous_oculus_text_tracked(x, y, 10, exec_anomalous_oculus_theme_dim(), caption, 74)
    exec_anomalous_oculus_text_number(x, y + 19, 24, exec_anomalous_oculus_theme_ink(), value)
end fn

pub fn exec_anomalous_oculus_instrument_geometry(x: i64, y: i64, w: i64, h: i64, desk: i64)
    # Map the selected region back to the entire surface. Position and
    # extent track the same preview that drag commits, including splits.
    let mut unit = (h - 150) / 3
    if unit * 4 > w - 80 then unit = (w - 80) / 4 end if
    let wide = unit * 4
    let high = unit * 3
    let l = x + (w - wide) / 2
    let t = y + 49 + (h - 150 - high) / 2
    let a = l + x * wide / 1024
    let b = t + y * high / 768
    let c = w * wide / 1024
    let d = h * high / 768
    exec_anomalous_oculus_draw_border(l, t, wide, high, exec_anomalous_oculus_theme_rule())
    if exec_anomalous_oculus_card_settings_enabled(desk, 0) == 1 then
        let mut i: i64 = 1
        while i < 16 do
            let mut j: i64 = 1
            while j < 12 do
                exec_anomalous_oculus_draw_box(
                    l + i * unit / 4, t + j * unit / 4, 1, 1, exec_anomalous_oculus_theme_line_tone())
                j = j + 1
            end while
            i = i + 1
        end while
    end if
    exec_anomalous_oculus_draw_box(
        a, b, c, d, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_accent(), 13))
    exec_anomalous_oculus_draw_border(
        a, b, c, d, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_accent(), 55))
    exec_anomalous_oculus_draw_corners(a, b, c, d, exec_anomalous_oculus_theme_accent())
    let u = a + c / 2
    let v = b + d / 2
    exec_anomalous_oculus_draw_box(u - 4, v, 9, 1, exec_anomalous_oculus_theme_accent())
    exec_anomalous_oculus_draw_box(u, v - 4, 1, 9, exec_anomalous_oculus_theme_accent())
    let first = x + 28
    let step = (w - 32) / 4
    let row = y + h - 68
    exec_anomalous_oculus_instrument_reading(first, row, "X", x)
    exec_anomalous_oculus_instrument_reading(first + step, row, "Y", y)
    exec_anomalous_oculus_instrument_reading(first + step * 2, row, "WIDTH", w)
    exec_anomalous_oculus_instrument_reading(first + step * 3, row, "HEIGHT", h)
end fn

fn exec_anomalous_oculus_instrument_large_number(mid: i64, y: i64, width: i64, value: i64)
    let mut digits: i64 = 1
    let mut n = value
    while n >= 10 do
        digits = digits + 1
        n = n / 10
    end while
    let mut size: i64 = 48
    while digits * exec_anomalous_oculus_text_advance(48, size) > width * 64 do
        if size <= 10 then break end if
        size = size - 1
    end while
    exec_anomalous_oculus_text_number(
        mid - digits * exec_anomalous_oculus_text_advance(48, size) / 128, y - size * 357 / 1000, size,
        exec_anomalous_oculus_theme_ink(), value)
end fn

pub fn exec_anomalous_oculus_instrument_session(x: i64, y: i64, w: i64, h: i64, events: i64, desk: i64, sample: i64)
    let cx = x + w / 2
    let cy = y + h / 2
    let radius = exec_anomalous_oculus_card_dial_radius(exec_anomalous_oculus_card_bounds(x, y, w, h))
    let marks = radius - 25
    let ring = marks - 17
    let accent = exec_anomalous_oculus_theme_accent()
    let resting = exec_anomalous_oculus_theme_rule()
    let major = exec_anomalous_oculus_theme_dim()
    let mode = exec_anomalous_oculus_card_meter(desk)
    let percent = exec_anomalous_oculus_card_meter_percent(sample)
    let mut head = events % 60
    if mode != 0 then
        head = 0
        if percent > 0 then head = (percent * 60 + 50) / 100 end if
    end if
    let mut thumb_x = cx
    let mut thumb_y = cy
    let ticks = exec_anomalous_oculus_card_settings_enabled(desk, 1)
    # Each delivered input advances the illuminated arc by one division.
    # A fixed-point rotation avoids a floating-point runtime or timer.
    let mut dx: i64 = 0
    let mut dy: i64 = -1000000
    let mut i: i64 = 0
    while i < 60 do
        let nx = (dx * 994522 - dy * 104528) / 1000000
        let ny = (dy * 994522 + dx * 104528) / 1000000
        if ticks == 1 then
            let mut length: i64 = 4
            let mut colour = resting
            if i % 5 == 0 then
                length = 10
                colour = major
            end if
            if i == head then
                colour = accent
                length = 13
            end if
            exec_anomalous_oculus_draw_stroke(cx + dx * marks / 1000000, cy + dy * marks / 1000000,
                   cx + dx * (marks - length) / 1000000, cy + dy * (marks - length) / 1000000, colour)
        end if
        let age = (head + 59 - i) % 60
        let mut ink = resting
        if mode != 0 then
            if i < head then ink = exec_anomalous_oculus_theme_tint(accent, 55 + i * 45 / 60) end if
        else if age < 20 then ink = exec_anomalous_oculus_theme_tint(accent, 100 - age * 4) end if
        let ax = cx + dx * ring / 1000000
        let ay = cy + dy * ring / 1000000
        exec_anomalous_oculus_draw_stroke(ax, ay, cx + nx * ring / 1000000, cy + ny * ring / 1000000, ink)
        if i == head then
            thumb_x = ax
            thumb_y = ay
        end if
        dx = nx
        dy = ny
        i = i + 1
    end while
    # At twelve o'clock the closing segment crosses the first vertex.
    # Finish the sweep before drawing the thumb over that join.
    if mode != 0 then
        if percent < 0 then
            let mut state = "Unavailable"
            if sample == -1 then state = "Access off" end if
            exec_anomalous_oculus_text_centred(cx, cy - 6, 13, major, state)
            return
        end if
        let mut unit = "DRAW OPS"
        if mode == 2 then unit = "LAYERS" end if
        exec_anomalous_oculus_text_tracked(cx - exec_anomalous_oculus_text_measure(unit, 10, 88) / 2, cy - 38, 10, major, unit, 88)
        let mut digits: i64 = 1
        if percent >= 10 then digits = 2 end if
        if percent == 100 then digits = 3 end if
        let width = digits * exec_anomalous_oculus_text_advance(48, 35) / 64
        exec_anomalous_oculus_text_number(cx - width / 2 - 8, cy - 13, 35, exec_anomalous_oculus_theme_ink(), percent)
        exec_anomalous_oculus_text_label(cx + width / 2 - 5, cy + 1, 15, major, "%")
        let mut used = sample & 65535
        let mut offset: i64 = 1
        while used >= 10 do
            offset = offset + 1
            used = used / 10
        end while
        exec_anomalous_oculus_text_number(cx - 9 - offset * exec_anomalous_oculus_text_advance(48, 12) / 64, cy + 26, 12, major, sample & 65535)
        exec_anomalous_oculus_text_label(cx - 2, cy + 26, 12, major, "/")
        exec_anomalous_oculus_text_number(cx + 9, cy + 26, 12, major, sample >> 16)
    end if
    exec_anomalous_oculus_canvas_glow(thumb_x, thumb_y, 22, 22, accent, 139)
    exec_anomalous_oculus_draw_rounded(thumb_x - 5, thumb_y - 5, 11, 11, 5, accent)
    exec_anomalous_oculus_draw_rounded(thumb_x - 2, thumb_y - 2, 5, 5, 2, exec_anomalous_oculus_theme_ink())
    if mode != 0 then return end if
    exec_anomalous_oculus_instrument_large_number(cx, cy - 6, ring * 2 - 34, events)
    exec_anomalous_oculus_text_tracked(cx - exec_anomalous_oculus_text_measure("INPUT EVENTS", 10, 88) / 2,
        cy + 28, 10, major, "INPUT EVENTS", 88)
end fn

pub fn exec_anomalous_oculus_instrument_pointer(x: i64, y: i64, w: i64, h: i64, px: i64, py: i64, desk: i64)
    let mut unit = (w - 80) / 4
    if 3 * unit > h - 150 then unit = (h - 150) / 3 end if
    let l = x + w / 2 - 2 * unit
    let t = y + 49 + (h - 150 - 3 * unit) / 2
    let wide = unit * 4
    let high = unit * 3
    exec_anomalous_oculus_draw_corners(l, t, wide, high, exec_anomalous_oculus_theme_dim())
    let cx = l + px * (wide - 1) / 1023
    let cy = t + py * (high - 1) / 767
    if exec_anomalous_oculus_card_settings_enabled(desk, 2) == 1 then
        let mut i: i64 = 1
        while i < 8 do
            let mut j: i64 = 1
            while j < 6 do
                exec_anomalous_oculus_draw_box(
                    l + i * unit / 2, t + j * unit / 2, 2, 2, exec_anomalous_oculus_theme_rule())
                j = j + 1
            end while
            i = i + 1
        end while
        exec_anomalous_oculus_draw_stroke(l, cy, l + wide - 1, cy, exec_anomalous_oculus_theme_line_tone())
        exec_anomalous_oculus_draw_stroke(cx, t, cx, t + high - 1, exec_anomalous_oculus_theme_line_tone())
    end if
    exec_anomalous_oculus_canvas_glow(cx, cy, 25, 25, exec_anomalous_oculus_theme_accent(), 66)
    exec_anomalous_oculus_draw_rounded(cx - 5, cy - 5, 11, 11, 5, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_rounded(cx - 3, cy - 3, 7, 7, 3, exec_anomalous_oculus_theme_accent())
    # A four-digit X reading needs 55 px even when a short card has
    # shrunk the map to 104 px. Keep the Y column on the centre line.
    let middle = x + w / 2
    let mut first = l
    if first > middle - 68 then first = middle - 68 end if
    exec_anomalous_oculus_instrument_reading(first, y + h - 67, "X", px)
    exec_anomalous_oculus_instrument_reading(middle, y + h - 67, "Y", py)
end fn

fn exec_anomalous_oculus_instrument_modifier(x: i64, y: i64, name: text, pressed: i64)
    let mut colour = exec_anomalous_oculus_theme_dim()
    if pressed != 0 then colour = exec_anomalous_oculus_theme_accent() end if
    exec_anomalous_oculus_draw_rounded(x, y, 5, 5, 2, colour)
    exec_anomalous_oculus_text_tracked(x + 12, y - 1, 10, colour, name, 72)
end fn

pub fn exec_anomalous_oculus_instrument_keyboard(x: i64, y: i64, w: i64, h: i64, last: i64, desk: i64)
    let mid = x + w / 2
    let code = last & 127
    if code == 0 then
        exec_anomalous_oculus_text_centred(mid, y + h / 2 - 6, 14, exec_anomalous_oculus_theme_dim(), "Press a key")
    else
        exec_anomalous_oculus_instrument_large_number(mid, y + h / 2 - 10, w - 56, code)
        exec_anomalous_oculus_text_tracked(
            mid - exec_anomalous_oculus_text_measure("LAST MAKE CODE", 10, 88) / 2, y + h / 2 + 25, 10,
            exec_anomalous_oculus_theme_dim(), "LAST MAKE CODE", 88)
    end if
    if exec_anomalous_oculus_card_settings_enabled(desk, 3) == 0 then return end if
    let base = y + h - 47
    let step = (w - 32) / 4
    exec_anomalous_oculus_instrument_modifier(x + 24, base, "SHIFT", last & 256)
    exec_anomalous_oculus_instrument_modifier(x + 24 + step, base, "CTRL", last & 512)
    exec_anomalous_oculus_instrument_modifier(x + 24 + step * 2, base, "ALT", last & 1024)
    exec_anomalous_oculus_instrument_modifier(x + 24 + step * 3, base, "EXT", last & 128)
end fn
