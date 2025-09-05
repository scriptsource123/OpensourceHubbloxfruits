-- Created by ScriptSource

-- Anti-AFK
local VirtualUser = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
end)

-- Detect Sea
local placeId = game.PlaceId
local Sea = "Unknown"
if placeId == 2753915549 then
    Sea = "First Sea"
elseif placeId == 4442272183 then
    Sea = "Second Sea"
elseif placeId == 7449423635 then
    Sea = "Third Sea"
end

-- UI Library
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Tabs = Instance.new("Folder")

ScreenGui.Parent = game:GetService("CoreGui")
Frame.Size = UDim2.new(0, 300, 0, 400)
Frame.Position = UDim2.new(0.3, 0, 0.2, 0)
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Frame.Parent = ScreenGui
Frame.Active = true
Frame.Draggable = true

Title.Text = "ScriptSource Hub - "..Sea
Title.Size = UDim2.new(1,0,0,40)
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.BackgroundTransparency = 1
Title.Parent = Frame

Tabs.Parent = Frame

-- Helper to create buttons
local function createButton(name, text, posY, callback)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Text = text
    btn.Size = UDim2.new(1, -20, 0, 30)
    btn.Position = UDim2.new(0, 10, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(40,40,40)
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.Parent = Frame
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- Autofarm placeholder
createButton("Autofarm", "Start Autofarm", 60, function()
    print("Autofarm logic would run here for "..Sea)
    -- TODO: Add mob detection, quest start, attack loop
end)

-- Boss farm placeholder
createButton("BossFarm", "Start Boss Farm", 100, function()
    print("Boss farm logic would run here for "..Sea)
    -- TODO: Add boss teleport, attack loop
end)

-- Teleports placeholder
createButton("Teleport", "Teleport Menu", 140, function()
    print("Teleport menu would open here")
    -- TODO: Add teleport to islands / NPCs depending on Sea
end)

-- Auto stats placeholder
createButton("AutoStats", "Auto Stats", 180, function()
    print("Auto stats allocation would run here")
    -- TODO: Add stat point distribution
end)

-- Weapon selector placeholder
createButton("Weapon", "Weapon Selector", 220, function()
    print("Weapon selector would run here")
    -- TODO: Add equip weapon logic
end)

-- Notification
game.StarterGui:SetCore("SendNotification", {
    Title = "ScriptSource Hub",
    Text = "Loaded in "..Sea,
    Duration = 5
})
