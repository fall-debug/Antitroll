-- AntiStalker-Troll.lua (Mini Mobile Edition)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local TargetPlayer = nil
local AutoEvade = false
local ModeTroll = "NONE" -- "ORBIT" atau "HEADSIT"

local Gui = Instance.new("ScreenGui")
Gui.Name = "AntiStalkerMini"
Gui.ResetOnSpawn = false
Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 210, 0, 145)
Frame.Position = UDim2.new(0.03, 0, 0.4, 0)
Frame.BackgroundColor3 = Color3.fromRGB(15, 18, 22)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = Gui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)

local Stroke = Instance.new("UIStroke", Frame)
Stroke.Color = Color3.fromRGB(0, 255, 150)
Stroke.Thickness = 1.5

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 26)
Title.BackgroundTransparency = 1
Title.Text = "ANTI-STALKER RADAR"
Title.TextColor3 = Color3.fromRGB(0, 255, 150)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.Parent = Frame

local Input = Instance.new("TextBox")
Input.Size = UDim2.new(0.9, 0, 0, 26)
Input.Position = UDim2.new(0.05, 0, 0, 28)
Input.BackgroundColor3 = Color3.fromRGB(25, 30, 36)
Input.PlaceholderText = "Ketik awal nama temen..."
Input.Text = ""
Input.TextColor3 = Color3.new(1, 1, 1)
Input.Font = Enum.Font.Gotham
Input.TextSize = 11
Input.Parent = Frame
Instance.new("UICorner", Input).CornerRadius = UDim.new(0, 6)

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 18)
Status.Position = UDim2.new(0, 0, 0, 56)
Status.BackgroundTransparency = 1
Status.Text = "Target: Belum dipilih"
Status.TextColor3 = Color3.fromRGB(180, 180, 180)
Status.Font = Enum.Font.Gotham
Status.TextSize = 10
Status.Parent = Frame

Input.FocusLost:Connect(function()
    local q = Input.Text:lower()
    if q == "" then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and (p.Name:lower():sub(1, #q) == q or p.DisplayName:lower():sub(1, #q) == q) then
            TargetPlayer = p
            Status.Text = "Target: " .. p.Name
            Status.TextColor3 = Color3.fromRGB(0, 255, 150)
            return
        end
    end
    Status.Text = "Target gak ketemu!"
end)

local function makeBtn(txt, pos, cb)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.43, 0, 0, 26)
    b.Position = pos
    b.BackgroundColor3 = Color3.fromRGB(30, 36, 44)
    b.Text = txt
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.Parent = Frame
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function() cb(b) end)
    return b
end

makeBtn("Kabur: OFF", UDim2.new(0.05, 0, 0, 78), function(b)
    AutoEvade = not AutoEvade
    b.Text = AutoEvade and "Kabur: ON" or "Kabur: OFF"
    b.BackgroundColor3 = AutoEvade and Color3.fromRGB(0, 170, 90) or Color3.fromRGB(30, 36, 44)
end)

makeBtn("Headsit", UDim2.new(0.52, 0, 0, 78), function(b)
    ModeTroll = (ModeTroll == "HEADSIT") and "NONE" or "HEADSIT"
    b.BackgroundColor3 = (ModeTroll == "HEADSIT") and Color3.fromRGB(220, 60, 80) or Color3.fromRGB(30, 36, 44)
end)

makeBtn("Orbit Gila", UDim2.new(0.05, 0, 0, 110), function(b)
    ModeTroll = (ModeTroll == "ORBIT") and "NONE" or "ORBIT"
    b.BackgroundColor3 = (ModeTroll == "ORBIT") and Color3.fromRGB(220, 60, 80) or Color3.fromRGB(30, 36, 44)
end)

makeBtn("Tutup UI", UDim2.new(0.52, 0, 0, 110), function()
    Gui:Destroy()
end)

local angle = 0
RunService.Heartbeat:Connect(function(dt)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp or not TargetPlayer or not TargetPlayer.Character then return end

    local tHRP = TargetPlayer.Character:FindFirstChild("HumanoidRootPart")
    local tHead = TargetPlayer.Character:FindFirstChild("Head")
    if not tHRP then return end

    if AutoEvade and (tHRP.Position - hrp.Position).Magnitude < 18 then
        hrp.CFrame = tHRP.CFrame * CFrame.new(math.random(-25, 25), 18, 35)
    end

    if ModeTroll == "HEADSIT" and tHead then
        hrp.CFrame = tHead.CFrame * CFrame.new(0, 1.8, 0)
        hrp.AssemblyLinearVelocity = Vector3.zero
    elseif ModeTroll == "ORBIT" then
        angle = angle + (dt * 12)
        hrp.CFrame = CFrame.new(tHRP.Position + Vector3.new(math.cos(angle) * 5, 1, math.sin(angle) * 5), tHRP.Position)
    end
end)
