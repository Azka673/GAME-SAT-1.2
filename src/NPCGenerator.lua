--[[
    NPCGENERATOR.LUA
    Script untuk generate dan spawn NPC dengan model & properties
    Place this in: ReplicatedStorage > NPCGenerator
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local NPCGenerator = {}
NPCGenerator.SpawnedNPCs = {}

-- ========== NPC MODEL PREFAB ==========
function NPCGenerator:CreateNPCModel(npcData, position)
    local npcFolder = Instance.new("Folder")
    npcFolder.Name = npcData.Name .. "_" .. tick()
    
    -- Body (head + torso)
    local head = Instance.new("Part")
    head.Name = "Head"
    head.Shape = Enum.PartType.Ball
    head.Size = Vector3.new(1, 1, 1)
    head.BrickColor = BrickColor.new("Pastel brown")
    head.CanCollide = true
    head.TopSurface = Enum.SurfaceType.Smooth
    head.BottomSurface = Enum.SurfaceType.Smooth
    head.Parent = npcFolder
    
    local torso = Instance.new("Part")
    torso.Name = "Torso"
    torso.Shape = Enum.PartType.Block
    torso.Size = Vector3.new(1, 2, 1)
    torso.BrickColor = BrickColor.new("Medium blue")
    torso.CanCollide = true
    torso.TopSurface = Enum.SurfaceType.Smooth
    torso.BottomSurface = Enum.SurfaceType.Smooth
    torso.Parent = npcFolder
    
    local leftArm = Instance.new("Part")
    leftArm.Name = "LeftArm"
    leftArm.Shape = Enum.PartType.Block
    leftArm.Size = Vector3.new(0.5, 1.5, 0.5)
    leftArm.BrickColor = BrickColor.new("Pastel brown")
    leftArm.CanCollide = false
    leftArm.Parent = npcFolder
    
    local rightArm = Instance.new("Part")
    rightArm.Name = "RightArm"
    rightArm.Shape = Enum.PartType.Block
    rightArm.Size = Vector3.new(0.5, 1.5, 0.5)
    rightArm.BrickColor = BrickColor.new("Pastel brown")
    rightArm.CanCollide = false
    rightArm.Parent = npcFolder
    
    -- Humanoid
    local humanoid = Instance.new("Humanoid")
    humanoid.Parent = npcFolder
    
    -- Position
    torso.Position = position + Vector3.new(0, 3, 0)
    head.Position = torso.Position + Vector3.new(0, 1.5, 0)
    leftArm.Position = torso.Position + Vector3.new(-1, 0, 0)
    rightArm.Position = torso.Position + Vector3.new(1, 0, 0)
    
    -- Welds
    local headWeld = Instance.new("Weld")
    headWeld.Part0 = torso
    headWeld.Part1 = head
    headWeld.C0 = CFrame.new(0, 1.5, 0)
    headWeld.Parent = torso
    
    local leftArmWeld = Instance.new("Weld")
    leftArmWeld.Part0 = torso
    leftArmWeld.Part1 = leftArm
    leftArmWeld.C0 = CFrame.new(-1, 0, 0)
    leftArmWeld.Parent = torso
    
    local rightArmWeld = Instance.new("Weld")
    rightArmWeld.Part0 = torso
    rightArmWeld.Part1 = rightArm
    rightArmWeld.C0 = CFrame.new(1, 0, 0)
    rightArmWeld.Parent = torso
    
    npcFolder.Parent = workspace
    
    return npcFolder, torso
end

-- ========== COLORIZE NPC ==========
function NPCGenerator:ColorizeNPC(npcModel, npcData)
    local colorMap = {
        kid = {head = BrickColor.new("Pastel yellow"), torso = BrickColor.new("Bright yellow")},
        businessman = {head = BrickColor.new("Pastel brown"), torso = BrickColor.new("Black")},
        merchant = {head = BrickColor.new("Pastel brown"), torso = BrickColor.new("Bright green")},
        elderly = {head = BrickColor.new("Light gray"), torso = BrickColor.new("Light gray")},
        monster = {head = BrickColor.new("Dark red"), torso = BrickColor.new("Maroon")},
        spirit = {head = BrickColor.new("Institutional white"), torso = BrickColor.new("Institutional white")},
    }
    
    local color = colorMap[npcData.Personality] or colorMap.kid
    
    if npcModel:FindFirstChild("Head") then
        npcModel.Head.BrickColor = color.head
    end
    if npcModel:FindFirstChild("Torso") then
        npcModel.Torso.BrickColor = color.torso
    end
end

-- ========== ADD NPC LABEL ==========
function NPCGenerator:AddNPCLabel(npcModel, npcData)
    local head = npcModel:FindFirstChild("Head")
    if not head then return end
    
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(4, 0, 2, 0)
    billboard.MaxDistance = 100
    billboard.Parent = head
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 0.3
    textLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.Text = npcData.Name
    textLabel.TextScaled = true
    textLabel.Font = Enum.Font.GothamBold
    textLabel.Parent = billboard
    
    -- Reputation indicator color
    if npcData.ReputationRequired then
        textLabel.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
    end
end

-- ========== GENERATE NPC COMPLETE ==========
function NPCGenerator:GenerateNPC(npcTemplate, position)
    -- Create model
    local npcModel, torso = self:CreateNPCModel(npcTemplate, position)
    
    -- Colorize based on personality
    self:ColorizeNPC(npcModel, npcTemplate)
    
    -- Add name label
    self:AddNPCLabel(npcModel, npcTemplate)
    
    -- Add detection area
    local detectionArea = Instance.new("Part")
    detectionArea.Name = "DetectionArea"
    detectionArea.Shape = Enum.PartType.Ball
    detectionArea.Size = Vector3.new(Config.NPC.ConversationDistance, Config.NPC.ConversationDistance, Config.NPC.ConversationDistance)
    detectionArea.CanCollide = false
    detectionArea.Transparency = 1
    detectionArea.Position = torso.Position
    detectionArea.Parent = npcModel
    
    local touchConnection
    touchConnection = detectionArea.Touched:Connect(function(hit)
        if hit.Parent:FindFirstChild("Humanoid") then
            local player = game.Players:GetPlayerFromCharacter(hit.Parent)
            if player then
                if Config.Debug then
                    print("[NPCGenerator] Player detected near: " .. npcTemplate.Name)
                end
            end
        end
    end)
    
    -- Store NPC data
    local npcInstance = {
        Model = npcModel,
        Torso = torso,
        Template = npcTemplate,
        Humanoid = npcModel:FindFirstChild("Humanoid"),
        Position = position,
        Data = {
            IsMoving = false,
            CurrentActivity = "idle",
            Mood = "neutral",
            LostItems = {},
            OwnedItems = {},
        }
    }
    
    table.insert(self.SpawnedNPCs, npcInstance)
    
    if Config.Debug then
        print("[NPCGenerator] NPC spawned: " .. npcTemplate.Name)
    end
    
    return npcInstance
end

-- ========== MOVE NPC ==========
function NPCGenerator:MoveNPC(npcInstance, targetPosition)
    local currentPos = npcInstance.Torso.Position
    local direction = (targetPosition - currentPos).Unit
    local moveDistance = 0.5
    
    npcInstance.Torso.Velocity = direction * moveDistance
    npcInstance.Data.IsMoving = true
    
    if (npcInstance.Torso.Position - targetPosition).Magnitude < 5 then
        npcInstance.Data.IsMoving = false
        npcInstance.Torso.Velocity = Vector3.new(0, 0, 0)
    end
end

-- ========== ANIMATE NPC ==========
function NPCGenerator:AnimateNPC(npcInstance, animationType)
    local torso = npcInstance.Torso
    
    if animationType == "wave" then
        local rightArm = npcInstance.Model:FindFirstChild("RightArm")
        if rightArm then
            for i = 1, 3 do
                rightArm.Rotation = rightArm.Rotation + Vector3.new(0, 0, 30)
                wait(0.1)
                rightArm.Rotation = rightArm.Rotation - Vector3.new(0, 0, 30)
                wait(0.1)
            end
        end
    elseif animationType == "nod" then
        local head = npcInstance.Model:FindFirstChild("Head")
        if head then
            for i = 1, 2 do
                head.Rotation = head.Rotation + Vector3.new(20, 0, 0)
                wait(0.1)
                head.Rotation = head.Rotation - Vector3.new(20, 0, 0)
                wait(0.1)
            end
        end
    elseif animationType == "idle" then
        -- Breathing animation
        local humanoid = npcInstance.Humanoid
        if humanoid then
            humanoid.WalkSpeed = 0
        end
    end
end

-- ========== NPC PATROL ==========
function NPCGenerator:PatrolNPC(npcInstance, waypoints, speed)
    spawn(function()
        local currentWaypoint = 1
        
        while npcInstance.Model.Parent do
            local waypoint = waypoints[currentWaypoint]
            
            if waypoint then
                self:MoveNPC(npcInstance, waypoint)
                wait(0.1)
                
                if (npcInstance.Torso.Position - waypoint).Magnitude < 5 then
                    currentWaypoint = currentWaypoint + 1
                    if currentWaypoint > #waypoints then
                        currentWaypoint = 1
                    end
                    wait(1)  -- Pause at waypoint
                end
            end
        end
    end)
end

-- ========== SPAWN MULTIPLE NPCS ==========
function NPCGenerator:SpawnNPCsInArea(area, count, position)
    local NPCSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCSystem"))
    
    for i = 1, count do
        local randomTemplate = NPCSystem.NPCTemplates[math.random(1, #NPCSystem.NPCTemplates)]
        
        local randomOffset = Vector3.new(
            math.random(-30, 30),
            0,
            math.random(-30, 30)
        )
        
        self:GenerateNPC(randomTemplate, position + randomOffset)
    end
    
    if Config.Debug then
        print("[NPCGenerator] Spawned " .. count .. " NPCs in area: " .. area)
    end
end

-- ========== INITIALIZE ==========
function NPCGenerator:Initialize()
    if Config.Debug then
        print("[NPCGenerator] Initialized")
    end
end

return NPCGenerator
