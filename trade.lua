-- QQwel Hub | MM2 Freeze (исправленный)
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local plr = Players.LocalPlayer

print("[QQwel] Скрипт запущен")

-- Функция поиска только тех RemoteEvent, у которых есть FireServer
local function findValidRemotes()
    local events = {}
    local possibleNames = {"ItemGift", "PlayerAdded", "UpdateData", "UpdateData2", "UpdateData3"}
    
    for _, name in pairs(possibleNames) do
        local ev = RS:FindFirstChild(name)
        if ev then
            -- БЕЗОПАСНАЯ проверка через pcall
            local success, hasMethod = pcall(function()
                return ev.FireServer ~= nil
            end)
            if success and hasMethod then
                table.insert(events, ev)
                print("[QQwel] Найден рабочий RemoteEvent:", name)
            else
                print("[QQwel] Пропускаем (нет FireServer):", name)
            end
        end
    end
    
    return events
end

local remotes = findValidRemotes()
print("[QQwel] Всего рабочих RemoteEvent:", #remotes)

if #remotes == 0 then
    warn("[QQwel] Нет подходящих RemoteEvent")
    return
end

-- Перехват
local frozen = false
local originalFunctions = {}

for _, remote in pairs(remotes) do
    local success, orig = pcall(function()
        return remote.FireServer
    end)
    if success and orig then
        originalFunctions[remote] = orig
        remote.FireServer = function(s, ...)
            local args = {...}
            if frozen then
                local firstArg = tostring(args[1] or ""):lower()
                if firstArg:find("gift") or firstArg:find("add") or firstArg:find("send") or firstArg:find("offer") then
                    print("[QQwel] Заморожено: " .. remote.Name)
                    return
                end
            end
            return originalFunctions[remote](s, unpack(args))
        end
        print("[QQwel] Перехват установлен для:", remote.Name)
    end
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "QQwelGUI"
gui.Parent = plr.PlayerGui
print("[QQwel] GUI создан")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 140)
frame.Position = UDim2.new(0.5, -140, 0.5, -70)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.BackgroundTransparency = 0.15
frame.BorderSizePixel = 2
frame.BorderColor3 = Color3.fromRGB(100, 100, 255)
frame.Visible = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.3, 0)
title.Text = "❄️ QQwel | MM2 Freeze"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.BackgroundTransparency = 1
title.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 150, 0, 40)
btn.Position = UDim2.new(0.5, -75, 0.45, 0)
btn.Text = "❄️ OFF"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.TextScaled = true
btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
btn.BorderSizePixel = 1
btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
btn.Parent = frame

btn.MouseButton1Click:Connect(function()
    frozen = not frozen
    btn.Text = frozen and "❄️ ON" or "❄️ OFF"
    btn.BackgroundColor3 = frozen and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(200, 50, 50)
    print("[QQwel] Заморозка:", frozen and "ВКЛ" or "ВЫКЛ")
end)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 35, 0, 35)
closeBtn.Position = UDim2.new(1, -42, 0, 4)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextScaled = true
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
closeBtn.BackgroundTransparency = 0.3
closeBtn.BorderSizePixel = 0
closeBtn.Parent = frame

closeBtn.MouseButton1Click:Connect(function()
    frame.Visible = false
    print("[QQwel] Окно закрыто")
end)

local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.new(0, 160, 0, 45)
openBtn.Position = UDim2.new(0.5, -80, 0.8, 0)
openBtn.Text = "🔓 Открыть QQwel"
openBtn.TextColor3 = Color3.new(1, 1, 1)
openBtn.TextScaled = true
openBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
openBtn.BorderSizePixel = 2
openBtn.BorderColor3 = Color3.fromRGB(100, 200, 255)
openBtn.Visible = false
openBtn.Parent = gui

openBtn.MouseButton1Click:Connect(function()
    frame.Visible = true
    openBtn.Visible = false
    print("[QQwel] Окно открыто")
end)

frame:GetPropertyChangedSignal("Visible"):Connect(function()
    openBtn.Visible = not frame.Visible
end)

script.Name = "SystemHandler"
print("[QQwel] ✅ Скрипт полностью загружен!")