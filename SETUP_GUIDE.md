# 🎮 Lost & Found: Echo Worlds
## Setup & Implementation Guide

---

## 📋 Daftar Isi
1. [Persiapan](#persiapan)
2. [Setup di Roblox Studio](#setup-di-roblox-studio)
3. [Konfigurasi](#konfigurasi)
4. [Testing](#testing)
5. [Debugging](#debugging)
6. [Tips & Tricks](#tips--tricks)

---

## Persiapan

### Requirements:
- Roblox Studio (terbaru)
- Basic Lua knowledge
- 30-60 menit untuk setup lengkap

### Files yang dibutuhkan:
```
src/
├── GameManager.lua              ← Main script
├── systems/
│   ├── ItemSystem.lua
│   ├── NPCSystem.lua
│   ├── MemoryEchoSystem.lua
│   ├── TimelineSystem.lua
│   ├── DreamWorldSystem.lua
│   ├── ReputationSystem.lua
│   ├── SkillTreeSystem.lua
│   └── EventSystem.lua
├── ui/
│   └── UIManager.lua
└── utils/
    ├── Config.lua
    └── Constants.lua
```

---

## Setup di Roblox Studio

### Step 1: Create new place
1. Buka Roblox Studio
2. Create new "Baseplate" game

### Step 2: Setup folder structure
1. Di **ReplicatedStorage**, buat folder "Systems"
2. Di **ReplicatedStorage**, buat folder "Utils"
3. Di **ReplicatedStorage**, buat folder "UI"

### Step 3: Insert scripts

#### ReplicatedStorage level:

1. **Config.lua** → ReplicatedStorage > Config
2. **Constants.lua** → ReplicatedStorage > Constants
3. **ItemSystem.lua** → ReplicatedStorage > ItemSystem
4. **NPCSystem.lua** → ReplicatedStorage > NPCSystem
5. **MemoryEchoSystem.lua** → ReplicatedStorage > MemoryEchoSystem
6. **TimelineSystem.lua** → ReplicatedStorage > TimelineSystem
7. **DreamWorldSystem.lua** → ReplicatedStorage > DreamWorldSystem
8. **ReputationSystem.lua** → ReplicatedStorage > ReputationSystem
9. **SkillTreeSystem.lua** → ReplicatedStorage > SkillTreeSystem
10. **EventSystem.lua** → ReplicatedStorage > EventSystem
11. **UIManager.lua** → ReplicatedStorage > UIManager

#### ServerScriptService level:

12. **GameManager.lua** → ServerScriptService > GameManager (as Script)

### Step 4: Verify script loading
1. Play test di Studio
2. Check Output console untuk messages
3. Harus ada: "✅ All systems initialized successfully!"

---

## Konfigurasi

### Mengubah Game Settings

Edit `Config.lua`:

```lua
-- Tambah jumlah max items di dunia
Config.Items.MaxItemsInWorld = 150

-- Ubah kecepatan sprint
Config.Player.DefaultSprintSpeed = 30

-- Ubah durasi dream world
Config.DreamWorld.DreamDuration = 240

-- Enable debug mode
Config.Debug = true -- untuk melihat console messages
```

### Mengubah Item Properties

Edit `ItemSystem.lua`:

```lua
{
    ID = "custom_item",
    Name = "Item Saya",
    Type = Constants.Rarity.RARE,
    ItemType = "supernatural",
    Description = "Item custom saya",
    Icon = "rbxassetid://12345678",
    Value = 500,
    Emotion = Constants.Emotions.MYSTERIOUS,
}
```

### Mengubah NPC

Edit `NPCSystem.lua`:

```lua
{
    ID = "custom_npc",
    Name = "NPC Baru",
    Description = "NPC Custom",
    Model = "rbxassetid://custom_model",
    Personality = "friendly",
    HomeLocation = Vector3.new(100, 0, 100),
    DialogueGreeting = "Halo!",
    Type = Config.NPCTypes.CITIZEN,
}
```

---

## Testing

### Test Checklist:

- [ ] Game starts without errors
- [ ] Player joins → UI appears
- [ ] Items spawn in world
- [ ] NPCs are created
- [ ] Can interact with NPC
- [ ] Can pick up item
- [ ] Memory echo triggers
- [ ] Events trigger
- [ ] Reputation changes

### Debug Commands (In-game chat):

```
/additem           → Spawn random item
/addrep 100        → Add 100 reputation
/event festival    → Trigger festival event
/event thunderstorm → Trigger thunderstorm
```

### Test Items di Output Console:

Jalankan di Script Command Bar:
```lua
local ItemSystem = require(game.ReplicatedStorage.ItemSystem)
print("Items in world:", #ItemSystem.Items)
```

---

## Debugging

### Common Issues:

#### 1. Scripts tidak load
**Error:** `ModuleScript expected, got nil`
- ✓ Pastikan semua file di ReplicatedStorage
- ✓ Nama script harus exact match dengan require()

#### 2. NPC tidak muncul
- ✓ Check NPCSystem initialize di GameManager
- ✓ Lihat console untuk NPC created message

#### 3. Items tidak spawn
- ✓ Check ItemSystem.lua di ReplicatedStorage
- ✓ Verify Config.Items settings

#### 4. UI tidak muncul
- ✓ Pastikan player.PlayerGui accessible
- ✓ Check UIManager path di require

### Enable Full Debug:

Edit top of `GameManager.lua`:
```lua
Config.Debug = true  -- Lihat semua console messages
```

### Check System Status:

Jalankan di Script Command Bar:
```lua
local GM = require(game.ServerScriptService.GameManager)
print(GM.Systems)
```

---

## Tips & Tricks

### Custom Item dengan Emotion:

```lua
{
    ID = "emotional_item",
    Name = "Photo Kenangan",
    Type = Constants.Rarity.EPIC,
    ItemType = "emotional",
    Emotion = Constants.Emotions.NOSTALGIC, -- Trigger memory effect!
    Value = 200,
}
```

### Spawn Item di Location Spesifik:

```lua
local ItemSystem = require(game.ReplicatedStorage.ItemSystem)
ItemSystem:SpawnItem(ItemSystem.ItemTemplates[1], Vector3.new(0, 50, 0))
```

### Add NPC:

```lua
local NPCSystem = require(game.ReplicatedStorage.NPCSystem)
local newNPC = NPCSystem:CreateNPC(NPCSystem.NPCTemplates[1], Vector3.new(100, 0, 100))
```

### Trigger Event Manual:

```lua
local EventSystem = require(game.ReplicatedStorage.EventSystem)
EventSystem:TriggerEvent("festival")
```

### Get Player Reputation:

```lua
local ReputationSystem = require(game.ReplicatedStorage.ReputationSystem)
local rep = ReputationSystem:GetReputationInfo(player)
print(rep.Reputation, rep.Tier.Title)
```

### Add Skill Points:

```lua
local SkillTreeSystem = require(game.ReplicatedStorage.SkillTreeSystem)
SkillTreeSystem:AddSkillPoints(player, 50)
```

---

## Next Steps

### Features untuk dikembangkan:

1. **Map Generator** - Procedurally generate city
2. **Monster System** - Spawn dan behavior monsters
3. **Save System** - Save player progress
4. **Multiplayer Events** - Global events untuk semua player
5. **Shop System** - Buy/sell items
6. **Quest Designer** - Create custom quests
7. **Sound & Music** - Add audio effects
8. **Particles** - Visual effects untuk items/echoes

### Recommended Improvements:

- [ ] Create actual models untuk items dan NPCs
- [ ] Add sound effects dari audio library
- [ ] Create particle effects untuk magic/supernatural
- [ ] Build interactive map dengan parts
- [ ] Add real movement system (platformer/parkour)
- [ ] Create quest designer tool
- [ ] Add save/load system dengan DataStore

---

## Support & Documentation

### Untuk setiap system:

- **ItemSystem** - Spawn, pickup, track items
- **NPCSystem** - Create NPCs dengan schedule
- **MemoryEchoSystem** - Emotion effects dari items
- **TimelineSystem** - Time travel mechanics
- **DreamWorldSystem** - Dream world exploration
- **ReputationSystem** - Track player actions
- **SkillTreeSystem** - Progression system
- **EventSystem** - Dynamic world events

Setiap system bisa dipanggil melalui `require()` dan punya fungsi public yang well-documented.

---

## Credits

**Game Concept:** "Lost & Found: Echo Worlds"
**Game Engine:** Custom Roblox Lua Framework
**Version:** 0.1.0
**Status:** Active Development

Good luck making this amazing game! 🚀

