# 🌍 Lost & Found: Echo Worlds - World Generator Docs

Dokumentasi lengkap untuk NPCGenerator, ItemGenerator, dan WorldGenerator.

## Table of Contents
1. [Overview](#overview)
2. [NPCGenerator](#npcgenerator)
3. [ItemGenerator](#itemgenerator)
4. [WorldGenerator](#worldgenerator)
5. [Integration Guide](#integration-guide)
6. [Examples](#examples)

---

## Overview

Game ini menggunakan tiga generator utama untuk membuat dunia secara procedural dari script Lua:

| Generator | Fungsi | Lokasi |
|-----------|--------|--------|
| **NPCGenerator** | Generate 3D model NPC dengan animasi | `src/NPCGenerator.lua` |
| **ItemGenerator** | Generate 3D model Item dengan efek visual | `src/ItemGenerator.lua` |
| **WorldGenerator** | Generate area/dunia dengan NPC + Item | `src/WorldGenerator.lua` |

---

## NPCGenerator

Menciptakan model 3D NPC secara procedural dengan body parts (head, torso, arms, legs).

### API Functions

#### `GenerateNPC(npcTemplate, position)`
Membuat NPC model lengkap di posisi tertentu.

```lua
local NPCGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCGenerator"))
local NPCSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCSystem"))

-- Ambil template NPC pertama
local template = NPCSystem.NPCTemplates[1]

-- Generate NPC
local npcModel = NPCGenerator:GenerateNPC(template, Vector3.new(0, 5, 0))
```

**Parameters:**
- `npcTemplate` (table): Data NPC dengan fields `Name`, `Type`, `Mood`
- `position` (Vector3): Posisi spawn NPC

**Returns:** Model instance (Roblox Model dengan parts)

#### `MoveNPC(npcModel, targetPosition, speed)`
Menggerakkan NPC ke lokasi target.

```lua
NPCGenerator:MoveNPC(npcModel, Vector3.new(50, 5, 0), 5)
```

**Parameters:**
- `npcModel` (Model): Model NPC yang telah di-generate
- `targetPosition` (Vector3): Posisi tujuan
- `speed` (number): Kecepatan movement (default: 5)

#### `AnimateNPC(npcModel, animationType)`
Memainkan animasi NPC.

```lua
NPCGenerator:AnimateNPC(npcModel, "wave")  -- Wave animation
NPCGenerator:AnimateNPC(npcModel, "nod")   -- Nod head animation
NPCGenerator:AnimateNPC(npcModel, "idle")  -- Idle breathing
```

**Animation Types:**
- `"wave"`: NPC melambaikan tangan
- `"nod"`: NPC menganggukkan kepala
- `"idle"`: Animasi breathing saat diam

#### `PatrolNPC(npcModel, waypoints, speed, loopPatrol)`
Membuat NPC melakukan patrol antara waypoints.

```lua
local waypoints = {
    Vector3.new(0, 5, 0),
    Vector3.new(50, 5, 0),
    Vector3.new(50, 5, 50),
    Vector3.new(0, 5, 50),
}

NPCGenerator:PatrolNPC(npcModel, waypoints, 3, true)
```

**Parameters:**
- `npcModel` (Model): Model NPC
- `waypoints` (table): Array Vector3 posisi patrol
- `speed` (number): Kecepatan patrol (default: 3)
- `loopPatrol` (boolean): Loop ke awal setelah mencapai waypoint terakhir (default: true)

#### `SpawnNPCsInArea(areaName, count, centerPosition, radius)`
Spawn multiple NPCs dalam area circular.

```lua
NPCGenerator:SpawnNPCsInArea(
    "downtown",
    5,
    Vector3.new(0, 5, 0),
    100
)
```

### NPC Customization

#### NPC Types dan Colors

Warna torso NPC berdasarkan type:

```lua
-- Personality Colors
"kid" → BrickColor.new("Bright yellow")
"businessman" → BrickColor.new("Black")
"merchant" → BrickColor.new("Bright green")
"elderly" → BrickColor.new("Dark stone gray")
"monster" → BrickColor.new("Dark red")
"spirit" → BrickColor.new("White")
```

#### NPC Properties

Setiap NPC yang di-generate memiliki:
- **Head**: Ball shape, Pastel brown, diameter 0.6
- **Torso**: Block shape, colored by personality, size 0.8 x 1.2 x 0.4
- **Arms**: Pastel brown, size 0.3 x 0.8 x 0.3 each
- **Legs**: Black, size 0.3 x 0.8 x 0.3 each
- **Billboard Label**: Menampilkan nama dan mood NPC
- **Detection Area**: Sphere radius 2.5 untuk proximity detection

---

## ItemGenerator

Menciptakan model 3D Item secara procedural dengan visual effects.

### API Functions

#### `GenerateItem(itemTemplate, position)`
Membuat Item model lengkap di posisi tertentu.

```lua
local ItemGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemGenerator"))
local ItemSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemSystem"))

-- Ambil template item pertama
local template = ItemSystem.ItemTemplates[1]

-- Generate item
local itemModel = ItemGenerator:GenerateItem(template, Vector3.new(0, 5, 0))
```

**Parameters:**
- `itemTemplate` (table): Data item dengan fields `Name`, `Type`, `ItemType`
- `position` (Vector3): Posisi spawn item

**Returns:** Part instance (item model)

#### `FloatItem(itemModel, speed)`
Membuat item melayang dengan animasi sine-wave.

```lua
ItemGenerator:FloatItem(itemModel, 1)  -- Float dengan speed 1
```

**Parameters:**
- `itemModel` (Part): Model item
- `speed` (number): Kecepatan floating (default: 1)

#### `SpawnItemsInArea(areaName, count, centerPosition, radius)`
Spawn multiple items dalam area circular.

```lua
ItemGenerator:SpawnItemsInArea(
    "downtown",
    8,
    Vector3.new(0, 5, 0),
    100
)
```

#### `SpawnCustomItem(itemType, position)`
Spawn item dengan tipe spesifik (dengan detail khusus).

```lua
-- Spawn custom items
ItemGenerator:SpawnCustomItem("wallet", Vector3.new(0, 5, 0))
ItemGenerator:SpawnCustomItem("phone", Vector3.new(10, 5, 0))
ItemGenerator:SpawnCustomItem("photo", Vector3.new(20, 5, 0))
ItemGenerator:SpawnCustomItem("crystal", Vector3.new(30, 5, 0))
ItemGenerator:SpawnCustomItem("briefcase", Vector3.new(40, 5, 0))
```

### Item Models

#### 4 Base Model Types

| Type | Shape | Use Case |
|------|-------|----------|
| **box** | Block | Generic items (wallet, briefcase) |
| **sphere** | Ball | Round items (orbs, crystals) |
| **cylinder** | Cylinder | Tall items (bottles, scrolls) |
| **complex** | Multi-part | Detailed items (buildings, devices) |

#### Rarity Colors

Visual representation berdasarkan rarity level:

```lua
Common → Gray
Uncommon → Green
Rare → Blue (+ Neon surface)
Epic → Magenta (+ Neon surface)
Legendary → Yellow (+ Neon + PointLight + Glow)
```

#### Special Effects

- **Neon Surface**: Items dengan rarity ≥ RARE mendapat Neon material
- **PointLight**: Items dengan rarity LEGENDARY mendapat cahaya orbit 15 stud
- **Spinning**: Items emotional/supernatural memiliki animasi rotate
- **Billboard Label**: Menampilkan nama dan rarity indicator
- **Floating Animation**: Sine-wave vertical movement

### Custom Items

5 item khusus dengan detail tambahan:

#### Wallet
```lua
ItemGenerator:SpawnCustomItem("wallet", Vector3.new(0, 5, 0))
-- Red box dengan coin detail (yellow sphere)
```

#### Phone
```lua
ItemGenerator:SpawnCustomItem("phone", Vector3.new(0, 5, 0))
-- Black rectangle dengan cyan screen
```

#### Photo
```lua
ItemGenerator:SpawnCustomItem("photo", Vector3.new(0, 5, 0))
-- White rectangle dengan gray photo detail
```

#### Crystal
```lua
ItemGenerator:SpawnCustomItem("crystal", Vector3.new(0, 5, 0))
-- Magenta neon sphere dengan colored light
```

#### Briefcase
```lua
ItemGenerator:SpawnCustomItem("briefcase", Vector3.new(0, 5, 0))
-- Gray box dengan black handle
```

---

## WorldGenerator

Menciptakan entire world dengan 8 area berbeda, masing-masing dengan NPC dan Item.

### World Structure

8 Area yang di-generate:

```
1. Downtown - Pusat kota modern
   └─ 5 NPCs, 8 Items
   
2. Pasar Ramai - Pasar tradisional
   └─ 8 NPCs, 12 Items
   
3. Sekolah - Tempat belajar anak-anak
   └─ 4 NPCs, 6 Items
   
4. Taman Kota - Taman hijau
   └─ 3 NPCs, 5 Items
   
5. Gang Misterius - Gang gelap
   └─ 2 NPCs, 7 Items
   
6. Stasiun Bawah Tanah - Underground station
   └─ 4 NPCs, 9 Items
   
7. Pelabuhan - Harbor
   └─ 5 NPCs, 8 Items
   
8. Hutan - Hutan pinggir kota
   └─ 3 NPCs, 10 Items
```

**Total:** 34 NPCs + 65 Items = 99 entities

### API Functions

#### `GenerateCompleteWorld()`
Generate seluruh dunia dengan semua area.

```lua
local WorldGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("WorldGenerator"))
WorldGenerator:GenerateCompleteWorld()
```

**Output:**
```
==================================================
🌍 [WorldGenerator] Generating complete world...
==================================================

[WorldGenerator] Generating area: Downtown
[WorldGenerator] Area generated successfully: Downtown
...
[WorldGenerator] Generating area: Hutan

==================================================
✅ [WorldGenerator] World generation complete!
📊 Areas generated: 8
⏱️ Time taken: 2.34 seconds
==================================================
```

#### `AutoGenerateWorld()`
Convenience function yang menjalankan seluruh setup:
- Create spawn point
- Create skybox
- Generate complete world
- Create teleport gates
- Setup ambient sounds

```lua
WorldGenerator:AutoGenerateWorld()
```

#### `GenerateArea(areaTemplate)`
Generate single area.

```lua
local areaTemplate = WorldGenerator.AreaTemplates[1]
WorldGenerator:GenerateArea(areaTemplate)
```

### Area Components

Setiap area memiliki:

1. **Ground**: Large flat platform
2. **Boundary**: Invisible walls mencegah player keluar
3. **Sign**: Billboard dengan nama area
4. **Decorations**: 3 random objects untuk ambiance
5. **NPCs**: Spawned dengan random positions
6. **Items**: Spawned dengan random positions

---

## Integration Guide

### 1. Setup di Roblox Studio

```
ServerScriptService/
  └─ GameManager (main script)

ReplicatedStorage/
  ├─ Config
  ├─ Constants
  ├─ NPCSystem (ModuleScript)
  ├─ ItemSystem (ModuleScript)
  ├─ MemoryEchoSystem
  ├─ TimelineSystem
  ├─ DreamWorldSystem
  ├─ ReputationSystem
  ├─ SkillTreeSystem
  ├─ EventSystem
  ├─ UIManager
  ├─ PlayerController
  ├─ NPCGenerator (ModuleScript)
  ├─ ItemGenerator (ModuleScript)
  └─ WorldGenerator (ModuleScript)
```

### 2. GameManager Integration

`GameManager.lua` secara otomatis memanggil:

```lua
-- Initialize semua systems
GameManager:InitializeGame()

-- Generate world
WorldGenerator:AutoGenerateWorld()
```

Tidak perlu custom setup!

### 3. Customization via Config

Edit `Config.lua` untuk customize behavior:

```lua
Config.Items.ItemLifetime = 300  -- Item hidup 5 menit
Config.Player.DefaultWalkSpeed = 20  -- Kecepatan jalan

-- Debug mode untuk console logging
Config.Debug = true
```

---

## Examples

### Example 1: Spawn Single NPC

```lua
local NPCGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCGenerator"))
local NPCSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCSystem"))

-- Create kid NPC
local kidTemplate = {
    ID = "kid_1",
    Name = "Tommy",
    Type = "kid",
    Mood = "happy",
    ItemLost = nil,
}

local npc = NPCGenerator:GenerateNPC(kidTemplate, Vector3.new(0, 5, 0))
NPCGenerator:AnimateNPC(npc, "wave")
```

### Example 2: Create Patrol Route

```lua
local NPCGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCGenerator"))

-- Create patrol waypoints
local waypoints = {
    Vector3.new(0, 5, 0),
    Vector3.new(50, 5, 0),
    Vector3.new(50, 5, 50),
    Vector3.new(0, 5, 50),
}

-- NPC patrols these points
NPCGenerator:PatrolNPC(npc, waypoints, 5, true)
```

### Example 3: Spawn Items in Area

```lua
local ItemGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemGenerator"))

-- Spawn 10 random items in 200 stud radius area
ItemGenerator:SpawnItemsInArea(
    "downtown",
    10,
    Vector3.new(0, 5, 0),
    200
)
```

### Example 4: Create Custom Item Spawn

```lua
local ItemGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemGenerator"))

-- Spawn 5 wallet items
for i = 1, 5 do
    local item = ItemGenerator:SpawnCustomItem(
        "wallet",
        Vector3.new(i * 10, 5, 0)
    )
    ItemGenerator:FloatItem(item, 1)
end
```

### Example 5: Full World Setup

```lua
local WorldGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("WorldGenerator"))

-- One-command full setup
WorldGenerator:AutoGenerateWorld()

-- Now all 8 areas with NPCs + Items exist!
print("✅ World ready with 34 NPCs and 65 Items!")
```

---

## Performance Notes

### Spawn Times
- **NPCGenerator**: ~10ms per NPC
- **ItemGenerator**: ~5ms per item  
- **WorldGenerator**: ~2-3 seconds total (99 entities)

### Memory Usage
- Each NPC model: ~5-10 KB (6 parts + humanoid)
- Each Item model: ~2-5 KB (1-3 parts)
- Total for full world: ~500-600 KB

### Optimization Tips
1. Use `Config.Items.ItemLifetime` untuk auto-cleanup items
2. Disable floating animation untuk performance boost
3. Reduce NPCCount/ItemCount di AreaTemplates jika perlu
4. Use `Config.Debug = false` untuk production

---

## Troubleshooting

### Issue: NPCs/Items tidak spawn

**Solution:**
```lua
-- Check if generators are loaded
local NPCGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCGenerator"))
print(NPCGenerator)  -- Should print table

-- Check Config and Constants
local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
print("Debug enabled:", Config.Debug)
```

### Issue: Performance lag saat generating

**Solution:**
```lua
-- Reduce entities in Config
Config.NPCCount = 2  -- Down from 5
Config.ItemCount = 4  -- Down from 8

-- Or generate area by area dengan delay
for _, area in pairs(WorldGenerator.AreaTemplates) do
    WorldGenerator:GenerateArea(area)
    wait(2)  -- Wait between areas
end
```

### Issue: Items menghilang terlalu cepat

**Solution:**
```lua
-- Increase item lifetime
Config.Items.ItemLifetime = 600  -- 10 minutes instead of 5
```

---

## See Also
- [API_DOCUMENTATION.md](./API_DOCUMENTATION.md) - Complete system API
- [QUICK_START.md](./QUICK_START.md) - 5-minute setup
- [FEATURES_CHECKLIST.md](./FEATURES_CHECKLIST.md) - Feature status

