module oculus.guest.main
import oculus.guest.draw
import oculus.guest.card
import oculus.guest.drawer
import oculus.guest.tooltip
import oculus.guest.paint
import oculus.guest.model
import oculus.lambda.desk_actions
import oculus.lattice.stage_edges
import vesper.radeon
import vesper.edid
import vessels.atoma

@interop("host")
fn exec_anomalous_vessel_workspace_blur() -> i64
end fn
@interop("host")
fn exec_anomalous_vessel_workspace_input(wakes: i64) -> i64
end fn
@interop("host")
fn exec_anomalous_vessel_workspace_present() -> i64
end fn
@interop("host")
fn exec_anomalous_vessel_workspace_canvas_profile(profile: i64) -> i64
end fn
@interop("host")
fn exec_anomalous_vessel_workspace_desks_profile(first: i64, first_right: i64, second: i64, second_right: i64) -> i64
end fn
@interop("host")
fn exec_anomalous_vessel_workspace_views_profile(slot: i64, view: i64, peer: i64, first: i64, last: i64) -> i64
end fn
@interop("host")
fn exec_anomalous_vessel_workspace_display_word(index: i64) -> i64
end fn
@interop("host")
fn exec_anomalous_vessel_workspace_ember_tide(phase: i64, light: i64) -> i64
end fn

@interop("host")
fn exec_anomalous_vessel_workspace_ember_tide_palette(phase: i64, light: i64, palette: i64) -> i64
end fn

let* desk: i64 = 0
let* layout: i64 = 0
let* selected: i64 = 0
let* left_kind: i64 = 0
let* right_kind: i64 = 1
let* surface: i64 = 0
let* canvas_source: i64 = 0
let* canvas_phase: i64 = 0
let* ripple_age: i64 = 0
let* ripple_x: i64 = 0
let* ripple_y: i64 = 0
let* px: i64 = 512
let* py: i64 = 384
let* events: i64 = 0
let* last_code: i64 = 0
let* hovered: i64 = 0
let* pressed: i64 = 0
let* hovered_origin: i64 = 0
let* pressed_origin: i64 = 0
let* holding: i64 = 0
let* pointer_moved: i64 = 0
let* choice: i64 = 0
let* choices: i64 = 0
let* chosen: i64 = 0
# The palette borrows focus from a Settings page until cancelled.
# Private controls follow the thirteen binding slots at 50..62.
const palette_all: i64 = 64
const palette_settings: i64 = 65
const palette_keys: i64 = 66
const palette_previous: i64 = 67
const palette_next: i64 = 68
const shortcut_confirm: i64 = 69
const shortcut_cancel: i64 = 70
const shortcut_clear: i64 = 71
const shortcut_restore_start: i64 = 72
# The thirteen per-row restore controls occupy 72 through 84.
const first_grip: i64 = shortcut_restore_start + binding_count
const split_grip: i64 = first_grip + 2
const palette_rows: i64 = 8

# The preview never mutates the active desk. Only Apply promotes its draft.
const tide_swatch: i64 = split_grip + 1
const tide_play: i64 = tide_swatch + 3
const tide_track: i64 = tide_play + 1
const tide_apply: i64 = tide_track + 1
const tide_cancel: i64 = tide_apply + 1
const tide_origin: i64 = 238
let* tide_palette: i64 = 0
let* tide_draft: i64 = 0
let* tide_frame: i64 = 0
let* tide_live: i64 = 0
let* tide_return: i64 = 0
let* tide_row: i64 = 0

# A row can disclose children, navigate, place a view or target one atom.
# Only the app itself and its default view own a whole-pair drag.
const reactor_base: i64 = tide_cancel + 1
const reactor_default: i64 = 1
const reactor_split: i64 = 2
const reactor_recall: i64 = 3
const reactor_save: i64 = 5
const reactor_edit: i64 = 6
const reactor_stride: i64 = 8
const reactor_desks: i64 = reactor_base + 2 * reactor_stride
const reactor_confirm: i64 = reactor_desks + 1
const reactor_cancel: i64 = reactor_desks + 2
const workbench_remove: i64 = reactor_desks + 3
const workbench_open: i64 = reactor_desks + 4
const workbench_edit: i64 = workbench_open + 6
const atom_find: i64 = workbench_edit + 6
const atom_settings: i64 = atom_find + 2
const atom_result: i64 = atom_settings + 2
const atom_toggle: i64 = atom_result + binding_count
const atom_close: i64 = atom_toggle + 1
const atom_page: i64 = atom_close + 1
const atom_meter: i64 = atom_page + 1
let* permission_metrics: i64 = 0
let* permission_views: i64 = 1
let* tutor_guide: i64 = 0
let* tutor_step: i64 = 0
let* tutor_owner: i64 = 0
let* tutor_kind: i64 = 0
let* tutor_card: i64 = 0
let* tutor_project: i64 = 0
let* tutor_target: i64 = 0
let* tutor_box: i64 = 0
let* parked_page: i64 = 0
let* parked_choice: i64 = 0
let* atom_focus: i64 = 0
let* atom_matches: i64 = 0
let* atom_row: i64 = 0
let* workbench: i64 = 0
let* other_workbench: i64 = 1
let* preferred_view: i64 = -1
let* other_preferred_view: i64 = -1
let* workbench_editor: i64 = 0
let* workbench_slide: i64 = 0
let* workbench_marker: i64 = 4
const reactor_left: i64 = 638
let* reactor_expanded: i64 = 2
let* reactor_drag: i64 = 0
let* reactor_naming: i64 = -1
let* reactor_conflict: i64 = 0
let* reactor_pitch: i64 = 0

let* palette_scope: i64 = 64
let* palette_parent: i64 = 0
let* palette_selection: i64 = 0
let* confirming: i64 = 0
let* editing: i64 = 0
let* conflict: i64 = 0
let* running: i64 = 1
let* adapter: i64 = 0
let* preferred_timing: i64 = 0

# Each desk owns a composition. The inlay, pointer and preferences
# belong to the one Uniscreen above them.
let* home: i64 = 0
let* split_edge: i64 = 0
let* left_bounds: i64 = 0
let* right_bounds: i64 = 0
let* other_snapshot: i64 = 0
let* other_right_bounds: i64 = 0
let* anchor_x: i64 = 0
let* anchor_y: i64 = 0

# The first word holds the left rectangle, eight bits of desk state
# and the ten-bit split edge. Home keeps the edge with its held stage.
# The second holds the right rectangle. With one reversible edit,
# either past or future owns history_right, never both.
let* history_right: i64 = 0
let* other_history_right: i64 = 0
let* past: i64 = 0
let* future: i64 = 0
let* other_past: i64 = 0
let* other_future: i64 = 0
let* snapping: i64 = 0
let* wiring: i64 = 0

# Temporary presentation state, never part of the desk or its history.
let* motion_step: i64 = 0
let* motion_left: i64 = 0
let* motion_right: i64 = 0

fn exec_anomalous_oculus_desk_snapshot() -> i64
    let cards = left_bounds + (left_kind << 40) + (right_kind << 42)
    return cards + (layout << 44) + (home << 46) + (selected << 47) + (split_edge << 48)
end fn

# Swapping desks and replaying history use the same two-word restore.
fn exec_anomalous_oculus_desk_restore(saved: i64, peer: i64) -> i64
    let previous_right = right_bounds
    right_bounds = peer
    left_bounds = saved & 1099511627775
    left_kind = (saved >> 40) & 3
    right_kind = (saved >> 42) & 3
    layout = (saved >> 44) & 3
    home = (saved >> 46) & 1
    selected = (saved >> 47) & 1
    split_edge = (saved >> 48) & 1023
    return previous_right
end fn

# Display words 14 through 17 always start with Workspace, even when
# the last edit was on Input. Keep both defaults if either pair fails.
fn exec_anomalous_oculus_desks_profile_restore()
    let first = exec_anomalous_vessel_workspace_display_word(14)
    let first_right = exec_anomalous_vessel_workspace_display_word(15)
    let second = exec_anomalous_vessel_workspace_display_word(16)
    let second_right = exec_anomalous_vessel_workspace_display_word(17)
    if exec_anomalous_oculus_desk_profile_valid(first, first_right) == 0 then return end if
    if exec_anomalous_oculus_desk_profile_valid(second, second_right) == 0 then return end if
    let previous_right = exec_anomalous_oculus_desk_restore(first, first_right)
    other_snapshot = second
    other_right_bounds = second_right
end fn

# Sample committed state at the input boundary. Drag previews, tween
# layers and history slots never enter either pair.
fn exec_anomalous_oculus_desks_profile_stage(before: i64, previous_right: i64)
    let current = exec_anomalous_oculus_desk_snapshot()
    if exec_anomalous_oculus_desk_profile_changed(before, previous_right, current, right_bounds, wiring) == 0 then return end if
    if desk == 0 then
        let first = exec_anomalous_vessel_workspace_desks_profile(current, right_bounds, other_snapshot, other_right_bounds)
    else
        let second = exec_anomalous_vessel_workspace_desks_profile(other_snapshot, other_right_bounds, current, right_bounds)
    end if
end fn

fn exec_anomalous_oculus_desk_record(before: i64, previous_right: i64)
    # Focus alone only edits a visible single-card stage. A same-tool
    # drop or an unchanged default must preserve the previous redo.
    let current = exec_anomalous_oculus_desk_snapshot()
    if exec_anomalous_oculus_desk_profile_changed(before, previous_right, current, right_bounds, wiring) == 0 then return end if
    history_right = previous_right
    past = before
    future = 0
end fn

fn exec_anomalous_oculus_desk_free() -> i64
    if layout == 0 then return 1 end if
    return home
end fn

fn exec_anomalous_oculus_desk_card_bounds(index: i64) -> i64
    if index == 0 then return left_bounds end if
    return right_bounds
end fn

fn exec_anomalous_oculus_desk_card_capture() -> i64
    if wiring != 0 then return -1 end if
    if exec_anomalous_oculus_desk_free() == 0 then return -1 end if
    if pressed == first_card then return 0 end if
    if pressed == second_card then return 1 end if
    if pressed == first_grip then return 0 end if
    if pressed == first_grip + 1 then return 1 end if
    return -1
end fn

fn exec_anomalous_oculus_desk_card_preview(index: i64) -> i64
    let box = exec_anomalous_oculus_desk_card_bounds(index)
    if exec_anomalous_oculus_desk_card_capture() != index then return box end if
    if pressed == first_grip + index then
        return exec_anomalous_oculus_card_resize(box, px - anchor_x, py - anchor_y)
    end if
    return exec_anomalous_oculus_card_move(box, exec_anomalous_oculus_desk_card_bounds(1 - index), px - anchor_x, py - anchor_y, snapping)
end fn

fn exec_anomalous_oculus_desk_card_commit(index: i64, box: i64)
    let before = exec_anomalous_oculus_desk_snapshot()
    let previous_right = right_bounds
    if index == 0 then left_bounds = box
    else right_bounds = box end if
    exec_anomalous_oculus_desk_record(before, previous_right)
    # A click may change focus without consuming an edit or losing redo.
    selected = index
end fn

# Capture never mutates the stage. The release can include a last movement
# or land outside the grip after a pane reached its minimum.
fn exec_anomalous_oculus_desk_split_preview() -> i64
    if pressed != split_grip then return split_edge end if
    return exec_anomalous_oculus_card_divider(layout, split_edge, px - anchor_x, py - anchor_y)
end fn

fn exec_anomalous_oculus_desk_split_commit(edge: i64)
    if edge == split_edge then return end if
    let before = exec_anomalous_oculus_desk_snapshot()
    split_edge = edge
    exec_anomalous_oculus_desk_record(before, right_bounds)
end fn

fn exec_anomalous_oculus_desk_card_key(code: i64) -> i64
    let mut dx: i64 = 0
    let mut dy: i64 = 0
    if code == 75 then dx = -10
    else if code == 77 then dx = 10
    else if code == 72 then dy = -10
    else if code == 80 then dy = 10
    else return 0 end if
    if wiring != 0 then return 1 end if
    if holding != 0 then return 1 end if
    motion_step = 0
    if exec_anomalous_oculus_desk_free() == 0 then
        exec_anomalous_oculus_desk_split_commit(exec_anomalous_oculus_card_divider(layout, split_edge, dx, dy))
        return 1
    end if
    exec_anomalous_oculus_desk_card_commit(selected, exec_anomalous_oculus_card_resize(exec_anomalous_oculus_desk_card_bounds(selected), dx, dy))
    return 1
end fn

fn exec_anomalous_oculus_desk_switch()
    exec_anomalous_oculus_atom_blur()
    exec_anomalous_oculus_tooltip_clear()
    desk = 1 - desk
    let project = workbench
    workbench = other_workbench
    other_workbench = project
    let view = preferred_view
    preferred_view = other_preferred_view
    other_preferred_view = view
    let prev = past
    let next = future
    past = other_past
    future = other_future
    other_past = prev
    other_future = next
    let previous_right = history_right
    history_right = other_history_right
    other_history_right = previous_right
    let current = exec_anomalous_oculus_desk_snapshot()
    other_right_bounds = exec_anomalous_oculus_desk_restore(other_snapshot, other_right_bounds)
    other_snapshot = current
end fn

fn exec_anomalous_oculus_settings_page(page: i64) -> i64
    if page == action_settings then return 1 end if
    if page == action_canvas then return 1 end if
    if page == drawer_settings then return 1 end if
    if page >= action_category_appearance then
        if page <= action_category_display then return 1 end if
    end if
    return 0
end fn

# One active application surface. An explicit alternate can park one
# primary page and selection. Never carry shortcut capture, a confirmation
# or a query into the alternate. Only the active inlay receives input.
fn exec_anomalous_oculus_system_owner(page: i64) -> i64
    if exec_anomalous_oculus_settings_page(page) == 1 then return action_settings end if
    if page == action_activity then return page end if
    if page == action_shapes then return page end if
    if page == desk_list then return page end if
    return 0
end fn

fn exec_anomalous_oculus_system_close()
    let page = parked_page
    let row = parked_choice
    parked_page = 0
    exec_anomalous_oculus_inlay_open(page)
    if page != 0 then choice = row end if
end fn

fn exec_anomalous_oculus_system_alternate(key: i64) -> i64
    if exec_anomalous_oculus_shortcut_lookup(key, 4) != 0 then return 0 end if
    let action = exec_anomalous_oculus_shortcut_lookup(key, 0)
    let owner = exec_anomalous_oculus_system_owner(action)
    if owner == 0 then return 0 end if
    if surface == action_commands then return 0 end if
    if surface == action_reactor then return 0 end if
    if exec_anomalous_oculus_system_owner(surface) == owner then
        if parked_page != 0 then return 1 end if
        parked_page = surface
        parked_choice = choice
    else parked_page = 0 end if
    exec_anomalous_oculus_inlay_open(action)
    return 1
end fn

fn exec_anomalous_oculus_inlay_open(next: i64)
    exec_anomalous_oculus_atom_blur()
    palette_scope = palette_all
    palette_parent = 0
    if next == action_commands then
        if exec_anomalous_oculus_settings_page(surface) == 1 then
            palette_parent = surface
            palette_selection = choice
        end if
    end if
    exec_anomalous_oculus_tooltip_clear()
    if surface == drawer_toggle then exec_anomalous_oculus_drawer_finish() end if
    surface = next
    reactor_drag = 0
    reactor_naming = -1
    if next == action_reactor then reactor_expanded = 2 end if
    if next == drawer_toggle then exec_anomalous_oculus_drawer_begin() end if
    if next == drawer_settings then
        choice = exec_anomalous_oculus_drawer_edge()
    else if next == action_reactor then choice = desk
    else choice = 0 end if
    ripple_age = 0
    confirming = 0
    editing = 0
    conflict = 0
    pressed = 0
    exec_anomalous_oculus_palette_query_clear()
end fn

fn exec_anomalous_oculus_palette_cancel()
    let page = palette_parent
    exec_anomalous_oculus_inlay_open(page)
    if page != 0 then choice = palette_selection end if
end fn

fn exec_anomalous_oculus_palette_control(action: i64)
    if action <= palette_keys then
        if surface != action_commands then
            if exec_anomalous_oculus_settings_page(surface) == 0 then return end if
            if editing != 0 then return end if
            exec_anomalous_oculus_inlay_open(action_commands)
        end if
        palette_scope = action
        choice = 0
    else if surface == action_commands then
        if action == palette_previous then
            if choice >= palette_rows then choice = choice - palette_rows end if
        else if action == palette_next then
            if (choice / palette_rows + 1) * palette_rows < choices then
                choice = choice + palette_rows
                if choice >= choices then choice = choices - 1 end if
            end if
        end if
    end if
end fn

# Drawer row IDs sit between two blocks of searchable commands.
fn exec_anomalous_oculus_drawer_control(action: i64) -> i64
    if action < drawer_edge_start then return 0 end if
    if action > drawer_map then return 0 end if
    return 1
end fn

# Binding results point to remap controls, including currently unavailable
# commands. Ordinary results must still be executable on this desk.
fn exec_anomalous_oculus_palette_rank(action: i64) -> i64
    if palette_scope == palette_keys then
        if action < bind_start then return 0 end if
        if action >= bind_start + binding_count then return 0 end if
        return exec_anomalous_oculus_command_rank(exec_anomalous_oculus_shortcut_action(action - bind_start))
    end if
    if action < 1 then return 0 end if
    if exec_anomalous_oculus_drawer_control(action) == 1 then return 0 end if
    if palette_scope == palette_settings then
        if exec_anomalous_oculus_palette_settings_action(action) == 0 then return 0 end if
    end if
    if action == action_commands then return 0 end if
    if action == dismiss then return 0 end if
    if action == first_card then return 0 end if
    if action == second_card then return 0 end if
    if layout == 0 then
        if action == action_home then return 0 end if
        if action == action_collapse then return 0 end if
    end if
    if past == 0 then
        if action == history_undo then return 0 end if
    end if
    if future == 0 then
        if action == history_redo then return 0 end if
    end if
    return exec_anomalous_oculus_command_rank(action)
end fn

fn exec_anomalous_oculus_desk_place(kind: i64)
    if selected == 0 then
        if right_kind == kind then right_kind = left_kind end if
        left_kind = kind
    else
        if left_kind == kind then left_kind = right_kind end if
        right_kind = kind
    end if
end fn

# The two app headers and Desks are always present. The open branch
# owns its children, never the active tab or the current composition.
fn exec_anomalous_oculus_reactor_branch(action: i64) -> i64
    if action >= workbench_open then return exec_anomalous_oculus_workbench_owner(action - workbench_open) end if
    if action >= reactor_base then
        if action < reactor_desks then return (action - reactor_base) / reactor_stride end if
    end if
    if action >= first_atom then
        if action <= last_atom then return (action - first_atom) / 2 end if
    end if
    return 2
end fn

fn exec_anomalous_oculus_reactor_focus(branch: i64, expanded: i64)
    exec_anomalous_oculus_palette_query_clear()
    reactor_expanded = expanded
    reactor_naming = -1
    reactor_conflict = 0
    choice = branch
end fn

fn exec_anomalous_oculus_reactor_disclose(branch: i64)
    if exec_anomalous_oculus_palette_query_size() == 0 then
        if reactor_expanded == branch then
            exec_anomalous_oculus_reactor_focus(branch, -1)
            return
        end if
    end if
    exec_anomalous_oculus_reactor_focus(branch, branch)
end fn

# The launch tuple is independent of the active desk. Loading names
# neither applies their layouts nor emits a new profile.
fn exec_anomalous_oculus_reactor_restore()
    let mut slot: i64 = 0
    while slot < 6 do
        let base = 18 + slot * 4
        exec_anomalous_oculus_reactor_install(slot,
            exec_anomalous_vessel_workspace_display_word(base),
            exec_anomalous_vessel_workspace_display_word(base + 1),
            exec_anomalous_vessel_workspace_display_word(base + 2),
            exec_anomalous_vessel_workspace_display_word(base + 3))
        slot = slot + 1
    end while
end fn

# Naming from the strip returns straight to the workbench. The same
# editor in Reactor returns to the saved row instead.
fn exec_anomalous_oculus_reactor_form(slot: i64)
    workbench_editor = 0
    if surface == 0 then
        exec_anomalous_oculus_inlay_open(action_reactor)
        workbench_editor = 1
    end if
    let app = exec_anomalous_oculus_workbench_owner(slot)
    exec_anomalous_oculus_reactor_focus(app, app)
    reactor_naming = slot
    exec_anomalous_oculus_reactor_rename(slot)
end fn

fn exec_anomalous_oculus_workbench_select(slot: i64)
    workbench = exec_anomalous_oculus_workbench_owner(slot)
    preferred_view = slot
end fn

fn exec_anomalous_oculus_reactor_form_finish(action: i64)
    let slot = reactor_naming
    let app = exec_anomalous_oculus_workbench_owner(slot)
    if permission_views == 0 then
        if action == workbench_remove then
            reactor_conflict = 4
            return
        end if
        if action == reactor_confirm then
            reactor_conflict = 4
            return
        end if
    end if
    if action == workbench_remove then
        if exec_anomalous_oculus_reactor_view(slot) == 0 then return end if
        if reactor_conflict != 3 then
            reactor_conflict = 3
            return
        end if
        if exec_anomalous_vessel_workspace_views_profile(slot, 0, 0, 0, 0) == 0 then
            reactor_conflict = 2
            return
        end if
        exec_anomalous_oculus_reactor_remove(slot)
        preferred_view = -1
        other_preferred_view = -1
    else if action == reactor_confirm then
        if reactor_conflict == 3 then return end if
        if exec_anomalous_oculus_palette_query_size() == 0 then return end if
        if exec_anomalous_oculus_reactor_name_ready(slot) == 0 then
            reactor_conflict = 1
            return
        end if
        let view = exec_anomalous_oculus_desk_snapshot()
        let first = exec_anomalous_oculus_reactor_query(0)
        let last = exec_anomalous_oculus_reactor_query(1)
        if exec_anomalous_vessel_workspace_views_profile(slot, view, right_bounds, first, last) == 0 then
            reactor_conflict = 2
            return
        end if
        exec_anomalous_oculus_reactor_install(slot, view, right_bounds, first, last)
        exec_anomalous_oculus_workbench_select(slot)
        if tutor_guide == tutor_workbench then
            if slot == 4 + tutor_project then tutor_step = tutor_done end if
        end if
    else if action != reactor_cancel then
        if action != dismiss then return end if
    end if
    if workbench_editor == 1 then
        exec_anomalous_oculus_inlay_open(0)
        return
    end if
    exec_anomalous_oculus_reactor_focus(app, app)
    if slot < 4 then choice = choice + 3 + slot % 2 end if
end fn

# Each level has a real desk snapshot. Navigation changes the current
# composition, never the tab, the saved snapshot or its sibling.
fn exec_anomalous_oculus_workbench_apply(slot: i64)
    let view = exec_anomalous_oculus_reactor_view(slot)
    if view == 0 then return end if
    let before = exec_anomalous_oculus_desk_snapshot()
    let peer = exec_anomalous_oculus_desk_restore(view, exec_anomalous_oculus_reactor_peer(slot))
    if surface == 0 then workbench_slide = 1 end if
    exec_anomalous_oculus_workbench_select(slot)
    wiring = 0
    exec_anomalous_oculus_desk_record(before, peer)
    exec_anomalous_oculus_inlay_open(0)
end fn

fn exec_anomalous_oculus_workbench_action(action: i64)
    if action >= workbench_edit then exec_anomalous_oculus_reactor_form(action - workbench_edit)
    else exec_anomalous_oculus_workbench_apply(action - workbench_open) end if
end fn

# Default, split, drop and recall each replace one composition. The other
# desk, saved views and the user's previous edit survive a no-op.
fn exec_anomalous_oculus_reactor_apply(app: i64, view: i64, cx: i64, cy: i64)
    let before = exec_anomalous_oculus_desk_snapshot()
    let peer = right_bounds
    if view >= reactor_recall then
        exec_anomalous_oculus_workbench_apply(app * 2 + view - reactor_recall)
        return
    else
        left_bounds = exec_anomalous_oculus_reactor_bounds(0, cx, cy)
        right_bounds = exec_anomalous_oculus_reactor_bounds(1, cx, cy)
        left_kind = app * 2
        right_kind = left_kind + 1
        selected = 0
        layout = 0
        home = 0
        split_edge = 0
        if view == reactor_split then
            layout = app + 1
            if app == 0 then split_edge = stage_edge(0, split_width, 2, 1)
            else split_edge = stage_edge(split_top, split_bottom - split_top, 2, 1) end if
        end if
    end if
    wiring = 0
    exec_anomalous_oculus_desk_record(before, peer)
    exec_anomalous_oculus_inlay_open(0)
end fn

fn exec_anomalous_oculus_reactor_action(action: i64)
    let app = exec_anomalous_oculus_reactor_branch(action)
    if action == reactor_desks then
        exec_anomalous_oculus_reactor_disclose(app)
        return
    end if
    if app > 1 then return end if
    let item = (action - reactor_base) % reactor_stride
    if item == 0 then exec_anomalous_oculus_reactor_disclose(app)
    else if item == reactor_save then
        let first = app * 2
        if exec_anomalous_oculus_reactor_view(first) == 0 then exec_anomalous_oculus_reactor_form(first)
        else if exec_anomalous_oculus_reactor_view(first + 1) == 0 then exec_anomalous_oculus_reactor_form(first + 1) end if
    else if item >= reactor_edit then exec_anomalous_oculus_reactor_form(app * 2 + item - reactor_edit)
    else exec_anomalous_oculus_reactor_apply(app, item, 512, 394) end if
end fn

fn exec_anomalous_oculus_reactor_key(code: i64, key: i64, mods: i64)
    if reactor_naming >= 0 then
        if code == 1 then exec_anomalous_oculus_reactor_form_finish(reactor_cancel)
        else if reactor_conflict == 3 then
            if code == 21 then exec_anomalous_oculus_reactor_form_finish(workbench_remove) end if
        else if code == 83 then exec_anomalous_oculus_reactor_form_finish(workbench_remove)
        else if code == 28 then exec_anomalous_oculus_reactor_form_finish(reactor_confirm)
        else
            if code == 14 then exec_anomalous_oculus_reactor_edit(8)
            else if mods <= 1 then exec_anomalous_oculus_reactor_edit(key) end if
            reactor_conflict = 0
        end if
        return
    end if
    let branch = exec_anomalous_oculus_reactor_branch(chosen)
    if code == 72 then
        if choices > 0 then choice = (choice + choices - 1) % choices end if
    else if code == 80 then
        if choices > 0 then choice = (choice + 1) % choices end if
    else if code == 1 then
        if exec_anomalous_oculus_palette_query_size() != 0 then
            exec_anomalous_oculus_palette_query_clear()
            choice = 0
        else exec_anomalous_oculus_inlay_open(0) end if
    else if code == 75 then exec_anomalous_oculus_reactor_focus(branch, -1)
    else if code == 77 then exec_anomalous_oculus_reactor_focus(branch, branch)
    else if code == 28 then
        if mods == 2 then
            let slot = chosen - reactor_base - branch * reactor_stride - reactor_recall
            if chosen >= workbench_open then exec_anomalous_oculus_reactor_form(chosen - workbench_open)
            else if chosen == reactor_base then exec_anomalous_oculus_reactor_form(4)
            else if chosen == reactor_base + reactor_stride then exec_anomalous_oculus_reactor_form(5)
            else if slot == 0 then exec_anomalous_oculus_reactor_form(branch * 2)
            else if slot == 1 then exec_anomalous_oculus_reactor_form(branch * 2 + 1) end if
        else exec_anomalous_oculus_command_invoke(chosen) end if
    else if code == 15 then
        if choices > 0 then choice = (choice + choices + 1 - 2 * (mods & 1)) % choices end if
    else
        let old = exec_anomalous_oculus_palette_query_size()
        if code == 14 then
            if old == 0 then exec_anomalous_oculus_reactor_focus(branch, -1)
            else exec_anomalous_oculus_reactor_edit(8) end if
        else if mods <= 1 then exec_anomalous_oculus_reactor_edit(key) end if
        if old != exec_anomalous_oculus_palette_query_size() then choice = 0 end if
    end if
end fn

# Leave a little travel for a click. Once captured, the drawer yields
# the whole desk, including cards that were behind the drawer.
fn exec_anomalous_oculus_reactor_at_origin() -> i64
    let dx = px - anchor_x
    let dy = py - anchor_y
    if dx * dx + dy * dy < 100 then return 1 end if
    return 0
end fn

fn exec_anomalous_oculus_reactor_capture()
    if pressed == 0 then return end if
    if exec_anomalous_oculus_reactor_at_origin() != 0 then return end if
    if pressed >= reactor_base then
        if pressed < reactor_desks then
            if (pressed - reactor_base) % reactor_stride <= reactor_default then reactor_drag = 1 end if
        end if
    end if
    if pressed >= first_atom then
        if pressed <= last_atom then reactor_drag = 2 end if
    end if
end fn

fn exec_anomalous_oculus_reactor_drop_target() -> i64
    if exec_anomalous_oculus_reactor_at_origin() != 0 then return -1 end if
    if py < 56 then return -1 end if
    if py >= 712 then return -1 end if
    if wiring != 0 then return -1 end if
    if exec_anomalous_oculus_desk_free() == 0 then return -1 end if
    if reactor_drag == 1 then return 0 end if
    if reactor_drag != 2 then return -1 end if
    let mut index = selected
    let mut i: i64 = 0
    while i < 2 do
        let box = exec_anomalous_oculus_desk_card_bounds(index)
        let mut kind = left_kind
        if index == 1 then kind = right_kind end if
        if exec_anomalous_oculus_card_contains(kind, box, px, py) == 1 then return index end if
        index = 1 - index
        i = i + 1
    end while
    return -1
end fn

fn exec_anomalous_oculus_reactor_drop()
    let target = exec_anomalous_oculus_reactor_drop_target()
    if target >= 0 then
        if reactor_drag == 1 then exec_anomalous_oculus_reactor_apply(exec_anomalous_oculus_reactor_branch(pressed), 0, px, py)
        else
            let before = exec_anomalous_oculus_desk_snapshot()
            selected = target
            exec_anomalous_oculus_desk_place(pressed - first_atom)
            exec_anomalous_oculus_desk_record(before, right_bounds)
            exec_anomalous_oculus_inlay_open(0)
        end if
    end if
    reactor_drag = 0
    pressed = 0
end fn

fn exec_anomalous_oculus_shortcut_finish(result: i64)
    conflict = result
    if result == 0 then editing = 0 end if
end fn

# A guide is a sequence of observed desktop actions. Opening one can
# navigate to a surface but cannot edit a binding, a setting or a profile.
fn exec_anomalous_oculus_tutor_start(id: i64)
    if id < 0 then return end if
    if id > tutor_count then return end if
    if confirming != 0 then return end if
    if editing != 0 then return end if
    if reactor_naming >= 0 then return end if
    if surface == canvas_tune then return end if
    if holding != 0 then return end if
    parked_page = 0
    tutor_guide = id
    tutor_step = 0
    tutor_owner = desk
    tutor_card = selected
    tutor_kind = exec_anomalous_oculus_desk_owner_kind()
    tutor_project = workbench
    if id == 0 then exec_anomalous_oculus_inlay_open(tutor_library)
    else if id == tutor_display then
        exec_anomalous_oculus_inlay_open(action_settings)
        choice = 2
    else if id == tutor_shortcuts then
        exec_anomalous_oculus_inlay_open(action_settings)
        choice = 1
    else
        exec_anomalous_oculus_inlay_open(0)
        wiring = 0
    end if
end fn

fn exec_anomalous_oculus_tutor_input(code: i64, key: i64, mods: i64)
    if code == 1 then
        if exec_anomalous_oculus_palette_query_size() > 0 then
            exec_anomalous_oculus_palette_query_clear()
            choice = 0
        else exec_anomalous_oculus_inlay_open(0) end if
    else if code == 28 then
        if chosen > tutor_library then exec_anomalous_oculus_tutor_start(chosen - tutor_library) end if
    else if code == 72 then
        if choices > 0 then choice = (choice + choices - 1) % choices end if
    else if code == 80 then
        if choices > 0 then choice = (choice + 1) % choices end if
    else
        let size = exec_anomalous_oculus_palette_query_size()
        if code == 14 then exec_anomalous_oculus_palette_query_edit(8)
        else if mods <= 1 then exec_anomalous_oculus_palette_query_edit(key) end if
        if size != exec_anomalous_oculus_palette_query_size() then choice = 0 end if
    end if
end fn

# Read the active surface before each paint. Only a fresh target with
# the expected owner may supply the next anchor. A detour ends guidance.
fn exec_anomalous_oculus_tutor_target() -> i64
    if tutor_guide == 0 then return 0 end if
    if tutor_owner != desk then return 0 end if
    if tutor_step == tutor_done then return tutor_stop end if
    if tutor_guide == tutor_card_settings then
        if tutor_card != selected then return 0 end if
        if tutor_kind != exec_anomalous_oculus_desk_owner_kind() then return 0 end if
        if wiring != 0 then return 0 end if
        if atom_focus == atom_settings then tutor_step = 1
        else if surface == atom_page then tutor_step = 1
        else if surface != 0 then return 0
        else if tutor_step != 0 then return 0
        else return atom_settings + selected end if
        return atom_toggle
    end if
    if tutor_guide == tutor_workbench then
        if tutor_project != workbench then return 0 end if
        if reactor_naming == 4 + workbench then
            tutor_step = 1
            return tutor_name
        end if
        if tutor_step != 0 then return 0 end if
        if surface != 0 then return 0 end if
        if wiring != 0 then return 0 end if
        return workbench_edit + 4 + workbench
    end if
    if surface == action_settings then
        if tutor_guide == tutor_display then return action_category_display end if
        return action_category_shortcuts
    end if
    if tutor_guide == tutor_display then
        if surface == action_category_display then
            tutor_step = tutor_done
            return tutor_stop
        end if
    else if surface == action_category_shortcuts then
        if confirming != 0 then return 0 end if
        tutor_step = 1
        if editing != 0 then tutor_step = 2 end if
        if choice >= binding_count then return bind_start end if
        return bind_start + choice
    end if
    return 0
end fn

fn exec_anomalous_oculus_tutor_book(x: i64, y: i64)
    exec_anomalous_oculus_input_hit_region(x - 13, y - 13, 26, 26, tutor_library)
    let mut tone = exec_anomalous_oculus_theme_dim()
    if hovered == tutor_library then tone = exec_anomalous_oculus_theme_ink() end if
    if tutor_guide != 0 then tone = exec_anomalous_oculus_theme_accent() end if
    if surface == tutor_library then tone = exec_anomalous_oculus_theme_accent() end if
    exec_anomalous_oculus_draw_stroke(x - 7, y - 5, x, y - 3, tone)
    exec_anomalous_oculus_draw_stroke(x, y - 3, x + 7, y - 5, tone)
    exec_anomalous_oculus_draw_stroke(x - 7, y + 4, x, y + 6, tone)
    exec_anomalous_oculus_draw_stroke(x, y + 6, x + 7, y + 4, tone)
    exec_anomalous_oculus_draw_box(x - 7, y - 5, 1, 10, tone)
    exec_anomalous_oculus_draw_box(x, y - 3, 1, 10, tone)
    exec_anomalous_oculus_draw_box(x + 7, y - 5, 1, 10, tone)
end fn

fn exec_anomalous_oculus_tutor_library_paint()
    let ink = exec_anomalous_oculus_theme_ink()
    let dim = exec_anomalous_oculus_theme_dim()
    let accent = exec_anomalous_oculus_theme_accent()
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 125)
    exec_anomalous_oculus_draw_box(0, 33, 1024, 735, exec_anomalous_oculus_theme_edge())
    exec_anomalous_oculus_draw_layer(255, 125, 514, 460, 255)
    exec_anomalous_oculus_input_hit_region(255, 125, 514, 460, 0)
    exec_anomalous_oculus_draw_rounded(255, 125, 514, 460, 13, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_text_tracked(286, 158, 22, ink, "TUTOR", 170)
    exec_anomalous_oculus_text_label(650, 167, 11, dim, "F1")
    exec_anomalous_oculus_input_hit_region(710, 149, 35, 35, dismiss)
    exec_anomalous_oculus_draw_stroke(722, 161, 731, 170, dim)
    exec_anomalous_oculus_draw_stroke(731, 161, 722, 170, dim)
    exec_anomalous_oculus_palette_find_glyph(286, 211, dim)
    if exec_anomalous_oculus_palette_query_size() == 0 then
        exec_anomalous_oculus_text_label(312, 212, 13, dim, "What would you like to do?")
    else exec_anomalous_oculus_palette_query_paint(312, 212) end if
    exec_anomalous_oculus_draw_box(286, 238, 452, 1, exec_anomalous_oculus_theme_tint(accent, 75))
    let mut id: i64 = 1
    while id <= tutor_count do
        if exec_anomalous_oculus_tutor_matches(id) == 1 then
            let top = 254 + choices * 64
            let action = tutor_library + id
            exec_anomalous_oculus_input_hit_region(272, top, 480, 60, action)
            let mut tone = dim
            if choice == choices then
                chosen = action
                exec_anomalous_oculus_draw_rounded(272, top, 480, 60, 6, exec_anomalous_oculus_theme_tint(accent, 12))
                exec_anomalous_oculus_draw_box(272, top + 6, 2, 48, accent)
                tone = accent
            end if
            if hovered == action then tone = ink end if
            exec_anomalous_oculus_system_glyph(298, top + 29, exec_anomalous_oculus_tutor_icon(id), tone)
            exec_anomalous_oculus_text_label(322, top + 12, 14, ink, exec_anomalous_oculus_tutor_title(id))
            exec_anomalous_oculus_text_label(322, top + 35, 11, dim, exec_anomalous_oculus_tutor_summary(id))
            exec_anomalous_oculus_draw_stroke(722, top + 25, 727, top + 30, tone)
            exec_anomalous_oculus_draw_stroke(727, top + 30, 722, top + 35, tone)
            choices = choices + 1
        end if
        id = id + 1
    end while
    if choices == 0 then
        exec_anomalous_oculus_text_centred(512, 341, 15, ink, "No guide for this task yet")
        exec_anomalous_oculus_text_centred(512, 368, 12, dim, "Press Esc to see all guides")
    end if
    exec_anomalous_oculus_draw_box(286, 526, 452, 1, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_text_label(286, 548, 12, dim, "Enter to start     Esc to leave")
end fn

fn exec_anomalous_oculus_tutor_tip()
    if tutor_guide == 0 then return end if
    let accent = exec_anomalous_oculus_theme_accent()
    let ink = exec_anomalous_oculus_theme_ink()
    let dim = exec_anomalous_oculus_theme_dim()
    let mut x: i64 = 340
    let mut y: i64 = 615
    let mut line = exec_anomalous_oculus_tutor_instruction(tutor_guide, tutor_step)
    if tutor_step != tutor_done then
        if tutor_box == 0 then
            tutor_guide = 0
            return
        end if
        let left = exec_anomalous_oculus_card_x(tutor_box)
        let top = exec_anomalous_oculus_card_y(tutor_box)
        let width = exec_anomalous_oculus_card_width(tutor_box)
        let height = exec_anomalous_oculus_card_height(tutor_box)
        let middle = left + width / 2
        x = middle - 172
        if x < 12 then x = 12 end if
        if x > 668 then x = 668 end if
        y = top + height + 14
        if y > 660 then y = top - 102 end if
        exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 255)
        exec_anomalous_oculus_draw_border(left - 2, top - 2, width + 4, height + 4, accent)
        # Keep the name field, Save and Cancel usable together in Reactor.
        if tutor_target == tutor_name then
            x = left - 358
            y = top + height / 2 - 44
            exec_anomalous_oculus_draw_box(left - 14, y + 44, 14, 1, accent)
        else if y > top then exec_anomalous_oculus_draw_box(middle, top + height, 1, 14, accent)
        else exec_anomalous_oculus_draw_box(middle, y + 88, 1, 14, accent) end if
    end if
    exec_anomalous_oculus_draw_layer(x, y, 344, 88, 255)
    exec_anomalous_oculus_draw_rounded(x, y, 344, 88, 9, exec_anomalous_oculus_theme_edge())
    exec_anomalous_oculus_input_hit_region(x, y, 344, 88, 0)
    exec_anomalous_oculus_input_hit_region(x + 305, y + 5, 34, 32, tutor_stop)
    exec_anomalous_oculus_draw_stroke(x + 318, y + 17, x + 326, y + 25, dim)
    exec_anomalous_oculus_draw_stroke(x + 326, y + 17, x + 318, y + 25, dim)
    exec_anomalous_oculus_text_tracked(x + 17, y + 16, 10, accent, "TUTOR", 93)
    if tutor_step == tutor_done then
        exec_anomalous_oculus_text_label(x + 77, y + 16, 11, dim, "Complete")
    else
        exec_anomalous_oculus_text_number(x + 77, y + 16, 11, dim, tutor_step + 1)
        exec_anomalous_oculus_text_label(x + 91, y + 16, 11, dim, "/")
        exec_anomalous_oculus_text_number(x + 102, y + 16, 11, dim, exec_anomalous_oculus_tutor_steps(tutor_guide))
    end if
    exec_anomalous_oculus_text_label(x + 17, y + 38, 14, ink, line)
    exec_anomalous_oculus_text_label(x + 17, y + 63, 11, dim, exec_anomalous_oculus_tutor_title(tutor_guide))
end fn

# Decisions here limit what the presenter may do in this session. They
# cannot extend the authority of a vessel, an agent or a connected package.
const permission_section: i64 = permission_hub + 1
const permission_allow: i64 = permission_section + 4
const permission_block: i64 = permission_allow + 1
const permission_visit: i64 = permission_block + 1

fn exec_anomalous_oculus_permission_action(action: i64)
    if action == permission_hub then
        if confirming != 0 then return end if
        if editing != 0 then return end if
        if reactor_naming >= 0 then return end if
        if surface == permission_hub then return end if
        parked_page = 0
        exec_anomalous_oculus_inlay_open(permission_hub)
        return
    end if
    if surface != permission_hub then return end if
    if action < permission_allow then
        choice = action - permission_section
        return
    end if
    if action == permission_visit then
        if choice == 2 then exec_anomalous_oculus_inlay_open(atoma_status) end if
        if choice == 3 then exec_anomalous_oculus_inlay_open(action_settings) end if
        return
    end if
    let mut state: i64 = 0
    if action == permission_allow then state = 1
    else if action != permission_block then return end if
    if choice == 0 then permission_metrics = state end if
    if choice == 1 then permission_views = state end if
end fn

fn exec_anomalous_oculus_permission_paint()
    let dim = exec_anomalous_oculus_theme_dim()
    let ink = exec_anomalous_oculus_theme_ink()
    let accent = exec_anomalous_oculus_theme_accent()
    let rule = exec_anomalous_oculus_theme_rule()
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 255)
    exec_anomalous_oculus_draw_box(0, 33, 1024, 735, exec_anomalous_oculus_theme_edge())
    exec_anomalous_oculus_input_hit_region(0, 33, 1024, 735, 0)
    exec_anomalous_oculus_system_glyph(91, 116, permission_hub, accent)
    exec_anomalous_oculus_text_tracked(115, 103, 24, ink, "PERMISSIONS", 162)
    exec_anomalous_oculus_text_label(84, 155, 13, dim, "Manage access on this desktop for the current session.")
    exec_anomalous_oculus_input_hit_region(898, 94, 44, 44, dismiss)
    exec_anomalous_oculus_draw_stroke(915, 111, 925, 121, dim)
    exec_anomalous_oculus_draw_stroke(915, 121, 925, 111, dim)
    exec_anomalous_oculus_draw_box(84, 195, 856, 1, rule)
    exec_anomalous_oculus_draw_box(348, 225, 1, 350, rule)
    choices = 4
    chosen = permission_visit
    let mut i: i64 = 0
    while i < choices do
        let y = 232 + i * 62
        let mut title = "Data access"
        let mut icon = action_activity
        if i == 1 then
            title = "Workflow actions"
            icon = wiring_layer
        else if i == 2 then
            title = "Agents"
            icon = action_shapes
        else if i == 3 then
            title = "Settings"
            icon = action_settings
        end if
        exec_anomalous_oculus_input_hit_region(82, y, 240, 52, permission_section + i)
        let mut tone = dim
        if hovered == permission_section + i then tone = ink end if
        if choice == i then
            exec_anomalous_oculus_draw_rounded(82, y, 240, 52, 7, exec_anomalous_oculus_theme_tint(accent, 13))
            exec_anomalous_oculus_draw_box(82, y + 8, 2, 36, accent)
            tone = ink
        end if
        exec_anomalous_oculus_system_glyph(108, y + 26, icon, tone)
        exec_anomalous_oculus_text_label(134, y + 19, 14, tone, title)
        i = i + 1
    end while
    let mut status = permission_metrics
    let mut area = "SESSION   /   READ"
    let mut title = "Frame usage"
    let mut purpose = "Show draw commands and compositor layers on the Session dial."
    let mut scope = "Both desks can read the last completed frame. No history is kept."
    let mut extra = "Choose a source in the dial's card settings."
    let mut link = "Open Settings"
    if choice == 1 then
        status = permission_views
        area = "REACTOR   /   WRITE"
        title = "Edit saved workbenches"
        purpose = "Allow Reactor to create, update and remove named layouts."
        scope = "Blocking edits keeps existing projects and views available to open."
        extra = "Live desk and canvas changes are independent."
    else if choice == 2 then
        area = "DEFAULT AGENT   /   OFFLINE"
        title = exec_anomalous_vessels_atoma_name()
        purpose = exec_anomalous_vessels_atoma_offline()
        scope = "Agent requests and delegated actions are unavailable here."
        extra = "Opening a guide never approves a request."
        link = "Agent status"
    else if choice == 3 then
        area = "DESKTOP   /   PREFERENCES"
        title = "System settings"
        purpose = "Review appearance, keyboard shortcuts, display and drawer."
        scope = "Card settings belong to the selected instrument on its desk."
        extra = "Select a card and press Ctrl + comma to open them."
    end if
    exec_anomalous_oculus_text_tracked(393, 247, 10, accent, area, 102)
    exec_anomalous_oculus_text_label(393, 284, 24, ink, title)
    exec_anomalous_oculus_text_label(393, 338, 14, ink, purpose)
    exec_anomalous_oculus_text_label(393, 373, 13, dim, scope)
    exec_anomalous_oculus_text_label(393, 400, 13, dim, extra)
    exec_anomalous_oculus_draw_box(393, 453, 547, 1, rule)
    if choice < 2 then
        let mut state = "Blocked"
        let mut action = permission_allow
        let mut label = "Allow for session    Y"
        if status == 1 then
            state = "Allowed"
            action = permission_block
            label = "Block access    N"
        end if
        exec_anomalous_oculus_draw_rounded(393, 493, 7, 7, 3, accent)
        exec_anomalous_oculus_text_label(413, 490, 14, ink, state)
        exec_anomalous_oculus_input_hit_region(715, 474, 225, 46, action)
        let mut edge = rule
        if hovered == action then edge = accent end if
        exec_anomalous_oculus_draw_border(715, 474, 225, 46, edge)
        exec_anomalous_oculus_text_centred(827, 490, 13, ink, label)
    else exec_anomalous_oculus_shortcut_button(393, 479, 185, permission_visit, link) end if
    exec_anomalous_oculus_text_label(84, 655, 12, dim, "Up / Down to browse     Esc to return")
end fn

fn exec_anomalous_oculus_command_invoke(action: i64)
    if action >= permission_hub then
        exec_anomalous_oculus_permission_action(action)
        return
    end if
    if action == tutor_stop then
        tutor_guide = 0
        return
    end if
    if action >= tutor_library then
        if action == tutor_library then exec_anomalous_oculus_tutor_start(0)
        else if surface == tutor_library then exec_anomalous_oculus_tutor_start(action - tutor_library) end if
        return
    end if
    if action >= atom_find then
        exec_anomalous_oculus_atom_activate(action)
        return
    end if
    if surface == canvas_tune then
        exec_anomalous_oculus_tide_control(action)
        return
    end if
    if confirming != 0 then
        if action == shortcut_confirm then exec_anomalous_oculus_shortcut_reset()
        else if action != shortcut_cancel then return end if
        confirming = 0
        return
    end if
    if action == 0 then return end if
    if action == dismiss then
        if parked_page != 0 then
            exec_anomalous_oculus_system_close()
            return
        end if
    end if
    # A repeated primary launch focuses the current page in that app.
    if action == exec_anomalous_oculus_system_owner(surface) then return end if
    if action >= workbench_open then
        exec_anomalous_oculus_workbench_action(action)
        return
    end if
    if surface == action_reactor then
        if reactor_naming >= 0 then
            exec_anomalous_oculus_reactor_form_finish(action)
            return
        end if
        if action >= reactor_base then
            exec_anomalous_oculus_reactor_action(action)
            return
        end if
        if action == action_next_shape then
            selected = 1 - selected
            return
        end if
    end if
    if action >= shortcut_confirm then
        if surface != action_category_shortcuts then return end if
        if action == shortcut_clear then
            if editing != 0 then exec_anomalous_oculus_shortcut_finish(exec_anomalous_oculus_shortcut_assign(editing - 1, 0, 0)) end if
        else if action >= shortcut_restore_start then
            if action >= shortcut_restore_start + binding_count then return end if
            choice = action - shortcut_restore_start
            editing = 0
            conflict = exec_anomalous_oculus_shortcut_restore(choice)
        end if
        return
    end if
    if action >= palette_all then
        exec_anomalous_oculus_palette_control(action)
        return
    end if
    # Remember the origin before ordinary command dispatch closes it.
    if action == action_commands then
        if surface == action_commands then exec_anomalous_oculus_palette_cancel()
        else exec_anomalous_oculus_inlay_open(action_commands) end if
        return
    end if
    if surface == action_commands then
        if action == dismiss then
            exec_anomalous_oculus_palette_cancel()
            return
        end if
    end if
    if action == canvas_tune then
        exec_anomalous_oculus_tide_open()
        return
    end if
    if action == atoma_status then
        exec_anomalous_oculus_inlay_open(atoma_status)
        return
    end if
    if action == history_undo then
        if past == 0 then return end if
    else if action == history_redo then
        if future == 0 then return end if
    end if
    if action >= bind_start then
        if action >= bind_start + binding_count then return end if
        if surface == action_commands then exec_anomalous_oculus_inlay_open(action_category_shortcuts) end if
        if surface != action_category_shortcuts then return end if
        editing = action - bind_start + 1
        choice = editing - 1
        conflict = 0
        return
    end if
    if exec_anomalous_oculus_drawer_control(action) == 1 then
        if surface != drawer_settings then return end if
        if action > drawer_slide then return end if
        choice = action - drawer_edge_start
        if action == drawer_slide then exec_anomalous_oculus_drawer_motion_toggle()
        else if action < drawer_position then
            let moved = exec_anomalous_oculus_drawer_move(choice, exec_anomalous_oculus_drawer_anchor())
        end if
        return
    end if
    let previous = surface
    exec_anomalous_oculus_inlay_open(0)
    if action == explore_unibar then
        exec_anomalous_oculus_tooltip_explore(action_activity)
        return
    end if
    if action == dismiss then return end if
    if action == previous then return end if
    let before = exec_anomalous_oculus_desk_snapshot()
    if action == history_undo then
        future = before
        history_right = exec_anomalous_oculus_desk_restore(past, history_right)
        past = 0
        return
    else if action == history_redo then
        past = before
        history_right = exec_anomalous_oculus_desk_restore(future, history_right)
        future = 0
        return
    else if action == snap_toggle then snapping = 1 - snapping
    else if action == desktop_layer then wiring = 0
    else if action == wiring_layer then wiring = 1
    else if action == desk_list then exec_anomalous_oculus_inlay_open(desk_list)
    else if action == drawer_toggle then exec_anomalous_oculus_inlay_open(drawer_toggle)
    else if action == drawer_settings then exec_anomalous_oculus_inlay_open(drawer_settings)
    else if action == action_quit then running = 0
    else if action == action_home then
        if layout != 0 then home = 1 - home end if
        wiring = 0
    else if action == workspace_tab then
        if desk != 0 then exec_anomalous_oculus_desk_switch() end if
    else if action == input_tab then
        if desk != 1 then exec_anomalous_oculus_desk_switch() end if
    else if action == action_theme then
        exec_anomalous_oculus_theme_switch()
        exec_anomalous_oculus_canvas_profile_stage()
    else if exec_anomalous_oculus_canvas_source_index(action) != 0 then
        if canvas_source != action then
            canvas_source = action
            exec_anomalous_oculus_canvas_profile_stage()
        end if
    else if action == canvas_motion then
        exec_anomalous_oculus_canvas_motion_toggle()
        ripple_age = 0
        exec_anomalous_oculus_canvas_profile_stage()
    else if action == card_motion then exec_anomalous_oculus_card_motion_toggle()
    else if action == reset_bindings then
        exec_anomalous_oculus_inlay_open(action_category_shortcuts)
        choice = binding_count
        confirming = 1
    else if action >= first_atom then
        if action > second_card then return end if
        if action == first_card then selected = 0
        else if action == second_card then selected = 1
        else
            exec_anomalous_oculus_desk_place(action - first_atom)
            exec_anomalous_oculus_desk_record(before, right_bounds)
        end if
    else if action <= action_next_shape then
        if action == action_next_shape then selected = 1 - selected
        else
            home = 0
            wiring = 0
            split_edge = 0
            if action == action_collapse then layout = 0
            else if action == action_across then
                layout = 1
                split_edge = stage_edge(0, split_width, 2, 1)
            else if action == action_down then
                layout = 2
                split_edge = stage_edge(split_top, split_bottom - split_top, 2, 1)
            else layout = 3 end if
            exec_anomalous_oculus_desk_record(before, right_bounds)
        end if
    else
        exec_anomalous_oculus_inlay_open(action)
    end if
    if previous != action_category_appearance then
        if previous != action_canvas then return end if
    end if
    if action == action_theme then surface = previous
    else if exec_anomalous_oculus_canvas_source_index(action) != 0 then
        surface = previous
        choice = exec_anomalous_oculus_canvas_source_index(action)
    else if action == canvas_motion then
        surface = previous
        choice = 4
    else if action == card_motion then
        surface = previous
        choice = 5
    end if
end fn

fn exec_anomalous_oculus_drawer_set_position(anchor: i64)
    let mut next = anchor
    if next < 0 then next = 0 end if
    if next > 1000 then next = 1000 end if
    let moved = exec_anomalous_oculus_drawer_move(exec_anomalous_oculus_drawer_edge(), next)
    choice = drawer_position - drawer_edge_start
end fn

fn exec_anomalous_oculus_drawer_adjust(direction: i64, mods: i64)
    let mut delta: i64 = 250
    if mods == 1 then delta = 1 end if
    exec_anomalous_oculus_drawer_set_position(exec_anomalous_oculus_drawer_anchor() + direction * delta)
end fn

fn exec_anomalous_oculus_drawer_drag()
    if pressed == drawer_position then exec_anomalous_oculus_drawer_set_position((px - 532) * 4)
    else if pressed == drawer_map then
        exec_anomalous_oculus_drawer_place_at(px, py)
        choice = exec_anomalous_oculus_drawer_edge()
    end if
end fn

fn exec_anomalous_oculus_shortcut_lookup(key: i64, mods: i64) -> i64
    if mods == 3 then
        if key == 112 then return action_commands end if
    end if
    return exec_anomalous_oculus_shortcut_resolve(key, mods)
end fn

fn exec_anomalous_oculus_tooltip_key(raw: i64, code: i64, key: i64, mods: i64) -> i64
    if surface != 0 then return 0 end if
    if holding == 0 then
        if raw == 53 then
            if exec_anomalous_oculus_tooltip_keyboard() == 1 then exec_anomalous_oculus_tooltip_clear()
            else exec_anomalous_oculus_command_invoke(explore_unibar) end if
            return 1
        end if
    end if
    if exec_anomalous_oculus_tooltip_keyboard() == 0 then
        let active = exec_anomalous_oculus_tooltip_visible()
        exec_anomalous_oculus_tooltip_clear()
        if code == 1 then return active end if
        return 0
    end if
    # Modifier make codes arrive separately. Keep focus until the actual
    # key and preserve both ways into the command palette.
    if exec_anomalous_oculus_shortcut_lookup(key, mods) == action_commands then exec_anomalous_oculus_command_invoke(action_commands)
    else if mods == 0 then
        if code == 1 then exec_anomalous_oculus_tooltip_clear()
        else if code == 75 then exec_anomalous_oculus_tooltip_cycle(-1)
        else if code == 77 then exec_anomalous_oculus_tooltip_cycle(1)
        else if code == 15 then exec_anomalous_oculus_tooltip_select()
        else if code == 72 then exec_anomalous_oculus_tooltip_select()
        else if code == 80 then exec_anomalous_oculus_tooltip_select()
        else if code == 28 then
            let target = exec_anomalous_oculus_tooltip_target()
            exec_anomalous_oculus_tooltip_clear()
            exec_anomalous_oculus_command_invoke(target)
        end if
    end if
    return 1
end fn

fn exec_anomalous_oculus_palette_run(action: i64)
    if exec_anomalous_oculus_palette_rank(action) != 0 then exec_anomalous_oculus_command_invoke(action) end if
end fn

fn exec_anomalous_oculus_palette_input(raw: i64, code: i64, key: i64, mods: i64)
    if code == 28 then exec_anomalous_oculus_palette_run(chosen)
    else if raw == 53 then
        if exec_anomalous_oculus_palette_key_pending() == 1 then
            exec_anomalous_oculus_palette_query_edit(key)
            choice = 0
        else exec_anomalous_oculus_palette_control(palette_all + (palette_scope - palette_all + 1) % 3) end if
    else if code == 75 then exec_anomalous_oculus_palette_control(palette_previous)
    else if code == 77 then exec_anomalous_oculus_palette_control(palette_next)
    else if code == 15 then
        if choices == 0 then return end if
        choice = (choice + choices + 1 - 2 * (mods & 1)) % choices
    else
        let old = exec_anomalous_oculus_palette_query_size()
        if code == 14 then exec_anomalous_oculus_palette_query_edit(8)
        else if mods <= 1 then exec_anomalous_oculus_palette_query_edit(key) end if
        if old != exec_anomalous_oculus_palette_query_size() then choice = 0 end if
    end if
end fn

fn exec_anomalous_oculus_tide_open()
    tide_return = 0
    if surface == action_canvas then tide_return = surface end if
    if surface == action_category_appearance then tide_return = surface end if
    tide_row = choice
    if surface == action_commands then
        tide_return = palette_parent
        tide_row = palette_selection
    end if
    tide_draft = tide_palette
    tide_frame = canvas_phase
    tide_live = exec_anomalous_oculus_canvas_motion_enabled()
    exec_anomalous_oculus_inlay_open(canvas_tune)
end fn

# Capture user intent only. Animation ticks and Tune drafts never stage a
# profile. The vessel associates this snapshot with the next presentation.
fn exec_anomalous_oculus_canvas_profile_stage()
    let profile = exec_anomalous_oculus_canvas_profile(canvas_source, tide_palette, canvas_phase,
        exec_anomalous_oculus_theme_light(), exec_anomalous_oculus_canvas_motion_enabled())
    let staged = exec_anomalous_vessel_workspace_canvas_profile(profile)
end fn

fn exec_anomalous_oculus_canvas_profile_restore()
    canvas_source = action_source_field
    let word = exec_anomalous_vessel_workspace_display_word(11)
    let source = exec_anomalous_oculus_canvas_profile_source(word)
    if source == 0 then return end if
    canvas_source = source
    tide_palette = word / 1024 % 4
    canvas_phase = word / 2 % 512
    if word / 32768 % 2 != exec_anomalous_oculus_theme_light() then exec_anomalous_oculus_theme_switch() end if
    if word / 16384 % 2 != exec_anomalous_oculus_canvas_motion_enabled() then exec_anomalous_oculus_canvas_motion_toggle() end if
end fn

fn exec_anomalous_oculus_tide_control(action: i64)
    if action == tide_cancel then
        exec_anomalous_oculus_inlay_open(tide_return)
        if tide_return != 0 then choice = tide_row end if
    else if action == tide_apply then
        canvas_source = canvas_ember_tide
        tide_palette = tide_draft
        canvas_phase = tide_frame
        if tide_live != exec_anomalous_oculus_canvas_motion_enabled() then
            exec_anomalous_oculus_canvas_motion_toggle()
        end if
        exec_anomalous_oculus_canvas_profile_stage()
        exec_anomalous_oculus_inlay_open(0)
    else if action == tide_play then tide_live = 1 - tide_live
    else if action == tide_track then
        tide_live = 0
        tide_frame = exec_anomalous_oculus_tide_seek(px - tide_origin)
    else if action >= tide_swatch then
        if action < tide_play then tide_draft = action - tide_swatch end if
    end if
end fn

fn exec_anomalous_oculus_tide_key(code: i64, key: i64, mods: i64)
    if code == 1 then exec_anomalous_oculus_tide_control(tide_cancel)
    else if holding == 1 then return
    else if code == 28 then exec_anomalous_oculus_tide_control(tide_apply)
    else if code == 57 then exec_anomalous_oculus_tide_control(tide_play)
    else if code == 72 then tide_draft = (tide_draft + 2) % 3
    else if code == 80 then tide_draft = (tide_draft + 1) % 3
    else if code == 15 then tide_draft = (tide_draft + 1 + (mods & 1)) % 3
    else if code == 75 then
        tide_live = 0
        tide_frame = exec_anomalous_oculus_tide_step(tide_frame, -1 - 15 * (mods & 1))
    else if code == 77 then
        tide_live = 0
        tide_frame = exec_anomalous_oculus_tide_step(tide_frame, 1 + 15 * (mods & 1))
    else if code == 71 then
        tide_live = 0
        tide_frame = 0
    else if code == 79 then
        tide_live = 0
        tide_frame = 511
    else if exec_anomalous_oculus_shortcut_lookup(key, mods) == canvas_motion then
        exec_anomalous_oculus_tide_control(tide_play)
    end if
end fn

fn exec_anomalous_oculus_input_keyboard(raw: i64)
    let code = raw & 127
    let key = exec_anomalous_oculus_input_scan_symbol(raw)
    let mods = (raw >> 8) & 7
    if surface == canvas_tune then
        exec_anomalous_oculus_tide_key(code, key, mods)
        return
    end if
    let capture = pressed
    pressed = 0
    if raw >= 59 then
        if raw <= 59 + tutor_count then
            exec_anomalous_oculus_tutor_start(raw - 59)
            return
        end if
    end if
    if code == 1 then
        if tutor_guide != 0 then
            tutor_guide = 0
            return
        end if
    end if
    if surface == permission_hub then
        if raw == 21 then exec_anomalous_oculus_permission_action(permission_allow)
        else if raw == 49 then exec_anomalous_oculus_permission_action(permission_block)
        else if code == 72 then choice = (choice + 3) % 4
        else if code == 80 then choice = (choice + 1) % 4
        else if code == 28 then exec_anomalous_oculus_permission_action(permission_visit)
        else if code == 1 then exec_anomalous_oculus_inlay_open(0) end if
        return
    end if
    if surface == tutor_library then
        exec_anomalous_oculus_tutor_input(code, key, mods)
        return
    end if
    if atom_focus != 0 then
        exec_anomalous_oculus_atom_input(code, key, mods)
        return
    end if
    if surface == atom_page then
        exec_anomalous_oculus_atom_input(code, key, mods)
        return
    end if
    if exec_anomalous_oculus_tooltip_key(raw, code, key, mods) == 1 then return end if
    if confirming != 0 then
        # A repeated Enter on the reset row must not confirm a reset.
        if raw == 21 then exec_anomalous_oculus_command_invoke(shortcut_confirm)
        else if code == 1 then exec_anomalous_oculus_command_invoke(shortcut_cancel) end if
        return
    end if
    # Match the whole make for Ctrl+Backspace (512 + 14) and extended
    # Delete (128 + 83). Keypad decimal must leave the binding alone.
    if surface == action_category_shortcuts then
        if raw == 526 then
            if choice < binding_count then exec_anomalous_oculus_command_invoke(shortcut_restore_start + choice) end if
            return
        end if
    end if
    if editing != 0 then
        if code == 1 then
            editing = 0
            conflict = 0
        else if raw == 211 then exec_anomalous_oculus_command_invoke(shortcut_clear)
        else if key >= 47 then
            let old = exec_anomalous_oculus_shortcut_key(editing - 1) + 256 * exec_anomalous_oculus_shortcut_mods(editing - 1)
            exec_anomalous_oculus_shortcut_finish(exec_anomalous_oculus_shortcut_assign(editing - 1, key, mods))
            if editing == 0 then
                if tutor_guide == tutor_shortcuts then
                    if old != key + 256 * mods then tutor_step = tutor_done end if
                end if
            end if
        end if
        return
    end if
    if mods == 4 then
        if exec_anomalous_oculus_system_alternate(key) == 1 then return end if
    end if
    if surface == action_reactor then
        reactor_drag = 0
        if capture == 0 then exec_anomalous_oculus_reactor_key(code, key, mods) end if
        return
    end if
    if code == 72 then conflict = 0 end if
    if code == 80 then conflict = 0 end if
    if code == 1 then
        if capture != 0 then return end if
        if surface == action_commands then exec_anomalous_oculus_palette_cancel()
        else if surface != 0 then exec_anomalous_oculus_system_close()
        else if wiring == 1 then wiring = 0
        else if home != 0 then exec_anomalous_oculus_command_invoke(action_home)
        else exec_anomalous_oculus_command_invoke(action_collapse) end if
        return
    end if
    if exec_anomalous_oculus_settings_page(surface) == 1 then
        if raw == 53 then
            if surface == action_category_shortcuts then exec_anomalous_oculus_palette_control(palette_keys)
            else exec_anomalous_oculus_palette_control(palette_settings) end if
            return
        end if
    end if
    if surface == drawer_toggle then
        if code == 15 then
            exec_anomalous_oculus_inlay_open(0)
            exec_anomalous_oculus_desk_switch()
            return
        end if
    end if
    if surface == drawer_settings then
        if code == 75 then
            exec_anomalous_oculus_drawer_adjust(-1, mods)
            return
        end if
        if code == 77 then
            exec_anomalous_oculus_drawer_adjust(1, mods)
            return
        end if
    end if
    if surface != 0 then
        if code == 72 then
            if choices > 0 then choice = (choice + choices - 1) % choices end if
        else if code == 80 then
            if choices > 0 then choice = (choice + 1) % choices end if
        else if surface == action_commands then exec_anomalous_oculus_palette_input(raw, code, key, mods)
        else if code == 28 then exec_anomalous_oculus_command_invoke(chosen)
        else
            let action = exec_anomalous_oculus_shortcut_lookup(key, mods)
            if action != action_quit then exec_anomalous_oculus_command_invoke(action) end if
        end if
        return
    end if
    if raw == 25 then
        if exec_anomalous_oculus_shortcut_lookup(key, mods) == 0 then
            exec_anomalous_oculus_permission_action(permission_hub)
            return
        end if
    end if
    # Contextual bindings defer to an assigned global shortcut.
    if mods == 2 then
        if exec_anomalous_oculus_shortcut_lookup(key, mods) == 0 then
            if key == 102 then
                exec_anomalous_oculus_atom_open(selected, atom_find)
                return
            end if
            if code == 51 then
                exec_anomalous_oculus_atom_open(selected, atom_settings)
                return
            end if
            if code == 28 then
                exec_anomalous_oculus_reactor_form(4 + workbench)
                return
            end if
            if code == 11 then
                exec_anomalous_oculus_workbench_apply(4 + workbench)
                return
            end if
            if code == 2 then
                exec_anomalous_oculus_workbench_apply(workbench * 2)
                return
            end if
            if code == 3 then
                exec_anomalous_oculus_workbench_apply(workbench * 2 + 1)
                return
            end if
        end if
    end if
    if mods == 1 then
        if exec_anomalous_oculus_desk_card_key(code) == 1 then return end if
    end if
    if raw == 199 then exec_anomalous_oculus_command_invoke(action_home)
    else if code == 15 then exec_anomalous_oculus_desk_switch()
    else if code == 28 then exec_anomalous_oculus_command_invoke(action_stage)
    else if code == 75 then selected = 0
    else if code == 77 then selected = 1
    else exec_anomalous_oculus_command_invoke(exec_anomalous_oculus_shortcut_lookup(key, mods)) end if
end fn

# Register regions in paint order. A new layer masks all lower hits.
fn exec_anomalous_oculus_input_hit_region(x: i64, y: i64, w: i64, h: i64, action: i64)
    if tutor_target != 0 then
        if tutor_target == action then tutor_box = exec_anomalous_oculus_card_bounds(x, y, w, h) end if
    end if
    if px < x then return end if
    if py < y then return end if
    if px >= x + w then return end if
    if py >= y + h then return end if
    hovered = action
    # Origins distinguish the same command in the drawer and UNIBAR.
    # The stride also accommodates partially exposed panel coordinates.
    hovered_origin = y * 4096 + x
end fn

# Idle wakes are opportunities to advance one step, not a wall clock.
# A zero budget keeps the service blocked on real input.
fn exec_anomalous_oculus_canvas_wakes() -> i64
    if surface == canvas_tune then return 5 * tide_live end if
    if canvas_source == action_source_plain then return 0 end if
    if surface != 0 then return 0 end if
    if wiring != 0 then return 0 end if
    if holding != 0 then return 0 end if
    return 5 * exec_anomalous_oculus_canvas_motion_enabled()
end fn

# Two parabolic half-cycles give a continuous slope at the wrap point.
# The range is [-16384, 16384]. Subtract the initial offset so enabling
# motion leaves each vertex exactly where it was in the still scene.
fn exec_anomalous_oculus_canvas_wave(phase: i64) -> i64
    let t = phase & 255
    let value = t * (256 - t)
    if (phase & 256) != 0 then return 0 - value end if
    return value
end fn

# Quantize before subtracting so different seeds cross pixel boundaries
# independently, including the steps immediately either side of phase zero.
fn exec_anomalous_oculus_canvas_drift(seed: i64, rate: i64, scale: i64) -> i64
    let now = exec_anomalous_oculus_canvas_wave(seed + rate * canvas_phase) / scale
    return now - exec_anomalous_oculus_canvas_wave(seed) / scale
end fn

# The displacement stays within 32 by 16 pixels. Both coordinates still
# fit the packed plane, including the 64-pixel margin on its left.
fn exec_anomalous_oculus_canvas_vertex(i: i64) -> i64
    let seed = (i * i * 7919 + i * 15731 + 947) % 104729
    let u = (i % 12) * 90 + seed % 87 - 20 + exec_anomalous_oculus_canvas_drift(seed, 2, 1024)
    let v = (i / 12) * 98 + seed / 97 % 93 + 16 + exec_anomalous_oculus_canvas_drift(seed + 128, 3, 2048)
    let dx = px - u
    let dy = py - v
    let distance = (dx * dx + dy * dy) / 380
    let x = u + dx * (3 + holding) / (distance + 9)
    let y = v + dy * (3 + holding) / (distance + 9)
    return y * 2048 + x + 64
end fn

fn exec_anomalous_oculus_canvas_connect(a: i64, b: i64, tone: i64)
    let dx = a % 2048 - b % 2048
    let dy = a / 2048 - b / 2048
    let d = dx * dx + dy * dy
    if d > 19000 then return end if
    exec_anomalous_oculus_draw_stroke(
        a % 2048 - 64, a / 2048, b % 2048 - 64, b / 2048,
        exec_anomalous_oculus_theme_tint(tone, 24 - d / 950))
end fn

# One bounded pulse on the empty canvas. Rotation advances by 1/48 of
# a turn per segment, with a quadratic fade as the pulse expands.
fn exec_anomalous_oculus_canvas_ripple()
    let fade = 20 - ripple_age
    let accent = exec_anomalous_oculus_theme_accent()
    let ink = exec_anomalous_oculus_theme_tint(accent, fade * fade / 5)
    exec_anomalous_oculus_canvas_glow(ripple_x, ripple_y, 96, 96, accent, fade * fade / 4)
    let mut dx = ripple_age * 17 * 1000000
    let mut dy: i64 = 0
    let mut i: i64 = 0
    while i < 48 do
        let nx = (dx * 991445 - dy * 130526) / 1000000
        let ny = (dy * 991445 + dx * 130526) / 1000000
        exec_anomalous_oculus_draw_stroke(
            ripple_x + dx / 1000000, ripple_y + dy / 1000000,
            ripple_x + nx / 1000000, ripple_y + ny / 1000000, ink)
        dx = nx
        dy = ny
        i = i + 1
    end while
end fn

fn exec_anomalous_oculus_tide_background(phase: i64, palette: i64)
    if palette == 0 then
        let copper = exec_anomalous_vessel_workspace_ember_tide(phase, exec_anomalous_oculus_theme_light())
    else
        let colour = exec_anomalous_vessel_workspace_ember_tide_palette(phase, exec_anomalous_oculus_theme_light(), palette)
    end if
end fn

fn exec_anomalous_oculus_tide_colour(palette: i64) -> i64
    if exec_anomalous_oculus_theme_light() == 1 then
        if palette == 1 then return 0x087973 end if
        if palette == 2 then return 0x7943a8 end if
        return 0xb24828
    end if
    if palette == 1 then return 0x52d8c5 end if
    if palette == 2 then return 0xc796fa end if
    return 0xff9060
end fn

fn exec_anomalous_oculus_tide_chip(i: i64)
    let x = 194 + i * 130
    let tone = exec_anomalous_oculus_tide_colour(i)
    let mut ink = exec_anomalous_oculus_theme_dim()
    exec_anomalous_oculus_input_hit_region(x, 613, 120, 40, tide_swatch + i)
    if hovered == tide_swatch + i then
        ink = exec_anomalous_oculus_theme_ink()
        exec_anomalous_oculus_draw_rounded(x, 613, 120, 40, 5, exec_anomalous_oculus_theme_rule())
    end if
    if i == tide_draft then
        ink = exec_anomalous_oculus_theme_ink()
        exec_anomalous_oculus_draw_rounded(x, 613, 120, 40, 5, exec_anomalous_oculus_theme_tint(tone, 15))
        exec_anomalous_oculus_draw_box(x + 9, 652, 102, 2, tone)
    end if
    exec_anomalous_oculus_draw_rounded(x + 12, 623, 20, 20, 10, tone)
    if i == tide_draft then
        let mark = exec_anomalous_oculus_theme_field()
        exec_anomalous_oculus_draw_stroke(x + 17, 633, x + 21, 637, mark)
        exec_anomalous_oculus_draw_stroke(x + 21, 637, x + 27, 629, mark)
    end if
    exec_anomalous_oculus_text_label(x + 43, 628, 13, ink, exec_anomalous_oculus_tide_name(i))
end fn

# The preview replaces the desk and its hit regions for this paint only.
# The dedicated UNIBAR belongs to the preview until Apply or Cancel.
fn exec_anomalous_oculus_tide_paint()
    exec_anomalous_oculus_tide_background(tide_frame, tide_draft)
    let ink = exec_anomalous_oculus_theme_ink()
    let dim = exec_anomalous_oculus_theme_dim()
    let tone = exec_anomalous_oculus_tide_colour(tide_draft)
    let field = exec_anomalous_oculus_theme_field()
    exec_anomalous_oculus_draw_layer(0, 0, 1024, 33, 255)
    exec_anomalous_oculus_draw_box(0, 0, 1024, 33, field)
    exec_anomalous_oculus_draw_box(0, 32, 1024, 1, exec_anomalous_oculus_theme_rule())
    let mut i: i64 = 0
    while i < 3 do
        let y = 15 + i * 4
        exec_anomalous_oculus_draw_stroke(14, y, 21, y - 3, tone)
        exec_anomalous_oculus_draw_stroke(21, y - 3, 27, y, tone)
        exec_anomalous_oculus_draw_stroke(27, y, 36, y - 6, tone)
        i = i + 1
    end while
    exec_anomalous_oculus_text_tracked(49, 12, 11, ink, "EMBER TIDE", 110)
    exec_anomalous_oculus_text_label(148, 12, 11, dim, "Preview")
    exec_anomalous_oculus_text_centred(500, 12, 11, dim, "Up / Down    Color          Left / Right    Frame          Space    Play or pause")
    exec_anomalous_oculus_input_hit_region(804, 0, 111, 33, tide_cancel)
    exec_anomalous_oculus_input_hit_region(915, 0, 109, 33, tide_apply)
    if hovered == tide_cancel then exec_anomalous_oculus_draw_box(804, 0, 111, 32, exec_anomalous_oculus_theme_rule()) end if
    let mut fill: i64 = 13
    if hovered == tide_apply then fill = 26 end if
    exec_anomalous_oculus_draw_box(915, 0, 109, 32, exec_anomalous_oculus_theme_tint(tone, fill))
    exec_anomalous_oculus_draw_stroke(817, 12, 825, 20, ink)
    exec_anomalous_oculus_draw_stroke(817, 20, 825, 12, ink)
    exec_anomalous_oculus_text_label(835, 12, 11, ink, "Cancel   Esc")
    exec_anomalous_oculus_draw_stroke(927, 16, 931, 20, tone)
    exec_anomalous_oculus_draw_stroke(931, 20, 939, 11, tone)
    exec_anomalous_oculus_text_label(946, 12, 11, ink, "Apply   Enter")

    exec_anomalous_oculus_draw_layer(174, 596, 676, 130, 232)
    exec_anomalous_oculus_draw_rounded(174, 596, 676, 130, 12, field)
    exec_anomalous_oculus_draw_layer(174, 596, 676, 130, 255)
    i = 0
    while i < 3 do
        exec_anomalous_oculus_tide_chip(i)
        i = i + 1
    end while
    let mut status = "PAUSED"
    if tide_live == 1 then status = "PLAYING" end if
    exec_anomalous_oculus_text_tracked(753, 629, 10, ink, status, 103)
    exec_anomalous_oculus_draw_box(195, 666, 634, 1, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_input_hit_region(189, 672, 40, 42, tide_play)
    if hovered == tide_play then exec_anomalous_oculus_draw_rounded(192, 676, 34, 34, 17, exec_anomalous_oculus_theme_rule()) end if
    if tide_live == 1 then
        exec_anomalous_oculus_draw_box(203, 686, 4, 14, ink)
        exec_anomalous_oculus_draw_box(211, 686, 4, 14, ink)
    else
        i = 0
        while i < 11 do
            exec_anomalous_oculus_draw_box(205 + i, 686 + i * 7 / 11, 1, 15 - 2 * (i * 7 / 11), ink)
            i = i + 1
        end while
    end if
    exec_anomalous_oculus_input_hit_region(tide_origin - 7, 674, 526, 38, tide_track)
    exec_anomalous_oculus_draw_box(tide_origin, 692, 512, 2, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_draw_box(tide_origin, 692, tide_frame + 1, 2, tone)
    let mut radius: i64 = 5
    if hovered == tide_track then radius = 7 end if
    if pressed == tide_track then radius = 7 end if
    exec_anomalous_oculus_draw_rounded(tide_origin + tide_frame - radius, 693 - radius, radius * 2, radius * 2, radius, tone)
    exec_anomalous_oculus_text_number(766, 689, 11, ink, tide_frame + 1)
    exec_anomalous_oculus_text_label(792, 689, 11, dim, "/ 512")
end fn

fn exec_anomalous_oculus_canvas_paint()
    # The shader is the opaque base. Its one command must precede every
    # layer, including the clip for optional click feedback.
    if canvas_source == canvas_ember_tide then
        exec_anomalous_oculus_tide_background(canvas_phase, tide_palette)
        if ripple_age > 0 then
            exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 255)
            exec_anomalous_oculus_canvas_ripple()
        end if
        return
    end if
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 255)
    exec_anomalous_oculus_draw_box(0, 33, 1024, 735, exec_anomalous_oculus_theme_field())
    if canvas_source == action_source_plain then return end if
    let mut cool: i64 = 0x35b6a7
    if exec_anomalous_oculus_theme_light() == 1 then cool = 0x167b78 end if
    let drift = exec_anomalous_oculus_canvas_wave(canvas_phase) / 384
    let lift = exec_anomalous_oculus_canvas_drift(128, 1, 512)
    exec_anomalous_oculus_canvas_glow(921 + drift, 69 - lift, 657, 536, exec_anomalous_oculus_theme_accent(), 42)
    exec_anomalous_oculus_canvas_glow(99 - drift, 691 + lift, 599, 517, cool, 33)
    exec_anomalous_oculus_canvas_glow(px, py, 220, 220, exec_anomalous_oculus_theme_accent(), 17)
    if ripple_age > 0 then exec_anomalous_oculus_canvas_ripple() end if
    let mut i: i64 = 0
    while i < 96 do
        let a = exec_anomalous_oculus_canvas_vertex(i)
        if i % 12 < 11 then
            exec_anomalous_oculus_canvas_connect(
                a, exec_anomalous_oculus_canvas_vertex(i + 1), exec_anomalous_oculus_theme_line_tone())
        end if
        if i < 84 then
            exec_anomalous_oculus_canvas_connect(
                a, exec_anomalous_oculus_canvas_vertex(i + 12), exec_anomalous_oculus_theme_line_tone())
            if i % 12 < 11 then
                exec_anomalous_oculus_canvas_connect(
                    a, exec_anomalous_oculus_canvas_vertex(i + 13), exec_anomalous_oculus_theme_accent())
            end if
            if i % 12 > 0 then
                exec_anomalous_oculus_canvas_connect(a, exec_anomalous_oculus_canvas_vertex(i + 11), cool)
            end if
        end if
        i = i + 1
    end while
    i = 0
    while i < 96 do
        let p = exec_anomalous_oculus_canvas_vertex(i)
        let x = p % 2048 - 64
        let y = p / 2048
        let mut colour = exec_anomalous_oculus_theme_line_tone()
        if i % 4 == 1 then colour = exec_anomalous_oculus_theme_accent()
        else if i % 7 == 0 then colour = cool end if
        if colour != exec_anomalous_oculus_theme_line_tone() then
            let glow = 54 + exec_anomalous_oculus_canvas_drift(i * 83, 5, 1536)
            exec_anomalous_oculus_canvas_glow(x, y, 9, 9, colour, glow)
        end if
        exec_anomalous_oculus_draw_rounded(x - 1, y - 1, 3, 3, 1, colour)
        i = i + 1
    end while
end fn

# Only changes of arrangement settle. Direct manipulation, keyboard
# nudges and changes to a free card stay on the input frame.
fn exec_anomalous_oculus_desk_arrangement() -> i64
    if wiring != 0 then return -1 end if
    if exec_anomalous_oculus_desk_free() == 1 then return 0 end if
    if layout == 3 then return 3 + selected end if
    return layout
end fn

fn exec_anomalous_oculus_desk_card_target(index: i64) -> i64
    if exec_anomalous_oculus_desk_free() == 1 then return exec_anomalous_oculus_desk_card_preview(index) end if
    if layout == 3 then
        if index != selected then return 0 end if
        return exec_anomalous_oculus_card_bounds(46, 94, 932, 604)
    end if
    let edge = exec_anomalous_oculus_desk_split_preview()
    if layout == 1 then
        if index == 0 then return exec_anomalous_oculus_card_bounds(split_side, 74, edge - 2 * split_side, 636) end if
        return exec_anomalous_oculus_card_bounds(edge + split_side, 74, split_width - edge - 2 * split_side, 636)
    end if
    if index == 0 then return exec_anomalous_oculus_card_bounds(46, split_top + split_end, 932, edge - split_top - 2 * split_end) end if
    return exec_anomalous_oculus_card_bounds(46, edge + split_end, 932, split_bottom - edge - 2 * split_end)
end fn

fn exec_anomalous_oculus_desk_card_layer(index: i64) -> i64
    let mut target = exec_anomalous_oculus_desk_card_target(index)
    if target != 0 then
        let mut opacity: i64 = 234
        if pressed == first_card + index then opacity = 191 end if
        target = target + (opacity << 40)
    end if
    if motion_step == 0 then return target end if
    let mut start = motion_left
    if index == 1 then start = motion_right end if
    return exec_anomalous_oculus_card_tween(start, target, motion_step)
end fn

fn exec_anomalous_oculus_desk_motion_advance()
    motion_step = motion_step + 1
    if motion_step == card_motion_steps then motion_step = 0 end if
end fn

fn exec_anomalous_oculus_desk_motion_after(old_desk: i64, previous: i64, left: i64, right: i64)
    let current = exec_anomalous_oculus_desk_arrangement()
    let mut transition = workbench_slide
    if current != previous then transition = 1 end if
    if desk != old_desk then motion_step = 0
    else if surface != 0 then motion_step = 0
    else if current < 0 then motion_step = 0
    else if previous < 0 then motion_step = 0
    else if exec_anomalous_oculus_card_motion_enabled() == 0 then motion_step = 0
    else if transition == 1 then
        # Reversing mid-flight starts at the visible rectangles and alpha.
        motion_left = left
        motion_right = right
        motion_step = 1
    else if motion_step != 0 then
        # A continuous stream of real input must not starve the transition.
        exec_anomalous_oculus_desk_motion_advance()
    end if
end fn

# Only one atom on the visible desk can own a text editor. The editor
# borrows the palette's bounded query storage until focus leaves the card.
fn exec_anomalous_oculus_atom_blur()
    if atom_focus != 0 then exec_anomalous_oculus_palette_query_clear() end if
    atom_focus = 0
    atom_matches = 0
    atom_row = 0
end fn

fn exec_anomalous_oculus_atom_kind(index: i64) -> i64
    if index == 0 then return left_kind end if
    return right_kind
end fn

fn exec_anomalous_oculus_atom_open(index: i64, mode: i64)
    if surface != 0 then return end if
    if wiring != 0 then return end if
    if holding != 0 then return end if
    if exec_anomalous_oculus_desk_card_target(index) == 0 then return end if
    let kind = exec_anomalous_oculus_atom_kind(index)
    if mode == atom_find then
        if exec_anomalous_oculus_card_header(kind) != 2 then return end if
    else if exec_anomalous_oculus_card_settings_route(kind) == 0 then return end if
    exec_anomalous_oculus_tooltip_clear()
    exec_anomalous_oculus_atom_blur()
    motion_step = 0
    selected = index
    if mode == atom_settings then
        if exec_anomalous_oculus_card_settings_route(kind) == 2 then
            exec_anomalous_oculus_inlay_open(atom_page)
            return
        end if
    else
        exec_anomalous_oculus_palette_query_clear()
        atom_matches = exec_anomalous_oculus_shortcut_search()
    end if
    atom_focus = mode
end fn

fn exec_anomalous_oculus_atom_activate(action: i64)
    if action >= atom_meter then
        if surface != atom_page then return end if
        if exec_anomalous_oculus_desk_owner_kind() != 1 then return end if
        exec_anomalous_oculus_card_meter_set(desk, action - atom_meter)
        return
    end if
    if action == atom_toggle then
        if atom_focus != atom_settings then
            if surface != atom_page then return end if
        end if
        let state = exec_anomalous_oculus_card_settings_toggle(desk, exec_anomalous_oculus_desk_owner_kind())
        if tutor_guide == tutor_card_settings then tutor_step = tutor_done end if
        return
    end if
    if action == atom_close then
        if surface == atom_page then exec_anomalous_oculus_inlay_open(0)
        else exec_anomalous_oculus_atom_blur() end if
        return
    end if
    if surface != 0 then return end if
    if action < atom_settings then
        if atom_focus == atom_find then return end if
        exec_anomalous_oculus_atom_open(action - atom_find, atom_find)
    else if action < atom_result then exec_anomalous_oculus_atom_open(action - atom_settings, atom_settings)
    else if atom_focus == atom_find then
        let row = action - atom_result
        let index = exec_anomalous_oculus_shortcut_search_slot(atom_matches, row)
        if index < 0 then return end if
        if exec_anomalous_oculus_command_rank(exec_anomalous_oculus_shortcut_action(index)) == 0 then return end if
        exec_anomalous_oculus_inlay_open(action_category_shortcuts)
        exec_anomalous_oculus_command_invoke(bind_start + index)
    end if
end fn

fn exec_anomalous_oculus_atom_input(code: i64, key: i64, mods: i64)
    if code == 1 then exec_anomalous_oculus_atom_activate(atom_close)
    else if code == 15 then
        exec_anomalous_oculus_atom_activate(atom_close)
        exec_anomalous_oculus_desk_switch()
    else if exec_anomalous_oculus_shortcut_lookup(key, mods) == action_commands then
        if mods >= 2 then
            exec_anomalous_oculus_command_invoke(action_commands)
            return
        end if
        # An unmodified palette shortcut is still text inside a field.
        if atom_focus == atom_find then exec_anomalous_oculus_atom_type(code, key, mods) end if
    else if atom_focus == atom_find then
        if code == 28 then exec_anomalous_oculus_atom_activate(atom_result + atom_row)
        else if code == 72 then
            if atom_row > 0 then atom_row = atom_row - 1 end if
        else if code == 80 then
            if exec_anomalous_oculus_shortcut_search_slot(atom_matches, atom_row + 1) >= 0 then atom_row = atom_row + 1 end if
        else exec_anomalous_oculus_atom_type(code, key, mods) end if
    else if code == 28 then exec_anomalous_oculus_atom_activate(atom_toggle)
    else if code == 57 then exec_anomalous_oculus_atom_activate(atom_toggle)
    else if code == 75 then exec_anomalous_oculus_atom_activate(atom_meter + (exec_anomalous_oculus_card_meter(desk) + 2) % 3)
    else if code == 77 then exec_anomalous_oculus_atom_activate(atom_meter + (exec_anomalous_oculus_card_meter(desk) + 1) % 3) end if
end fn

fn exec_anomalous_oculus_atom_type(code: i64, key: i64, mods: i64)
    let size = exec_anomalous_oculus_palette_query_size()
    if code == 14 then exec_anomalous_oculus_palette_query_edit(8)
    else if mods <= 1 then exec_anomalous_oculus_palette_query_edit(key) end if
    if size != exec_anomalous_oculus_palette_query_size() then
        atom_matches = exec_anomalous_oculus_shortcut_search()
        atom_row = 0
    end if
end fn

fn exec_anomalous_oculus_atom_close_glyph(cx: i64, cy: i64)
    exec_anomalous_oculus_input_hit_region(cx - 14, cy - 14, 28, 28, atom_close)
    let mut ink = exec_anomalous_oculus_theme_dim()
    if hovered == atom_close then ink = exec_anomalous_oculus_theme_accent() end if
    exec_anomalous_oculus_draw_stroke(cx - 4, cy - 4, cx + 4, cy + 4, ink)
    exec_anomalous_oculus_draw_stroke(cx + 4, cy - 4, cx - 4, cy + 4, ink)
end fn

fn exec_anomalous_oculus_atom_controls(index: i64, kind: i64, box: i64)
    if exec_anomalous_oculus_card_settings_route(kind) == 0 then return end if
    if pressed == first_grip + index then return end if
    let x = exec_anomalous_oculus_card_x(box)
    let y = exec_anomalous_oculus_card_y(box)
    let w = exec_anomalous_oculus_card_width(box)
    let mut cx = x + w - 25
    let mut cy = y + 23
    let header = exec_anomalous_oculus_card_header(kind)
    if header == 0 then
        cx = x + w / 2
        cy = y + exec_anomalous_oculus_card_height(box) / 2 - exec_anomalous_oculus_card_dial_radius(box) / 2
    else if exec_anomalous_oculus_card_frame_cut(kind) != 0 then cx = cx - 31 end if
    if surface == 0 then exec_anomalous_oculus_input_hit_region(cx - 14, cy - 14, 28, 28, atom_settings + index) end if
    let mut tone = exec_anomalous_oculus_theme_dim()
    if hovered == atom_settings + index then tone = exec_anomalous_oculus_theme_accent() end if
    exec_anomalous_oculus_system_glyph(cx, cy, action_settings, tone)
    if header != 2 then return end if
    let mut width: i64 = 28
    if w >= 348 then width = 133 end if
    let left = cx - 19 - width
    let top = cy - 13
    if surface == 0 then exec_anomalous_oculus_input_hit_region(left, top, width, 27, atom_find + index) end if
    tone = exec_anomalous_oculus_theme_dim()
    if hovered == atom_find + index then tone = exec_anomalous_oculus_theme_accent() end if
    if width > 28 then
        exec_anomalous_oculus_draw_rounded(left, top, width, 27, 6, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 12))
        exec_anomalous_oculus_text_label(left + 30, top + 8, 12, tone, "Find shortcut")
    end if
    exec_anomalous_oculus_palette_find_glyph(left + 8, cy - 6, tone)
end fn

fn exec_anomalous_oculus_atom_preferences(kind: i64, x: i64, y: i64, w: i64, h: i64)
    let ink = exec_anomalous_oculus_theme_ink()
    let dim = exec_anomalous_oculus_theme_dim()
    let accent = exec_anomalous_oculus_theme_accent()
    let mid = y + h / 2
    exec_anomalous_oculus_text_tracked(x + 21, y + 19, 11, dim, exec_anomalous_oculus_instrument_name(kind), 85)
    exec_anomalous_oculus_atom_close_glyph(x + w - 28 - exec_anomalous_oculus_card_frame_cut(kind), y + 24)
    if kind == 1 then
        exec_anomalous_oculus_text_label(x + 21, mid - 108, 16, ink, "Dial source")
        let mut mode: i64 = 0
        while mode < 3 do
            let left = x + 16 + 194 * mode
            let mut title = "Input events"
            if mode == 1 then title = "Draw commands" end if
            if mode == 2 then title = "Layers" end if
            exec_anomalous_oculus_input_hit_region(left, mid - 76, 188, 44, atom_meter + mode)
            let mut tone = dim
            if hovered == atom_meter + mode then tone = ink end if
            if exec_anomalous_oculus_card_meter(desk) == mode then
                exec_anomalous_oculus_draw_rounded(left, mid - 76, 188, 44, 7, exec_anomalous_oculus_theme_tint(accent, 17))
                exec_anomalous_oculus_draw_box(left + 8, mid - 34, 172, 2, accent)
                tone = ink
            end if
            exec_anomalous_oculus_text_centred(left + 94, mid - 60, 13, tone, title)
            mode = mode + 1
        end while
        exec_anomalous_oculus_text_label(x + 22, mid + 49, 11, dim, "Left / Right to choose     Enter to toggle ticks     Esc to return")
        if permission_metrics == 0 then
            exec_anomalous_oculus_shortcut_button(x + 16, mid + 85, 236, permission_hub, "Frame data off    /    Permissions")
        else exec_anomalous_oculus_text_label(x + 22, mid + 91, 12, dim, "Frame data uses the last completed scene on this desktop.") end if
    else exec_anomalous_oculus_text_label(x + 21, mid - 48, 16, ink, "Card settings") end if
    exec_anomalous_oculus_input_hit_region(x + 16, mid - 10, w - 32, 44, atom_toggle)
    exec_anomalous_oculus_draw_rounded(x + 16, mid - 10, w - 32, 44, 7, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 12))
    exec_anomalous_oculus_text_label(x + 28, mid + 6, 13, ink, exec_anomalous_oculus_card_settings_title(kind))
    let on = exec_anomalous_oculus_card_settings_enabled(desk, kind)
    let mut fill = exec_anomalous_oculus_theme_line_tone()
    if on != 0 then fill = accent end if
    exec_anomalous_oculus_draw_rounded(x + w - 65, mid + 2, 36, 20, 10, fill)
    exec_anomalous_oculus_draw_rounded(x + w - 62 + 16 * on, mid + 5, 14, 14, 7, 0xfffaf8)
    if kind != 1 then exec_anomalous_oculus_text_label(x + 22, mid + 49, 11, dim, "Enter to toggle    Esc to return") end if
end fn

fn exec_anomalous_oculus_atom_shortcuts(x: i64, y: i64, w: i64, h: i64)
    let ink = exec_anomalous_oculus_theme_ink()
    let dim = exec_anomalous_oculus_theme_dim()
    let accent = exec_anomalous_oculus_theme_accent()
    exec_anomalous_oculus_input_hit_region(x, y, w, h, atom_find + selected)
    exec_anomalous_oculus_palette_find_glyph(x + 20, y + 19, accent)
    exec_anomalous_oculus_atom_close_glyph(x + w - 26, y + 25)
    exec_anomalous_oculus_draw_box(x + 16, y + 45, w - 32, 1, accent)
    let size = exec_anomalous_oculus_palette_query_size()
    if size == 0 then exec_anomalous_oculus_text_label(x + 46, y + 19, 13, dim, "Find shortcut")
    else exec_anomalous_oculus_query_tail(x + 46, y + 19, w - 92) end if
    let mut count: i64 = 0
    while exec_anomalous_oculus_shortcut_search_slot(atom_matches, count) >= 0 do
        count = count + 1
    end while
    if count == 0 then
        exec_anomalous_oculus_text_centred(x + w / 2, y + h / 2 - 12, 14, ink, "No matching shortcuts")
        exec_anomalous_oculus_text_centred(x + w / 2, y + h / 2 + 14, 11, dim, "Try a command or key name")
        return
    end if
    let mut capacity = (h - 98) / 36
    if capacity > 8 then capacity = 8 end if
    let mut start: i64 = 0
    if atom_row >= capacity then start = atom_row - capacity + 1 end if
    let mut i = start
    while i < count do
        if i >= start + capacity then break end if
        let slot = exec_anomalous_oculus_shortcut_search_slot(atom_matches, i)
        let action = exec_anomalous_oculus_shortcut_action(slot)
        let row = y + 57 + (i - start) * 36
        exec_anomalous_oculus_input_hit_region(x + 13, row, w - 26, 34, atom_result + i)
        let mut tone = ink
        if i == atom_row then
            exec_anomalous_oculus_draw_rounded(x + 13, row, w - 26, 34, 5, exec_anomalous_oculus_theme_tint(accent, 15))
            exec_anomalous_oculus_draw_box(x + 13, row + 4, 2, 26, accent)
        end if
        if hovered == atom_result + i then tone = accent end if
        let mut font: i64 = 13
        if w < 318 then font = 10 end if
        exec_anomalous_oculus_text_label(x + 24, row + 12, font, tone, exec_anomalous_oculus_command_title(action))
        if exec_anomalous_oculus_shortcut_key(slot) == 0 then
            exec_anomalous_oculus_text_label(x + w - 72, row + 12, 11, dim, "Unbound")
        else exec_anomalous_oculus_shortcut_keycap(action, x + w - 23, row + 12) end if
        i = i + 1
    end while
    exec_anomalous_oculus_text_label(x + 22, y + h - 27, 11, dim, "Enter to edit")
    exec_anomalous_oculus_text_number(x + w - 86, y + h - 27, 11, dim, atom_row + 1)
    exec_anomalous_oculus_text_label(x + w - 68, y + h - 27, 11, dim, "/")
    exec_anomalous_oculus_text_number(x + w - 54, y + h - 27, 11, dim, count)
end fn

fn exec_anomalous_oculus_desk_card_paint(index: i64)
    let box = exec_anomalous_oculus_desk_card_layer(index)
    if box == 0 then return end if
    let x = exec_anomalous_oculus_card_x(box)
    let y = exec_anomalous_oculus_card_y(box)
    let w = exec_anomalous_oculus_card_width(box)
    let h = exec_anomalous_oculus_card_height(box)
    let mut kind = left_kind
    if index == 1 then kind = right_kind end if
    if exec_anomalous_oculus_card_contains(kind, box, px, py) == 1 then
        exec_anomalous_oculus_input_hit_region(x, y, w, h, first_card + index)
    end if
    let mut tone = exec_anomalous_oculus_theme_rule()
    if index == selected then tone = exec_anomalous_oculus_theme_accent() end if
    exec_anomalous_oculus_instrument_frame(kind, box, tone, 0)
    if selected == index then
        if atom_focus == atom_find then
            exec_anomalous_oculus_atom_shortcuts(x, y, w, h)
            return
        end if
        if atom_focus == atom_settings then
            exec_anomalous_oculus_atom_preferences(kind, x, y, w, h)
            return
        end if
    end if
    if exec_anomalous_oculus_card_header(kind) != 0 then exec_anomalous_oculus_instrument_header(x, y, kind) end if
    if kind == 0 then exec_anomalous_oculus_instrument_geometry(x, y, w, h, desk)
    else if kind == 1 then
        let mode = exec_anomalous_oculus_card_meter(desk)
        let mut sample: i64 = -1
        if mode != 0 then
            if permission_metrics == 1 then sample = exec_anomalous_vessel_workspace_display_word(41 + mode) end if
        end if
        exec_anomalous_oculus_instrument_session(x, y, w, h, events, desk, sample)
    else if kind == 2 then exec_anomalous_oculus_instrument_pointer(x, y, w, h, px, py, desk)
    else if kind == 3 then exec_anomalous_oculus_instrument_keyboard(x, y, w, h, last_code, desk) end if
    exec_anomalous_oculus_atom_controls(index, kind, box)
    if motion_step != 0 then return end if
    if exec_anomalous_oculus_desk_free() == 1 then exec_anomalous_oculus_desk_card_grip(index, kind, box) end if
end fn

# The guest exposes the routes it really consumes. Selecting a route
# focuses its destination on the desk. No new connection is authorized.
fn exec_anomalous_oculus_wiring_route(index: i64, kind: i64)
    let y = 245 + index * 162
    let mut colour = exec_anomalous_oculus_theme_dim()
    if index == selected then colour = exec_anomalous_oculus_theme_accent() end if
    exec_anomalous_oculus_draw_layer(139, y - 1, 747, 104, 255)
    exec_anomalous_oculus_input_hit_region(140, y, 744, 102, first_card + index)
    exec_anomalous_oculus_draw_box(140, y, 230, 102, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_box(654, y, 230, 102, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_corners(140, y, 230, 102, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_draw_corners(654, y, 230, 102, colour)
    let mut source = "Surface bounds"
    let mut shape = "REGION"
    if kind == 1 then
        source = "Input events"
        shape = "COUNT"
    else if kind == 2 then
        source = "Pointer position"
        shape = "POINT"
    else if kind == 3 then
        source = "Keyboard make"
        shape = "KEY"
    end if
    exec_anomalous_oculus_text_label(163, y + 30, 16, exec_anomalous_oculus_theme_ink(), source)
    if kind == 0 then
        exec_anomalous_oculus_text_label(163, y + 61, 12, exec_anomalous_oculus_theme_dim(), "1024 x 768")
    else if kind == 1 then exec_anomalous_oculus_text_number(
        163, y + 61, 12, exec_anomalous_oculus_theme_dim(), events)
    else if kind == 2 then
        exec_anomalous_oculus_text_number(163, y + 61, 12, exec_anomalous_oculus_theme_dim(), px)
        exec_anomalous_oculus_text_number(215, y + 61, 12, exec_anomalous_oculus_theme_dim(), py)
    else exec_anomalous_oculus_text_number(163, y + 61, 12, exec_anomalous_oculus_theme_dim(), last_code & 127) end if
    exec_anomalous_oculus_text_centred(512, y + 29, 11, exec_anomalous_oculus_theme_dim(), shape)
    exec_anomalous_oculus_draw_stroke(370, y + 51, 654, y + 51, colour)
    exec_anomalous_oculus_draw_stroke(644, y + 45, 651, y + 51, colour)
    exec_anomalous_oculus_draw_stroke(644, y + 57, 651, y + 51, colour)
    exec_anomalous_oculus_draw_rounded(366, y + 47, 9, 9, 4, colour)
    exec_anomalous_oculus_draw_rounded(650, y + 47, 9, 9, 4, colour)
    exec_anomalous_oculus_text_label(
        678, y + 30, 16, exec_anomalous_oculus_theme_ink(),
        exec_anomalous_oculus_command_title(first_atom + kind))
    exec_anomalous_oculus_text_label(
        678, y + 61, 12, exec_anomalous_oculus_theme_dim(),
        exec_anomalous_oculus_command_title(workspace_tab + desk))
end fn

fn exec_anomalous_oculus_desk_card_grip(index: i64, kind: i64, box: i64)
    if surface != 0 then return end if
    let region = exec_anomalous_oculus_card_grip_box(kind, box)
    let right = exec_anomalous_oculus_card_x(region) + card_grip
    let bottom = exec_anomalous_oculus_card_y(region) + card_grip
    let grip = first_grip + index
    exec_anomalous_oculus_input_hit_region(right - card_grip, bottom - card_grip, card_grip, card_grip, grip)
    let mut ink = exec_anomalous_oculus_theme_dim()
    if hovered == grip then ink = exec_anomalous_oculus_theme_accent() end if
    if pressed == grip then
        ink = exec_anomalous_oculus_theme_accent()
        let w = exec_anomalous_oculus_card_width(box)
        let h = exec_anomalous_oculus_card_height(box)
        let mut edge = right
        let mut top = exec_anomalous_oculus_card_y(box) + 19
        if exec_anomalous_oculus_card_header(kind) == 0 then
            edge = exec_anomalous_oculus_card_x(box) + w / 2 + 67
            top = exec_anomalous_oculus_card_y(box) + h / 2 - exec_anomalous_oculus_card_dial_radius(box) + 35
        end if
        exec_anomalous_oculus_text_number(edge - 92, top, 11, exec_anomalous_oculus_theme_ink(), w)
        exec_anomalous_oculus_text_label(edge - 63, top, 11, exec_anomalous_oculus_theme_dim(), "x")
        exec_anomalous_oculus_text_number(edge - 50, top, 11, exec_anomalous_oculus_theme_ink(), h)
    end if
    exec_anomalous_oculus_draw_stroke(right - 18, bottom - 7, right - 7, bottom - 18, ink)
    exec_anomalous_oculus_draw_stroke(right - 12, bottom - 7, right - 7, bottom - 12, ink)
end fn

fn exec_anomalous_oculus_desk_paint()
    if wiring == 1 then
        exec_anomalous_oculus_text_tracked(140, 173, 24, exec_anomalous_oculus_theme_ink(), "WIRING", 150)
        exec_anomalous_oculus_text_label(
            140, 207, 12, exec_anomalous_oculus_theme_dim(), "Live input routes for this desk")
        exec_anomalous_oculus_wiring_route(0, left_kind)
        exec_anomalous_oculus_wiring_route(1, right_kind)
        return
    end if
    let mut front = exec_anomalous_oculus_desk_card_capture()
    if front < 0 then front = selected end if
    exec_anomalous_oculus_desk_card_paint(1 - front)
    exec_anomalous_oculus_desk_card_paint(front)
    if motion_step != 0 then return end if
    if exec_anomalous_oculus_desk_free() == 1 then return end if
    if layout == 3 then return end if
    let edge = exec_anomalous_oculus_desk_split_preview()
    if layout == 1 then
        exec_anomalous_oculus_input_hit_region(edge - 8, 74, 17, 636, split_grip)
        exec_anomalous_oculus_draw_layer(edge - 8, 74, 17, 636, 255)
    else
        exec_anomalous_oculus_input_hit_region(46, edge - 8, 932, 17, split_grip)
        exec_anomalous_oculus_draw_layer(46, edge - 8, 932, 17, 255)
    end if
    let mut tone = exec_anomalous_oculus_theme_dim()
    let mut length: i64 = 44
    if surface == 0 then
        let mut target = hovered
        if holding != 0 then target = pressed end if
        if target == split_grip then
            tone = exec_anomalous_oculus_theme_accent()
            length = 68
        end if
    end if
    if layout == 1 then
        exec_anomalous_oculus_draw_rounded(edge - 2, 392 - length / 2, 4, length, 2, tone)
    else
        exec_anomalous_oculus_draw_rounded(512 - length / 2, edge - 2, length, 4, 2, tone)
    end if
end fn

fn exec_anomalous_oculus_shortcut_prefix(mods: i64) -> text
    if mods == 1 then return "Shift +" end if
    if mods == 2 then return "Ctrl +" end if
    if mods == 3 then return "Ctrl+Shift+" end if
    if mods == 4 then return "Alt +" end if
    if mods == 5 then return "Alt+Shift+" end if
    return ""
end fn

fn exec_anomalous_oculus_shortcut_chord(symbol: i64, mods: i64, right: i64, y: i64)
    if mods != 0 then
        let prefix = exec_anomalous_oculus_shortcut_prefix(mods)
        exec_anomalous_oculus_text_label(right - 24 - exec_anomalous_oculus_text_measure(prefix, 11, 0), y, 11, exec_anomalous_oculus_theme_dim(), prefix)
    end if
    let mut code = symbol
    if code >= 97 then code = code - 32 end if
    exec_anomalous_oculus_draw_border(right - 18, y - 5, 18, 18, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_text_letter(right - 9 - exec_anomalous_oculus_text_advance(code, 11) / 128, y, 11, exec_anomalous_oculus_theme_ink(), code)
end fn

fn exec_anomalous_oculus_shortcut_keycap(action: i64, right: i64, y: i64)
    if action == tutor_library then
        exec_anomalous_oculus_draw_border(right - 24, y - 5, 24, 18, exec_anomalous_oculus_theme_rule())
        exec_anomalous_oculus_text_label(right - 18, y, 11, exec_anomalous_oculus_theme_ink(), "F1")
        return
    end if
    if action == explore_unibar then
        exec_anomalous_oculus_draw_border(right - 18, y - 5, 18, 18, exec_anomalous_oculus_theme_rule())
        exec_anomalous_oculus_text_label(right - 11, y, 11, exec_anomalous_oculus_theme_ink(), "/")
        return
    end if
    let i = exec_anomalous_oculus_shortcut_index(action)
    if i < 0 then return end if
    let symbol = exec_anomalous_oculus_shortcut_key(i)
    if symbol != 0 then exec_anomalous_oculus_shortcut_chord(symbol, exec_anomalous_oculus_shortcut_mods(i), right, y)
    else if surface == action_category_shortcuts then exec_anomalous_oculus_text_label(right - 49, y, 11, exec_anomalous_oculus_theme_dim(), "Unbound")
    else if palette_scope == palette_keys then exec_anomalous_oculus_text_label(right - 49, y, 11, exec_anomalous_oculus_theme_dim(), "Unbound") end if
end fn

fn exec_anomalous_oculus_shortcut_undo_glyph(x: i64, y: i64, c: i64)
    exec_anomalous_oculus_draw_stroke(x - 5, y - 2, x + 2, y - 2, c)
    exec_anomalous_oculus_draw_stroke(x - 2, y - 5, x - 5, y - 2, c)
    exec_anomalous_oculus_draw_stroke(x - 2, y + 1, x - 5, y - 2, c)
    exec_anomalous_oculus_draw_stroke(x + 2, y - 2, x + 4, y, c)
    exec_anomalous_oculus_draw_stroke(x + 4, y, x + 4, y + 2, c)
    exec_anomalous_oculus_draw_stroke(x + 4, y + 2, x + 2, y + 4, c)
    exec_anomalous_oculus_draw_stroke(x + 2, y + 4, x - 2, y + 4, c)
end fn

fn exec_anomalous_oculus_unibar_key(x: i64, y: i64, w: i64, h: i64, action: i64)
    exec_anomalous_oculus_input_hit_region(x, y, w, h, action)
    exec_anomalous_oculus_tooltip_bar_key(action, x, w)
end fn

fn exec_anomalous_oculus_unibar_tool(x: i64, action: i64)
    let mut active: i64 = 0
    let mut enabled: i64 = 1
    if surface == action then active = 1 end if
    if action == history_undo then
        if past == 0 then enabled = 0 end if
    else if action == history_redo then
        if future == 0 then enabled = 0 end if
    else if action == snap_toggle then active = snapping
    else if action == action_home then
        active = home
        if layout == 0 then enabled = 0 end if
    else if action == action_stage then
        if exec_anomalous_oculus_desk_free() == 0 then
            if layout == 3 then active = 1 end if
        end if
    else if action == action_across then
        if layout == 1 then active = 1 - home end if
    else if action == action_down then
        if layout == 2 then active = 1 - home end if
    end if
    let mut c = exec_anomalous_oculus_theme_dim()
    if enabled == 1 then exec_anomalous_oculus_unibar_key(x - 12, 4, 24, 24, action) end if
    if py < 33 then
        if hovered == action then
            exec_anomalous_oculus_draw_box(
                x - 12, 4, 24, 24,
                exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 16))
            c = exec_anomalous_oculus_theme_ink()
        end if
    end if
    if enabled == 0 then c = exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_dim(), 25) end if
    if active == 1 then
        c = exec_anomalous_oculus_theme_accent()
        exec_anomalous_oculus_draw_box(x - 12, 4, 24, 24, exec_anomalous_oculus_theme_tint(c, 10))
    end if
    if action == action_home then
        exec_anomalous_oculus_draw_border(x - 6, 11, 5, 5, c)
        exec_anomalous_oculus_draw_border(x + 1, 11, 5, 5, c)
        exec_anomalous_oculus_draw_border(x - 6, 17, 5, 5, c)
        exec_anomalous_oculus_draw_border(x + 1, 17, 5, 5, c)
    else if action == history_undo then exec_anomalous_oculus_shortcut_undo_glyph(x, 16, c)
    else if action == history_redo then
        exec_anomalous_oculus_draw_stroke(x + 5, 14, x - 2, 14, c)
        exec_anomalous_oculus_draw_stroke(x + 2, 11, x + 5, 14, c)
        exec_anomalous_oculus_draw_stroke(x + 2, 17, x + 5, 14, c)
        exec_anomalous_oculus_draw_stroke(x - 2, 14, x - 4, 16, c)
        exec_anomalous_oculus_draw_stroke(x - 4, 16, x - 4, 18, c)
        exec_anomalous_oculus_draw_stroke(x - 4, 18, x - 2, 20, c)
        exec_anomalous_oculus_draw_stroke(x - 2, 20, x + 2, 20, c)
    else if action == snap_toggle then
        exec_anomalous_oculus_draw_border(x - 6, 13, 5, 7, c)
        exec_anomalous_oculus_draw_border(x + 1, 13, 5, 7, c)
        exec_anomalous_oculus_draw_box(x - 1, 16, 2, 1, c)
    else if action == action_across then
        exec_anomalous_oculus_draw_border(x - 6, 11, 12, 10, c)
        exec_anomalous_oculus_draw_box(x, 11, 1, 10, c)
    else if action == action_down then
        exec_anomalous_oculus_draw_border(x - 6, 11, 12, 10, c)
        exec_anomalous_oculus_draw_box(x - 6, 16, 12, 1, c)
    else if action == action_stage then
        exec_anomalous_oculus_draw_border(x - 6, 11, 12, 10, c)
        exec_anomalous_oculus_draw_box(x - 3, 14, 6, 4, c)
    else if action == action_collapse then
        exec_anomalous_oculus_draw_border(x - 6, 11, 12, 10, c)
        exec_anomalous_oculus_draw_stroke(x - 2, 14, x + 2, 18, c)
        exec_anomalous_oculus_draw_stroke(x + 2, 14, x - 2, 18, c)
    else exec_anomalous_oculus_system_glyph(x, 16, action, c)
    end if
end fn

# Keep each system action recognizable across the bar and the drawer.
fn exec_anomalous_oculus_system_glyph(x: i64, y: i64, action: i64, c: i64)
    if action == permission_hub then
        exec_anomalous_oculus_draw_stroke(x - 6, y - 5, x, y - 7, c)
        exec_anomalous_oculus_draw_stroke(x, y - 7, x + 6, y - 5, c)
        exec_anomalous_oculus_draw_stroke(x - 6, y - 5, x - 5, y + 3, c)
        exec_anomalous_oculus_draw_stroke(x + 6, y - 5, x + 5, y + 3, c)
        exec_anomalous_oculus_draw_stroke(x - 5, y + 3, x, y + 7, c)
        exec_anomalous_oculus_draw_stroke(x, y + 7, x + 5, y + 3, c)
        exec_anomalous_oculus_draw_box(x - 1, y - 2, 2, 4, c)
    else if action == wiring_layer then
        exec_anomalous_oculus_draw_border(x - 7, y - 5, 5, 5, c)
        exec_anomalous_oculus_draw_border(x + 3, y + 1, 5, 5, c)
        exec_anomalous_oculus_draw_box(x - 2, y - 3, 3, 1, c)
        exec_anomalous_oculus_draw_box(x, y - 2, 1, 6, c)
        exec_anomalous_oculus_draw_box(x + 1, y + 3, 2, 1, c)
    else if action == action_shapes then
        exec_anomalous_oculus_draw_border(x - 6, y - 5, 8, 8, c)
        exec_anomalous_oculus_draw_rounded(x - 1, y - 1, 8, 8, 4, c)
        exec_anomalous_oculus_draw_rounded(x, y, 6, 6, 3, exec_anomalous_oculus_theme_field())
    else if action == action_category_display then
        exec_anomalous_oculus_draw_border(x - 8, y - 6, 16, 11, c)
        exec_anomalous_oculus_draw_box(x - 1, y + 5, 2, 2, c)
        exec_anomalous_oculus_draw_box(x - 4, y + 7, 8, 1, c)
    else if action == action_category_shortcuts then
        exec_anomalous_oculus_draw_border(x - 7, y - 5, 15, 11, c)
        exec_anomalous_oculus_draw_box(x - 4, y - 2, 2, 2, c)
        exec_anomalous_oculus_draw_box(x - 1, y - 2, 2, 2, c)
        exec_anomalous_oculus_draw_box(x + 2, y - 2, 2, 2, c)
        exec_anomalous_oculus_draw_box(x - 4, y + 2, 9, 1, c)
    else if action == action_activity then
        exec_anomalous_oculus_draw_stroke(x - 6, y, x - 3, y, c)
        exec_anomalous_oculus_draw_stroke(x - 3, y, x - 1, y - 6, c)
        exec_anomalous_oculus_draw_stroke(x - 1, y - 6, x + 2, y + 5, c)
        exec_anomalous_oculus_draw_stroke(x + 2, y + 5, x + 4, y - 1, c)
        exec_anomalous_oculus_draw_stroke(x + 4, y - 1, x + 6, y - 1, c)
    else if action == desk_list then
        exec_anomalous_oculus_draw_border(x - 6, y - 5, 5, 5, c)
        exec_anomalous_oculus_draw_border(x + 1, y - 5, 5, 5, c)
        exec_anomalous_oculus_draw_border(x - 6, y + 1, 5, 5, c)
        exec_anomalous_oculus_draw_box(x + 1, y + 1, 5, 5, c)
    else if action == action_commands then
        exec_anomalous_oculus_draw_stroke(x - 5, y - 3, x - 2, y, c)
        exec_anomalous_oculus_draw_stroke(x - 2, y, x - 5, y + 3, c)
        exec_anomalous_oculus_draw_box(x, y + 3, 5, 1, c)
    else if action == action_reactor then
        exec_anomalous_oculus_draw_stroke(x - 6, y + 2, x - 3, y - 2, c)
        exec_anomalous_oculus_draw_stroke(x - 3, y - 2, x + 3, y - 4, c)
        exec_anomalous_oculus_draw_stroke(x + 3, y - 4, x + 5, y - 3, c)
        exec_anomalous_oculus_draw_stroke(x + 5, y - 3, x + 5, y - 1, c)
        exec_anomalous_oculus_draw_stroke(x + 5, y - 1, x + 2, y + 2, c)
        exec_anomalous_oculus_draw_stroke(x + 2, y + 2, x - 4, y + 4, c)
        exec_anomalous_oculus_draw_stroke(x - 4, y + 4, x - 6, y + 2, c)
        exec_anomalous_oculus_draw_box(x - 1, y - 1, 2, 2, c)
    else if action == action_settings then
        exec_anomalous_oculus_draw_rounded(x - 3, y - 3, 6, 6, 3, c)
        exec_anomalous_oculus_draw_rounded(x - 2, y - 2, 4, 4, 2, exec_anomalous_oculus_theme_field())
        exec_anomalous_oculus_draw_box(x - 1, y - 6, 2, 1, c)
        exec_anomalous_oculus_draw_box(x - 1, y + 5, 2, 1, c)
        exec_anomalous_oculus_draw_box(x - 6, y - 1, 1, 2, c)
        exec_anomalous_oculus_draw_box(x + 5, y - 1, 1, 2, c)
        exec_anomalous_oculus_draw_stroke(x - 4, y - 4, x - 3, y - 5, c)
        exec_anomalous_oculus_draw_stroke(x + 4, y - 4, x + 3, y - 5, c)
        exec_anomalous_oculus_draw_stroke(x - 4, y + 3, x - 3, y + 4, c)
        exec_anomalous_oculus_draw_stroke(x + 4, y + 3, x + 3, y + 4, c)
    else if action == drawer_toggle then
        exec_anomalous_oculus_draw_border(x - 6, y - 5, 12, 10, c)
        exec_anomalous_oculus_draw_box(x - 5, y, 3, 1, c)
        exec_anomalous_oculus_draw_box(x + 2, y, 3, 1, c)
        exec_anomalous_oculus_draw_stroke(x - 2, y, x - 1, y + 2, c)
        exec_anomalous_oculus_draw_stroke(x + 2, y, x + 1, y + 2, c)
        exec_anomalous_oculus_draw_box(x - 1, y + 2, 3, 1, c)
    else if action == action_theme then
        exec_anomalous_oculus_draw_rounded(x - 6, y - 6, 12, 12, 6, c)
        exec_anomalous_oculus_draw_rounded(x - 5, y - 5, 10, 10, 5, exec_anomalous_oculus_theme_field())
        exec_anomalous_oculus_draw_box(x, y - 5, 2, 10, c)
        exec_anomalous_oculus_draw_box(x + 2, y - 4, 2, 8, c)
        exec_anomalous_oculus_draw_box(x + 4, y - 2, 1, 4, c)
    else if action == action_canvas then
        exec_anomalous_oculus_draw_border(x - 7, y - 5, 14, 11, c)
        exec_anomalous_oculus_draw_stroke(x - 6, y + 4, x - 2, y, c)
        exec_anomalous_oculus_draw_stroke(x - 2, y, x, y + 2, c)
        exec_anomalous_oculus_draw_stroke(x, y + 2, x + 3, y - 1, c)
        exec_anomalous_oculus_draw_stroke(x + 3, y - 1, x + 6, y + 2, c)
        exec_anomalous_oculus_draw_box(x - 4, y - 3, 2, 2, c)
    end if
end fn

fn exec_anomalous_oculus_desk_owner_kind() -> i64
    if selected == 1 then return right_kind end if
    return left_kind
end fn

fn exec_anomalous_oculus_tooltip_detail(x: i64, y: i64, action: i64)
    let dim = exec_anomalous_oculus_theme_dim()
    if action == action_settings then
        let mut theme = "Dark"
        if exec_anomalous_oculus_theme_light() == 1 then theme = "Light" end if
        exec_anomalous_oculus_text_label(x, y, 11, dim, theme)
        let mode = exec_anomalous_oculus_command_title(canvas_source)
        exec_anomalous_oculus_text_label(x + 46, y, 11, dim, "/")
        exec_anomalous_oculus_text_label(x + 65, y, 11, dim, mode)
    else if action == desktop_layer then
        let mode = exec_anomalous_oculus_command_title(canvas_source)
        exec_anomalous_oculus_text_label(x, y, 11, dim, mode)
        if canvas_source != action_source_plain then
            let mut state = "/    Paused"
            if exec_anomalous_oculus_canvas_motion_enabled() == 1 then state = "/    Motion on" end if
            exec_anomalous_oculus_text_label(x + exec_anomalous_oculus_text_measure(mode, 11, 0) + 14, y, 11, dim, state)
        end if
    else if action == action_activity then
        exec_anomalous_oculus_text_label(x, y, 11, dim, "Input events")
        exec_anomalous_oculus_text_number(x + 83, y, 11, dim, events)
    else if action == drawer_toggle then
        let mut edge = "Top"
        if exec_anomalous_oculus_drawer_edge() == drawer_left then edge = "Left" end if
        if exec_anomalous_oculus_drawer_edge() == drawer_right then edge = "Right" end if
        exec_anomalous_oculus_text_label(x, y, 11, dim, edge)
        exec_anomalous_oculus_text_label(x + 48, y, 11, dim, "/    Folded into UNIBAR")
    else if action == action_commands then
        exec_anomalous_oculus_text_label(x, y, 11, dim, "Find actions, desks and shortcuts")
    else if action == wiring_layer then
        exec_anomalous_oculus_text_label(x, y, 11, dim, "Live input routes    /    Read only")
    else if action == action_reactor then
        exec_anomalous_oculus_text_label(x, y, 11, dim, "4 instruments    /    2 desks")
    else if action == action_shapes then
        exec_anomalous_oculus_text_label(x, y, 11, dim, exec_anomalous_oculus_command_title(workspace_tab + desk))
        exec_anomalous_oculus_text_label(x + 84, y, 11, dim, "/")
        exec_anomalous_oculus_text_label(x + 104, y, 11, dim, exec_anomalous_oculus_command_title(first_atom + exec_anomalous_oculus_desk_owner_kind()))
    else if action == desk_list then
        exec_anomalous_oculus_text_label(x, y, 11, dim, "Active desk")
        exec_anomalous_oculus_text_label(x + 78, y, 11, dim, exec_anomalous_oculus_command_title(workspace_tab + desk))
    else
        let mut a = left_kind
        let mut b = right_kind
        if action != workspace_tab + desk then
            a = (other_snapshot >> 40) & 3
            b = (other_snapshot >> 42) & 3
        end if
        exec_anomalous_oculus_text_label(x, y, 11, dim, exec_anomalous_oculus_command_title(first_atom + a))
        exec_anomalous_oculus_text_label(x + 82, y, 11, dim, "/")
        exec_anomalous_oculus_text_label(x + 102, y, 11, dim, exec_anomalous_oculus_command_title(first_atom + b))
    end if
end fn

fn exec_anomalous_oculus_tooltip_paint()
    let action = exec_anomalous_oculus_tooltip_source()
    let option = exec_anomalous_oculus_tooltip_related(action)
    let x = exec_anomalous_oculus_tooltip_left()
    let y = tooltip_top
    let w = tooltip_width
    let h = exec_anomalous_oculus_tooltip_height()
    let ink = exec_anomalous_oculus_theme_ink()
    let accent = exec_anomalous_oculus_theme_accent()
    let dim = exec_anomalous_oculus_theme_dim()
    let field = exec_anomalous_oculus_theme_field()
    let centre = exec_anomalous_oculus_tooltip_anchor()
    exec_anomalous_oculus_draw_layer(0, y, 1024, 735, 62)
    exec_anomalous_oculus_draw_box(x - 3, y, w + 6, h + 4, 0)
    exec_anomalous_oculus_draw_layer(x, y, w, h, 255)
    exec_anomalous_oculus_draw_box(x, y, w, h, field)
    exec_anomalous_oculus_draw_border(x, y, w, h, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_draw_corners(x, y, w, h, dim)
    exec_anomalous_oculus_draw_box(centre - 9, y, 18, 2, accent)
    exec_anomalous_oculus_input_hit_region(x, y, w, h, 0)
    if exec_anomalous_oculus_tooltip_keyboard() == 1 then
        if exec_anomalous_oculus_tooltip_target() == action then
            exec_anomalous_oculus_draw_box(x, y + 9, 2, 20, accent)
        end if
    end if
    let top = y + 13 + exec_anomalous_oculus_tooltip_lift()
    exec_anomalous_oculus_text_label(x + 15, top, 13, ink, exec_anomalous_oculus_command_title(action))
    exec_anomalous_oculus_shortcut_keycap(action, x + w - 15, top + 1)
    if option == 0 then return end if
    exec_anomalous_oculus_tooltip_detail(x + 15, y + 38, action)
    let row = tooltip_option_y
    exec_anomalous_oculus_input_hit_region(x, row, w, tooltip_option_height, option)
    let mut focus = exec_anomalous_oculus_tooltip_target()
    if exec_anomalous_oculus_tooltip_keyboard() == 0 then
        if hovered == option then focus = option end if
    end if
    let mut tone = ink
    if focus == option then
        tone = accent
        exec_anomalous_oculus_draw_box(x + 1, row, w - 2, tooltip_option_height - 1, exec_anomalous_oculus_theme_tint(accent, 10))
        exec_anomalous_oculus_draw_box(x, row, 2, tooltip_option_height, accent)
    end if
    exec_anomalous_oculus_draw_box(x + 15, row, w - 30, 1, exec_anomalous_oculus_theme_rule())
    let mut icon = option
    if option == drawer_settings then icon = action_settings end if
    exec_anomalous_oculus_system_glyph(x + 22, row + 18, icon, tone)
    exec_anomalous_oculus_text_label(x + 42, row + 12, 12, ink, exec_anomalous_oculus_command_title(option))
    exec_anomalous_oculus_shortcut_keycap(option, x + w - 15, row + 13)
end fn

# The strip occupies the existing space between the 33-pixel UNIBAR
# and the first legal card row at 56. Labels grow with the name.
fn exec_anomalous_oculus_workbench_name(slot: i64, x: i64, y: i64, size: i64, tone: i64) -> i64
    let mut pos: i64 = 0
    let mut pen: i64 = 32
    while pos < 20 do
        let key = exec_anomalous_oculus_reactor_char(slot, pos)
        if key == 0 then break end if
        if x >= 0 then exec_anomalous_oculus_text_letter(x + pen / 64, y, size, tone, key) end if
        pen = pen + exec_anomalous_oculus_text_advance(key, size)
        pos = pos + 1
    end while
    return pen / 64
end fn

fn exec_anomalous_oculus_workbench_symbol(x: i64, y: i64, ink: i64)
    exec_anomalous_oculus_draw_stroke(x - 6, y - 1, x, y - 5, ink)
    exec_anomalous_oculus_draw_stroke(x, y - 5, x + 6, y - 1, ink)
    exec_anomalous_oculus_draw_stroke(x + 6, y - 1, x, y + 3, ink)
    exec_anomalous_oculus_draw_stroke(x, y + 3, x - 6, y - 1, ink)
    exec_anomalous_oculus_draw_stroke(x - 5, y + 2, x, y + 6, ink)
    exec_anomalous_oculus_draw_stroke(x, y + 6, x + 5, y + 2, ink)
end fn

fn exec_anomalous_oculus_workbench_matches(slot: i64) -> i64
    if slot < 0 then return 0 end if
    let saved = exec_anomalous_oculus_reactor_view(slot)
    if saved == 0 then return 0 end if
    return 1 - exec_anomalous_oculus_desk_profile_changed(saved, exec_anomalous_oculus_reactor_peer(slot), exec_anomalous_oculus_desk_snapshot(), right_bounds, 0)
end fn

fn exec_anomalous_oculus_workbench_current() -> i64
    if exec_anomalous_oculus_workbench_matches(preferred_view) == 1 then return preferred_view end if
    if exec_anomalous_oculus_workbench_matches(4 + workbench) == 1 then return 4 + workbench end if
    if exec_anomalous_oculus_workbench_matches(2 * workbench) == 1 then return 2 * workbench end if
    if exec_anomalous_oculus_workbench_matches(2 * workbench + 1) == 1 then return 2 * workbench + 1 end if
    return -1
end fn

fn exec_anomalous_oculus_workbench_chip(slot: i64, x: i64, selected_view: i64) -> i64
    let mut width = exec_anomalous_oculus_workbench_name(slot, -1, 0, 12, 0) + 26
    let mut start = x + 13
    if slot >= 4 then
        width = width + 19
        start = start + 19
    end if
    let action = workbench_open + slot
    let accent = exec_anomalous_oculus_theme_accent()
    let mut tone = exec_anomalous_oculus_theme_dim()
    exec_anomalous_oculus_input_hit_region(x, 33, width, 23, action)
    if selected_view == slot then
        tone = exec_anomalous_oculus_theme_ink()
        exec_anomalous_oculus_draw_box(x, 33, width, 22, exec_anomalous_oculus_theme_tint(accent, 10))
        let mut edge = x + 4
        if workbench_slide == 1 then
            if motion_step != 0 then
                let remaining = card_motion_steps - motion_step
                edge = edge + (workbench_marker - edge) * remaining * remaining / (card_motion_steps * card_motion_steps)
            end if
        end if
        if motion_step == 0 then workbench_marker = edge end if
        exec_anomalous_oculus_draw_box(edge, 54, width - 8, 2, accent)
    end if
    if hovered == action then tone = accent end if
    if slot >= 4 then exec_anomalous_oculus_workbench_symbol(x + 16, 44, accent) end if
    let used = exec_anomalous_oculus_workbench_name(slot, start, 38, 12, tone)
    return x + width
end fn

fn exec_anomalous_oculus_workbench_paint()
    if wiring != 0 then return end if
    let accent = exec_anomalous_oculus_theme_accent()
    let dim = exec_anomalous_oculus_theme_dim()
    let rule = exec_anomalous_oculus_theme_rule()
    let root = 4 + workbench
    let first = 2 * workbench
    let current = exec_anomalous_oculus_workbench_current()
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 23, 239)
    exec_anomalous_oculus_draw_box(0, 33, 1024, 23, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_box(0, 55, 1024, 1, rule)
    exec_anomalous_oculus_input_hit_region(0, 33, 1024, 23, 0)
    let mut x: i64 = 151
    if exec_anomalous_oculus_reactor_view(root) == 0 then
        exec_anomalous_oculus_input_hit_region(0, 33, x, 23, workbench_edit + root)
        exec_anomalous_oculus_workbench_symbol(16, 44, accent)
        let mut ink = dim
        if hovered == workbench_edit + root then ink = accent end if
        exec_anomalous_oculus_text_label(32, 38, 12, ink, "New workbench")
    else
        x = exec_anomalous_oculus_workbench_chip(root, 0, current)
        exec_anomalous_oculus_input_hit_region(x, 33, 25, 23, workbench_edit + root)
        let mut edit = dim
        if hovered == workbench_edit + root then edit = accent end if
        exec_anomalous_oculus_draw_stroke(x + 7, 47, x + 14, 40, edit)
        exec_anomalous_oculus_draw_stroke(x + 9, 49, x + 16, 42, edit)
        exec_anomalous_oculus_draw_box(x + 7, 48, 2, 2, edit)
        x = x + 25
    end if
    exec_anomalous_oculus_draw_stroke(x + 1, 40, x + 5, 44, dim)
    exec_anomalous_oculus_draw_stroke(x + 5, 44, x + 1, 48, dim)
    x = x + 13
    let mut slot = first
    while slot < first + 2 do
        if exec_anomalous_oculus_reactor_view(slot) == 0 then
            exec_anomalous_oculus_input_hit_region(x, 33, 32, 23, workbench_edit + slot)
            let mut add = dim
            if hovered == workbench_edit + slot then add = accent end if
            exec_anomalous_oculus_reactor_plus(x + 16, 44, add)
            break
        end if
        x = exec_anomalous_oculus_workbench_chip(slot, x, current)
        slot = slot + 1
    end while
    let other = 5 - workbench
    if exec_anomalous_oculus_reactor_view(other) != 0 then
        let left = 976 - exec_anomalous_oculus_workbench_name(other, -1, 0, 12, 0)
        exec_anomalous_oculus_draw_box(left - 3, 38, 1, 13, rule)
        let end_x = exec_anomalous_oculus_workbench_chip(other, left, -1)
    end if
end fn

fn exec_anomalous_oculus_unibar_paint()
    exec_anomalous_oculus_tooltip_bar_begin()
    exec_anomalous_oculus_draw_layer(0, 0, 1024, 33, 255)
    exec_anomalous_oculus_input_hit_region(0, 0, 1024, 33, 0)
    exec_anomalous_oculus_draw_box(0, 0, 1024, 33, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_box(
        0, 32, 1024, 1, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 20))
    exec_anomalous_oculus_unibar_key(0, 0, 88, 33, action_shapes)
    let mut colour = exec_anomalous_oculus_theme_dim()
    if py < 33 then
        if hovered == action_shapes then colour = exec_anomalous_oculus_theme_ink() end if
    end if
    exec_anomalous_oculus_text_tracked(
        8, 12, 11, colour, exec_anomalous_oculus_instrument_name(exec_anomalous_oculus_desk_owner_kind()),
        113)
    exec_anomalous_oculus_unibar_tool(102, action_home)
    exec_anomalous_oculus_draw_box(120, 8, 1, 16, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_unibar_tool(139, history_undo)
    exec_anomalous_oculus_unibar_tool(165, history_redo)
    exec_anomalous_oculus_draw_box(183, 8, 1, 16, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_unibar_tool(202, snap_toggle)
    exec_anomalous_oculus_draw_box(220, 8, 1, 16, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_unibar_tool(239, action_across)
    exec_anomalous_oculus_unibar_tool(265, action_down)
    exec_anomalous_oculus_unibar_tool(291, action_collapse)
    exec_anomalous_oculus_unibar_tool(317, action_stage)
    let mut i: i64 = 0
    while i < 2 do
        let left = 420 + i * 92
        exec_anomalous_oculus_unibar_key(left, 0, 92, 33, workspace_tab + i)
        let mut tone = exec_anomalous_oculus_theme_dim()
        if i == desk then
            tone = exec_anomalous_oculus_theme_ink()
            exec_anomalous_oculus_draw_box(left + 4, 31, 84, 2, exec_anomalous_oculus_theme_accent())
        end if
        if py < 33 then
            if hovered == workspace_tab + i then tone = exec_anomalous_oculus_theme_accent() end if
        end if
        exec_anomalous_oculus_text_centred(
            left + 46, 11, 13, tone, exec_anomalous_oculus_command_title(workspace_tab + i))
        i = i + 1
    end while
    if parked_page != 0 then
        exec_anomalous_oculus_draw_rounded(615, 6, 54, 21, 5, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_accent(), 14))
        exec_anomalous_oculus_text_centred(642, 12, 11, exec_anomalous_oculus_theme_ink(), "View 2")
        exec_anomalous_oculus_input_hit_region(615, 6, 54, 21, dismiss)
    end if
    exec_anomalous_oculus_unibar_tool(683, permission_hub)
    exec_anomalous_oculus_tooltip_bar_key(tutor_library, 700, 26)
    exec_anomalous_oculus_tutor_book(713, 16)
    let offset = 26 * exec_anomalous_oculus_drawer_folded()
    exec_anomalous_oculus_unibar_key(770 - offset, 4, 59, 24, desktop_layer)
    exec_anomalous_oculus_unibar_key(830 - offset, 4, 52, 24, wiring_layer)
    let mut desktop = exec_anomalous_oculus_theme_dim()
    let mut routes = exec_anomalous_oculus_theme_dim()
    if wiring == 0 then
        desktop = exec_anomalous_oculus_theme_accent()
        exec_anomalous_oculus_draw_border(
            770 - offset, 7, 59, 19, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_accent(), 50))
    else
        routes = exec_anomalous_oculus_theme_accent()
        exec_anomalous_oculus_draw_border(
            830 - offset, 7, 52, 19, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_accent(), 50))
    end if
    exec_anomalous_oculus_text_tracked(776 - offset, 13, 10, desktop, "DESKTOP", 32)
    exec_anomalous_oculus_text_tracked(836 - offset, 13, 10, routes, "WIRING", 32)
    if offset != 0 then exec_anomalous_oculus_unibar_tool(drawer_slot, drawer_toggle) end if
    exec_anomalous_oculus_unibar_tool(900, action_activity)
    exec_anomalous_oculus_unibar_tool(926, desk_list)
    exec_anomalous_oculus_unibar_tool(952, action_commands)
    exec_anomalous_oculus_unibar_tool(978, action_reactor)
    exec_anomalous_oculus_unibar_tool(1004, action_settings)
    exec_anomalous_oculus_tooltip_bar_end()
    if pointer_moved == 1 then
        pointer_moved = 0
        if surface == 0 then
            if holding == 0 then
                let mut action: i64 = 0
                if py < tooltip_top then action = hovered end if
                exec_anomalous_oculus_tooltip_point(action, px, py)
            end if
        end if
    end if
    if exec_anomalous_oculus_tooltip_visible() == 1 then exec_anomalous_oculus_tooltip_paint() end if
end fn

# Expose exactly one trigger. A folded drawer gets the UNIBAR tool instead.
fn exec_anomalous_oculus_drawer_handle()
    if exec_anomalous_oculus_drawer_folded() == 1 then return end if
    let x = exec_anomalous_oculus_drawer_handle_x()
    let y = exec_anomalous_oculus_drawer_handle_y()
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 255)
    exec_anomalous_oculus_input_hit_region(x - 14, y - 14, 28, 28, drawer_toggle)
    let mut tone = exec_anomalous_oculus_theme_dim()
    if hovered == drawer_toggle then tone = exec_anomalous_oculus_theme_accent() end if
    if exec_anomalous_oculus_drawer_edge() == drawer_bottom then
        exec_anomalous_oculus_draw_rounded(x - 14, 760, 28, 4, 2, tone)
    else
        let mut left: i64 = 4
        if exec_anomalous_oculus_drawer_edge() == drawer_right then left = 1016 end if
        exec_anomalous_oculus_draw_rounded(left, y - 14, 4, 28, 2, tone)
    end if
    if hovered != drawer_toggle then return end if
    let mut width: i64 = 120
    if exec_anomalous_oculus_shortcut_modifiers(drawer_toggle) != 0 then width = 172 end if
    let mut hint_x = x - width / 2
    if hint_x < 24 then hint_x = 24 end if
    if hint_x > 1000 - width then hint_x = 1000 - width end if
    let mut hint_y = y - 17
    if hint_y > 704 then hint_y = 704 end if
    exec_anomalous_oculus_draw_box(hint_x, hint_y, width, 34, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_border(hint_x, hint_y, width, 34, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_text_label(hint_x + 12, hint_y + 12, 12, exec_anomalous_oculus_theme_ink(), "Drawer")
    exec_anomalous_oculus_shortcut_keycap(drawer_toggle, hint_x + width - 12, hint_y + 13)
end fn

fn exec_anomalous_oculus_drawer_item(x: i64, y: i64, action: i64)
    let index = choices
    choices = choices + 1
    if index == choice then chosen = action end if
    exec_anomalous_oculus_input_hit_region(x, y, 264, 35, action)
    let mut tone = exec_anomalous_oculus_theme_dim()
    if hovered == action then
        exec_anomalous_oculus_draw_box(x, y, 264, 35, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 10))
        tone = exec_anomalous_oculus_theme_ink()
    end if
    if index == choice then
        exec_anomalous_oculus_draw_box(x, y, 264, 35, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 16))
        exec_anomalous_oculus_draw_box(x, y, 2, 35, exec_anomalous_oculus_theme_accent())
        tone = exec_anomalous_oculus_theme_accent()
    end if
    let mut icon = action
    if action == drawer_settings then icon = action_settings end if
    exec_anomalous_oculus_system_glyph(x + 20, y + 17, icon, tone)
    exec_anomalous_oculus_text_label(x + 41, y + 12, 13, exec_anomalous_oculus_theme_ink(), exec_anomalous_oculus_command_title(action))
    exec_anomalous_oculus_shortcut_keycap(action, x + 250, y + 13)
end fn

fn exec_anomalous_oculus_drawer_paint()
    let x = exec_anomalous_oculus_drawer_x()
    let y = exec_anomalous_oculus_drawer_y()
    let dim = exec_anomalous_oculus_theme_dim()
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 62)
    exec_anomalous_oculus_draw_box(x - 4, y - 2, drawer_width + 8, drawer_height + 8, 0)
    exec_anomalous_oculus_draw_layer(x, y, drawer_width, drawer_height, 249)
    exec_anomalous_oculus_draw_box(x, y, drawer_width, drawer_height, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_border(x, y, drawer_width, drawer_height, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_draw_corners(x, y, drawer_width, drawer_height, exec_anomalous_oculus_theme_accent())
    exec_anomalous_oculus_input_hit_region(x, y, drawer_width, drawer_height, 0)
    exec_anomalous_oculus_text_tracked(x + 24, y + 20, 11, exec_anomalous_oculus_theme_ink(), "DRAWER", 108)
    exec_anomalous_oculus_text_label(x + 100, y + 20, 11, dim, exec_anomalous_oculus_command_title(workspace_tab + desk))
    exec_anomalous_oculus_input_hit_region(x + 245, y + 9, 28, 28, dismiss)
    exec_anomalous_oculus_draw_stroke(x + 255, y + 19, x + 263, y + 27, dim)
    exec_anomalous_oculus_draw_stroke(x + 263, y + 19, x + 255, y + 27, dim)
    exec_anomalous_oculus_drawer_item(x + 12, y + 47, action_reactor)
    exec_anomalous_oculus_drawer_item(x + 12, y + 84, desk_list)
    exec_anomalous_oculus_drawer_item(x + 12, y + 121, action_canvas)
    exec_anomalous_oculus_drawer_item(x + 12, y + 158, action_theme)
    exec_anomalous_oculus_draw_box(x + 24, y + 200, 240, 1, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_drawer_item(x + 12, y + 207, drawer_settings)
end fn

fn exec_anomalous_oculus_drawer_edge_option(edge: i64, name: text)
    let x = 224 + 146 * edge
    let action = drawer_edge_start + edge
    exec_anomalous_oculus_input_hit_region(x, 174, 138, 48, action)
    let mut fill = exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 6)
    if hovered == action then fill = exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 13) end if
    let mut tone = exec_anomalous_oculus_theme_dim()
    if exec_anomalous_oculus_drawer_edge() == edge then
        tone = exec_anomalous_oculus_theme_accent()
        fill = exec_anomalous_oculus_theme_tint(tone, 10)
    end if
    exec_anomalous_oculus_draw_box(x, 174, 138, 48, fill)
    if choice == edge then exec_anomalous_oculus_draw_border(x, 174, 138, 48, tone) end if
    exec_anomalous_oculus_draw_border(x + 18, 190, 23, 16, tone)
    if edge == drawer_left then exec_anomalous_oculus_draw_box(x + 18, 190, 5, 16, tone)
    else if edge == drawer_right then exec_anomalous_oculus_draw_box(x + 36, 190, 5, 16, tone)
    else if edge == drawer_top then exec_anomalous_oculus_draw_box(x + 18, 190, 23, 5, tone)
    else exec_anomalous_oculus_draw_box(x + 18, 201, 23, 5, tone) end if
    exec_anomalous_oculus_text_label(x + 55, 193, 13, exec_anomalous_oculus_theme_ink(), name)
end fn

# A quarter-scale projection of the actual menu and trigger positions.
fn exec_anomalous_oculus_drawer_preview(x: i64, y: i64)
    let dim = exec_anomalous_oculus_theme_dim()
    let accent = exec_anomalous_oculus_theme_accent()
    let rule = exec_anomalous_oculus_theme_rule()
    let field = exec_anomalous_oculus_theme_field()
    exec_anomalous_oculus_draw_box(x, y, 256, 192, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 7))
    exec_anomalous_oculus_draw_box(x, y, 256, 9, rule)
    exec_anomalous_oculus_draw_border(x, y, 256, 192, dim)
    exec_anomalous_oculus_draw_box(x + 106, y + 7, 22, 2, accent)
    exec_anomalous_oculus_draw_box(x + 8, y + 4, 17, 1, dim)
    let mut i: i64 = 0
    while i < 2 do
        let left = x + 16 + i * 117
        exec_anomalous_oculus_draw_box(left, y + 49, 107, 99, field)
        exec_anomalous_oculus_draw_corners(left, y + 49, 107, 99, rule)
        exec_anomalous_oculus_draw_box(left + 8, y + 56, 23, 2, rule)
        i = i + 1
    end while
    let a = x + exec_anomalous_oculus_drawer_x() / 4
    let b = y + exec_anomalous_oculus_drawer_y() / 4
    exec_anomalous_oculus_draw_box(a, b, drawer_width / 4, drawer_height / 4, exec_anomalous_oculus_theme_tint(accent, 18))
    exec_anomalous_oculus_draw_border(a, b, drawer_width / 4, drawer_height / 4, accent)
    i = 0
    while i < 5 do
        exec_anomalous_oculus_draw_box(a + 7, b + 12 + i * 10, 3, 3, accent)
        exec_anomalous_oculus_draw_box(a + 15, b + 13 + i * 10, 39 - (i % 3) * 7, 1, dim)
        i = i + 1
    end while
    exec_anomalous_oculus_draw_rounded(x + exec_anomalous_oculus_drawer_handle_x() / 4 - 3, y + exec_anomalous_oculus_drawer_handle_y() / 4 - 3, 7, 7, 3, accent)
end fn

fn exec_anomalous_oculus_draw_toggle(x: i64, y: i64, enabled: i64)
    let mut tone = exec_anomalous_oculus_theme_rule()
    if enabled == 1 then tone = exec_anomalous_oculus_theme_accent() end if
    exec_anomalous_oculus_draw_rounded(x, y, 38, 20, 10, tone)
    exec_anomalous_oculus_draw_rounded(x + 3 + 18 * enabled, y + 3, 14, 14, 7, exec_anomalous_oculus_theme_field())
end fn

fn exec_anomalous_oculus_drawer_settings_paint()
    let dim = exec_anomalous_oculus_theme_dim()
    let ink = exec_anomalous_oculus_theme_ink()
    let rule = exec_anomalous_oculus_theme_rule()
    let accent = exec_anomalous_oculus_theme_accent()
    choices = 7
    chosen = drawer_edge_start + choice
    if choice == 6 then chosen = drawer_toggle end if
    exec_anomalous_oculus_text_tracked(224, 145, 10, dim, "SCREEN EDGE", 105)
    exec_anomalous_oculus_drawer_edge_option(drawer_left, "Left")
    exec_anomalous_oculus_drawer_edge_option(drawer_right, "Right")
    exec_anomalous_oculus_drawer_edge_option(drawer_top, "Top")
    exec_anomalous_oculus_drawer_edge_option(drawer_bottom, "Bottom")
    exec_anomalous_oculus_input_hit_region(drawer_map_x, drawer_map_y, drawer_map_width, drawer_map_height, drawer_map)
    exec_anomalous_oculus_drawer_preview(drawer_map_x, drawer_map_y)
    let anchor = exec_anomalous_oculus_drawer_anchor()
    exec_anomalous_oculus_text_tracked(532, 277, 10, dim, "POSITION", 100)
    exec_anomalous_oculus_text_number(719, 274, 14, ink, anchor / 10)
    let mut point: i64 = 728
    if anchor >= 100 then point = point + 8 end if
    if anchor == 1000 then point = point + 8 end if
    exec_anomalous_oculus_text_letter(point, 274, 14, ink, 46)
    exec_anomalous_oculus_text_letter(point + 4, 274, 14, ink, 48 + anchor % 10)
    exec_anomalous_oculus_text_letter(point + 15, 274, 14, ink, 37)
    exec_anomalous_oculus_input_hit_region(520, 298, 274, 36, drawer_position)
    let knob = 532 + anchor / 4
    exec_anomalous_oculus_draw_box(532, 315, 251, 2, rule)
    if knob > 532 then exec_anomalous_oculus_draw_box(532, 315, knob - 532, 2, accent) end if
    let mut mark: i64 = 0
    while mark <= 4 do
        exec_anomalous_oculus_draw_box(532 + 250 * mark / 4, 312, 1, 8, dim)
        mark = mark + 1
    end while
    if choice == 4 then exec_anomalous_oculus_draw_rounded(knob - 10, 306, 20, 20, 10, ink) end if
    exec_anomalous_oculus_draw_rounded(knob - 7, 309, 14, 14, 7, accent)
    if exec_anomalous_oculus_drawer_edge() < drawer_top then
        exec_anomalous_oculus_text_label(532, 341, 11, dim, "Top")
        exec_anomalous_oculus_text_label(744, 341, 11, dim, "Bottom")
    else
        exec_anomalous_oculus_text_label(532, 341, 11, dim, "Left")
        exec_anomalous_oculus_text_label(754, 341, 11, dim, "Right")
    end if
    exec_anomalous_oculus_input_hit_region(520, 388, 274, 52, drawer_slide)
    if choice == 5 then exec_anomalous_oculus_draw_border(520, 388, 274, 52, dim) end if
    exec_anomalous_oculus_text_label(532, 409, 13, ink, "Slide animation")
    exec_anomalous_oculus_draw_toggle(744, 404, exec_anomalous_oculus_drawer_motion())
    let mut state = "Opens from the right"
    if exec_anomalous_oculus_drawer_folded() == 1 then state = "Opens in the UNIBAR"
    else if exec_anomalous_oculus_drawer_edge() == drawer_bottom then state = "Opens from the bottom"
    else if exec_anomalous_oculus_drawer_edge() == drawer_left then state = "Opens from the left" end if
    exec_anomalous_oculus_text_centred(352, 478, 12, ink, state)
    exec_anomalous_oculus_input_hit_region(224, 536, 576, 50, drawer_toggle)
    exec_anomalous_oculus_draw_box(224, 536, 576, 50, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 10))
    if choice == 6 then exec_anomalous_oculus_draw_box(224, 536, 2, 50, accent) end if
    exec_anomalous_oculus_system_glyph(247, 561, drawer_toggle, accent)
    exec_anomalous_oculus_text_label(270, 556, 13, ink, "Open drawer")
    exec_anomalous_oculus_shortcut_keycap(drawer_toggle, 782, 557)
    exec_anomalous_oculus_text_label(224, 609, 11, dim, "Drag on the preview to place the drawer. Upper positions fold into the UNIBAR.")
end fn


# In Settings the scope already names the group. Use that space for
# the current value, sharing the same sources as the preference pages.
fn exec_anomalous_oculus_palette_status(action: i64) -> text
    if action == action_theme then
        if exec_anomalous_oculus_theme_light() == 1 then return "LIGHT" end if
        return "DARK"
    end if
    if action == action_category_display then return "1024 x 768" end if
    if action == action_category_shortcuts then return "13 KEYS" end if
    if action == card_motion then
        if exec_anomalous_oculus_card_motion_enabled() == 1 then return "ON" end if
        return "OFF"
    end if
    if action == canvas_motion then
        if exec_anomalous_oculus_canvas_motion_enabled() == 1 then return "ON" end if
        return "OFF"
    end if
    if action == drawer_settings then
        if exec_anomalous_oculus_drawer_folded() == 1 then return "UNIBAR" end if
        if exec_anomalous_oculus_drawer_edge() == drawer_right then return "RIGHT" end if
        if exec_anomalous_oculus_drawer_edge() == drawer_left then return "LEFT" end if
        return "BOTTOM"
    end if
    if action == canvas_source then return "ACTIVE" end if
    return ""
end fn

fn exec_anomalous_oculus_shortcut_button(x: i64, y: i64, width: i64, action: i64, label: text)
    exec_anomalous_oculus_input_hit_region(x, y, width, 26, action)
    let mut tone = exec_anomalous_oculus_theme_dim()
    if action == shortcut_confirm then tone = exec_anomalous_oculus_theme_accent() end if
    if hovered == action then
        tone = exec_anomalous_oculus_theme_accent()
        exec_anomalous_oculus_draw_box(x, y, width, 26, exec_anomalous_oculus_theme_tint(tone, 14))
    end if
    exec_anomalous_oculus_draw_border(x, y, width, 26, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_text_centred(x + width / 2, y + 9, 11, tone, label)
end fn

# Small source swatches use ordinary strokes. Even while previewing
# Ember tide we only ever issue a single full-screen shader command.
fn exec_anomalous_oculus_canvas_swatch(action: i64, y: i64)
    let accent = exec_anomalous_oculus_theme_accent()
    let dim = exec_anomalous_oculus_theme_dim()
    let mut border = exec_anomalous_oculus_theme_rule()
    if action == canvas_source then
        border = accent
        exec_anomalous_oculus_text_tracked(675, y + 11, 9, dim, "ACTIVE", 81)
    end if
    exec_anomalous_oculus_draw_box(748, y, 52, 30, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_border(748, y, 52, 30, border)
    if action == action_source_field then
        exec_anomalous_oculus_draw_stroke(755, y + 20, 769, y + 8, dim)
        exec_anomalous_oculus_draw_stroke(769, y + 8, 782, y + 21, dim)
        exec_anomalous_oculus_draw_stroke(782, y + 21, 792, y + 12, dim)
        exec_anomalous_oculus_draw_stroke(769, y + 8, 792, y + 12, dim)
        exec_anomalous_oculus_draw_box(754, y + 19, 3, 3, dim)
        exec_anomalous_oculus_draw_box(768, y + 7, 3, 3, accent)
        exec_anomalous_oculus_draw_box(781, y + 20, 3, 3, dim)
        exec_anomalous_oculus_draw_box(791, y + 11, 3, 3, accent)
    else if action == canvas_ember_tide then
        let mut band: i64 = 0
        while band < 3 do
            let mut tone = accent
            if band == 2 then tone = dim end if
            let top = y + 13 + band * 4
            exec_anomalous_oculus_draw_stroke(753, top, 761, top - 2, tone)
            exec_anomalous_oculus_draw_stroke(761, top - 2, 773, top + 1, tone)
            exec_anomalous_oculus_draw_stroke(773, top + 1, 783, top - 5, tone)
            exec_anomalous_oculus_draw_stroke(783, top - 5, 794, top - 6, tone)
            band = band + 1
        end while
    end if
end fn

# A row is both a keyboard choice and a pointer target. The filter counts
# every match, but replay needs only the eight rows on the current page.
fn exec_anomalous_oculus_inlay_row(action: i64)
    let index = choices
    choices = choices + 1
    if index == choice then chosen = action end if
    if surface == action_commands then
        let page = choice / palette_rows * palette_rows
        if index < page then return end if
        if index >= page + palette_rows then return end if
        let y = 175 + (index - page) * 47
        let height: i64 = 47
        exec_anomalous_oculus_input_hit_region(253, y, 518, height, action)
        if hovered == action then
            exec_anomalous_oculus_draw_box(
                253, y, 518, height,
                exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 9))
        end if
        if index == choice then
            exec_anomalous_oculus_draw_box(
                253, y, 518, height,
                exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 16))
        end if
        let mut command = action
        if palette_scope == palette_keys then command = exec_anomalous_oculus_shortcut_action(action - bind_start) end if
        exec_anomalous_oculus_text_label(269, y + 10, 13, exec_anomalous_oculus_theme_ink(), exec_anomalous_oculus_command_title(command))
        let mut group = exec_anomalous_oculus_command_category(command)
        if palette_scope == palette_settings then group = exec_anomalous_oculus_palette_status(command) end if
        exec_anomalous_oculus_shortcut_keycap(command, 652, y + 12)
        exec_anomalous_oculus_text_tracked(
            755 - exec_anomalous_oculus_text_measure(group, 9, 81), y + 13, 9,
            exec_anomalous_oculus_theme_dim(), group, 81)
        exec_anomalous_oculus_text_label(269, y + 28, 11, exec_anomalous_oculus_theme_dim(), exec_anomalous_oculus_command_detail(command))
        return
    end if
    let mut y = 179 + index * 60
    let mut tall: i64 = 55
    let mut target = action
    if surface == action_category_shortcuts then
        y = 173 + index * 33
        tall = 33
        if action >= bind_start then target = exec_anomalous_oculus_shortcut_action(action - bind_start) end if
    end if
    if surface == action_category_display then y = 537 end if
    if exec_anomalous_oculus_canvas_source_index(action) != 0 then
        y = 239 + (index - 1) * 42
        tall = 38
    else if action == canvas_motion then
        y = 365
        tall = 50
    else if action == card_motion then y = 419
    else if action == canvas_tune then y = 481 end if
    exec_anomalous_oculus_input_hit_region(213, y, 598, tall, action)
    if hovered == action then
        exec_anomalous_oculus_draw_box(
            213, y, 598, tall,
            exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 8))
    end if
    if index == choice then
        exec_anomalous_oculus_draw_box(
            213, y, 598, tall,
            exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 14))
        exec_anomalous_oculus_draw_box(213, y, 1, tall, exec_anomalous_oculus_theme_accent())
    end if
    let mut tone = exec_anomalous_oculus_theme_ink()
    if editing != 0 then
        if index == choice then tone = exec_anomalous_oculus_theme_accent() end if
    end if
    if exec_anomalous_oculus_canvas_source_index(action) != 0 then
        exec_anomalous_oculus_text_label(224, y + 14, 13, tone, exec_anomalous_oculus_command_title(action))
        exec_anomalous_oculus_text_label(386, y + 15, 11, exec_anomalous_oculus_theme_dim(), exec_anomalous_oculus_command_detail(action))
        exec_anomalous_oculus_canvas_swatch(action, y + 4)
        return
    end if
    if action == canvas_tune then
        let hue = exec_anomalous_oculus_tide_colour(tide_palette)
        exec_anomalous_oculus_draw_rounded(699, y + 18, 15, 15, 7, hue)
        exec_anomalous_oculus_text_label(723, y + 21, 12, tone, exec_anomalous_oculus_tide_name(tide_palette))
        exec_anomalous_oculus_draw_stroke(790, y + 21, 795, y + 26, tone)
        exec_anomalous_oculus_draw_stroke(795, y + 26, 790, y + 31, tone)
    end if
    let mut top = y + 11
    if tall == 33 then top = y + 12 end if
    exec_anomalous_oculus_text_label(224, top, 13, tone, exec_anomalous_oculus_command_title(target))
    if tall > 42 then
        exec_anomalous_oculus_text_label(
            224, y + 33, 11, exec_anomalous_oculus_theme_dim(),
            exec_anomalous_oculus_command_detail(target))
    end if
    if surface == action_category_shortcuts then
        if index < binding_count then
            if exec_anomalous_oculus_shortcut_changed(index) != 0 then
                # Preview the original chord on the reset control.
                let restore = shortcut_restore_start + index
                let mods = exec_anomalous_oculus_shortcut_default_mods(target)
                let mut left: i64 = 527
                if mods != 0 then left = 488 end if
                exec_anomalous_oculus_input_hit_region(left, y + 3, 582 - left, 26, restore)
                let mut ink = exec_anomalous_oculus_theme_dim()
                if hovered == restore then
                    ink = exec_anomalous_oculus_theme_accent()
                    exec_anomalous_oculus_draw_box(left, y + 3, 582 - left, 26, exec_anomalous_oculus_theme_tint(ink, 14))
                end if
                exec_anomalous_oculus_shortcut_undo_glyph(left + 13, y + 16, ink)
                exec_anomalous_oculus_shortcut_chord(exec_anomalous_oculus_shortcut_default_key(target), mods, 575, top + 1)
            end if
            if editing == index + 1 then
                exec_anomalous_oculus_shortcut_button(592, y + 3, 61, shortcut_clear, "Clear")
                exec_anomalous_oculus_text_label(729, top + 1, 11, exec_anomalous_oculus_theme_accent(), "Listening...")
                return
            end if
        end if
    end if
    if target == card_motion then
        exec_anomalous_oculus_text_centred(730, y + 23, 11, tone, exec_anomalous_oculus_palette_status(target))
        exec_anomalous_oculus_draw_toggle(760, y + 17, exec_anomalous_oculus_card_motion_enabled())
        return
    end if
    exec_anomalous_oculus_shortcut_keycap(target, 798, top + 1)
end fn

fn exec_anomalous_oculus_palette_find_glyph(x: i64, y: i64, tone: i64)
    exec_anomalous_oculus_draw_rounded(x, y, 10, 10, 5, tone)
    exec_anomalous_oculus_draw_rounded(x + 1, y + 1, 8, 8, 4, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_stroke(x + 8, y + 8, x + 13, y + 13, tone)
end fn

fn exec_anomalous_oculus_settings_find()
    if editing != 0 then return end if
    if confirming != 0 then return end if
    let mut mode = palette_settings
    let mut label = "Find a setting"
    if surface == action_category_shortcuts then
        mode = palette_keys
        label = "Find a shortcut"
    end if
    exec_anomalous_oculus_input_hit_region(592, 78, 174, 36, mode)
    let mut tone = exec_anomalous_oculus_theme_dim()
    if hovered == mode then tone = exec_anomalous_oculus_theme_accent() end if
    exec_anomalous_oculus_palette_find_glyph(601, 89, tone)
    exec_anomalous_oculus_text_label(625, 90, 12, exec_anomalous_oculus_theme_ink(), label)
    exec_anomalous_oculus_draw_box(592, 113, 174, 1, tone)
    exec_anomalous_oculus_shortcut_keycap(explore_unibar, 758, 91)
end fn

fn exec_anomalous_oculus_palette_tab(action: i64, x: i64, wide: i64, label: text)
    exec_anomalous_oculus_input_hit_region(x, 126, wide, 43, action)
    let mut tone = exec_anomalous_oculus_theme_dim()
    if hovered == action then tone = exec_anomalous_oculus_theme_ink() end if
    if palette_scope == action then
        tone = exec_anomalous_oculus_theme_ink()
        exec_anomalous_oculus_draw_box(x + 5, 169, wide - 10, 2, exec_anomalous_oculus_theme_accent())
    end if
    exec_anomalous_oculus_text_centred(x + wide / 2, 144, 11, tone, label)
end fn

fn exec_anomalous_oculus_palette_arrow(action: i64, x: i64, y: i64, direction: i64)
    exec_anomalous_oculus_input_hit_region(x - 15, y + 1, 30, 26, action)
    let mut tone = exec_anomalous_oculus_theme_ink()
    if hovered == action then tone = exec_anomalous_oculus_theme_accent() end if
    exec_anomalous_oculus_draw_stroke(x - 2 * direction, y + 9, x + 2 * direction, y + 13, tone)
    exec_anomalous_oculus_draw_stroke(x - 2 * direction, y + 17, x + 2 * direction, y + 13, tone)
end fn

# Each bit denotes an action ID (1..39 or 47..49) or binding slot (50..62).
# Score once per paint. Replay each rank in catalogue order.
fn exec_anomalous_oculus_palette_emit(mask: i64)
    let mut bits = mask
    let mut id: i64 = 0
    while bits > 0 do
        if (bits & 1) != 0 then exec_anomalous_oculus_inlay_row(id) end if
        bits = bits >> 1
        id = id + 1
    end while
end fn

fn exec_anomalous_oculus_palette_query_paint(x: i64, y: i64)
    exec_anomalous_oculus_query_tail(x, y, 364)
end fn

fn exec_anomalous_oculus_query_tail(x: i64, y: i64, width: i64)
    let mut i = exec_anomalous_oculus_palette_query_size()
    let mut used: i64 = 0
    while i > 0 do
        let mut symbol = exec_anomalous_oculus_palette_query_char(i - 1)
        if symbol >= 65 then
            if symbol <= 90 then symbol = symbol + 32 end if
        end if
        used = used + exec_anomalous_oculus_text_advance(symbol, 13)
        if used > (width - 3) * 64 then break end if
        i = i - 1
    end while
    let mut pen: i64 = 32
    while i < exec_anomalous_oculus_palette_query_size() do
        let mut key = exec_anomalous_oculus_palette_query_char(i)
        if key >= 65 then
            if key <= 90 then key = key + 32 end if
        end if
        exec_anomalous_oculus_text_letter(x + pen / 64, y, 13, exec_anomalous_oculus_theme_ink(), key)
        pen = pen + exec_anomalous_oculus_text_advance(key, 13)
        i = i + 1
    end while
    if exec_anomalous_oculus_palette_query_size() > 0 then
        exec_anomalous_oculus_draw_box(x + 1 + pen / 64, y - 3, 1, 16, exec_anomalous_oculus_theme_accent())
    end if
end fn

fn exec_anomalous_oculus_palette_paint()
    let mut count: i64 = 0
    let mut exact: i64 = 0
    let mut prefix: i64 = 0
    let mut other: i64 = 0
    let mut action: i64 = 1
    let mut stop = bind_start
    if palette_scope == palette_keys then
        action = bind_start
        stop = bind_start + binding_count
    end if
    let one: i64 = 1
    while action < stop do
        let rank = exec_anomalous_oculus_palette_rank(action)
        if rank != 0 then count = count + 1 end if
        let bit = one << action
        if rank == 1 then exact = exact + bit
        else if rank == 2 then prefix = prefix + bit
        else if rank == 3 then other = other + bit end if
        action = action + 1
    end while
    # Command 63 follows the shortcut range. Emit it last within its rank
    # without using the sign bit of a catalogue mask.
    let tune_rank = exec_anomalous_oculus_palette_rank(canvas_tune)
    if tune_rank != 0 then count = count + 1 end if
    let hub_rank = exec_anomalous_oculus_palette_rank(permission_hub)
    let tutor_rank = exec_anomalous_oculus_palette_rank(tutor_library)
    if hub_rank != 0 then count = count + 1 end if
    if tutor_rank != 0 then count = count + 1 end if
    let mut rows = count - choice / palette_rows * palette_rows
    if rows > palette_rows then rows = palette_rows end if
    if rows <= 0 then rows = 2 end if
    let footer = 181 + rows * 47
    let height = footer + 29 - 123
    exec_anomalous_oculus_input_hit_region(250, 123, 524, height, 0)
    exec_anomalous_oculus_draw_layer(250, 123, 524, height, 255)
    exec_anomalous_oculus_draw_box(252, 125, 520, height - 2, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_border(
        252, 125, 520, height - 2, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 40))
    exec_anomalous_oculus_draw_border(250, 123, 524, 51, exec_anomalous_oculus_theme_accent())
    exec_anomalous_oculus_draw_box(
        253, 170, 518, 1, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 30))
    if exec_anomalous_oculus_palette_query_size() == 0 then
        let mut hint = "Find a command"
        if palette_scope == palette_settings then hint = "Find a setting" end if
        if palette_scope == palette_keys then hint = "Find a shortcut or type 'key d'" end if
        exec_anomalous_oculus_palette_find_glyph(269, 142, exec_anomalous_oculus_theme_dim())
        exec_anomalous_oculus_text_label(294, 143, 13, exec_anomalous_oculus_theme_dim(), hint)
    end if
    exec_anomalous_oculus_palette_query_paint(269, 143)
    exec_anomalous_oculus_palette_tab(palette_all, 578, 42, "All")
    exec_anomalous_oculus_palette_tab(palette_settings, 620, 79, "Settings")
    exec_anomalous_oculus_palette_tab(palette_keys, 699, 60, "Keys")
    exec_anomalous_oculus_palette_emit(exact)
    if tune_rank == 1 then exec_anomalous_oculus_inlay_row(canvas_tune) end if
    if hub_rank == 1 then exec_anomalous_oculus_inlay_row(permission_hub) end if
    if tutor_rank == 1 then exec_anomalous_oculus_inlay_row(tutor_library) end if
    exec_anomalous_oculus_palette_emit(prefix)
    if tune_rank == 2 then exec_anomalous_oculus_inlay_row(canvas_tune) end if
    if hub_rank == 2 then exec_anomalous_oculus_inlay_row(permission_hub) end if
    if tutor_rank == 2 then exec_anomalous_oculus_inlay_row(tutor_library) end if
    exec_anomalous_oculus_palette_emit(other)
    if tune_rank == 3 then exec_anomalous_oculus_inlay_row(canvas_tune) end if
    if hub_rank == 3 then exec_anomalous_oculus_inlay_row(permission_hub) end if
    if tutor_rank == 3 then exec_anomalous_oculus_inlay_row(tutor_library) end if
    if choices == 0 then
        exec_anomalous_oculus_text_centred(512, 202, 15, exec_anomalous_oculus_theme_ink(), "No matches")
        exec_anomalous_oculus_text_centred(512, 230, 12, exec_anomalous_oculus_theme_dim(), "Change the search or press / to switch scope.")
    end if
    exec_anomalous_oculus_draw_box(253, footer, 518, 1, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_line_tone(), 23))
    let mut hint = "Enter to run"
    if palette_scope == palette_keys then hint = "Enter to remap" end if
    if choices == 0 then hint = "" end if
    exec_anomalous_oculus_text_label(269, footer + 9, 11, exec_anomalous_oculus_theme_ink(), hint)
    exec_anomalous_oculus_text_label(382, footer + 9, 11, exec_anomalous_oculus_theme_dim(), "/   Switch scope        Esc   Back")
    if choices > 0 then
        if choice >= palette_rows then exec_anomalous_oculus_palette_arrow(palette_previous, 661, footer, -1) end if
        exec_anomalous_oculus_text_number(689, footer + 9, 11, exec_anomalous_oculus_theme_ink(), choice + 1)
        exec_anomalous_oculus_text_label(706, footer + 9, 11, exec_anomalous_oculus_theme_dim(), "/")
        exec_anomalous_oculus_text_number(717, footer + 9, 11, exec_anomalous_oculus_theme_dim(), choices)
        if (choice / palette_rows + 1) * palette_rows < choices then
            exec_anomalous_oculus_palette_arrow(palette_next, 749, footer, 1)
        end if
    end if
end fn

fn exec_anomalous_oculus_inlay_inspect()
    exec_anomalous_oculus_text_tracked(224, 155, 10, exec_anomalous_oculus_theme_dim(), "ACTIVE DESK", 105)
    exec_anomalous_oculus_text_label(
        224, 181, 22, exec_anomalous_oculus_theme_ink(),
        exec_anomalous_oculus_command_title(workspace_tab + desk))
    exec_anomalous_oculus_text_tracked(224, 248, 10, exec_anomalous_oculus_theme_dim(), "SHAPES", 105)
    exec_anomalous_oculus_text_label(
        224, 279, 15, exec_anomalous_oculus_theme_ink(),
        exec_anomalous_oculus_command_title(first_atom + left_kind))
    exec_anomalous_oculus_text_label(
        224, 312, 15, exec_anomalous_oculus_theme_ink(),
        exec_anomalous_oculus_command_title(first_atom + right_kind))
    exec_anomalous_oculus_draw_box(213, 277 + selected * 33, 2, 15, exec_anomalous_oculus_theme_accent())
    exec_anomalous_oculus_text_tracked(224, 389, 10, exec_anomalous_oculus_theme_dim(), "INPUT EVENTS", 105)
    exec_anomalous_oculus_text_number(224, 418, 26, exec_anomalous_oculus_theme_ink(), events)
    exec_anomalous_oculus_text_tracked(498, 389, 10, exec_anomalous_oculus_theme_dim(), "POINTER   X / Y", 105)
    exec_anomalous_oculus_text_number(498, 418, 26, exec_anomalous_oculus_theme_ink(), px)
    exec_anomalous_oculus_text_number(592, 418, 26, exec_anomalous_oculus_theme_ink(), py)
    exec_anomalous_oculus_text_tracked(224, 501, 10, exec_anomalous_oculus_theme_dim(), "LAST KEY MAKE CODE", 105)
    exec_anomalous_oculus_text_number(224, 530, 26, exec_anomalous_oculus_theme_ink(), last_code & 127)
end fn

fn exec_anomalous_oculus_display_preferred(x: i64, y: i64)
    let ink = exec_anomalous_oculus_theme_ink()
    let dim = exec_anomalous_oculus_theme_dim()
    if preferred_timing == 0 then
        exec_anomalous_oculus_text_label(x, y, 14, dim, "Unavailable")
        return
    end if
    let rate = (preferred_timing >> 24) + 5
    exec_anomalous_oculus_text_number(x, y, 14, ink, preferred_timing & 4095)
    exec_anomalous_oculus_text_label(x + 40, y, 14, dim, "x")
    exec_anomalous_oculus_text_number(x + 55, y, 14, ink, (preferred_timing >> 12) & 4095)
    exec_anomalous_oculus_text_label(x + 99, y, 14, dim, "/")
    exec_anomalous_oculus_text_number(x + 116, y, 14, ink, rate / 1000)
    let mut pen = x + 124
    if rate >= 10000 then pen = pen + 8 end if
    if rate >= 100000 then pen = pen + 8 end if
    if rate >= 1000000 then pen = pen + 8 end if
    exec_anomalous_oculus_text_label(pen, y, 14, ink, ".")
    exec_anomalous_oculus_text_number(pen + 4, y, 14, ink, rate / 100 % 10)
    exec_anomalous_oculus_text_number(pen + 12, y, 14, ink, rate / 10 % 10)
    exec_anomalous_oculus_text_label(pen + 25, y, 14, dim, "Hz")
end fn

# Fit the desk to the monitor at 3/16 scale. Use only its bounds and focus,
# so the preview never reads back a surface or registers another hit region.
fn exec_anomalous_oculus_display_card(index: i64)
    let box = exec_anomalous_oculus_desk_card_layer(index)
    if box == 0 then return end if
    let x = 230 + exec_anomalous_oculus_card_x(box) * 3 / 16
    let y = 189 + exec_anomalous_oculus_card_y(box) * 3 / 16
    let w = exec_anomalous_oculus_card_width(box) * 3 / 16
    let h = exec_anomalous_oculus_card_height(box) * 3 / 16
    let mut tone = exec_anomalous_oculus_theme_dim()
    let mut fill = exec_anomalous_oculus_theme_tint(tone, 9)
    if index == selected then
        tone = exec_anomalous_oculus_theme_accent()
        fill = exec_anomalous_oculus_theme_tint(tone, 13)
    end if
    exec_anomalous_oculus_draw_box(x, y, w, h, fill)
    exec_anomalous_oculus_draw_border(x, y, w, h, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_draw_corners(x, y, w, h, tone)
    exec_anomalous_oculus_draw_box(x + 6, y + 6, 3, 3, tone)
    exec_anomalous_oculus_draw_box(x + 12, y + 7, w / 4, 1, tone)
end fn

fn exec_anomalous_oculus_display_preview()
    let rule = exec_anomalous_oculus_theme_rule()
    let accent = exec_anomalous_oculus_theme_accent()
    exec_anomalous_oculus_draw_border(224, 185, 204, 153, rule)
    exec_anomalous_oculus_draw_corners(224, 185, 204, 153, accent)
    exec_anomalous_oculus_draw_box(230, 189, 192, 6, rule)
    exec_anomalous_oculus_draw_box(230, 189, 6, 6, accent)
    exec_anomalous_oculus_draw_box(309 + desk * 17, 194, 16, 1, accent)
    if wiring == 1 then
        let mut index: i64 = 0
        while index < 2 do
            let y = 189 + (245 + index * 162) * 3 / 16
            let mut tone = exec_anomalous_oculus_theme_dim()
            if index == selected then tone = accent end if
            exec_anomalous_oculus_draw_border(256, y, 43, 19, rule)
            exec_anomalous_oculus_draw_box(299, y + 9, 53, 1, tone)
            exec_anomalous_oculus_draw_border(352, y, 43, 19, tone)
            index = index + 1
        end while
    else
        exec_anomalous_oculus_display_card(1 - selected)
        exec_anomalous_oculus_display_card(selected)
    end if
    exec_anomalous_oculus_draw_box(326, 338, 1, 12, exec_anomalous_oculus_theme_line_tone())
    exec_anomalous_oculus_draw_box(305, 350, 43, 1, exec_anomalous_oculus_theme_line_tone())
end fn

fn exec_anomalous_oculus_display_stage(x: i64, title: text, name: text, detail: text)
    let dim = exec_anomalous_oculus_theme_dim()
    let width = exec_anomalous_oculus_text_measure(title, 10, 90)
    exec_anomalous_oculus_text_tracked(x - width / 2, 439, 10, dim, title, 90)
    exec_anomalous_oculus_text_centred(x, 461, 17, exec_anomalous_oculus_theme_ink(), name)
    exec_anomalous_oculus_text_centred(x, 488, 12, dim, detail)
end fn

fn exec_anomalous_oculus_display_link(x: i64, y: i64)
    let tone = exec_anomalous_oculus_theme_line_tone()
    exec_anomalous_oculus_draw_box(x + 25, y, 158, 1, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_draw_stroke(x + 178, y - 4, x + 182, y, tone)
    exec_anomalous_oculus_draw_stroke(x + 178, y + 4, x + 182, y, tone)
end fn

fn exec_anomalous_oculus_display_symbols(y: i64, retired: i64)
    let tone = exec_anomalous_oculus_theme_dim()
    let accent = exec_anomalous_oculus_theme_accent()
    exec_anomalous_oculus_draw_border(296, y - 8, 17, 17, tone)
    exec_anomalous_oculus_draw_box(301, y - 3, 7, 7, accent)
    let mut pin: i64 = 0
    while pin < 3 do
        let offset = pin * 4 - 4
        exec_anomalous_oculus_draw_box(304 + offset, y - 11, 1, 3, tone)
        exec_anomalous_oculus_draw_box(304 + offset, y + 9, 1, 3, tone)
        exec_anomalous_oculus_draw_box(293, y + offset, 3, 1, tone)
        exec_anomalous_oculus_draw_box(313, y + offset, 3, 1, tone)
        pin = pin + 1
    end while
    exec_anomalous_oculus_display_link(304, y)
    if retired == 1 then
        exec_anomalous_oculus_draw_box(502, y - 5, 19, 1, accent)
        exec_anomalous_oculus_draw_box(520, y - 5, 1, 11, accent)
        exec_anomalous_oculus_draw_box(504, y + 5, 17, 1, accent)
        exec_anomalous_oculus_draw_stroke(502, y - 5, 507, y - 10, accent)
        exec_anomalous_oculus_draw_stroke(502, y - 5, 507, y, accent)
    else
        exec_anomalous_oculus_draw_box(501, y - 4, 20, 1, tone)
        exec_anomalous_oculus_draw_stroke(517, y - 8, 521, y - 4, tone)
        exec_anomalous_oculus_draw_stroke(517, y, 521, y - 4, tone)
        exec_anomalous_oculus_draw_box(503, y + 4, 20, 1, accent)
        exec_anomalous_oculus_draw_stroke(507, y, 503, y + 4, accent)
        exec_anomalous_oculus_draw_stroke(507, y + 8, 503, y + 4, accent)
    end if
    exec_anomalous_oculus_display_link(512, y)
    exec_anomalous_oculus_draw_border(709, y - 9, 23, 16, tone)
    exec_anomalous_oculus_draw_box(720, y + 7, 1, 3, tone)
    exec_anomalous_oculus_draw_box(714, y + 10, 13, 1, tone)
    exec_anomalous_oculus_draw_box(712, y + 3, 17, 1, accent)
end fn

fn exec_anomalous_oculus_display_hosted(backend: i64) -> i64
    if backend == 1 then return 1 end if
    if backend == 2 then return 1 end if
    return 0
end fn

fn exec_anomalous_oculus_display_path(backend: i64, path: i64)
    let mut retired: i64 = 0
    let mut renderer = "Oculus"
    let mut engine = "CPU vectors"
    let mut transfer = "Unreported"
    let mut method = "Unknown path"
    let mut scanout = "Threshold"
    let mut output = "Framebuffer"
    if exec_anomalous_oculus_display_hosted(backend) == 1 then
        renderer = "Radeon"
        engine = "Vesper compute"
        if backend == 2 then
            renderer = "Mesa"
            engine = "CPU reference"
        end if
        transfer = "OpenGL"
        method = "Host surface"
        scanout = "Host display"
        output = "Host managed"
    else if backend == 0 then
        if path == 7 then
            retired = 1
            transfer = "CPU fallback"
            method = "Queue retired"
        else if path == 0 then
            transfer = "Direct"
            method = "CPU rows"
        end if
    else if backend == 3 then
        renderer = "Radeon"
        engine = "Vesper via QEMU"
        if path == 3 then
            transfer = "OpenGL"
            method = "RGB8 readback"
        else if path == 5 then
            transfer = "SDMA"
            method = "SDM1 / Host addresses"
        else if path == 6 then
            transfer = "SDMA"
            method = "SDM2 / Guest addresses"
        end if
    else if backend == 4 then
        renderer = "Mesa"
        engine = "Reference via QEMU"
        if path == 4 then
            transfer = "OpenGL"
            method = "RGB8 readback"
        end if
    end if

    exec_anomalous_oculus_display_symbols(418, retired)
    exec_anomalous_oculus_display_stage(304, "RENDERER", renderer, engine)
    exec_anomalous_oculus_display_stage(512, "TRANSFER", transfer, method)
    exec_anomalous_oculus_display_stage(720, "SCANOUT", scanout, output)
end fn

fn exec_anomalous_oculus_inlay_display()
    let dim = exec_anomalous_oculus_theme_dim()
    let ink = exec_anomalous_oculus_theme_ink()
    exec_anomalous_oculus_text_tracked(224, 155, 10, dim, "CURRENT OUTPUT", 105)
    exec_anomalous_oculus_display_preview()
    exec_anomalous_oculus_text_label(480, 153, 22, ink, "1024 x 768")
    exec_anomalous_oculus_text_label(622, 161, 12, dim, "Fixed   /   4:3   /   RGB8")

    # Provider and live transfer come from the workspace. PCI and EDID
    # describe the guest output even when the renderer runs on the host.
    let backend = exec_anomalous_vessel_workspace_display_word(12)
    let mut heading = "PCI ADAPTER"
    let mut device = exec_anomalous_vesper_radeon_description(adapter)
    let mut note = "EDID describes the display preference. Output stays fixed."
    if exec_anomalous_oculus_display_hosted(backend) == 1 then
        heading = "RENDER DEVICE"
        device = "AMD Radeon"
        if backend == 2 then device = "Mesa software" end if
        note = "The host controls the monitor and display mode."
    end if
    exec_anomalous_oculus_text_tracked(480, 202, 10, dim, heading, 90)
    exec_anomalous_oculus_text_label(480, 227, 16, ink, device)
    exec_anomalous_oculus_text_tracked(480, 279, 10, dim, "EDID PREFERRED", 90)
    if exec_anomalous_oculus_display_hosted(backend) == 1 then exec_anomalous_oculus_text_label(480, 305, 14, dim, "Unavailable")
    else exec_anomalous_oculus_display_preferred(480, 305) end if
    exec_anomalous_oculus_draw_box(224, 367, 576, 1, exec_anomalous_oculus_theme_rule())
    exec_anomalous_oculus_display_path(backend, exec_anomalous_vessel_workspace_display_word(13))
    exec_anomalous_oculus_inlay_row(action_settings)
    exec_anomalous_oculus_text_label(224, 613, 11, dim, note)
end fn

# Paint order also defines keyboard traversal and pointer targets.
fn exec_anomalous_oculus_reactor_row(action: i64, x: i64, y: i64, w: i64, h: i64) -> i64
    exec_anomalous_oculus_input_hit_region(x, y, w, h, action)
    let index = choices
    choices = choices + 1
    let accent = exec_anomalous_oculus_theme_accent()
    if index == choice then
        chosen = action
        exec_anomalous_oculus_draw_box(x, y, w, h, exec_anomalous_oculus_theme_tint(accent, 12))
        exec_anomalous_oculus_draw_box(x, y, 2, h, accent)
    else if hovered == action then
        exec_anomalous_oculus_draw_box(x, y, w, h, exec_anomalous_oculus_theme_tint(exec_anomalous_oculus_theme_ink(), 6))
    end if
    if hovered == action then return accent end if
    return exec_anomalous_oculus_theme_ink()
end fn

fn exec_anomalous_oculus_reactor_caption(y: i64, title: text)
    exec_anomalous_oculus_text_tracked(676, y, 10, exec_anomalous_oculus_theme_dim(), title, 100)
end fn

fn exec_anomalous_oculus_reactor_plus(x: i64, y: i64, tone: i64)
    exec_anomalous_oculus_draw_box(x - 5, y, 11, 1, tone)
    exec_anomalous_oculus_draw_box(x, y - 5, 1, 11, tone)
end fn

fn exec_anomalous_oculus_reactor_layout(x: i64, y: i64, mode: i64, tone: i64)
    if mode == 0 then
        exec_anomalous_oculus_draw_border(x, y + 2, 11, 13, tone)
        exec_anomalous_oculus_draw_border(x + 14, y, 11, 13, tone)
    else
        exec_anomalous_oculus_draw_border(x, y, 25, 16, tone)
        if mode == 1 then exec_anomalous_oculus_draw_box(x + 12, y, 1, 16, tone)
        else if mode == 2 then exec_anomalous_oculus_draw_box(x, y + 7, 25, 1, tone)
        else exec_anomalous_oculus_draw_box(x + 4, y + 4, 17, 8, tone) end if
    end if
end fn

fn exec_anomalous_oculus_reactor_split(app: i64) -> text
    if app == 0 then return "Split across" end if
    return "Split down"
end fn

fn exec_anomalous_oculus_reactor_arrow(x: i64, y: i64, branch: i64, ink: i64)
    if reactor_expanded == branch then
        exec_anomalous_oculus_draw_stroke(x - 4, y - 2, x, y + 2, ink)
        exec_anomalous_oculus_draw_stroke(x, y + 2, x + 4, y - 2, ink)
    else
        exec_anomalous_oculus_draw_stroke(x - 2, y - 4, x + 2, y, ink)
        exec_anomalous_oculus_draw_stroke(x + 2, y, x - 2, y + 4, ink)
    end if
end fn

fn exec_anomalous_oculus_reactor_name_paint(slot: i64, x: i64, y: i64, tone: i64)
    let mut size: i64 = 13
    if exec_anomalous_oculus_reactor_char(slot, 18) != 0 then size = 11 end if
    let width = exec_anomalous_oculus_workbench_name(slot, x, y, size, tone)
end fn

fn exec_anomalous_oculus_reactor_child(action: i64, y: i64, title: text, mode: i64)
    let tone = exec_anomalous_oculus_reactor_row(action, 695, y, 309, 33)
    if mode >= 0 then exec_anomalous_oculus_reactor_layout(708, y + 8, mode, tone)
    else if mode == -1 then exec_anomalous_oculus_reactor_plus(720, y + 16, tone)
    else
        let mut symbol = action_shapes
        if action == first_atom + 1 then symbol = action_activity end if
        if action == last_atom then symbol = action_category_shortcuts end if
        if action == first_atom + 2 then
            exec_anomalous_oculus_draw_stroke(715, y + 9, 725, y + 17, tone)
            exec_anomalous_oculus_draw_stroke(715, y + 9, 717, y + 21, tone)
            exec_anomalous_oculus_draw_stroke(717, y + 21, 725, y + 17, tone)
            exec_anomalous_oculus_draw_stroke(721, y + 19, 724, y + 24, tone)
        else exec_anomalous_oculus_system_glyph(720, y + 16, symbol, tone) end if
        exec_anomalous_oculus_reactor_plus(977, y + 16, exec_anomalous_oculus_theme_dim())
    end if
    exec_anomalous_oculus_text_label(747, y + 10, 13, tone, title)
    if mode == 0 then exec_anomalous_oculus_shortcut_undo_glyph(977, y + 16, tone) end if
end fn

fn exec_anomalous_oculus_reactor_section(app: i64, y: i64) -> i64
    let base = reactor_base + reactor_stride * app
    let tone = exec_anomalous_oculus_reactor_row(base, 656, y, 348, 44)
    let dim = exec_anomalous_oculus_theme_dim()
    let line = exec_anomalous_oculus_theme_rule()
    let accent = exec_anomalous_oculus_theme_accent()
    exec_anomalous_oculus_reactor_arrow(677, y + 22, app, tone)
    if app == 0 then exec_anomalous_oculus_system_glyph(707, y + 22, desk_list, accent)
    else exec_anomalous_oculus_system_glyph(707, y + 22, action_category_shortcuts, accent) end if
    exec_anomalous_oculus_text_label(731, y + 13, 15, tone, exec_anomalous_oculus_command_title(workspace_tab + app))
    let mut i: i64 = 0
    while i < 3 do
        exec_anomalous_oculus_draw_box(974, y + 16 + i * 5, 2, 2, dim)
        exec_anomalous_oculus_draw_box(979, y + 16 + i * 5, 2, 2, dim)
        i = i + 1
    end while
    if reactor_expanded != app then return y + 46 end if
    exec_anomalous_oculus_reactor_child(base + reactor_default, y + 48, "Default view", 0)
    exec_anomalous_oculus_text_tracked(707, y + 92, 10, dim, "SHIPPED VIEWS", 100)
    exec_anomalous_oculus_reactor_child(base + reactor_split, y + 108, exec_anomalous_oculus_reactor_split(app), app + 1)
    exec_anomalous_oculus_text_tracked(707, y + 153, 10, dim, "CUSTOM VIEWS", 100)
    let project = 4 + app
    let mut project_action = workbench_open + project
    if exec_anomalous_oculus_reactor_view(project) == 0 then project_action = workbench_edit + project end if
    exec_anomalous_oculus_input_hit_region(812, y + 143, 192, 26, project_action)
    let mut project_ink = dim
    if hovered == project_action then project_ink = accent end if
    exec_anomalous_oculus_workbench_symbol(826, y + 157, project_ink)
    if exec_anomalous_oculus_reactor_view(project) == 0 then
        exec_anomalous_oculus_text_label(839, y + 152, 11, project_ink, "New workbench")
    else
        let width = exec_anomalous_oculus_workbench_name(project, 839, y + 152, 10, project_ink)
    end if
    let mut row = y + 169
    i = 0
    while i < 2 do
        let slot = app * 2 + i
        let saved = exec_anomalous_oculus_reactor_view(slot)
        if saved == 0 then
            exec_anomalous_oculus_reactor_child(base + reactor_save, row, "Save current view", -1)
            row = row + 34
            break
        end if
        let recall = exec_anomalous_oculus_reactor_row(base + reactor_recall + i, 695, row, 261, 33)
        exec_anomalous_oculus_reactor_layout(708, row + 8, (saved >> 44) & 3, recall)
        exec_anomalous_oculus_reactor_name_paint(slot, 747, row + 10, recall)
        exec_anomalous_oculus_input_hit_region(956, row, 48, 33, base + reactor_edit + i)
        let mut edit = dim
        if hovered == base + reactor_edit + i then edit = accent end if
        exec_anomalous_oculus_draw_stroke(972, row + 19, 980, row + 11, edit)
        exec_anomalous_oculus_draw_stroke(974, row + 21, 982, row + 13, edit)
        exec_anomalous_oculus_draw_box(972, row + 20, 2, 2, edit)
        row = row + 34
        i = i + 1
    end while
    exec_anomalous_oculus_text_tracked(707, row + 11, 10, dim, "ATOMS", 100)
    let first = first_atom + app * 2
    exec_anomalous_oculus_reactor_child(first, row + 27, exec_anomalous_oculus_command_title(first), -2)
    exec_anomalous_oculus_reactor_child(first + 1, row + 61, exec_anomalous_oculus_command_title(first + 1), -2)
    exec_anomalous_oculus_draw_box(677, y + 44, 1, row + 34 - y, line)
    exec_anomalous_oculus_draw_box(677, row + 77, 12, 1, line)
    exec_anomalous_oculus_draw_box(677, y + 64, 12, 1, line)
    exec_anomalous_oculus_draw_box(677, y + 124, 12, 1, line)
    exec_anomalous_oculus_draw_box(677, y + 185, 12, 1, line)
    exec_anomalous_oculus_draw_box(677, row + 43, 12, 1, line)
    exec_anomalous_oculus_draw_box(695, row + 100, 309, 1, line)
    return row + 107
end fn

# A desk leaf navigates to a live composition. Its miniature uses the
# arrangement held by that tab, even after another app replaced its cards.
fn exec_anomalous_oculus_reactor_desk(index: i64, y: i64)
    let action = workspace_tab + index
    let tone = exec_anomalous_oculus_reactor_row(action, 695, y, 309, 54)
    let mut snapshot = other_snapshot
    if desk == index then
        snapshot = exec_anomalous_oculus_desk_snapshot()
        exec_anomalous_oculus_draw_rounded(973, y + 23, 7, 7, 3, exec_anomalous_oculus_theme_accent())
    end if
    let mut arrangement = (snapshot >> 44) & 3
    if ((snapshot >> 46) & 1) == 1 then arrangement = 0 end if
    exec_anomalous_oculus_reactor_layout(708, y + 18, arrangement, tone)
    exec_anomalous_oculus_text_label(747, y + 8, 14, tone, exec_anomalous_oculus_command_title(action))
    let left = exec_anomalous_oculus_command_title(first_atom + ((snapshot >> 40) & 3))
    let right = exec_anomalous_oculus_command_title(first_atom + ((snapshot >> 42) & 3))
    let dim = exec_anomalous_oculus_theme_dim()
    exec_anomalous_oculus_text_label(747, y + 29, 11, dim, left)
    let x = 756 + exec_anomalous_oculus_text_measure(left, 11, 0)
    exec_anomalous_oculus_draw_box(x, y + 35, 2, 2, dim)
    exec_anomalous_oculus_text_label(x + 10, y + 29, 11, dim, right)
end fn

fn exec_anomalous_oculus_reactor_tree()
    let dim = exec_anomalous_oculus_theme_dim()
    let rule = exec_anomalous_oculus_theme_rule()
    exec_anomalous_oculus_reactor_caption(163, "APPLICATIONS")
    let next = exec_anomalous_oculus_reactor_section(0, 188)
    let bottom = exec_anomalous_oculus_reactor_section(1, next)
    exec_anomalous_oculus_draw_box(663, bottom + 12, 336, 1, rule)
    let y = bottom + 24
    let tone = exec_anomalous_oculus_reactor_row(reactor_desks, 656, y, 348, 36)
    exec_anomalous_oculus_reactor_arrow(677, y + 18, 2, tone)
    exec_anomalous_oculus_text_tracked(702, y + 12, 11, tone, "DESKS", 100)
    # Surface links stand on their own when Desks is folded.
    let mut divider = y + 46
    if reactor_expanded == 2 then
        exec_anomalous_oculus_draw_box(677, y + 36, 1, 85, rule)
        exec_anomalous_oculus_draw_box(677, y + 65, 12, 1, rule)
        exec_anomalous_oculus_draw_box(677, y + 120, 12, 1, rule)
        exec_anomalous_oculus_reactor_desk(0, y + 38)
        exec_anomalous_oculus_reactor_desk(1, y + 93)
        divider = y + 162
    else if reactor_expanded >= 0 then return end if
    exec_anomalous_oculus_draw_box(663, divider, 336, 1, rule)
    exec_anomalous_oculus_reactor_caption(divider + 22, "SURFACES")
    let mut i: i64 = 0
    while i < 3 do
        let mut action = wiring_layer
        let mut label = "Wiring"
        if i == 1 then
            action = action_activity
            label = "Activity"
        else if i == 2 then
            action = action_canvas
            label = "Canvas"
        end if
        let row = divider + 44 + i * 40
        let ink = exec_anomalous_oculus_reactor_row(action, 656, row, 348, 38)
        exec_anomalous_oculus_system_glyph(706, row + 19, action, ink)
        exec_anomalous_oculus_text_label(732, row + 12, 14, ink, label)
        i = i + 1
    end while
end fn

# Count once before painting so every matching branch remains reachable
# without clipping, including broad one-letter queries.
fn exec_anomalous_oculus_reactor_result(action: i64, app: text, title: text, section: text, slot: i64)
    if exec_anomalous_oculus_reactor_matches(app, title, section, slot) == 0 then return end if
    if reactor_pitch == 0 then
        choices = choices + 1
        return
    end if
    let y = 158 + choices * reactor_pitch
    let centre = y + reactor_pitch / 2
    let tone = exec_anomalous_oculus_reactor_row(action, 656, y, 348, reactor_pitch - 1)
    if slot < 0 then exec_anomalous_oculus_text_label(674, centre - 8, 14, tone, title)
    else exec_anomalous_oculus_reactor_name_paint(slot, 674, centre - 7, tone) end if
    exec_anomalous_oculus_text_label(882, centre - 6, 12, exec_anomalous_oculus_theme_dim(), app)
    if action == reactor_base then exec_anomalous_oculus_reactor_arrow(978, centre, -2, tone)
    else if action == reactor_base + reactor_stride then exec_anomalous_oculus_reactor_arrow(978, centre, -2, tone)
    else if action >= workbench_open then exec_anomalous_oculus_workbench_symbol(978, centre, tone)
    else if action >= reactor_base then
        let mut mode = 0
        if slot >= 0 then mode = (exec_anomalous_oculus_reactor_view(slot) >> 44) & 3
        else if (action - reactor_base) % reactor_stride == reactor_split then
            mode = exec_anomalous_oculus_reactor_branch(action) + 1
        end if
        exec_anomalous_oculus_reactor_layout(962, centre - 8, mode, tone)
    else if action == workspace_tab then exec_anomalous_oculus_system_glyph(978, centre, desk_list, tone)
    else if action == input_tab then exec_anomalous_oculus_system_glyph(978, centre, desk_list, tone)
    else if action >= first_atom then
        if action <= last_atom then exec_anomalous_oculus_reactor_plus(978, centre, tone)
        else exec_anomalous_oculus_system_glyph(978, centre, action, tone) end if
    else exec_anomalous_oculus_system_glyph(978, centre, action, tone) end if
end fn

fn exec_anomalous_oculus_reactor_results()
    let mut i: i64 = 0
    while i < 2 do
        let base = reactor_base + i * reactor_stride
        let app = exec_anomalous_oculus_command_title(workspace_tab + i)
        exec_anomalous_oculus_reactor_result(base, "Application", app, "apps packages", -1)
        exec_anomalous_oculus_reactor_result(base + reactor_default, app, "Default view", "reset free layout", -1)
        exec_anomalous_oculus_reactor_result(base + reactor_split, app, exec_anomalous_oculus_reactor_split(i), "shipped views layouts", -1)
        if exec_anomalous_oculus_reactor_view(4 + i) != 0 then
            exec_anomalous_oculus_reactor_result(workbench_open + 4 + i, app, "", "project workbench", 4 + i)
        end if
        let mut j: i64 = 0
        while j < 2 do
            let slot = i * 2 + j
            if exec_anomalous_oculus_reactor_view(slot) != 0 then
                exec_anomalous_oculus_reactor_result(base + reactor_recall + j, app, "", "my saved custom views layouts", slot)
            end if
            j = j + 1
        end while
        let tool = first_atom + i * 2
        exec_anomalous_oculus_reactor_result(tool, app, exec_anomalous_oculus_command_title(tool), "tools atoms", -1)
        exec_anomalous_oculus_reactor_result(tool + 1, app, exec_anomalous_oculus_command_title(tool + 1), "tools atoms", -1)
        i = i + 1
    end while
    exec_anomalous_oculus_reactor_result(workspace_tab, "Desk", "Workspace", "desks switch", -1)
    exec_anomalous_oculus_reactor_result(input_tab, "Desk", "Input", "desks switch", -1)
    exec_anomalous_oculus_reactor_result(wiring_layer, "Surface", "Wiring", "surfaces connections", -1)
    exec_anomalous_oculus_reactor_result(action_activity, "Surface", "Activity", "surfaces", -1)
    exec_anomalous_oculus_reactor_result(action_canvas, "Surface", "Canvas", "surfaces", -1)
end fn

fn exec_anomalous_oculus_reactor_form_paint()
    let ink = exec_anomalous_oculus_theme_ink()
    let dim = exec_anomalous_oculus_theme_dim()
    let accent = exec_anomalous_oculus_theme_accent()
    let mut submit = "Save view"
    let saved = exec_anomalous_oculus_reactor_view(reactor_naming)
    if saved != 0 then submit = "Replace view" end if
    let owner = exec_anomalous_oculus_workbench_owner(reactor_naming)
    if reactor_naming >= 4 then
        submit = "Save workbench"
        if saved != 0 then submit = "Update workbench" end if
    end if
    exec_anomalous_oculus_text_label(676, 135, 17, ink, submit)
    exec_anomalous_oculus_text_label(676, 170, 13, dim, exec_anomalous_oculus_command_title(workspace_tab + owner))
    if reactor_naming < 4 then
        if exec_anomalous_oculus_reactor_view(owner + 4) != 0 then
            exec_anomalous_oculus_workbench_symbol(788, 177, accent)
            exec_anomalous_oculus_reactor_name_paint(owner + 4, 804, 170, ink)
        end if
    end if
    if reactor_conflict == 3 then
        exec_anomalous_oculus_reactor_name_paint(reactor_naming, 676, 224, ink)
        exec_anomalous_oculus_text_label(676, 265, 12, dim, "Remove this saved layout? The desk stays.")
        exec_anomalous_oculus_input_hit_region(676, 313, 150, 40, reactor_cancel)
        exec_anomalous_oculus_text_centred(751, 326, 13, ink, "Cancel")
        exec_anomalous_oculus_input_hit_region(838, 313, 150, 40, workbench_remove)
        exec_anomalous_oculus_draw_border(838, 313, 150, 40, accent)
        exec_anomalous_oculus_text_centred(913, 326, 13, ink, "Remove  (Y)")
        return
    end if
    if tutor_target == tutor_name then tutor_box = exec_anomalous_oculus_card_bounds(676, 207, 312, 46) end if
    exec_anomalous_oculus_draw_border(676, 207, 312, 46, accent)
    if exec_anomalous_oculus_palette_query_size() == 0 then
        exec_anomalous_oculus_text_label(690, 223, 13, dim, "Name this view")
    else exec_anomalous_oculus_palette_query_paint(690, 223) end if
    if reactor_conflict == 1 then
        exec_anomalous_oculus_text_label(676, 265, 12, accent, "This name is already in use")
    else if reactor_conflict == 4 then
        exec_anomalous_oculus_text_label(676, 265, 12, accent, "Edits blocked in Permissions")
    else if reactor_conflict == 2 then
        exec_anomalous_oculus_text_label(676, 265, 12, accent, "View could not be saved")
    else exec_anomalous_oculus_text_label(676, 265, 12, dim, "Up to 20 letters, digits and spaces") end if
    exec_anomalous_oculus_input_hit_region(676, 313, 150, 40, reactor_cancel)
    exec_anomalous_oculus_text_centred(751, 326, 13, ink, "Cancel")
    let mut tone = exec_anomalous_oculus_theme_rule()
    if exec_anomalous_oculus_palette_query_size() != 0 then
        exec_anomalous_oculus_input_hit_region(838, 313, 150, 40, reactor_confirm)
        tone = accent
    end if
    exec_anomalous_oculus_draw_border(838, 313, 150, 40, tone)
    exec_anomalous_oculus_text_centred(913, 326, 13, ink, submit)
    exec_anomalous_oculus_text_label(676, 389, 12, dim, "Includes both cards and their arrangement")
    if saved != 0 then
        exec_anomalous_oculus_input_hit_region(676, 428, 312, 36, workbench_remove)
        exec_anomalous_oculus_text_label(676, 440, 12, accent, "Remove saved layout")
        exec_anomalous_oculus_text_label(941, 440, 12, dim, "Delete")
    end if
end fn

fn exec_anomalous_oculus_reactor_preview()
    let target = exec_anomalous_oculus_reactor_drop_target()
    let accent = exec_anomalous_oculus_theme_accent()
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 255)
    if target < 0 then
        let mut hint = "Release to cancel"
        if exec_anomalous_oculus_desk_arrangement() != 0 then hint = "Drag on a free desk" end if
        exec_anomalous_oculus_draw_box(369, 47, 286, 38, exec_anomalous_oculus_theme_field())
        exec_anomalous_oculus_text_centred(512, 60, 12, exec_anomalous_oculus_theme_ink(), hint)
        return
    end if
    let mut i: i64 = 0
    while i < 2 do
        let mut box = exec_anomalous_oculus_desk_card_bounds(target)
        let mut tool = pressed
        if reactor_drag == 1 then
            box = exec_anomalous_oculus_reactor_bounds(i, px, py)
            tool = first_atom + exec_anomalous_oculus_reactor_branch(pressed) * 2 + i
        end if
        let x = exec_anomalous_oculus_card_x(box)
        let y = exec_anomalous_oculus_card_y(box)
        let w = exec_anomalous_oculus_card_width(box)
        let h = exec_anomalous_oculus_card_height(box)
        exec_anomalous_oculus_instrument_frame(tool - first_atom, box, accent, 1)
        exec_anomalous_oculus_text_centred(x + w / 2, y + h / 2 - 9, 16, exec_anomalous_oculus_theme_ink(), exec_anomalous_oculus_command_title(tool))
        if reactor_drag == 2 then return end if
        i = i + 1
    end while
end fn

fn exec_anomalous_oculus_reactor_paint()
    if reactor_drag != 0 then
        exec_anomalous_oculus_reactor_preview()
        return
    end if
    let dim = exec_anomalous_oculus_theme_dim()
    let ink = exec_anomalous_oculus_theme_ink()
    let accent = exec_anomalous_oculus_theme_accent()
    let line = exec_anomalous_oculus_theme_rule()
    exec_anomalous_oculus_input_hit_region(reactor_left, 33, 386, 735, 0)
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 82)
    exec_anomalous_oculus_draw_box(0, 33, reactor_left, 735, exec_anomalous_oculus_theme_edge())
    exec_anomalous_oculus_draw_layer(reactor_left, 33, 386, 735, 255)
    exec_anomalous_oculus_draw_box(reactor_left, 33, 386, 735, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_box(reactor_left, 33, 1, 735, line)
    exec_anomalous_oculus_system_glyph(676, 72, action_reactor, accent)
    exec_anomalous_oculus_tutor_book(934, 72)
    exec_anomalous_oculus_text_tracked(701, 61, 19, ink, "REACTOR", 155)
    exec_anomalous_oculus_input_hit_region(955, 51, 44, 42, dismiss)
    exec_anomalous_oculus_draw_stroke(972, 67, 982, 77, dim)
    exec_anomalous_oculus_draw_stroke(972, 77, 982, 67, dim)
    if reactor_naming >= 0 then
        exec_anomalous_oculus_reactor_form_paint()
        return
    end if
    exec_anomalous_oculus_draw_border(663, 105, 336, 39, line)
    exec_anomalous_oculus_palette_find_glyph(676, 118, dim)
    if exec_anomalous_oculus_palette_query_size() == 0 then
        exec_anomalous_oculus_text_label(701, 118, 13, dim, "Search Reactor")
        exec_anomalous_oculus_reactor_tree()
    else
        exec_anomalous_oculus_palette_query_paint(701, 118)
        reactor_pitch = 0
        exec_anomalous_oculus_reactor_results()
        if choices == 0 then
            exec_anomalous_oculus_text_label(675, 193, 14, ink, "No matches")
            exec_anomalous_oculus_text_label(675, 219, 12, dim, "Esc clears the search")
        else
            reactor_pitch = 484 / choices
            if reactor_pitch > 47 then reactor_pitch = 47 end if
            choices = 0
            exec_anomalous_oculus_reactor_results()
        end if
    end if
    exec_anomalous_oculus_draw_box(663, 652, 336, 1, line)
    let mut target = ink
    let mut inspect = ink
    if exec_anomalous_oculus_palette_query_size() == 0 then
        target = exec_anomalous_oculus_reactor_row(action_next_shape, 663, 667, 273, 38)
        inspect = exec_anomalous_oculus_reactor_row(action_shapes, 944, 667, 55, 38)
    end if
    exec_anomalous_oculus_text_tracked(677, 681, 10, dim, "TARGET", 100)
    exec_anomalous_oculus_text_label(755, 679, 13, target, exec_anomalous_oculus_command_title(first_atom + exec_anomalous_oculus_desk_owner_kind()))
    exec_anomalous_oculus_system_glyph(970, 686, action_shapes, inspect)
    let mut hint = "Click to explore    Drag for default view"
    if exec_anomalous_oculus_reactor_branch(chosen) == 2 then hint = "Choose a desk or surface" end if
    if chosen >= first_atom then
        if chosen <= last_atom then hint = "Drag to a card or press Enter for target" end if
    end if
    if chosen == action_next_shape then hint = "Select the next card" end if
    if chosen == action_shapes then hint = "Inspect shapes" end if
    if chosen >= reactor_base then
        if chosen < reactor_desks then
            let node = (chosen - reactor_base) % reactor_stride
            if node == reactor_default then hint = "Restore both original cards"
            else if node == reactor_split then hint = "Apply this shipped view"
            else if node == reactor_save then hint = "Name the current desk layout"
            else if node >= reactor_recall then hint = "Enter to recall    Ctrl+Enter to replace" end if
        end if
    end if
    if chosen >= workbench_open then hint = "Enter to open    Ctrl+Enter to update" end if
    if choices == 0 then hint = "Type to search across Reactor" end if
    exec_anomalous_oculus_text_label(677, 728, 12, dim, hint)
end fn

fn exec_anomalous_oculus_inlay_heading() -> text
    if surface == atoma_status then return exec_anomalous_vessels_atoma_name() end if
    if surface == action_settings then return "SETTINGS" end if
    if surface == drawer_settings then return "DRAWER" end if
    if surface == action_category_shortcuts then return "KEYBOARD SHORTCUTS" end if
    if surface == action_category_display then return "DISPLAY" end if
    if surface == action_activity then return "ACTIVITY" end if
    if surface == action_shapes then return "SHAPES" end if
    if surface == desk_list then return "DESKS" end if
    if surface == action_canvas then return "CANVAS" end if
    return "APPEARANCE"
end fn

fn exec_anomalous_oculus_inlay_paint()
    hovered = dismiss
    hovered_origin = -1
    choices = 0
    chosen = 0
    if surface == permission_hub then
        exec_anomalous_oculus_permission_paint()
        return
    end if
    if surface == tutor_library then
        exec_anomalous_oculus_tutor_library_paint()
        return
    end if
    if surface == action_reactor then
        exec_anomalous_oculus_reactor_paint()
        return
    end if
    if surface == drawer_toggle then
        exec_anomalous_oculus_drawer_paint()
        return
    end if
    if surface == action_commands then
        exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 115)
        exec_anomalous_oculus_draw_box(0, 33, 1024, 735, exec_anomalous_oculus_theme_edge())
        exec_anomalous_oculus_palette_paint()
        return
    end if
    let blurred = exec_anomalous_vessel_workspace_blur()
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 237)
    exec_anomalous_oculus_draw_box(0, 33, 1024, 735, exec_anomalous_oculus_theme_field())
    exec_anomalous_oculus_draw_layer(0, 33, 1024, 735, 255)
    exec_anomalous_oculus_input_hit_region(185, 60, 654, 665, 0)
    if surface == atom_page then
        exec_anomalous_oculus_atom_preferences(exec_anomalous_oculus_desk_owner_kind(), 205, 175, 614, 384)
        return
    end if
    let heading = exec_anomalous_oculus_inlay_heading()
    let mut heading_size: i64 = 26
    if surface == action_category_shortcuts then heading_size = 24 end if
    exec_anomalous_oculus_text_tracked(224, 83, heading_size, exec_anomalous_oculus_theme_ink(), heading, 200)
    let owner_x = 237 + exec_anomalous_oculus_text_measure(heading, 26, 200)
    if owner_x < 510 then
        exec_anomalous_oculus_text_label(owner_x, 94, 11, exec_anomalous_oculus_theme_dim(),
            exec_anomalous_oculus_command_title(first_atom + exec_anomalous_oculus_desk_owner_kind()))
    end if
    if exec_anomalous_oculus_settings_page(surface) == 1 then
        exec_anomalous_oculus_settings_find()
        if editing == 0 then exec_anomalous_oculus_tutor_book(570, 95) end if
    end if
    exec_anomalous_oculus_input_hit_region(778, 80, 30, 30, dismiss)
    exec_anomalous_oculus_draw_stroke(789, 91, 797, 99, exec_anomalous_oculus_theme_dim())
    exec_anomalous_oculus_draw_stroke(789, 99, 797, 91, exec_anomalous_oculus_theme_dim())
    if surface == atoma_status then
        exec_anomalous_oculus_text_label(224, 155, 13, exec_anomalous_oculus_theme_dim(), "Default system agent")
        exec_anomalous_oculus_text_label(224, 188, 18, exec_anomalous_oculus_theme_ink(),
            exec_anomalous_vessels_atoma_offline())
        exec_anomalous_oculus_text_label(224, 218, 12, exec_anomalous_oculus_theme_dim(),
            "Use Antimatter on a supported host to chat with Atoma.")
    else if surface == action_settings then
        exec_anomalous_oculus_text_tracked(224, 155, 10, exec_anomalous_oculus_theme_dim(), "PREFERENCES", 105)
        exec_anomalous_oculus_inlay_row(action_category_appearance)
        exec_anomalous_oculus_inlay_row(action_category_shortcuts)
        exec_anomalous_oculus_inlay_row(action_category_display)
        exec_anomalous_oculus_inlay_row(drawer_settings)
        exec_anomalous_oculus_inlay_row(permission_hub)
        exec_anomalous_oculus_text_tracked(224, 501, 10, exec_anomalous_oculus_theme_dim(), "CURRENT SESSION", 105)
        exec_anomalous_oculus_text_label(224, 532, 13, exec_anomalous_oculus_theme_ink(), "1024 x 768")
        exec_anomalous_oculus_text_label(528, 532, 13, exec_anomalous_oculus_theme_ink(), exec_anomalous_oculus_command_title(explore_unibar))
        exec_anomalous_oculus_shortcut_keycap(explore_unibar, 798, 533)
        exec_anomalous_oculus_text_label(528, 557, 11, exec_anomalous_oculus_theme_dim(), "Left or Right to browse, Tab for more")
        if exec_anomalous_oculus_theme_light(
            ) == 0 then exec_anomalous_oculus_text_label(224, 557, 11, exec_anomalous_oculus_theme_dim(), "Dark theme")
        else exec_anomalous_oculus_text_label(224, 557, 11, exec_anomalous_oculus_theme_dim(), "Light theme") end if
    else if surface == drawer_settings then exec_anomalous_oculus_drawer_settings_paint()
    else if surface == action_category_shortcuts then
        exec_anomalous_oculus_text_tracked(224, 145, 10, exec_anomalous_oculus_theme_dim(), "COMMAND", 105)
        exec_anomalous_oculus_text_tracked(748, 145, 10, exec_anomalous_oculus_theme_dim(), "BINDING", 77)
        let mut i: i64 = 0
        while i < binding_count do
            exec_anomalous_oculus_inlay_row(bind_start + i)
            i = i + 1
        end while
        exec_anomalous_oculus_inlay_row(reset_bindings)
    else if surface == action_category_display then exec_anomalous_oculus_inlay_display()
    else if surface == desk_list then
        exec_anomalous_oculus_text_tracked(224, 155, 10, exec_anomalous_oculus_theme_dim(), "OPEN DESKS", 105)
        exec_anomalous_oculus_inlay_row(workspace_tab)
        exec_anomalous_oculus_inlay_row(input_tab)
    else if surface == action_activity then exec_anomalous_oculus_inlay_inspect()
    else if surface == action_shapes then exec_anomalous_oculus_inlay_inspect()
    else
        exec_anomalous_oculus_text_tracked(224, 155, 10, exec_anomalous_oculus_theme_dim(), "THEME AND BACKDROP", 105)
        exec_anomalous_oculus_inlay_row(action_theme)
        exec_anomalous_oculus_inlay_row(action_source_plain)
        exec_anomalous_oculus_inlay_row(action_source_field)
        exec_anomalous_oculus_inlay_row(canvas_ember_tide)
        exec_anomalous_oculus_inlay_row(canvas_motion)
        exec_anomalous_oculus_inlay_row(card_motion)
        exec_anomalous_oculus_inlay_row(canvas_tune)
        let mut theme = "Dark theme"
        if exec_anomalous_oculus_theme_light() == 1 then theme = "Light theme" end if
        exec_anomalous_oculus_text_label(224, 565, 13, exec_anomalous_oculus_theme_ink(), theme)
        let mut state = "Canvas motion paused"
        if exec_anomalous_oculus_canvas_motion_enabled() == 1 then
            state = "Canvas motion enabled"
            if canvas_source == action_source_plain then state = "Motion enabled for animated backgrounds" end if
        end if
        exec_anomalous_oculus_text_label(340, 565, 13, exec_anomalous_oculus_theme_ink(), state)
        exec_anomalous_oculus_text_label(
            224, 589, 11, exec_anomalous_oculus_theme_dim(), "Applies to both desks for this session.")
    end if
    exec_anomalous_oculus_draw_box(224, 645, 576, 1, exec_anomalous_oculus_theme_rule())
    if surface == drawer_settings then exec_anomalous_oculus_text_label(
        224, 667, 12, exec_anomalous_oculus_theme_dim(),
        "Up / Down    Enter to select     Left / Right to position     Shift for fine steps")
    else if confirming != 0 then
        exec_anomalous_oculus_input_hit_region(0, 33, 1024, 735, 0)
        exec_anomalous_oculus_input_hit_region(778, 80, 30, 30, shortcut_cancel)
        exec_anomalous_oculus_text_label(224, 667, 13, exec_anomalous_oculus_theme_ink(), "Restore all default shortcuts?")
        exec_anomalous_oculus_shortcut_button(544, 658, 118, shortcut_cancel, "Cancel   Esc")
        exec_anomalous_oculus_shortcut_button(674, 658, 126, shortcut_confirm, "Reset all   Y")
    else if conflict > 0 then
        exec_anomalous_oculus_text_label(224, 667, 12, exec_anomalous_oculus_theme_accent(), "Already bound to")
        exec_anomalous_oculus_text_label(329, 667, 12, exec_anomalous_oculus_theme_ink(), exec_anomalous_oculus_command_title(conflict))
        if editing != 0 then exec_anomalous_oculus_text_label(584, 667, 12, exec_anomalous_oculus_theme_dim(), "Try another or press Esc to cancel") end if
    else if conflict < 0 then exec_anomalous_oculus_text_label(
        224, 667, 12, exec_anomalous_oculus_theme_accent(), "Reserved shortcut. Try another or press Esc to cancel.")
    else if editing != 0 then exec_anomalous_oculus_text_label(
        224, 667, 12, exec_anomalous_oculus_theme_accent(), "Record a shortcut     A-Z   0-9   /   `          Delete to clear     Esc to cancel")
    else if surface == action_category_shortcuts then exec_anomalous_oculus_text_label(
        224, 667, 12, exec_anomalous_oculus_theme_dim(),
        "Enter to record     Ctrl + Backspace to reset one     Esc to close     Session only")
    else if choices == 0 then exec_anomalous_oculus_text_label(
        224, 667, 12, exec_anomalous_oculus_theme_dim(), "Esc to close")
    else exec_anomalous_oculus_text_label(
        224, 667, 12, exec_anomalous_oculus_theme_dim(),
        "Up / Down     Enter to select     Esc to close") end if
end fn

# Rotate the double arrow with the stage. Keep it centred on the pointer,
# even when the actual edge has stopped at the other pane's minimum.
fn exec_anomalous_oculus_desk_split_cursor()
    exec_anomalous_oculus_draw_layer(px - 12, py - 12, 25, 25, 255)
    exec_anomalous_oculus_draw_rounded(px - 12, py - 12, 25, 25, 12, exec_anomalous_oculus_theme_field())
    let ink = exec_anomalous_oculus_theme_ink()
    let mut dir: i64 = -1
    while dir <= 1 do
        if layout == 1 then
            let tip = px + dir * 8
            exec_anomalous_oculus_draw_stroke(px, py, tip, py, ink)
            exec_anomalous_oculus_draw_stroke(tip, py, tip - dir * 4, py - 4, ink)
            exec_anomalous_oculus_draw_stroke(tip, py, tip - dir * 4, py + 4, ink)
        else
            let tip = py + dir * 8
            exec_anomalous_oculus_draw_stroke(px, py, px, tip, ink)
            exec_anomalous_oculus_draw_stroke(px, tip, px - 4, tip - dir * 4, ink)
            exec_anomalous_oculus_draw_stroke(px, tip, px + 4, tip - dir * 4, ink)
        end if
        dir = dir + 2
    end while
end fn

fn exec_anomalous_oculus_desk_card_cursor() -> i64
    let mut target = hovered
    if holding != 0 then target = pressed end if
    if target == split_grip then
        exec_anomalous_oculus_desk_split_cursor()
        return 1
    end if
    if target < first_grip then return 0 end if
    if target > first_grip + 1 then return 0 end if
    exec_anomalous_oculus_draw_layer(px - 10, py - 10, 21, 21, 255)
    # Draw an outlined diagonal double arrow centred on the captured point.
    let mut pass: i64 = 0
    while pass < 2 do
        let mut ink = exec_anomalous_oculus_theme_field()
        if pass == 1 then ink = exec_anomalous_oculus_theme_ink() end if
        let size = 3 - 2 * pass
        let edge = 9 - pass
        exec_anomalous_oculus_draw_box(px - edge, py - edge, edge + 1, size, ink)
        exec_anomalous_oculus_draw_box(px - edge, py - edge, size, edge + 1, ink)
        exec_anomalous_oculus_draw_box(px, py + edge + 1 - size, edge + 1, size, ink)
        exec_anomalous_oculus_draw_box(px + edge + 1 - size, py, size, edge + 1, ink)
        let mut d = pass - 1
        while d <= 1 - pass do
            exec_anomalous_oculus_draw_stroke(px - 8 + d, py - 8, px + 8 + d, py + 8, ink)
            d = d + 1
        end while
        pass = pass + 1
    end while
    return 1
end fn

fn exec_anomalous_oculus_surface_cursor()
    if exec_anomalous_oculus_desk_card_cursor() == 1 then return end if
    exec_anomalous_oculus_draw_layer(px - 1, py - 1, 21, 25, 255)
    let mut fill = exec_anomalous_oculus_theme_field()
    let mut outline = exec_anomalous_oculus_theme_ink()
    if hovered > 0 then
        if hovered != dismiss then
            fill = exec_anomalous_oculus_theme_accent()
            outline = 0xfffaf8
        end if
    end if
    let mut row: i64 = 0
    while row < 17 do
        let mut width = 1 + row * 14 / 12
        if row > 12 then width = 17 - row end if
        exec_anomalous_oculus_draw_box(px, py + row, width, 1, fill)
        row = row + 1
    end while
    exec_anomalous_oculus_draw_stroke(px + 5, py + 12, px + 8, py + 19, fill)
    exec_anomalous_oculus_draw_stroke(px + 6, py + 12, px + 9, py + 19, fill)
    exec_anomalous_oculus_draw_stroke(px + 7, py + 12, px + 10, py + 19, fill)
    exec_anomalous_oculus_draw_stroke(px, py, px, py + 17, outline)
    exec_anomalous_oculus_draw_stroke(px, py + 17, px + 4, py + 13, outline)
    exec_anomalous_oculus_draw_stroke(px + 4, py + 13, px + 8, py + 20, outline)
    exec_anomalous_oculus_draw_stroke(px + 8, py + 20, px + 11, py + 18, outline)
    exec_anomalous_oculus_draw_stroke(px + 11, py + 18, px + 7, py + 12, outline)
    exec_anomalous_oculus_draw_stroke(px + 7, py + 12, px + 14, py + 12, outline)
    exec_anomalous_oculus_draw_stroke(px + 14, py + 12, px, py, outline)
end fn

fn exec_anomalous_oculus_surface_paint()
    tutor_box = 0
    tutor_target = exec_anomalous_oculus_tutor_target()
    if tutor_target == 0 then tutor_guide = 0 end if
    hovered = 0
    if surface == canvas_tune then exec_anomalous_oculus_tide_paint()
    else
        exec_anomalous_oculus_canvas_paint()
        exec_anomalous_oculus_desk_paint()
        if surface == 0 then exec_anomalous_oculus_workbench_paint() end if
        if surface == 0 then exec_anomalous_oculus_drawer_handle() end if
        if surface != 0 then exec_anomalous_oculus_inlay_paint() end if
        exec_anomalous_oculus_unibar_paint()
    end if
    exec_anomalous_oculus_tutor_tip()
    exec_anomalous_oculus_canvas_falloff()
    exec_anomalous_oculus_surface_cursor()
    let done = exec_anomalous_vessel_workspace_present()
end fn

fn exec_anomalous_oculus_surface_frame()
    let mut previous: i64 = 0
    if surface == action_category_display then previous = exec_anomalous_vessel_workspace_display_word(13) end if
    exec_anomalous_oculus_surface_paint()
    # A failed submission already replayed its immutable scene on the CPU.
    # Rebuild Display once so the retired queue disappears even at idle.
    if previous < 3 then return end if
    if previous <= 6 then
        if exec_anomalous_vessel_workspace_display_word(13) == 7 then
            exec_anomalous_oculus_surface_paint()
        end if
    end if
end fn

fn exec_anomalous_oculus_input_pointer_event(raw: i64)
    let pos = raw % 1000000
    let next = raw / 1000000 - 1
    let previous = py * 1024 + px
    px = pos % 1024
    py = pos / 1024
    if previous != pos then pointer_moved = 1 end if
    if surface == action_reactor then exec_anomalous_oculus_reactor_capture() end if
    exec_anomalous_oculus_drawer_drag()
    if pressed == tide_track then exec_anomalous_oculus_tide_control(tide_track) end if
    if next == holding then return end if
    # A button may arrive with motion. Recompute the painted target before
    # capture or release, even when both edges come in a single input burst.
    # Settle before capturing a card. The stationary UNIBAR can still
    # redirect a transition from the current frame.
    let mut refresh = previous - pos
    if motion_step != 0 then
        if py >= 33 then
            motion_step = 0
            refresh = 1
        end if
    end if
    if refresh != 0 then exec_anomalous_oculus_surface_frame() end if
    if next == 1 then
        if hovered < atom_find then exec_anomalous_oculus_atom_blur() end if
        if exec_anomalous_oculus_tooltip_contains(px, py) == 0 then
            exec_anomalous_oculus_tooltip_clear()
            if hovered == 0 then
                if surface == 0 then
                    if py >= 33 then
                        if exec_anomalous_oculus_canvas_wakes() > 0 then
                            ripple_x = px
                            ripple_y = py
                            ripple_age = 1
                        end if
                    end if
                end if
            end if
        end if
    end if
    holding = next
    if holding == 1 then
        pressed = hovered
        pressed_origin = hovered_origin
        exec_anomalous_oculus_drawer_drag()
        if pressed == tide_track then exec_anomalous_oculus_tide_control(tide_track) end if
        anchor_x = px
        anchor_y = py
    else
        if reactor_drag != 0 then
            exec_anomalous_oculus_reactor_drop()
            return
        end if
        let target = pressed
        # Motion during capture keeps the original option alive. Recheck
        # the release position even if the mouse stops outside the tip.
        if exec_anomalous_oculus_tooltip_visible() == 1 then pointer_moved = 1 end if
        # Commit the same rectangle we painted, even when the pointer
        # reached a limit and is no longer inside the original grip.
        if target == split_grip then
            exec_anomalous_oculus_desk_split_commit(exec_anomalous_oculus_desk_split_preview())
            pressed = 0
            return
        end if
        let card = exec_anomalous_oculus_desk_card_capture()
        if card >= 0 then
            exec_anomalous_oculus_desk_card_commit(card, exec_anomalous_oculus_desk_card_preview(card))
            pressed = 0
            return
        end if
        pressed = 0
        if target != hovered then return end if
        # Remaining controls need the same painted region on both edges.
        if pressed_origin != hovered_origin then return end if
        if surface == action_commands then
            if target < palette_all then
                if pressed_origin / 4096 >= 175 then
                    exec_anomalous_oculus_palette_run(target)
                    return
                end if
            end if
        end if
        exec_anomalous_oculus_command_invoke(target)
    end if
end fn

# The service returns -2 only after a complete wait without input. Keep
# partial dwell waits private. Neither the desk nor the counter advances.
fn exec_anomalous_oculus_input_wait() -> i64
    if holding != 0 then return exec_anomalous_vessel_workspace_input(0) end if
    if surface == drawer_toggle then
        return exec_anomalous_vessel_workspace_input(exec_anomalous_oculus_drawer_pending())
    end if
    if motion_step != 0 then
        let event = exec_anomalous_vessel_workspace_input(1)
        if event == -2 then
            let changed = exec_anomalous_oculus_tooltip_elapsed(1, 0)
        end if
        return event
    end if
    let cadence = exec_anomalous_oculus_canvas_wakes()
    while running == 1 do
        let mut wakes = exec_anomalous_oculus_tooltip_wakes()
        if cadence != 0 then wakes = cadence end if
        let event = exec_anomalous_vessel_workspace_input(wakes)
        if event != -2 then return event end if
        let mut motion: i64 = 0
        if cadence != 0 then
            motion = 1
            exec_anomalous_oculus_tooltip_step()
        end if
        let changed = exec_anomalous_oculus_tooltip_elapsed(wakes, motion)
        if cadence != 0 then return -2 end if
        if changed == 1 then return -2 end if
    end while
    return -1
end fn

fn main() -> i64
    exec_anomalous_oculus_canvas_profile_restore()
    left_bounds = exec_anomalous_oculus_reactor_bounds(0, 512, 394)
    right_bounds = exec_anomalous_oculus_reactor_bounds(1, 512, 394)
    # Input starts with Pointer and Keyboard in the same free rectangles.
    left_kind = 2
    right_kind = 3
    other_snapshot = exec_anomalous_oculus_desk_snapshot()
    other_right_bounds = right_bounds
    left_kind = 0
    right_kind = 1
    exec_anomalous_oculus_desks_profile_restore()
    exec_anomalous_oculus_reactor_restore()
    preferred_timing = exec_anomalous_vesper_edid_timing(
        exec_anomalous_vessel_workspace_display_word(6),
        exec_anomalous_vessel_workspace_display_word(7),
        exec_anomalous_vessel_workspace_display_word(8),
        exec_anomalous_vessel_workspace_display_word(9))
    adapter = exec_anomalous_vesper_radeon_probe(
        exec_anomalous_vessel_workspace_display_word(0),
        exec_anomalous_vessel_workspace_display_word(1),
        exec_anomalous_vessel_workspace_display_word(2),
        exec_anomalous_vessel_workspace_display_word(3),
        exec_anomalous_vessel_workspace_display_word(4),
        exec_anomalous_vessel_workspace_display_word(5))
    while running == 1 do
        exec_anomalous_oculus_surface_frame()
        let event = exec_anomalous_oculus_input_wait()
        if event == -2 then
            if motion_step != 0 then
                exec_anomalous_oculus_desk_motion_advance()
                if motion_step != 0 then continue end if
            end if
            if surface == drawer_toggle then exec_anomalous_oculus_drawer_advance()
            else if surface == canvas_tune then
                if tide_live != 0 then tide_frame = exec_anomalous_oculus_tide_step(tide_frame, 1) end if
            else if exec_anomalous_oculus_canvas_wakes() != 0 then
                canvas_phase = (canvas_phase + 1) % 512
                if ripple_age > 0 then ripple_age = (ripple_age + 1) % 20 end if
            end if
        else
            workbench_slide = 0
            let old_desk = desk
            let before = exec_anomalous_oculus_desk_snapshot()
            let previous_right = right_bounds
            let previous = exec_anomalous_oculus_desk_arrangement()
            let left = exec_anomalous_oculus_desk_card_layer(0)
            let right = exec_anomalous_oculus_desk_card_layer(1)
            events = events + 1
            if event < 0 then
                holding = 0
                tutor_guide = 0
                parked_page = 0
                last_code = 0
                exec_anomalous_oculus_inlay_open(0)
            else if event >= 1000000 then
                exec_anomalous_oculus_input_pointer_event(event)
            else
                last_code = event
                exec_anomalous_oculus_input_keyboard(event)
            end if
            if parked_page != 0 then
                if exec_anomalous_oculus_system_owner(surface) != exec_anomalous_oculus_system_owner(parked_page) then parked_page = 0 end if
            end if
            if old_desk == desk then exec_anomalous_oculus_desks_profile_stage(before, previous_right) end if
            if event < 0 then motion_step = 0
            else exec_anomalous_oculus_desk_motion_after(old_desk, previous, left, right) end if
        end if
    end while
    return 0
end fn
