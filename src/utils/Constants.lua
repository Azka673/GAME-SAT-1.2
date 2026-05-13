--[[
    CONSTANTS.LUA
    Konstanta global untuk Lost & Found: Echo Worlds
]]

local Constants = {}

-- ========== ITEM RARITY ==========
Constants.Rarity = {
    COMMON = 1,
    UNCOMMON = 2,
    RARE = 3,
    EPIC = 4,
    LEGENDARY = 5,
}

Constants.RarityColors = {
    [1] = Color3.fromRGB(200, 200, 200), -- Common (Gray)
    [2] = Color3.fromRGB(0, 200, 0),    -- Uncommon (Green)
    [3] = Color3.fromRGB(0, 100, 255),  -- Rare (Blue)
    [4] = Color3.fromRGB(200, 0, 200),  -- Epic (Purple)
    [5] = Color3.fromRGB(255, 200, 0),  -- Legendary (Gold)
}

-- ========== EMOTION TYPES ==========
Constants.Emotions = {
    HAPPY = "happy",
    SAD = "sad",
    ANGRY = "angry",
    MYSTERIOUS = "mysterious",
    NOSTALGIC = "nostalgic",
    SCARED = "scared",
}

Constants.EmotionEffects = {
    happy = {
        WeatherEffect = "sunny",
        ColorTint = Color3.fromRGB(255, 255, 100),
        MusicTempo = "upbeat",
        ParticleEffect = "sparkles",
    },
    sad = {
        WeatherEffect = "rain",
        ColorTint = Color3.fromRGB(150, 150, 200),
        MusicTempo = "melancholic",
        ParticleEffect = "water_drops",
    },
    angry = {
        WeatherEffect = "storm",
        ColorTint = Color3.fromRGB(255, 100, 100),
        MusicTempo = "intense",
        ParticleEffect = "sparks",
    },
    mysterious = {
        WeatherEffect = "fog",
        ColorTint = Color3.fromRGB(150, 100, 200),
        MusicTempo = "mysterious",
        ParticleEffect = "glitch",
    },
    nostalgic = {
        WeatherEffect = "sunset",
        ColorTint = Color3.fromRGB(255, 150, 100),
        MusicTempo = "calm",
        ParticleEffect = "dust",
    },
    scared = {
        WeatherEffect = "night",
        ColorTint = Color3.fromRGB(100, 100, 150),
        MusicTempo = "suspense",
        ParticleEffect = "shadows",
    },
}

-- ========== QUEST STATUS ==========
Constants.QuestStatus = {
    AVAILABLE = "available",
    IN_PROGRESS = "in_progress",
    COMPLETED = "completed",
    FAILED = "failed",
    ABANDONED = "abandoned",
}

-- ========== REPUTATION TIERS ==========
Constants.ReputationTiers = {
    NOTORIOUS = {Min = -1000, Max = -500, Title = "Notorious"},
    DISLIKED = {Min = -500, Max = -100, Title = "Disliked"},
    NEUTRAL = {Min = -100, Max = 100, Title = "Neutral"},
    LIKED = {Min = 100, Max = 500, Title = "Liked"},
    TRUSTED = {Min = 500, Max = 1000, Title = "Trusted"},
    LEGENDARY = {Min = 1000, Max = 10000, Title = "Legendary"},
}

-- ========== DIALOGUE TYPES ==========
Constants.DialogueTypes = {
    GREETING = "greeting",
    QUEST = "quest",
    TRADE = "trade",
    INFO = "info",
    REACTION = "reaction",
    THANKS = "thanks",
}

-- ========== SPECIAL ITEM IDS ==========
Constants.SpecialItems = {
    TIME_REVERSAL_WATCH = "time_watch",
    SPIRIT_MASK = "spirit_mask",
    MONSTER_CRYSTAL = "monster_crystal",
    TIMELINE_ARTIFACT = "timeline_artifact",
    MEMORY_CORE = "memory_core",
    PORTAL_KEY = "portal_key",
}

-- ========== WORLD STATES ==========
Constants.WorldStates = {
    DAY = "day",
    DUSK = "dusk",
    NIGHT = "night",
    DAWN = "dawn",
}

-- ========== SOUND IDs (Placeholder - ganti dengan real IDs) ==========
Constants.Sounds = {
    UIClick = 12345678,
    ItemPickup = 12345679,
    ItemReturn = 12345680,
    LevelUp = 12345681,
    EventStart = 12345682,
    DreamEnter = 12345683,
    TimelineShift = 12345684,
}

-- ========== EFFECT PRESETS ==========
Constants.EffectPresets = {
    PortalEffect = {
        Speed = 0.5,
        Scale = 2,
        Color = Color3.fromRGB(100, 200, 255),
        Intensity = 1.5,
    },
    GlitchEffect = {
        Frequency = 0.1,
        Intensity = 0.8,
        Duration = 2,
    },
    MemoryVisionEffect = {
        Opacity = 0.6,
        Duration = 4,
        Blur = 5,
    },
}

-- ========== SKILL NAMES ==========
Constants.Skills = {
    -- Detective Branch
    SCAN_CLUE = "scan_clue",
    SEE_TRACKS = "see_tracks",
    FAST_ANALYSIS = "fast_analysis",
    
    -- Courier Branch
    INCREASE_STAMINA = "increase_stamina",
    SPEED_BOOST = "speed_boost",
    CARRY_MORE = "carry_more",
    
    -- Tech Branch
    DRONE_SCANNER = "drone_scanner",
    PORTAL_STABILIZER = "portal_stabilizer",
    HACKING = "hacking",
    
    -- Spirit Branch
    SEE_SPIRITS = "see_spirits",
    DREAM_EXTENSION = "dream_extension",
    CORRUPTION_RESIST = "corruption_resist",
}

-- ========== ERROR MESSAGES ==========
Constants.Messages = {
    INVENTORY_FULL = "Inventory penuh!",
    ALREADY_HAVE_ITEM = "Kamu sudah punya barang ini.",
    UNKNOWN_OWNER = "Pemilik barang tidak diketahui.",
    WRONG_OWNER = "Kamu memberikan barang ke orang yang salah!",
    SUCCESS_RETURN = "Barang berhasil dikembalikan!",
    QUEST_STARTED = "Quest dimulai!",
    DREAM_ENTERED = "Kamu masuk ke dunia mimpi...",
}

return Constants
