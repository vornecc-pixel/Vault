# Vault > OverTonight.xyz

Single-file Roblox UI library (rebranded from Lunex V2): draggable window, tabs, sections,
toggles, sliders, dropdowns, text boxes, color pickers, keybinds, notifications, a built-in
theme editor and a config save/load panel.

| File | What it is |
| --- | --- |
| `Vault.luau` | the whole library (one file, returns the `Vault` table) |
| `example.luau` | working demo menu: every widget + how to change the UI |
| `README.md` | this reference |

## Load

Raw URL:

```
https://raw.githubusercontent.com/vornecc-pixel/Vault/main/Vault.luau
```

Executor script:

```lua
local Vault = loadstring(game:HttpGet("https://raw.githubusercontent.com/vornecc-pixel/Vault/main/Vault.luau"))()
```

Or paste `Vault.luau` above your code and use the returned table directly (no `loadstring`).

## Quick start

```lua
local Vault = loadstring(game:HttpGet("https://raw.githubusercontent.com/vornecc-pixel/Vault/main/Vault.luau"))()

Vault:SetConfigFolder("my_script") -- configs are written to <folder>/<name>.cfg

local Win = Vault:Window("Vault > OverTonight.xyz")
local Tab = Win:Tab("Main")
local Sec = Tab:Section("General", "Left")

Sec:Toggle({
	Name = "Enabled",
	Default = true,
	Callback = function(on) print("Enabled", on) end,
})

Sec:Slider({
	Name = "FOV",
	Min = 10,
	Max = 180,
	Default = 90,
	Callback = function(v) print("FOV", v) end,
})

Vault:Notification({ Text = "Vault loaded", Duration = 3 })
```

## Widgets

Every section (`Tab:Section(name, side)`) accepts widgets. `side` is `"Left"` (default),
`"Right"` or `"Full"`. Options with a `Flag` are stored in `Vault.Flags[flag]` (defaults to
`Name`); the config panel saves and restores `Vault.Theme` plus every flag.

| Call | Options | Returns |
| --- | --- | --- |
| `Sec:Label(o)` | `Name`, `Color`, `Center`, `Height` | `:SetText(s)`, `:GetText()`, `:SetColor(c)`, `:ColorPicker(o)`, `:Keybind(o)` |
| `Sec:Divider(o)` | `Spacing`, `Thickness`, `Color` | `:SetColor(c)`, `:SetVisible(b)` |
| `Sec:Button(o)` | `Name`, `Callback` | `:SetText(s)` |
| `Sec:TextBox(o)` | `Name`, `Placeholder`, `Default`, `Callback`, `Flag` | `:GetText()`, `:SetText(s)`, `:Set(s)` |
| `Sec:Toggle(o)` | `Name`, `Default`, `Callback`, `Flag` | `:GetState()`, `:Get()`, `:Set(b)`, `:Keybind({ Default, Callback })`, `:ColorPicker({ Default, Callback })` |
| `Sec:Slider(o)` | `Name`, `Min`, `Max`, `Default`, `Callback`, `Flag` | `:Get()`, `:Set(v)` (whole numbers) |
| `Sec:Dropdown(o)` | `Name`, `Options`, `Default`, `Callback`, `Flag` | `:Get()`, `:Set(v)`, `:Refresh(newOptions)` |
| `Sec:ColorPicker(o)` | `Name`, `Default`, `Callback`, `Flag` | `:Get()`, `:Set(color)` |

Advanced widgets also in the file: `Sec:MultiDropdown(o)` and `Sec:PlayerList(o)`.

### Window and tab methods

| Call | What it does |
| --- | --- |
| `Vault:Window(title, size?)` | creates the window; `size` is a `UDim2` (default `620x460`) |
| `Win:Tab(name)` | adds a tab and returns it |
| `Win:SetGameName(text)` | bottom bar, right side |
| `Win:SetWatermarkText(text)` | top-right watermark text (resizes to fit) |
| `Win:SetWatermarkVisible(bool)` | show / hide the watermark |
| `Win:SetToggleButtonText(text)` | text on the draggable show/hide button |
| `Tab:Section(name, side?)` | adds a section (`"Left"`, `"Right"`, `"Full"`) |
| `Tab:Themes(side?)` | built-in editor for every colour in `Vault.Theme` |
| `Tab:Configs(side?, folder?)` | built-in Save / Load / Delete config panel |
| `Vault:Notification({ Text, Duration })` | toast on the right side |
| `Vault:UpdateTheme()` | re-applies `Vault.Theme` after you change colours |

## Changing the UI

Brand and labels:

```lua
local Win = Vault:Window("Vault > OverTonight.xyz") -- title bar text
Win:SetGameName("My Script")                         -- bottom-right label
Win:SetWatermarkText("Vault > OverTonight.xyz")      -- top-right watermark
Win:SetToggleButtonText("Vault")                     -- show/hide button text
```

Theme colours (plain table, then `UpdateTheme`):

```lua
Vault.Theme.Accent = Color3.fromRGB(220, 40, 60)
Vault:UpdateTheme()
```

| `Vault.Theme` key | Used for |
| --- | --- |
| `Accent` | toggles, slider fill, active tab underline, watermark accent |
| `Background` | title bar, content area, buttons, bottom bar |
| `DarkBackground` | window body, section frames, pickers |
| `SectionBackground` | toggle boxes (off), dropdown boxes, slider tracks |
| `HeaderBar` | section headers |
| `Text` / `InactiveText` | active text / dimmed text |
| `Outline` / `Inline` | outer and inner 1 px borders |

Easier: drop `Tab:Themes("Right")` into a tab for a colour picker on every slot.

Config folder:

```lua
Vault:SetConfigFolder("my_script") -- then Tab:Configs("Left") saves to my_script/<name>.cfg
```

Brand metadata on the library table: `Vault.Name` (`"Vault"`), `Vault.Brand`
(`"Vault > OverTonight.xyz"`), `Vault.Site` (`"OverTonight.xyz"`).

## Requirements

- Executor with `loadstring`, `game:HttpGet`, `gethui` (or `CoreGui`), and the file API
  (`writefile`, `isfile`, `listfiles`, `makefolder`, `delfile`, `getcustomasset`).
- The library downloads the Proggy font on first load from
  `https://raw.githubusercontent.com/OxygenClub/Random-LUAS/main/Proggy.txt` and caches it as
  `Proggy.ttf` / `Proggy.json`; if that fails it falls back to `Enum.Font.Code`.

## Example

`example.luau` is a complete demo: it loads Vault from GitHub, builds three tabs, wires every
widget, switches accents, and shows the built-in theme and config panels.
