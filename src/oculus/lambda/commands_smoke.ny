module oculus.lambda.commands_smoke

import nil.std.core
import nil.std.text
import nil.std.collections
import lambda.surface.desktop
import lambda.surface.instruments
import lambda.surface.scene
import oculus.lambda.scene_cells
import oculus.lambda.uniscreen
import oculus.lambda.unibar
import oculus.lambda.commands
import lambda.host.metrics
import lambda.host.permission
import lambda.lattice.document

fn require(ok: bool, message: text)
    if not ok then panic(message) end if
end fn

fn key_rect(s: Uniscreen, id: text) -> Control
    for c in controls(s)
        if c.id == id then return c end if
    end for
    panic("Missing key " + id)
    return button("", "", 0, 0, 0, false)
end fn

fn hit(s: Uniscreen, command: i32, id: text)
    let c = key_rect(s, id)
    screen_pointer(s, command, c.x + c.w / 2, c.y + c.h / 2)
end fn

fn press(s: Uniscreen, id: text)
    hit(s, desk_press, id)
    hit(s, desk_release, id)
end fn

fn type_keys(s: Uniscreen, keys: text)
    let mut i: i64 = 0
    while i < keys.len()
        screen_key(s, byte_at(keys, i), false)
        i = i + 1
    end while
end fn

# Count only labels actually referenced by text primitives in the frame.
fn labels(s: Uniscreen, title: text) -> i32
    let (scene, words) = screen_scene(s, Viewport {
        width: 1280, height: 800, utc_day: 0, utc_seconds: 0,
        pointer_x: -1, pointer_y: -1, dark: s.dark
    })
    let mut count: i32 = 0
    let mut i: i32 = 0
    while i < primitive_count(scene)
        if scene_cell(scene.kind, i) == draw_text then
            let word = scene_cell(scene.text, i)
            if vec_get(words, word).unwrap() == title then count = count + 1 end if
        end if
        i = i + 1
    end while
    return count
end fn

fn palette(s: Uniscreen, query: text)
    screen_chord(s, 107, 2)
    require(s.panel == "commands" and not s.tools.scoped, "Ctrl+K opens the desktop catalogue")
    type_keys(s, query)
end fn

fn browser(s: Uniscreen, query: text)
    perform_command(s, "category.shortcuts")
    require(s.panel == "settings" and s.tools.category == "shortcuts", "deep link to shortcuts")
    type_keys(s, query)
end fn

fn run_search()
    let s = new_screen()
    let book = current_book(s)
    let n = card_count(book.desk.page)
    press(s, "commands")
    require(s.tools.rows.len() > 25 and labels(s, "Browse Reactor") == 1, "command list on the UNIBAR")
    screen_key(s, 1003, false)
    require(s.tools.index + 1 == s.tools.rows.len(), "wrap to the last result")
    screen_key(s, 1004, false)
    require(s.tools.index == 0, "wrap to the first result")
    press(s, "page.next")
    require(s.tools.index > 0, "next page")
    screen_key(s, 1001, false)
    require(s.tools.index == 0, "page back")
    type_keys(s, "ksnqt")
    screen_key(s, 13, false)
    require(s.tools.rows.len() == 0 and labels(s, "No matches") == 1 and not s.quit and s.dark
        and s.books.len() == 2 and s.panel == "commands", "search is isolated even on empty results")
    screen_key(s, 27, false)
    palette(s, "calendar")
    require(s.tools.rows.len() == 2 and s.tools.rows[0].id == "place." + instrument_id(desk_calendar)
        and s.tools.rows[1].id == "inspect.atom-2", "installed atom and placed instance")
    screen_key(s, 1004, false)
    screen_key(s, 13, false)
    require(s.panel == "shapes" and s.inspecting == "atom-2" and card_count(book.desk.page) == n,
        "open the exact shape without another placement")
    screen_key(s, 27, false)
    screen_key(s, 107, false)
    type_keys(s, "place calendar")
    let id = "run." + s.tools.rows[0].id
    hit(s, desk_press, id)
    resize_screen(s, 960, 600)
    hit(s, desk_release, id)
    require(s.panel == "commands" and card_count(book.desk.page) == n, "stale pointer release")
    screen_key(s, 13, false)
    require(s.panel == "" and card_count(book.desk.page) == n + 1, "place through ordinary desk operations")
    screen_chord(s, 122, 2)
    require(card_count(book.desk.page) == n, "undo placement")
    screen_chord(s, 122, 3)
    require(card_count(book.desk.page) == n + 1, "redo placement")
    palette(s, "workspace")
    press(s, "run.tab.workspace")
    require(s.strip.active == "workspace" and s.panel == "", "live desk target")
    perform_command(s, "inspect.atom-2")
    require(s.panel == "", "a placement from a prior catalogue is not a global action")
    screen_key(s, 96, false)
    type_keys(s, "cards")
    screen_chord(s, 107, 2)
    screen_chord(s, 112, 3)
    require(s.panel == "terminal" and s.entry == "cards", "preserve a Terminal draft")
    screen_key(s, 27, false)
    screen_key(s, 114, false)
    type_keys(s, "clock")
    screen_chord(s, 107, 2)
    require(current_book(s).ui.menu.visible and s.panel == "", "preserve Reactor search")
end fn

fn packages_and_profiles()
    let s = new_screen()
    palette(s, "new workspace profile")
    require(s.tools.rows.len() == 1 and s.tools.rows[0].id == "create.lambda.workspace",
        "target the application even when a different desk owns focus")
    screen_key(s, 13, false)
    require(s.panel == "rename" and s.books.len() == 3 and s.strip.tabs[2].package_id == "lambda.workspace"
        and s.strip.tabs[2].personal, "profile has a local package identity")
    type_keys(s, "orbital maps")
    screen_key(s, 13, false)
    let book = current_book(s)
    require(s.strip.tabs[2].title == "orbital maps" and card_count(book.desk.page) == 0, "named empty workbench")
    palette(s, "place time layout")
    press(s, "run.preset.lambda.time")
    require(card_count(book.desk.page) == 2 and instrument(book.desk, book.names, 0) == desk_clock
        and instrument(book.desk, book.names, 1) == desk_calendar, "the shipped pair enters one personal desk")
    screen_chord(s, 122, 2)
    require(card_count(book.desk.page) == 0 and s.strip.tabs[2].title == "orbital maps", "undo a layout as one edit")
    palette(s, "place monitor layout")
    require(s.tools.rows.len() == 0, "an absent package contributes no runnable layout")
    install_packages(s, true, true, true)
    browser(s, "place monitor layout")
    screen_key(s, 13, false)
    screen_chord(s, 109, 2)
    screen_key(s, 27, false)
    screen_chord(s, 109, 2)
    require(card_count(book.desk.page) == 2 and not metrics_allowed(s.metrics), "a preset shortcut carries no grant")
    perform_command(s, "create.org.anomalous.signal")
    require(s.books.len() == 4 and s.panel == "rename", "single-piece package can own a profile")
    screen_key(s, 27, false)
    palette(s, "new time profile")
    require(s.tools.rows.len() == 0, "respect desk capacity")
end fn

fn settings_pages()
    let s = new_screen()
    screen_key(s, 115, false)
    require(s.panel == "settings" and labels(s, "Find a setting") == 1, "settings navigation")
    let original = s.drawer.anchor
    screen_key(s, 1001, false)
    require(s.drawer.anchor == original, "drawer keys apply only to the current page")
    screen_key(s, 9, false)
    press(s, "left")
    screen_key(s, 1001, false)
    require(s.drawer.edge == "left" and s.drawer.anchor < original, "drawer edge and anchor")
    press(s, "find")
    type_keys(s, "clock")
    require(s.tools.scoped and s.tools.rows.len() == 0, "settings search excludes atoms")
    screen_key(s, 27, false)
    require(s.panel == "settings" and s.tools.category == "drawer", "leave scoped search on the same page")
    screen_key(s, 47, false)
    type_keys(s, "refresh")
    screen_key(s, 13, false)
    require(s.tools.category == "display" and labels(s, "Unknown") == 1 and labels(s, "1280 × 800") == 1,
        "read only display with no assumed clock")
    s.refresh_millihz = 59940
    require(labels(s, "59.940 Hz") == 1, "report fractional hertz")
    screen_key(s, 9, true)
    require(s.tools.category == "shortcuts", "backward category navigation")
    screen_key(s, 27, false)
    palette(s, "reduce motion")
    screen_key(s, 13, false)
    require(s.reduce_motion and s.panel == "", "settings action from global search")
    palette(s, "resume motion")
    screen_key(s, 13, false)
    require(not s.reduce_motion, "toggle reflects current state")
end fn

fn storage_settings()
    let s = new_screen()
    palette(s, "storage cleanup")
    require(s.tools.rows.len() == 1 and s.tools.rows[0].id == "category.storage",
        "the palette opens Storage without offering deletion")
    screen_key(s, 13, false)
    require(s.panel == "settings" and s.tools.category == "storage" and labels(s, "Preview cleanup  [P]") == 1
        and labels(s, "Off") == 2, "Storage renders with trash and scheduling off")
    require(not key_rect(s, "cleanup.trash").enabled and not key_rect(s, "cleanup.preview").enabled
        and not key_rect(s, "cleanup.apply").enabled and not key_rect(s, "cleanup.schedule").enabled,
        "without a profile the controls are informational")
    press(s, "cleanup.trash")
    screen_key(s, 115, false)
    screen_key(s, 112, false)
    screen_key(s, 127, true)
    require(not s.cleanup.include_trash and not s.cleanup.ready and s.cleanup.cadence == 0,
        "neither a key nor a click can arm cleanup without a profile")
    screen_key(s, 9, false)
    require(s.tools.category == "appearance", "Tab wraps to Appearance")
    screen_key(s, 9, true)
    require(s.tools.category == "storage", "Shift+Tab selects Storage")
    screen_key(s, 47, false)
    type_keys(s, "disk")
    require(s.tools.scoped and s.tools.rows.len() == 1 and s.tools.rows[0].id == "category.storage",
        "Settings search can find cleanup")
end fn

fn remapping()
    let s = new_screen()
    browser(s, "settings")
    require(s.tools.rows[0].id == "settings", "an exact result wins over category matches")
    screen_key(s, 13, false)
    screen_key(s, 97, false)
    require(s.tools.capturing == "settings" and s.tools.notice == "A is assigned to Activity"
        and s.bindings.len() == 0, "conflict keeps listening and leaves the map alone")
    screen_chord(s, 112, 3)
    require(s.tools.capturing == "settings" and s.tools.notice == "Ctrl+Shift+P is reserved", "preserve recovery")
    screen_chord(s, 106, 2)
    require(s.tools.capturing == "" and shortcut_for(s.bindings, "settings") == "Ctrl+J"
        and labels(s, "Ctrl+J") == 1, "capture consumes the chord")
    screen_key(s, 27, false)
    screen_key(s, 115, false)
    require(s.panel == "", "old binding inactive")
    screen_key(s, 47, false)
    s.tip.id = "settings"
    require(labels(s, "Ctrl+J") == 1, "the flyout shares the binding")
    screen_chord(s, 106, 2)
    require(s.panel == "" and s.tip.keyboard, "a keyboard tooltip owns focus")
    screen_key(s, 27, false)
    screen_chord(s, 106, 2)
    require(s.panel == "settings", "new binding active")
    press(s, "category.shortcuts")
    type_keys(s, "ctrl+j")
    require(s.tools.rows.len() == 1 and s.tools.rows[0].id == "settings", "search by current chord")
    press(s, "bind.settings")
    resize_screen(s, 960, 600)
    require(s.tools.capturing == "" and s.bindings.len() == 1, "resize abandons listening")
    press(s, "bind.settings")
    screen_key(s, 127, false)
    require(s.tools.rows.len() == 0 and shortcut_for(s.bindings, "settings") == "", "unbind and refresh query")
    screen_key(s, 27, false)
    screen_chord(s, 106, 2)
    screen_key(s, 115, false)
    require(s.panel == "", "explicitly unbound")
    browser(s, "settings")
    screen_chord(s, 8, 2)
    require(s.bindings.len() == 0, "reset just the selected command")
    screen_key(s, 27, false)
    browser(s, "command palette")
    screen_key(s, 13, false)
    screen_chord(s, 106, 4)
    screen_key(s, 27, false)
    screen_key(s, 107, false)
    screen_chord(s, 107, 2)
    require(s.panel == "", "override replaces the original palette shortcut and its alias")
    screen_chord(s, 106, 4)
    require(s.panel == "commands", "use remapped palette")
    screen_key(s, 27, false)
    screen_chord(s, 112, 3)
    type_keys(s, "hotkeys")
    screen_key(s, 13, false)
    require(s.tools.category == "shortcuts", "recovery remains reachable")
    press(s, "reset.all")
    require(s.tools.confirm_reset and s.bindings.len() == 1, "request alone preserves custom map")
    screen_key(s, 27, false)
    require(not s.tools.confirm_reset and s.bindings.len() == 1, "cancel reset")
    press(s, "reset.all")
    press(s, "reset.all")
    require(s.bindings.len() == 0, "confirmed restore")
end fn

fn authority()
    let s = new_screen()
    let place = "place." + instrument_id(desk_cpu)
    let book = current_book(s)
    let n = card_count(book.desk.page)
    palette(s, "place cpu")
    perform_command(s, place)
    require(s.tools.rows.len() == 0 and card_count(book.desk.page) == n, "no uninstalled command")
    screen_key(s, 27, false)
    browser(s, "place cpu")
    require(s.tools.rows.len() == 1 and not s.tools.rows[0].enabled, "browse dormant shortcut")
    screen_key(s, 13, false)
    screen_chord(s, 120, 8)
    screen_key(s, 27, false)
    screen_chord(s, 120, 8)
    require(card_count(book.desk.page) == n, "shortcut also checks availability")
    install_packages(s, true, true, true)
    screen_chord(s, 120, 8)
    require(card_count(book.desk.page) == n + 1 and not metrics_allowed(s.metrics), "placement carries no grant")
    browser(s, "monitor access")
    press(s, "bind.access")
    screen_chord(s, 108, 2)
    screen_key(s, 27, false)
    require(labels(s, "Press P to review access") == 0 and labels(s, "ACCESS   P") == 0, "retire standalone key labels")
    palette(s, "monitor access")
    screen_key(s, 13, false)
    require(s.access.visible and not metrics_allowed(s.metrics), "require the ordinary permission decision")
    alt_press(s, "settings")
    screen_pointer_chord(s, desk_press, 600, 700, 4)
    screen_pointer_chord(s, desk_release, 600, 700, 4)
    screen_chord(s, 115, 4)
    require(s.access.visible and s.alternate < 0 and not metrics_allowed(s.metrics), "consent rejects Alt-open")
    screen_key(s, 9, false)
    screen_chord(s, 13, 2)
    perform_command(s, "quit")
    require(s.access.visible and not s.quit and not metrics_allowed(s.metrics), "consent owns keyboard focus")
    screen_key(s, 27, false)
end fn

fn alt_press(s: Uniscreen, id: text)
    let c = key_rect(s, id)
    screen_pointer_chord(s, desk_press, c.x + c.w / 2, c.y + c.h / 2, 4)
    screen_pointer_chord(s, desk_release, c.x + c.w / 2, c.y + c.h / 2, 4)
end fn

fn terminal_instances()
    let s = new_screen()
    screen_chord(s, 96, 4)
    require(s.panel == "terminal" and s.alternate < 0, "Alt on first use opens just the primary")
    type_keys(s, "cards")
    press(s, "terminal")
    perform_command(s, "terminal")
    require(s.entry == "cards", "a repeated launch refocuses the draft")
    press(s, "activity")
    press(s, "terminal")
    require(s.entry == "cards", "return to the primary from a different system app")
    let c = key_rect(s, "terminal")
    screen_pointer_chord(s, desk_press, c.x + c.w / 2, c.y + c.h / 2, 4)
    hit(s, desk_release, "terminal")
    screen_chord(s, 96, 6)
    require(s.entry == "cards" and s.alternate < 0, "dropping Alt or holding Ctrl+Alt cancels the override")
    alt_press(s, "terminal")
    require(s.panel == "terminal" and s.entry == "" and labels(s, "Terminal  /  2") == 1,
        "Alt-click opens one empty Terminal with a visible instance number")
    type_keys(s, "desk")
    press(s, "terminal")
    screen_chord(s, 96, 4)
    require(s.entry == "desk" and s.alternate >= 0, "reuse the alternate and refuse a third instance")
    screen_key(s, 27, false)
    require(s.entry == "cards" and s.alternate < 0, "Escape returns without submitting either draft")
    screen_key(s, 13, false)
    require(s.reply == "2 cards", "primary draft can still be submitted")
    screen_chord(s, 96, 4)
    press(s, "close")
    require(s.panel == "terminal" and s.reply == "2 cards", "Close returns to the primary reply")
    type_keys(s, "draft")
    press(s, "commands")
    type_keys(s, "terminal")
    screen_chord(s, 13, 4)
    require(s.alternate >= 0 and s.panel == "terminal" and s.entry == "", "Alt+Enter on a launch result")
    press(s, "close")
    require(s.entry == "draft", "the palette preserved the primary")
    press(s, "activity")
    screen_key(s, 27, false)
    screen_key(s, 47, false)
    s.tip.id = "terminal"
    require(labels(s, "Resume    /    Alt-click for 2") == 1, "the parked Terminal advertises the override")
    screen_chord(s, 13, 4)
    require(s.panel == "terminal" and s.alternate >= 0, "Alt+Enter also works in a keyboard tooltip")
    screen_key(s, 27, false)
    press(s, "activity")
    switch_to(s, "workspace")
    press(s, "terminal")
    require(s.strip.active == "workspace" and s.entry == "" and s.alternate < 0, "a desk change retires hidden drafts")
end fn

fn system_instances()
    let s = new_screen()
    press(s, "activity")
    press(s, "shapes")
    press(s, "next")
    let inspected = s.inspecting
    press(s, "activity")
    require(s.panel == "shapes" and inspected != "" and s.inspecting == inspected, "reuse Activity inspection")
    screen_chord(s, 97, 4)
    require(s.panel == "activity" and s.inspecting == "" and labels(s, "Activity  /  2") == 1,
        "a second Activity starts at its root")
    press(s, "shapes")
    screen_key(s, 27, false)
    require(s.panel == "shapes" and s.inspecting == inspected and s.alternate < 0, "restore inspection")
    palette(s, "inspect calendar")
    screen_chord(s, 13, 4)
    require(s.panel == "shapes" and s.alternate >= 0 and s.inspecting == "atom-2", "a live atom opens in Activity")
    press(s, "close")
    require(s.inspecting == inspected and s.alternate < 0, "return to the first inspection")
    browser(s, "settings")
    press(s, "settings")
    perform_command(s, "category.shortcuts")
    require(s.tools.query == "settings", "Settings and category links reuse the active search")
    screen_chord(s, 115, 4)
    require(s.panel == "settings" and s.tools.category == "appearance" and labels(s, "Settings  /  2") == 1,
        "second Settings opens without an inherited search")
    screen_key(s, 27, false)
    require(s.tools.query == "settings" and s.tools.rows[s.tools.index].id == "settings", "restore selected shortcut")
    screen_key(s, 13, false)
    alt_press(s, "settings")
    require(s.tools.capturing == "settings" and s.alternate < 0, "an override cannot duplicate capture")
    screen_key(s, 27, false)
    perform_command(s, "category.storage")
    alt_press(s, "settings")
    screen_chord(s, 115, 4)
    require(s.alternate < 0 and s.tools.category == "storage" and s.cleanup_intent == "",
        "storage state stays single and unarmed")
    screen_key(s, 27, false)
    palette(s, "quit")
    screen_chord(s, 13, 4)
    require(s.panel == "commands" and not s.quit, "Alt+Enter cannot run an arbitrary command")
    screen_key(s, 27, false)
    browser(s, "place cpu")
    screen_key(s, 13, false)
    screen_chord(s, 96, 4)
    screen_key(s, 27, false)
    screen_chord(s, 96, 4)
    require(s.panel == "" and s.bindings.len() == 1, "a dormant command keeps its Alt shortcut")
    browser(s, "activity")
    press(s, "bind.activity")
    screen_chord(s, 115, 4)
    screen_key(s, 27, false)
    screen_chord(s, 115, 4)
    require(s.panel == "shapes" and s.inspecting == inspected and s.alternate < 0,
        "the user's exact Alt shortcut refocuses Activity instead of opening Settings")
end fn

fn permissions_hub()
    let s = new_screen()
    let book = current_book(s)
    let shield = key_rect(s, "permissions")
    require(shield.style == "glyph" and shield.y == 0 and not shield.selected, "one Permissions shield in the UNIBAR")
    press(s, "permissions")
    require(s.panel == "settings" and s.tools.category == "access" and key_rect(s, "permissions").selected
        and not s.access.visible and labels(s, "Unavailable") == 1, "open the hub without a consent request")
    require(key_rect(s, "permissions.agents").detail == "0 decisions" and key_rect(s, "permissions.workflows").detail == "0 active"
        and key_rect(s, "permissions.data").detail == "2 shapes" and key_rect(s, "permissions.settings").detail == "Shortcuts",
        "display current desk status and safe destinations")
    press(s, "permissions")
    alt_press(s, "permissions")
    require(s.panel == "settings" and s.tools.category == "access" and s.alternate < 0, "the hub stays single")
    press(s, "permissions.agents")
    require(s.panel == "activity" and labels(s, "Agents    /    0 decisions") == 1, "inspect recorded agent decisions")
    press(s, "permissions")
    press(s, "permissions.data")
    require(s.panel == "shapes", "inspect the current desk's data shapes")
    press(s, "permissions")
    press(s, "permissions.settings")
    require(s.tools.category == "shortcuts" and s.tools.capturing == "", "browse shortcuts without capture")
    press(s, "permissions")
    press(s, "permissions.workflows")
    require(s.panel == "" and book.lens.visible and ledger_length(s.metrics.policy) == 0
        and ledger_length(book.wires.policy) == 0, "show workflows without opening a link or granting access")
    install_packages(s, true, true, true)
    palette(s, "permissions")
    require(s.tools.rows[0].id == "category.access", "the palette reuses the Settings category")
    screen_chord(s, 13, 4)
    require(s.panel == "commands" and not s.access.visible, "an override cannot duplicate a permissions review")
    screen_key(s, 13, false)
    require(s.tools.category == "access" and key_rect(s, "access").detail == "Off" and not metrics_allowed(s.metrics),
        "an approved package starts off")
    screen_key(s, 112, false)
    require(s.access.visible and not metrics_allowed(s.metrics), "P opens the explicit Monitor prompt")
    screen_key(s, 13, false)
    require(not s.access.visible and s.tools.category == "access" and not metrics_allowed(s.metrics), "Keep off returns to the hub")
    press(s, "access")
    screen_key(s, 9, false)
    screen_key(s, 13, false)
    require(metrics_allowed(s.metrics) and key_rect(s, "access").detail == "This session"
        and labels(s, "This session") == 1, "the hub reflects a live session grant")
    press(s, "access")
    screen_key(s, 9, false)
    screen_key(s, 13, false)
    require(not metrics_allowed(s.metrics) and key_rect(s, "access").detail == "Off" and ledger_length(s.metrics.policy) == 2,
        "revocation updates the same row")
    browser(s, "monitor access")
    press(s, "bind.access")
    screen_chord(s, 108, 2)
    press(s, "permissions")
    screen_key(s, 112, false)
    require(not s.access.visible, "the previous access shortcut retired")
    screen_chord(s, 108, 2)
    require(s.access.visible and not metrics_allowed(s.metrics), "the remapped shortcut opens only the prompt")
    screen_key(s, 27, false)
    resize_screen(s, 320, 400)
    let mut bottom: i32 = 0
    for id in ["permissions.agents", "permissions.workflows", "permissions.data", "permissions.settings", "access"]
        let row = key_rect(s, id)
        require(row.y >= bottom and row.h > 0 and row.x >= 0 and row.x + row.w <= 1000 and row.y + row.h <= 1000,
            "permission rows fit the narrow display")
        bottom = row.y + row.h
    end for
end fn

fn main() -> i32
    permissions_hub()
    terminal_instances()
    system_instances()
    run_search()
    packages_and_profiles()
    settings_pages()
    storage_settings()
    remapping()
    authority()
    println("oculus commands smoke passed")
    return 0
end fn
