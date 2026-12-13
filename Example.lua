-- Gorilla example: loads this fork and its matching addons.
local repo = "https://raw.githubusercontent.com/Cruise124/obsidian-gorilla/main/"

local function LoadModule(name, path)
    local source = game:HttpGet(repo .. path)
    local chunk, message = loadstring(source, "=" .. name)
    assert(chunk, name .. ": " .. tostring(message))
    local result = chunk()
    assert(type(result) == "table", name .. " did not return a module")
    return result
end

local Library = LoadModule("Library", "Library.lua")
local ThemeManager = LoadModule("ThemeManager", "addons/ThemeManager.lua")
local SaveManager = LoadModule("SaveManager", "addons/SaveManager.lua")
local Window = Library:CreateWindow({
    Title = "GORILLA", Footer = "Obsidian Gorilla " .. Library.Version,
    SidebarCompacted = false, ShowCustomCursor = false,
    ToggleKeybind = Enum.KeyCode.RightShift,
})
local Main = Window:AddTab("Main", "house")
local Settings = Window:AddTab("Settings", "settings")
local Controls = Main:AddLeftGroupbox("Controls")
local Result = Main:AddRightGroupbox("State")
local Status = Result:AddLabel("Enabled: false")
Controls:AddCheckbox("ExampleEnabled", { Text = "Example toggle", Default = false })
Library.Toggles.ExampleEnabled:OnChanged(function(value)
    Status:SetText("Enabled: " .. tostring(value))
end)
Controls:AddSlider("ExampleValue", { Text = "Value", Default = 50, Min = 0, Max = 100, Rounding = 0 })
Controls:AddDropdown("ExampleMode", { Text = "Mode", Values = { "Default", "Quiet", "Detailed" }, Default = "Default" })
Controls:AddButton("Test notification", function()
    Library:Notify({ Title = "Gorilla", Description = "This notification is also stored in history.", Time = 4 })
end)
Result:AddLabel("Use the top-bar settings button for appearance, animations and layout editing.", true)
Result:AddLabel("This example contains interface controls only.", true)

local Menu = Settings:AddRightGroupbox("Menu")
Menu:AddLabel("Menu key"):AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "Menu" })
Library.ToggleKeybind = Library.Options.MenuKeybind
Menu:AddButton("Unload", function() Library:Unload() end)

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
local Ignore = {
    "MenuKeybind", "ObsidianUI_Transparency", "ObsidianUI_PaletteCycle",
    "ObsidianUI_PalettePeriod", "ObsidianUI_AnimationSpeed", "ObsidianUI_SwipeDirection",
    "ObsidianUI_EditLayout", "ObsidianUI_RememberInterface",
}
for _, key in ipairs({ "ToggleWindow", "TabSwitch", "Groupbox", "Dropdown", "KeyPicker" }) do
    table.insert(Ignore, "ObsidianUI_Animation_" .. key)
end
for _, key in ipairs({ "BackgroundColor", "MainColor", "AccentColor", "OutlineColor", "FontColor" }) do
    table.insert(Ignore, "ObsidianUI_Cycle_" .. key)
end
SaveManager:SetIgnoreIndexes(Ignore)
ThemeManager:SetFolder("ObsidianGorilla")
SaveManager:SetFolder("ObsidianGorilla/Configs")
SaveManager:BuildConfigSection(Settings)
ThemeManager:ApplyToTab(Settings)

-- Call after all tabs/groups/default theme settings have been created.
-- ThemeManager also calls this automatically when its UI is ready.
Library:FinishInterfaceSetup()
