-- Spooky Prank Script v1.0 for Roblox (Delta Executor)
-- Raw URL (hypothetical): https://raw.githubusercontent.com/AnonUser123/SpookyPrankScript/main/spooky-v1.lua
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- GUI Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true

local ImageFrame = Instance.new("Frame")
ImageFrame.Size = UDim2.new(1, 0, 1, 0)
ImageFrame.Position = UDim2.new(0, 0, 0, 0)
ImageFrame.BackgroundTransparency = 1
ImageFrame.Visible = false
ImageFrame.Parent = ScreenGui

local SpookyImage = Instance.new("ImageLabel")
SpookyImage.Size = UDim2.new(1, 0, 1, 0)
SpookyImage.Position = UDim2.new(0, 0, 0, 0)
SpookyImage.BackgroundTransparency = 1
SpookyImage.ImageTransparency = 0
SpookyImage.Parent = ImageFrame

-- Sound Setup
local SpookySound = Instance.new("Sound")
SpookySound.Parent = ImageFrame
SpookySound.Volume = 10 -- Max volume for loud effect
SpookySound.Looped = false

-- Spooky Assets (Roblox Library IDs - Replace with your own)
local spookyImages = {
    "rbxassetid://183013791", -- Creepy face (example)
    "rbxassetid://183013808", -- Spooky skull (example)
    "rbxassetid://183013825"  -- Ghostly figure (example)
}
local spookySounds = {
    "rbxassetid://1838457617", -- Eerie scream (example)
    "rbxassetid://1838457621", -- Creepy laugh (example)
    "rbxassetid://1842803997"  -- Spooky ambience (example)
}

-- Status Label
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0.3, 0, 0.1, 0)
StatusLabel.Position = UDim2.new(0.35, 0, 0.9, 0)
StatusLabel.Text = "Status: Idle (Ctrl + J to toggle)"
StatusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
StatusLabel.BackgroundTransparency = 0.5
StatusLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
StatusLabel.TextScaled = true
StatusLabel.Font = Enum.Font.SourceSansBold
StatusLabel.Parent = ScreenGui

-- Randomize Image and Sound
local function setSpookyContent()
    local randomImage = spookyImages[math.random(1, #spookyImages)]
    local randomSound = spookySounds[math.random(1, #spookySounds)]
    SpookyImage.Image = randomImage
    SpookySound.SoundId = randomSound
    StatusLabel.Text = "Status: Loaded image " .. randomImage .. " and sound " .. randomSound
end

-- Toggle Prank
local isActive = false
local function togglePrank()
    isActive = not isActive
    if isActive then
        setSpookyContent()
        ImageFrame.Visible = true
        SpookySound:Play()
        StatusLabel.Text = "Status: Prank Active (Ctrl + J to hide)"
    else
        ImageFrame.Visible = false
        SpookySound:Stop()
        StatusLabel.Text = "Status: Prank Hidden (Ctrl + J to show)"
    end
end

-- Hotkey (Ctrl + J)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.J and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        togglePrank()
    end
end)

-- Anti-AFK
spawn(function()
    while wait(5) do
        game:GetService("VirtualUser"):CaptureController()
    end
end)

-- Initial Setup
setSpookyContent()
print("Spooky Prank Script v1.0 Loaded")
