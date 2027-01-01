# Verify the same pixel rectangles the guest paints and commits.
module oculus.guest.card_smoke
import oculus.guest.card

fn exec_anomalous_oculus_card_test_limits() -> i64
    let mut i: i64 = 0
    while i <= 773 do
        let x = 8 + i
        let y = 56 + i % 427
        let original = exec_anomalous_oculus_card_bounds(x, y, 235, 230)
        let grown = exec_anomalous_oculus_card_resize(original, 1023, 767)
        if exec_anomalous_oculus_card_x(grown) != x or exec_anomalous_oculus_card_y(grown) != y then return 1 end if
        if exec_anomalous_oculus_card_width(grown) != 1016 - x or exec_anomalous_oculus_card_height(grown) != 712 - y then return 2 end if
        if exec_anomalous_oculus_card_resize(grown, -1023, -767) != original then return 3 end if
        if exec_anomalous_oculus_card_resize(original, 0, 0) != original then return 4 end if
        let pushed = exec_anomalous_oculus_card_move(grown, original, 1023, 767, 0)
        if pushed != grown then return 5 end if
        let raised = exec_anomalous_oculus_card_move(grown, original, -1023, -767, 0)
        if raised != exec_anomalous_oculus_card_bounds(8, 56, 1016 - x, 712 - y) then return 6 end if
        i = i + 1
    end while
    return 0
end fn

fn exec_anomalous_oculus_card_test_divider() -> i64
    let mut shift: i64 = -1023
    while shift <= 1023 do
        let x = exec_anomalous_oculus_card_divider(1, 512, shift, 767)
        let y = exec_anomalous_oculus_card_divider(2, 388, -1023, shift)
        if x < 267 or x > 757 or y < 314 or y > 462 then return 14 end if
        if shift >= -245 and shift <= 245 and x != 512 + shift then return 15 end if
        if shift >= -74 and shift <= 74 and y != 388 + shift then return 16 end if
        if shift < -245 and x != 267 or shift > 245 and x != 757 then return 17 end if
        if shift < -74 and y != 314 or shift > 74 and y != 462 then return 18 end if
        shift = shift + 1
    end while
    if exec_anomalous_oculus_card_divider(0, 0, 25, 12) != 0 then return 19 end if
    if exec_anomalous_oculus_card_divider(3, 0, 25, 12) != 0 then return 20 end if
    return 0
end fn

fn exec_anomalous_oculus_card_test_layer(x: i64, y: i64, w: i64, h: i64, alpha: i64) -> i64
    return exec_anomalous_oculus_card_bounds(x, y, w, h) + (alpha << 40)
end fn

fn exec_anomalous_oculus_card_test_tween() -> i64
    # At step three, rounding the width independently would put the right
    # edge a pixel beyond its expected position.
    let start = exec_anomalous_oculus_card_test_layer(62, 195, 430, 398, 94)
    let target = exec_anomalous_oculus_card_test_layer(16, 74, 480, 636, 234)
    if exec_anomalous_oculus_card_tween(start, target, 0) != start then return 21 end if
    if exec_anomalous_oculus_card_tween(start, target, 1) != exec_anomalous_oculus_card_test_layer(42, 143, 452, 500, 154) then return 22 end if
    let sample = exec_anomalous_oculus_card_tween(start, target, 2)
    if sample != exec_anomalous_oculus_card_test_layer(29, 108, 466, 569, 194) then return 23 end if
    if exec_anomalous_oculus_card_tween(start, target, 3) != exec_anomalous_oculus_card_test_layer(22, 89, 473, 606, 216) then return 24 end if
    if exec_anomalous_oculus_card_tween(start, target, 4) != exec_anomalous_oculus_card_test_layer(18, 80, 478, 625, 227) then return 25 end if
    if exec_anomalous_oculus_card_tween(start, target, 5) != exec_anomalous_oculus_card_test_layer(16, 75, 480, 634, 233) then return 26 end if
    if exec_anomalous_oculus_card_tween(start, target, 6) != target then return 27 end if
    # Reverse from the displayed sample, including its partial opacity.
    if exec_anomalous_oculus_card_tween(sample, start, 0) != sample then return 28 end if
    if exec_anomalous_oculus_card_tween(sample, start, 1) != exec_anomalous_oculus_card_test_layer(43, 145, 451, 496, 151) then return 29 end if
    if exec_anomalous_oculus_card_tween(sample, start, 6) != start then return 30 end if

    let mut step: i64 = 0
    let mut alpha: i64 = -1
    while step <= 6 do
        if exec_anomalous_oculus_card_tween(sample, sample, step) != sample then return 31 end if
        if exec_anomalous_oculus_card_tween(0, 0, step) != 0 then return 32 end if
        let shown = exec_anomalous_oculus_card_tween(0, target, step)
        let hidden = exec_anomalous_oculus_card_tween(target, 0, step)
        if (shown >> 40) <= alpha then return 33 end if
        alpha = shown >> 40
        if step == 0 and shown != 0 then return 34 end if
        if step == 6 then
            if shown != target or hidden != 0 then return 35 end if
        else
            if hidden + (alpha << 40) != target then return 36 end if
        end if
        # The returning card starts slightly inset around its own centre.
        if step == 1 and shown != exec_anomalous_oculus_card_test_layer(18, 77, 476, 630, 101) then return 37 end if
        step = step + 1
    end while
    return 0
end fn

fn exec_anomalous_oculus_card_test_profile() -> i64
    let left = exec_anomalous_oculus_card_bounds(8, 56, 1008, 656)
    let peer = exec_anomalous_oculus_card_bounds(781, 482, 235, 230)
    let one: i64 = 1
    let two: i64 = 2
    let three: i64 = 3
    let workspace = left + (one << 42)
    let input = left + (two << 40) + (three << 42)
    let home = one << 46
    let focus = one << 47
    let stage = input + (three << 44)
    if exec_anomalous_oculus_desk_profile_valid(workspace, peer) != 1 then return 38 end if
    if exec_anomalous_oculus_desk_profile_valid(stage + home + focus, peer) != 1 then return 39 end if
    if exec_anomalous_oculus_desk_profile_valid(0, 0) != 0 then return 40 end if
    if exec_anomalous_oculus_desk_profile_valid(workspace + (one << 58), peer) != 0 then return 41 end if
    if exec_anomalous_oculus_desk_profile_valid(input, peer + (one << 40)) != 0 then return 42 end if
    if exec_anomalous_oculus_desk_profile_valid(workspace + (one << 40), peer) != 0 then return 43 end if
    if exec_anomalous_oculus_desk_profile_valid(workspace + home, peer) != 0 then return 44 end if
    if exec_anomalous_oculus_desk_profile_valid(workspace + (one << 48), peer) != 0 then return 45 end if
    if exec_anomalous_oculus_desk_profile_valid(stage + (one << 48), peer) != 0 then return 46 end if
    if exec_anomalous_oculus_desk_profile_valid(workspace - 1, peer) != 0 then return 47 end if
    if exec_anomalous_oculus_desk_profile_valid(workspace - (one << 10), peer) != 0 then return 48 end if
    if exec_anomalous_oculus_desk_profile_valid(input, peer - (one << 20)) != 0 then return 49 end if
    if exec_anomalous_oculus_desk_profile_valid(input, peer - (one << 30)) != 0 then return 50 end if
    if exec_anomalous_oculus_desk_profile_valid(input, peer + 1) != 0 then return 51 end if
    if exec_anomalous_oculus_desk_profile_valid(input, peer + (one << 10)) != 0 then return 52 end if
    let mut edge: i64 = 0
    while edge < 1024 do
        let across = workspace + (one << 44) + (edge << 48)
        let down = input + (two << 44) + home + focus + (edge << 48)
        let valid_x = exec_anomalous_oculus_desk_profile_valid(across, peer)
        let valid_y = exec_anomalous_oculus_desk_profile_valid(down, peer)
        if edge >= 267 and edge <= 757 then
            if valid_x != 1 then return 53 end if
        else if valid_x != 0 then return 54 end if
        if edge >= 314 and edge <= 462 then
            if valid_y != 1 then return 55 end if
        else if valid_y != 0 then return 56 end if
        edge = edge + 1
    end while
    if exec_anomalous_oculus_desk_profile_changed(input, peer, input, peer, 0) != 0 then return 57 end if
    if exec_anomalous_oculus_desk_profile_changed(input, peer, input + focus, peer, 0) != 0 then return 58 end if
    if exec_anomalous_oculus_desk_profile_changed(stage, peer, stage + focus, peer, 0) != 1 then return 59 end if
    if exec_anomalous_oculus_desk_profile_changed(stage, peer, stage + focus, peer, 1) != 0 then return 60 end if
    if exec_anomalous_oculus_desk_profile_changed(stage + home, peer, stage + home + focus, peer, 0) != 0 then return 61 end if
    if exec_anomalous_oculus_desk_profile_changed(stage, peer, stage + home, peer, 0) != 1 then return 62 end if
    if exec_anomalous_oculus_desk_profile_changed(input, peer, input, peer - 1, 0) != 1 then return 63 end if
    if exec_anomalous_oculus_desk_profile_changed(workspace, peer, input, peer, 0) != 1 then return 64 end if
    return 0
end fn

fn exec_anomalous_oculus_card_test_frame(box: i64) -> i64
    let x = exec_anomalous_oculus_card_x(box)
    let y = exec_anomalous_oculus_card_y(box)
    let w = exec_anomalous_oculus_card_width(box)
    let h = exec_anomalous_oculus_card_height(box)
    # Check the first and last covered pixels and both adjacent misses
    # on every row, including the two transitions to the full-width body.
    let mut row: i64 = 0
    while row < h do
        let mut left = x
        let mut right = x + w
        if row < 40 then right = right - 40 + row end if
        if row >= h - 40 then left = left + row - h + 41 end if
        if exec_anomalous_oculus_card_contains(2, box, left, y + row) != 1 then return 71 end if
        if exec_anomalous_oculus_card_contains(2, box, left - 1, y + row) != 0 then return 72 end if
        if exec_anomalous_oculus_card_contains(2, box, right - 1, y + row) != 1 then return 73 end if
        if exec_anomalous_oculus_card_contains(2, box, right, y + row) != 0 then return 74 end if
        # A rectangular peer under the cutouts still accepts both edges.
        if exec_anomalous_oculus_card_contains(1, box, x, y + row) != 1 then return 75 end if
        if exec_anomalous_oculus_card_contains(3, box, x + w - 1, y + row) != 1 then return 76 end if
        row = row + 1
    end while
    if exec_anomalous_oculus_card_contains(2, box, x, y - 1) != 0 then return 77 end if
    if exec_anomalous_oculus_card_contains(2, box, x + w - 1, y + h) != 0 then return 78 end if
    if exec_anomalous_oculus_card_contains(2, box, x + w - card_grip, y + h - card_grip) != 1 then return 79 end if
    if exec_anomalous_oculus_card_contains(99, box, x + w - 1, y) != 1 then return 80 end if
    if exec_anomalous_oculus_card_contains(0, box, x + w, y) != 0 then return 81 end if
    return 0
end fn

fn main() -> i64
    let minimum = exec_anomalous_oculus_card_bounds(781, 482, card_min_width, card_min_height)
    let frame = exec_anomalous_oculus_card_test_frame(minimum)
    if frame != 0 then return frame end if
    let preview = exec_anomalous_oculus_card_test_frame(exec_anomalous_oculus_card_test_layer(8, 56, 1008, 656, 191))
    if preview != 0 then return preview end if
    if exec_anomalous_oculus_card_contains(2, 0, 0, 0) != 0 then return 82 end if
    if exec_anomalous_oculus_reactor_bounds(0, 512, 394) != exec_anomalous_oculus_card_bounds(62, 195, 430, 398) then return 65 end if
    if exec_anomalous_oculus_reactor_bounds(1, 512, 394) != exec_anomalous_oculus_card_bounds(532, 195, 430, 398) then return 66 end if
    let nw = exec_anomalous_oculus_reactor_bounds(0, 0, 0)
    let se = exec_anomalous_oculus_reactor_bounds(1, 1023, 767)
    if nw != exec_anomalous_oculus_card_bounds(8, 56, 430, 398) then return 67 end if
    if se != exec_anomalous_oculus_card_bounds(586, 314, 430, 398) then return 68 end if
    if exec_anomalous_oculus_card_x(exec_anomalous_oculus_reactor_bounds(1, 0, 0)) != 478 then return 69 end if
    if exec_anomalous_oculus_card_x(exec_anomalous_oculus_reactor_bounds(0, 1023, 767)) != 116 then return 70 end if
    let check = exec_anomalous_oculus_card_test_limits()
    if check != 0 then return check end if
    let original = exec_anomalous_oculus_card_bounds(62, 195, 430, 398)
    let small = exec_anomalous_oculus_card_resize(original, -110, -88)
    if small != exec_anomalous_oculus_card_bounds(62, 195, 320, 310) then return 7 end if
    if exec_anomalous_oculus_card_resize(small, 10, 0) != exec_anomalous_oculus_card_bounds(62, 195, 330, 310) then return 8 end if
    if exec_anomalous_oculus_card_resize(small, 0, -10) != exec_anomalous_oculus_card_bounds(62, 195, 320, 300) then return 9 end if
    let peer = exec_anomalous_oculus_card_bounds(532, 195, 302, 240)
    # The alignment target depends on which of the two resized cards moves.
    if exec_anomalous_oculus_card_move(small, peer, 145, -11, 1) != exec_anomalous_oculus_card_bounds(212, 195, 320, 310) then return 10 end if
    if exec_anomalous_oculus_card_move(peer, small, -144, 9, 1) != exec_anomalous_oculus_card_bounds(382, 195, 302, 240) then return 11 end if
    let near = exec_anomalous_oculus_card_move(small, peer, 145, -11, 0)
    if near != exec_anomalous_oculus_card_bounds(207, 184, 320, 310) then return 12 end if
    if exec_anomalous_oculus_card_move(near, peer, 0, 0, 1) != near then return 13 end if
    let divider = exec_anomalous_oculus_card_test_divider()
    if divider != 0 then return divider end if
    let tween = exec_anomalous_oculus_card_test_tween()
    if tween != 0 then return tween end if
    return exec_anomalous_oculus_card_test_profile()
end fn
