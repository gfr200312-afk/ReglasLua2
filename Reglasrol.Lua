local reglas = {
    ["1.1.1"] = "IC (In Character): Acciones e info SOLO de tu personaje.",
    ["1.1.2"] = "OOC (Out Of Character): Todo lo que dices o haces fuera del personaje.",
    ["1.1.3"] = "PJ (Personaje): Tu alter ego en el servidor, con historia única.",
    ["1.2.1"] = "DM (DeathMatch): Matar sin motivo de rol.",
    -- ... agrega más reglas aquí ...
}

-- Crear GUI blanca y negra minimalista
local gui = Instance.new("ScreenGui")
gui.Name = "RolPlayVisualMinimal"
gui.Parent = game.CoreGui

local mainFrame = Instance.new("Frame")
mainFrame.Parent = gui
mainFrame.BackgroundColor3 = Color3.new(1, 1, 1)
mainFrame.BorderSizePixel = 0
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -140)
mainFrame.Size = UDim2.new(0, 400, 0, 280)
mainFrame.BackgroundTransparency = 0.05

local titleLabel = Instance.new("TextLabel")
titleLabel.Parent = mainFrame
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Buscador de Reglas Rol Play"
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextColor3 = Color3.new(0, 0, 0)
titleLabel.TextScaled = true

local carFrame = Instance.new("Frame")
carFrame.Parent = mainFrame
carFrame.BackgroundTransparency = 1
carFrame.Position = UDim2.new(0, 0, 0, 180)
carFrame.Size = UDim2.new(1, 0, 0, 90)

local carLabel = Instance.new("TextLabel")
carLabel.Parent = carFrame
carLabel.Text = "🚗"
carLabel.Font = Enum.Font.GothamBold
carLabel.TextScaled = true
carLabel.Size = UDim2.new(0, 60, 0, 60)
carLabel.BackgroundTransparency = 1
carLabel.TextColor3 = Color3.new(0, 0, 0)
carLabel.Position = UDim2.new(0, 0, 0, 15)

local shineFrame = Instance.new("Frame")
shineFrame.Parent = carFrame
shineFrame.BackgroundColor3 = Color3.new(1, 1, 1)
shineFrame.Size = UDim2.new(0, 20, 0, 20)
shineFrame.Position = UDim2.new(0, 35, 0, 35)
shineFrame.BackgroundTransparency = 0.3
shineFrame.BorderSizePixel = 0

-- Input visual para buscar reglas
local inputBox = Instance.new("TextBox")
inputBox.Parent = mainFrame
inputBox.PlaceholderText = "Escribe el número (ej: 1.1.1)"
inputBox.Size = UDim2.new(0.7, 0, 0, 40)
inputBox.Position = UDim2.new(0.15, 0, 0, 60)
inputBox.Font = Enum.Font.Gotham
inputBox.TextColor3 = Color3.new(0, 0, 0)
inputBox.BackgroundColor3 = Color3.new(1, 1, 1)
inputBox.BackgroundTransparency = 0.1
inputBox.BorderSizePixel = 0
inputBox.TextScaled = true

local resultadoLabel = Instance.new("TextLabel")
resultadoLabel.Parent = mainFrame
resultadoLabel.Size = UDim2.new(0.9, 0, 0, 60)
resultadoLabel.Position = UDim2.new(0.05, 0, 0, 110)
resultadoLabel.BackgroundTransparency = 1
resultadoLabel.Text = ""
resultadoLabel.Font = Enum.Font.GothamSemibold
resultadoLabel.TextColor3 = Color3.new(0, 0, 0)
resultadoLabel.TextScaled = true
resultadoLabel.TextWrapped = true

-- Animación del auto y el brillo
spawn(function()
    while gui.Parent do
        for i = 0, 320, 8 do
            carLabel.Position = UDim2.new(0, i, 0, 15)
            shineFrame.Position = UDim2.new(0, i+35, 0, 35)
            shineFrame.BackgroundTransparency = 0.3 + 0.5 * math.abs(math.sin(i/50))
            wait(0.03)
        end
        wait(0.4)
        for i = 320, 0, -8 do
            carLabel.Position = UDim2.new(0, i, 0, 15)
            shineFrame.Position = UDim2.new(0, i+35, 0, 35)
            shineFrame.BackgroundTransparency = 0.3 + 0.5 * math.abs(math.sin(i/50))
            wait(0.03)
        end
        wait(0.4)
    end
end)

-- Cuando escribes el número y presionas Enter, muestra el resultado visualmente
inputBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local num = inputBox.Text
        resultadoLabel.Text = reglas[num] and reglas[num] or "No se encontró esa regla."
    end
end)
