-- [[ ISAAC | AUTO-CLICKER HUB ULTIMATE ]]
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

-- Limpa UI anterior se existir
if CoreGui:FindFirstChild("IsaacAutoClickerHub") then
    CoreGui.IsaacAutoClickerHub:Destroy()
end

-- Criar ScreenGui no CoreGui ou PlayerGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "IsaacAutoClickerHub"
screenGui.ResetOnSpawn = false

pcall(function() screenGui.Parent = CoreGui end)
if not screenGui.Parent then
    screenGui.Parent = player:WaitForChild("PlayerGui")
end

-- Botão Flutuante (⚡)
local btnToggle = Instance.new("TextButton", screenGui)
btnToggle.Name = "BtnToggle"
btnToggle.Size = UDim2.new(0, 45, 0, 45)
btnToggle.Position = UDim2.new(0.02, 0, 0.2, 0)
btnToggle.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
btnToggle.TextColor3 = Color3.fromRGB(0, 255, 170)
btnToggle.TextSize = 20
btnToggle.Font = Enum.Font.SourceSansBold
btnToggle.Text = "⚡"
btnToggle.Active = true
btnToggle.Draggable = true

local toggleCorner = Instance.new("UICorner", btnToggle)
toggleCorner.CornerRadius = UDim.new(0, 8)

-- Painel Principal do Hub
local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 270, 0, 320)
mainFrame.Position = UDim2.new(0.02, 0, 0.27, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
mainFrame.Visible = true
mainFrame.Active = true
mainFrame.Draggable = true

local frameCorner = Instance.new("UICorner", mainFrame)
frameCorner.CornerRadius = UDim.new(0, 12)

-- Borda Neon
local uiStroke = Instance.new("UIStroke", mainFrame)
uiStroke.Color = Color3.fromRGB(0, 255, 170)
uiStroke.Thickness = 2

-- Título
local title = Instance.new("TextLabel", mainFrame)
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "⚡ ISAAC | AUTO-CLICKER ⚡"
title.TextColor3 = Color3.fromRGB(0, 255, 170)
title.TextSize = 16
title.Font = Enum.Font.SourceSansBold

-- Função Auxiliar para Criar Botões
local function criarBotao(nome, texto, posicaoY)
    local button = Instance.new("TextButton", mainFrame)
    button.Name = nome
    button.Size = UDim2.new(0.88, 0, 0, 40)
    button.Position = UDim2.new(0.06, 0, 0, posicaoY)
    button.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 13
    button.Font = Enum.Font.SourceSansBold
    button.Text = texto

    local corner = Instance.new("UICorner", button)
    corner.CornerRadius = UDim.new(0, 8)

    return button
end

-- Botões da Interface
local btnAutoClick = criarBotao("BtnAutoClick", "Auto-Clicker: DESLIGADO", 55)
local btnVelocidade = criarBotao("BtnVelocidade", "Velocidade: RÁPIDO (0.05s)", 110)
local btnAntiAFK = criarBotao("BtnAntiAFK", "Anti-AFK: ATIVADO", 165)
local btnTema = criarBotao("BtnTema", "Mudar Tema Neon", 220)

-- Variáveis de Controle
local autoClickAtivo = false
local temposVelocidade = {0.1, 0.05, 0.01}
local nomesVelocidade = {"LENTO (0.1s)", "RÁPIDO (0.05s)", "ULTRA (0.01s)"}
local indexVelocidade = 2
local intervaloClick = temposVelocidade[indexVelocidade]

-- Abrir / Fechar Painel
btnToggle.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)

-- Ligar / Desligar Auto-Clicker
btnAutoClick.MouseButton1Click:Connect(function()
    autoClickAtivo = not autoClickAtivo
    
    if autoClickAtivo then
        btnAutoClick.Text = "Auto-Clicker: LIGADO 🔥"
        btnAutoClick.BackgroundColor3 = Color3.fromRGB(0, 170, 90)
    else
        btnAutoClick.Text = "Auto-Clicker: DESLIGADO"
        btnAutoClick.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    end
end)

-- Alternar Velocidade (CORRIGIDO)
btnVelocidade.MouseButton1Click:Connect(function()
    indexVelocidade = indexVelocidade + 1
    if indexVelocidade > #temposVelocidade then 
        indexVelocidade = 1 
    end
    
    intervaloClick = temposVelocidade[indexVelocidade]
    btnVelocidade.Text = "Velocidade: " .. nomesVelocidade[indexVelocidade]
end)

-- Sistema Anti-AFK
local antiAfkAtivo = true
player.Idled:Connect(function()
    if antiAfkAtivo then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end
end)

btnAntiAFK.MouseButton1Click:Connect(function()
    antiAfkAtivo = not antiAfkAtivo
    if antiAfkAtivo then
        btnAntiAFK.Text = "Anti-AFK: ATIVADO"
        btnAntiAFK.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    else
        btnAntiAFK.Text = "Anti-AFK: DESLIGADO"
        btnAntiAFK.BackgroundColor3 = Color3.fromRGB(150, 40, 40)
    end
end)

-- Sistema de Temas Neon
local temas = {
    Color3.fromRGB(0, 255, 170), -- Verde Neon
    Color3.fromRGB(0, 170, 255), -- Ciano
    Color3.fromRGB(255, 0, 130), -- Rosa Neon
    Color3.fromRGB(255, 170, 0)  -- Amarelo Ouro
}
local temaIndex = 1

btnTema.MouseButton1Click:Connect(function()
    temaIndex = temaIndex + 1
    if temaIndex > #temas then temaIndex = 1 end
    
    local corAtual = temas[temaIndex]
    uiStroke.Color = corAtual
    title.TextColor3 = corAtual
    btnToggle.TextColor3 = corAtual
end)

-- Loop Híbrido do Auto-Clicker (VirtualUser + Remotes)
task.spawn(function()
    while true do
        if autoClickAtivo then
            pcall(function()
                -- 1. Clique Físico / Tela
                VirtualUser:CaptureController()
                VirtualUser:ClickButton1(Vector2.new(0, 0))

                -- 2. Suporte direto a Remotes de clique (Se o jogo tiver)
                local autoClickRemote = ReplicatedStorage:FindFirstChild("AutoClickerToggle")
                if autoClickRemote then
                    if autoClickRemote:IsA("RemoteEvent") then
                        autoClickRemote:FireServer()
                    elseif autoClickRemote:IsA("RemoteFunction") then
                        autoClickRemote:InvokeServer()
                    end
                end
            end)
        end
        task.wait(intervaloClick)
    end
end)
