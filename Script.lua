-- 🔗 โหลดสคริปหลัก (แก้เป็น RAW แล้ว)
loadstring(game:HttpGet("https://raw.githubusercontent.com/xidin861-star/Script-tsb-boots-fps-kjhj/main/Script.lua"))()

repeat task.wait() until game:IsLoaded()

local SoundService = game:GetService("SoundService")
local Players = game:GetService("Players")

-- 💥 ลบเอฟเฟคทั้งหมด (Hit / Dash / Skill)
local function removeEffects(obj)
    for _,v in pairs(obj:GetDescendants()) do
        if v:IsA("ParticleEmitter")
        or v:IsA("Trail")
        or v:IsA("Beam")
        or v:IsA("Explosion")
        or v:IsA("Fire")
        or v:IsA("Smoke")
        or v:IsA("Sparkles") then
            v:Destroy()
        end
    end
end

-- ลบในแมพ
removeEffects(workspace)

-- ลบตอนมีของใหม่เกิด
workspace.DescendantAdded:Connect(function(v)
    task.wait()
    if v:IsA("ParticleEmitter")
    or v:IsA("Trail")
    or v:IsA("Beam")
    or v:IsA("Explosion")
    or v:IsA("Fire")
    or v:IsA("Smoke")
    or v:IsA("Sparkles") then
        v:Destroy()
    end
end)

-- 🔇 ปิดเสียงสกิล
for _,s in pairs(SoundService:GetDescendants()) do
    if s:IsA("Sound") then
        s.Volume = 0
    end
end

SoundService.DescendantAdded:Connect(function(s)
    if s:IsA("Sound") then
        s.Volume = 0
    end
end)

-- 🌈 UI ขอบรุ้ง
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "RAINBOW_UI"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,220,0,120)
frame.Position = UDim2.new(0.5,-110,0.5,-60)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Draggable = true

-- ขอบรุ้ง
local stroke = Instance.new("UIStroke", frame)
stroke.Thickness = 3

-- ไล่สีรุ้ง
spawn(function()
    while true do
        for i = 0,1,0.01 do
            stroke.Color = Color3.fromHSV(i,1,1)
            task.wait()
        end
    end
end)

-- ข้อความ
local text = Instance.new("TextLabel", frame)
text.Size = UDim2.new(1,0,1,0)
text.BackgroundTransparency = 1
text.Text = "FPS BOOST ACTIVE"
text.TextColor3 = Color3.new(1,1,1)

print("🔥 เอฟเฟคหาย + เสียงหาย + UI รุ้ง พร้อมใช้")
