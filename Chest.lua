local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

local function applyScale(character)
    if not character then return end
    local humanoid = character:WaitForChild("Humanoid", 5)
    if humanoid then
        -- Multiplies your character's width and depth by 1.5x
        local bodyWidthScale = humanoid:FindFirstChild("BodyWidthScale")
        local bodyDepthScale = humanoid:FindFirstChild("BodyDepthScale")
        if bodyWidthScale and bodyDepthScale then
            bodyWidthScale.Value = 1.5
            bodyDepthScale.Value = 1.5
        end
    end
end

if localPlayer.Character then applyScale(localPlayer.Character) end
localPlayer.CharacterAdded:Connect(applyScale)
