--[[
    WORLDGENERATOR.LUA
    Script untuk generate dan setup entire world dengan areas, NPCs, dan Items
    Place this in: ReplicatedStorage > WorldGenerator
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local WorldGenerator = {}
WorldGenerator.GeneratedAreas = {}

-- ========== WORLD AREAS DATA ==========
WorldGenerator.AreaTemplates = {
    {
        ID = "downtown",
        Name = "Downtown",
        Description = "Pusat kota modern",
        Position = Vector3.new(0, 0, 0),
        Size = 200,
        NPCCount = 5,
        ItemCount = 8,
        Color = Color3.fromRGB(100, 100, 100),
    },
    {
        ID = "market",
        Name = "Pasar Ramai",
        Description = "Pasar tradisional dengan pedagang",
        Position = Vector3.new(300, 0, 0),
        Size = 200,
        NPCCount = 8,
        ItemCount = 12,
        Color = Color3.fromRGB(200, 150, 100),
    },
    {
        ID = "school",
        Name = "Sekolah",
        Description = "Sekolah tempat anak-anak belajar",
        Position = Vector3.new(-300, 0, 0),
        Size = 180,
        NPCCount = 4,
        ItemCount = 6,
        Color = Color3.fromRGB(150, 100, 200),
    },
    {
        ID = "park",
        Name = "Taman Kota",
        Description = "Taman hijau dengan pohon",
        Position = Vector3.new(0, 0, 300),
        Size = 220,
        NPCCount = 3,
        ItemCount = 5,
        Color = Color3.fromRGB(100, 200, 100),
    },
    {
        ID = "alley",
        Name = "Gang Misterius",
        Description = "Gang gelap penuh misteri",
        Position = Vector3.new(-300, 0, 300),
        Size = 150,
        NPCCount = 2,
        ItemCount = 7,
        Color = Color3.fromRGB(80, 80, 100),
    },
    {
        ID = "subway",
        Name = "Stasiun Bawah Tanah",
        Description = "Stasiun kereta bawah tanah",
        Position = Vector3.new(300, -50, -300),
        Size = 200,
        NPCCount = 4,
        ItemCount = 9,
        Color = Color3.fromRGB(120, 120, 120),
    },
    {
        ID = "harbor",
        Name = "Pelabuhan",
        Description = "Pelabuhan dengan kapal",
        Position = Vector3.new(0, 0, -300),
        Size = 250,
        NPCCount = 5,
        ItemCount = 8,
        Color = Color3.fromRGB(100, 150, 200),
    },
    {
        ID = "forest",
        Name = "Hutan Pinggir Kota",
        Description = "Hutan dengan pohon besar",
        Position = Vector3.new(-300, 0, -300),
        Size = 300,
        NPCCount = 3,
        ItemCount = 10,
        Color = Color3.fromRGB(50, 150, 50),
    },
}

-- ========== CREATE AREA GROUND ==========
function WorldGenerator:CreateAreaGround(areaTemplate)
    local ground = Instance.new("Part")
    ground.Name = areaTemplate.Name .. "_Ground"
    ground.Shape = Enum.PartType.Block
    ground.Size = Vector3.new(areaTemplate.Size, 1, areaTemplate.Size)
    ground.BrickColor = BrickColor.new("Medium stone gray")
    ground.CanCollide = true
    ground.TopSurface = Enum.SurfaceType.Smooth
    ground.BottomSurface = Enum.SurfaceType.Smooth
    ground.Position = areaTemplate.Position + Vector3.new(0, -5, 0)
    ground.Parent = workspace
    
    return ground
end

-- ========== CREATE AREA BOUNDARY ==========
function WorldGenerator:CreateAreaBoundary(areaTemplate)
    local folder = Instance.new("Folder")
    folder.Name = areaTemplate.Name .. "_Boundary"
    
    local size = areaTemplate.Size
    local pos = areaTemplate.Position
    
    -- Wall 1 (North)
    local wall1 = Instance.new("Part")
    wall1.Name = "Wall_N"
    wall1.Shape = Enum.PartType.Block
    wall1.Size = Vector3.new(size, 8, 1)
    wall1.CanCollide = false
    wall1.Transparency = 0.8
    wall1.Position = pos + Vector3.new(0, 4, -size/2)
    wall1.Parent = folder
    
    -- Wall 2 (South)
    local wall2 = Instance.new("Part")
    wall2.Name = "Wall_S"
    wall2.Shape = Enum.PartType.Block
    wall2.Size = Vector3.new(size, 8, 1)
    wall2.CanCollide = false
    wall2.Transparency = 0.8
    wall2.Position = pos + Vector3.new(0, 4, size/2)
    wall2.Parent = folder
    
    -- Wall 3 (West)
    local wall3 = Instance.new("Part")
    wall3.Name = "Wall_W"
    wall3.Shape = Enum.PartType.Block
    wall3.Size = Vector3.new(1, 8, size)
    wall3.CanCollide = false
    wall3.Transparency = 0.8
    wall3.Position = pos + Vector3.new(-size/2, 4, 0)
    wall3.Parent = folder
    
    -- Wall 4 (East)
    local wall4 = Instance.new("Part")
    wall4.Name = "Wall_E"
    wall4.Shape = Enum.PartType.Block
    wall4.Size = Vector3.new(1, 8, size)
    wall4.CanCollide = false
    wall4.Transparency = 0.8
    wall4.Position = pos + Vector3.new(size/2, 4, 0)
    wall4.Parent = folder
    
    folder.Parent = workspace
    return folder
end

-- ========== CREATE AREA SIGN ==========
function WorldGenerator:CreateAreaSign(areaTemplate)
    local sign = Instance.new("Part")
    sign.Name = areaTemplate.Name .. "_Sign"
    sign.Shape = Enum.PartType.Block
    sign.Size = Vector3.new(2, 2, 0.5)
    sign.CanCollide = false
    sign.BrickColor = BrickColor.new("Dark stone gray")
    sign.Position = areaTemplate.Position + Vector3.new(-areaTemplate.Size/2 + 10, 8, -areaTemplate.Size/2 + 10)
    sign.Parent = workspace
    
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(4, 0, 2, 0)
    billboard.MaxDistance = 200
    billboard.Parent = sign
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundColor3 = areaTemplate.Color
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.Text = areaTemplate.Name
    textLabel.TextScaled = true
    textLabel.Font = Enum.Font.GothamBold
    textLabel.Parent = billboard
    
    return sign
end

-- ========== CREATE AREA DECORATIONS ==========
function WorldGenerator:CreateAreaDecorations(areaTemplate)
    local decorFolder = Instance.new("Folder")
    decorFolder.Name = areaTemplate.Name .. "_Decorations"
    
    -- Add some scattered decorative objects
    for i = 1, 3 do
        local decoration = Instance.new("Part")
        decoration.Name = "Decoration_" .. i
        decoration.Shape = Enum.PartType.Block
        decoration.Size = Vector3.new(math.random(2, 5), math.random(3, 8), math.random(2, 5))
        decoration.BrickColor = BrickColor.new("Medium stone gray")
        decoration.CanCollide = true
        decoration.Position = areaTemplate.Position + Vector3.new(
            math.random(-areaTemplate.Size/2 + 30, areaTemplate.Size/2 - 30),
            math.random(2, 5),
            math.random(-areaTemplate.Size/2 + 30, areaTemplate.Size/2 - 30)
        )
        decoration.Parent = decorFolder
    end
    
    decorFolder.Parent = workspace
    return decorFolder
end

-- ========== POPULATE AREA WITH NPCS ==========
function WorldGenerator:PopulateAreaWithNPCs(areaTemplate)
    local NPCGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCGenerator"))
    
    for i = 1, areaTemplate.NPCCount do
        local randomOffset = Vector3.new(
            math.random(-areaTemplate.Size/2 + 50, areaTemplate.Size/2 - 50),
            0,
            math.random(-areaTemplate.Size/2 + 50, areaTemplate.Size/2 - 50)
        )
        
        local NPCSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCSystem"))
        local randomTemplate = NPCSystem.NPCTemplates[math.random(1, #NPCSystem.NPCTemplates)]
        
        NPCGenerator:GenerateNPC(randomTemplate, areaTemplate.Position + randomOffset)
    end
    
    if Config.Debug then
        print("[WorldGenerator] Populated " .. areaTemplate.Name .. " with " .. areaTemplate.NPCCount .. " NPCs")
    end
end

-- ========== POPULATE AREA WITH ITEMS ==========
function WorldGenerator:PopulateAreaWithItems(areaTemplate)
    local ItemGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemGenerator"))
    
    ItemGenerator:SpawnItemsInArea(
        areaTemplate.Name,
        areaTemplate.ItemCount,
        areaTemplate.Position,
        areaTemplate.Size / 2
    )
    
    if Config.Debug then
        print("[WorldGenerator] Populated " .. areaTemplate.Name .. " with " .. areaTemplate.ItemCount .. " items")
    end
end

-- ========== GENERATE SINGLE AREA ==========
function WorldGenerator:GenerateArea(areaTemplate)
    if Config.Debug then
        print("[WorldGenerator] Generating area: " .. areaTemplate.Name)
    end
    
    local areaFolder = Instance.new("Folder")
    areaFolder.Name = areaTemplate.Name
    areaFolder.Parent = workspace
    
    -- Create ground
    local ground = self:CreateAreaGround(areaTemplate)
    ground.Parent = areaFolder
    
    -- Create boundaries
    local boundary = self:CreateAreaBoundary(areaTemplate)
    boundary.Parent = areaFolder
    
    -- Create sign
    local sign = self:CreateAreaSign(areaTemplate)
    sign.Parent = areaFolder
    
    -- Create decorations
    local decorations = self:CreateAreaDecorations(areaTemplate)
    decorations.Parent = areaFolder
    
    -- Populate with NPCs
    self:PopulateAreaWithNPCs(areaTemplate)
    
    -- Populate with items
    self:PopulateAreaWithItems(areaTemplate)
    
    table.insert(self.GeneratedAreas, {
        Folder = areaFolder,
        Template = areaTemplate,
        Ground = ground,
        Boundary = boundary,
    })
    
    if Config.Debug then
        print("[WorldGenerator] Area generated successfully: " .. areaTemplate.Name)
    end
end

-- ========== GENERATE ENTIRE WORLD ==========
function WorldGenerator:GenerateCompleteWorld()
    print("\n" .. string.rep("=", 50))
    print("🌍 [WorldGenerator] Generating complete world...")
    print(string.rep("=", 50) .. "\n")
    
    local startTime = tick()
    
    -- Generate all areas
    for _, areaTemplate in pairs(self.AreaTemplates) do
        self:GenerateArea(areaTemplate)
        wait(0.1)  -- Slight delay between areas
    end
    
    local elapsed = tick() - startTime
    
    print("\n" .. string.rep("=", 50))
    print("✅ [WorldGenerator] World generation complete!")
    print("📊 Areas generated: " .. #self.GeneratedAreas)
    print("⏱️ Time taken: " .. string.format("%.2f", elapsed) .. " seconds")
    print(string.rep("=", 50) .. "\n")
end

-- ========== CREATE SPAWN POINT ==========
function WorldGenerator:CreateSpawnPoint()
    local spawnPart = Instance.new("Part")
    spawnPart.Name = "SpawnPoint"
    spawnPart.Shape = Enum.PartType.Block
    spawnPart.Size = Vector3.new(10, 1, 10)
    spawnPart.BrickColor = BrickColor.new("Bright green")
    spawnPart.CanCollide = true
    spawnPart.Position = Vector3.new(0, 0, 0)
    spawnPart.Parent = workspace
    
    -- Add label
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(5, 0, 2, 0)
    billboard.MaxDistance = 200
    billboard.Parent = spawnPart
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 0.3
    textLabel.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.Text = "🎮 Welcome to Echo Worlds!"
    textLabel.TextScaled = true
    textLabel.Font = Enum.Font.GothamBold
    textLabel.Parent = billboard
    
    return spawnPart
end

-- ========== CREATE SKYBOX ==========
function WorldGenerator:CreateSkybox()
    local lighting = game:GetService("Lighting")
    
    -- Set ambient light
    lighting.Ambient = Color3.fromRGB(200, 200, 200)
    lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
    lighting.Brightness = 1
    
    -- Set time
    lighting.ClockTime = 15  -- 3 PM
    
    -- Add sky
    local sky = Instance.new("Sky")
    sky.Parent = lighting
    sky.SkyboxBk = "rbxasset://textures/sky/clouds_bk.png"
    sky.SkyboxDn = "rbxasset://textures/sky/clouds_dn.png"
    sky.SkyboxFt = "rbxasset://textures/sky/clouds_ft.png"
    sky.SkyboxLf = "rbxasset://textures/sky/clouds_lf.png"
    sky.SkyboxRt = "rbxasset://textures/sky/clouds_rt.png"
    sky.SkyboxUp = "rbxasset://textures/sky/clouds_up.png"
end

-- ========== CREATE TELEPORT GATES (Between areas) ==========
function WorldGenerator:CreateTeleportGates()
    local gateFolder = Instance.new("Folder")
    gateFolder.Name = "TeleportGates"
    
    -- Create connection between downtown and market
    local gate1 = Instance.new("Part")
    gate1.Name = "Gate_Downtown_Market"
    gate1.Shape = Enum.PartType.Block
    gate1.Size = Vector3.new(3, 6, 1)
    gate1.BrickColor = BrickColor.new("Cyan")
    gate1.Material = Enum.Material.Neon
    gate1.CanCollide = false
    gate1.Transparency = 0.5
    gate1.Position = Vector3.new(150, 3, 0)
    gate1.Parent = gateFolder
    
    local gate2 = Instance.new("Part")
    gate2.Name = "Gate_Market_Downtown"
    gate2.Shape = Enum.PartType.Block
    gate2.Size = Vector3.new(3, 6, 1)
    gate2.BrickColor = BrickColor.new("Cyan")
    gate2.Material = Enum.Material.Neon
    gate2.CanCollide = false
    gate2.Transparency = 0.5
    gate2.Position = Vector3.new(250, 3, 0)
    gate2.Parent = gateFolder
    
    gateFolder.Parent = workspace
    return gateFolder
end

-- ========== SETUP ENVIRONMENTAL SOUNDS ==========
function WorldGenerator:SetupAmbientSounds()
    local ambientFolder = Instance.new("Folder")
    ambientFolder.Name = "AmbientSounds"
    
    -- City ambience
    local citySound = Instance.new("Sound")
    citySound.Name = "CityAmbience"
    citySound.SoundId = "rbxassetid://0"  -- Placeholder
    citySound.Volume = 0.3
    citySound.Looped = true
    citySound.Parent = ambientFolder
    -- citySound:Play()
    
    ambientFolder.Parent = workspace
end

-- ========== INITIALIZE ==========
function WorldGenerator:Initialize()
    if Config.Debug then
        print("[WorldGenerator] Initializing...")
    end
end

-- ========== AUTO-GENERATE ON LOAD ==========
function WorldGenerator:AutoGenerateWorld()
    self:Initialize()
    self:CreateSpawnPoint()
    self:CreateSkybox()
    self:GenerateCompleteWorld()
    self:CreateTeleportGates()
    self:SetupAmbientSounds()
end

return WorldGenerator
