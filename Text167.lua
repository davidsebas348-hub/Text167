--// TELEPORT 1-10 + 1_double-10_double (SIN REJOIN) CON TOGGLE SECUENCIAL
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local FINAL_POS = Vector3.new(1187, 620, -737)

local firstSet = {
    {Parent="1", Name="1"},
    {Parent="2", Name="2"},
    {Parent="3", Name="3"},
    {Parent="4", Name="4"},
    {Parent="5", Name="5"},
    {Parent="6", Name="6"},
    {Parent="7", Name="7"},
    {Parent="8", Name="8"},
    {Parent="9", Name="9"},
    {Parent="10", Name="10"},
}

local secondSet = {
    {Parent="1", Name="1_double"},
    {Parent="2", Name="2_double"},
    {Parent="3", Name="3_double"},
    {Parent="4", Name="4_double"},
    {Parent="5", Name="5_double"},
    {Parent="6", Name="6_double"},
    {Parent="7", Name="7_double"},
    {Parent="8", Name="8_double"},
    {Parent="9", Name="9_double"},
    {Parent="10", Name="10_double"},
}

-- TOGGLE GLOBAL
if _G.TeleportLoop2 then
    _G.TeleportLoop2 = false
    return
end
_G.TeleportLoop2 = true

-- Obtener HumanoidRootPart
local function getHRP()
    local char = player.Character or player.CharacterAdded:Wait()
    return char:WaitForChild("HumanoidRootPart")
end

-- Buscar parte
local function findPart(name, parentName)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Name == name and obj.Parent and obj.Parent.Name == parentName then
            return obj
        end
    end
end

-- Teleport secuencial de un set
local function teleportSet(set)
    local hrp = getHRP()
    for _, info in ipairs(set) do
        if not _G.TeleportLoop2 then break end -- chequea toggle
        local part = findPart(info.Name, info.Parent)
        if part then
            part.Anchored = false
            part.CanCollide = false
            part.CFrame = hrp.CFrame * CFrame.new(0,3,0)
        end
        task.wait(0.5)
    end
end

-- LOOP PRINCIPAL
spawn(function()
    local hrp = getHRP()
    while _G.TeleportLoop2 do
        teleportSet(firstSet)
        teleportSet(secondSet)

        -- Teletransportar jugador al final
        if _G.TeleportLoop2 then
            hrp.CFrame = CFrame.new(FINAL_POS)
        end

        task.wait(20) -- espera antes de repetir el ciclo
    end
end)
