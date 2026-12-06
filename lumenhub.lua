--======================================================================
--  Lumen Hub – Auto‑Typing Script (Delta Executor / Roblox)
--  Author: ChatGPT
--  Date: 2026‑12‑05
--
--  Features:
--      • Frosty‑style background UI
--      • Auto‑On / Auto‑Off toggle button
--      • Fast‑Answer toggle button
--      • Auto‑typing of the longest word (“verylongword”)
--      • Debug prints for every state change and typing action
--======================================================================

-- ---------- 1️⃣ Services ----------
local Players          = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace        = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager") -- Delta global

-- ---------- 2️⃣ UI Creation ----------
local function CreateUI()
    local screen = Instance.new("ScreenGui")
    screen.Name = "LumenHubUI"
    screen.Parent = Players.LocalPlayer.PlayerGui

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    bg.BackgroundTransparency = 0.4
    bg.Parent = screen

    local title = Instance.new("TextLabel")
    title.Text = "Lumen Hub"
    title.Font = Enum.Font.Code
    title.TextSize = 24
    title.TextColor3 = Color3.new(0.7, 0.7, 1)
    title.BackgroundTransparency = 1
    title.Position = UDim2.new(0.5, -50, 0.1, 0)
    title.Size = UDim2.new(0, 100, 0, 30)
    title.Parent = screen

    local autoBtn = Instance.new("TextButton")
    autoBtn.Name = "AutoBtn"
    autoBtn.Text = "Auto Off"
    autoBtn.Size = UDim2.new(0.2, 0, 0.1, 0)
    autoBtn.Position = UDim2.new(0.35, 0, 0.4, 0)
    autoBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    autoBtn.TextColor3 = Color3.new(1, 1, 1)
    autoBtn.Parent = screen

    local fastBtn = Instance.new("TextButton")
    fastBtn.Name = "FastBtn"
    fastBtn.Text = "Fast Off"
    fastBtn.Size = UDim2.new(0.2, 0, 0.1, 0)
    fastBtn.Position = UDim2.new(0.45, 0, 0.4, 0)
    fastBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    fastBtn.TextColor3 = Color3.new(1, 1, 1)
    fastBtn.Parent = screen

    return screen, autoBtn, fastBtn
end

-- ---------- 3️⃣ Global State ----------
local autoOn = false
local fastAnswer = false

-- ---------- 4️⃣ Auto‑Typing Logic ----------
local function AutoType()
    local word = "verylongword"
    for i = 1, #word do
        VirtualInputManager:SendKeys(word:sub(i, i))
        wait(0.05)  -- 50 ms between keystrokes
    end
    print("[LumenHub] Auto typing finished: " .. word)
end

-- ---------- 5️⃣ Button Handlers ----------
local function ToggleAuto()
    autoOn = not autoOn
    local btn = Players.LocalPlayer.PlayerGui.LumenHubUI.AutoBtn
    if autoOn then
        btn.Text = "Auto On"
        print("[LumenHub] Auto On")
    else
        btn.Text = "Auto Off"
        print("[LumenHub] Auto Off")
    end
end

local function ToggleFast()
    fastAnswer = not fastAnswer
    local btn = Players.LocalPlayer.PlayerGui.LumenHubUI.FastBtn
    if fastAnswer then
        btn.Text = "Fast On"
        print("[LumenHub] Fast Answer On")
    else
        btn.Text = "Fast Off"
        print("[LumenHub] Fast Answer Off")
    end
end

-- ---------- 6️⃣ Connect Buttons ----------
local screen, autoBtn, fastBtn = CreateUI()
autoBtn.MouseButton1Click:Connect(ToggleAuto)
fastBtn.MouseButton1Click:Connect(ToggleFast)

-- ---------- 7️⃣ Main Loop ----------
while true do
    if autoOn then
        print("[LumenHub] Auto typing triggered")
        AutoType()
    end
    if fastAnswer then
        print("[LumenHub] Fast answer typing triggered")
        AutoType()
    end
    wait(1)  -- 1 s pause between cycles
end
