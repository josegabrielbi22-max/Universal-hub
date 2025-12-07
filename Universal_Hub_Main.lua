--// UNIVERSAL HUB INTELIGENTE by José

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local GameId = tostring(game.GameId)
local BaseURL = "https://raw.githubusercontent.com/SEUUSUARIO/Universal-hub/main/Modules/"

local function Notify(msg)
    pcall(function()
        game.StarterGui:SetCore("SendNotification",{Title="UNIVERSAL HUB", Text=msg, Duration=3})
    end)
end

Notify("Carregando Hub...")

-- 🎨 UI BASE
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 260, 0, 320)
Frame.Position = UDim2.new(0.02, 0, 0.15, 0)
Frame.BackgroundColor3 = Color3.fromRGB(10,10,10)
Frame.Active = true
Frame.Draggable = true

local UICorner = Instance.new("UICorner", Frame)

local UIListLayout = Instance.new("UIListLayout", Frame)
UIListLayout.Padding = UDim.new(0,6)

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1,0,0,40)
Title.Text = "🔥 UNIVERSAL HUB 🔥"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true

local function Button(txt, func)
    local B = Instance.new("TextButton", Frame)
    B.Size = UDim2.new(1, -10, 0, 35)
    B.Position = UDim2.new(0,5,0,0)
    B.Text = txt
    B.TextColor3 = Color3.fromRGB(255,255,255)
    B.BackgroundColor3 = Color3.fromRGB(25,25,25)
    B.Font = Enum.Font.GothamBold
    B.TextScaled = true
    Instance.new("UICorner", B)

    B.MouseButton1Click:Connect(function()
        pcall(func)
    end)
end

-- 🧰 FUNÇÕES UNIVERSAIS (Nada que burla anti-cheat)

Button("⚡ SPEED x3", function()
    LocalPlayer.Character.Humanoid.WalkSpeed = 48
end)

Button("🐢 RESET SPEED", function()
    LocalPlayer.Character.Humanoid.WalkSpeed = 16
end)

Button("🚀 FLY", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/XXssDev/Universal-Fly/refs/heads/main/Fly.lua"))()
end)

Button("👁 ESP PLAYERS", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/ArceusDev/ESP-Script/main/esp.lua"))()
end)

Button("🧱 Noclip (toggle)", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/3v1lScripts/noclip/main/nc.lua"))()
end)

Button("📌 Teleporte até player", function()
    local target = Players:GetPlayers()[2]
    if target and target.Character then
        LocalPlayer.Character:MoveTo(target.Character.HumanoidRootPart.Position)
        Notify("Teleportado para: "..target.Name)
    else
        Notify("Nenhum jogador encontrado")
    end
end)

Button("🎯 Auto Sprint", function()
    while task.wait(0.15) do
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = 30
        end
    end
end)

Button("❌ FECHAR", function()
    ScreenGui:Destroy()
end)

-- 📦 Sistema Modular Inteligente
Notify("Detectando jogo...")

local moduleURL = BaseURL..GameId..".lua"
local success, result = pcall(function()
    return game:HttpGet(moduleURL)
end)

if success and result and not result:find("404") then
    Notify("Módulo encontrado! Carregando...")
    loadstring(result)()
else
    Notify("Nenhum módulo exclusivo — modo UNIVERSAL ativado.")
end
