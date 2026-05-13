--[[
    TIMELINESYSTEM.LUA
    Sistem untuk time travel, alternate timelines, dan world state changes
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local TimelineSystem = {}
TimelineSystem.CurrentTimeline = "present"
TimelineSystem.Timelines = {}
TimelineSystem.TimelineStates = {}
TimelineSystem.ActivePortals = {}

-- ========== TIMELINE DATA ==========
TimelineSystem.Timelines.past = {
    Name = "Masa Lalu",
    TimeOffset = -50, -- 50 tahun ke belakang (fictional)
    WeatherEffect = "sunny",
    LightingColor = Color3.fromRGB(255, 200, 100),
    NPCState = "younger",
    BuildingState = "old",
    Description = "Dunia 50 tahun yang lalu...",
}

TimelineSystem.Timelines.present = {
    Name = "Masa Kini",
    TimeOffset = 0,
    WeatherEffect = "normal",
    LightingColor = Color3.fromRGB(255, 255, 255),
    NPCState = "normal",
    BuildingState = "modern",
    Description = "Dunia saat ini...",
}

TimelineSystem.Timelines.future = {
    Name = "Masa Depan",
    TimeOffset = 100, -- 100 tahun ke depan
    WeatherEffect = "cyber_rain",
    LightingColor = Color3.fromRGB(100, 200, 255),
    NPCState = "older",
    BuildingState = "futuristic",
    Description = "Dunia 100 tahun ke depan...",
}

-- ========== CREATE TIMELINE PORTAL ==========
function TimelineSystem:CreateTimelinePortal(fromTimeline, toTimeline, position)
    local portalID = "portal_" .. fromTimeline .. "_" .. toTimeline .. "_" .. tick()

    local portal = {
        ID = portalID,
        FromTimeline = fromTimeline,
        ToTimeline = toTimeline,
        Position = position,
        Active = true,
        CreatedAt = tick(),
        UsageCount = 0,
        RequiredItem = "time_watch", -- Special item to activate
        Radius = 10,
        EffectIntensity = 1,
    }

    table.insert(self.ActivePortals, portal)

    if Config.Debug then
        print("[TimelineSystem] Portal created: " .. fromTimeline .. " -> " .. toTimeline)
    end

    return portal
end

-- ========== ENTER TIMELINE ==========
function TimelineSystem:EnterTimeline(targetTimeline, player)
    if not self.Timelines[targetTimeline] then
        return false, "Timeline tidak ditemukan"
    end

    local previousTimeline = self.CurrentTimeline
    self.CurrentTimeline = targetTimeline

    -- Apply timeline effects
    self:ApplyTimelineEffects(targetTimeline)

    if Config.Debug then
        print("[TimelineSystem] " .. player.Name .. " entered timeline: " .. targetTimeline)
    end

    return true, "Kamu masuk timeline: " .. self.Timelines[targetTimeline].Name
end

-- ========== APPLY TIMELINE EFFECTS ==========
function TimelineSystem:ApplyTimelineEffects(timeline)
    local timelineData = self.Timelines[timeline]

    if not timelineData then
        return
    end

    -- Ubah lighting
    local lighting = game:GetService("Lighting")
    lighting.ColorShiftTop = timelineData.LightingColor
    lighting.ColorShiftBottom = timelineData.LightingColor

    -- Ubah weather
    self:ChangeWeather(timelineData.WeatherEffect)

    -- Ubah building state
    self:ChangeWorldAppearance(timeline)

    -- Play timeline shift sound
    self:PlayTimelineShiftEffect()
end

-- ========== CHANGE WEATHER ==========
function TimelineSystem:ChangeWeather(weatherType)
    local weatherEffects = {
        sunny = function()
            local lighting = game:GetService("Lighting")
            lighting.Ambient = Color3.fromRGB(255, 255, 200)
            lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 200)
            lighting.Brightness = 1.5
        end,
        normal = function()
            local lighting = game:GetService("Lighting")
            lighting.Ambient = Color3.fromRGB(200, 200, 200)
            lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
            lighting.Brightness = 1
        end,
        cyber_rain = function()
            local lighting = game:GetService("Lighting")
            lighting.Ambient = Color3.fromRGB(100, 200, 255)
            lighting.OutdoorAmbient = Color3.fromRGB(100, 200, 255)
            lighting.Brightness = 0.8
        end,
        fog = function()
            local lighting = game:GetService("Lighting")
            lighting.FogStart = 100
            lighting.FogEnd = 500
            lighting.Brightness = 0.6
        end,
    }

    if weatherEffects[weatherType] then
        weatherEffects[weatherType]()
    end
end

-- ========== CHANGE WORLD APPEARANCE ==========
function TimelineSystem:ChangeWorldAppearance(timeline)
    local parts = workspace:GetDescendants()

    for _, part in pairs(parts) do
        if part:IsA("BasePart") then
            if timeline == "past" then
                part.Color = Color3.fromRGB(150, 120, 80) -- Warna tua
                part.Material = Enum.Material.Wood
            elseif timeline == "present" then
                part.Color = Color3.fromRGB(200, 200, 200) -- Warna normal
                part.Material = Enum.Material.Concrete
            elseif timeline == "future" then
                part.Color = Color3.fromRGB(100, 150, 200) -- Warna futuristik
                part.Material = Enum.Material.Neon
            end
        end
    end
end

-- ========== PLAY TIMELINE SHIFT EFFECT ==========
function TimelineSystem:PlayTimelineShiftEffect()
    -- Create visual glitch effect
    if game.Players:GetPlayers()[1] then
        local camera = workspace.CurrentCamera
        
        spawn(function()
            for i = 1, 10 do
                camera.CFrame = camera.CFrame * CFrame.new(math.random(-2, 2), math.random(-2, 2), 0)
                wait(0.05)
            end
        end)
    end

    -- Play sound
    if game:GetService("SoundService") then
        local sound = Instance.new("Sound")
        sound.SoundId = Constants.Sounds.TimelineShift
        sound.Volume = 0.5
        sound.Parent = workspace
        
        spawn(function()
            sound:Play()
            wait(2)
            sound:Destroy()
        end)
    end
end

-- ========== WORLD STATE CHANGE (timeline affects world) ==========
function TimelineSystem:ChangeWorldState(changes)
    -- Changes format: {NPCsDisappear = {}, BuildingsChange = {}, WeatherChange = "rain"}
    
    if changes.NPCsDisappear then
        -- NPCs disappear in this timeline
        for _, npcID in pairs(changes.NPCsDisappear) do
            -- Handle NPC disappearance
        end
    end

    if changes.BuildingsChange then
        -- Buildings berubah
        for buildingID, newState in pairs(changes.BuildingsChange) do
            -- Handle building changes
        end
    end

    if changes.MonstersAppear then
        -- Monsters muncul
        for _, monsterType in pairs(changes.MonstersAppear) do
            -- Spawn monsters
        end
    end

    return true
end

-- ========== GET PORTAL AT POSITION ==========
function TimelineSystem:GetPortalAtPosition(position, radius)
    for _, portal in pairs(self.ActivePortals) do
        if (portal.Position - position).Magnitude <= radius then
            return portal
        end
    end
    return nil
end

-- ========== ACTIVATE PORTAL (WITH ITEM) ==========
function TimelineSystem:ActivatePortal(portalID, player, inventory)
    local portal = nil
    
    for _, p in pairs(self.ActivePortals) do
        if p.ID == portalID then
            portal = p
            break
        end
    end

    if not portal then
        return false, "Portal tidak ditemukan"
    end

    -- Check if player has required item
    local hasRequiredItem = false
    if portal.RequiredItem then
        for _, item in pairs(inventory) do
            if item.ID == portal.RequiredItem then
                hasRequiredItem = true
                break
            end
        end
    end

    if not hasRequiredItem then
        return false, "Kamu membutuhkan " .. portal.RequiredItem .. " untuk membuka portal ini!"
    end

    portal.UsageCount = portal.UsageCount + 1

    -- Enter timeline
    return self:EnterTimeline(portal.ToTimeline, player)
end

-- ========== WRONG ITEM RETURN (Timeline breaks) ==========
function TimelineSystem:TimelineBreak()
    local breakingChanges = {
        NPCsDisappear = {"npc_1", "npc_3"},
        BuildingsChange = {"building_1", "building_2"},
        MonstersAppear = {"shadow_creature", "time_wraith"},
    }

    self:ChangeWorldState(breakingChanges)

    -- Create chaos effect
    spawn(function()
        for i = 1, 20 do
            local pos = Vector3.new(math.random(-500, 500), 50, math.random(-500, 500))
            -- Create visual glitch at random positions
            wait(0.1)
        end
    end)

    return "Timeline rusak! Barang dikembalikan ke timeline yang salah!"
end

-- ========== TIMELINE STABILITY CHECK ==========
function TimelineSystem:CheckTimelineStability()
    -- Setiap item yang dikembalikan dengan salah mempengaruhi timeline stability
    local wrongReturns = self.TimelineStates.WrongReturns or 0
    
    if wrongReturns > 3 then
        self:TimelineBreak()
    end
end

-- ========== INITIALIZE ==========
function TimelineSystem:Initialize()
    self.TimelineStates = {
        WrongReturns = 0,
        CorrectReturns = 0,
    }
    
    -- Create starting portal
    self:CreateTimelinePortal("present", "past", Vector3.new(0, 50, -200))
    self:CreateTimelinePortal("present", "future", Vector3.new(0, 50, 200))

    if Config.Debug then
        print("[TimelineSystem] Initialized with " .. #self.Timelines .. " timelines")
    end
end

return TimelineSystem
