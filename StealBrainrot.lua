
-- Steal Brainrot Auto Teleport
-- Criado para funcionar no Delta Executor

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- 📌 Posição da sua base (troque para coordenada real da base)
local teleportPosition = Vector3.new(0, 10, 0)

-- Criar GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "StealPanel"
screenGui.Parent = player:WaitForChild("PlayerGui")

local stealButton = Instance.new("TextButton")
stealButton.Size = UDim2.new(0, 120, 0, 50)
stealButton.Position = UDim2.new(0.5, -60, 0.8, 0)
stealButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
stealButton.Text = "Steal (OFF)"
stealButton.TextColor3 = Color3.fromRGB(255, 255, 255)
stealButton.TextScaled = true
stealButton.Parent = screenGui

-- Controle
local autoStealEnabled = false

-- Função para teleportar Brainrot
local function teleportBrainrot(tool)
    if tool and tool.Name == "Brainrot" then
        if tool:IsA("Model") and tool.PrimaryPart then
            tool:SetPrimaryPartCFrame(CFrame.new(teleportPosition))
        elseif tool:IsA("Tool") and tool:FindFirstChild("Handle") then
            tool.Handle.CFrame = CFrame.new(teleportPosition)
        end
        print("✔ Brainrot teleportado para sua base!")
    end
end

-- Detecta quando equipa
local function onEquipped(tool)
    if autoStealEnabled and tool.Name == "Brainrot" then
        teleportBrainrot(tool)
    end
end

-- Detecta novos Tools no personagem
local function onChildAdded(child)
    if autoStealEnabled and child:IsA("Tool") then
        child.Equipped:Connect(function() onEquipped(child) end)
    end
end

-- Botão de ativação
stealButton.MouseButton1Click:Connect(function()
    autoStealEnabled = not autoStealEnabled
    stealButton.Text = autoStealEnabled and "Steal (ON)" or "Steal (OFF)"

    if autoStealEnabled then
        print("✅ Modo automático ligado: qualquer Brainrot que você equipar será teleportado.")
        for _, tool in pairs(player.Backpack:GetChildren()) do
            if tool:IsA("Tool") then
                tool.Equipped:Connect(function() onEquipped(tool) end)
            end
        end
        character.ChildAdded:Connect(onChildAdded)
    else
        print("❌ Modo automático desligado.")
    end
end)
