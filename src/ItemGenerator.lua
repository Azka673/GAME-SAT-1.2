--[[
    ITEMGENERATOR.LUA
    Script untuk generate dan spawn Items dengan model 3D dari script
    Place this in: ReplicatedStorage > ItemGenerator
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local ItemGenerator = {}
ItemGenerator.SpawnedItems = {}

-- ========== ITEM MODEL FACTORY ==========

-- Create generic box item
function ItemGenerator:CreateBoxItem(itemData, position)
    local item = Instance.new("Part")
    item.Name = itemData.Name
    item.Shape = Enum.PartType.Block
    item.Size = Vector3.new(0.5, 0.5, 0.5)
    item.CanCollide = true
    item.TopSurface = Enum.SurfaceType.Smooth
    item.BottomSurface = Enum.SurfaceType.Smooth
    item.Position = position
    
    -- Color based on rarity
    item.BrickColor = self:GetRarityColor(itemData.Type)
    
    item.Parent = workspace
    return item
end

-- Create sphere item (ball)
function ItemGenerator:CreateSphereItem(itemData, position)
    local item = Instance.new("Part")
    item.Name = itemData.Name
    item.Shape = Enum.PartType.Ball
    item.Size = Vector3.new(0.4, 0.4, 0.4)
    item.CanCollide = true
    item.TopSurface = Enum.SurfaceType.Smooth
    item.BottomSurface = Enum.SurfaceType.Smooth
    item.Position = position
    
    item.BrickColor = self:GetRarityColor(itemData.Type)
    
    item.Parent = workspace
    return item
end

-- Create cylinder item
function ItemGenerator:CreateCylinderItem(itemData, position)
    local item = Instance.new("Part")
    item.Name = itemData.Name
    item.Shape = Enum.PartType.Block
    item.Size = Vector3.new(0.3, 1, 0.3)
    item.CanCollide = true
    item.TopSurface = Enum.SurfaceType.Smooth
    item.BottomSurface = Enum.SurfaceType.Smooth
    item.Position = position
    item.Rotation = Vector3.new(90, 0, 0)
    
    item.BrickColor = self:GetRarityColor(itemData.Type)
    
    item.Parent = workspace
    return item
end

-- Create pyramid/complex shape
function ItemGenerator:CreateComplexItem(itemData, position)
    local container = Instance.new("Folder")
    container.Name = itemData.Name
    
    -- Main part
    local main = Instance.new("Part")
    main.Name = "Main"
    main.Shape = Enum.PartType.Block
    main.Size = Vector3.new(0.6, 0.6, 0.6)
    main.CanCollide = true
    main.Position = position
    main.BrickColor = self:GetRarityColor(itemData.Type)
    main.Parent = container
    
    -- Detail 1
    local detail1 = Instance.new("Part")
    detail1.Name = "Detail1"
    detail1.Shape = Enum.PartType.Ball
    detail1.Size = Vector3.new(0.2, 0.2, 0.2)
    detail1.CanCollide = false
    detail1.Position = position + Vector3.new(0.3, 0.3, 0)
    detail1.BrickColor = BrickColor.new("Bright yellow")
    detail1.Parent = container
    
    -- Detail 2
    local detail2 = Instance.new("Part")
    detail2.Name = "Detail2"
    detail2.Shape = Enum.PartType.Ball
    detail2.Size = Vector3.new(0.15, 0.15, 0.15)
    detail2.CanCollide = false
    detail2.Position = position + Vector3.new(-0.3, 0.3, 0)
    detail2.BrickColor = BrickColor.new("Bright yellow")
    detail2.Parent = container
    
    container.Parent = workspace
    return main
end

-- ========== GET RARITY COLOR ==========
function ItemGenerator:GetRarityColor(rarity)
    local colorMap = {
        [Constants.Rarity.COMMON] = BrickColor.new("Medium stone gray"),
        [Constants.Rarity.UNCOMMON] = BrickColor.new("Bright green"),
        [Constants.Rarity.RARE] = BrickColor.new("Bright blue"),
        [Constants.Rarity.EPIC] = BrickColor.new("Magenta"),
        [Constants.Rarity.LEGENDARY] = BrickColor.new("Bright yellow"),
    }
    
    return colorMap[rarity] or BrickColor.new("Medium stone gray")
end

-- ========== ADD ITEM EFFECTS ==========
function ItemGenerator:AddItemEffects(itemModel, itemData)
    -- Add glow for rare items
    if itemData.Type >= Constants.Rarity.RARE then
        itemModel.TopSurface = Enum.SurfaceType.Neon
        itemModel.BottomSurface = Enum.SurfaceType.Neon
    end
    
    -- Emit light for legendary
    if itemData.Type == Constants.Rarity.LEGENDARY then
        local light = Instance.new("PointLight")
        light.Brightness = 2
        light.Range = 15
        light.Color = Color3.fromRGB(255, 200, 0)
        light.Parent = itemModel
    end
    
    -- Add spinning animation for emotional items
    if itemData.ItemType == "emotional" or itemData.ItemType == "supernatural" then
        spawn(function()
            while itemModel.Parent do
                itemModel.Rotation = itemModel.Rotation + Vector3.new(0, 2, 0)
                wait(0.05)
            end
        end)
    end
end

-- ========== ADD ITEM LABEL ==========
function ItemGenerator:AddItemLabel(itemModel, itemData)
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(3, 0, 1.5, 0)
    billboard.MaxDistance = 100
    billboard.Parent = itemModel
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 0.2
    textLabel.BackgroundColor3 = Color3.new(0, 0, 0)
    textLabel.TextColor3 = Color3.new(1, 1, 1)
    textLabel.Text = itemData.Name
    textLabel.TextScaled = true
    textLabel.Font = Enum.Font.Gotham
    textLabel.Parent = billboard
    
    -- Icon untuk type
    local typeLabel = Instance.new("TextLabel")
    typeLabel.Size = UDim2.new(0.3, 0, 0.3, 0)
    typeLabel.Position = UDim2.new(0.7, 0, 0, 0)
    typeLabel.BackgroundColor3 = Constants.RarityColors[itemData.Type] or Color3.new(0.5, 0.5, 0.5)
    typeLabel.Text = ""
    typeLabel.Parent = billboard
end

-- ========== CHOOSE ITEM MODEL ==========
function ItemGenerator:ChooseItemModel(itemData, position)
    local modelType = itemData.ModelType or "box"
    
    if modelType == "box" then
        return self:CreateBoxItem(itemData, position)
    elseif modelType == "sphere" then
        return self:CreateSphereItem(itemData, position)
    elseif modelType == "cylinder" then
        return self:CreateCylinderItem(itemData, position)
    else
        return self:CreateComplexItem(itemData, position)
    end
end

-- ========== GENERATE ITEM COMPLETE ==========
function ItemGenerator:GenerateItem(itemTemplate, position)
    -- Create model
    local itemModel = self:ChooseItemModel(itemTemplate, position)
    
    if not itemModel then
        return nil
    end
    
    -- Add effects
    self:AddItemEffects(itemModel, itemTemplate)
    
    -- Add label
    self:AddItemLabel(itemModel, itemTemplate)
    
    -- Add detection hitbox
    if not itemModel.Parent:FindFirstChild("Hitbox") then
        local hitbox = Instance.new("Part")
        hitbox.Name = "Hitbox"
        hitbox.Shape = Enum.PartType.Ball
        hitbox.Size = Vector3.new(1.5, 1.5, 1.5)
        hitbox.CanCollide = false
        hitbox.Transparency = 1
        hitbox.Position = itemModel.Position
        
        local weld = Instance.new("Weld")
        weld.Part0 = itemModel
        weld.Part1 = hitbox
        weld.Parent = itemModel
        
        hitbox.Parent = itemModel.Parent
    end
    
    -- Tag item
    itemModel:AddTag("LostItem")
    itemModel.CustomProperties = {
        ItemID = itemTemplate.ID,
        ItemName = itemTemplate.Name,
        ItemType = itemTemplate.ItemType,
        Rarity = itemTemplate.Type,
        Emotion = itemTemplate.Emotion,
        Value = itemTemplate.Value,
    }
    
    if Config.Debug then
        print("[ItemGenerator] Item generated: " .. itemTemplate.Name)
    end
    
    return itemModel
end

-- ========== FLOAT ITEM ANIMATION ==========
function ItemGenerator:FloatItem(itemModel, speed)
    speed = speed or 1
    
    spawn(function()
        local originalPos = itemModel.Position
        local time = 0
        
        while itemModel.Parent do
            time = time + 0.02
            local floatAmount = math.sin(time * speed) * 0.3
            itemModel.Position = originalPos + Vector3.new(0, floatAmount, 0)
            wait(0.02)
        end
    end)
end

-- ========== SPAWN MULTIPLE ITEMS ==========
function ItemGenerator:SpawnItemsInArea(areaName, count, centerPosition, radius)
    local ItemSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemSystem"))
    
    for i = 1, count do
        local randomTemplate = ItemSystem.ItemTemplates[math.random(1, #ItemSystem.ItemTemplates)]
        
        -- Random position dalam radius
        local randomAngle = math.rad(math.random(0, 360))
        local randomDist = math.random(10, radius)
        local randomOffset = Vector3.new(
            math.cos(randomAngle) * randomDist,
            math.random(5, 15),
            math.sin(randomAngle) * randomDist
        )
        
        local itemModel = self:GenerateItem(randomTemplate, centerPosition + randomOffset)
        
        if itemModel then
            self:FloatItem(itemModel)
            table.insert(self.SpawnedItems, {
                Model = itemModel,
                Template = randomTemplate,
                Area = areaName,
                SpawnedAt = tick(),
            })
        end
    end
    
    if Config.Debug then
        print("[ItemGenerator] Spawned " .. count .. " items in area: " .. areaName)
    end
end

-- ========== CUSTOM ITEM TYPES ==========

-- Wallet item
function ItemGenerator:CreateWallet(position)
    local item = Instance.new("Part")
    item.Name = "Wallet"
    item.Shape = Enum.PartType.Block
    item.Size = Vector3.new(0.4, 0.2, 0.5)
    item.BrickColor = BrickColor.new("Dark red")
    item.CanCollide = true
    item.Position = position
    item.Parent = workspace
    
    -- Add detail
    local coin = Instance.new("Part")
    coin.Shape = Enum.PartType.Cylinder
    coin.Size = Vector3.new(0.1, 0.15, 0.15)
    coin.BrickColor = BrickColor.new("Bright yellow")
    coin.CanCollide = false
    coin.Position = item.Position + Vector3.new(0.1, 0.15, 0)
    coin.Parent = workspace
    
    return item
end

-- Phone item
function ItemGenerator:CreatePhone(position)
    local item = Instance.new("Part")
    item.Name = "Phone"
    item.Shape = Enum.PartType.Block
    item.Size = Vector3.new(0.3, 0.6, 0.15)
    item.BrickColor = BrickColor.new("Black")
    item.CanCollide = true
    item.Position = position
    
    -- Screen
    local screen = Instance.new("Part")
    screen.Shape = Enum.PartType.Block
    screen.Size = Vector3.new(0.25, 0.5, 0.02)
    screen.BrickColor = BrickColor.new("Cyan")
    screen.CanCollide = false
    screen.Position = position + Vector3.new(0, 0, 0.1)
    screen.Parent = workspace
    
    item.Parent = workspace
    return item
end

-- Photo item
function ItemGenerator:CreatePhoto(position)
    local item = Instance.new("Part")
    item.Name = "Photo"
    item.Shape = Enum.PartType.Block
    item.Size = Vector3.new(0.4, 0.5, 0.05)
    item.BrickColor = BrickColor.new("White")
    item.CanCollide = true
    item.Position = position
    
    -- Photo detail
    local detail = Instance.new("Part")
    detail.Shape = Enum.PartType.Block
    detail.Size = Vector3.new(0.3, 0.35, 0.03)
    detail.BrickColor = BrickColor.new("Medium stone gray")
    detail.CanCollide = false
    detail.Position = position + Vector3.new(0, 0, 0.04)
    detail.Parent = workspace
    
    item.Parent = workspace
    return item
end

-- Crystal item (supernatural)
function ItemGenerator:CreateCrystal(position)
    local item = Instance.new("Part")
    item.Name = "Crystal"
    item.Shape = Enum.PartType.Ball
    item.Size = Vector3.new(0.5, 0.5, 0.5)
    item.BrickColor = BrickColor.new("Magenta")
    item.Material = Enum.Material.Neon
    item.CanCollide = true
    item.Position = position
    
    -- Add light
    local light = Instance.new("PointLight")
    light.Color = Color3.fromRGB(200, 0, 255)
    light.Brightness = 2
    light.Range = 20
    light.Parent = item
    
    item.Parent = workspace
    
    -- Spinning animation
    spawn(function()
        while item.Parent do
            item.Rotation = item.Rotation + Vector3.new(1, 2, 1)
            wait(0.05)
        end
    end)
    
    return item
end

-- Briefcase item
function ItemGenerator:CreateBriefcase(position)
    local item = Instance.new("Part")
    item.Name = "Briefcase"
    item.Shape = Enum.PartType.Block
    item.Size = Vector3.new(0.6, 0.4, 0.2)
    item.BrickColor = BrickColor.new("Dark stone gray")
    item.CanCollide = true
    item.Position = position
    
    -- Handle
    local handle = Instance.new("Part")
    handle.Shape = Enum.PartType.Block
    handle.Size = Vector3.new(0.15, 0.3, 0.1)
    handle.BrickColor = BrickColor.new("Black")
    handle.CanCollide = false
    handle.Position = position + Vector3.new(0, 0.3, 0)
    handle.Parent = workspace
    
    item.Parent = workspace
    return item
end

-- ========== SPAWN CUSTOM ITEMS ==========
function ItemGenerator:SpawnCustomItem(itemType, position)
    if itemType == "wallet" then
        return self:CreateWallet(position)
    elseif itemType == "phone" then
        return self:CreatePhone(position)
    elseif itemType == "photo" then
        return self:CreatePhoto(position)
    elseif itemType == "crystal" then
        return self:CreateCrystal(position)
    elseif itemType == "briefcase" then
        return self:CreateBriefcase(position)
    end
    
    return nil
end

-- ========== CLEANUP ==========
function ItemGenerator:CleanupExpiredItems(lifetime)
    lifetime = lifetime or Config.Items.ItemLifetime
    local now = tick()
    
    for i = #self.SpawnedItems, 1, -1 do
        local item = self.SpawnedItems[i]
        if (now - item.SpawnedAt) > lifetime then
            if item.Model and item.Model.Parent then
                item.Model:Destroy()
            end
            table.remove(self.SpawnedItems, i)
        end
    end
end

-- ========== INITIALIZE ==========
function ItemGenerator:Initialize()
    -- Auto cleanup every minute
    spawn(function()
        while true do
            wait(60)
            self:CleanupExpiredItems()
        end
    end)
    
    if Config.Debug then
        print("[ItemGenerator] Initialized")
    end
end

return ItemGenerator
