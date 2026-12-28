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

fn exec_anomalous_oculus_card_limit(value: i64, low: i64, high: i64) -> i64
    if value < low then return low end if
    if value > high then return high end if
    return value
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
