--[[
    DREAMWORLDSYSTEM.LUA
    Sistem untuk dunia mimpi yang unik dengan puzzle, parkour, dan emotional stories
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local DreamWorldSystem = {}
DreamWorldSystem.ActiveDreams = {}
DreamWorldSystem.DreamTemplates = {}

-- ========== DREAM TEMPLATES ==========
DreamWorldSystem.DreamTemplates = {
    {
        ID = "upside_down_city",
        Name = "Kota Terbalik",
        Description = "Dunia di mana gravitasi terbalik",
        Type = "puzzle",
        Difficulty = 2,
        Objectives = {
            "Naik ke langit",
            "Cari kristal biru",
            "Kembali ke pintu keluar"
        },
        Gravity = Vector3.new(0, 10, 0), -- Reverse gravity
        Music = "rbxassetid://0",
        Duration = 180,
        Reward = 100,
    },
    {
        ID = "sky_ocean",
        Name = "Laut di Langit",
        Description = "Laut yang mengapung di langit dengan pulau-pulau fantasi",
        Type = "exploration",
        Difficulty = 1,
        Objectives = {
            "Jelajahi pulau-pulau",
            "Temukan memori tersembunyi",
            "Kumpulkan 5 cahaya",
        },
        Platforms = "floating",
        Music = "rbxassetid://0",
        Duration = 240,
        Reward = 150,
    },
    {
        ID = "dark_forest",
        Name = "Hutan Gelap Bermata",
        Description = "Hutan penuh mata yang mengikuti setiap gerakan",
        Type = "horror_puzzle",
        Difficulty = 3,
        Objectives = {
            "Jangan dilihat mata itu",
            "Cari jalan keluar",
            "Kumpulkan fragmen memori",
        },
        Environment = "scary",
        Music = "rbxassetid://0",
        Duration = 120,
        Reward = 200,
    },
    {
        ID = "no_gravity_city",
        Name = "Kota Tanpa Gravitasi",
        Description = "Kota modern yang melayang-layang di ruang kosong",
        Type = "parkour",
        Difficulty = 2,
        Objectives = {
            "Lompat antar bangunan",
            "Hindari trap",
            "Capai menara emas",
        },
        Gravity = Vector3.new(0, 0, 0), -- No gravity
        Music = "rbxassetid://0",
        Duration = 150,
        Reward = 120,
    },
}

-- ========== ENTER DREAM WORLD ==========
function DreamWorldSystem:EnterDreamWorld(itemID, player)
    if #self.ActiveDreams >= Config.DreamWorld.MaxDreamPlayers then
        return false, "Dunia mimpi penuh! Coba nanti"
    end

    -- Pilih random dream template
    local template = self.DreamTemplates[math.random(1, #self.DreamTemplates)]
    
    local dreamSession = {
        ID = "dream_" .. itemID .. "_" .. tick(),
        ItemID = itemID,
        Player = player,
        TemplateID = template.ID,
        Template = template,
        EnterTime = tick(),
        MaxDuration = Config.DreamWorld.DreamDuration,
        Progress = 0,
        ObjectivesCompleted = {},
        CurrentObjective = 1,
        Puzzles = self:GeneratePuzzles(template),
        IsActive = true,
    }

    table.insert(self.ActiveDreams, dreamSession)

    -- Apply dream world effects
    self:ApplyDreamEffects(dreamSession)

    if Config.Debug then
        print("[DreamWorldSystem] Dream entered: " .. template.Name .. " for " .. player.Name)
    end

    return true, dreamSession
end

-- ========== APPLY DREAM EFFECTS ==========
function DreamWorldSystem:ApplyDreamEffects(dream)
    local template = dream.Template

    -- Change world appearance
    local lighting = game:GetService("Lighting")
    
    if template.ID == "upside_down_city" then
        lighting.ColorShiftTop = Color3.fromRGB(150, 100, 200)
        lighting.Brightness = 0.7
        
        -- Reverse gravity for player
        workspace.Gravity = 50 -- Negative-ish gravity effect
    elseif template.ID == "sky_ocean" then
        lighting.ColorShiftTop = Color3.fromRGB(100, 200, 255)
        lighting.Brightness = 1.2
    elseif template.ID == "dark_forest" then
        lighting.ColorShiftTop = Color3.fromRGB(50, 30, 50)
        lighting.Brightness = 0.3
    elseif template.ID == "no_gravity_city" then
        workspace.Gravity = 0 -- No gravity
        lighting.ColorShiftTop = Color3.fromRGB(200, 200, 200)
        lighting.Brightness = 1
    end

    -- Play dream music
    self:PlayDreamMusic(template.Music)
end

-- ========== GENERATE PUZZLES ==========
function DreamWorldSystem:GeneratePuzzles(template)
    local puzzles = {}

    for i, objective in pairs(template.Objectives) do
        local puzzle = {
            ID = template.ID .. "_puzzle_" .. i,
            Objective = objective,
            Completed = false,
            Timer = Config.DreamWorld.PuzzleTimeout,
            Reward = template.Reward / #template.Objectives,
        }
        table.insert(puzzles, puzzle)
    end

    return puzzles
end

-- ========== UPDATE DREAM SESSION ==========
function DreamWorldSystem:UpdateDreamSession(dreamID)
    local dream = nil
    
    for _, d in pairs(self.ActiveDreams) do
        if d.ID == dreamID then
            dream = d
            break
        end
    end

    if not dream then
        return false
    end

    local elapsed = tick() - dream.EnterTime

    -- Check timeout
    if elapsed >= dream.MaxDuration then
        return self:ExitDreamWorld(dreamID, dream.Player, false)
    end

    -- Update progress
    dream.Progress = (elapsed / dream.MaxDuration) * 100

    return true
end

-- ========== COMPLETE PUZZLE ==========
function DreamWorldSystem:CompletePuzzle(dreamID, puzzleIndex)
    local dream = nil
    
    for _, d in pairs(self.ActiveDreams) do
        if d.ID == dreamID then
            dream = d
            break
        end
    end

    if not dream then
        return false
    end

    if dream.Puzzles[puzzleIndex] then
        dream.Puzzles[puzzleIndex].Completed = true
        table.insert(dream.ObjectivesCompleted, puzzleIndex)

        if Config.Debug then
            print("[DreamWorldSystem] Puzzle completed in dream: " .. dream.Template.Name)
        end

        return true
    end

    return false
end

-- ========== EXIT DREAM WORLD ==========
function DreamWorldSystem:ExitDreamWorld(dreamID, player, completedSuccessfully)
    local dreamIndex = nil
    local dream = nil
    
    for i, d in pairs(self.ActiveDreams) do
        if d.ID == dreamID then
            dream = d
            dreamIndex = i
            break
        end
    end

    if not dream then
        return false
    end

    -- Reset world
    self:ResetWorldAfterDream()

    local reward = 0
    local message = ""

    if completedSuccessfully then
        reward = dream.Template.Reward * (#dream.ObjectivesCompleted / #dream.Puzzles)
        message = "Kamu berhasil keluar dari mimpi! Reward: " .. reward
    else
        message = "Kamu keluar dari mimpi..."
    end

    -- Remove dream session
    table.remove(self.ActiveDreams, dreamIndex)

    if Config.Debug then
        print("[DreamWorldSystem] Dream exited: " .. dream.Template.Name .. " with reward: " .. reward)
    end

    return true, message, reward
end

-- ========== RESET WORLD AFTER DREAM ==========
function DreamWorldSystem:ResetWorldAfterDream()
    -- Reset gravity
    workspace.Gravity = 196.2 -- Default Roblox gravity

    -- Reset lighting
    local lighting = game:GetService("Lighting")
    lighting.ColorShiftTop = Color3.fromRGB(255, 255, 255)
    lighting.ColorShiftBottom = Color3.fromRGB(255, 255, 255)
    lighting.Brightness = 1
    lighting.FogStart = 0
    lighting.FogEnd = 100000
end

-- ========== PLAY DREAM MUSIC ==========
function DreamWorldSystem:PlayDreamMusic(musicID)
    if game:GetService("SoundService") then
        local sound = Instance.new("Sound")
        sound.SoundId = musicID
        sound.Volume = Config.Audio.AmbianceVolume
        sound.Parent = workspace
        sound.Looped = true
        
        sound:Play()
    end
end

-- ========== GET DREAM SESSION ==========
function DreamWorldSystem:GetDreamSession(dreamID)
    for _, dream in pairs(self.ActiveDreams) do
        if dream.ID == dreamID then
            return dream
        end
    end
    return nil
end

-- ========== CREATE DREAM CHALLENGE ==========
function DreamWorldSystem:CreateDreamChallenge(dreamID, challengeType)
    local dream = self:GetDreamSession(dreamID)

    if not dream then
        return nil
    end

    local challenges = {
        parkour = {
            Name = "Parkour Challenge",
            Description = "Lompat dari platform ke platform",
            Timer = 60,
        },
        puzzle = {
            Name = "Puzzle Enigma",
            Description = "Pecahkan teka-teki untuk melanjutkan",
            Timer = 90,
        },
        chase = {
            Name = "Chase Sequence",
            Description = "Lari dari bayangan",
            Timer = 45,
        },
    }

    return challenges[challengeType] or challenges.puzzle
end

-- ========== CHECK PLAYER IN DREAM ==========
function DreamWorldSystem:IsPlayerInDream(player)
    for _, dream in pairs(self.ActiveDreams) do
        if dream.Player == player then
            return true, dream
        end
    end
    return false
end

-- ========== START DREAM UPDATES ==========
function DreamWorldSystem:StartDreamUpdates()
    spawn(function()
        while true do
            wait(0.5)
            
            -- Update all active dreams
            for _, dream in pairs(self.ActiveDreams) do
                self:UpdateDreamSession(dream.ID)
            end
        end
    end)
end

-- ========== INITIALIZE ==========
function DreamWorldSystem:Initialize()
    self:StartDreamUpdates()
    
    if Config.Debug then
        print("[DreamWorldSystem] Initialized with " .. #self.DreamTemplates .. " dream templates")
    end
end

return DreamWorldSystem
