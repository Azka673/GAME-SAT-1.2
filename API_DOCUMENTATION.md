# 🎮 Lost & Found: Echo Worlds - API Documentation

## Quick Reference Guide

---

## 📦 ItemSystem API

### Functions:

#### `ItemSystem:SpawnItem(template, position)`
Spawn item di dunia game.
```lua
local template = ItemSystem.ItemTemplates[1]
local item = ItemSystem:SpawnItem(template, Vector3.new(0, 50, 0))
```

#### `ItemSystem:PickupItem(itemID, player)`
Player mengambil item.
```lua
local success, msg = ItemSystem:PickupItem(itemID, player)
```

#### `ItemSystem:ReturnItemToOwner(itemID, npc, player)`
Kembalikan item ke owner yang benar.
```lua
local success, msg = ItemSystem:ReturnItemToOwner(itemID, npc, player)
```

#### `ItemSystem:GetItemsInRadius(position, radius)`
Cari items dalam radius.
```lua
local items = ItemSystem:GetItemsInRadius(Vector3.new(0, 0, 0), 50)
```

#### `ItemSystem:ScanClue(itemID)`
Detective skill - scan petunjuk di item.
```lua
local clue = ItemSystem:ScanClue(itemID)
-- Returns: Name, Description, Emotion, LastLocation, OwnerClue
```

---

## 👥 NPCSystem API

### Functions:

#### `NPCSystem:CreateNPC(template, position)`
Create new NPC.
```lua
local npc = NPCSystem:CreateNPC(NPCSystem.NPCTemplates[1], Vector3.new(0, 0, 0))
```

#### `NPCSystem:NPCLosesItem(npcID, itemID)`
NPC kehilangan item.
```lua
NPCSystem:NPCLosesItem(npc.ID, itemID)
```

#### `NPCSystem:InteractWithNPC(npcID, player)`
Interact/berbicara dengan NPC.
```lua
local success, dialogue, npc = NPCSystem:InteractWithNPC(npcID, player)
```

#### `NPCSystem:GetNPCsInRadius(position, radius)`
Find NPCs nearby.
```lua
local npcs = NPCSystem:GetNPCsInRadius(player.Position, 50)
```

---

## 💭 MemoryEchoSystem API

### Functions:

#### `MemoryEchoSystem:TriggerMemoryEcho(item, player)`
Trigger memory effect saat pegang item emosional.
```lua
local success, echo = MemoryEchoSystem:TriggerMemoryEcho(item, player)
```

#### `MemoryEchoSystem:CreateMemoryVision(item, player)`
Create vision/flashback dari item.
```lua
local vision = MemoryEchoSystem:CreateMemoryVision(item, player)
```

#### `MemoryEchoSystem:CreateGlitchEffect(position, intensity)`
Create glitch visual effect.
```lua
MemoryEchoSystem:CreateGlitchEffect(Vector3.new(0, 50, 0), 1.0)
```

#### `MemoryEchoSystem:GetActiveEcho()`
Get current active echo effect.
```lua
local echo = MemoryEchoSystem:GetActiveEcho()
```

---

## ⏳ TimelineSystem API

### Functions:

#### `TimelineSystem:CreateTimelinePortal(from, to, position)`
Create portal ke timeline lain.
```lua
local portal = TimelineSystem:CreateTimelinePortal("present", "past", Vector3.new(0, 50, 0))
```

#### `TimelineSystem:EnterTimeline(timeline, player)`
Masuk ke timeline.
```lua
local success, msg = TimelineSystem:EnterTimeline("future", player)
```

#### `TimelineSystem:ActivatePortal(portalID, player, inventory)`
Activate portal dengan item requirement.
```lua
local success, msg = TimelineSystem:ActivatePortal(portalID, player, inventory)
```

#### `TimelineSystem:GetPortalAtPosition(position, radius)`
Find portal nearby.
```lua
local portal = TimelineSystem:GetPortalAtPosition(player.Position, 30)
```

---

## 🌙 DreamWorldSystem API

### Functions:

#### `DreamWorldSystem:EnterDreamWorld(itemID, player)`
Masuk ke dream world.
```lua
local success, dream = DreamWorldSystem:EnterDreamWorld(itemID, player)
```

#### `DreamWorldSystem:CompletePuzzle(dreamID, puzzleIndex)`
Complete puzzle di dream.
```lua
DreamWorldSystem:CompletePuzzle(dreamID, 1)
```

#### `DreamWorldSystem:ExitDreamWorld(dreamID, player, completed)`
Exit dari dream world.
```lua
local success, msg, reward = DreamWorldSystem:ExitDreamWorld(dreamID, player, true)
```

#### `DreamWorldSystem:IsPlayerInDream(player)`
Check apakah player di dream.
```lua
local inDream, dream = DreamWorldSystem:IsPlayerInDream(player)
```

---

## ⭐ ReputationSystem API

### Functions:

#### `ReputationSystem:AddReputation(player, amount, reason)`
Tambah reputation.
```lua
ReputationSystem:AddReputation(player, 50, "Honest return")
```

#### `ReputationSystem:RemoveReputation(player, amount, reason)`
Kurangi reputation.
```lua
ReputationSystem:RemoveReputation(player, 100, "Wrong return")
```

#### `ReputationSystem:GetReputationInfo(player)`
Get player reputation data.
```lua
local repData = ReputationSystem:GetReputationInfo(player)
-- reputation, tier, quests_completed, items_returned, etc.
```

#### `ReputationSystem:ItemReturnedCorrectly(player, itemID, investigated)`
Item dikembalikan dengan benar.
```lua
local reward = ReputationSystem:ItemReturnedCorrectly(player, itemID, true)
```

#### `ReputationSystem:GetTierBenefits(tier)`
Get benefits dari tier tertentu.
```lua
local benefits = ReputationSystem:GetTierBenefits(repData.Tier)
-- ShopDiscount, QuestReward, InventoryLimit, Perks
```

#### `ReputationSystem:GetLeaderboard(limit)`
Get top players.
```lua
local top10 = ReputationSystem:GetLeaderboard(10)
```

---

## 🌳 SkillTreeSystem API

### Functions:

#### `SkillTreeSystem:InitializePlayerSkills(player)`
Setup player skill tree.
```lua
SkillTreeSystem:InitializePlayerSkills(player)
```

#### `SkillTreeSystem:UpgradeSkill(player, skillID)`
Upgrade skill.
```lua
local success, msg = SkillTreeSystem:UpgradeSkill(player, Constants.Skills.SPEED_BOOST)
```

#### `SkillTreeSystem:AddSkillPoints(player, amount)`
Add skill points.
```lua
SkillTreeSystem:AddSkillPoints(player, 50)
```

#### `SkillTreeSystem:GetSkillLevel(player, skillID)`
Get current skill level.
```lua
local level = SkillTreeSystem:GetSkillLevel(player, Constants.Skills.SPEED_BOOST)
```

#### `SkillTreeSystem:GetSkillBonus(player, skillID)`
Get skill bonus percentage.
```lua
local bonus = SkillTreeSystem:GetSkillBonus(player, Constants.Skills.SPEED_BOOST)
```

#### `SkillTreeSystem:GetSkillTreeForDisplay(player)`
Get all skills untuk UI display.
```lua
local tree = SkillTreeSystem:GetSkillTreeForDisplay(player)
```

---

## 🎪 EventSystem API

### Functions:

#### `EventSystem:TriggerRandomEvent()`
Trigger random event.
```lua
local success, event = EventSystem:TriggerRandomEvent()
```

#### `EventSystem:TriggerEvent(eventID)`
Trigger specific event.
```lua
local success, event = EventSystem:TriggerEvent("festival")
```

#### `EventSystem:GetActiveEvent()`
Get current active event.
```lua
local event = EventSystem:GetActiveEvent()
```

---

## 🎨 UIManager API

### Functions:

#### `UIManager:CreateMainHUD(player)`
Create main game UI.
```lua
UIManager:CreateMainHUD(player)
```

#### `UIManager:ShowNotification(player, message, duration)`
Show notification.
```lua
UIManager:ShowNotification(player, "Item picked up!", 3)
```

#### `UIManager:ShowDialogue(player, npcName, text, choices)`
Show dialogue box.
```lua
UIManager:ShowDialogue(player, "Nenek", "Bisakah kamu membantu saya?", {
    {Text = "Ya", OnClick = function() end},
    {Text = "Tidak", OnClick = function() end}
})
```

#### `UIManager:UpdateMinimap(player, position)`
Update minimap player position.
```lua
UIManager:UpdateMinimap(player, player.Character.HumanoidRootPart.Position)
```

---

## 🎯 Usage Examples

### Complete Flow: Pickup → Echo → Return

```lua
local ItemSystem = require(game.ReplicatedStorage.ItemSystem)
local MemoryEchoSystem = require(game.ReplicatedStorage.MemoryEchoSystem)
local ReputationSystem = require(game.ReplicatedStorage.ReputationSystem)

-- 1. Spawn item
local item = ItemSystem:SpawnItem(ItemSystem.ItemTemplates[1], Vector3.new(0, 50, 0))

-- 2. Player picks up
ItemSystem:PickupItem(item.ID, player)

-- 3. Trigger memory echo
if item.Emotion then
    MemoryEchoSystem:TriggerMemoryEcho(item, player)
end

-- 4. Return item to correct owner
local success = ItemSystem:ReturnItemToOwner(item.ID, targetNPC, player)

-- 5. Add reputation reward
if success then
    ReputationSystem:ItemReturnedCorrectly(player, item.ID, true)
end
```

### NPC Loses Item → Player Finds

```lua
local NPCSystem = require(game.ReplicatedStorage.NPCSystem)

-- NPC loses item
NPCSystem:NPCLosesItem(npc.ID, itemID)

-- Interact with NPC
local success, dialogue = NPCSystem:InteractWithNPC(npc.ID, player)

-- Find the lost item
local NPCData = NPCSystem:GetNPCByID(npc.ID)
print("NPC lost items:", NPCData.LostItems)
```

### Player Enters Dream

```lua
local DreamWorldSystem = require(game.ReplicatedStorage.DreamWorldSystem)

-- Enter dream from emotional item
local success, dream = DreamWorldSystem:EnterDreamWorld(emotionalItemID, player)

-- Complete puzzles
for i, puzzle in pairs(dream.Puzzles) do
    DreamWorldSystem:CompletePuzzle(dream.ID, i)
end

-- Exit and get reward
local success, msg, reward = DreamWorldSystem:ExitDreamWorld(dream.ID, player, true)
```

### Timeline Travel

```lua
local TimelineSystem = require(game.ReplicatedStorage.TimelineSystem)

-- Find portal
local portal = TimelineSystem:GetPortalAtPosition(player.Position, 30)

-- Enter timeline
if portal then
    local success = TimelineSystem:ActivatePortal(portal.ID, player, inventory)
end
```

---

## Constants Reference

### Rarity:
```lua
Constants.Rarity.COMMON = 1
Constants.Rarity.UNCOMMON = 2
Constants.Rarity.RARE = 3
Constants.Rarity.EPIC = 4
Constants.Rarity.LEGENDARY = 5
```

### Emotions:
```lua
Constants.Emotions.HAPPY
Constants.Emotions.SAD
Constants.Emotions.ANGRY
Constants.Emotions.MYSTERIOUS
Constants.Emotions.NOSTALGIC
Constants.Emotions.SCARED
```

### Reputation Tiers:
```lua
Constants.ReputationTiers = {
    NOTORIOUS, DISLIKED, NEUTRAL, LIKED, TRUSTED, LEGENDARY
}
```

### Skills:
```lua
-- Detective
Constants.Skills.SCAN_CLUE
Constants.Skills.SEE_TRACKS
Constants.Skills.FAST_ANALYSIS

-- Courier
Constants.Skills.INCREASE_STAMINA
Constants.Skills.SPEED_BOOST
Constants.Skills.CARRY_MORE

-- Tech
Constants.Skills.DRONE_SCANNER
Constants.Skills.PORTAL_STABILIZER
Constants.Skills.HACKING

-- Spirit
Constants.Skills.SEE_SPIRITS
Constants.Skills.DREAM_EXTENSION
Constants.Skills.CORRUPTION_RESIST
```

---

## Troubleshooting

### "Module not found"
- Check ReplicatedStorage untuk semua script
- Verify nama exact

### "System not initialized"
- Pastikan GameManager di ServerScriptService
- Check console untuk initialization messages

### "Item tidak spawn"
- Check Config.Items.MaxItemsInWorld
- Verify spawn position di dunia

---

**Version:** 0.1.0  
**Last Updated:** May 2026  
**Made for:** Roblox Lua

