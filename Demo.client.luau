-- Roblox Studio LocalScript. See README for the ModuleScript placement.
local Library = require(game:GetService("ReplicatedStorage"):WaitForChild("ObsidianCustom"):WaitForChild("Library"))
local Window = Library:CreateWindow({
    Title = "GORILLA", Footer = "Obsidian Gorilla " .. Library.Version,
    SidebarCompacted = false, ShowCustomCursor = false,
    ToggleKeybind = Enum.KeyCode.RightShift,
})
local Tab = Window:AddTab("Main")
local Left = Tab:AddLeftGroupbox("Controls")
local Right = Tab:AddRightGroupbox("State")
local Label = Right:AddLabel("Enabled: false")
Left:AddCheckbox("StudioExampleEnabled", { Text = "Example toggle", Default = false })
Library.Toggles.StudioExampleEnabled:OnChanged(function(value)
    Label:SetText("Enabled: " .. tostring(value))
end)
Left:AddSlider("StudioExampleValue", { Text = "Value", Default = 50, Min = 0, Max = 100, Rounding = 0 })
Left:AddButton("Test notification", function() Library:Notify("Gorilla Studio example", 3) end)
Right:AddLabel("Open the top-bar settings button to change the interface.", true)
Right:AddLabel("Local file persistence is unavailable in a normal Studio LocalScript.", true)
Right:AddButton("Unload", function() Library:Unload() end)
Library:FinishInterfaceSetup()
