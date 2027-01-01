# Commands specific to the built-in desks supplement the shared catalogue.
module oculus.guest.model
import oculus.lambda.desk_actions
import oculus.guest.draw
import vessels.atoma

pub const workspace_tab: i64 = 20
pub const input_tab: i64 = 21
pub const first_atom: i64 = 22
pub const last_atom: i64 = 25
pub const reset_bindings: i64 = 26
pub const dismiss: i64 = 27
pub const first_card: i64 = 28
pub const second_card: i64 = 29
pub const history_undo: i64 = 30
pub const history_redo: i64 = 31
pub const snap_toggle: i64 = 32
pub const desktop_layer: i64 = 33
pub const wiring_layer: i64 = 34
pub const desk_list: i64 = 35
pub const canvas_motion: i64 = 36
pub const drawer_toggle: i64 = 37
pub const drawer_settings: i64 = 38
pub const explore_unibar: i64 = 39
# Private Settings controls. The four edge IDs follow the placement order.
pub const drawer_edge_start: i64 = 40
pub const drawer_position: i64 = 44
pub const drawer_slide: i64 = 45
pub const drawer_map: i64 = 46
pub const atoma_status: i64 = 47
pub const card_motion: i64 = 48
pub const canvas_ember_tide: i64 = 49
pub const bind_start: i64 = 50
pub const binding_count: i64 = 13
pub const canvas_tune: i64 = 63

let* canvas_live: i64 = 0
let* cards_animate: i64 = 1

pub fn exec_anomalous_oculus_card_motion_enabled() -> i64
    return cards_animate
end fn

pub fn exec_anomalous_oculus_card_motion_toggle()
    cards_animate = 1 - cards_animate
end fn

# Canvas rows follow Theme. Keep the shared Lambda action IDs stable.
pub fn exec_anomalous_oculus_canvas_source_index(action: i64) -> i64
    if action == action_source_plain then return 1 end if
    if action == action_source_field then return 2 end if
    if action == canvas_ember_tide then return 3 end if
    return 0
end fn

# UCAP v1 uses stable source ordinals, never action IDs. A zero result
# means there is no supported profile. Bits 15 and 14 hold theme and motion.
pub fn exec_anomalous_oculus_canvas_profile(source: i64, palette: i64, phase: i64, light: i64, live: i64) -> i64
    let row = exec_anomalous_oculus_canvas_source_index(source)
    if row == 0 then return 0 end if
    if palette < 0 then return 0 end if
    if palette > 2 then return 0 end if
    if phase < 0 then return 0 end if
    if phase > 511 then return 0 end if
    if light < 0 then return 0 end if
    if light > 1 then return 0 end if
    if live < 0 then return 0 end if
    if live > 1 then return 0 end if
    return 0x43410000 + light * 32768 + live * 16384 + (row - 1) * 4096 + palette * 1024 + phase * 2
end fn

pub fn exec_anomalous_oculus_canvas_profile_source(word: i64) -> i64
    if word / 65536 != 0x4341 then return 0 end if
    if word % 2 != 0 then return 0 end if
    if word / 1024 % 4 == 3 then return 0 end if
    let source = word / 4096 % 4
    if source == 0 then return action_source_plain end if
    if source == 1 then return action_source_field end if
    if source == 2 then return canvas_ember_tide end if
    return 0
end fn

pub fn exec_anomalous_oculus_canvas_motion_enabled() -> i64
    return canvas_live
end fn

pub fn exec_anomalous_oculus_canvas_motion_toggle()
    canvas_live = 1 - canvas_live
end fn

pub fn exec_anomalous_oculus_tide_name(palette: i64) -> text
    if palette == 1 then return "Lagoon" end if
    if palette == 2 then return "Iris" end if
    return "Copper"
end fn

# A drag stops at either end of the track. Playback and key steps wrap.
pub fn exec_anomalous_oculus_tide_seek(x: i64) -> i64
    if x < 0 then return 0 end if
    if x > 511 then return 511 end if
    return x
end fn

pub fn exec_anomalous_oculus_tide_step(phase: i64, delta: i64) -> i64
    return ((phase & 511) + (delta & 511)) & 511
end fn

pub fn exec_anomalous_oculus_command_title(action: i64) -> text
    if action == permission_hub then return "Permissions" end if
    if action == tutor_library then return "Tutor" end if
    if action == atoma_status then return exec_anomalous_vessels_atoma_name() end if
    if action == explore_unibar then return "Explore UNIBAR" end if
    if action == history_undo then return "Undo" end if
    if action == history_redo then return "Redo" end if
    if action == snap_toggle then return "Snap cards" end if
    if action == desktop_layer then return "Desktop" end if
    if action == wiring_layer then return "Wiring" end if
    if action == desk_list then return "Desks" end if
    if action == drawer_toggle then return "Drawer" end if
    if action == drawer_settings then return "Drawer settings" end if
    if action == card_motion then return "Card motion" end if
    if action == canvas_ember_tide then return "Ember tide" end if
    if action == canvas_tune then return "Tune Ember tide" end if
    if action == canvas_motion then
        if canvas_live == 1 then return "Pause canvas motion" end if
        return "Enable canvas motion"
    end if
    if action == workspace_tab then return "Workspace" end if
    if action == input_tab then return "Input" end if
    if action == first_atom then return "Geometry" end if
    if action == first_atom + 1 then return "Session" end if
    if action == first_atom + 2 then return "Pointer" end if
    if action == last_atom then return "Keyboard" end if
    if action == reset_bindings then return "Reset shortcuts" end if
    if action == dismiss then return "Close" end if
    if action == action_quit then return "Return to shell" end if
    return desk_title(action)
end fn

# US set 1 make codes. Extended keys never alias letters.
pub fn exec_anomalous_oculus_input_scan_symbol(raw: i64) -> i64
    let code = raw & 255
    if code >= 2 then
        if code <= 10 then return code + 47 end if
    end if
    if code == 11 then return 48 end if
    if code == 41 then return 96 end if
    if code == 53 then return 47 end if
    if code < 16 then return 0 end if
    if code <= 25 then return exec_anomalous_oculus_text_octet("qwertyuiop", code - 16) end if
    if code < 30 then return 0 end if
    if code <= 38 then return exec_anomalous_oculus_text_octet("asdfghjkl", code - 30) end if
    if code < 44 then return 0 end if
    if code <= 50 then return exec_anomalous_oculus_text_octet("zxcvbnm", code - 44) end if
    if code == 57 then return 32 end if
    return 0
end fn

# Seven nine-bit entries per bank. Zero inherits the catalogue default,
# one clears the binding. Other entries store a six-bit symbol and the
# three modifiers delivered by the guest keyboard.
const shortcut_bank_size: i64 = 7
let* shortcut_bank_first: i64 = 0
let* shortcut_bank_second: i64 = 0

pub fn exec_anomalous_oculus_shortcut_action(index: i64) -> i64
    # Guest-only bindings follow the nine shared catalogue entries.
    if index == 9 then return history_undo end if
    if index == 10 then return history_redo end if
    if index == 11 then return canvas_motion end if
    if index == 12 then return drawer_toggle end if
    let mut action: i64 = 1
    let mut seen: i64 = 0
    while action <= action_quit do
        if desk_key(action) != 0 then
            if seen == index then return action end if
            seen = seen + 1
        end if
        action = action + 1
    end while
    return 0
end fn

pub fn exec_anomalous_oculus_shortcut_default_key(action: i64) -> i64
    if action == history_undo then return 122 end if
    if action == history_redo then return 121 end if
    if action == canvas_motion then return 109 end if
    if action == drawer_toggle then return 100 end if
    return desk_key(action)
end fn

pub fn exec_anomalous_oculus_shortcut_default_mods(action: i64) -> i64
    if action == history_undo then return 2 end if
    if action == history_redo then return 2 end if
    return desk_mods(action)
end fn

fn exec_anomalous_oculus_shortcut_override(index: i64) -> i64
    let mut bank = shortcut_bank_first
    if index >= shortcut_bank_size then bank = shortcut_bank_second end if
    return (bank >> (9 * (index % shortcut_bank_size))) & 511
end fn

pub fn exec_anomalous_oculus_shortcut_changed(index: i64) -> i64
    if index < 0 then return 0 end if
    if index >= binding_count then return 0 end if
    if exec_anomalous_oculus_shortcut_override(index) != 0 then return 1 end if
    return 0
end fn

pub fn exec_anomalous_oculus_shortcut_key(index: i64) -> i64
    if index < 0 then return 0 end if
    if index >= binding_count then return 0 end if
    let symbol = exec_anomalous_oculus_shortcut_override(index) & 63
    if symbol == 0 then return exec_anomalous_oculus_shortcut_default_key(exec_anomalous_oculus_shortcut_action(index)) end if
    if symbol == 1 then return 0 end if
    if symbol < 32 then return symbol + 45 end if
    return symbol + 64
end fn

pub fn exec_anomalous_oculus_shortcut_mods(index: i64) -> i64
    if index < 0 then return 0 end if
    if index >= binding_count then return 0 end if
    let value = exec_anomalous_oculus_shortcut_override(index)
    if value != 0 then return value >> 6 end if
    return exec_anomalous_oculus_shortcut_default_mods(exec_anomalous_oculus_shortcut_action(index))
end fn

pub fn exec_anomalous_oculus_shortcut_index(action: i64) -> i64
    let mut i: i64 = 0
    while i < binding_count do
        if exec_anomalous_oculus_shortcut_action(i) == action then return i end if
        i = i + 1
    end while
    return -1
end fn

pub fn exec_anomalous_oculus_shortcut_modifiers(action: i64) -> i64
    return exec_anomalous_oculus_shortcut_mods(exec_anomalous_oculus_shortcut_index(action))
end fn

pub fn exec_anomalous_oculus_shortcut_resolve(key: i64, mods: i64) -> i64
    # Modifier makes and non-printing keys must never select an empty row.
    if key == 0 then return 0 end if
    let mut i: i64 = 0
    while i < binding_count do
        if exec_anomalous_oculus_shortcut_key(i) == key then
            if exec_anomalous_oculus_shortcut_mods(i) == mods then return exec_anomalous_oculus_shortcut_action(i) end if
        end if
        i = i + 1
    end while
    return 0
end fn

# Zero means success, a positive value names the current owner, and
# negative means unsupported or reserved. Check before changing either bank.
pub fn exec_anomalous_oculus_shortcut_assign(index: i64, key: i64, mods: i64) -> i64
    if index < 0 then return -1 end if
    if index >= binding_count then return -1 end if
    if mods < 0 then return -1 end if
    if mods >= 6 then return -1 end if
    let mut value: i64 = 1
    if key == 0 then
        if mods != 0 then return -1 end if
    else
        if key < 47 then return -1 end if
        if key > 122 then return -1 end if
        if key == 47 then
            if mods == 0 then return -1 end if
        end if
        if key == 112 then
            if mods == 3 then return -1 end if
        end if
        if key <= 57 then value = key - 45
        else if key >= 96 then value = key - 64
        else return -1 end if
        value = value + (mods << 6)
        let action = exec_anomalous_oculus_shortcut_action(index)
        let existing = exec_anomalous_oculus_shortcut_resolve(key, mods)
        if existing != 0 then
            if existing != action then return existing end if
        end if
        if key == exec_anomalous_oculus_shortcut_default_key(action) then
            if mods == exec_anomalous_oculus_shortcut_default_mods(action) then value = 0 end if
        end if
    end if
    let shift = 9 * (index % shortcut_bank_size)
    let change = (value << shift) - (exec_anomalous_oculus_shortcut_override(index) << shift)
    if index < shortcut_bank_size then shortcut_bank_first = shortcut_bank_first + change
    else shortcut_bank_second = shortcut_bank_second + change end if
    return 0
end fn

pub fn exec_anomalous_oculus_shortcut_restore(index: i64) -> i64
    let action = exec_anomalous_oculus_shortcut_action(index)
    return exec_anomalous_oculus_shortcut_assign(index, exec_anomalous_oculus_shortcut_default_key(action), exec_anomalous_oculus_shortcut_default_mods(action))
end fn

pub fn exec_anomalous_oculus_shortcut_rebind(index: i64, key: i64) -> i64
    if index < 0 then return 0 end if
    if index >= binding_count then return 0 end if
    if exec_anomalous_oculus_shortcut_assign(index, key, exec_anomalous_oculus_shortcut_mods(index)) == 0 then return 1 end if
    return 0
end fn

pub fn exec_anomalous_oculus_shortcut_reset()
    shortcut_bank_first = 0
    shortcut_bank_second = 0
end fn

# Six-bit tokens leave room for digits in a named Reactor view. The
# command palette retains 24 characters and its special key syntax.
# Store the first token in the low bits so appending never shifts it.
let* query: i64 = 0
let* query_tail: i64 = 0
let* query_end: i64 = 0
let* length: i64 = 0
# Only the fifth character of a "key " query can be a non-letter key.
# Token 28 names that ASCII byte without widening every five-bit token.
let* query_symbol: i64 = 0

fn exec_anomalous_oculus_palette_token(key: i64) -> i64
    if key == 32 then return 27 end if
    if key >= 97 then
        if key <= 122 then return key - 96 end if
    end if
    if key >= 65 then
        if key <= 90 then return key - 64 end if
    end if
    return 0
end fn

pub fn exec_anomalous_oculus_palette_query_clear()
    query = 0
    query_tail = 0
    query_symbol = 0
    query_end = 0
    length = 0
end fn

fn exec_anomalous_oculus_palette_query_token(index: i64) -> i64
    if index < 0 then return 0 end if
    if index >= length then return 0 end if
    if index < 10 then return (query >> (index * 6)) & 63 end if
    if index < 20 then return (query_tail >> ((index - 10) * 6)) & 63 end if
    return (query_end >> ((index - 20) * 6)) & 63
end fn

pub fn exec_anomalous_oculus_palette_query_char(index: i64) -> i64
    let code = exec_anomalous_oculus_palette_query_token(index)
    if code == 0 then return 0 end if
    if code == 27 then return 32 end if
    if code == 28 then return query_symbol end if
    if code >= 29 then return code + 19 end if
    return code + 64
end fn

fn exec_anomalous_oculus_palette_key_prefix() -> i64
    if exec_anomalous_oculus_palette_query_char(0) != 75 then return 0 end if
    if exec_anomalous_oculus_palette_query_char(1) != 69 then return 0 end if
    if exec_anomalous_oculus_palette_query_char(2) != 89 then return 0 end if
    if exec_anomalous_oculus_palette_query_char(3) != 32 then return 0 end if
    return 1
end fn

pub fn exec_anomalous_oculus_palette_key_pending() -> i64
    if length != 4 then return 0 end if
    return exec_anomalous_oculus_palette_key_prefix()
end fn

pub fn exec_anomalous_oculus_palette_query_edit(key: i64)
    exec_anomalous_oculus_query_edit(key, 0)
end fn

pub fn exec_anomalous_oculus_reactor_edit(key: i64)
    exec_anomalous_oculus_query_edit(key, 1)
end fn

fn exec_anomalous_oculus_query_edit(key: i64, reactor: i64)
    if key == 8 then
        if length == 0 then return end if
        length = length - 1
        let one: i64 = 1
        let mask = (one << ((length % 10) * 6)) - 1
        if length < 10 then query = query & mask
        else if length < 20 then query_tail = query_tail & mask
        else query_end = query_end & mask end if
        return
    end if
    if length >= 24 then return end if
    let mut code = exec_anomalous_oculus_palette_token(key)
    if reactor == 1 then
        if length >= 20 then return end if
        if key >= 48 then
            if key <= 57 then code = key - 19 end if
        end if
        if code == 0 then return end if
    end if
    if code == 0 then
        if exec_anomalous_oculus_palette_key_pending() == 0 then return end if
        # Slash, digits and backtick use their unshifted base symbols.
        if key != 96 then
            if key < 47 then return end if
            if key > 57 then return end if
        end if
        query_symbol = key
        code = 28
    end if
    if code == 27 then
        if length == 0 then return end if
        if exec_anomalous_oculus_palette_query_token(length - 1) == 27 then return end if
    end if
    let bits = code << ((length % 10) * 6)
    if length < 10 then query = query + bits
    else if length < 20 then query_tail = query_tail + bits
    else query_end = query_end + bits end if
    length = length + 1
end fn

pub fn exec_anomalous_oculus_palette_query_size() -> i64
    return length
end fn

pub fn exec_anomalous_oculus_palette_settings_action(action: i64) -> i64
    if action == permission_hub then return 1 end if
    if action >= action_category_appearance then
        if action <= action_theme then return 1 end if
    end if
    if action == action_canvas then return 1 end if
    if exec_anomalous_oculus_canvas_source_index(action) != 0 then return 1 end if
    if action == canvas_tune then return 1 end if
    if action == canvas_motion then return 1 end if
    if action == card_motion then return 1 end if
    if action == drawer_settings then return 1 end if
    if action == reset_bindings then return 1 end if
    return 0
end fn

fn exec_anomalous_oculus_palette_keywords(action: i64) -> text
    if action == permission_hub then return "privacy grants workflow agent policy data access frame usage meter" end if
    if action == tutor_library then return "help guide documentation tutorial" end if
    if action == atoma_status then return "agent connection" end if
    if action == action_category_display then return "screen resolution refresh output monitor adapter edid" end if
    if action == action_category_shortcuts then return "hotkeys bindings remap keys" end if
    if action == action_category_appearance then return "personalization colors" end if
    if action == action_theme then return "dark light colors appearance" end if
    if action == action_canvas then return "wallpaper background appearance" end if
    if action == action_source_plain then return "solid canvas" end if
    if action == action_source_field then return "animated canvas background mesh" end if
    if action == canvas_ember_tide then return "shader animated canvas background waves wallpaper" end if
    if action == canvas_tune then return "palette copper lagoon iris colors preview frame phase scrubber" end if
    if action == canvas_motion then return "animation particles drift ripple effects" end if
    if action == card_motion then return "animate animation transitions layout reduced motion" end if
    if action == drawer_settings then return "edge position anchor slide panel" end if
    if action == reset_bindings then return "restore default bindings" end if
    if action == action_settings then return "preferences configure" end if
    if action == action_activity then return "status input events" end if
    if action == action_reactor then return "open applications modules atoms" end if
    if action == action_shapes then return "data cards" end if
    if action == action_across then return "horizontal side by side divider" end if
    if action == action_down then return "vertical stack divider" end if
    if action == action_stage then return "maximize focus" end if
    if action == action_collapse then return "collapse split" end if
    if action == snap_toggle then return "align edges" end if
    if action == history_undo then return "history" end if
    if action == history_redo then return "history" end if
    if action == drawer_toggle then return "open side panel" end if
    if action == desk_list then return "switch tabs" end if
    if action == wiring_layer then return "connections input routes" end if
    if action == explore_unibar then return "tooltips toolbar" end if
    return ""
end fn

# Compare a slice of the folded query directly with immutable catalogue
# text. The field ends at its NUL, including for a partial match.
fn exec_anomalous_oculus_palette_contains(field: text, start: i64, stop: i64) -> i64
    let mut pos: i64 = 0
    while pos < 96 do
        let mut i = start
        while i < stop do
            let byte = exec_anomalous_oculus_text_octet(field, pos + i - start)
            if byte == 0 then return 0 end if
            if exec_anomalous_oculus_palette_token(byte) != exec_anomalous_oculus_palette_query_token(i) then break end if
            i = i + 1
        end while
        if i == stop then return 1 end if
        pos = pos + 1
    end while
    return 0
end fn

# Each project root and its two children pair the original desk words with
# two ten-character name banks. The freestanding presenter allocates no
# collections. Keep all slot selection here, independent of row order.
let* view_a: i64 = 0
let* view_b: i64 = 0
let* view_c: i64 = 0
let* view_d: i64 = 0
let* view_e: i64 = 0
let* view_f: i64 = 0
let* peer_a: i64 = 0
let* peer_b: i64 = 0
let* peer_c: i64 = 0
let* peer_d: i64 = 0
let* peer_e: i64 = 0
let* peer_f: i64 = 0
let* name_a: i64 = 0
let* name_b: i64 = 0
let* name_c: i64 = 0
let* name_d: i64 = 0
let* name_e: i64 = 0
let* name_f: i64 = 0
let* tail_a: i64 = 0
let* tail_b: i64 = 0
let* tail_c: i64 = 0
let* tail_d: i64 = 0
let* tail_e: i64 = 0
let* tail_f: i64 = 0

pub fn exec_anomalous_oculus_reactor_view(slot: i64) -> i64
    if slot == 0 then return view_a end if
    if slot == 1 then return view_b end if
    if slot == 2 then return view_c end if
    if slot == 3 then return view_d end if
    if slot == 4 then return view_e end if
    if slot == 5 then return view_f end if
    return 0
end fn

pub fn exec_anomalous_oculus_reactor_peer(slot: i64) -> i64
    if slot == 0 then return peer_a end if
    if slot == 1 then return peer_b end if
    if slot == 2 then return peer_c end if
    if slot == 3 then return peer_d end if
    if slot == 4 then return peer_e end if
    if slot == 5 then return peer_f end if
    return 0
end fn

fn exec_anomalous_oculus_reactor_name(slot: i64, bank: i64) -> i64
    if bank == 0 then
        if slot == 0 then return name_a end if
        if slot == 1 then return name_b end if
        if slot == 2 then return name_c end if
        if slot == 3 then return name_d end if
        if slot == 4 then return name_e end if
        if slot == 5 then return name_f end if
    else
        if slot == 0 then return tail_a end if
        if slot == 1 then return tail_b end if
        if slot == 2 then return tail_c end if
        if slot == 3 then return tail_d end if
        if slot == 4 then return tail_e end if
        if slot == 5 then return tail_f end if
    end if
    return 0
end fn

pub fn exec_anomalous_oculus_reactor_rename(slot: i64)
    exec_anomalous_oculus_palette_query_clear()
    query = exec_anomalous_oculus_reactor_name(slot, 0)
    query_tail = exec_anomalous_oculus_reactor_name(slot, 1)
    while length < 20 do
        length = length + 1
        if exec_anomalous_oculus_palette_query_token(length - 1) == 0 then
            length = length - 1
            return
        end if
    end while
end fn

# Never overwrite another slot because the new name happened to match.
pub fn exec_anomalous_oculus_reactor_name_ready(slot: i64) -> i64
    if slot < 0 then return 0 end if
    if slot > 5 then return 0 end if
    if length > 20 then return 0 end if
    if exec_anomalous_oculus_palette_query_token(length - 1) == 27 then exec_anomalous_oculus_reactor_edit(8) end if
    if length == 0 then return 0 end if
    if slot >= 4 then return 1 end if
    let other = slot + 1 - (slot % 2) * 2
    if exec_anomalous_oculus_reactor_name(other, 0) == query then
        if exec_anomalous_oculus_reactor_name(other, 1) == query_tail then return 0 end if
    end if
    return 1
end fn

pub fn exec_anomalous_oculus_reactor_query(bank: i64) -> i64
    if bank == 0 then return query end if
    return query_tail
end fn

# The host validates the whole launch record. Interactive edits come here
# only after checking the name and staging one exact four-word proposal.
pub fn exec_anomalous_oculus_reactor_install(slot: i64, view: i64, peer: i64, first: i64, last: i64)
    if slot == 0 then
        view_a = view
        peer_a = peer
        name_a = first
        tail_a = last
    else if slot == 1 then
        view_b = view
        peer_b = peer
        name_b = first
        tail_b = last
    else if slot == 2 then
        view_c = view
        peer_c = peer
        name_c = first
        tail_c = last
    else if slot == 3 then
        view_d = view
        peer_d = peer
        name_d = first
        tail_d = last
    else if slot == 4 then
        view_e = view
        peer_e = peer
        name_e = first
        tail_e = last
    else if slot == 5 then
        view_f = view
        peer_f = peer
        name_f = first
        tail_f = last
    end if
end fn

# Keep child rows packed. Removing a root leaves the two views with their
# application so they can be used again in a different project.
pub fn exec_anomalous_oculus_reactor_remove(slot: i64)
    let mut cleared = slot
    if slot == 0 then cleared = 1
    else if slot == 2 then cleared = 3 end if
    if cleared != slot then
        exec_anomalous_oculus_reactor_install(slot, exec_anomalous_oculus_reactor_view(cleared), exec_anomalous_oculus_reactor_peer(cleared),
            exec_anomalous_oculus_reactor_name(cleared, 0), exec_anomalous_oculus_reactor_name(cleared, 1))
    end if
    exec_anomalous_oculus_reactor_install(cleared, 0, 0, 0, 0)
end fn

pub fn exec_anomalous_oculus_workbench_owner(slot: i64) -> i64
    if slot >= 4 then return slot - 4 end if
    return slot / 2
end fn

fn exec_anomalous_oculus_reactor_letter(slot: i64, pos: i64) -> i64
    if pos >= 20 then return 0 end if
    return (exec_anomalous_oculus_reactor_name(slot, pos / 10) >> ((pos % 10) * 6)) & 63
end fn

pub fn exec_anomalous_oculus_reactor_char(slot: i64, pos: i64) -> i64
    let code = exec_anomalous_oculus_reactor_letter(slot, pos)
    if code == 0 then return 0 end if
    if code == 27 then return 32 end if
    if code >= 29 then return code + 19 end if
    if pos == 0 then return code + 64 end if
    return code + 96
end fn

fn exec_anomalous_oculus_reactor_contains(slot: i64, start: i64, stop: i64) -> i64
    if slot < 0 then return 0 end if
    let mut pos: i64 = 0
    while pos < 20 do
        let mut i = start
        while i < stop do
            let code = exec_anomalous_oculus_reactor_letter(slot, pos + i - start)
            if code == 0 then return 0 end if
            if code != exec_anomalous_oculus_palette_query_token(i) then break end if
            i = i + 1
        end while
        if i == stop then return 1 end if
        pos = pos + 1
    end while
    return 0
end fn

# Each word must belong to the same application or one of the row's
# fields. A literal "key" here finds Keyboard, never a shortcut binding.
pub fn exec_anomalous_oculus_reactor_match(app: text, title: text, section: text) -> i64
    return exec_anomalous_oculus_reactor_matches(app, title, section, -1)
end fn

pub fn exec_anomalous_oculus_reactor_matches(app: text, title: text, section: text, slot: i64) -> i64
    let mut start: i64 = 0
    while start < length do
        let mut stop = start
        while stop < length do
            if exec_anomalous_oculus_palette_query_token(stop) == 27 then break end if
            stop = stop + 1
        end while
        if exec_anomalous_oculus_palette_contains(app, start, stop) == 0 then
            if exec_anomalous_oculus_palette_contains(title, start, stop) == 0 then
                if exec_anomalous_oculus_palette_contains(section, start, stop) == 0 then
                    if exec_anomalous_oculus_reactor_contains(slot, start, stop) == 0 then
                        if slot < 0 then return 0 end if
                        if slot >= 4 then return 0 end if
                        if exec_anomalous_oculus_reactor_contains(4 + slot / 2, start, stop) == 0 then return 0 end if
                    end if
                end if
            end if
        end if
        start = stop + 1
    end while
    return 1
end fn

# Return the requested base key, zero for an explicitly cleared row or
# -1 for an ordinary text query. Trailing space is already trimmed.
fn exec_anomalous_oculus_palette_key_filter(size: i64) -> i64
    if size == 7 then
        if exec_anomalous_oculus_palette_contains("unbound", 0, size) == 1 then return 0 end if
    end if
    if size != 5 then return -1 end if
    if exec_anomalous_oculus_palette_key_prefix() == 0 then return -1 end if
    let key = exec_anomalous_oculus_palette_query_char(4)
    if key >= 65 then
        if key <= 90 then return key + 32 end if
    end if
    return key
end fn

# A header query can only select a binding, never execute the command.
# Pack the thirteen one-based slots in rank order. The low nibble is
# the best match and a zero terminates the list, including an empty one.
pub fn exec_anomalous_oculus_shortcut_search() -> i64
    let mut slots: i64 = 0
    let mut shift: i64 = 0
    let mut rank: i64 = 1
    while rank <= 3 do
        let mut index: i64 = 0
        while index < binding_count do
            if exec_anomalous_oculus_command_rank(exec_anomalous_oculus_shortcut_action(index)) == rank then
                slots = slots + ((index + 1) << shift)
                shift = shift + 4
            end if
            index = index + 1
        end while
        rank = rank + 1
    end while
    return slots
end fn

pub fn exec_anomalous_oculus_shortcut_search_slot(slots: i64, row: i64) -> i64
    if row < 0 then return -1 end if
    if row >= binding_count then return -1 end if
    return ((slots >> (row * 4)) & 15) - 1
end fn

# Stable ranks follow Dimension. Zero excludes a row.
pub fn exec_anomalous_oculus_command_rank(action: i64) -> i64
    let mut size = length
    if exec_anomalous_oculus_palette_query_token(size - 1) == 27 then size = size - 1 end if
    if size == 0 then return 3 end if
    let key = exec_anomalous_oculus_palette_key_filter(size)
    if key >= 0 then
        # Search all modifier variants, but never treat a command that
        # has no editable slot as an unbound shortcut.
        let slot = exec_anomalous_oculus_shortcut_index(action)
        if slot < 0 then return 0 end if
        if exec_anomalous_oculus_shortcut_key(slot) == key then return 3 end if
        return 0
    end if
    let name = exec_anomalous_oculus_command_title(action)
    let mut i: i64 = 0
    while i < size do
        if exec_anomalous_oculus_palette_token(exec_anomalous_oculus_text_octet(name, i)) != exec_anomalous_oculus_palette_query_token(i) then break end if
        i = i + 1
    end while
    if i == size then
        if exec_anomalous_oculus_text_octet(name, size) == 0 then return 1 end if
        return 2
    end if
    let mut start: i64 = 0
    while start < size do
        let mut stop = start
        while stop < size do
            if exec_anomalous_oculus_palette_query_token(stop) == 27 then break end if
            stop = stop + 1
        end while
        if exec_anomalous_oculus_palette_contains(name, start, stop) == 0 then
            if exec_anomalous_oculus_palette_contains(exec_anomalous_oculus_command_category(action), start, stop) == 0 then
                if exec_anomalous_oculus_palette_contains(exec_anomalous_oculus_palette_keywords(action), start, stop) == 0 then return 0 end if
            end if
        end if
        start = stop + 1
    end while
    return 3
end fn

pub fn exec_anomalous_oculus_command_matches(action: i64) -> i64
    if exec_anomalous_oculus_command_rank(action) == 0 then return 0 end if
    return 1
end fn

pub fn exec_anomalous_oculus_command_category(action: i64) -> text
    if exec_anomalous_oculus_palette_settings_action(action) == 1 then return "SETTINGS" end if
    if action == action_settings then return "SYSTEM" end if
    if action == action_commands then return "SYSTEM" end if
    if action == permission_hub then return "SYSTEM" end if
    if action == tutor_library then return "SYSTEM" end if
    if action == atoma_status then return "SYSTEM" end if
    if action <= action_collapse then return "ARRANGEMENT" end if
    if action == history_undo then return "ARRANGEMENT" end if
    if action == history_redo then return "ARRANGEMENT" end if
    if action == snap_toggle then return "ARRANGEMENT" end if
    if action == action_next_shape then return "CARDS" end if
    if action == action_activity then return "SYSTEM" end if
    if action == action_reactor then return "ATOMS" end if
    if action == action_shapes then return "CARDS" end if
    if action == action_quit then return "SYSTEM" end if
    if action >= first_atom then
        if action <= last_atom then return "ATOMS" end if
    end if
    return "DESKTOP"
end fn

pub fn exec_anomalous_oculus_command_detail(action: i64) -> text
    if action == permission_hub then return "Review access to data, workflows and agents." end if
    if action == tutor_library then return "Find a guide for this desktop." end if
    if action == atoma_status then return "Check the default agent's connection." end if
    if action == action_commands then return "Search the commands on this desk." end if
    if action == explore_unibar then return "Left or Right to browse, Tab for the related action." end if
    if action == action_across then return "Drag the divider or use Shift + Left / Right." end if
    if action == action_down then return "Drag the divider or use Shift + Up / Down." end if
    if action == action_stage then return "Give the selected card the full desk." end if
    if action == action_collapse then return "Release the cards from their arrangement." end if
    if action == action_next_shape then return "Move focus to the other card." end if
    if action == action_home then return "Set the stage aside or bring it back." end if
    if action == action_activity then return "Inspect live keyboard and pointer activity." end if
    if action == action_settings then return "Personalize the desktop and its controls." end if
    if action == action_category_appearance then return "Theme, backdrop and canvas effects." end if
    if action == action_category_shortcuts then return "Browse, change or reset key assignments." end if
    if action == action_category_display then return "Adapter, renderer and current output." end if
    if action == action_theme then return "Switch between light and dark." end if
    if action == action_reactor then return "Place an instrument on this desk." end if
    if action == action_shapes then return "See which shapes belong to the active desk." end if
    if action == action_canvas then return "Choose a theme and a background." end if
    if action == action_source_plain then return "Use the Lambda field with a soft vignette." end if
    if action == action_source_field then return "Draw a field that responds to the pointer." end if
    if action == canvas_ember_tide then return "Draw waves of light with a built-in shader." end if
    if action == canvas_tune then return "Preview colors and choose a frame." end if
    if action == card_motion then
        if cards_animate == 1 then return "Turn off transitions between card layouts." end if
        return "Turn on transitions between card layouts."
    end if
    if action == canvas_motion then
        if canvas_live == 1 then return "Hold the current backdrop in place." end if
        return "Animate the field or shader and ripple on click."
    end if
    if action == action_quit then return "End this session and return to the shell." end if
    if action == history_undo then return "Restore this desk before the last edit." end if
    if action == history_redo then return "Reapply the last edit on this desk." end if
    if action == snap_toggle then return "Toggle alignment to the neighbouring card." end if
    if action == desktop_layer then return "Return to the cards on this desk." end if
    if action == wiring_layer then return "Inspect the inputs behind the live cards." end if
    if action == desk_list then return "Switch between this session's desks." end if
    if action == drawer_toggle then return "Open your desktop tools." end if
    if action == drawer_settings then return "Choose an edge, position and slide animation." end if
    if action == reset_bindings then return "Restore all default shortcuts." end if
    if action == workspace_tab then return "Switch to the Workspace desk." end if
    if action == input_tab then return "Switch to the Input desk." end if
    if action == first_atom then return "Measure the current card against the display." end if
    if action == first_atom + 1 then return "Count delivered input events." end if
    if action == first_atom + 2 then return "Track the pointer across the surface." end if
    if action == last_atom then return "Inspect the last make code and modifiers." end if
    return ""
end fn

# Stable IDs are also the offset from F1 in the host's guide launcher.
# Aliases and step text are data only. Navigation stays with the desktop.
pub const permission_hub: i64 = 170
pub const tutor_card_settings: i64 = 1
pub const tutor_display: i64 = 2
pub const tutor_shortcuts: i64 = 3
pub const tutor_workbench: i64 = 4
pub const tutor_count: i64 = 4
pub const tutor_done: i64 = 9
pub const tutor_library: i64 = 160
pub const tutor_stop: i64 = tutor_library + tutor_count + 1
pub const tutor_name: i64 = tutor_stop + 1

pub fn exec_anomalous_oculus_tutor_title(id: i64) -> text
    if id == tutor_card_settings then return "Configure a card" end if
    if id == tutor_display then return "Check the display renderer" end if
    if id == tutor_shortcuts then return "Change a shortcut" end if
    if id == tutor_workbench then return "Save a workbench" end if
    return ""
end fn

pub fn exec_anomalous_oculus_tutor_icon(id: i64) -> i64
    if id == tutor_display then return action_category_display end if
    if id == tutor_shortcuts then return action_category_shortcuts end if
    if id == tutor_workbench then return desk_list end if
    return action_settings
end fn

pub fn exec_anomalous_oculus_tutor_summary(id: i64) -> text
    if id == tutor_card_settings then return "Change a setting on the selected atom." end if
    if id == tutor_display then return "See which hardware is drawing this desktop." end if
    if id == tutor_shortcuts then return "Choose a command and record a different chord." end if
    if id == tutor_workbench then return "Name this layout or update the current project." end if
    return ""
end fn

pub fn exec_anomalous_oculus_tutor_steps(id: i64) -> i64
    if id == tutor_shortcuts then return 3 end if
    if id == tutor_display then return 1 end if
    return 2
end fn

pub fn exec_anomalous_oculus_tutor_matches(id: i64) -> i64
    if id < 1 then return 0 end if
    if id > tutor_count then return 0 end if
    let mut words = "how do i edit configure card settings widget atom options"
    if id == tutor_display then words = "how do i see gpu radeon graphics driver screen display settings"
    else if id == tutor_shortcuts then words = "how do i edit remap keyboard keys hotkey binding settings"
    else if id == tutor_workbench then words = "how do i create a new view project desk save layout" end if
    return exec_anomalous_oculus_reactor_match(exec_anomalous_oculus_tutor_title(id), exec_anomalous_oculus_tutor_summary(id), words)
end fn

pub fn exec_anomalous_oculus_tutor_instruction(id: i64, step: i64) -> text
    if id == tutor_display then
        if step == tutor_done then return "Display shows your active renderer." end if
        return "Open Display to see the current path."
    end if
    if id == tutor_shortcuts then
        if step == tutor_done then return "Your shortcut has changed." end if
        if step == 2 then return "Press a new key combination." end if
        if step == 1 then return "Select a command to change." end if
        return "Open Keyboard shortcuts."
    end if
    if id == tutor_workbench then
        if step == tutor_done then return "The project layout is saved." end if
        if step == 1 then return "Enter a name and press Enter." end if
        return "Open the workbench editor."
    end if
    if step == tutor_done then return "Your card setting has changed." end if
    if step == 1 then return "Toggle this option to try it." end if
    return "Open settings on the selected card."
end fn
