# 💡 Lost & Found: Echo Worlds - Best Practices & Tips

---

## 🎯 Before You Start

### ✅ DO:
- Read all documentation first
- Test systems individually
- Use Config.lua for customization
- Check console for errors
- Follow naming conventions
- Keep systems modular

### ❌ DON'T:
- Modify system core logic without understanding it
- Copy-paste code without understanding
- Hardcode values instead of using Config
- Ignore error messages
- Modify multiple systems at once
- Skip documentation

---

## 🔧 Configuration Best Practices

### Use Config for EVERYTHING

❌ **Bad:**
```lua
if #self.Items >= 100 then
    return nil
end
```

✅ **Good:**
```lua
if #self.Items >= Config.Items.MaxItemsInWorld then
    return nil
end
```

### Organize Settings Logically

Group related settings together:
```lua
Config.Player = {
    MaxInventorySlots = 20,
    DefaultWalkSpeed = 16,
    -- ...
}

Config.Items = {
    SpawnCooldown = 5,
    MaxItemsInWorld = 100,
    -- ...
}
```

### Document Custom Settings

```lua
-- Custom setting explanation
Config.CustomValue = 42  -- Why this value?
```

---

## 💻 Coding Standards

### Naming Conventions

**Variables:** camelCase
```lua
local playerReputation = 100
local isMoving = true
```

**Functions:** camelCase
```lua
function ItemSystem:SpawnItem(template, position)
function NPCSystem:NPCLosesItem(npcID, itemID)
```

**Constants:** UPPER_SNAKE_CASE
```lua
local MAX_ITEMS = 100
local SPAWN_COOLDOWN = 5
```

**Tables:** PascalCase
```lua
ItemSystem.ItemTemplates = {}
NPCSystem.NPCTypes = {}
```

### Comments

**For complex logic:**
```lua
-- Calculate reputation based on difficulty and investigation depth
local baseReward = 50 * difficultyMultiplier
```

**For why, not what:**
```lua
-- ✅ Good - explains reasoning
-- Reputation multiplier accounts for player skill level

-- ❌ Bad - just restates code
-- Multiply reputation by multiplier
```

### Function Organization

```lua
-- ========== CREATE ==========
function System:Create(...) end

-- ========== UPDATE ==========
function System:Update(...) end

-- ========== DELETE ==========
function System:Delete(...) end

-- ========== UTILITY ==========
function System:Helper(...) end

-- ========== INITIALIZE ==========
function System:Initialize() end
```

---

## 🎮 Game Design Tips

### Balance is Key

**Reputation:**
- Easy to gain (+50 for honesty)
- Harder to lose (-100 for cheating)
- Progression feels rewarding

**Skills:**
- Cost increases with level
- Bonuses feel meaningful
- Not pay-to-win

**Items:**
- Rare items more valuable
- Emotional items add story
- Balanced difficulty

### Test Thoroughly

```lua
-- Before release, test:
if Config.Debug then
    print("[Debug] Testing system...")
    -- Run test scenarios
end
```

### Document Game Rules

Create a separate `GAME_RULES.md`:
```markdown
## Reputation Rules
- +50 for correct return
- -100 for wrong return
- Tier changes at 100 point intervals
```

---

## 📈 Performance Tips

### 1. Use Pooling for Frequent Objects

Instead of creating/destroying items:
```lua
-- Pool items for reuse
local ItemPool = {}

function ItemPool:Get()
    if #ItemPool > 0 then
        return table.remove(ItemPool)
    end
    return createNewItem()
end

function ItemPool:Return(item)
    table.insert(ItemPool, item)
end
```

### 2. Batch Operations

❌ **Bad** - Updates every frame:
```lua
for i = 1, 100 do
    updateItem(i)
end
```

✅ **Good** - Batch updates:
```lua
wait(0.1)
for i = 1, 100 do
    updateItem(i)
end
```

### 3. Limit Active Objects

```lua
-- Check before creating
if #self.ActiveEchoes >= MAX_ECHOES then
    table.remove(self.ActiveEchoes, 1)
end
```

### 4. Use Efficient Data Structures

```lua
-- Index by ID for O(1) lookup
self.ItemDatabase[itemID] = item

-- Array for iteration
self.Items[i] = item
```

---

## 🐛 Debugging Techniques

### Enable Debug Mode

Edit `Config.lua`:
```lua
Config.Debug = true
```

### Use Logging Strategically

```lua
if Config.Debug then
    print("[SystemName] Action completed: " .. tostring(result))
end
```

### Check System State

```lua
print("Items count:", #ItemSystem.Items)
print("Active NPCs:", #NPCSystem.NPCs)
print("Active echoes:", #MemoryEchoSystem.ActiveEchoes)
```

### Add Breakpoints

```lua
-- Pause execution at important points
if shouldBreak then
    error("Debug: Breaking here")
end
```

---

## 🔌 Extending Systems

### Add New Item Type

1. **Add to ItemTemplates:**
```lua
{
    ID = "my_item",
    Name = "My Item",
    -- ... properties
}
```

2. **Test with:**
```lua
/additem
```

3. **Verify spawn.**

### Add New Skill

1. **Add to SkillTreeSystem:**
```lua
{
    ID = Constants.Skills.MY_SKILL,
    Name = "My Skill",
    -- ... properties
}
```

2. **Add bonus calculation:**
```lua
if skillID == Constants.Skills.MY_SKILL then
    return level * 0.1  -- 10% per level
end
```

3. **Test upgrade:**
```lua
SkillTreeSystem:UpgradeSkill(player, Constants.Skills.MY_SKILL)
```

### Add New Event

1. **Add to EventSystem:**
```lua
{
    ID = "my_event",
    Name = "My Event",
    Type = "custom",
    Duration = 180,
    Effects = { /* ... */ }
}
```

2. **Add effect handler:**
```lua
if effects.MyEffect then
    self:ApplyMyEffect()
end
```

3. **Test trigger:**
```lua
/event my_event
```

---

## 🎨 UI Best Practices

### Responsive Design

```lua
-- Use percentages for positioning
button.Size = UDim2.new(0.25, 0, 0.1, 0)  -- 25% width, 10% height
button.Position = UDim2.new(0.375, 0, 0.45, 0)  -- Centered

-- Not absolute pixels unless necessary
button.Size = UDim2.new(0, 100, 0, 50)  -- Only when fixed size needed
```

### UI Hierarchy

```lua
ScreenGui
├── MainHUD
│   ├── TopBar
│   │   ├── ReputationLabel
│   │   ├── TimeLabel
│   │   └── InventoryLabel
│   ├── QuestTracker
│   └── Minimap
├── InventoryUI
│   ├── Background
│   │   ├── Title
│   │   └── ItemContainer
│   └── CloseButton
└── DialogueUI
    ├── DialogueBox
    └── ChoicesContainer
```

### Animation Best Practices

```lua
-- Use TweenService for smooth effects
local tweenInfo = TweenInfo.new(
    1,  -- Duration
    Enum.EasingStyle.Quad,
    Enum.EasingDirection.InOut
)

local tween = game:GetService("TweenService"):Create(
    object, tweenInfo, {Position = newPosition}
)
tween:Play()
```

---

## 📝 Documentation Tips

### Document Complex Functions

```lua
--[[
    Function: CalculateReward
    
    Arguments:
    - difficulty: number (1-3)
    - investigated: boolean
    
    Returns:
    - reward: number
    
    Description:
    Calculates reputation reward based on quest difficulty
    and investigation depth.
]]
function ReputationSystem:CalculateReward(difficulty, investigated)
    -- ...
end
```

### Keep README Updated

When you add features, update README:
- What changed
- Why it changed
- How to use it

---

## 🚀 Performance Optimization

### Profile Before Optimizing

```lua
local startTime = tick()
-- Do something
local elapsed = tick() - startTime
if Config.Debug then
    print("Operation took: " .. elapsed .. " seconds")
end
```

### Optimize Bottlenecks

1. **Identify slow code** (profiling)
2. **Understand why** (debugging)
3. **Optimize** (refactor)
4. **Test** (verify improvement)

### Common Optimizations

1. **Reduce update frequency:**
```lua
wait(0.1)  -- Update every 100ms instead of every frame
```

2. **Use early returns:**
```lua
if not valid then return end
-- Only execute valid logic
```

3. **Cache results:**
```lua
self.CachedReputation = rep
if self.CachedReputation == rep then
    return self.CachedReputation
end
```

---

## 🎯 Testing Checklist

Before deploying features:

- [ ] Debug mode ON - any errors?
- [ ] Config values reasonable?
- [ ] Functions return expected values?
- [ ] Edge cases handled?
- [ ] UI displays correctly?
- [ ] Performance acceptable?
- [ ] Code readable?
- [ ] Comments clear?
- [ ] Documentation updated?
- [ ] Similar code consistent?

---

## 💾 Version Control Tips

### Meaningful Commit Messages

❌ **Bad:**
```
fixed bug
updated stuff
```

✅ **Good:**
```
Fix: ItemSystem spawn cooldown not working
Add: New dream world template - "Upside Down City"
Refactor: ReputationSystem for better performance
```

### Keep Changes Minimal

- One feature = one commit
- Test before committing
- Document what changed

---

## 🔐 Security Tips

### Validate Input

```lua
function NPCSystem:CreateNPC(template, position)
    -- Validate template
    if not template or not template.ID then
        return nil, "Invalid template"
    end
    
    -- Validate position
    if not position or not position:IsA("Vector3") then
        return nil, "Invalid position"
    end
    
    -- Safe to proceed
    -- ...
end
```

### Prevent Exploits

```lua
-- Always validate player actions server-side
function ReputationSystem:AddReputation(player, amount, reason)
    -- Check if amount is reasonable
    if amount > 1000 then
        return false  -- Suspicious amount
    end
    
    -- Verify reason is valid
    if not VALID_REASONS[reason] then
        return false
    end
    
    -- Proceed
end
```

---

## 🎓 Learning Resources

1. **Roblox Dev Hub** - Official documentation
2. **Lua 5.1 Manual** - Language reference
3. **Game Design Patterns** - Architecture ideas
4. **Performance Optimization** - Speed tips

---

## 🌟 Pro Tips

### 1. Use Local Variables

```lua
-- ✅ Good - faster than repeated table lookup
local ItemSystem = require(game.ReplicatedStorage.ItemSystem)
local items = ItemSystem.Items

for _, item in pairs(items) do
    -- use item
end
```

### 2. Plan Before Coding

```
1. Understand requirement
2. Design solution
3. Implement code
4. Test thoroughly
5. Document changes
```

### 3. Keep Functions Small

```lua
-- ✅ Good - single responsibility
function ItemSystem:SpawnItem(template, position)
    local item = self:CreateItemData(template)
    self:ValidatePosition(position)
    self:AddToDatabase(item)
end
```

### 4. Use Meaningful Names

```lua
-- ✅ Good - clear what it does
function NPCSystem:GetNPCsInRadius(position, radius)

-- ❌ Bad - unclear
function NPCSystem:GetNPCs(pos, rad)
```

### 5. Add Safeguards

```lua
if not player or not player.Parent then
    return false, "Player invalid"
end

if not item or not item.Template then
    return false, "Item invalid"
end
```

---

## 🎉 Summary

### Remember:
✅ Follow conventions  
✅ Test thoroughly  
✅ Document everything  
✅ Optimize wisely  
✅ Keep it modular  
✅ Ask for help  

---

**Version:** 0.1.0  
**Last Updated:** May 13, 2026

Happy Coding! 🚀

