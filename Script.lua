-- 🔗 โหลดสคริปหลักของมึง
loadstring(game:HttpGet("https://raw.githubusercontent.com/xidin861-star/Script-tsb-boots-fps-kjhj/main/Script.lua"))()

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer
local cam = workspace.CurrentCamera

-- 🌇 ตั้งเวลา 17:10
Lighting.ClockTime = 17.17

-- 💇 ลบผมทุกคน
local function removeHair(char)
    for _,v in pairs(char:GetDescendants()) do
        if v:IsA("Accessory") then
            local name = v.Name:lower()
            if name:find("hair") or name:find("hat") then
                v:Destroy()
            end
        end
    end
end

for _,plr in pairs(Players:GetPlayers()) do
    if plr.Character then
        removeHair(plr.Character)
    end
    plr.CharacterAdded:Connect(function(char)
        task.wait(1)
        removeHair(char)
    end)
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        task.wait(1)
        removeHair(char)
    end)
end)

-- 📱 UI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "UI_1080_MODE"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,160,0,50)
frame.Position = UDim2.new(0,50,0,200)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Draggable = true

local btn = Instance.new("TextButton", frame)
btn.Size = UDim2.new(1,0,1,0)
btn.Text = "1080×1080 : OFF"
btn.TextColor3 = Color3.new(1,1,1)
btn.BackgroundColor3 = Color3.fromRGB(40,40,40)

-- 🎯 Toggle (ไม่มีขอบดำ)
local enabled = false
local oldFov = cam.FieldOfView

btn.MouseButton1Click:Connect(function()
    enabled = not enabled
    
    if enabled then
        btn.Text = "1080×1080 : ON"
        
        -- 🎬 ปรับมุมมองให้แคบลง (เหมือนซูม square)
        cam.FieldOfView = 50
        
    else
        btn.Text = "1080×1080 : OFF"
        cam.FieldOfView = oldFov
    end
end)

print("🔥 1080x1080 NO BLACK BAR LOADED")
