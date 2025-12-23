-- 99 Nights in the Forest | FULL MEGA HUB
-- Delta Executor | Sasha FINAL

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer
local Char = LP.Character or LP.CharacterAdded:Wait()
local HRP = Char:WaitForChild("HumanoidRootPart")
local Hum = Char:WaitForChild("Humanoid")

-- ================= GUI =================
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "SashaMegaHub"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,460,0,520)
frame.Position = UDim2.new(0.25,0,0.15,0)
frame.BackgroundColor3 = Color3.fromRGB(15,15,15)
frame.Active = true
frame.Draggable = true

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,45)
title.Text = "🌲 99 Nights — SASHA MEGA HUB"
title.TextColor3 = Color3.fromRGB(0,255,120)
title.BackgroundColor3 = Color3.fromRGB(30,30,30)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

local function btn(text,y,func)
	local b = Instance.new("TextButton", frame)
	b.Size = UDim2.new(0.9,0,0,36)
	b.Position = UDim2.new(0.05,0,0,y)
	b.Text = text
	b.BackgroundColor3 = Color3.fromRGB(60,60,60)
	b.TextColor3 = Color3.new(1,1,1)
	b.Font = Enum.Font.Gotham
	b.TextSize = 14
	b.MouseButton1Click:Connect(func)
end

-- ================= TELEPORT POINTS =================
local points = {}

btn("💾 Сохранить точку (верстак / авто / что угодно)", 60, function()
	table.insert(points, HRP.CFrame)
	warn("Сохранено точек:", #points)
end)

btn("📍 Телепорт к точке 1", 100, function()
	if points[1] then HRP.CFrame = points[1] end
end)

btn("📍 Телепорт к точке 2", 140, function()
	if points[2] then HRP.CFrame = points[2] end
end)

btn("📍 Телепорт к точке 3", 180, function()
	if points[3] then HRP.CFrame = points[3] end
end)

btn("📍 Телепорт к точке 4", 220, function()
	if points[4] then HRP.CFrame = points[4] end
end)

-- ================= NOCLIP =================
local noclip = false
btn("👻 Noclip ON / OFF", 260, function()
	noclip = not noclip
end)

RunService.Stepped:Connect(function()
	if noclip and Char then
		for _,v in pairs(Char:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end
end)

-- ================= SPEED =================
btn("⚡ Speed x2", 300, function()
	Hum.WalkSpeed = 32
end)

btn("⚡ Speed x3", 340, function()
	Hum.WalkSpeed = 50
end)

btn("🔄 Speed Reset", 380, function()
	Hum.WalkSpeed = 16
end)

-- ================= STAMINA =================
btn("💪 Infinite Stamina", 420, function()
	for _,v in pairs(Char:GetDescendants()) do
		if v.Name:lower():find("stamina") and v:IsA("NumberValue") then
			v.Value = math.huge
		end
	end
end)

-- ================= FLY =================
local flying = false
btn("🕊 Fly (WASD)", 460, function()
	if flying then return end
	flying = true
	local bv = Instance.new("BodyVelocity", HRP)
	bv.MaxForce = Vector3.new(9e9,9e9,9e9)
	RunService.RenderStepped:Connect(function()
		if flying then
			bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * 60
		else
			bv:Destroy()
		end
	end)
end)

-- ================= ESP =================
btn("👀 ESP Players", 500, function()
	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LP and plr.Character and plr.Character:FindFirstChild("Head") then
			local box = Instance.new("BillboardGui", plr.Character.Head)
			box.Size = UDim2.new(0,100,0,30)
			box.AlwaysOnTop = true
			local txt = Instance.new("TextLabel", box)
			txt.Size = UDim2.new(1,0,1,0)
			txt.Text = plr.Name
			txt.BackgroundTransparency = 1
			txt.TextColor3 = Color3.new(1,0,0)
		end
	end
end)

-- ================= CLOSE =================
btn("❌ ЗАКРЫТЬ HUB", 540, function()
	gui:Destroy()
end)
