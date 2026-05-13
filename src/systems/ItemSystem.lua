--[[
    ITEMSYSTEM.LUA
    Sistem untuk mengelola barang hilang, spawn item, dan deteksi
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local ItemSystem = {}
ItemSystem.Items = {}
ItemSystem.ItemDatabase = {}

-- ========== ITEM TEMPLATES ==========
ItemSystem.ItemTemplates = {
    -- NORMAL ITEMS
    {
        ID = "wallet",
        Name = "Dompet",
        Type = Constants.Rarity.COMMON,
        ItemType = Config.Items.Type,
        Description = "Dompet kulit cokelat.",
        Icon = "rbxassetid://0",
        Value = 50,
    },
    {
        ID = "phone",
        Name = "Smartphone",
        Type = Constants.Rarity.UNCOMMON,
        ItemType = Config.Items.Type,
        Description = "Ponsel merek ternama.",
        Icon = "rbxassetid://0",
        Value = 200,
    },
    {
        ID = "briefcase",
        Name = "Tas Kerja",
        Type = Constants.Rarity.COMMON,
        ItemType = Config.Items.Type,
        Description = "Tas kerja hitam profesional.",
        Icon = "rbxassetid://0",
        Value = 75,
    },
    -- EMOTIONAL ITEMS
    {
        ID = "family_photo",
        Name = "Foto Keluarga",
        Type = Constants.Rarity.RARE,
        ItemType = "emotional",
        Description = "Foto keluarga yang berharga.",
        Icon = "rbxassetid://0",
        Value = 150,
        Emotion = Constants.Emotions.NOSTALGIC,
    },
    {
        ID = "old_doll",
        Name = "Boneka Lama",
        Type = Constants.Rarity.RARE,
        ItemType = "emotional",
        Description = "Boneka mainan dari masa kecil.",
        Icon = "rbxassetid://0",
        Value = 100,
        Emotion = Constants.Emotions.NOSTALGIC,
    },
    {
        ID = "farewell_letter",
        Name = "Surat Terakhir",
        Type = Constants.Rarity.EPIC,
        ItemType = "emotional",
        Description = "Surat yang berisi kenangan.",
        Icon = "rbxassetid://0",
        Value = 300,
        Emotion = Constants.Emotions.SAD,
    },
    -- SUPERNATURAL ITEMS
    {
        ID = "time_watch",
        Name = "Jam Pembalik Waktu",
        Type = Constants.Rarity.EPIC,
        ItemType = "supernatural",
        Description = "Jam misterius yang bisa membuka portal waktu.",
        Icon = "rbxassetid://0",
        Value = 500,
        Emotion = Constants.Emotions.MYSTERIOUS,
    },
    {
        ID = "spirit_mask",
        Name = "Topeng Roh",
        Type = Constants.Rarity.RARE,
        ItemType = "supernatural",
        Description = "Topeng kuno yang menyimpan energi supernatural.",
        Icon = "rbxassetid://0",
        Value = 250,
        Emotion = Constants.Emotions.SCARED,
    },
    {
        ID = "monster_core",
        Name = "Inti Monster",
        Type = Constants.Rarity.EPIC,
        ItemType = "supernatural",
        Description = "Kristal bersinar milik makhluk misterius.",
        Icon = "rbxassetid://0",
        Value = 400,
    },
    -- DANGEROUS ITEMS
    {
        ID = "timeline_artifact",
        Name = "Artifact Timeline",
        Type = Constants.Rarity.LEGENDARY,
        ItemType = "dangerous",
        Description = "Artifact berbahaya dari timeline lain!",
        Icon = "rbxassetid://0",
        Value = 1000,
        Emotion = Constants.Emotions.MYSTERIOUS,
        Danger = true,
    },
}

-- ========== SPAWN ITEM ==========
function ItemSystem:SpawnItem(itemTemplate, position)
    if #self.Items >= Config.Items.MaxItemsInWorld then
        return nil
    end

    local item = {
        ID = itemTemplate.ID .. "_" .. tick(),
        Template = itemTemplate,
        Position = position,
        Owner = nil,
        SpawnedAt = tick(),
        Emotion = itemTemplate.Emotion or Constants.Emotions.HAPPY,
        LastSeenPosition = position,
    }

    table.insert(self.Items, item)
    self.ItemDatabase[item.ID] = item

    if Config.Debug then
        print("[ItemSystem] Item spawned: " .. itemTemplate.Name .. " at " .. tostring(position))
    end

    return item
end

-- ========== RANDOM SPAWN ==========
function ItemSystem:SpawnRandomItem(position)
    local randomTemplate = self.ItemTemplates[math.random(1, #self.ItemTemplates)]
    return self:SpawnItem(randomTemplate, position)
end

-- ========== PICKUP ITEM ==========
function ItemSystem:PickupItem(itemID, player)
    local item = self.ItemDatabase[itemID]
    
    if not item then
        return false, "Item tidak ditemukan"
    end

    item.PickedUpAt = tick()
    item.CarriedBy = player
    
    if Config.Debug then
        print("[ItemSystem] " .. player.Name .. " picked up: " .. item.Template.Name)
    end

    return true, "Item diambil: " .. item.Template.Name
end

-- ========== DROP ITEM ==========
function ItemSystem:DropItem(itemID, position)
    local item = self.ItemDatabase[itemID]
    
    if not item then
        return false
    end

    item.Position = position
    item.CarriedBy = nil
    item.DroppedAt = tick()

    return true
end

-- ========== RETURN ITEM TO OWNER ==========
function ItemSystem:ReturnItemToOwner(itemID, targetNPC, player)
    local item = self.ItemDatabase[itemID]
    
    if not item then
        return false, "Item tidak ditemukan"
    end

    -- Cek apakah ini pemilik yang benar
    if targetNPC.OwnsItem and targetNPC:OwnsItem(item.ID) then
        item.ReturnedAt = tick()
        item.ReturnedBy = player
        item.Returned = true
        
        -- Hapus item dari database
        self.Items[item.ID] = nil
        self.ItemDatabase[item.ID] = nil
        
        return true, "Barang berhasil dikembalikan!"
    else
        return false, "Ini bukan pemilik yang benar!"
    end
end

-- ========== GET ITEMS IN RADIUS ==========
function ItemSystem:GetItemsInRadius(position, radius)
    local foundItems = {}
    
    for _, item in pairs(self.Items) do
        if item.Position and (item.Position - position).Magnitude <= radius then
            table.insert(foundItems, item)
        end
    end
    
    return foundItems
end

-- ========== GET ITEM INFO ==========
function ItemSystem:GetItemInfo(itemID)
    return self.ItemDatabase[itemID]
end

-- ========== SCAN CLUE (DETECTIVE SKILL) ==========
function ItemSystem:ScanClue(itemID)
    local item = self.ItemDatabase[itemID]
    
    if not item then
        return nil
    end

    return {
        Name = item.Template.Name,
        Description = item.Template.Description,
        Emotion = item.Emotion,
        Value = item.Template.Value,
        LastLocation = item.LastSeenPosition,
        OwnerClue = "Pemilik terlihat sedih/bahagia saat kehilangan ini",
    }
end

-- ========== GET ITEM EMOTION EFFECT ==========
function ItemSystem:GetEmotionEffect(itemID)
    local item = self.ItemDatabase[itemID]
    
    if not item or not item.Emotion then
        return nil
    end

    return Constants.EmotionEffects[item.Emotion]
end

-- ========== CLEANUP EXPIRED ITEMS ==========
function ItemSystem:CleanupExpiredItems()
    local now = tick()
    local expiredItems = {}

    for id, item in pairs(self.ItemDatabase) do
        if (now - item.SpawnedAt) > Config.Items.ItemLifetime then
            table.insert(expiredItems, id)
        end
    end

    for _, id in pairs(expiredItems) do
        self.ItemDatabase[id] = nil
        if Config.Debug then
            print("[ItemSystem] Item expired and removed: " .. id)
        end
    end
end

-- ========== SPAWN RANDOM ITEMS PERIODICALLY ==========
function ItemSystem:StartRandomSpawning()
    spawn(function()
        while true do
            wait(Config.Items.SpawnCooldown)
            
            if #self.Items < Config.Items.MaxItemsInWorld then
                -- Spawn di area random
                local randomArea = math.random(1, #Config.Areas)
                local randomPos = Vector3.new(
                    math.random(-Config.World.MapSize/2, Config.World.MapSize/2),
                    50,
                    math.random(-Config.World.MapSize/2, Config.World.MapSize/2)
                )
                
                self:SpawnRandomItem(randomPos)
            end

            self:CleanupExpiredItems()
        end
    end)
end

-- ========== INITIALIZE ==========
function ItemSystem:Initialize()
    self:StartRandomSpawning()
    if Config.Debug then
        print("[ItemSystem] Initialized with " .. #self.ItemTemplates .. " item templates")
    end
end

return ItemSystem
