--[[
    MEMORYECHOSYSTEM.LUA
    Sistem untuk efek emosional barang, memory visions, dan world transformations
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local MemoryEchoSystem = {}
MemoryEchoSystem.ActiveEchoes = {}
MemoryEchoSystem.EchoVisions = {}

-- ========== TRIGGER MEMORY ECHO ==========
function MemoryEchoSystem:TriggerMemoryEcho(item, player)
    if not item.Emotion then
        return false
    end

    local echoID = "echo_" .. item.ID .. "_" .. tick()
    local effect = Constants.EmotionEffects[item.Emotion]

    if not effect then
        return false
    end

    local echo = {
        ID = echoID,
        ItemID = item.ID,
        Player = player,
        Emotion = item.Emotion,
        Effect = effect,
        StartTime = tick(),
        Duration = Config.MemoryEcho.EffectDuration,
        Intensity = Config.MemoryEcho.EchoIntensity,
        IsActive = true,
    }

    table.insert(self.ActiveEchoes, echo)

    if Config.Debug then
        print("[MemoryEchoSystem] Memory echo triggered for: " .. item.Template.Name)
    end

    return true, echo
end

-- ========== APPLY WORLD TRANSFORMATION ==========
function MemoryEchoSystem:ApplyWorldTransformation(echo)
    local effect = echo.Effect

    -- Warna dunia berubah
    if game:GetService("Lighting") then
        local lighting = game:GetService("Lighting")
        
        -- Tint warna dunia
        lighting.ColorShiftTop = effect.ColorTint
        lighting.ColorShiftBottom = effect.ColorTint
        
        -- Adjust ambient
        if echo.Emotion == Constants.Emotions.SAD then
            lighting.Ambient = Color3.fromRGB(100, 100, 120)
            lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 120)
        elseif echo.Emotion == Constants.Emotions.HAPPY then
            lighting.Ambient = Color3.fromRGB(200, 200, 180)
            lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 180)
        end
    end

    -- Play music effect
    self:PlayEmotionMusic(echo.Emotion)

    return true
end

-- ========== CREATE MEMORY VISION ==========
function MemoryEchoSystem:CreateMemoryVision(item, player)
    local visionID = "vision_" .. item.ID .. "_" .. tick()
    
    local vision = {
        ID = visionID,
        ItemID = item.ID,
        Player = player,
        Type = "memory_vision",
        Duration = 5,
        StartTime = tick(),
        Content = {
            FlashbackMoment = "Pemilik sedang menangis saat kehilangan ini",
            Location = item.LastSeenPosition or Vector3.new(0, 0, 0),
            Emotion = item.Emotion,
            Sound = "mysterious_whisper",
        }
    }

    table.insert(self.EchoVisions, vision)

    if Config.Debug then
        print("[MemoryEchoSystem] Memory vision created for: " .. item.Template.Name)
    end

    return vision
end

-- ========== PLAY EMOTION MUSIC ==========
function MemoryEchoSystem:PlayEmotionMusic(emotion)
    local musicMap = {
        happy = "rbxassetid://0", -- Upbeat music
        sad = "rbxassetid://0",   -- Melancholic music
        angry = "rbxassetid://0", -- Intense music
        mysterious = "rbxassetid://0", -- Mysterious music
        nostalgic = "rbxassetid://0", -- Nostalgic music
        scared = "rbxassetid://0", -- Suspenseful music
    }

    local musicID = musicMap[emotion] or "rbxassetid://0"
    
    -- Create sound effect di dunia game
    if game:GetService("SoundService") then
        local sound = Instance.new("Sound")
        sound.SoundId = musicID
        sound.Volume = Config.Audio.AmbianceVolume
        sound.Parent = workspace
        
        spawn(function()
            sound:Play()
            wait(Config.MemoryEcho.EffectDuration)
            sound:Destroy()
        end)
    end
end

-- ========== CREATE GLITCH EFFECT (Timeline anomaly) ==========
function MemoryEchoSystem:CreateGlitchEffect(position, intensity)
    local glitchEffect = {
        Position = position,
        Intensity = intensity or 1,
        Duration = Constants.EffectPresets.GlitchEffect.Duration,
        StartTime = tick(),
    }

    -- Visual glitch: flicker parts di area
    local region = Region3.new(position - Vector3.new(20, 20, 20), position + Vector3.new(20, 20, 20))
    region = region:ExpandToGrid(4)

    local parts = workspace:FindPartBoundsInRadius(position, 30)
    
    for _, part in pairs(parts) do
        if part.Parent ~= game.Players:GetPlayers()[1].Character then
            spawn(function()
                local originalTransparency = part.Transparency
                for i = 1, 5 do
                    part.Transparency = 0.5
                    wait(0.05)
                    part.Transparency = originalTransparency
                    wait(0.05)
                end
            end)
        end
    end

    return glitchEffect
end

-- ========== UPDATE ACTIVE ECHOES ==========
function MemoryEchoSystem:UpdateActiveEchoes()
    local now = tick()
    local completedEchoes = {}

    for i, echo in pairs(self.ActiveEchoes) do
        local elapsed = now - echo.StartTime

        if elapsed >= echo.Duration then
            -- Echo selesai
            self:ResetWorldTransformation()
            table.insert(completedEchoes, i)
        end
    end

    -- Remove completed echoes
    for i = #completedEchoes, 1, -1 do
        table.remove(self.ActiveEchoes, completedEchoes[i])
    end
end

-- ========== UPDATE MEMORY VISIONS ==========
function MemoryEchoSystem:UpdateMemoryVisions()
    local now = tick()
    local completedVisions = {}

    for i, vision in pairs(self.EchoVisions) do
        local elapsed = now - vision.StartTime

        if elapsed >= vision.Duration then
            table.insert(completedVisions, i)
        end
    end

    -- Remove completed visions
    for i = #completedVisions, 1, -1 do
        table.remove(self.EchoVisions, completedVisions[i])
    end
end

-- ========== RESET WORLD TRANSFORMATION ==========
function MemoryEchoSystem:ResetWorldTransformation()
    local lighting = game:GetService("Lighting")
    
    -- Reset ke warna normal
    lighting.ColorShiftTop = Color3.fromRGB(255, 255, 255)
    lighting.ColorShiftBottom = Color3.fromRGB(255, 255, 255)
    lighting.Ambient = Color3.fromRGB(200, 200, 200)
    lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
end

-- ========== GET ACTIVE ECHO ==========
function MemoryEchoSystem:GetActiveEcho()
    if #self.ActiveEchoes > 0 then
        return self.ActiveEchoes[1]
    end
    return nil
end

-- ========== GET NEARBY ECHOES ==========
function MemoryEchoSystem:GetNearbyEchoes(position, radius)
    local nearbyEchoes = {}

    for _, echo in pairs(self.ActiveEchoes) do
        -- Biasanya echo ada di dekat pemain
        local distance = (position - (echo.Player.Character.HumanoidRootPart.Position or position)).Magnitude
        
        if distance <= radius then
            table.insert(nearbyEchoes, echo)
        end
    end

    return nearbyEchoes
end

-- ========== START ECHO UPDATES ==========
function MemoryEchoSystem:StartEchoUpdates()
    spawn(function()
        while true do
            wait(0.1)
            
            self:UpdateActiveEchoes()
            self:UpdateMemoryVisions()
        end
    end)
end

-- ========== INTENSITY EFFECT (Fades in/out) ==========
function MemoryEchoSystem:AdjustIntensity(echoID, newIntensity)
    for _, echo in pairs(self.ActiveEchoes) do
        if echo.ID == echoID then
            echo.Intensity = math.min(1, math.max(0, newIntensity))
            return true
        end
    end
    return false
end

-- ========== INITIALIZE ==========
function MemoryEchoSystem:Initialize()
    self:StartEchoUpdates()
    self:ResetWorldTransformation() -- Start dengan normal world
    
    if Config.Debug then
        print("[MemoryEchoSystem] Initialized")
    end
end

return MemoryEchoSystem
