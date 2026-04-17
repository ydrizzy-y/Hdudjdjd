if not game:IsLoaded() then game.Loaded:Wait() end

local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

local RESOLUTION_SCALE = 0.65
local resConn = nil
local isScriptActive = false
local speedActive = false
local speedConnection = nil
local speedValue = 29

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GraphicsHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local Shadow = Instance.new("Frame")
Shadow.Name = "Shadow"
Shadow.Size = UDim2.new(0, 244, 0, 374)
Shadow.Position = UDim2.new(0.5, -118, 0.5, -183)
Shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Shadow.BackgroundTransparency = 0.5
Shadow.BorderSizePixel = 0
Shadow.Parent = ScreenGui
Instance.new("UICorner", Shadow).CornerRadius = UDim.new(0, 14)

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 240, 0, 370)
Main.Position = UDim2.new(0.5, -120, 0.5, -185)
Main.BackgroundColor3 = Color3.fromRGB(13, 13, 18)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local mainStroke = Instance.new("UIStroke", Main)
mainStroke.Color = Color3.fromRGB(60, 60, 80)
mainStroke.Thickness = 1.2
mainStroke.Transparency = 0.3

-- Titulo
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 44)
TitleBar.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 12)

local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0, 12)
TitleFix.Position = UDim2.new(0, 0, 1, -6)
TitleFix.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
TitleFix.BorderSizePixel = 0
TitleFix.Parent = TitleBar

local Dot = Instance.new("Frame")
Dot.Size = UDim2.new(0, 8, 0, 8)
Dot.Position = UDim2.new(0, 14, 0.5, -4)
Dot.BackgroundColor3 = Color3.fromRGB(100, 80, 255)
Dot.BorderSizePixel = 0
Dot.Parent = TitleBar
Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -60, 1, 0)
TitleLabel.Position = UDim2.new(0, 30, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Graphics Hub"
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.TextSize = 14
TitleLabel.TextColor3 = Color3.fromRGB(220, 220, 255)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local SubLabel = Instance.new("TextLabel")
SubLabel.Size = UDim2.new(1, -60, 0, 12)
SubLabel.Position = UDim2.new(0, 30, 0, 26)
SubLabel.BackgroundTransparency = 1
SubLabel.Text = "by Revoltz"
SubLabel.Font = Enum.Font.GothamMedium
SubLabel.TextSize = 9
SubLabel.TextColor3 = Color3.fromRGB(100, 100, 140)
SubLabel.TextXAlignment = Enum.TextXAlignment.Left
SubLabel.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 80)
CloseBtn.Text = "x"
CloseBtn.Font = Enum.Font.GothamBlack
CloseBtn.TextSize = 12
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = TitleBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)

-- Botao reabrir
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 42, 0, 42)
OpenBtn.Position = UDim2.new(0, 20, 0.5, -21)
OpenBtn.BackgroundColor3 = Color3.fromRGB(100, 80, 255)
OpenBtn.Text = "R"
OpenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenBtn.TextSize = 20
OpenBtn.Font = Enum.Font.GothamBlack
OpenBtn.BorderSizePixel = 0
OpenBtn.Visible = false
OpenBtn.Parent = ScreenGui
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)

local openStroke = Instance.new("UIStroke", OpenBtn)
openStroke.Color = Color3.fromRGB(150, 130, 255)
openStroke.Thickness = 2
openStroke.Transparency = 0.4

-- Scroll
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -16, 1, -54)
Scroll.Position = UDim2.new(0, 8, 0, 50)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 2
Scroll.ScrollBarImageColor3 = Color3.fromRGB(100, 80, 255)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.Parent = Main

local ListLayout = Instance.new("UIListLayout", Scroll)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Padding = UDim.new(0, 6)

local ScrollPad = Instance.new("UIPadding", Scroll)
ScrollPad.PaddingTop = UDim.new(0, 4)
ScrollPad.PaddingBottom = UDim.new(0, 8)

-- Label de secao
local function makeSection(txt)
    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, 0, 0, 20)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = txt
    Lbl.Font = Enum.Font.GothamBlack
    Lbl.TextSize = 10
    Lbl.TextColor3 = Color3.fromRGB(100, 80, 255)
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Scroll
    local p = Instance.new("UIPadding", Lbl)
    p.PaddingLeft = UDim.new(0, 4)
end

-- Toggle
local function makeToggle(labelText, defaultOn, callback)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, 0, 0, 40)
    Row.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
    Row.BorderSizePixel = 0
    Row.Parent = Scroll
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 8)

    local RowStroke = Instance.new("UIStroke", Row)
    RowStroke.Color = Color3.fromRGB(50, 50, 70)
    RowStroke.Thickness = 1
    RowStroke.Transparency = 0.5

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, -60, 1, 0)
    Lbl.Position = UDim2.new(0, 12, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = labelText
    Lbl.Font = Enum.Font.GothamMedium
    Lbl.TextSize = 12
    Lbl.TextColor3 = Color3.fromRGB(200, 200, 220)
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Row

    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(0, 36, 0, 18)
    Track.Position = UDim2.new(1, -48, 0.5, -9)
    Track.BackgroundColor3 = defaultOn and Color3.fromRGB(100, 80, 255) or Color3.fromRGB(50, 50, 65)
    Track.BorderSizePixel = 0
    Track.Parent = Row
    Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 12, 0, 12)
    Knob.Position = defaultOn and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
    Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Knob.BorderSizePixel = 0
    Knob.Parent = Track
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

    local state = defaultOn
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = Row

    btn.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(Track, TweenInfo.new(0.2), {
            BackgroundColor3 = state and Color3.fromRGB(100, 80, 255) or Color3.fromRGB(50, 50, 65)
        }):Play()
        TweenService:Create(Knob, TweenInfo.new(0.2), {
            Position = state and UDim2.new(1, -15, 0.5, -6) or UDim2.new(0, 3, 0.5, -6)
        }):Play()
        callback(state)
    end)

    return function() return state end
end

-- Slider
local function makeSlider(labelText, minVal, maxVal, defaultVal, callback)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, 0, 0, 52)
    Row.BackgroundColor3 = Color3.fromRGB(22, 22, 32)
    Row.BorderSizePixel = 0
    Row.Parent = Scroll
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 8)

    local RowStroke = Instance.new("UIStroke", Row)
    RowStroke.Color = Color3.fromRGB(50, 50, 70)
    RowStroke.Thickness = 1
    RowStroke.Transparency = 0.5

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, -50, 0, 18)
    Lbl.Position = UDim2.new(0, 12, 0, 6)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = labelText
    Lbl.Font = Enum.Font.GothamMedium
    Lbl.TextSize = 12
    Lbl.TextColor3 = Color3.fromRGB(200, 200, 220)
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Row

    local ValLbl = Instance.new("TextLabel")
    ValLbl.Size = UDim2.new(0, 40, 0, 18)
    ValLbl.Position = UDim2.new(1, -48, 0, 6)
    ValLbl.BackgroundTransparency = 1
    ValLbl.Text = tostring(defaultVal)
    ValLbl.Font = Enum.Font.GothamBold
    ValLbl.TextSize = 11
    ValLbl.TextColor3 = Color3.fromRGB(100, 80, 255)
    ValLbl.TextXAlignment = Enum.TextXAlignment.Right
    ValLbl.Parent = Row

    local TrackBg = Instance.new("Frame")
    TrackBg.Size = UDim2.new(1, -24, 0, 6)
    TrackBg.Position = UDim2.new(0, 12, 0, 34)
    TrackBg.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    TrackBg.BorderSizePixel = 0
    TrackBg.Parent = Row
    Instance.new("UICorner", TrackBg).CornerRadius = UDim.new(1, 0)

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((defaultVal - minVal) / (maxVal - minVal), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(100, 80, 255)
    Fill.BorderSizePixel = 0
    Fill.Parent = TrackBg
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)

    local draggingSlider = false
    TrackBg.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
            draggingSlider = true
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
            draggingSlider = false
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if draggingSlider and (inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseMove) then
            local pos = TrackBg.AbsolutePosition
            local size = TrackBg.AbsoluteSize
            local x = math.clamp((inp.Position.X - pos.X) / size.X, 0, 1)
            local val = math.floor(minVal + x * (maxVal - minVal))
            Fill.Size = UDim2.new(x, 0, 1, 0)
            ValLbl.Text = tostring(val)
            callback(val)
        end
    end)
end

-- Botao grande
local function makeBigButton(labelText, color, callback)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, 0, 0, 40)
    Row.BackgroundColor3 = color
    Row.BorderSizePixel = 0
    Row.Parent = Scroll
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 8)

    local RowStroke = Instance.new("UIStroke", Row)
    RowStroke.Color = Color3.fromRGB(255, 255, 255)
    RowStroke.Thickness = 1
    RowStroke.Transparency = 0.85

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, 0, 1, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = labelText
    Lbl.Font = Enum.Font.GothamBlack
    Lbl.TextSize = 13
    Lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    Lbl.TextXAlignment = Enum.TextXAlignment.Center
    Lbl.Parent = Row

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = Row

    btn.MouseButton1Click:Connect(function()
        callback(Row, Lbl)
    end)

    return Row, Lbl
end

-- Logica grafico
local function isPlayerCharacter(model)
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character == model then return true end
    end
    return false
end

local function stripVisuals(obj)
    local model = obj:FindFirstAncestorOfClass("Model")
    local isPlayer = model and isPlayerCharacter(model)
    if obj:IsA("Accessory") or obj:IsA("Clothing") then
        if obj:FindFirstAncestorOfClass("Model") then obj:Destroy() end
    end
    if not isPlayer then
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or
           obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Highlight") then
            obj.Enabled = false
        end
        if obj:IsA("Explosion") then obj:Destroy() end
        if obj:IsA("MeshPart") then obj.TextureID = "" end
    end
    if obj:IsA("BasePart") then
        obj.Material = Enum.Material.Plastic
        obj.Reflectance = 0
        obj.CastShadow = false
    end
    if obj:IsA("SurfaceAppearance") or obj:IsA("Texture") or obj:IsA("Decal") then
        obj:Destroy()
    end
end

local fpsState = {
    enabled = false, original = nil,
    effectStates = {}, atmosphereStates = {}, conn = nil
}

local function setFPSBoost(enabled)
    if enabled then
        if not fpsState.original then
            fpsState.original = {
                GlobalShadows = Lighting.GlobalShadows,
                FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
                EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
                EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
                Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
                Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
            }
        end
        pcall(function() if setfpscap then setfpscap(9999) end end)
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 1000000
        Lighting.FogStart = 0
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.Brightness = 1
        fpsState.effectStates = {}
        fpsState.atmosphereStates = {}
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("ColorCorrectionEffect") or
               v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect") then
                fpsState.effectStates[v] = v.Enabled
                v.Enabled = false
            elseif v:IsA("Atmosphere") then
                fpsState.atmosphereStates[v] = {Density=v.Density, Haze=v.Haze, Glare=v.Glare}
                v.Density = 0; v.Haze = 0; v.Glare = 0
            end
        end
        for _, obj in ipairs(workspace:GetDescendants()) do pcall(stripVisuals, obj) end
        if fpsState.conn then fpsState.conn:Disconnect() end
        fpsState.conn = workspace.DescendantAdded:Connect(function(obj)
            if fpsState.enabled then pcall(stripVisuals, obj) end
        end)
        fpsState.enabled = true
    else
        fpsState.enabled = false
        if fpsState.conn then fpsState.conn:Disconnect(); fpsState.conn = nil end
        if fpsState.original then
            local o = fpsState.original
            Lighting.GlobalShadows = o.GlobalShadows
            Lighting.FogEnd = o.FogEnd; Lighting.FogStart = o.FogStart
            Lighting.EnvironmentDiffuseScale = o.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = o.EnvironmentSpecularScale
            Lighting.Brightness = o.Brightness; Lighting.ClockTime = o.ClockTime
            Lighting.Ambient = o.Ambient; Lighting.OutdoorAmbient = o.OutdoorAmbient
        end
        for inst, wasEnabled in pairs(fpsState.effectStates) do
            if inst and inst.Parent then inst.Enabled = wasEnabled end
        end
        for inst, state in pairs(fpsState.atmosphereStates) do
            if inst and inst.Parent and state then
                inst.Density = state.Density; inst.Haze = state.Haze; inst.Glare = state.Glare
            end
        end
        fpsState.effectStates = {}; fpsState.atmosphereStates = {}
    end
end

local function setResolution(enabled)
    if enabled then
        if resConn then return end
        resConn = RunService.RenderStepped:Connect(function()
            Camera.CFrame = Camera.CFrame * CFrame.new(0,0,0, 1,0,0, 0,RESOLUTION_SCALE,0, 0,0,1)
        end)
    else
        if resConn then resConn:Disconnect(); resConn = nil end
    end
end

-- Logica iniciar (clone)
local function startClone(statusRow, statusLbl)
    if isScriptActive then return end
    isScriptActive = true
    statusRow.BackgroundColor3 = Color3.fromRGB(40, 167, 69)
    statusLbl.Text = "ATIVO"

    spawn(function()
        pcall(function()
            local character = LocalPlayer.Character
            if not character then
                isScriptActive = false
                statusRow.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
                statusLbl.Text = "INICIAR"
                return
            end

            local humanoid = character:FindFirstChildOfClass("Humanoid")
            local backpack = LocalPlayer.Backpack
            if not humanoid or not backpack then
                isScriptActive = false
                statusRow.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
                statusLbl.Text = "INICIAR"
                return
            end

            local clonador = nil
            for _, item in pairs(backpack:GetChildren()) do
                if item:IsA("Tool") then
                    local itemName = item.Name:lower()
                    if string.find(itemName, "clonador") or string.find(itemName, "clone") then
                        clonador = item
                        break
                    end
                end
            end

            if not clonador then
                isScriptActive = false
                statusRow.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
                statusLbl.Text = "SEM CLONADOR"
                task.wait(2)
                statusRow.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
                statusLbl.Text = "INICIAR"
                return
            end

            humanoid:UnequipTools()
            humanoid:EquipTool(clonador)

            local tools = {}
            for _, item in pairs(backpack:GetChildren()) do
                if item:IsA("Tool") and item ~= clonador then
                    table.insert(tools, item)
                    item.Parent = character
                end
            end

            statusLbl.Text = "CLONANDO..."

            local start = tick()
            while tick() - start < 0.5 and isScriptActive do
                local tool = character:FindFirstChild(clonador.Name)
                if tool and tool:IsA("Tool") then
                    tool:Activate()
                end
                task.wait()
            end

            task.wait(0.1)

            for _, tool in ipairs(tools) do
                if tool.Parent == character then
                    tool.Parent = backpack
                end
            end
        end)

        isScriptActive = false
        statusRow.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
        statusLbl.Text = "INICIAR"
    end)
end

-- Logica speed
local function toggleSpeed(row, lbl)
    speedActive = not speedActive
    if speedActive then
        row.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
        lbl.Text = "SPEED ON (" .. speedValue .. ")"
        speedConnection = RunService.Heartbeat:Connect(function()
            pcall(function()
                local character = LocalPlayer.Character
                if character and speedActive then
                    local hum = character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.WalkSpeed ~= speedValue then
                        hum.WalkSpeed = speedValue
                    end
                end
            end)
        end)
    else
        row.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        lbl.Text = "SPEED (" .. speedValue .. ")"
        if speedConnection then
            speedConnection:Disconnect()
            speedConnection = nil
        end
        pcall(function()
            local character = LocalPlayer.Character
            if character then
                local hum = character:FindFirstChildOfClass("Humanoid")
                if hum then hum.WalkSpeed = 16 end
            end
        end)
    end
end

-- Montar secoes e botoes no scroll
makeSection("ACOES")
local iniciarRow, iniciarLbl = makeBigButton("INICIAR", Color3.fromRGB(100, 80, 255), function(row, lbl)
    startClone(row, lbl)
end)

local speedRow, speedLbl = makeBigButton("SPEED (" .. speedValue .. ")", Color3.fromRGB(200, 50, 50), function(row, lbl)
    toggleSpeed(row, lbl)
end)

makeSection("GRAFICO")
makeToggle("FPS Boost (Lighting)", true, function(v) setFPSBoost(v) end)
makeToggle("Reducao de Resolucao", true, function(v) setResolution(v) end)
makeToggle("Sem Sombras", true, function(v)
    Lighting.GlobalShadows = not v
end)

makeSection("RESOLUCAO")
makeSlider("Escala Vertical", 30, 100, 65, function(v)
    RESOLUTION_SCALE = v / 100
end)

makeSection("SPEED")
makeSlider("Velocidade", 16, 100, 29, function(v)
    speedValue = v
    if speedActive then
        speedLbl.Text = "SPEED ON (" .. v .. ")"
    else
        speedLbl.Text = "SPEED (" .. v .. ")"
    end
end)

-- Arrastar
local dragging2, dragStart, startPos2
TitleBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging2 = true
        dragStart = inp.Position
        startPos2 = Main.Position
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging2 = false
    end
end)
UserInputService.InputChanged:Connect(function(inp)
    if dragging2 and (inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseMove) then
        local delta = inp.Position - dragStart
        Main.Position = UDim2.new(
            startPos2.X.Scale, startPos2.X.Offset + delta.X,
            startPos2.Y.Scale, startPos2.Y.Offset + delta.Y
        )
        Shadow.Position = UDim2.new(
            Main.Position.X.Scale, Main.Position.X.Offset + 2,
            Main.Position.Y.Scale, Main.Position.Y.Offset + 2
        )
    end
end)

-- Fechar / reabrir
CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    Shadow.Visible = false
    OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
    OpenBtn.Visible = false
    Main.Visible = true
    Shadow.Visible = true
end)

-- Ativar grafico ao iniciar
task.spawn(function()
    task.wait(1)
    setFPSBoost(true)
    setResolution(true)
end)
