--[[
	Vault UI example - OverTonight.xyz
	https://github.com/vornecc-pixel/Vault

	Run this in a Roblox executor (loadstring + game:HttpGet + writefile).
	It loads Vault.luau from GitHub and builds a demo window that uses every
	widget type, switches the accent colour, and opens the built-in theme
	and config panels.
]]

local VAULT_URL = "https://raw.githubusercontent.com/vornecc-pixel/Vault/main/Vault.luau"

local Vault = loadstring(game:HttpGet(VAULT_URL))()
assert(type(Vault) == "table" and Vault.Window, "Vault failed to load")

-- Config files go to <folder>/<name>.cfg. Use your own folder per script.
Vault:SetConfigFolder("vault_example")

-- Window -------------------------------------------------------------------
-- First argument is the title bar text; second is an optional UDim2 size.
local Win = Vault:Window("Vault > OverTonight.xyz")

Win:SetGameName("Vault Example")                 -- bottom bar, right side
Win:SetWatermarkText("Vault > OverTonight.xyz")  -- top-right watermark
Win:SetToggleButtonText("Vault")                 -- draggable show/hide button

-- Tabs ---------------------------------------------------------------------
local MainTab = Win:Tab("Main")
local LookTab = Win:Tab("Look")
local ConfigTab = Win:Tab("Configs")

-- Sections live in columns: "Left" (default), "Right" or "Full".
local general = MainTab:Section("General", "Left")
local values = MainTab:Section("Values", "Right")

-- Label: returns SetText / GetText / SetColor; also takes :ColorPicker / :Keybind
local status = general:Label({ Name = "Status: idle" })

-- Toggle: returns GetState() / Get() / Set(bool); chain :Keybind or :ColorPicker
local aimToggle = general:Toggle({
	Name = "Aim Assist",
	Default = false,
	Flag = "AimAssist", -- stored in Vault.Flags.AimAssist (configs use flags)
	Callback = function(on)
		status:SetText("Aim Assist: " .. (on and "on" or "off"))
		print("[vault example] Aim Assist =", on)
	end,
})
aimToggle:Keybind({ Default = Enum.KeyCode.RightShift }) -- click the box, press a key

-- Slider: whole numbers only; returns Get() / Set(value)
general:Slider({
	Name = "FOV",
	Min = 10,
	Max = 180,
	Default = 90,
	Flag = "FOV",
	Callback = function(value)
		print("[vault example] FOV =", value)
	end,
})

-- Dropdown: returns Get() / Set(value) / Refresh(newOptions)
local hitPart = general:Dropdown({
	Name = "Hit Part",
	Options = { "Head", "Torso", "Left Arm", "Right Arm" },
	Default = "Head",
	Flag = "HitPart",
	Callback = function(value)
		print("[vault example] Hit Part =", value)
	end,
})

-- TextBox: returns GetText() / SetText(text) / Set(text)
local nameBox = general:TextBox({
	Name = "Target",
	Placeholder = "Player name",
	Flag = "Target",
	Callback = function(text)
		print("[vault example] Target =", text)
	end,
})

general:Divider({})

-- Button: Callback fires on click; returns SetText(text)
general:Button({
	Name = "Print values",
	Callback = function()
		print("[vault example] Hit Part =", hitPart:Get(), "Target =", nameBox:GetText())
		Vault:Notification({ Text = "Values printed to console", Duration = 3 })
	end,
})

-- ColorPicker: returns Get() / Set(color)
values:ColorPicker({
	Name = "Accent Color",
	Default = Vault.Theme.Accent,
	Flag = "AccentColor",
	Callback = function(color)
		Vault.Theme.Accent = color
		Vault:UpdateTheme()
	end,
})

-- Toggle with a compact colour swatch on the same row
local boxToggle = values:Toggle({ Name = "Box", Default = true, Flag = "Box" })
boxToggle:ColorPicker({
	Default = Color3.fromRGB(255, 90, 140),
	Callback = function(color)
		print("[vault example] Box color =", color)
	end,
})

-- Changing the UI ----------------------------------------------------------
-- Theme is a plain table: change a field, then call Vault:UpdateTheme().
local tweak = LookTab:Section("Theme", "Left")

tweak:Button({
	Name = "Crimson accent",
	Callback = function()
		Vault.Theme.Accent = Color3.fromRGB(220, 40, 60)
		Vault:UpdateTheme()
	end,
})

tweak:Button({
	Name = "Violet accent",
	Callback = function()
		Vault.Theme.Accent = Color3.fromRGB(200, 68, 240)
		Vault:UpdateTheme()
	end,
})

tweak:Button({
	Name = "Reset labels",
	Callback = function()
		Win:SetGameName("Vault Example")
		Win:SetWatermarkText("Vault > OverTonight.xyz")
		Win:SetToggleButtonText("Vault")
	end,
})

-- Built-in editors:
-- Look:Themes    -> colour picker for every Vault.Theme slot
-- Configs:Configs -> Save / Load / Delete of Vault.Theme + every Vault.Flags widget
LookTab:Themes("Right")
ConfigTab:Configs("Left", "vault_example")

Vault:Notification({ Text = "Vault loaded - OverTonight.xyz", Duration = 4 })
