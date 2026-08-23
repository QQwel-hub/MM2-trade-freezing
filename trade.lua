-- QQwel Hub | MM2 Trade Freeze
local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local plr=Players.LocalPlayer

local function findTrade()
    for _,c in pairs(RS:GetChildren()) do
        if c:IsA("RemoteEvent") and c.Name:lower():find("trade") then return c end
    end
    return nil
end

local remote=findTrade()
if not remote then warn("Remote not found") return end

local orig=remote.FireServer
local frozen=false

remote.FireServer=function(s,...)
    local a={...}
    if frozen and tostring(a[1]):lower():find("add") then return end
    return orig(s,unpack(a))
end

local gui=Instance.new("ScreenGui")
gui.Parent=plr.PlayerGui

local f=Instance.new("Frame")
f.Size=UDim2.new(0,250,0,120)
f.Position=UDim2.new(0.5,-125,0.5,-60)
f.BackgroundColor3=Color3.fromRGB(20,20,30)
f.BackgroundTransparency=0.2
f.Parent=gui

local btn=Instance.new("TextButton")
btn.Size=UDim2.new(0,140,0,40)
btn.Position=UDim2.new(0.5,-70,0.5,-5)
btn.Text="FREEZE OFF"
btn.TextColor3=Color3.new(1,1,1)
btn.BackgroundColor3=Color3.fromRGB(200,50,50)
btn.Parent=f

btn.MouseButton1Click:Connect(function()
    frozen=not frozen
    btn.Text=frozen and "FREEZE ON" or "FREEZE OFF"
    btn.BackgroundColor3=frozen and Color3.fromRGB(50,200,50) or Color3.fromRGB(200,50,50)
end)

script.Name="SystemHandler"
print("QQwel Trade Freeze loaded!")