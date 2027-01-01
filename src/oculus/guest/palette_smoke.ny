# Exercise the guest model in the strict VM. Each failed check has a
# distinct exit code. Only the literal reader comes from the test adapter.
module oculus.guest.palette_smoke

import oculus.guest.draw
import oculus.guest.model
import oculus.lambda.desk_actions

fn exec_anomalous_oculus_palette_test_type(value: text)
    exec_anomalous_oculus_palette_query_clear()
    let mut i: i64 = 0
    while i < 96 do
        let code = exec_anomalous_oculus_text_octet(value, i)
        if code == 0 then return end if
        exec_anomalous_oculus_palette_query_edit(code)
        i = i + 1
    end while
end fn

fn exec_anomalous_oculus_palette_test_edit() -> i64
    exec_anomalous_oculus_palette_test_type("  ")
    exec_anomalous_oculus_palette_query_edit(8)
    exec_anomalous_oculus_palette_query_edit(0)
    if exec_anomalous_oculus_palette_query_size() != 0 then return 1 end if
    if exec_anomalous_oculus_command_rank(action_stage) != 3 then return 2 end if

    # Cross the 12-letter boundary in both directions and reject overflow.
    exec_anomalous_oculus_palette_test_type("abcdefghijklmnopqrstuvwxyz")
    if exec_anomalous_oculus_palette_query_size() != 24 then return 3 end if
    if exec_anomalous_oculus_palette_query_char(-1) != 0 or exec_anomalous_oculus_palette_query_char(24) != 0 then return 9 end if
    let mut i: i64 = 24
    while i > 0 do
        if exec_anomalous_oculus_palette_query_char(i - 1) != 64 + i then return 4 end if
        exec_anomalous_oculus_palette_query_edit(8)
        i = i - 1
        if exec_anomalous_oculus_palette_query_size() != i then return 5 end if
    end while
    exec_anomalous_oculus_palette_test_type("  KeyBoard    ShoRtcUts  ")
    if exec_anomalous_oculus_command_rank(action_category_shortcuts) != 1 then return 6 end if
    exec_anomalous_oculus_palette_test_type("Drawer settinx")
    if exec_anomalous_oculus_command_matches(drawer_settings) != 0 then return 7 end if
    exec_anomalous_oculus_palette_query_edit(8)
    exec_anomalous_oculus_palette_query_edit(103)
    exec_anomalous_oculus_palette_query_edit(115)
    if exec_anomalous_oculus_command_rank(drawer_settings) != 1 then return 8 end if
    return 0
end fn

fn exec_anomalous_oculus_palette_test_rank() -> i64
    # Every named action in the guest catalogue fits in a complete query.
    let mut action: i64 = 1
    while action < bind_start do
        let title = exec_anomalous_oculus_command_title(action)
        if exec_anomalous_oculus_text_octet(title, 0) != 0 then
            exec_anomalous_oculus_palette_test_type(title)
            if exec_anomalous_oculus_command_rank(action) != 1 then return 100 + action end if
        end if
        action = action + 1
    end while
    exec_anomalous_oculus_palette_test_type("drawer")
    if exec_anomalous_oculus_command_rank(drawer_toggle) != 1 then return 10 end if
    if exec_anomalous_oculus_command_rank(drawer_settings) != 2 then return 11 end if
    exec_anomalous_oculus_palette_test_type("settings")
    if exec_anomalous_oculus_command_rank(action_settings) != 1 then return 12 end if
    if exec_anomalous_oculus_command_rank(drawer_settings) != 3 then return 13 end if
    exec_anomalous_oculus_palette_test_type("screen resolution")
    if exec_anomalous_oculus_command_rank(action_category_display) != 3 then return 14 end if
    exec_anomalous_oculus_palette_test_type("monitor settings disp")
    if exec_anomalous_oculus_command_rank(action_category_display) != 3 then return 15 end if
    if exec_anomalous_oculus_command_rank(action_category_appearance) != 0 then return 16 end if
    exec_anomalous_oculus_palette_test_type("displ refresh geometry")
    if exec_anomalous_oculus_command_rank(action_category_display) != 0 then return 17 end if

    exec_anomalous_oculus_palette_test_type("keys remap")
    if exec_anomalous_oculus_command_matches(action_category_shortcuts) != 1 then return 18 end if
    exec_anomalous_oculus_palette_test_type("colors dark")
    if exec_anomalous_oculus_command_matches(action_theme) != 1 then return 19 end if
    exec_anomalous_oculus_palette_test_type("position drawer")
    if exec_anomalous_oculus_command_matches(drawer_settings) != 1 then return 20 end if
    exec_anomalous_oculus_palette_test_type("animated field")
    if exec_anomalous_oculus_command_matches(action_source_field) != 1 then return 21 end if
    if exec_anomalous_oculus_command_matches(action_source_plain) != 0 then return 22 end if
    exec_anomalous_oculus_palette_test_type("Enable motion")
    if exec_anomalous_oculus_command_matches(canvas_motion) != 1 then return 50 end if
    # Existing search terms can still find the shared motion preference.
    exec_anomalous_oculus_palette_test_type("Enable particle motion")
    if exec_anomalous_oculus_command_matches(canvas_motion) != 1 then return 87 end if
    exec_anomalous_oculus_palette_test_type("Enable canvas motion")
    if exec_anomalous_oculus_command_rank(canvas_motion) != 1 then return 23 end if
    exec_anomalous_oculus_canvas_motion_toggle()
    if exec_anomalous_oculus_command_rank(canvas_motion) == 1 then return 24 end if
    exec_anomalous_oculus_palette_test_type("Pause motion")
    if exec_anomalous_oculus_command_matches(canvas_motion) != 1 then return 51 end if
    exec_anomalous_oculus_palette_test_type("Pause canvas motion")
    if exec_anomalous_oculus_command_rank(canvas_motion) != 1 then return 25 end if
    exec_anomalous_oculus_canvas_motion_toggle()
    # The final letter alone distinguishes these full-width queries.
    exec_anomalous_oculus_palette_test_type("display resolution screz")
    if exec_anomalous_oculus_command_rank(action_category_display) != 0 then return 26 end if
    exec_anomalous_oculus_palette_query_edit(8)
    exec_anomalous_oculus_palette_query_edit(101)
    if exec_anomalous_oculus_command_rank(action_category_display) != 3 then return 27 end if
    return 0
end fn

fn exec_anomalous_oculus_palette_test_settings() -> i64
    if exec_anomalous_oculus_palette_settings_action(action_category_appearance) != 1 then return 30 end if
    if exec_anomalous_oculus_palette_settings_action(action_category_shortcuts) != 1 then return 31 end if
    if exec_anomalous_oculus_palette_settings_action(action_category_display) != 1 then return 32 end if
    if exec_anomalous_oculus_palette_settings_action(drawer_settings) != 1 then return 33 end if
    if exec_anomalous_oculus_palette_settings_action(action_theme) != 1 then return 34 end if
    if exec_anomalous_oculus_palette_settings_action(action_canvas) != 1 then return 35 end if
    if exec_anomalous_oculus_palette_settings_action(action_source_plain) != 1 then return 36 end if
    if exec_anomalous_oculus_palette_settings_action(action_source_field) != 1 then return 37 end if
    if exec_anomalous_oculus_palette_settings_action(canvas_motion) != 1 then return 38 end if
    if exec_anomalous_oculus_palette_settings_action(reset_bindings) != 1 then return 39 end if
    if exec_anomalous_oculus_palette_settings_action(card_motion) != 1 then return 41 end if
    if exec_anomalous_oculus_palette_settings_action(canvas_ember_tide) != 1 then return 88 end if
    if exec_anomalous_oculus_palette_settings_action(canvas_tune) != 1 then return 150 end if
    # Only these thirteen entries belong in Settings. Check the remaining
    # catalogue, private drawer controls and binding rows for leaks.
    let mut count: i64 = 0
    let mut action: i64 = 0
    while action <= canvas_tune do
        count = count + exec_anomalous_oculus_palette_settings_action(action)
        action = action + 1
    end while
    if count != 13 then return 40 end if
    return 0
end fn

fn exec_anomalous_oculus_palette_test_sources() -> i64
    if exec_anomalous_oculus_canvas_source_index(action_source_plain) != 1 then return 89 end if
    if exec_anomalous_oculus_canvas_source_index(action_source_field) != 2 then return 90 end if
    if exec_anomalous_oculus_canvas_source_index(canvas_ember_tide) != 3 then return 91 end if
    if exec_anomalous_oculus_canvas_source_index(action_commands) != 0 then return 92 end if
    if exec_anomalous_oculus_shortcut_index(canvas_ember_tide) != -1 then return 93 end if
    exec_anomalous_oculus_palette_test_type("Ember")
    if exec_anomalous_oculus_command_rank(canvas_ember_tide) != 2 then return 94 end if
    exec_anomalous_oculus_palette_test_type("shader")
    if exec_anomalous_oculus_command_rank(canvas_ember_tide) != 3 then return 95 end if
    if exec_anomalous_oculus_command_rank(action_source_field) != 0 then return 96 end if
    exec_anomalous_oculus_palette_test_type("tide animated canvas")
    if exec_anomalous_oculus_command_matches(canvas_ember_tide) != 1 then return 97 end if
    exec_anomalous_oculus_palette_test_type("unbound")
    if exec_anomalous_oculus_command_matches(canvas_ember_tide) != 0 then return 98 end if
    return 0
end fn

fn exec_anomalous_oculus_palette_test_tide() -> i64
    # Tuning opens a preview. It occupies neither a binding nor a source row.
    if canvas_tune != bind_start + binding_count then return 151 end if
    if exec_anomalous_oculus_shortcut_index(canvas_tune) != -1 then return 152 end if
    if exec_anomalous_oculus_canvas_source_index(canvas_tune) != 0 then return 153 end if
    exec_anomalous_oculus_palette_test_type("Tune Ember tide")
    if exec_anomalous_oculus_command_rank(canvas_tune) != 1 then return 154 end if
    exec_anomalous_oculus_palette_test_type("Ember tide")
    if exec_anomalous_oculus_command_rank(canvas_ember_tide) != 1 then return 155 end if
    if exec_anomalous_oculus_command_rank(canvas_tune) != 3 then return 156 end if
    exec_anomalous_oculus_palette_test_type("palette copper lagoon")
    if exec_anomalous_oculus_command_matches(canvas_tune) != 1 then return 157 end if
    exec_anomalous_oculus_palette_test_type("iris color settings")
    if exec_anomalous_oculus_command_matches(canvas_tune) != 1 then return 158 end if
    exec_anomalous_oculus_palette_test_type("shader")
    if exec_anomalous_oculus_command_matches(canvas_tune) != 0 then return 159 end if
    exec_anomalous_oculus_palette_test_type("motion")
    if exec_anomalous_oculus_command_matches(canvas_tune) != 0 then return 160 end if
    if exec_anomalous_oculus_tide_name(0) != "Copper" then return 161 end if
    if exec_anomalous_oculus_tide_name(1) != "Lagoon" then return 162 end if
    if exec_anomalous_oculus_tide_name(2) != "Iris" then return 163 end if
    if exec_anomalous_oculus_tide_name(-1) != "Copper" then return 164 end if
    if exec_anomalous_oculus_tide_name(3) != "Copper" then return 165 end if
    if exec_anomalous_oculus_tide_seek(-1) != 0 then return 166 end if
    if exec_anomalous_oculus_tide_seek(512) != 511 then return 167 end if
    let mut phase: i64 = 0
    while phase < 512 do
        if exec_anomalous_oculus_tide_seek(phase) != phase then return 168 end if
        if exec_anomalous_oculus_tide_step(phase, 1) != (phase + 1) % 512 then return 169 end if
        if exec_anomalous_oculus_tide_step(phase, -1) != (phase + 511) % 512 then return 170 end if
        phase = phase + 1
    end while
    if exec_anomalous_oculus_tide_step(510, 528) != 14 then return 171 end if
    if exec_anomalous_oculus_tide_step(2, -528) != 498 then return 172 end if
    return 0
end fn

fn exec_anomalous_oculus_palette_test_card_motion() -> i64
    if exec_anomalous_oculus_card_motion_enabled() != 1 then return 42 end if
    if exec_anomalous_oculus_shortcut_index(card_motion) != -1 then return 43 end if
    exec_anomalous_oculus_palette_test_type("reduced motion")
    if exec_anomalous_oculus_command_rank(card_motion) != 3 then return 44 end if
    if exec_anomalous_oculus_command_matches(canvas_motion) != 0 then return 45 end if
    exec_anomalous_oculus_card_motion_toggle()
    if exec_anomalous_oculus_card_motion_enabled() != 0 then return 46 end if
    if exec_anomalous_oculus_canvas_motion_enabled() != 0 then return 47 end if
    exec_anomalous_oculus_palette_test_type("card motion")
    if exec_anomalous_oculus_command_rank(card_motion) != 1 then return 48 end if
    exec_anomalous_oculus_card_motion_toggle()
    if exec_anomalous_oculus_card_motion_enabled() != 1 then return 49 end if
    return 0
end fn

fn exec_anomalous_oculus_palette_test_bindings() -> i64
    exec_anomalous_oculus_palette_test_type("key d")
    if exec_anomalous_oculus_command_matches(drawer_toggle) != 1 then return 50 end if
    if exec_anomalous_oculus_command_matches(drawer_settings) != 0 then return 51 end if
    if exec_anomalous_oculus_shortcut_rebind(12, 121) != 1 then return 52 end if
    if exec_anomalous_oculus_command_matches(drawer_toggle) != 0 then return 53 end if
    exec_anomalous_oculus_palette_test_type(" KEY   Y  ")
    if exec_anomalous_oculus_command_matches(drawer_toggle) != 1 then return 54 end if
    if exec_anomalous_oculus_command_matches(history_redo) != 1 then return 55 end if
    exec_anomalous_oculus_shortcut_reset()
    if exec_anomalous_oculus_command_matches(drawer_toggle) != 0 then return 56 end if
    if exec_anomalous_oculus_command_matches(history_redo) != 1 then return 57 end if
    return 0
end fn

fn exec_anomalous_oculus_palette_test_symbols() -> i64
    exec_anomalous_oculus_palette_test_type("key")
    if exec_anomalous_oculus_palette_key_pending() != 0 then return 60 end if
    exec_anomalous_oculus_palette_test_type("keys")
    if exec_anomalous_oculus_palette_key_pending() != 0 then return 61 end if
    exec_anomalous_oculus_palette_test_type("  KeY   ")
    if exec_anomalous_oculus_palette_key_pending() != 1 then return 62 end if
    exec_anomalous_oculus_palette_query_edit(58)
    if exec_anomalous_oculus_palette_key_pending() != 1 then return 63 end if
    # A single base key may belong to several commands, even across banks.
    if exec_anomalous_oculus_shortcut_assign(2, 49, 0) != 0 or exec_anomalous_oculus_shortcut_assign(12, 49, 4) != 0 then return 64 end if
    exec_anomalous_oculus_palette_query_edit(49)
    if exec_anomalous_oculus_palette_key_pending() != 0 or exec_anomalous_oculus_palette_query_char(4) != 49 then return 65 end if
    if exec_anomalous_oculus_command_rank(action_settings) != 3 or exec_anomalous_oculus_command_rank(drawer_toggle) != 3 then return 66 end if
    if exec_anomalous_oculus_shortcut_assign(12, 47, 2) != 0 or exec_anomalous_oculus_command_matches(drawer_toggle) != 0 then return 67 end if
    exec_anomalous_oculus_palette_query_edit(8)
    if exec_anomalous_oculus_palette_key_pending() != 1 or exec_anomalous_oculus_palette_query_char(4) != 0 then return 68 end if
    exec_anomalous_oculus_palette_query_edit(47)
    if exec_anomalous_oculus_palette_query_char(4) != 47 or exec_anomalous_oculus_command_rank(drawer_toggle) != 3 then return 69 end if
    if exec_anomalous_oculus_command_matches(action_settings) != 0 then return 70 end if
    if exec_anomalous_oculus_shortcut_assign(12, 96, 5) != 0 then return 71 end if
    exec_anomalous_oculus_palette_test_type("key ` ")
    if exec_anomalous_oculus_palette_query_char(4) != 96 or exec_anomalous_oculus_command_rank(drawer_toggle) != 3 then return 72 end if
    let mut digit: i64 = 48
    while digit <= 57 do
        if exec_anomalous_oculus_shortcut_assign(12, digit, 4) != 0 then return 73 end if
        exec_anomalous_oculus_palette_test_type("key ")
        exec_anomalous_oculus_palette_query_edit(digit)
        if exec_anomalous_oculus_palette_query_char(4) != digit or exec_anomalous_oculus_command_rank(drawer_toggle) != 3 then return 74 end if
        digit = digit + 1
    end while
    exec_anomalous_oculus_palette_test_type("Dr4a`w/er")
    if exec_anomalous_oculus_command_rank(drawer_toggle) != 1 then return 75 end if
    exec_anomalous_oculus_shortcut_reset()
    return 0
end fn

fn exec_anomalous_oculus_palette_test_unbound() -> i64
    exec_anomalous_oculus_palette_test_type("  Unbound  ")
    if exec_anomalous_oculus_command_matches(action_home) != 0 or exec_anomalous_oculus_command_matches(drawer_settings) != 0 then return 80 end if
    if exec_anomalous_oculus_shortcut_assign(0, 0, 0) != 0 or exec_anomalous_oculus_shortcut_assign(9, 0, 0) != 0 then return 81 end if
    if exec_anomalous_oculus_command_rank(action_home) != 3 or exec_anomalous_oculus_command_rank(history_undo) != 3 then return 82 end if
    if exec_anomalous_oculus_command_matches(action_settings) != 0 or exec_anomalous_oculus_command_matches(reset_bindings) != 0 then return 83 end if
    if exec_anomalous_oculus_shortcut_restore(0) != 0 or exec_anomalous_oculus_command_matches(action_home) != 0 then return 84 end if
    if exec_anomalous_oculus_command_matches(history_undo) != 1 then return 85 end if
    exec_anomalous_oculus_shortcut_reset()
    if exec_anomalous_oculus_command_matches(history_undo) != 0 then return 86 end if
    return 0
end fn

fn exec_anomalous_oculus_palette_test_profile() -> i64
    if exec_anomalous_oculus_canvas_profile(action_source_plain, 0, 0, 0, 0) != 0x43410000 then return 173 end if
    if exec_anomalous_oculus_canvas_profile(action_source_field, 0, 0, 0, 0) != 0x43411000 then return 174 end if
    if exec_anomalous_oculus_canvas_profile(canvas_ember_tide, 2, 511, 1, 1) != 0x4341ebfe then return 175 end if
    if exec_anomalous_oculus_canvas_profile(action_home, 0, 0, 0, 0) != 0 then return 176 end if
    if exec_anomalous_oculus_canvas_profile(canvas_ember_tide, 3, 0, 0, 0) != 0 then return 177 end if
    if exec_anomalous_oculus_canvas_profile(canvas_ember_tide, 0, 512, 0, 0) != 0 then return 178 end if
    if exec_anomalous_oculus_canvas_profile_source(0x43420000) != 0 then return 179 end if
    if exec_anomalous_oculus_canvas_profile_source(0x43410001) != 0 then return 180 end if
    if exec_anomalous_oculus_canvas_profile_source(0x43410c00) != 0 then return 181 end if
    if exec_anomalous_oculus_canvas_profile_source(0x43413000) != 0 then return 182 end if
    if exec_anomalous_oculus_canvas_profile_source(0x4341ebfe) != canvas_ember_tide then return 183 end if
    if exec_anomalous_oculus_canvas_profile_source(0x43411000) != action_source_field then return 184 end if
    if exec_anomalous_oculus_canvas_profile_source(0x43410000) != action_source_plain then return 185 end if
    return 0
end fn

fn exec_anomalous_oculus_reactor_test_search() -> i64
    exec_anomalous_oculus_palette_test_type("INPUT poi ")
    if exec_anomalous_oculus_reactor_match("Input", "Pointer", "tools atoms") != 1 then return 186 end if
    if exec_anomalous_oculus_reactor_match("Input", "Keyboard", "tools atoms") != 0 then return 187 end if
    if exec_anomalous_oculus_reactor_match("Workspace", "Pointer", "tools atoms") != 0 then return 188 end if
    exec_anomalous_oculus_palette_test_type("key")
    if exec_anomalous_oculus_reactor_match("Input", "Keyboard", "tools atoms") != 1 then return 189 end if
    exec_anomalous_oculus_palette_test_type("shipped split workspace")
    if exec_anomalous_oculus_reactor_match("Workspace", "Split across", "shipped layouts") != 1 then return 190 end if
    if exec_anomalous_oculus_reactor_match("Input", "Split down", "shipped layouts") != 0 then return 191 end if
    exec_anomalous_oculus_palette_test_type("my saved")
    if exec_anomalous_oculus_reactor_match("Input", "Recall layout", "my saved personal layouts") != 1 then return 192 end if
    exec_anomalous_oculus_palette_query_clear()
    return 0
end fn

fn exec_anomalous_oculus_reactor_test_type(value: text)
    exec_anomalous_oculus_palette_query_clear()
    let mut i: i64 = 0
    while i < 32 do
        let code = exec_anomalous_oculus_text_octet(value, i)
        if code == 0 then return end if
        exec_anomalous_oculus_reactor_edit(code)
        i = i + 1
    end while
end fn

fn exec_anomalous_oculus_reactor_store(slot: i64, view: i64, peer: i64) -> i64
    if exec_anomalous_oculus_reactor_name_ready(slot) == 0 then return 0 end if
    exec_anomalous_oculus_reactor_install(slot, view, peer, exec_anomalous_oculus_reactor_query(0), exec_anomalous_oculus_reactor_query(1))
    return 1
end fn

fn exec_anomalous_oculus_reactor_test_views() -> i64
    exec_anomalous_oculus_reactor_test_type("    ")
    if exec_anomalous_oculus_reactor_store(0, 1, 2) != 0 then return 193 end if
    exec_anomalous_oculus_reactor_test_type("  abcdefghi90123456789z")
    if exec_anomalous_oculus_palette_query_size() != 20 then return 194 end if
    if exec_anomalous_oculus_reactor_store(-1, 11, 12) != 0 or exec_anomalous_oculus_reactor_store(6, 11, 12) != 0 then return 195 end if
    if exec_anomalous_oculus_reactor_store(0, 11, 12) != 1 then return 196 end if
    if exec_anomalous_oculus_reactor_char(0, 9) != 57 or exec_anomalous_oculus_reactor_char(0, 10) != 48 then return 197 end if
    if exec_anomalous_oculus_reactor_char(0, 19) != 57 or exec_anomalous_oculus_reactor_char(0, 20) != 0 then return 198 end if
    exec_anomalous_oculus_reactor_test_type("workspace 901 custom")
    if exec_anomalous_oculus_reactor_matches("Workspace", "", "custom views", 0) != 1 then return 199 end if
    if exec_anomalous_oculus_reactor_matches("Input", "", "custom views", 0) != 0 then return 200 end if
    exec_anomalous_oculus_reactor_rename(0)
    if exec_anomalous_oculus_palette_query_size() != 20 then return 201 end if
    exec_anomalous_oculus_reactor_edit(8)
    exec_anomalous_oculus_reactor_edit(55)
    if exec_anomalous_oculus_reactor_store(1, 21, 22) != 1 then return 202 end if
    if exec_anomalous_oculus_reactor_char(1, 19) != 55 or exec_anomalous_oculus_reactor_char(0, 19) != 57 then return 203 end if
    exec_anomalous_oculus_reactor_test_type("Abcdefghi90123456789")
    if exec_anomalous_oculus_reactor_store(1, 31, 32) != 0 then return 204 end if
    if exec_anomalous_oculus_reactor_view(1) != 21 or exec_anomalous_oculus_reactor_peer(1) != 22 then return 205 end if
    if exec_anomalous_oculus_reactor_store(2, 41, 42) != 1 then return 206 end if
    exec_anomalous_oculus_reactor_test_type("  bay  2  ")
    if exec_anomalous_oculus_reactor_store(3, 51, 52) != 1 then return 207 end if
    exec_anomalous_oculus_reactor_test_type("BAY 2")
    if exec_anomalous_oculus_reactor_store(2, 61, 62) != 0 then return 208 end if
    if exec_anomalous_oculus_reactor_view(2) != 41 or exec_anomalous_oculus_reactor_peer(2) != 42 then return 209 end if
    exec_anomalous_oculus_reactor_rename(3)
    if exec_anomalous_oculus_palette_query_size() != 5 then return 210 end if
    exec_anomalous_oculus_reactor_test_type("Antimatter")
    if exec_anomalous_oculus_reactor_store(4, 101, 102) != 1 or exec_anomalous_oculus_reactor_store(5, 201, 202) != 1 then return 211 end if
    exec_anomalous_oculus_reactor_test_type("antimatter bay 2")
    if exec_anomalous_oculus_reactor_matches("Input", "", "custom", 3) != 1 then return 212 end if
    if exec_anomalous_oculus_reactor_matches("Input", "", "custom", 5) != 0 then return 213 end if
    exec_anomalous_oculus_reactor_remove(2)
    if exec_anomalous_oculus_reactor_view(2) != 51 or exec_anomalous_oculus_reactor_peer(2) != 52 then return 214 end if
    if exec_anomalous_oculus_reactor_view(3) != 0 or exec_anomalous_oculus_reactor_char(3, 0) != 0 then return 215 end if
    if exec_anomalous_oculus_reactor_matches("Input", "", "custom", 2) != 1 then return 216 end if
    exec_anomalous_oculus_reactor_remove(5)
    if exec_anomalous_oculus_reactor_view(5) != 0 or exec_anomalous_oculus_reactor_view(2) != 51 then return 217 end if
    if exec_anomalous_oculus_reactor_view(4) != 101 or exec_anomalous_oculus_reactor_peer(4) != 102 then return 218 end if
    if exec_anomalous_oculus_reactor_matches("Input", "", "custom", 2) != 0 then return 219 end if
    if exec_anomalous_oculus_workbench_owner(4) != 0 or exec_anomalous_oculus_workbench_owner(3) != 1 then return 220 end if
    exec_anomalous_oculus_palette_query_clear()
    return 0
end fn

fn exec_anomalous_oculus_palette_test_shortcut_search() -> i64
    exec_anomalous_oculus_palette_test_type("")
    let all = exec_anomalous_oculus_shortcut_search()
    let mut index: i64 = 0
    while index < binding_count do
        if exec_anomalous_oculus_shortcut_search_slot(all, index) != index then return 230 end if
        index = index + 1
    end while
    if exec_anomalous_oculus_shortcut_search_slot(all, -1) != -1 then return 231 end if
    if exec_anomalous_oculus_shortcut_search_slot(all, binding_count) != -1 then return 232 end if
    exec_anomalous_oculus_palette_test_type("undo")
    if exec_anomalous_oculus_shortcut_search_slot(exec_anomalous_oculus_shortcut_search(), 0) != 9 then return 233 end if
    exec_anomalous_oculus_palette_test_type("key u")
    if exec_anomalous_oculus_shortcut_search() != 0 then return 234 end if
    if exec_anomalous_oculus_shortcut_assign(9, 117, 2) != 0 then return 235 end if
    if exec_anomalous_oculus_shortcut_search() != 10 then return 236 end if
    exec_anomalous_oculus_palette_test_type("unbound")
    if exec_anomalous_oculus_shortcut_assign(9, 0, 0) != 0 then return 237 end if
    if exec_anomalous_oculus_shortcut_search() != 10 then return 238 end if
    exec_anomalous_oculus_shortcut_reset()
    if exec_anomalous_oculus_shortcut_search() != 0 then return 239 end if
    exec_anomalous_oculus_palette_query_clear()
    return 0
end fn

fn exec_anomalous_oculus_palette_test_tutor() -> i64
    exec_anomalous_oculus_palette_test_type("")
    if exec_anomalous_oculus_tutor_matches(0) != 0 or exec_anomalous_oculus_tutor_matches(tutor_count + 1) != 0 then return 240 end if
    exec_anomalous_oculus_palette_test_type("how do I remap a key")
    if exec_anomalous_oculus_tutor_matches(tutor_shortcuts) != 1 then return 241 end if
    exec_anomalous_oculus_palette_test_type("GPU")
    if exec_anomalous_oculus_tutor_matches(tutor_display) != 1 then return 242 end if
    exec_anomalous_oculus_palette_test_type("save project")
    if exec_anomalous_oculus_tutor_matches(tutor_workbench) != 1 then return 243 end if
    exec_anomalous_oculus_palette_test_type("widget settings")
    if exec_anomalous_oculus_tutor_matches(tutor_card_settings) != 1 then return 244 end if
    exec_anomalous_oculus_palette_test_type("permissions")
    if exec_anomalous_oculus_command_rank(permission_hub) != 1 then return 246 end if
    if exec_anomalous_oculus_palette_settings_action(permission_hub) != 1 then return 247 end if
    exec_anomalous_oculus_palette_test_type("tutor")
    if exec_anomalous_oculus_command_rank(tutor_library) != 1 then return 248 end if
    exec_anomalous_oculus_palette_test_type("create file")
    let mut id: i64 = 1
    while id <= tutor_count do
        if exec_anomalous_oculus_tutor_matches(id) != 0 then return 245 end if
        id = id + 1
    end while
    exec_anomalous_oculus_palette_query_clear()
    return 0
end fn

fn main() -> i64
    let tutor = exec_anomalous_oculus_palette_test_tutor()
    if tutor != 0 then return tutor end if
    let search = exec_anomalous_oculus_palette_test_shortcut_search()
    if search != 0 then return search end if
    let views = exec_anomalous_oculus_reactor_test_views()
    if views != 0 then return views end if
    let filter = exec_anomalous_oculus_reactor_test_search()
    if filter != 0 then return filter end if
    let profile = exec_anomalous_oculus_palette_test_profile()
    if profile != 0 then return profile end if
    let edit = exec_anomalous_oculus_palette_test_edit()
    if edit != 0 then return edit end if
    let rank = exec_anomalous_oculus_palette_test_rank()
    if rank != 0 then return rank end if
    let settings = exec_anomalous_oculus_palette_test_settings()
    if settings != 0 then return settings end if
    let sources = exec_anomalous_oculus_palette_test_sources()
    if sources != 0 then return sources end if
    let tide = exec_anomalous_oculus_palette_test_tide()
    if tide != 0 then return tide end if
    let motion = exec_anomalous_oculus_palette_test_card_motion()
    if motion != 0 then return motion end if
    let bindings = exec_anomalous_oculus_palette_test_bindings()
    if bindings != 0 then return bindings end if
    let symbols = exec_anomalous_oculus_palette_test_symbols()
    if symbols != 0 then return symbols end if
    return exec_anomalous_oculus_palette_test_unbound()
end fn
