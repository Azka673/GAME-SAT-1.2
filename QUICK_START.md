# 🚀 Lost & Found: Echo Worlds - Quick Start Guide

Mulai dalam 5 menit!

---

## 1️⃣ Buka Roblox Studio

```
File > New > Baseplate
```

---

## 2️⃣ Setup Folder Structure

Buka **ReplicatedStorage** di Explorer:

```
ReplicatedStorage
├── Config
├── Constants
├── ItemSystem
├── NPCSystem
├── MemoryEchoSystem
├── TimelineSystem
├── DreamWorldSystem
├── ReputationSystem
├── SkillTreeSystem
├── EventSystem
├── UIManager
```

---

## 3️⃣ Copy Scripts

### Step A: Copy Config & Constants
1. Copy `Config.lua` → ReplicatedStorage
2. Copy `Constants.lua` → ReplicatedStorage

### Step B: Copy Game Systems
Ke ReplicatedStorage, add:
```
ItemSystem.lua
NPCSystem.lua
MemoryEchoSystem.lua
TimelineSystem.lua
DreamWorldSystem.lua
ReputationSystem.lua
SkillTreeSystem.lua
EventSystem.lua
UIManager.lua
```

### Step C: Copy GameManager
Ke **ServerScriptService**, add:
```
GameManager.lua (as Script)
```

### Step D: Copy Player Controller
Ke **StarterPlayer > StarterCharacterScripts**, add:
```
PlayerController.lua (as LocalScript)
```

---

## 4️⃣ Test!

```
Click: ▶️ Play
Check: Output Console
Look for: "✅ All systems initialized successfully!"
```

✨ **Done!** Game ready to play!

---

## 🎮 How to Play

### Controls

| Key | Action |
|-----|--------|
| **WASD** | Move |
| **Shift** | Sprint (hold) |
| **E** | Interact / Pickup item |
| **I** | Toggle inventory |
| **Space** | Jump |

### Basic Gameplay

1. **Explore** - Walk around, find items
2. **Pickup** - Press E near item
3. **Talk** - Press E to talk to NPC
4. **Feel Effect** - Hold emotional item, watch world change
5. **Return** - Give item back to NPC, get reputation

---

## 🧪 Test Commands

In-game chat (type `/command`):

```
/additem           → Spawn random item
/addrep 50         → Add 50 reputation
/event festival    → Start festival event
```

---

## 📝 Quick Customization

### Change Item Spawn Rate

Edit `Config.lua`:
```lua
Config.Items.SpawnCooldown = 3  -- Spawn setiap 3 detik
```

### Change NPC Count

Edit `Config.lua`:
```lua
Config.NPC.MaxNPCsActive = 50  -- Max 50 NPCs
```

### Enable/Disable Debug

Edit `Config.lua`:
```lua
Config.Debug = true  -- See console messages
```

### Add New Skill

Edit `SkillTreeSystem.lua`:
```lua
SkillTreeSystem.SkillTree.Detective.Skills[4] = {
    ID = "new_skill",
    Name = "Skill Baru",
    -- ... settings
}
```

---

## 🎯 Next: Create Custom Item

Edit `ItemSystem.lua`, add:

```lua
{
    ID = "my_custom_item",
    Name = "Barang Spesial",
    Type = Constants.Rarity.RARE,
    ItemType = "emotional",
    Description = "Barang custom aku",
    Icon = "rbxassetid://0",
    Value = 300,
    Emotion = Constants.Emotions.HAPPY,
}
```

Spawn:
```lua
local ItemSystem = require(game.ReplicatedStorage.ItemSystem)
ItemSystem:SpawnRandomItem(Vector3.new(0, 50, 0))
```

---

## 🐛 Common Issues

### "Script not found"
✅ Verify all scripts di ReplicatedStorage

### "Error: ItemSystem is nil"
✅ Check script names exact match

### Items tidak spawn
✅ Check Config.Items.SpawnCooldown

### NPC tidak muncul
✅ Check console untuk error messages

---

## 📚 Learn More

- [Full Setup Guide](./SETUP_GUIDE.md)
- [API Documentation](./API_DOCUMENTATION.md)
- [Features List](./FEATURES_CHECKLIST.md)

---

## 🎨 What You Can Do Now

✨ **Available Features:**

- Pickup & return items
- Talk to NPCs
- See world change based on item emotion
- Gain reputation
- Trigger random events
- Travel through timelines
- Enter dream worlds
- Use skills
- View reputation tier benefits

---

## 🚀 Next Steps

1. **Customize items & NPCs**
2. **Add 3D models** (when ready)
3. **Add sounds** (when ready)
4. **Add quests**
5. **Add monsters**

---

## 💡 Pro Tips

1. **Edit Config.lua first** for easy tweaks
2. **Use debug console** to spawn test items
3. **Check output console** for system messages
4. **Modify templates** for custom content
5. **Use require()** to access systems

---

## 📞 Need Help?

1. Check [SETUP_GUIDE.md](./SETUP_GUIDE.md) - Detailed setup
2. Read [API_DOCUMENTATION.md](./API_DOCUMENTATION.md) - All functions
3. View [FEATURES_CHECKLIST.md](./FEATURES_CHECKLIST.md) - What's available
4. Check console - Errors and debug info

---

## ✅ Verification Checklist

- [ ] All scripts copied to correct folders
- [ ] Game starts without errors
- [ ] Player can move around
- [ ] Items appear in world
- [ ] Can pickup items
- [ ] Can talk to NPCs
- [ ] Reputation changes
- [ ] Events trigger

✨ All checked? You're ready to go! 🎮

---

## 🎉 Quick Summary

| System | Status | Used For |
|--------|--------|----------|
| Items | ✅ Ready | Find & return items |
| NPCs | ✅ Ready | Interact & quests |
| Emotions | ✅ Ready | Memory effects |
| Timeline | ✅ Ready | Time travel |
| Dreams | ✅ Ready | Adventure mode |
| Reputation | ✅ Ready | Progression |
| Skills | ✅ Ready | Leveling |
| Events | ✅ Ready | Dynamic world |

All ready to use! Customize and expand as needed.

---

**Version:** 0.1.0  
**Time to Setup:** 5-10 minutes  
**Difficulty:** Easy ⭐

Happy Game Making! 🚀

