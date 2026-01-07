-- Catch A Monster | NH Boss Hub + Tọa độ góc phải
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- TỌA ĐỘ CỐ ĐỊNH
local FlaragonPos    = Vector3.new(-5.1, -116.4, -1492.8)
local GodzillaPos    = Vector3.new(-2322.0, 36.8, -1382.1)
local ShakeKnightPos = Vector3.new(2942.0, -44.5, 1865.9)

-- ===== FIND BOSSES =====
local function IsBoss(model)
    if not model:IsA("Model") then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    local hrp = model:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return false end
    if hum.MaxHealth and hum.MaxHealth >= 100000 then
        return true
    end
    return false
end

local function FindBossByName(keywords)
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("Model") and IsBoss(v) then
            local n = v.Name:lower()
            for _,k in pairs(keywords) do
                if n:find(k) then
                    return v.HumanoidRootPart
                end
            end
        end
    end
end

local function FindFlaragon()   return FindBossByName({"flaragon","dragon","flare"}) end
local function FindGodzilla()   return FindBossByName({"godzilla","glaza","mount"}) end
local function FindShakeKnight() return FindBossByName({"shake","knight"}) end

-- ===== TELE FUNCTIONS =====
local function TeleToBoss(bossHRP, fallbackPos)
    if bossHRP then
        hrp.CFrame = bossHRP.CFrame * CFrame.new(0,0,10)
    else
        hrp.CFrame = CFrame.new(fallbackPos + Vector3.new(0,5,0))
    end
end

-- ===== GUI HUB =====
local gui = Instance.new("ScreenGui", game.CoreGui)

local hub = Instance.new("Frame", gui)
hub.Size = UDim2.new(0,300,0,320)
hub.Position = UDim2.new(0.05,0,0.3,0)
hub.BackgroundColor3 = Color3.fromRGB(25,25,25)
hub.Active = true
hub.Draggable = true
Instance.new("UICorner", hub).CornerRadius = UDim.new(0,14)

-- FLARAGON
local fBtn = Instance.new("TextButton", hub)
fBtn.Size = UDim2.new(0.9,0,0,50)
fBtn.Position = UDim2.new(0.05,0,0.05,0)
fBtn.Text = "🐉 TELE FLARAGON"
fBtn.TextScaled = true
fBtn.BackgroundColor3 = Color3.fromRGB(180,60,60)
fBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", fBtn).CornerRadius = UDim.new(0,12)
fBtn.MouseButton1Click:Connect(function()
    TeleToBoss(FindFlaragon(), FlaragonPos)
end)

-- GODZILLA
local gBtn = Instance.new("TextButton", hub)
gBtn.Size = UDim2.new(0.9,0,0,50)
gBtn.Position = UDim2.new(0.05,0,0.28,0)
gBtn.Text = "🦖 TELE GODZILLA"
gBtn.TextScaled = true
gBtn.BackgroundColor3 = Color3.fromRGB(80,120,160)
gBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", gBtn).CornerRadius = UDim.new(0,12)
gBtn.MouseButton1Click:Connect(function()
    TeleToBoss(FindGodzilla(), GodzillaPos)
end)

-- SHAKEKNIGHT
local sBtn = Instance.new("TextButton", hub)
sBtn.Size = UDim2.new(0.9,0,0,50)
sBtn.Position = UDim2.new(0.05,0,0.51,0)
sBtn.Text = "⚔️ TELE SHAKEKNIGHT"
sBtn.TextScaled = true
sBtn.BackgroundColor3 = Color3.fromRGB(120,120,160)
sBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", sBtn).CornerRadius = UDim.new(0,12)
sBtn.MouseButton1Click:Connect(function()
    TeleToBoss(FindShakeKnight(), ShakeKnightPos)
end)

-- JOIN SERVER ÍT NGƯỜI NÚT
local joinBtn = Instance.new("TextButton", hub)
joinBtn.Size = UDim2.new(0.9,0,0,50)
joinBtn.Position = UDim2.new(0.05,0,0.74,0)
joinBtn.Text = "🌐 JOIN SERVER ÍT NGƯỜI"
joinBtn.TextScaled = true
joinBtn.BackgroundColor3 = Color3.fromRGB(200,150,50)
joinBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", joinBtn).CornerRadius = UDim.new(0,12)
joinBtn.MouseButton1Click:Connect(function()
    local PlaceId = game.PlaceId
    local success, data = pcall(function()
        return HttpService:HttpGet("https://games.roblox.com/v1/games/"..PlaceId.."/servers/Public?sortOrder=Asc&limit=100")
    end)
    if success and data then
        local json = HttpService:JSONDecode(data)
        if json and json.data then
            for _,v in pairs(json.data) do
                local maxPlayers = v.maxPlayers or 0
                local playing = v.playing or 0
                local id = v.id
                if id and playing < maxPlayers then
                    TeleportService:TeleportToPlaceInstance(PlaceId, id, Players.LocalPlayer)
                    break
                end
            end
        end
    end
end)

-- LOGO TOGGLE HUB
local logo = Instance.new("TextButton", gui)
logo.Size = UDim2.new(0,60,0,60)
logo.Position = UDim2.new(0.02,0,0.25,0)
logo.Text = "NH"
logo.Font = Enum.Font.GothamBlack
logo.TextScaled = true
logo.BackgroundColor3 = Color3.fromRGB(180,60,90)
logo.TextColor3 = Color3.new(1,1,1)
logo.Active = true
logo.Draggable = true
Instance.new("UICorner", logo).CornerRadius = UDim.new(1,0)

local open = true
logo.MouseButton1Click:Connect(function()
	open = not open
	hub.Visible = open
end)

-- ===== TOẠ ĐỘ LIVE KÉO ĐƯỢC (GÓC PHẢI) =====
local coordGui = Instance.new("ScreenGui", game.CoreGui)
coordGui.Name = "CoordLiveGUI"

local coordText = Instance.new("TextLabel", coordGui)
coordText.Size = UDim2.new(0, 160, 0, 26)
coordText.Position = UDim2.new(0.78,0,0.05,0) -- góc phải
coordText.BackgroundTransparency = 1
coordText.TextColor3 = Color3.fromRGB(0,0,0)
coordText.Font = Enum.Font.Code
coordText.TextSize = 16
coordText.TextXAlignment = Enum.TextXAlignment.Left
coordText.TextYAlignment = Enum.TextYAlignment.Top
coordText.Text = "0 / 0 / 0"

-- Update tọa độ
RunService.RenderStepped:Connect(function()
	local char = player.Character
	if char and char:FindFirstChild("HumanoidRootPart") then
		local p = char.HumanoidRootPart.Position
		coordText.Text = string.format("%.1f / %.1f / %.1f", p.X, p.Y, p.Z)
	end
end)

-- Drag tọa độ
local dragging = false
local dragStart
local startPos

coordText.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch
	or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = coordText.Position
	end
end)

coordText.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch
	or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.Touch
	or input.UserInputType == Enum.UserInputType.MouseMovement) then
		local delta = input.Position - dragStart
		coordText.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)
