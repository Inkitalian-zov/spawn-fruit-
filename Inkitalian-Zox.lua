
-- INKITALIAN ZOX
-- Neon Fruit GUI

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "InkitalianZox"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 190)
main.Position = UDim2.new(0.5, -150, 0.5, -95)
main.BackgroundColor3 = Color3.fromRGB(20, 15, 35)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 15)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(170, 70, 255)
stroke.Thickness = 2
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "INKITALIAN ZOX"
title.TextColor3 = Color3.fromRGB(190, 100, 255)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = main

local input = Instance.new("TextBox")
input.Size = UDim2.new(0.85, 0, 0, 42)
input.Position = UDim2.new(0.075, 0, 0.35, 0)
input.BackgroundColor3 = Color3.fromRGB(40, 35, 55)
input.PlaceholderText = "Enter fruit..."
input.Text = ""
input.TextColor3 = Color3.new(1,1,1)
input.TextSize = 17
input.Font = Enum.Font.GothamBold
input.Parent = main

Instance.new("UICorner", input).CornerRadius = UDim.new(0, 9)

local spawn = Instance.new("TextButton")
spawn.Size = UDim2.new(0.85, 0, 0, 42)
spawn.Position = UDim2.new(0.075, 0, 0.68, 0)
spawn.BackgroundColor3 = Color3.fromRGB(135, 55, 220)
spawn.Text = "SPAWN"
spawn.TextColor3 = Color3.new(1,1,1)
spawn.TextSize = 19
spawn.Font = Enum.Font.GothamBold
spawn.Parent = main

Instance.new("UICorner", spawn).CornerRadius = UDim.new(0, 9)

spawn.MouseButton1Click:Connect(function()
    local fruit = input.Text
    if fruit ~= "" then
        print("Requested fruit: " .. fruit)
    end
end)

-- Draggable menu
local UIS = game:GetService("UserInputService")
local dragging, dragStart, startPos

main.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = i.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = i.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

