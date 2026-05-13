--[[
    GAMEMANAGER.LUA
    Script utama yang mengelola dan menginisialisasi semua sistem game
    
    Place this script in: ServerScriptService > GameManager
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

-- Import semua systems
local ItemSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemSystem"))
local NPCSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCSystem"))
local MemoryEchoSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("MemoryEchoSystem"))
local TimelineSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("TimelineSystem"))
local DreamWorldSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("DreamWorldSystem"))
local ReputationSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("ReputationSystem"))
local SkillTreeSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("SkillTreeSystem"))
local EventSystem = require(game:GetService("ReplicatedStorage"):WaitForChild("EventSystem"))

local GameManager = {}
GameManager.Systems = {}

-- Import generators
local WorldGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("WorldGenerator"))
local NPCGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("NPCGenerator"))
local ItemGenerator = require(game:GetService("ReplicatedStorage"):WaitForChild("ItemGenerator"))

-- ========== INITIALIZE GAME ==========
function GameManager:InitializeGame()
    print("🎮 [" .. Config.GameName .. "] Starting initialization...")
    
    -- Initialize all systems
    ItemSystem:Initialize()
    NPCSystem:Initialize()
    MemoryEchoSystem:Initialize()
    TimelineSystem:Initialize()
    DreamWorldSystem:Initialize()
    ReputationSystem:Initialize()
    SkillTreeSystem:Initialize()
    EventSystem:Initialize()
    
    -- Initialize generators
    WorldGenerator:Initialize()
    NPCGenerator:Initialize()
    ItemGenerator:Initialize()
    
    print("✅ All systems initialized successfully!")
    
    self.Systems = {
        ItemSystem = ItemSystem,
        NPCSystem = NPCSystem,
        MemoryEchoSystem = MemoryEchoSystem,
        TimelineSystem = TimelineSystem,
        DreamWorldSystem = DreamWorldSystem,
        ReputationSystem = ReputationSystem,
        SkillTreeSystem = SkillTreeSystem,
        EventSystem = EventSystem,
    }
end

-- ========== PLAYER JOIN ==========
function GameManager:OnPlayerJoin(player)
    print("👤 Player joined: " .. player.Name)
    
    -- Initialize player data
    ReputationSystem:InitializePlayer(player)
    SkillTreeSystem:InitializePlayerSkills(player)
    
    -- Setup player character
    player.CharacterAdded:Connect(function(character)
        self:OnCharacterSpawn(player, character)
    end)
    
    if player.Character then
        self:OnCharacterSpawn(player, player.Character)
    end
end

-- ========== CHARACTER SPAWN ==========
function GameManager:OnCharacterSpawn(player, character)
    print("👕 Character spawned for: " .. player.Name)
    
    local humanoid = character:WaitForChild("Humanoid")
    local rootPart = character:WaitForChild("HumanoidRootPart")
    
    -- Setup UI
    local UIManager = require(game:GetService("ReplicatedStorage"):WaitForChild("UIManager"))
    UIManager:Initialize(player)
    
    -- Setup player with initial movement speed
    humanoid.WalkSpeed = Config.Player.DefaultWalkSpeed
    humanoid.JumpPower = Config.Player.JumpPower
end

-- ========== PLAYER LEAVE ==========
function GameManager:OnPlayerLeave(player)
    print("👋 Player left: " .. player.Name)
    
    -- Save player data here
end

-- ========== DEBUG COMMANDS ==========
function GameManager:ProcessCommand(player, command)
    if not Config.Debug then
        return
    end
    
    local parts = string.split(command, " ")
    local cmd = parts[1]
    
    if cmd == "additem" then
        -- spawn random item
        ItemSystem:SpawnRandomItem(Vector3.new(0, 50, 0))
        print("Item spawned")
    elseif cmd == "addrep" then
        local amount = tonumber(parts[2]) or 50
        ReputationSystem:AddReputation(player, amount, "Debug command")
        print("Reputation added: " .. amount)
    elseif cmd == "event" then
        local eventID = parts[2] or "festival"
        EventSystem:TriggerEvent(eventID)
        print("Event triggered: " .. eventID)
    end
end

-- ========== MAIN ==========
print("\n" .. string.rep("=", 50))
print("🎮 " .. Config.GameName .. " v" .. Config.Version)
print(string.rep("=", 50) .. "\n")

GameManager:InitializeGame()

-- Generate world
print("\n🌍 Starting world generation...\n")
wait(0.5)
WorldGenerator:AutoGenerateWorld()

-- Connect player events
game.Players.PlayerAdded:Connect(function(player)
    GameManager:OnPlayerJoin(player)
end)

game.Players.PlayerRemoving:Connect(function(player)
    GameManager:OnPlayerLeave(player)
end)

-- Chat command processor (optional)
if Config.Debug then
    game.Players.PlayerAdded:Connect(function(player)
        player.Chatted:Connect(function(message)
            if message:sub(1, 1) == "/" then
                GameManager:ProcessCommand(player, message:sub(2))
            end
        end)
    end)
end

print("\n✨ Game is ready! Players can join now.\n")

return GameManager
