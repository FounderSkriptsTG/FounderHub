-- Booga Booga HUB | Founder Scripts (Delta Executor Optimized)
-- Сверхоптимизированная версия для Delta Executor
-- Быстрая загрузка + Anti-Crash система

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer

-- Anti-Crash & Anti-AFK
task.spawn(function()
    LocalPlayer.Idled:Connect(function()
        task.wait(1)
        task.spawn(function()
            game:GetService("VirtualInputManager"):SendKeyEvent(true, "W", false, game)
            task.wait(0.1)
            game:GetService("VirtualInputManager"):SendKeyEvent(false, "W", false, game)
        end)
    end)
end)

-- Delta UI Library (Rayfield - Optimized)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "🪓 Booga Booga HUB | Founder Scripts",
    LoadingTitle = "Delta Executor Edition",
    LoadingSubtitle = "Оптимизировано для Delta",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "BoogaDelta",
        FileName = "BoogaConfig"
    },
    Discord = {
        Enabled = false
    },
    KeySystem = false
})

-- ========== ОСНОВНЫЕ ФУНКЦИИ ==========
local MainTab = Window:CreateTab("🏠 Main", 4483362458)

-- WalkSpeed & JumpPower (Delta Safe)
local WalkSlider = MainTab:CreateSlider({
    Name = "WalkSpeed",
    Range = {16, 300},
    Increment = 5,
    Suffix = " Speed",
    CurrentValue = 16,
    Flag = "WalkSpeedDelta",
    Callback = function(Value)
        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.WalkSpeed = Value
            end
        end)
    end,
})

local JumpSlider = MainTab:CreateSlider({
    Name = "Jump Power",
    Range = {50, 300},
    Increment = 5,
    Suffix = " Jump",
    CurrentValue = 50,
    Flag = "JumpPowerDelta",
    Callback = function(Value)
        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.JumpPower = Value
            end
        end)
    end,
})

-- FLY (Delta Optimized)
local FlyToggle = MainTab:CreateToggle({
    Name = "✈️ Fly Hack",
    CurrentValue = false,
    Flag = "FlyDelta",
    Callback = function(Value)
        getgenv().DeltaFly = Value
        local Character = LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
        
        if Value and HumanoidRootPart then
            local BV = Instance.new("BodyVelocity")
            BV.MaxForce = Vector3.new(4000, 4000, 4000)
            BV.Velocity = Vector3.new(0,0,0)
            BV.Parent = HumanoidRootPart
            
            task.spawn(function()
                while getgenv().DeltaFly and HumanoidRootPart.Parent do
                    local Camera = workspace.CurrentCamera
                    local Move = HumanoidRootPart.CFrame:VectorToWorldSpace(Vector3.new(0,0,0))
                    
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                        Move = Move + Camera.CFrame.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                        Move = Move - Camera.CFrame.LookVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                        Move = Move - Camera.CFrame.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        Move = Move + Camera.CFrame.RightVector
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                        Move = Move + Vector3.new(0,1,0)
                    end
                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                        Move = Move + Vector3.new(0,-1,0)
                    end
                    
                    BV.Velocity = Move * 50
                    task.wait()
                end
            end)
        else
            if HumanoidRootPart and HumanoidRootPart:FindFirstChild("BodyVelocity") then
                HumanoidRootPart.BodyVelocity:Destroy()
            end
        end
    end,
})

-- ========== ТЕЛЕПОРТ ==========
local TPTab = Window:CreateTab("📍 Teleport", 4483362458)

local PlayerList = {}
for _, Player in pairs(Players:GetPlayers()) do
    if Player ~= LocalPlayer then
        table.insert(PlayerList, Player.Name)
    end
end

local TPDropdown = TPTab:CreateDropdown({
    Name = "TP to Player",
    Options = PlayerList,
    CurrentOption = {"None"},
    MultipleOptions = false,
    Flag = "TPPlayerDelta",
    Callback = function(Option)
        local Target = Players:FindFirstChild(Option[1])
        if Target and Target.Character and Target.Character:FindFirstChild("HumanoidRootPart") and 
           LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = Target.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,-3)
        end
    end,
})

-- Обновление списка игроков
task.spawn(function()
    while task.wait(3) do
        PlayerList = {}
        for _, Player in pairs(Players:GetPlayers()) do
            if Player ~= LocalPlayer then
                table.insert(PlayerList, Player.Name)
            end
        end
        Rayfield:LoadConfiguration()
    end
end)

-- Быстрые ТП
TPTab:CreateButton({
    Name = "🏠 Spawn",
    Callback = function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)
        end
    end,
})

TPTab:CreateButton({
    Name = "⛏️ Cave",
    Callback = function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-485, 120, -492)
        end
    end,
})

-- ========== ФАРМ ==========
local FarmTab = Window:CreateTab("⛏️ Farm", 4483362458)

local AutoFarmToggle = FarmTab:CreateToggle({
    Name = "Auto Collect",
    CurrentValue = false,
    Flag = "AutoFarmDelta",
    Callback = function(Value)
        getgenv().DeltaAutoFarm = Value
        task.spawn(function()
            while getgenv().DeltaAutoFarm do
                pcall(function()
                    for _, Obj in pairs(workspace:GetChildren()) do
                        if (Obj.Name:lower():find("stone") or Obj.Name:lower():find("wood") or 
                            Obj.Name:lower():find("ore") or Obj.Name:lower():find("resource")) and 
                            Obj:FindFirstChild("ClickDetector") then
                            fireclickdetector(Obj.ClickDetector, 10)
                        end
                    end
                end)
                task.wait(0.05)
            end
        end)
    end,
})

FarmTab:CreateButton({
    Name = "📦 Infinite Yield",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
    end,
})

-- ========== COMBAT ==========
local CombatTab = Window:CreateTab("⚔️ Combat", 4483362458)

local GodToggle = CombatTab:CreateToggle({
    Name = "🛡️ God Mode",
    CurrentValue = false,
    Flag = "GodDelta",
    Callback = function(Value)
        task.spawn(function()
            while Value do
                pcall(function()
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                        LocalPlayer.Character.Humanoid.MaxHealth = math.huge
                        LocalPlayer.Character.Humanoid.Health = math.huge
                    end
                end)
                task.wait(0.1)
            end
        end)
    end,
})

-- ========== VISUALS ==========
local VisualTab = Window:CreateTab("🌈 Visuals", 4483362458)

local FullbrightToggle = VisualTab:CreateToggle({
    Name = "💡 Fullbright",
    CurrentValue = false,
    Flag = "FullbrightDelta",
    Callback = function(Value)
        if Value then
            Lighting.Brightness = 3
            Lighting.ClockTime = 14
            Lighting.FogEnd = math.huge
            Lighting.GlobalShadows = false
        else
            Lighting.Brightness = 1
            Lighting.ClockTime = 12
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = true
        end
    end,
})

-- ========== ESP ==========
local ESPTab = Window:CreateTab("👁️ ESP", 4483362458)

local ESPToggle = ESPTab:CreateToggle({
    Name = "👥 Player ESP",
    CurrentValue = false,
    Flag = "ESPDelta",
    Callback = function(Value)
        getgenv().DeltaESP = Value
        
        if Value then
            for _, Player in pairs(Players:GetPlayers()) do
                if Player ~= LocalPlayer and Player.Character then
                    local Highlight = Instance.new("Highlight")
                    Highlight.Name = "DeltaESP"
                    Highlight.Parent = Player.Character
                    Highlight.FillColor = Color3.fromRGB(255, 0, 0)
                    Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                    Highlight.FillTransparency = 0.5
                end
            end
        else
            for _, Obj in pairs(workspace:GetDescendants()) do
                if Obj.Name == "DeltaESP" then
                    Obj:Destroy()
                end
            end
        end
    end,
})

-- Уведомление об успешной загрузке
Rayfield:Notify({
    Title = "✅ HUB Загружен!",
    Content = "Booga Booga HUB для Delta Executor готов!",
    Duration = 4.5,
    Image = 4483362458,
})

print("🪓 Booga Booga HUB | Delta Edition by Founder Scripts ✅")
