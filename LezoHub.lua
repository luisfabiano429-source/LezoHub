--// LEZO HUB FINAL (SPEED FIXO • SEM JUMP)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- CONFIG FIXA
local SPEED_VALUE = 27 -- velocidade mais suave e estável

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "LezoHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(420, 220)
main.Position = UDim2.fromScale(0.35, 0.35)
main.BackgroundColor3 = Color3.fromRGB(15,15,22)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,16)

local top = Instance.new("Frame", main)
top.Size = UDim2.new(1,0,0,45)
top.BackgroundColor3 = Color3.fromRGB(25,25,35)
top.BorderSizePixel = 0
Instance.new("UICorner", top).CornerRadius = UDim.new(0,16)

local title = Instance.new("TextLabel", top)
title.Size = UDim2.new(1,0,1,0)
title.Text = "Lezo Hub"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(255,80,80)
title.BackgroundTransparency = 1

local info = Instance.new("TextLabel", main)
info.Position = UDim2.new(0,0,0,70)
info.Size = UDim2.new(1,0,1,-70)
info.Text = "✔ Speed fixo\n✔ Sem deslizar\n✔ Não cai ao virar\n\nRightShift = Mostrar / Ocultar"
info.Font = Enum.Font.Gotham
info.TextSize = 14
info.TextColor3 = Color3.fromRGB(220,220,220)
info.BackgroundTransparency = 1
info.TextWrapped = true

-- APLICA FÍSICA (ANTI-SLIDE)
local function applyPhysics()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    root.CustomPhysicalProperties = PhysicalProperties.new(
        0.7, -- densidade
        1,   -- fricção alta (remove slide)
        0,
        1,
        0
    )
end

-- SPEED FIXO REAL (NÃO CAI AO VIRAR)
RunService.RenderStepped:Connect(function()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end

    hum.WalkSpeed = 16
    local dir = hum.MoveDirection

    if dir.Magnitude > 0 then
        local vel = dir.Unit * SPEED_VALUE
        root.AssemblyLinearVelocity = Vector3.new(
            vel.X,
            root.AssemblyLinearVelocity.Y,
            vel.Z
        )
    end
end)

-- Reaplica ao respawn
player.CharacterAdded:Connect(function()
    task.wait(0.2)
    applyPhysics()
end)

-- Toggle GUI
UIS.InputBegan:Connect(function(i,g)
    if not g and i.KeyCode == Enum.KeyCode.RightShift then
        main.Visible = not main.Visible
    end
end)

applyPhysics()
