# The free Uniscreen stores a card as four ten-bit pixel coordinates.
# Its stage, split and Wiring projections never write back to this record.
module oculus.guest.card

pub const card_min_width: i64 = 235
pub const card_min_height: i64 = 230
pub const card_grip: i64 = 36
const card_left: i64 = 8
const card_top: i64 = 56
const card_right: i64 = 1016
const card_bottom: i64 = 712

pub fn exec_anomalous_oculus_card_bounds(x: i64, y: i64, w: i64, h: i64) -> i64
    return x + (y << 10) + (w << 20) + (h << 30)
end fn

pub fn exec_anomalous_oculus_card_x(box: i64) -> i64
    return box & 1023
end fn

pub fn exec_anomalous_oculus_card_y(box: i64) -> i64
    return (box >> 10) & 1023
end fn

pub fn exec_anomalous_oculus_card_width(box: i64) -> i64
    return (box >> 20) & 1023
end fn

pub fn exec_anomalous_oculus_card_height(box: i64) -> i64
    return (box >> 30) & 1023
end fn

# Header policy belongs to an instrument. A missing policy leaves a
# familiar label. Session is self-contained and Keyboard owns a search.
pub fn exec_anomalous_oculus_card_header(kind: i64) -> i64
    if kind == 1 then return 0 end if
    if kind == 3 then return 2 end if
    return 1
end fn

# Each built-in instrument occurs at most once on a desk. Its option
# follows that instance across moves, swaps, splits and saved layouts.
# A new presenter starts with all eight instance options enabled.
let* card_options: i64 = 255

# A desk can own one Session dial. A source selection never grants access.
let* meter_workspace: i64 = 0
let* meter_input: i64 = 0

pub fn exec_anomalous_oculus_card_meter(desk: i64) -> i64
    if desk == 0 then return meter_workspace end if
    if desk == 1 then return meter_input end if
    return 0
end fn

pub fn exec_anomalous_oculus_card_meter_set(desk: i64, mode: i64)
    if mode < 0 then return end if
    if mode > 2 then return end if
    if desk == 0 then meter_workspace = mode end if
    if desk == 1 then meter_input = mode end if
end fn

pub fn exec_anomalous_oculus_card_meter_percent(word: i64) -> i64
    if word < 65536 then return -1 end if
    if word > 4294967295 then return -1 end if
    let used = word & 65535
    let capacity = word >> 16
    if used > capacity then return -1 end if
    return (used * 100 + capacity / 2) / capacity
end fn

# An instrument can opt into an inline face (1), a desktop inlay (2),
# or neither (0). Unknown kinds must not gain an active control.
pub fn exec_anomalous_oculus_card_settings_route(kind: i64) -> i64
    if kind == 0 then return 1 end if
    if kind == 1 then return 2 end if
    if kind == 2 then return 1 end if
    if kind == 3 then return 2 end if
    return 0
end fn

pub fn exec_anomalous_oculus_card_settings_title(kind: i64) -> text
    if kind == 0 then return "Map dots" end if
    if kind == 1 then return "Tick marks" end if
    if kind == 2 then return "Guide grid" end if
    if kind == 3 then return "Modifiers" end if
    return ""
end fn

fn exec_anomalous_oculus_card_settings_mask(desk: i64, kind: i64) -> i64
    if desk < 0 then return 0 end if
    if desk > 1 then return 0 end if
    if exec_anomalous_oculus_card_settings_route(kind) == 0 then return 0 end if
    let one: i64 = 1
    return one << (desk * 4 + kind)
end fn

pub fn exec_anomalous_oculus_card_settings_enabled(desk: i64, kind: i64) -> i64
    let mask = exec_anomalous_oculus_card_settings_mask(desk, kind)
    if (card_options & mask) == 0 then return 0 end if
    return 1
end fn

pub fn exec_anomalous_oculus_card_settings_toggle(desk: i64, kind: i64) -> i64
    let mask = exec_anomalous_oculus_card_settings_mask(desk, kind)
    if mask == 0 then return 0 end if
    if (card_options & mask) == 0 then
        card_options = card_options + mask
        return 1
    end if
    card_options = card_options - mask
    return 0
end fn

# The dial is inscribed in its current slot, including tweened rectangles.
pub fn exec_anomalous_oculus_card_dial_radius(box: i64) -> i64
    let mut side = exec_anomalous_oculus_card_width(box)
    let h = exec_anomalous_oculus_card_height(box)
    if h < side then side = h end if
    if side <= 16 then return 0 end if
    return side / 2 - 8
end fn

# A pixel belongs to the disc if its centre does. Doubling all coordinates
# keeps the two halves exactly symmetric about the same integer centre.
fn exec_anomalous_oculus_card_dial_inside(radius: i64, dx: i64, dy: i64) -> i64
    let x = 2 * dx + 1
    let y = 2 * dy + 1
    if x * x + y * y <= 4 * radius * radius then return 1 end if
    return 0
end fn

# Walk the lower quadrant from the outside in. Its half-width can only
# grow, so the entire fill needs at most two radius-length walks.
pub fn exec_anomalous_oculus_card_dial_span(radius: i64, row: i64, previous: i64) -> i64
    let mut edge = previous
    while exec_anomalous_oculus_card_dial_inside(radius, edge, row) == 1 do
        edge = edge + 1
    end while
    return edge
end fn

# Keep the whole grab area inside the disc. The southeast corner is
# at the inscribed square, using a downward approximation of sqrt(1/2).
pub fn exec_anomalous_oculus_card_grip_box(kind: i64, box: i64) -> i64
    let mut w = exec_anomalous_oculus_card_width(box)
    let mut h = exec_anomalous_oculus_card_height(box)
    if kind == 1 then
        let diagonal = exec_anomalous_oculus_card_dial_radius(box) * 707 / 1000
        w = w / 2 + diagonal
        h = h / 2 + diagonal
    end if
    return exec_anomalous_oculus_card_bounds(
        exec_anomalous_oculus_card_x(box) + w - card_grip, exec_anomalous_oculus_card_y(box) + h - card_grip, card_grip, card_grip)
end fn

# Instruments opt in here. Keep the two opposite cuts inside the header
# and footer margins. Unknown instruments retain their whole rectangle.
pub fn exec_anomalous_oculus_card_frame_cut(kind: i64) -> i64
    if kind == 2 then return 40 end if
    return 0
end fn

# A scanline runs from the lower-left inset to width minus the upper-right
# inset, exclusive. The painter uses the same rule, mirrored at the bottom.
pub fn exec_anomalous_oculus_card_frame_inset(cut: i64, depth: i64) -> i64
    if depth < cut then return cut - depth end if
    return 0
end fn

pub fn exec_anomalous_oculus_card_contains(kind: i64, box: i64, px: i64, py: i64) -> i64
    let row = py - exec_anomalous_oculus_card_y(box)
    let h = exec_anomalous_oculus_card_height(box)
    if row < 0 then return 0 end if
    if row >= h then return 0 end if
    let cut = exec_anomalous_oculus_card_frame_cut(kind)
    let column = px - exec_anomalous_oculus_card_x(box)
    if kind == 1 then
        let w = exec_anomalous_oculus_card_width(box)
        if column < 0 then return 0 end if
        if column >= w then return 0 end if
        return exec_anomalous_oculus_card_dial_inside(exec_anomalous_oculus_card_dial_radius(box), column - w / 2, row - h / 2)
    end if
    if column < exec_anomalous_oculus_card_frame_inset(cut, h - 1 - row) then return 0 end if
    if column >= exec_anomalous_oculus_card_width(box) - exec_anomalous_oculus_card_frame_inset(cut, row) then return 0 end if
    return 1
end fn

fn exec_anomalous_oculus_card_limit(value: i64, low: i64, high: i64) -> i64
    if value < low then return low end if
    if value > high then return high end if
    return value
end fn

# The two shipped cards move as one. Limit the full pair before adding
# the peer offset so neither clipping nor snap can alter the 40 px gap.
pub fn exec_anomalous_oculus_reactor_bounds(index: i64, cx: i64, cy: i64) -> i64
    let x = exec_anomalous_oculus_card_limit(cx - 450, card_left, card_right - 900)
    let y = exec_anomalous_oculus_card_limit(cy - 199, card_top, card_bottom - 398)
    return exec_anomalous_oculus_card_bounds(x + index * 470, y, 430, 398)
end fn

# Split margins are inside each pane. Keep enough room for both instruments
# and ignore travel along the divider. The edge is a surface coordinate.
pub const split_side: i64 = 16
pub const split_end: i64 = 10
pub const split_top: i64 = 64
pub const split_bottom: i64 = 712
pub const split_width: i64 = 1024

pub fn exec_anomalous_oculus_card_divider(layout: i64, edge: i64, dx: i64, dy: i64) -> i64
    if layout == 1 then
        let limit = card_min_width + 2 * split_side
        return exec_anomalous_oculus_card_limit(edge + dx, limit, split_width - limit)
    end if
    if layout == 2 then
        let limit = card_min_height + 2 * split_end
        return exec_anomalous_oculus_card_limit(edge + dy, split_top + limit, split_bottom - limit)
    end if
    return edge
end fn

# Restore only legal free rectangles. A split, a held stage and a tween
# can all paint outside these limits without changing the stored boxes.
fn exec_anomalous_oculus_card_bounds_valid(box: i64) -> i64
    let x = exec_anomalous_oculus_card_x(box)
    let y = exec_anomalous_oculus_card_y(box)
    let w = exec_anomalous_oculus_card_width(box)
    let h = exec_anomalous_oculus_card_height(box)
    if x < card_left then return 0 end if
    if y < card_top then return 0 end if
    if w < card_min_width then return 0 end if
    if h < card_min_height then return 0 end if
    if x + w > card_right then return 0 end if
    if y + h > card_bottom then return 0 end if
    return 1
end fn

# Each pair has the same shape as the desk's undo snapshot. Derive valid
# divider coordinates from the actual drag limits for each split.
pub fn exec_anomalous_oculus_desk_profile_valid(saved: i64, peer: i64) -> i64
    if (saved >> 58) != 0 then return 0 end if
    if (peer >> 40) != 0 then return 0 end if
    if exec_anomalous_oculus_card_bounds_valid(saved) == 0 then return 0 end if
    if exec_anomalous_oculus_card_bounds_valid(peer) == 0 then return 0 end if
    if ((saved >> 40) & 3) == ((saved >> 42) & 3) then return 0 end if
    let layout = (saved >> 44) & 3
    let edge = saved >> 48
    if layout == 0 then
        if ((saved >> 46) & 1) != 0 then return 0 end if
        if edge != 0 then return 0 end if
    else if layout == 3 then
        if edge != 0 then return 0 end if
    else if exec_anomalous_oculus_card_divider(layout, edge, 0, 0) != edge then return 0 end if
    return 1
end fn

# Focus alone changes the composition only when a stage is showing one
# instrument. In Home and Wiring it leaves the held stage untouched.
pub fn exec_anomalous_oculus_desk_profile_changed(before: i64, old_peer: i64, after: i64, peer: i64, wiring: i64) -> i64
    if old_peer != peer then return 1 end if
    if before == after then return 0 end if
    let focus: i64 = 0x800000000000
    if before - (before & focus) != after - (after & focus) then return 1 end if
    if wiring != 0 then return 0 end if
    if ((after >> 44) & 7) == 3 then return 1 end if
    return 0
end fn

# Always take the displacement from the original press. A clamped preview
# can be reversed without a jump, even after crossing the opposite corner.
pub fn exec_anomalous_oculus_card_resize(box: i64, dx: i64, dy: i64) -> i64
    let x = exec_anomalous_oculus_card_x(box)
    let y = exec_anomalous_oculus_card_y(box)
    let w = exec_anomalous_oculus_card_limit(exec_anomalous_oculus_card_width(box) + dx, card_min_width, card_right - x)
    let h = exec_anomalous_oculus_card_limit(exec_anomalous_oculus_card_height(box) + dy, card_min_height, card_bottom - y)
    return exec_anomalous_oculus_card_bounds(x, y, w, h)
end fn

pub fn exec_anomalous_oculus_card_move(box: i64, peer: i64, dx: i64, dy: i64, snap: i64) -> i64
    if dx == 0 then
        if dy == 0 then return box end if
    end if
    let mut x = exec_anomalous_oculus_card_x(box) + dx
    let mut y = exec_anomalous_oculus_card_y(box) + dy
    let w = exec_anomalous_oculus_card_width(box)
    let h = exec_anomalous_oculus_card_height(box)
    if snap != 0 then
        let after = exec_anomalous_oculus_card_x(peer) + exec_anomalous_oculus_card_width(peer)
        let before = exec_anomalous_oculus_card_x(peer) - w
        if (x - after) * (x - after) < 144 then x = after
        else if (x - before) * (x - before) < 144 then x = before end if
        let vertical = y - exec_anomalous_oculus_card_y(peer)
        if vertical * vertical <= 144 then y = exec_anomalous_oculus_card_y(peer) end if
    end if
    return exec_anomalous_oculus_card_bounds(
        exec_anomalous_oculus_card_limit(x, card_left, card_right - w),
        exec_anomalous_oculus_card_limit(y, card_top, card_bottom - h), w, h)
end fn

# Antimatter's .lam-settling curve, cubic-bezier(.22,.61,.36,1).
# Invert its time axis at sixths and round the resulting heights to 1/1024.
# These are presentation steps. A guest wake has no fixed duration.
pub const card_motion_steps: i64 = 6

fn exec_anomalous_oculus_card_ease(step: i64) -> i64
    if step == 1 then return 441 end if
    if step == 2 then return 735 end if
    if step == 3 then return 894 end if
    if step == 4 then return 976 end if
    return 1014
end fn

fn exec_anomalous_oculus_card_mix(a: i64, b: i64, progress: i64) -> i64
    return (a * (1024 - progress) + b * progress + 512) / 1024
end fn

# Only a presented layer carries opacity in bits 40..47. Zero is absent.
# Interpolate the four edges independently so shared edges round alike.
pub fn exec_anomalous_oculus_card_tween(start: i64, target: i64, step: i64) -> i64
    if step <= 0 then return start end if
    if step >= card_motion_steps then return target end if
    if start == target then return target end if
    let progress = exec_anomalous_oculus_card_ease(step)
    let opacity = exec_anomalous_oculus_card_mix(start >> 40, target >> 40, progress)
    let mut a = start
    let mut b = target
    if target == 0 then b = start end if
    if start == 0 then
        # A returning instrument fades up from 98.5% about its own centre.
        let w = exec_anomalous_oculus_card_width(b)
        let h = exec_anomalous_oculus_card_height(b)
        let dx = (w * 3 + 200) / 400
        let dy = (h * 3 + 200) / 400
        a = exec_anomalous_oculus_card_bounds(
            exec_anomalous_oculus_card_x(b) + dx, exec_anomalous_oculus_card_y(b) + dy, w - 2 * dx, h - 2 * dy)
    end if
    let ax = exec_anomalous_oculus_card_x(a)
    let ay = exec_anomalous_oculus_card_y(a)
    let bx = exec_anomalous_oculus_card_x(b)
    let by = exec_anomalous_oculus_card_y(b)
    let x = exec_anomalous_oculus_card_mix(ax, bx, progress)
    let y = exec_anomalous_oculus_card_mix(ay, by, progress)
    let right = exec_anomalous_oculus_card_mix(
        ax + exec_anomalous_oculus_card_width(a), bx + exec_anomalous_oculus_card_width(b), progress)
    let bottom = exec_anomalous_oculus_card_mix(
        ay + exec_anomalous_oculus_card_height(a), by + exec_anomalous_oculus_card_height(b), progress)
    return exec_anomalous_oculus_card_bounds(x, y, right - x, bottom - y) + (opacity << 40)
end fn
