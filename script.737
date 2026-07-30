-- [[ RS-737 | FLEE THE FACILITY ZERO LAG ]]
local rsSettings = {
    speedToggle = false,
    jumpToggle = false,
    noclipToggle = false,
    espComputer = false,
    espExits = false,
    espPlayersBeast = false,
    autoHack = false,
    autoFreeze = false
}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local lplr = Players.LocalPlayer

-- Destruir versão anterior
if CoreGui:FindFirstChild("RS737_FTF") then
    CoreGui.RS737_FTF:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RS737_FTF"
ScreenGui.ResetOnSpawn = false

pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then
    ScreenGui.Parent = lplr:WaitForChild("PlayerGui")
end

-- UI
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 240, 0, 420)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true

local MainCorner = Instance.new("UICorner", MainFrame)
MainCorner.CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
Title.Text = "🔨 RS-737 | FTF Zero Lag"
Title.TextColor3 = Color3.fromRGB(0, 255, 200)
Title.TextSize = 14
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left

local TitlePadding = Instance.new("UIPadding", Title)
TitlePadding.PaddingLeft = UDim.new(0, 10)

local MinimizeBtn = Instance.new("TextButton", Title)
MinimizeBtn.Size = UDim2.new(0, 30, 1, 0)
MinimizeBtn.Position = UDim2.new(1, -60, 0, 0)
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
MinimizeBtn.TextSize = 20
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.BackgroundTransparency = 1

local CloseBtn = Instance.new("TextButton", Title)
CloseBtn.Size = UDim2.new(0, 30, 1, 0)
CloseBtn.Position = UDim2.new(1, -30, 0, 0)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
CloseBtn.TextSize = 22
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BackgroundTransparency = 1

local Scroll = Instance.new("ScrollingFrame", MainFrame)
Scroll.Position = UDim2.new(0, 10, 0, 48)
Scroll.Size = UDim2.new(1, -20, 1, -55)
Scroll.BackgroundTransparency = 1
Scroll.CanvasSize = UDim2.new(0, 0, 0, 360)
Scroll.ScrollBarThickness = 4

local UIListLayout = Instance.new("UIListLayout", Scroll)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 6)

local minimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        Scroll.Visible = false
        MainFrame:TweenSize(UDim2.new(0, 240, 0, 40), "Out", "Quad", 0.2, true)
        MinimizeBtn.Text = "+"
    else
        MainFrame:TweenSize(UDim2.new(0, 240, 0, 420), "Out", "Quad", 0.2, true, function()
            Scroll.Visible = true
        end)
        MinimizeBtn.Text = "-"
    end
end)

CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

local function clearESP(name)
    for _, item in pairs(workspace:GetDescendants()) do
        if item:IsA("Highlight") and item.Name == name then
            item:Destroy()
        end
    end
end

local function createToggle(name, settingKey, cleanName)
    local btn = Instance.new("TextButton", Scroll)
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
    btn.Text = name .. "  [OFF]"
    btn.TextColor3 = Color3.fromRGB(220, 80, 80)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12

    local btnCorner = Instance.new("UICorner", btn)
    btnCorner.CornerRadius = UDim.new(0, 6)

    btn.MouseButton1Click:Connect(function()
        rsSettings[settingKey] = not rsSettings[settingKey]
        if rsSettings[settingKey] then
            btn.Text = name .. "  [ON]"
            btn.TextColor3 = Color3.fromRGB(80, 220, 120)
            btn.BackgroundColor3 = Color3.fromRGB(40, 50, 45)
        else
            btn.Text = name .. "  [OFF]"
            btn.TextColor3 = Color3.fromRGB(220, 80, 80)
            btn.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
            if cleanName then clearESP(cleanName) end
        end
    end)
end

createToggle("⚡ Auto Hack PC", "autoHack")
createToggle("🧊 Auto Teleport/Congelar", "autoFreeze")
createToggle("💻 ESP PCs", "espComputer", "ComputerESP")
createToggle("👥 ESP Players & Marreta", "espPlayersBeast", "FTF_ESP")
createToggle("🚪 ESP Saídas", "espExits", "ExitESP")
createToggle("⚡ Speed (Velocidade)", "speedToggle")
createToggle("🦘 Super Pulo", "jumpToggle")
createToggle("👻 Noclip (Atravessar)", "noclipToggle")

-- [[ LÓGICA DE EVENTOS (SEM LOOPS QUE DÃO LAG) ]]

-- Auto Hack leve (só dispara se a função estiver ON)
task.spawn(function()
    while task.wait(0.5) do
        if rsSettings.autoHack then
            pcall(function()
                for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                    if remote:IsA("RemoteEvent") and remote.Name:find("SetSkillCheck") then
                        remote:FireServer(true)
                    end
                end
            end)
        end
    end
end)

-- Movimentação contínua leve
RunService.Stepped:Connect(function()
    local char = lplr.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = rsSettings.speedToggle and 26 or 16
            if rsSettings.jumpToggle then
                hum.JumpPower = 80
                hum.UseJumpPower = true
            else
                hum.JumpPower = 50
            end
        end

        if rsSettings.noclipToggle then
            for _, part in pairs(char:GetChildren()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- Sistema de ESP super leve (1 segundo de intervalo)
task.spawn(function()
    while task.wait(1) do
        local map = workspace:FindFirstChild("Map") or workspace

        -- ESP Computadores
        if rsSettings.espComputer then
            for _, obj in pairs(map:GetDescendants()) do
                if obj.Name == "ComputerTable" or obj.Name == "Computer" then
                    local highlight = obj:FindFirstChild("ComputerESP") or Instance.new("Highlight")
                    highlight.Name = "ComputerESP"
                    local screen = obj:FindFirstChild("Screen", true)
                    
                    if screen and screen.Color == Color3.fromRGB(0, 255, 0) then
                        highlight.FillColor = Color3.fromRGB(0, 255, 0)
                    else
                        highlight.FillColor = Color3.fromRGB(0, 150, 255)
                    end
                    highlight.FillTransparency = 0.4
                    highlight.Parent = obj
                end
            end
        end

        -- ESP Saídas
        if rsSettings.espExits then
            for _, obj in pairs(map:GetDescendants()) do
                if obj.Name == "ExitDoor" or obj.Name == "Exit" then
                    local highlight = obj:FindFirstChild("ExitESP") or Instance.new("Highlight")
                    highlight.Name = "ExitESP"
                    highlight.FillColor = Color3.fromRGB(255, 255, 0)
                    highlight.FillTransparency = 0.4
                    highlight.Parent = obj
                end
            end
        end

        -- ESP Players
        if rsSettings.espPlayersBeast then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= lplr and p.Character then
                    local char = p.Character
                    local highlight = char:FindFirstChild("FTF_ESP") or Instance.new("Highlight")
                    highlight.Name = "FTF_ESP"
                    
                    local isBeast = char:FindFirstChild("Hammer") or char:FindFirstChild("Beast") or (p.Backpack and p.Backpack:FindFirstChild("Hammer"))

                    if isBeast then
                        highlight.FillColor = Color3.fromRGB(255, 0, 0)
                    else
                        highlight.FillColor = Color3.fromRGB(0, 255, 100)
                    end
                    highlight.FillTransparency = 0.5
                    highlight.Parent = char
                end
            end
        end
    end
end)
