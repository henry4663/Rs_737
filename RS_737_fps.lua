-- [[ RS-737 | UNIVERSAL FPS HUB ]]
local rsFPS = {
    aimbot = false,
    aimPart = "Head", -- "Head" ou "HumanoidRootPart"
    fovRadius = 120,
    showFOV = false,
    espEnemy = false,
    espTeam = false,
    noRecoil = false
}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Camera = workspace.CurrentCamera

local lplr = Players.LocalPlayer

-- Clean UI anterior
if CoreGui:FindFirstChild("RS737_FPS") then
    CoreGui.RS737_FPS:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RS737_FPS"
ScreenGui.ResetOnSpawn = false

pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then
    ScreenGui.Parent = lplr:WaitForChild("PlayerGui")
end

-- Janela Principal
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "MainFrame"
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.Position = UDim2.new(0.05, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 250, 0, 420)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true

local MainCorner = Instance.new("UICorner", MainFrame)
MainCorner.CornerRadius = UDim.new(0, 8)

-- Cabeçalho
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
Title.Text = "🎯 RS-737 | FPS Elite"
Title.TextColor3 = Color3.fromRGB(0, 255, 180)
Title.TextSize = 14
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left

local TitlePadding = Instance.new("UIPadding", Title)
TitlePadding.PaddingLeft = UDim.new(0, 10)

-- Botões (-) e (X)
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
Scroll.CanvasSize = UDim2.new(0, 0, 0, 380)
Scroll.ScrollBarThickness = 4

local UIListLayout = Instance.new("UIListLayout", Scroll)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 6)

local minimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        Scroll.Visible = false
        MainFrame:TweenSize(UDim2.new(0, 250, 0, 40), "Out", "Quad", 0.2, true)
        MinimizeBtn.Text = "+"
    else
        MainFrame:TweenSize(UDim2.new(0, 250, 0, 420), "Out", "Quad", 0.2, true, function()
            Scroll.Visible = true
        end)
        MinimizeBtn.Text = "-"
    end
end)

CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- Círculo FOV (Drawing API)
local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 1.5
fovCircle.Color = Color3.fromRGB(0, 255, 180)
fovCircle.Filled = false
fovCircle.Transparency = 1
fovCircle.NumSides = 60
fovCircle.Visible = false

local function createToggle(name, settingKey, cleanESP)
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
        rsFPS[settingKey] = not rsFPS[settingKey]
        if rsFPS[settingKey] then
            btn.Text = name .. "  [ON]"
            btn.TextColor3 = Color3.fromRGB(80, 220, 120)
            btn.BackgroundColor3 = Color3.fromRGB(40, 50, 45)
        else
            btn.Text = name .. "  [OFF]"
            btn.TextColor3 = Color3.fromRGB(220, 80, 80)
            btn.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
            if cleanESP then
                for _, p in pairs(Players:GetPlayers()) do
                    if p.Character then
                        local h = p.Character:FindFirstChild(cleanESP)
                        if h then h:Destroy() end
                        local b = p.Character:FindFirstChild("RS_Billboard")
                        if b then b:Destroy() end
                    end
                end
            end
        end
    end)
end

-- Botão de Alternar Parte do Aimbot (Cabeça / Peito)
local aimPartBtn = Instance.new("TextButton", Scroll)
aimPartBtn.Size = UDim2.new(1, 0, 0, 32)
aimPartBtn.BackgroundColor3 = Color3.fromRGB(40, 35, 55)
aimPartBtn.Text = "🎯 Foco: Cabeça"
aimPartBtn.TextColor3 = Color3.fromRGB(200, 160, 255)
aimPartBtn.Font = Enum.Font.GothamBold
aimPartBtn.TextSize = 12

local aimPartCorner = Instance.new("UICorner", aimPartBtn)
aimPartCorner.CornerRadius = UDim.new(0, 6)

aimPartBtn.MouseButton1Click:Connect(function()
    if rsFPS.aimPart == "Head" then
        rsFPS.aimPart = "HumanoidRootPart"
        aimPartBtn.Text = "🎯 Foco: Peito"
    else
        rsFPS.aimPart = "Head"
        aimPartBtn.Text = "🎯 Foco: Cabeça"
    end
end)

createToggle("🎯 Aimbot Auto", "aimbot")
createToggle("⭕ Mostrar FOV", "showFOV")
createToggle("👁️ ESP Inimigos", "espEnemy", "FPS_ESP")
createToggle("🛡️ ESP Time", "espTeam", "FPS_ESP")
createToggle("🔫 No Recoil (Sem Coice)", "noRecoil")

-- Função para achar o alvo mais próximo no FOV
local function getClosestPlayer()
    local closest = nil
    local shortestDistance = rsFPS.fovRadius

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= lplr and p.Character and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
            -- Checagem de Time (Apenas inimigos)
            if p.Team == nil or p.Team ~= lplr.Team then
                local targetPart = p.Character:FindFirstChild(rsFPS.aimPart) or p.Character:FindFirstChild("Head")
                if targetPart then
                    local pos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                    if onScreen then
                        local mousePos = UserInputService:GetMouseLocation()
                        local dist = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                        if dist < shortestDistance then
                            shortestDistance = dist
                            closest = targetPart
                        end
                    end
                end
            end
        end
    end
    return closest
end

-- Loop de Renderização (Aimbot, FOV e No Recoil)
RunService.RenderStepped:Connect(function()
    -- Atualizar Círculo FOV
    local mousePos = UserInputService:GetMouseLocation()
    fovCircle.Position = mousePos
    fovCircle.Radius = rsFPS.fovRadius
    fovCircle.Visible = rsFPS.showFOV

    -- Lógica do Aimbot
    if rsFPS.aimbot and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = getClosestPlayer()
        if target then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
        end
    end

    -- Lógica de No Recoil Universal
    if rsFPS.noRecoil and lplr.Character then
        local tool = lplr.Character:FindFirstChildOfClass("Tool")
        if tool then
            pcall(function()
                if tool:FindFirstChild("Recoil") then tool.Recoil.Value = 0 end
                if tool:FindFirstChild("RecoilControl") then tool.RecoilControl.Value = 0 end
            end)
        end
    end
end)

-- Loop de ESP (Com Cor de Time, Nome e Distância)
task.spawn(function()
    while task.wait(0.5) do
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= lplr and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local isEnemy = (p.Team == nil or p.Team ~= lplr.Team)
                local shouldShow = (isEnemy and rsFPS.espEnemy) or (not isEnemy and rsFPS.espTeam)

                local char = p.Character
                local highlight = char:FindFirstChild("FPS_ESP") or Instance.new("Highlight")
                highlight.Name = "FPS_ESP"

                if shouldShow then
                    highlight.FillColor = isEnemy and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(60, 255, 120)
                    highlight.FillTransparency = 0.4
                    highlight.Parent = char

                    -- Nome + Distância na cabeça
                    local head = char:FindFirstChild("Head")
                    if head then
                        local billboard = char:FindFirstChild("RS_Billboard") or Instance.new("BillboardGui")
                        billboard.Name = "RS_Billboard"
                        billboard.AlwaysOnTop = true
                        billboard.Size = UDim2.new(0, 100, 0, 20)
                        billboard.StudsOffset = Vector3.new(0, 2, 0)
                        billboard.Parent = char

                        local label = billboard:FindFirstChildOfClass("TextLabel") or Instance.new("TextLabel", billboard)
                        label.Size = UDim2.new(1, 0, 1, 0)
                        label.BackgroundTransparency = 1
                        label.Font = Enum.Font.GothamBold
                        label.TextSize = 10
                        label.TextColor3 = highlight.FillColor

                        local dist = math.floor((lplr.Character.HumanoidRootPart.Position - head.Position).Magnitude)
                        label.Text = p.DisplayName .. " [" .. dist .. "m]"
                    end
                else
                    if char:FindFirstChild("FPS_ESP") then char.FPS_ESP:Destroy() end
                    if char:FindFirstChild("RS_Billboard") then char.RS_Billboard:Destroy() end
                end
            end
        end
    end
end)
