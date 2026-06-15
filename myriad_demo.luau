local MyriadUI = require(script.Parent:WaitForChild("MyriadUI"))

local ui = MyriadUI.new("Myriad Demo", {
    Size = UDim2.fromOffset(820, 560),
    Position = UDim2.fromOffset(150, 80),
})

local pMain = ui.Pages[1].Id
local pInfo = ui.Pages[2].Id
local pSettings = ui.Pages[3].Id

ui:AddPage("Controls", "rbxassetid://127198494730912")
local pControls = ui.Pages[4].Id

ui:AddPage("Notifications", "rbxassetid://89160897049902")
local pNotifs = ui.Pages[5].Id

-- ===== STANDARDS PAGE =====
ui:AddSection(pMain, "Welcome")
ui:AddLabel(pMain, "Myriad UI Library - Full Feature Demo")
ui:AddLabel(pMain, "Explore all UI elements below.")

ui:AddSection(pMain, "Buttons")
ui:AddButton(pMain, "Say Hello", function()
    print("Hello from Myriad UI!")
end)
ui:AddButton(pMain, "Print Time", function()
    print("Current time:", os.time())
end)

ui:AddSection(pMain, "Toggles")
local togState
togState = ui:AddToggle(pMain, "Enable Feature", true, function(state)
    print("Feature toggled:", state)
end)
ui:AddButton(pMain, "Toggle via code", function()
    togState:Set(not togState:Get())
end)

ui:AddSection(pMain, "Sliders")
ui:AddSlider(pMain, "Volume", 0, 100, 50, "%", function(val)
    print("Volume set to:", val)
end)
ui:AddSlider(pMain, "Sensitivity", 0.1, 5, 1, "x", function(val)
    print("Sensitivity set to:", val)
end)

-- ===== INFO PAGE =====
ui:AddSection(pInfo, "About")
ui:AddLabel(pInfo, "MyriadUI v1.0")
ui:AddLabel(pInfo, "A macOS-style UI library for Roblox executors.")
ui:AddLabel(pInfo, "Built with Luau in 2025.")

ui:AddSection(pInfo, "Text Input")
ui:AddTextBox(pInfo, "Username", "Enter username...", function(text)
    print("Username entered:", text)
end)
ui:AddTextBox(pInfo, "API Key", "Enter key...", function(text)
    print("API Key entered:", text)
end)

-- ===== SETTINGS PAGE =====
ui:AddSection(pSettings, "Appearance")
ui:AddDropdown(pSettings, "Theme", {"Dark", "Light", "System"}, "Dark", function(opt)
    print("Theme selected:", opt)
end)

ui:AddSection(pSettings, "Display")
ui:AddToggle(pSettings, "Show Grid", true, function(state)
    print("Grid:", state)
end)
ui:AddToggle(pSettings, "Dark Mode", true, function(state)
    print("Dark Mode:", state)
end)
ui:AddSlider(pSettings, "Opacity", 0, 100, 100, "%", function(val)
    print("Opacity:", val)
end)

ui:AddSection(pSettings, "Advanced")
ui:AddButton(pSettings, "Reset Settings", function()
    print("Settings reset!")
end)
ui:AddButton(pSettings, "Clear Cache", function()
    print("Cache cleared!")
end)

-- ===== CONTROLS PAGE =====
ui:AddSection(pControls, "All Controls Demo")
ui:AddLabel(pControls, "Button section:")
ui:AddButton(pControls, "Execute", function()
    ui:AddNotification("Executed", "Script ran successfully.", 3, "success")
end)
ui:AddButton(pControls, "Stop", function()
    ui:AddNotification("Stopped", "Process terminated.", 3, "error")
end)

ui:AddLabel(pControls, "Text box:")
local tb = ui:AddTextBox(pControls, "Command", "Type a command...", function(text)
    print("Command:", text)
end)

ui:AddLabel(pControls, "Toggle:")
ui:AddToggle(pControls, "Auto-execute", false, function(state)
    print("Auto-execute:", state)
end)

ui:AddLabel(pControls, "Slider:")
ui:AddSlider(pControls, "Speed", 0, 200, 100, "px/s", function(val)
    print("Speed:", val)
end)

ui:AddLabel(pControls, "Dropdown:")
ui:AddDropdown(pControls, "Mode", {"Normal", "Turbo", "Stealth"}, "Normal", function(opt)
    print("Mode:", opt)
end)

-- ===== NOTIFICATIONS PAGE =====
ui:AddSection(pNotifs, "Notification Types")
ui:AddButton(pNotifs, "Info Notification", function()
    ui:AddNotification("Info Title", "This is an informational message.", 4, "info")
end)
ui:AddButton(pNotifs, "Success Notification", function()
    ui:AddNotification("Success!", "Operation completed successfully.", 4, "success")
end)
ui:AddButton(pNotifs, "Warning Notification", function()
    ui:AddNotification("Warning", "Something needs attention.", 4, "warning")
end)
ui:AddButton(pNotifs, "Error Notification", function()
    ui:AddNotification("Error", "Something went wrong.", 4, "error")
end)
ui:AddButton(pNotifs, "All At Once", function()
    ui:AddNotification("Test 1", "First notification.", 3, "info")
    task.wait(0.5)
    ui:AddNotification("Test 2", "Second notification.", 3, "success")
    task.wait(0.5)
    ui:AddNotification("Test 3", "Third notification.", 3, "warning")
end)

ui:AddSection(pNotifs, "Custom")
ui:AddTextBox(pNotifs, "Custom Title", "Enter title...", function(title)
    _G._notifTitle = title
end)
ui:AddTextBox(pNotifs, "Custom Message", "Enter message...", function(msg)
    _G._notifMsg = msg
end)
ui:AddButton(pNotifs, "Show Custom Notification", function()
    ui:AddNotification(_G._notifTitle or "Custom", _G._notifMsg or "No message set.", 4, "info")
end)

print("Myriad Demo UI loaded successfully!")
