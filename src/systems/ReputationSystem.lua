--[[
    REPUTATIONSYSTEM.LUA
    Sistem untuk mengelola reputasi player, reward, dan consequence
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local ReputationSystem = {}
ReputationSystem.PlayerReputations = {}

-- ========== INITIALIZE PLAYER REPUTATION ==========
function ReputationSystem:InitializePlayer(player)
    if not self.PlayerReputations[player.UserId] then
        self.PlayerReputations[player.UserId] = {
            Player = player,
            UserID = player.UserId,
            Reputation = Config.Player.StartingReputation,
            Tier = self:CalculateTier(Config.Player.StartingReputation),
            QuestsCompleted = 0,
            QuestsFailed = 0,
            ItemsReturned = 0,
            WrongReturns = 0,
            CheatDetected = 0,
            Achievements = {},
        }
    end
    
    return self.PlayerReputations[player.UserId]
end

-- ========== ADD REPUTATION ==========
function ReputationSystem:AddReputation(player, amount, reason)
    local rep = self:InitializePlayer(player)
    
    rep.Reputation = rep.Reputation + amount
    rep.Tier = self:CalculateTier(rep.Reputation)

    if Config.Debug then
        print("[ReputationSystem] " .. player.Name .. " gained " .. amount .. " rep (" .. reason .. ")")
    end

    -- Check for achievements
    self:CheckAchievements(player)

    return rep
end

-- ========== REMOVE REPUTATION ==========
function ReputationSystem:RemoveReputation(player, amount, reason)
    local rep = self:InitializePlayer(player)
    
    rep.Reputation = rep.Reputation - amount
    rep.Tier = self:CalculateTier(rep.Reputation)

    if Config.Debug then
        print("[ReputationSystem] " .. player.Name .. " lost " .. amount .. " rep (" .. reason .. ")")
    end

    return rep
end

-- ========== CALCULATE TIER ==========
function ReputationSystem:CalculateTier(reputation)
    for tierName, tierData in pairs(Constants.ReputationTiers) do
        if reputation >= tierData.Min and reputation <= tierData.Max then
            return {Name = tierName, Title = tierData.Title, Min = tierData.Min, Max = tierData.Max}
        end
    end
    
    return {Name = "neutral", Title = "Neutral", Min = -100, Max = 100}
end

-- ========== QUEST COMPLETED ==========
function ReputationSystem:QuestCompleted(player, questID, questDifficulty)
    local rep = self:InitializePlayer(player)
    
    local baseReward = 50
    local difficultyMultiplier = questDifficulty or 1
    local totalRepReward = baseReward * difficultyMultiplier * Config.Reputation.DetailedInvestigation / 50

    self:AddReputation(player, totalRepReward, "Quest completed: " .. questID)
    
    rep.QuestsCompleted = rep.QuestsCompleted + 1

    return totalRepReward
end

-- ========== QUEST FAILED ==========
function ReputationSystem:QuestFailed(player, questID)
    local rep = self:InitializePlayer(player)
    
    rep.QuestsFailed = rep.QuestsFailed + 1
    
    return true
end

-- ========== ITEM RETURNED CORRECTLY ==========
function ReputationSystem:ItemReturnedCorrectly(player, itemID, wasInvestigated)
    local rep = self:InitializePlayer(player)
    
    local baseReward = Config.Reputation.HonestReturn
    
    -- Bonus jika investigasi detail
    if wasInvestigated then
        baseReward = baseReward + Config.Reputation.DetailedInvestigation
    end

    self:AddReputation(player, baseReward, "Item returned correctly")
    
    rep.ItemsReturned = rep.ItemsReturned + 1

    return baseReward
end

-- ========== ITEM RETURNED TO WRONG OWNER ==========
function ReputationSystem:ItemReturnedWrong(player, itemID, targetNPC)
    local rep = self:InitializePlayer(player)
    
    self:RemoveReputation(player, Config.Reputation.WrongOwnerReturn, "Wrong item owner")
    
    rep.WrongReturns = rep.WrongReturns + 1

    return Config.Reputation.WrongOwnerReturn
end

-- ========== CHEATING DETECTED ==========
function ReputationSystem:CheatingDetected(player, cheatType)
    local rep = self:InitializePlayer(player)
    
    self:RemoveReputation(player, Config.Reputation.CheatingReturn, "Cheating: " .. cheatType)
    
    rep.CheatDetected = rep.CheatDetected + 1

    -- If too many cheats, ban player
    if rep.CheatDetected >= 3 then
        self:BanPlayer(player)
    end

    return true
end

-- ========== BAN PLAYER ==========
function ReputationSystem:BanPlayer(player)
    -- Kick player from game
    player:Kick("Kamu telah dilarang karena banyak kecurangan!")
    
    if Config.Debug then
        print("[ReputationSystem] Player banned: " .. player.Name)
    end
end

-- ========== GET REPUTATION INFO ==========
function ReputationSystem:GetReputationInfo(player)
    return self:InitializePlayer(player)
end

-- ========== GET TIER BENEFITS ==========
function ReputationSystem:GetTierBenefits(tier)
    local benefits = {
        notorious = {
            ShopDiscount = -0.2, -- 20% markup
            QuestReward = 0.5, -- Half rewards
            InventoryLimit = 10,
            Perks = {"Chased by guards"},
        },
        disliked = {
            ShopDiscount = -0.1, -- 10% markup
            QuestReward = 0.75,
            InventoryLimit = 15,
            Perks = {"Merchants suspicious"},
        },
        neutral = {
            ShopDiscount = 0, -- Normal price
            QuestReward = 1.0,
            InventoryLimit = 20,
            Perks = {"Normal access"},
        },
        liked = {
            ShopDiscount = 0.1, -- 10% discount
            QuestReward = 1.2,
            InventoryLimit = 25,
            Perks = {"NPC helps you", "Quest hints"},
        },
        trusted = {
            ShopDiscount = 0.2, -- 20% discount
            QuestReward = 1.5,
            InventoryLimit = 30,
            Perks = {"VIP access", "Secret quests", "Free hints"},
        },
        legendary = {
            ShopDiscount = 0.3, -- 30% discount
            QuestReward = 2.0,
            InventoryLimit = 50,
            Perks = {"All areas open", "Special items", "Custom quests"},
        },
    }

    return benefits[tier.Name] or benefits.neutral
end

-- ========== CHECK ACHIEVEMENTS ==========
function ReputationSystem:CheckAchievements(player)
    local rep = self:InitializePlayer(player)

    local achievements = {
        FirstReturn = {Name = "Pertama Kali", Condition = rep.ItemsReturned >= 1},
        TenReturns = {Name = "Sepuluh Kali", Condition = rep.ItemsReturned >= 10},
        Trusted = {Name = "Dipercaya", Condition = rep.Reputation >= 500},
        Legendary = {Name = "Legendaris", Condition = rep.Reputation >= 1000},
        PerfectInvestigator = {Name = "Investigator Sempurna", Condition = rep.WrongReturns == 0 and rep.ItemsReturned >= 5},
    }

    for achID, ach in pairs(achievements) do
        if ach.Condition and not rep.Achievements[achID] then
            rep.Achievements[achID] = {
                ID = achID,
                Name = ach.Name,
                UnlockedAt = tick(),
            }
            
            if Config.Debug then
                print("[ReputationSystem] Achievement unlocked: " .. ach.Name .. " for " .. player.Name)
            end
        end
    end
end

-- ========== GET LEADERBOARD ==========
function ReputationSystem:GetLeaderboard(limit)
    local leaderboard = {}
    
    for userID, repData in pairs(self.PlayerReputations) do
        table.insert(leaderboard, {
            Name = repData.Player.Name,
            Reputation = repData.Reputation,
            Tier = repData.Tier.Title,
            ItemsReturned = repData.ItemsReturned,
        })
    end

    -- Sort by reputation (descending)
    table.sort(leaderboard, function(a, b)
        return a.Reputation > b.Reputation
    end)

    -- Return top X entries
    local result = {}
    for i = 1, math.min(limit or 10, #leaderboard) do
        table.insert(result, leaderboard[i])
    end

    return result
end

-- ========== INITIALIZE ==========
function ReputationSystem:Initialize()
    if Config.Debug then
        print("[ReputationSystem] Initialized")
    end
end

return ReputationSystem
