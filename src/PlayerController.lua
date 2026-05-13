--[[
    PLAYERCONTROLLER.LUA
    Sistem untuk mengontrol player movement, input, dan interaksi
    
    Place this script in: StarterPlayer > StarterCharacterScripts > PlayerController
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local PlayerController = {}
PlayerController.Player = nil
PlayerController.Character = nil
PlayerController.Humanoid = nil
PlayerController.RootPart = nil
PlayerController.IsMoving = false
PlayerController.IsSprinting = false
PlayerController.StaminaCounter = 0
PlayerController.Inventory = {}
PlayerController.SelectedItem = nil

-- ========== INITIALIZE ==========
function PlayerController:Initialize()
    local player = game.Players:GetPlayerFromCharacter(script.Parent)
    self.Player = player
    self.Character = script.Parent
    self.Humanoid = self.Character:WaitForChild("Humanoid")
    self.RootPart = self.Character:WaitForChild("HumanoidRootPart")
    self.MaxStamina = 100
    self.Stamina = 100
    
    print("🎮 [PlayerController] Initialized for " .. player.Name)
    
    self:SetupInputs()
    self:SetupAnimations()
    self:StartStaminaRegen()
end

-- ========== SETUP INPUTS ==========
function PlayerController:SetupInputs()
    local UserInputService = game:GetService("UserInputService")
    
    -- Sprint input
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        
        if input.KeyCode == Enum.KeyCode.Lshift then
            self:StartSprint()
        elseif input.KeyCode == Enum.KeyCode.I then
            self:ToggleInventory()
        elseif input.KeyCode == Enum.KeyCode.E then
            self:InteractWithNearby()
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input, gameProcessed)
        if input.KeyCode == Enum.KeyCode.Lshift then
            self:StopSprint()
        end
    end)
end

-- ========== START SPRINT ==========
function PlayerController:StartSprint()
    if self.Stamina <= 0 then
        return
    end
    
    self.IsSprinting = true
    local skillBonus = self:GetSkillBonus("speed_boost")
    
    self.Humanoid.WalkSpeed = Config.Player.DefaultSprintSpeed + skillBonus
end

-- ========== STOP SPRINT ==========
function PlayerController:StopSprint()
    self.IsSprinting = false
    self.Humanoid.WalkSpeed = Config.Player.DefaultWalkSpeed
end

-- ========== UPDATE STAMINA ==========
function PlayerController:UpdateStamina()
    if self.IsSprinting and self.Stamina > 0 then
        self.Stamina = self.Stamina - 0.5
    end
    
    if self.Stamina < 0 then
        self.Stamina = 0
        self:StopSprint()
    end
end

-- ========== STAMINA REGENERATION ==========
function PlayerController:StartStaminaRegen()
    spawn(function()
        while self.Character.Parent do
            wait(0.1)
            
            self:UpdateStamina()
            
            if not self.IsSprinting and self.Stamina < self.MaxStamina then
                self.Stamina = self.Stamina + 1
            end
        end
    end)
end

-- ========== SETUP ANIMATIONS ==========
function PlayerController:SetupAnimations()
    -- Load animations dari Roblox
    local animator = self.Humanoid:WaitForChild("Animator")
    
    -- Create custom animations untuk game
    self.Animations = {
        Walk = Instance.new("Animation"),
        Run = Instance.new("Animation"),
        Jump = Instance.new("Animation"),
    }
    
    -- Note: Assign actual animation IDs when ready
    self.Animations.Walk.AnimationId = "rbxassetid://0"
    self.Animations.Run.AnimationId = "rbxassetid://0"
    self.Animations.Jump.AnimationId = "rbxassetid://0"
end

-- ========== INTERACT WITH NEARBY ==========
function PlayerController:InteractWithNearby()
    local ItemSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemSystem"))
    local NPCSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCSystem"))
    
    -- Check untuk items dalam radius
    local itemsNearby = ItemSystem:GetItemsInRadius(self.RootPart.Position, Config.Items.DetectionRadius)
    
    if #itemsNearby > 0 then
        local item = itemsNearby[1]
        self:PickupItem(item)
        return
    end
    
    -- Check untuk NPCs dalam radius
    local npcsNearby = NPCSystem:GetNPCsInRadius(self.RootPart.Position, Config.NPC.ConversationDistance)
    
    if #npcsNearby > 0 then
        local npc = npcsNearby[1]
        self:TalkToNPC(npc)
        return
    end
end

-- ========== PICKUP ITEM ==========
function PlayerController:PickupItem(item)
    local ItemSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemSystem"))
    
    if #self.Inventory >= Config.Player.MaxInventorySlots then
        print("Inventory penuh!")
        return
    end
    
    local success, message = ItemSystem:PickupItem(item.ID, self.Player)
    
    if success then
        table.insert(self.Inventory, item)
        print(message)
        
        -- Trigger memory echo if emotional item
        if item.Emotion then
            local MemoryEchoSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("MemoryEchoSystem"))
            MemoryEchoSystem:TriggerMemoryEcho(item, self.Player)
        end
    end
end

-- ========== TALK TO NPC ==========
function PlayerController:TalkToNPC(npc)
    local NPCSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCSystem"))
    
    local success, dialogue, npcData = NPCSystem:InteractWithNPC(npc.ID, self.Player)
    
    if success then
        self:ShowDialogue(npcData.Template.Name, dialogue)
    end
end

-- ========== DROP ITEM ==========
function PlayerController:DropItem(itemIndex)
    if self.Inventory[itemIndex] then
        local item = self.Inventory[itemIndex]
        
        local ItemSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemSystem"))
        ItemSystem:DropItem(item.ID, self.RootPart.Position)
        
        table.remove(self.Inventory, itemIndex)
        print("Item dropped: " .. item.Template.Name)
    end
end

-- ========== TOGGLE INVENTORY ==========
function PlayerController:ToggleInventory()
    local playerGui = self.Player:WaitForChild("PlayerGui")
    local inventoryUI = playerGui:FindFirstChild("InventoryUI")
    
    if inventoryUI then
        inventoryUI.Enabled = not inventoryUI.Enabled
    end
end

-- ========== SHOW DIALOGUE ==========
function PlayerController:ShowDialogue(name, text)
    local UIManager = require(game:GetService("ReplicatedStorage"):WaitForChild("UIManager"))
    
    UIManager:ShowDialogue(self.Player, name, text, {
        {Text = "Tutup", OnClick = function() end}
    })
end

-- ========== RETURN ITEM ==========
function PlayerController:ReturnItem(itemIndex, targetNPC)
    if not self.Inventory[itemIndex] then
        return false
    end
    
    local item = self.Inventory[itemIndex]
    local ItemSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemSystem"))
    local ReputationSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("ReputationSystem"))
    
    local success, message = ItemSystem:ReturnItemToOwner(item.ID, targetNPC, self.Player)
    
    if success then
        table.remove(self.Inventory, itemIndex)
        
        -- Add reputation
        local reward = ReputationSystem:ItemReturnedCorrectly(self.Player, item.ID, true)
        
        print(message .. " +" .. reward .. " reputation")
    else
        ReputationSystem:ItemReturnedWrong(self.Player, item.ID, targetNPC)
        print(message .. " -50 reputation")
    end
    
    return success
end

-- ========== GET SKILL BONUS ==========
function PlayerController:GetSkillBonus(skillType)
    local SkillTreeSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("SkillTreeSystem"))
    
    if skillType == "speed_boost" then
        return SkillTreeSystem:GetSkillBonus(self.Player, Constants.Skills.SPEED_BOOST)
    elseif skillType == "stamina" then
        return SkillTreeSystem:GetSkillBonus(self.Player, Constants.Skills.INCREASE_STAMINA) * 10
    elseif skillType == "carry" then
        return SkillTreeSystem:GetSkillBonus(self.Player, Constants.Skills.CARRY_MORE)
    end
    
    return 0
end

-- ========== DETECT PORTAL ==========
function PlayerController:CheckPortalNearby()
    local TimelineSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("TimelineSystem"))
    
    local portal = TimelineSystem:GetPortalAtPosition(self.RootPart.Position, 30)
    
    if portal then
        -- Show UI untuk enter portal
        print("Portal detected! Press E to enter")
    end
end

-- ========== MAIN LOOP ==========
spawn(function()
    PlayerController:Initialize()
    
    while script.Parent.Parent do
        wait(0.1)
        
        -- Update minimap
        local UIManager = require(game:GetService("ReplicatedStorage"):WaitForChild("UIManager"))
        UIManager:UpdateMinimap(PlayerController.Player, PlayerController.RootPart.Position)
        
        -- Check for portals
        PlayerController:CheckPortalNearby()
    end
end)

return PlayerController
