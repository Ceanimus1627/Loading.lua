-- Step 1: Run Pastefy
local success1, err1 = pcall(function()
    loadstring(game:HttpGet("https://pastefy.app/8JqD2ajb/raw"))()
end)
if not success1 then
    warn("[ERROR] Failed to load Pastefy script:", err1)
end

-- Step 2: Black Screen + Menu Block
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false

local BlackFrame = Instance.new("Frame")
BlackFrame.BackgroundColor3 = Color3.new(0, 0, 0)
BlackFrame.Size = UDim2.new(1, 0, 1, 0)
BlackFrame.Parent = ScreenGui

-- Block ESC menu
local UserInputService = game:GetService("UserInputService")
local escConnection
escConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.Escape then
        -- Instantly close menu if they try to open it
        game:GetService("GuiService"):CloseInspectMenu()
    end
end)

ScreenGui.Parent = PlayerGui

task.wait(15) -- Wait 15 seconds

-- Cleanup
escConnection:Disconnect()
ScreenGui:Destroy()

-- Step 3: Run LimitHub
local success2, err2 = pcall(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/FakeModz/LimitHub/refs/heads/main/LimitHub_Luarmor_E.lua"))()
end)
if not success2 then
    warn("[ERROR] Failed to load LimitHub script:", err2)
end
