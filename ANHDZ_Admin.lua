local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

local gui = Instance.new("ScreenGui")
gui.Name = "ANHDZ"
gui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,300,0,450)
frame.Position = UDim2.new(0.65,0,0.2,0)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,50)
title.Text = "ANHDZ"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(15,15,15)
title.Parent = frame

local function button(text,y,func)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.9,0,0,45)
	b.Position = UDim2.new(0.05,0,0,y)
	b.Text = text
	b.TextScaled = true
	b.BackgroundColor3 = Color3.fromRGB(45,45,45)
	b.TextColor3 = Color3.new(1,1,1)
	b.Parent = frame
	b.MouseButton1Click:Connect(func)
end

button("WALK SPEED",70,function()
	hum.WalkSpeed = 80
end)

button("RESET SPEED",125,function()
	hum.WalkSpeed = 16
end)

button("FLY",180,function()
	local root = char:FindFirstChild("HumanoidRootPart")
	if root then
		local bv = Instance.new("BodyVelocity")
		bv.Name="ANHDZ_FLY"
		bv.MaxForce=Vector3.new(999999,999999,999999)
		bv.Velocity=Vector3.new(0,50,0)
		bv.Parent=root
	end
end)

button("UNFLY",235,function()
	local root = char:FindFirstChild("HumanoidRootPart")
	if root then
		for _,v in pairs(root:GetChildren()) do
			if v.Name=="ANHDZ_FLY" then
				v:Destroy()
			end
		end
	end
end)

local noclip=false

button("NOCLIP",290,function()
	noclip=true
end)

button("UN NOCLIP",345,function()
	noclip=false
end)

game:GetService("RunService").Stepped:Connect(function()
	if noclip then
		for _,v in pairs(char:GetChildren()) do
			if v:IsA("BasePart") then
				v.CanCollide=false
			end
		end
	end
end)

local toggle = Instance.new("TextButton")
toggle.Size=UDim2.new(0,90,0,50)
toggle.Position=UDim2.new(0.05,0,0.5,0)
toggle.Text="ANHDZ"
toggle.TextScaled=true
toggle.BackgroundColor3=Color3.fromRGB(20,20,20)
toggle.TextColor3=Color3.new(1,1,1)
toggle.Parent=gui

local open=true

toggle.MouseButton1Click:Connect(function()
	open=not open
	frame.Visible=open
	if open then
		toggle.Text="ANHDZ"
	else
		toggle.Text="OPEN"
	end
end)
