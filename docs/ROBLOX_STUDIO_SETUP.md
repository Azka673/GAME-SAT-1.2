# 🎮 Lost & Found: Echo Worlds - Complete Setup Guide

Panduan lengkap setup game di Roblox Studio dengan proper folder structure.

## ⚡ Quick Setup (5 minutes)

### Step 1: Copy Script Files to Roblox Studio

1. Open Roblox Studio with a new/existing Place
2. In the Explorer panel, locate:
   - `ReplicatedStorage` (shared scripts)
   - `ServerScriptService` (server-only scripts)

### Step 2: Create ModuleScripts in ReplicatedStorage

**Create these ModuleScripts in ReplicatedStorage:**

```
ReplicatedStorage/
├─ Config (ModuleScript)
├─ Constants (ModuleScript)
├─ ItemSystem (ModuleScript)
├─ NPCSystem (ModuleScript)
├─ MemoryEchoSystem (ModuleScript)
├─ TimelineSystem (ModuleScript)
├─ DreamWorldSystem (ModuleScript)
├─ ReputationSystem (ModuleScript)
├─ SkillTreeSystem (ModuleScript)
├─ EventSystem (ModuleScript)
├─ UIManager (ModuleScript)
├─ PlayerController (ModuleScript)
├─ NPCGenerator (ModuleScript)
├─ ItemGenerator (ModuleScript)
└─ WorldGenerator (ModuleScript)
```

**How to create ModuleScript:**
1. Right-click on `ReplicatedStorage`
2. Select "Insert Object" → "ModuleScript"
3. Name it (e.g., "Config")
4. Copy content from `src/Config.lua`
5. Paste into script editor
6. Click ✅ to save

### Step 3: Copy Main Script to ServerScriptService

1. Right-click `ServerScriptService`
2. Select "Insert Object" → "Script" 
3. Name it "GameManager"
4. Copy content from `src/GameManager.lua`
5. Paste into script editor
6. Click ✅ to save

### Step 4: Run the Game

1. Click "▶️ Run" button (or Ctrl+F5)
2. Check Output window (View → Output)
3. Should see:

```
==================================================
🎮 Lost & Found: Echo Worlds v0.1.0
==================================================

✅ All systems initialized successfully!

🌍 Starting world generation...

==================================================
🌍 [WorldGenerator] Generating complete world...
==================================================

[WorldGenerator] Generating area: Downtown
[WorldGenerator] Area generated successfully: Downtown
[WorldGenerator] Populated Downtown with 5 NPCs
[WorldGenerator] Populated Downtown with 8 items
...
✅ [WorldGenerator] World generation complete!
📊 Areas generated: 8
⏱️ Time taken: 2.34 seconds
==================================================

✨ Game is ready! Players can join now.
```

---

## 📁 Complete Folder Structure

### Directory Organization

```
workspace/
├── src/
│   ├── systems/
│   │   ├── Config.lua
│   │   ├── Constants.lua
│   │   ├── ItemSystem.lua
│   │   ├── NPCSystem.lua
│   │   ├── MemoryEchoSystem.lua
│   │   ├── TimelineSystem.lua
│   │   ├── DreamWorldSystem.lua
│   │   ├── ReputationSystem.lua
│   │   ├── SkillTreeSystem.lua
│   │   └── EventSystem.lua
│   ├── ui/
│   │   └── UIManager.lua
│   ├── generators/
│   │   ├── NPCGenerator.lua
│   │   ├── ItemGenerator.lua
│   │   └── WorldGenerator.lua
│   ├── controllers/
│   │   └── PlayerController.lua
│   ├── GameManager.lua
│   ├── NPCGenerator.lua
│   ├── ItemGenerator.lua
│   └── WorldGenerator.lua
├── docs/
│   ├── README.md
│   ├── QUICK_START.md
│   ├── SETUP_GUIDE.md
│   ├── API_DOCUMENTATION.md
│   ├── FEATURES_CHECKLIST.md
│   ├── GENERATOR_GUIDE.md
│   ├── CHANGELOG.md
│   ├── INDEX.md
│   └── BEST_PRACTICES.md
└── LICENSE
```

### Roblox Studio Hierarchy

```
🎮 StarterPlayer
   └── StarterCharacterScripts/
       └── PlayerController (LocalScript)

📦 ReplicatedStorage
   ├── Config (ModuleScript) ← Loaded first!
   ├── Constants (ModuleScript) ← Then Constants!
   │
   ├── ItemSystem (ModuleScript)
   ├── NPCSystem (ModuleScript)
   ├── MemoryEchoSystem (ModuleScript)
   ├── TimelineSystem (ModuleScript)
   ├── DreamWorldSystem (ModuleScript)
   ├── ReputationSystem (ModuleScript)
   ├── SkillTreeSystem (ModuleScript)
   ├── EventSystem (ModuleScript)
   │
   ├── UIManager (ModuleScript)
   ├── PlayerController (ModuleScript)
   │
   ├── NPCGenerator (ModuleScript)
   ├── ItemGenerator (ModuleScript)
   └── WorldGenerator (ModuleScript)

🖥️ ServerScriptService
   └── GameManager (Script) ← Main entry point!

⚙️ Lighting
   └── Sky (Sky instance)

🌍 Workspace
   ├── Downtown (Folder)
   │   ├── Downtown_Ground
   │   ├── Downtown_Boundary
   │   ├── Downtown_Sign
   │   ├── Downtown_Decorations
   │   ├── NPCs...
   │   └── Items...
   ├── Pasar Ramai (Folder)
   │   └── ... (same structure)
   ├── ... (other areas)
   ├── SpawnPoint
   ├── TeleportGates
   └── AmbientSounds
```

---

## 🔧 Detailed Setup Instructions

### Method 1: Manual Copy-Paste (Recommended for Learning)

**Step 1: Create Config**
```
1. Right-click ReplicatedStorage
2. Insert Object → ModuleScript
3. Name: "Config"
4. Open src/systems/Config.lua
5. Copy all content
6. Paste into studio
7. Save
```

**Step 2-15: Repeat for all 15 ModuleScripts**

Same process for:
- Constants
- ItemSystem
- NPCSystem
- MemoryEchoSystem
- TimelineSystem
- DreamWorldSystem
- ReputationSystem
- SkillTreeSystem
- EventSystem
- UIManager
- PlayerController
- NPCGenerator
- ItemGenerator
- WorldGenerator

**Step 16: Create Main GameManager Script**
```
1. Right-click ServerScriptService
2. Insert Object → Script
3. Name: "GameManager"
4. Open src/GameManager.lua
5. Copy all content
6. Paste into studio
7. Save
8. Test with ▶️ Run
```

### Method 2: Bulk Import (Advanced)

Use Roblox Studio's built-in script upload:
1. Select all `.lua` files from `src/`
2. Drag & drop into Roblox Studio explorer
3. Studio auto-creates ModuleScripts
4. Verify structure matches

---

## ✅ Verification Checklist

After setup, verify everything works:

### Module Loading
- [ ] No red errors in Output when running
- [ ] Config loads successfully
- [ ] All systems initialize (15+ "[SystemName] Initialized")

### World Generation
- [ ] See "🌍 [WorldGenerator] Generating complete world..."
- [ ] 8 areas generated (Downtown, Market, School, Park, etc.)
- [ ] "✅ World generation complete!" message appears
- [ ] Shows area count and time taken

### Visual Check
- [ ] Spawn point (green platform) visible at origin
- [ ] Ground platforms visible in 8 areas
- [ ] Billboard signs showing area names
- [ ] NPCs spawn with colored torsos (yellow, black, green, etc.)
- [ ] Items spawn with colored models + floating animation
- [ ] Sky visible with proper lighting

### Interactive Test
- [ ] Character spawns at SpawnPoint
- [ ] Can walk around (WASD)
- [ ] Can sprint (Shift)
- [ ] Can interact with items (E)
- [ ] Can see inventory (I)
- [ ] Can talk to NPCs (E on NPC)

---

## 🎨 Customization

### Tweak Game Behavior via Config

Edit `Config.lua` to customize without changing code:

```lua
-- Player Settings
Config.Player.DefaultWalkSpeed = 20  -- Increase walk speed
Config.Player.DefaultSprintSpeed = 30  -- Faster sprint
Config.Player.MaxInventorySlots = 20  -- More inventory

-- NPC Settings
Config.NPC.SpawnRate = 1  -- Spawn rate multiplier
Config.NPC.ConversationDistance = 15  -- Talk distance

-- Item Settings
Config.Items.SpawnRate = 1.5  -- More items spawn
Config.Items.ItemLifetime = 300  -- 5 minutes before despawn

-- World Settings
Config.World.DayLength = 1800  -- Day/night cycle duration
Config.World.AmbientLight = 200  -- Base brightness

-- Enable Debug Logging
Config.Debug = true  -- Console logs from all systems
```

Changes take effect on next game restart.

### Modify Area Configuration

In `WorldGenerator.lua`, edit `AreaTemplates`:

```lua
{
    ID = "downtown",
    Name = "Downtown",
    Position = Vector3.new(0, 0, 0),
    Size = 200,  -- Area size in studs
    NPCCount = 5,  -- Number of NPCs
    ItemCount = 8,  -- Number of items
    Color = Color3.fromRGB(100, 100, 100),  -- Sign color
}
```

---

## 🐛 Troubleshooting

### Game Won't Start

**Error:** Script errors in Output

**Solutions:**
1. Verify all 15 ModuleScripts exist in ReplicatedStorage
2. Check Config and Constants are loaded FIRST
3. Use Ctrl+Shift+P to open "Output" and read error messages
4. Common issues:
   - Missing `require()` line
   - Typo in script name
   - Wrong parent (ReplicatedStorage vs ServerScriptService)

### No World Generated

**Error:** "🌍 [WorldGenerator] Generating complete world..." not in output

**Solutions:**
1. Check GameManager is in ServerScriptService
2. Verify `WorldGenerator:AutoGenerateWorld()` line exists
3. Check for Lua syntax errors (mismatched brackets)
4. Enable `Config.Debug = true` to see detailed logs

### NPCs/Items Not Visible

**Error:** World generates but no entities appear

**Solutions:**
1. Check workspace isn't empty (should have 8 folders)
2. Zoom out camera (mouse wheel or "Home" key)
3. Move to Origin (X=0, Y=0, Z=0)
4. Check collision (should be able to walk through)

### Performance Issues (Lag)

**Solutions:**
1. Reduce entities:
   ```lua
   -- In WorldGenerator AreaTemplates
   NPCCount = 2,  -- Down from 5
   ItemCount = 4,  -- Down from 8
   ```

2. Disable Debug:
   ```lua
   Config.Debug = false
   ```

3. Check Output for warnings
4. Monitor memory (View → Stats)

---

## 📱 Testing in Studio

### Test Controls

| Key | Action |
|-----|--------|
| W/A/S/D | Move |
| Shift | Sprint (with stamina) |
| Space | Jump |
| E | Interact (items, NPCs) |
| I | Open Inventory |

### Test Commands (Debug Mode)

In chat (when Config.Debug = true):
```
/additem        → Spawn random item
/addrep 50      → Add 50 reputation
/event festival → Trigger festival event
```

### Monitor Performance

Use View → Stats to see:
- FPS (should be 30+)
- Memory usage (should be <100MB)
- Network (not applicable in studio)

---

## 🚀 Next Steps

### After Setup
1. ✅ Customize via Config.lua
2. ✅ Test all controls and interactions
3. ✅ Adjust NPC/Item spawn rates
4. ✅ Add custom NPCs via NPCSystem.NPCTemplates
5. ✅ Add custom Items via ItemSystem.ItemTemplates

### Publish to Roblox
1. File → Publish
2. Choose game name
3. Add description
4. Set visibility to Public
5. Players can join!

### Further Development
- [ ] Add 3D models to replace procedural parts
- [ ] Implement sound system
- [ ] Create quest system
- [ ] Add PvP zones
- [ ] Implement shop/economy
- [ ] Add guilds/team mechanics

---

## 📚 Documentation Links

- [GENERATOR_GUIDE.md](./GENERATOR_GUIDE.md) - NPCGenerator, ItemGenerator, WorldGenerator API
- [API_DOCUMENTATION.md](./API_DOCUMENTATION.md) - Complete system API reference
- [BEST_PRACTICES.md](./BEST_PRACTICES.md) - Code patterns and performance tips
- [QUICK_START.md](./QUICK_START.md) - 5-minute gameplay intro

---

## ✨ You're Ready!

Your game is now set up and ready to play. Enjoy exploring the world of Lost & Found: Echo Worlds! 🎮

Questions? Check the docs or refer to API_DOCUMENTATION.md for detailed info.

