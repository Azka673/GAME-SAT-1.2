--[[
    NPCSYSTEM.LUA
    Sistem untuk mengelola NPC hidup dengan jadwal harian, kehilangan barang, dll
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local NPCSystem = {}
NPCSystem.NPCs = {}
NPCSystem.Schedules = {}

-- ========== NPC TEMPLATE ==========
NPCSystem.NPCTemplates = {
    {
        ID = "kid_1",
        Name = "Anak Kecil",
        Description = "Anak laki-laki yang suka bermain",
        Model = "rbxassetid://0", -- Placeholder
        Personality = "cheerful",
        HomeLocation = Vector3.new(100, 0, 100),
        DialogueGreeting = "Halo! Kamu punya bonekaku?",
        Type = Config.NPCTypes.CITIZEN,
    },
    {
        ID = "businessman_1",
        Name = "Pengusaha",
        Description = "Pebisnis sibuk dengan tas penting",
        Model = "rbxassetid://0",
        Personality = "stressed",
        HomeLocation = Vector3.new(-100, 0, -100),
        DialogueGreeting = "Apakah kamu melihat taskulah? Aku harus segera pergi!",
        Type = Config.NPCTypes.WORKER,
    },
    {
        ID = "merchant_1",
        Name = "Pedagang",
        Description = "Pedagang di pasar yang ramah",
        Model = "rbxassetid://0",
        Personality = "friendly",
        HomeLocation = Vector3.new(200, 0, 0),
        DialogueGreeting = "Selamat datang! Apa yang bisa aku bantu?",
        Type = Config.NPCTypes.MERCHANT,
    },
    {
        ID = "elderly_1",
        Name = "Nenek Tua",
        Description = "Nenek yang kehilangan sesuatu yang berharga",
        Model = "rbxassetid://0",
        Personality = "sad",
        HomeLocation = Vector3.new(0, 0, -200),
        DialogueGreeting = "Wahai muda... bisakah kau membantuku menemukan foto keluargaku?",
        Type = Config.NPCTypes.CITIZEN,
    },
}

-- ========== DAILY SCHEDULE TEMPLATE ==========
local function CreateDailySchedule()
    return {
        {Time = 6, Activity = "wake_up", Location = "home"},
        {Time = 7, Activity = "breakfast", Location = "home"},
        {Time = 8, Activity = "go_to_work", Location = "work"},
        {Time = 12, Activity = "lunch", Location = "market"},
        {Time = 14, Activity = "work", Location = "work"},
        {Time = 18, Activity = "go_home", Location = "home"},
        {Time = 19, Activity = "dinner", Location = "home"},
        {Time = 22, Activity = "sleep", Location = "home"},
    }
end

-- ========== CREATE NPC ==========
function NPCSystem:CreateNPC(template, position)
    local npc = {
        ID = template.ID .. "_" .. tick(),
        TemplateID = template.ID,
        Template = template,
        Position = position,
        CurrentActivity = "idle",
        CurrentLocation = position,
        Mood = "neutral",
        Health = 100,
        LostItems = {}, -- Items yang hilang
        OwnedItems = {}, -- Items yang dimiliki
        Reputation = 0,
        LastInteraction = 0,
        Schedule = CreateDailySchedule(),
        IsMoving = false,
        TargetPosition = position,
        PathfindTimer = 0,
    }

    table.insert(self.NPCs, npc)
    
    if Config.Debug then
        print("[NPCSystem] NPC created: " .. template.Name)
    end

    return npc
end

-- ========== SPAWN ALL NPCS ==========
function NPCSystem:SpawnAllNPCs()
    for _, template in pairs(self.NPCTemplates) do
        local randomOffset = Vector3.new(
            math.random(-20, 20),
            0,
            math.random(-20, 20)
        )
        self:CreateNPC(template, template.HomeLocation + randomOffset)
    end
end

-- ========== UPDATE NPC POSITION ==========
function NPCSystem:UpdateNPCPosition(npcID, newPosition)
    for _, npc in pairs(self.NPCs) do
        if npc.ID == npcID then
            npc.Position = newPosition
            npc.CurrentLocation = newPosition
            return true
        end
    end
    return false
end

-- ========== NPC LOSES ITEM ==========
function NPCSystem:NPCLosesItem(npcID, itemID)
    for _, npc in pairs(self.NPCs) do
        if npc.ID == npcID then
            table.insert(npc.LostItems, itemID)
            npc.Mood = "panicked"
            npc.CurrentActivity = "search_item"
            
            if Config.Debug then
                print("[NPCSystem] " .. npc.Template.Name .. " lost item: " .. itemID)
            end
            
            return true
        end
    end
    return false
end

-- ========== NPC FINDS ITEM ==========
function NPCSystem:NPCFindsItem(npcID, itemID)
    for i, npc in pairs(self.NPCs) do
        if npc.ID == npcID then
            -- Remove dari lost items
            for j, lostItem in pairs(npc.LostItems) do
                if lostItem == itemID then
                    table.remove(npc.LostItems, j)
                    break
                end
            end
            
            table.insert(npc.OwnedItems, itemID)
            npc.Mood = "happy"
            
            if Config.Debug then
                print("[NPCSystem] " .. npc.Template.Name .. " found item: " .. itemID)
            end
            
            return true
        end
    end
    return false
end

-- ========== RANDOM ITEM LOSS ==========
function NPCSystem:TriggerRandomItemLoss()
    if #self.NPCs > 0 then
        local randomNPC = self.NPCs[math.random(1, #self.NPCs)]
        local randomItemID = "item_" .. math.random(1, 100)
        
        self:NPCLosesItem(randomNPC.ID, randomItemID)
    end
end

-- ========== GET NPC BY ID ==========
function NPCSystem:GetNPCByID(npcID)
    for _, npc in pairs(self.NPCs) do
        if npc.ID == npcID then
            return npc
        end
    end
    return nil
end

-- ========== GET NPCS IN RADIUS ==========
function NPCSystem:GetNPCsInRadius(position, radius)
    local foundNPCs = {}
    
    for _, npc in pairs(self.NPCs) do
        if (npc.Position - position).Magnitude <= radius then
            table.insert(foundNPCs, npc)
        end
    end
    
    return foundNPCs
end

-- ========== INTERACT WITH NPC ==========
function NPCSystem:InteractWithNPC(npcID, player)
    local npc = self:GetNPCByID(npcID)
    
    if not npc then
        return false, "NPC tidak ditemukan"
    end

    npc.LastInteraction = tick()
    
    -- Return dialogue based on mood dan current activity
    local dialogue = ""
    
    if #npc.LostItems > 0 then
        dialogue = "Aku kehilangan sesuatu yang sangat penting! Bisakah kamu membantuku mencarinya?"
    elseif npc.Mood == "happy" then
        dialogue = npc.Template.DialogueGreeting
    else
        dialogue = "Hai, apa kabar?"
    end

    return true, dialogue, npc
end

-- ========== UPDATE NPC MOODS DYNAMICALLY ==========
function NPCSystem:UpdateMoods()
    for _, npc in pairs(self.NPCs) do
        if #npc.LostItems > 0 then
            npc.Mood = "panicked"
        elseif npc.Mood == "panicked" and #npc.LostItems == 0 then
            npc.Mood = "happy"
        end
    end
end

-- ========== GET CONVERSATION STARTER ==========
function NPCSystem:GetConversationStarter(npcID)
    local npc = self:GetNPCByID(npcID)
    
    if not npc then
        return nil
    end

    if #npc.LostItems > 0 then
        return {
            Speaker = npc.Template.Name,
            Message = "Aku kehilangan " .. npc.Template.Name .. "... Bisa kamu membantu?",
            Type = Constants.DialogueTypes.QUEST,
        }
    end

    return {
        Speaker = npc.Template.Name,
        Message = npc.Template.DialogueGreeting,
        Type = Constants.DialogueTypes.GREETING,
    }
end

-- ========== NPC PATHFINDING (Simple) ==========
function NPCSystem:MoveNPCToward(npcID, targetPosition)
    local npc = self:GetNPCByID(npcID)
    
    if not npc then
        return false
    end

    local direction = (targetPosition - npc.Position).Unit
    local moveDistance = 2 -- studs per frame
    
    npc.Position = npc.Position + direction * moveDistance
    npc.IsMoving = true

    if (npc.Position - targetPosition).Magnitude < 5 then
        npc.IsMoving = false
        return true
    end

    return false
end

-- ========== START NPC UPDATES ==========
function NPCSystem:StartNPCUpdates()
    spawn(function()
        while true do
            wait(0.1) -- Update setiap 0.1 detik

            self:UpdateMoods()
            
            -- Random item loss setiap menit
            if math.random(1, 600) == 1 then
                self:TriggerRandomItemLoss()
            end
        end
    end)
end

-- ========== INITIALIZE ==========
function NPCSystem:Initialize()
    self:SpawnAllNPCs()
    self:StartNPCUpdates()
    
    if Config.Debug then
        print("[NPCSystem] Initialized with " .. #self.NPCs .. " NPCs")
    end
end

return NPCSystem
