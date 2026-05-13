--[[
    EVENTSYSTEM.LUA
    Sistem untuk dynamic events yang mempengaruhi dunia game
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local EventSystem = {}
EventSystem.ActiveEvents = {}
EventSystem.EventQueue = {}

-- ========== EVENT TEMPLATES ==========
EventSystem.Events = {
    -- Weather Events
    {
        ID = "heavy_rain",
        Name = "Hujan Deras",
        Type = "weather",
        Duration = 120,
        Effects = {ItemsHaveFloat = true, NPCsRunHome = true},
        Reward = 50,
        Difficulty = 1,
    },
    {
        ID = "thunderstorm",
        Name = "Badai Petir",
        Type = "weather",
        Duration = 180,
        Effects = {PowerOutage = true, MonsterAppear = true},
        Reward = 100,
        Difficulty = 2,
    },
    {
        ID = "heavy_fog",
        Name = "Kabut Tebal",
        Type = "weather",
        Duration = 300,
        Effects = {LowVisibility = true, MonsterAppear = true},
        Reward = 75,
        Difficulty = 2,
    },
    -- City Events
    {
        ID = "festival",
        Name = "Festival Kota",
        Type = "city",
        Duration = 600,
        Effects = {MoreNPCs = true, MoreItems = true},
        Reward = 200,
        Difficulty = 1,
    },
    {
        ID = "concert",
        Name = "Konser Musik",
        Type = "city",
        Duration = 480,
        Effects = {NPCsCrowded = true, MoreItems = true},
        Reward = 150,
        Difficulty = 1,
    },
    {
        ID = "train_crash",
        Name = "Kecelakaan Kereta",
        Type = "disaster",
        Duration = 240,
        Effects = {RareItems = true, MonsterAppear = true, NPCsPanic = true},
        Reward = 300,
        Difficulty = 3,
    },
    -- Supernatural Events
    {
        ID = "portal_leak",
        Name = "Portal Bocor",
        Type = "supernatural",
        Duration = 120,
        Effects = {MonsterInvade = true, TimeDistortion = true},
        Reward = 250,
        Difficulty = 3,
    },
    {
        ID = "shadow_invasion",
        Name = "Invasi Bayangan",
        Type = "supernatural",
        Duration = 180,
        Effects = {DarkMonstersAppear = true, PlayerCorruption = true},
        Reward = 200,
        Difficulty = 2,
    },
    {
        ID = "meteor_rain",
        Name = "Hujan Meteor Memory",
        Type = "supernatural",
        Duration = 240,
        Effects = {MemoryCrystals = true, MonsterSpawn = true},
        Reward = 400,
        Difficulty = 3,
    },
}

-- ========== TRIGGER RANDOM EVENT ==========
function EventSystem:TriggerRandomEvent()
    if math.random() > Config.Events.EventSpawnRate then
        return false
    end

    local randomEvent = self.Events[math.random(1, #self.Events)]
    return self:TriggerEvent(randomEvent.ID)
end

-- ========== TRIGGER SPECIFIC EVENT ==========
function EventSystem:TriggerEvent(eventID)
    -- Check if event already active
    for _, event in pairs(self.ActiveEvents) do
        if event.ID == eventID then
            return false, "Event sudah aktif"
        end
    end

    local eventTemplate = nil
    for _, template in pairs(self.Events) do
        if template.ID == eventID then
            eventTemplate = template
            break
        end
    end

    if not eventTemplate then
        return false, "Event tidak ditemukan"
    end

    local event = {
        ID = eventTemplate.ID .. "_" .. tick(),
        TemplateID = eventTemplate.ID,
        Template = eventTemplate,
        StartTime = tick(),
        Duration = eventTemplate.Duration,
        Effects = eventTemplate.Effects,
        IsActive = true,
    }

    table.insert(self.ActiveEvents, event)

    -- Apply event effects
    self:ApplyEventEffects(event)

    if Config.Debug then
        print("[EventSystem] Event triggered: " .. eventTemplate.Name)
    end

    return true, event
end

-- ========== APPLY EVENT EFFECTS ==========
function EventSystem:ApplyEventEffects(event)
    local effects = event.Effects

    if effects.ItemsHaveFloat then
        self:FloatItems()
    end

    if effects.NPCsRunHome then
        self:NPCsGoHome()
    end

    if effects.PowerOutage then
        self:PowerOutage()
    end

    if effects.MonsterAppear or effects.MonsterInvade or effects.MonsterSpawn then
        self:SpawnMonsters(event.Template.Type)
    end

    if effects.LowVisibility then
        self:LowVisibility()
    end

    if effects.MoreNPCs then
        self:IncreaseNPCs()
    end

    if effects.MoreItems then
        self:IncreaseItems()
    end

    if effects.RareItems then
        self:SpawnRareItems()
    end

    if effects.NPCsCrowded then
        self:CrowdNPCs()
    end

    if effects.NPCsPanic then
        self:PanicNPCs()
    end

    if effects.TimeDistortion then
        self:TimeDistortion()
    end

    if effects.DarkMonstersAppear then
        self:SpawnDarkMonsters()
    end

    if effects.PlayerCorruption then
        self:CorruptionEffect()
    end

    if effects.MemoryCrystals then
        self:SpawnMemoryCrystals()
    end
end

-- ========== FLOAT ITEMS ==========
function EventSystem:FloatItems()
    -- Items terbang karena angin kuat
    local items = workspace:FindPartBoundsInRadius(Vector3.new(0, 50, 0), 500)
    for _, item in pairs(items) do
        if item:HasTag("LostItem") then
            item.CanCollide = false
            item.Velocity = Vector3.new(math.random(-5, 5), math.random(5, 10), math.random(-5, 5))
        end
    end
end

-- ========== NPCS GO HOME ==========
function EventSystem:NPCsGoHome()
    -- Semua NPC pulang ke rumah mereka
    if Config.Debug then
        print("[EventSystem] All NPCs going home")
    end
end

-- ========== POWER OUTAGE ==========
function EventSystem:PowerOutage()
    local lighting = game:GetService("Lighting")
    lighting.Brightness = 0.2
    lighting.Ambient = Color3.fromRGB(50, 50, 50)
    lighting.OutdoorAmbient = Color3.fromRGB(50, 50, 50)
end

-- ========== SPAWN MONSTERS ==========
function EventSystem:SpawnMonsters(eventType)
    local monsterTypes = {
        weather = {"slime", "shadow_creature"},
        disaster = {"big_monster", "corrupted_spirit"},
        supernatural = {"time_wraith", "dimension_beast"},
    }

    local monsters = monsterTypes[eventType] or {"slime"}
    
    for i = 1, math.random(2, 5) do
        local randomPos = Vector3.new(
            math.random(-Config.World.MapSize/2, Config.World.MapSize/2),
            50,
            math.random(-Config.World.MapSize/2, Config.World.MapSize/2)
        )
        
        -- Spawn monster
        self:SpawnMonster(monsters[math.random(1, #monsters)], randomPos)
    end
end

-- ========== SPAWN MONSTER ==========
function EventSystem:SpawnMonster(monsterType, position)
    -- Create monster model (placeholder)
    if Config.Debug then
        print("[EventSystem] Monster spawned: " .. monsterType .. " at " .. tostring(position))
    end
end

-- ========== LOW VISIBILITY ==========
function EventSystem:LowVisibility()
    local lighting = game:GetService("Lighting")
    lighting.FogStart = 0
    lighting.FogEnd = 100
    lighting.Brightness = 0.6
end

-- ========== INCREASE NPCS ==========
function EventSystem:IncreaseNPCs()
    -- Spawn temporary NPCs untuk festival
    if Config.Debug then
        print("[EventSystem] Increasing NPC count for festival")
    end
end

-- ========== INCREASE ITEMS ==========
function EventSystem:IncreaseItems()
    -- Spawn lebih banyak items
    if Config.Debug then
        print("[EventSystem] Increasing item spawn rate")
    end
end

-- ========== SPAWN RARE ITEMS ==========
function EventSystem:SpawnRareItems()
    if Config.Debug then
        print("[EventSystem] Spawning rare items")
    end
end

-- ========== CROWD NPCS ==========
function EventSystem:CrowdNPCs()
    if Config.Debug then
        print("[EventSystem] Crowding NPCs")
    end
end

-- ========== PANIC NPCS ==========
function EventSystem:PanicNPCs()
    if Config.Debug then
        print("[EventSystem] Making NPCs panic")
    end
end

-- ========== TIME DISTORTION ==========
function EventSystem:TimeDistortion()
    -- Waktu berjalan tidak normal
    -- Mungkin ada glitch visual
    if Config.Debug then
        print("[EventSystem] Time distortion active")
    end
end

-- ========== SPAWN DARK MONSTERS ==========
function EventSystem:SpawnDarkMonsters()
    self:SpawnMonsters("supernatural")
end

-- ========== CORRUPTION EFFECT ==========
function EventSystem:CorruptionEffect()
    -- Screen effect untuk player
    if Config.Debug then
        print("[EventSystem] Corruption effect applied")
    end
end

-- ========== SPAWN MEMORY CRYSTALS ==========
function EventSystem:SpawnMemoryCrystals()
    if Config.Debug then
        print("[EventSystem] Memory crystals spawned")
    end
end

-- ========== UPDATE ACTIVE EVENTS ==========
function EventSystem:UpdateActiveEvents()
    local now = tick()
    local completedEvents = {}

    for i, event in pairs(self.ActiveEvents) do
        local elapsed = now - event.StartTime

        if elapsed >= event.Duration then
            -- Event selesai
            self:EndEvent(event)
            table.insert(completedEvents, i)
        end
    end

    -- Remove completed events
    for i = #completedEvents, 1, -1 do
        table.remove(self.ActiveEvents, completedEvents[i])
    end
end

-- ========== END EVENT ==========
function EventSystem:EndEvent(event)
    -- Restore world to normal
    local lighting = game:GetService("Lighting")
    lighting.Brightness = 1
    lighting.Ambient = Color3.fromRGB(200, 200, 200)
    lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
    lighting.FogStart = 0
    lighting.FogEnd = 100000

    if Config.Debug then
        print("[EventSystem] Event ended: " .. event.Template.Name)
    end
end

-- ========== GET ACTIVE EVENT ==========
function EventSystem:GetActiveEvent()
    if #self.ActiveEvents > 0 then
        return self.ActiveEvents[1]
    end
    return nil
end

-- ========== START EVENT SYSTEM ==========
function EventSystem:StartEventSystem()
    spawn(function()
        while true do
            wait(Config.Events.WeatherChangeInterval)
            
            if Config.Events.GenerateRandomEvents then
                self:TriggerRandomEvent()
            end
            
            self:UpdateActiveEvents()
        end
    end)
end

-- ========== INITIALIZE ==========
function EventSystem:Initialize()
    self:StartEventSystem()
    
    if Config.Debug then
        print("[EventSystem] Initialized with " .. #self.Events .. " events")
    end
end

return EventSystem
