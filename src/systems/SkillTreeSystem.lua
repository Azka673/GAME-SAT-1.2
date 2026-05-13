--[[
    SKILLTREESYSTEM.LUA
    Sistem untuk skill tree, progression, dan upgrade player abilities
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local SkillTreeSystem = {}
SkillTreeSystem.PlayerSkills = {}

-- ========== SKILL DEFINITIONS ==========
SkillTreeSystem.SkillTree = {
    Detective = {
        Name = "Detective",
        Description = "Tingkatkan kemampuan investigasi",
        Skills = {
            {
                ID = Constants.Skills.SCAN_CLUE,
                Name = "Scan Clue",
                Description = "Pindai petunjuk di sekeliling",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {50, 100, 150, 200, 250, 300, 350, 400, 450, 500},
                Benefit = "Deteksi clue dalam radius lebih besar",
            },
            {
                ID = Constants.Skills.SEE_TRACKS,
                Name = "Lihat Jejak",
                Description = "Lihat jejak tangan/footprint",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {75, 150, 225, 300, 375, 450, 525, 600, 675, 750},
                Benefit = "Bisa melihat jejak NPC",
            },
            {
                ID = Constants.Skills.FAST_ANALYSIS,
                Name = "Analisis Cepat",
                Description = "Analisis item lebih cepat",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {100, 200, 300, 400, 500, 600, 700, 800, 900, 1000},
                Benefit = "Kurangi waktu analisis 50%",
            },
        },
    },
    Courier = {
        Name = "Courier",
        Description = "Tingkatkan kecepatan dan stamina",
        Skills = {
            {
                ID = Constants.Skills.INCREASE_STAMINA,
                Name = "Stamina +",
                Description = "Tingkatkan stamina lari",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {50, 100, 150, 200, 250, 300, 350, 400, 450, 500},
                Benefit = "Tambah 10% stamina setiap level",
            },
            {
                ID = Constants.Skills.SPEED_BOOST,
                Name = "Speed Boost",
                Description = "Tingkatkan kecepatan sprint",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {75, 150, 225, 300, 375, 450, 525, 600, 675, 750},
                Benefit = "Tambah 5% sprint speed setiap level",
            },
            {
                ID = Constants.Skills.CARRY_MORE,
                Name = "Bawa Lebih Banyak",
                Description = "Tingkatkan kapasitas inventory",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {100, 200, 300, 400, 500, 600, 700, 800, 900, 1000},
                Benefit = "Tambah 2 slot inventory setiap level",
            },
        },
    },
    Tech = {
        Name = "Teknologi",
        Description = "Kemampuan teknologi dan gadget",
        Skills = {
            {
                ID = Constants.Skills.DRONE_SCANNER,
                Name = "Drone Scanner",
                Description = "Gunakan drone untuk scan area",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {150, 300, 450, 600, 750, 900, 1050, 1200, 1350, 1500},
                Benefit = "Unlock drone reconnaissance",
            },
            {
                ID = Constants.Skills.PORTAL_STABILIZER,
                Name = "Portal Stabilizer",
                Description = "Stabilkan portal untuk durasi lebih lama",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {200, 400, 600, 800, 1000, 1200, 1400, 1600, 1800, 2000},
                Benefit = "Portal durable +20% setiap level",
            },
            {
                ID = Constants.Skills.HACKING,
                Name = "Hacking",
                Description = "Hack sistem keamanan",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {200, 400, 600, 800, 1000, 1200, 1400, 1600, 1800, 2000},
                Benefit = "Unlock hacking minigame",
            },
        },
    },
    Spirit = {
        Name = "Spirit",
        Description = "Kemampuan supernatural",
        Skills = {
            {
                ID = Constants.Skills.SEE_SPIRITS,
                Name = "Lihat Roh",
                Description = "Bisa melihat roh dan spirit",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {150, 300, 450, 600, 750, 900, 1050, 1200, 1350, 1500},
                Benefit = "Spirit menjadi visible",
            },
            {
                ID = Constants.Skills.DREAM_EXTENSION,
                Name = "Dream Extension",
                Description = "Tambah durasi di dream world",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {100, 200, 300, 400, 500, 600, 700, 800, 900, 1000},
                Benefit = "Dream duration +10% setiap level",
            },
            {
                ID = Constants.Skills.CORRUPTION_RESIST,
                Name = "Corruption Resist",
                Description = "Tahan corruption effect",
                MaxLevel = Config.Skills.MaxSkillLevel,
                Cost = {250, 500, 750, 1000, 1250, 1500, 1750, 2000, 2250, 2500},
                Benefit = "Resistance +10% setiap level",
            },
        },
    },
}

-- ========== INITIALIZE PLAYER SKILLS ==========
function SkillTreeSystem:InitializePlayerSkills(player)
    if not self.PlayerSkills[player.UserId] then
        local skillLevels = {}
        
        for branch, branchData in pairs(self.SkillTree) do
            skillLevels[branch] = {}
            for _, skill in pairs(branchData.Skills) do
                skillLevels[branch][skill.ID] = 0
            end
        end

        self.PlayerSkills[player.UserId] = {
            Player = player,
            UserID = player.UserId,
            SkillPoints = 0,
            SkillLevels = skillLevels,
            TotalLevel = 0,
        }
    end

    return self.PlayerSkills[player.UserId]
end

-- ========== GET SKILL INFO ==========
function SkillTreeSystem:GetSkillInfo(skillID)
    for branch, branchData in pairs(self.SkillTree) do
        for _, skill in pairs(branchData.Skills) do
            if skill.ID == skillID then
                return skill, branch
            end
        end
    end
    return nil
end

-- ========== UPGRADE SKILL ==========
function SkillTreeSystem:UpgradeSkill(player, skillID)
    local playerSkills = self:InitializePlayerSkills(player)
    local skillInfo, branchName = self:GetSkillInfo(skillID)

    if not skillInfo then
        return false, "Skill tidak ditemukan"
    end

    local currentLevel = playerSkills.SkillLevels[branchName][skillID]

    if currentLevel >= skillInfo.MaxLevel then
        return false, "Skill sudah maksimal"
    end

    local nextLevelCost = skillInfo.Cost[currentLevel + 1]

    if not nextLevelCost then
        return false, "Tidak ada level berikutnya"
    end

    if playerSkills.SkillPoints < nextLevelCost then
        return false, "Skill point tidak cukup. Butuh " .. nextLevelCost .. " tapi punya " .. playerSkills.SkillPoints
    end

    -- Apply upgrade
    playerSkills.SkillLevels[branchName][skillID] = currentLevel + 1
    playerSkills.SkillPoints = playerSkills.SkillPoints - nextLevelCost
    playerSkills.TotalLevel = playerSkills.TotalLevel + 1

    if Config.Debug then
        print("[SkillTreeSystem] " .. player.Name .. " upgraded " .. skillID .. " to level " .. (currentLevel + 1))
    end

    return true, "Skill " .. skillInfo.Name .. " ditingkatkan ke level " .. (currentLevel + 1)
end

-- ========== ADD SKILL POINTS ==========
function SkillTreeSystem:AddSkillPoints(player, amount)
    local playerSkills = self:InitializePlayerSkills(player)
    playerSkills.SkillPoints = playerSkills.SkillPoints + amount

    return playerSkills.SkillPoints
end

-- ========== GET SKILL LEVEL ==========
function SkillTreeSystem:GetSkillLevel(player, skillID)
    local playerSkills = self:InitializePlayerSkills(player)
    
    for branch, skills in pairs(playerSkills.SkillLevels) do
        if skills[skillID] then
            return skills[skillID]
        end
    end

    return 0
end

-- ========== CHECK SKILL ACTIVE ==========
function SkillTreeSystem:HasSkill(player, skillID)
    local level = self:GetSkillLevel(player, skillID)
    return level > 0
end

-- ========== GET SKILL BONUS ==========
function SkillTreeSystem:GetSkillBonus(player, skillID)
    local skillInfo, _ = self:GetSkillInfo(skillID)
    local level = self:GetSkillLevel(player, skillID)

    if not skillInfo or level == 0 then
        return 0
    end

    local bonusMap = {
        [Constants.Skills.INCREASE_STAMINA] = 0.1 * level, -- 10% per level
        [Constants.Skills.SPEED_BOOST] = 0.05 * level,     -- 5% per level
        [Constants.Skills.CARRY_MORE] = 2 * level,         -- 2 slots per level
        [Constants.Skills.DREAM_EXTENSION] = 0.1 * level,  -- 10% per level
        [Constants.Skills.CORRUPTION_RESIST] = 0.1 * level, -- 10% per level
    }

    return bonusMap[skillID] or 0
end

-- ========== GET ALL SKILLS ==========
function SkillTreeSystem:GetAllSkills(player)
    local playerSkills = self:InitializePlayerSkills(player)
    return playerSkills.SkillLevels
end

-- ========== GET SKILL TREE DISPLAY ==========
function SkillTreeSystem:GetSkillTreeForDisplay(player)
    local playerSkills = self:InitializePlayerSkills(player)
    local display = {}

    for branchName, branchData in pairs(self.SkillTree) do
        display[branchName] = {
            Name = branchData.Name,
            Description = branchData.Description,
            Skills = {},
        }

        for _, skill in pairs(branchData.Skills) do
            local level = playerSkills.SkillLevels[branchName][skill.ID]
            
            table.insert(display[branchName].Skills, {
                ID = skill.ID,
                Name = skill.Name,
                Description = skill.Description,
                Level = level,
                MaxLevel = skill.MaxLevel,
                NextCost = skill.Cost[level + 1],
                Benefit = skill.Benefit,
            })
        end
    end

    return display
end

-- ========== RESET SKILLS ==========
function SkillTreeSystem:ResetSkills(player)
    local playerSkills = self:InitializePlayerSkills(player)
    local totalCost = 0

    for branch, skills in pairs(playerSkills.SkillLevels) do
        for skillID, level in pairs(skills) do
            for i = 1, level do
                local skillInfo, _ = self:GetSkillInfo(skillID)
                if skillInfo then
                    totalCost = totalCost + skillInfo.Cost[i]
                end
            end
        end
    end

    -- Reset
    for branch, skills in pairs(playerSkills.SkillLevels) do
        for skillID, _ in pairs(skills) do
            playerSkills.SkillLevels[branch][skillID] = 0
        end
    end

    playerSkills.SkillPoints = playerSkills.SkillPoints + totalCost
    playerSkills.TotalLevel = 0

    return true, "Skill direset. Dapatkan " .. totalCost .. " skill points kembali"
end

-- ========== INITIALIZE ==========
function SkillTreeSystem:Initialize()
    if Config.Debug then
        print("[SkillTreeSystem] Initialized with " .. 4 .. " skill branches")
    end
end

return SkillTreeSystem
