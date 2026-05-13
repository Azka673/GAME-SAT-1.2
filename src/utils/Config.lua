--[[
    CONFIG.LUA
    Central configuration file untuk Lost & Found: Echo Worlds
    Ubah nilai-nilai ini untuk customize gameplay
]]

local Config = {}

-- ========== GAME SETTINGS ==========
Config.GameName = "Lost & Found: Echo Worlds"
Config.Version = "0.1.0"
Config.Debug = true

-- ========== PLAYER SETTINGS ==========
Config.Player = {
    MaxInventorySlots = 20,
    DefaultWalkSpeed = 16,
    DefaultSprintSpeed = 25,
    JumpPower = 50,
    StartingReputation = 0,
    ReputationMultiplier = 1.0,
}

-- ========== NPC SETTINGS ==========
Config.NPC = {
    SpawnRadius = 100,
    PathfindingRefreshRate = 1,
    ConversationDistance = 20,
    PanicSearchRadius = 50,
    MaxNPCsActive = 30,
}

-- ========== ITEM SETTINGS ==========
Config.Items = {
    SpawnCooldown = 5, -- detik
    MaxItemsInWorld = 100,
    DetectionRadius = 15,
    ItemLifetime = 600, -- detik (10 menit)
}

-- ========== MEMORY ECHO SETTINGS ==========
Config.MemoryEcho = {
    EffectDuration = 8,
    TransitionSpeed = 2,
    MaxVisions = 3,
    EchoIntensity = 0.8,
}

-- ========== DREAM WORLD SETTINGS ==========
Config.DreamWorld = {
    MaxDreamPlayers = 5,
    DreamDuration = 180, -- detik
    PuzzleTimeout = 60,
    AmbiantMusicVolume = 0.4,
}

-- ========== TIME TRAVEL SETTINGS ==========
Config.Timeline = {
    TimelineCount = 3, -- Past, Present, Future
    PortalOpenCooldown = 10,
    TimeDistortionEffect = true,
    AlternateRealitySpawnRate = 0.15, -- 15%
}

-- ========== REPUTATION SYSTEM ==========
Config.Reputation = {
    HonestReturn = 50,
    CheatingReturn = -100,
    WrongOwnerReturn = -50,
    QuickReturn = 25,
    DetailedInvestigation = 75,
}

-- ========== WEATHER & EVENT SETTINGS ==========
Config.Events = {
    WeatherChangeInterval = 300, -- 5 menit
    EventSpawnRate = 0.3, -- 30%
    MonsterSpawnAtNight = true,
    NightStartHour = 20,
    NightEndHour = 6,
}

-- ========== SKILL TREE SETTINGS ==========
Config.Skills = {
    MaxSkillLevel = 10,
    SkillPointsPerLevel = 1,
}

-- ========== WORLD SETTINGS ==========
Config.World = {
    MapSize = 1000, -- studs
    TimeScale = 1, -- 1 = normal speed
    GenerateRandomEvents = true,
}

-- ========== AUDIO SETTINGS ==========
Config.Audio = {
    MusicVolume = 0.5,
    SFXVolume = 0.7,
    AmbianceVolume = 0.4,
    EnableLoFiMusic = true,
}

-- ========== UI SETTINGS ==========
Config.UI = {
    MinimapSize = UDim2.new(0, 200, 0, 200),
    DialogueBoxDuration = 5,
    NotificationDuration = 3,
    UIAnimationSpeed = 0.3,
}

-- ========== ITEM TYPES ==========
Config.ItemTypes = {
    NORMAL = "normal",
    EMOTIONAL = "emotional",
    SUPERNATURAL = "supernatural",
    DANGEROUS = "dangerous",
}

-- ========== NPC TYPES ==========
Config.NPCTypes = {
    CITIZEN = "citizen",
    WORKER = "worker",
    MERCHANT = "merchant",
    MONSTER = "monster",
    SPIRIT = "spirit",
}

-- ========== WORLD AREAS ==========
Config.Areas = {
    "Downtown",
    "Market",
    "School",
    "Park",
    "Alley",
    "Subway",
    "Harbor",
    "Forest",
    "MonsterZone",
    "PortalZone",
}

return Config
