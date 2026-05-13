--[[
    UIMANAGER.LUA
    Sistem untuk mengelola User Interface game
]]

local Config = require(game:GetService("ReplicatedStorage"):WaitForChild("Config"))
local Constants = require(game:GetService("ReplicatedStorage"):WaitForChild("Constants"))

local UIManager = {}
UIManager.UIs = {}
UIManager.ActiveDialogue = nil

-- ========== CREATE MAIN HUD ==========
function UIManager:CreateMainHUD(player)
    local playerGui = player:WaitForChild("PlayerGui")
    
    -- Main ScreenGui
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "MainHUD"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    -- Top bar with reputation
    local topBar = Instance.new("Frame")
    topBar.Name = "TopBar"
    topBar.Size = UDim2.new(1, 0, 0, 50)
    topBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    topBar.BorderSizePixel = 0
    topBar.Parent = screenGui

    -- Reputation display
    local reputationLabel = Instance.new("TextLabel")
    reputationLabel.Name = "ReputationLabel"
    reputationLabel.Size = UDim2.new(0.3, 0, 1, 0)
    reputationLabel.BackgroundTransparency = 1
    reputationLabel.Text = "Reputation: 0"
    reputationLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    reputationLabel.TextSize = 18
    reputationLabel.Font = Enum.Font.GothamBold
    reputationLabel.Parent = topBar

    -- Time display
    local timeLabel = Instance.new("TextLabel")
    timeLabel.Name = "TimeLabel"
    timeLabel.Size = UDim2.new(0.3, 0, 1, 0)
    timeLabel.Position = UDim2.new(0.35, 0, 0, 0)
    timeLabel.BackgroundTransparency = 1
    timeLabel.Text = "12:00"
    timeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    timeLabel.TextSize = 18
    timeLabel.Font = Enum.Font.GothamBold
    timeLabel.Parent = topBar

    -- Inventory count
    local inventoryLabel = Instance.new("TextLabel")
    inventoryLabel.Name = "InventoryLabel"
    inventoryLabel.Size = UDim2.new(0.3, 0, 1, 0)
    inventoryLabel.Position = UDim2.new(0.7, 0, 0, 0)
    inventoryLabel.BackgroundTransparency = 1
    inventoryLabel.Text = "Items: 0/20"
    inventoryLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    inventoryLabel.TextSize = 18
    inventoryLabel.Font = Enum.Font.GothamBold
    inventoryLabel.Parent = topBar

    -- Minimap
    local minimap = Instance.new("Frame")
    minimap.Name = "Minimap"
    minimap.Size = Config.UI.MinimapSize
    minimap.Position = UDim2.new(1, -210, 0, 60)
    minimap.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    minimap.BorderColor3 = Color3.fromRGB(100, 150, 255)
    minimap.BorderSizePixel = 2
    minimap.Parent = screenGui

    -- Player indicator on minimap
    local playerIndicator = Instance.new("Frame")
    playerIndicator.Name = "PlayerIndicator"
    playerIndicator.Size = UDim2.new(0, 8, 0, 8)
    playerIndicator.Position = UDim2.new(0.5, -4, 0.5, -4)
    playerIndicator.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    playerIndicator.BorderSizePixel = 0
    playerIndicator.Parent = minimap

    -- Notification area
    local notificationArea = Instance.new("Frame")
    notificationArea.Name = "NotificationArea"
    notificationArea.Size = UDim2.new(0.3, 0, 0.5, 0)
    notificationArea.Position = UDim2.new(0.35, 0, 0.1, 0)
    notificationArea.BackgroundTransparency = 1
    notificationArea.Parent = screenGui

    -- Quest tracker
    local questTracker = Instance.new("Frame")
    questTracker.Name = "QuestTracker"
    questTracker.Size = UDim2.new(0.25, 0, 0.4, 0)
    questTracker.Position = UDim2.new(0, 10, 0.1, 0)
    questTracker.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    questTracker.BorderColor3 = Color3.fromRGB(100, 150, 255)
    questTracker.BorderSizePixel = 1
    questTracker.Parent = screenGui

    local questTitle = Instance.new("TextLabel")
    questTitle.Name = "QuestTitle"
    questTitle.Size = UDim2.new(1, 0, 0.2, 0)
    questTitle.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    questTitle.Text = "Active Quest"
    questTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    questTitle.TextSize = 14
    questTitle.Font = Enum.Font.GothamBold
    questTitle.Parent = questTracker

    local questDescription = Instance.new("TextLabel")
    questDescription.Name = "QuestDescription"
    questDescription.Size = UDim2.new(1, 0, 0.8, 0)
    questDescription.Position = UDim2.new(0, 0, 0.2, 0)
    questDescription.BackgroundTransparency = 1
    questDescription.Text = "No active quest"
    questDescription.TextColor3 = Color3.fromRGB(200, 200, 200)
    questDescription.TextSize = 12
    questDescription.Font = Enum.Font.Gotham
    questDescription.TextWrapped = true
    questDescription.Parent = questTracker

    return screenGui
end

-- ========== CREATE INVENTORY UI ==========
function UIManager:CreateInventoryUI(player)
    local playerGui = player:WaitForChild("PlayerGui")
    
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "InventoryUI"
    screenGui.ResetOnSpawn = false
    screenGui.Enabled = false
    screenGui.Parent = playerGui

    -- Background
    local background = Instance.new("Frame")
    background.Name = "Background"
    background.Size = UDim2.new(0.6, 0, 0.8, 0)
    background.Position = UDim2.new(0.2, 0, 0.1, 0)
    background.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    background.BorderColor3 = Color3.fromRGB(100, 150, 255)
    background.BorderSizePixel = 2
    background.Parent = screenGui

    -- Title
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, 0, 0.1, 0)
    title.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    title.Text = "Inventory"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 24
    title.Font = Enum.Font.GothamBold
    title.Parent = background

    -- Item grid
    local itemGrid = Instance.new("GridLayout")
    itemGrid.Name = "ItemGrid"
    itemGrid.CellSize = UDim2.new(0, 60, 0, 60)
    itemGrid.CellPadding = UDim2.new(0, 5, 0, 5)
    itemGrid.Parent = background

    local itemContainer = Instance.new("Frame")
    itemContainer.Name = "ItemContainer"
    itemContainer.Size = UDim2.new(1, 0, 0.9, 0)
    itemContainer.Position = UDim2.new(0, 0, 0.1, 0)
    itemContainer.BackgroundTransparency = 1
    itemContainer.LayoutOrder = 1
    itemContainer.Parent = background

    itemGrid.Parent = itemContainer

    -- Close button
    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 30, 0, 30)
    closeButton.Position = UDim2.new(1, -35, 0, 5)
    closeButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    closeButton.Text = "X"
    closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeButton.TextSize = 18
    closeButton.Font = Enum.Font.GothamBold
    closeButton.Parent = background

    return screenGui
end

-- ========== CREATE DIALOGUE UI ==========
function UIManager:CreateDialogueUI(player)
    local playerGui = player:WaitForChild("PlayerGui")
    
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "DialogueUI"
    screenGui.ResetOnSpawn = false
    screenGui.Enabled = false
    screenGui.Parent = playerGui

    -- Dialogue box
    local dialogueBox = Instance.new("Frame")
    dialogueBox.Name = "DialogueBox"
    dialogueBox.Size = UDim2.new(0.8, 0, 0.2, 0)
    dialogueBox.Position = UDim2.new(0.1, 0, 0.7, 0)
    dialogueBox.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    dialogueBox.BorderColor3 = Color3.fromRGB(100, 200, 255)
    dialogueBox.BorderSizePixel = 2
    dialogueBox.Parent = screenGui

    -- NPC name
    local npcName = Instance.new("TextLabel")
    npcName.Name = "NPCName"
    npcName.Size = UDim2.new(1, 0, 0.2, 0)
    npcName.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    npcName.Text = "NPC Name"
    npcName.TextColor3 = Color3.fromRGB(100, 200, 255)
    npcName.TextSize = 16
    npcName.Font = Enum.Font.GothamBold
    npcName.Parent = dialogueBox

    -- Dialogue text
    local dialogueText = Instance.new("TextLabel")
    dialogueText.Name = "DialogueText"
    dialogueText.Size = UDim2.new(1, -10, 0.8, 0)
    dialogueText.Position = UDim2.new(0, 5, 0.2, 0)
    dialogueText.BackgroundTransparency = 1
    dialogueText.Text = "Dialogue text goes here..."
    dialogueText.TextColor3 = Color3.fromRGB(200, 200, 200)
    dialogueText.TextSize = 14
    dialogueText.Font = Enum.Font.Gotham
    dialogueText.TextWrapped = true
    dialogueText.TextXAlignment = Enum.TextXAlignment.Left
    dialogueText.TextYAlignment = Enum.TextYAlignment.Top
    dialogueText.Parent = dialogueBox

    -- Choices container
    local choicesContainer = Instance.new("Frame")
    choicesContainer.Name = "ChoicesContainer"
    choicesContainer.Size = UDim2.new(0.8, 0, 0.08, 0)
    choicesContainer.Position = UDim2.new(0.1, 0, 0.92, 0)
    choicesContainer.BackgroundTransparency = 1
    choicesContainer.Parent = screenGui

    return screenGui
end

-- ========== SHOW NOTIFICATION ==========
function UIManager:ShowNotification(player, message, duration)
    local playerGui = player:WaitForChild("PlayerGui")
    local hudGui = playerGui:FindFirstChild("MainHUD")

    if not hudGui then
        return false
    end

    local notificationArea = hudGui:FindFirstChild("NotificationArea")
    
    if not notificationArea then
        return false
    end

    local notification = Instance.new("TextLabel")
    notification.Name = "Notification"
    notification.Size = UDim2.new(1, 0, 0.1, 0)
    notification.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    notification.BorderColor3 = Color3.fromRGB(100, 200, 255)
    notification.Text = message
    notification.TextColor3 = Color3.fromRGB(255, 255, 255)
    notification.TextSize = 14
    notification.Font = Enum.Font.Gotham
    notification.Parent = notificationArea

    -- Auto-hide after duration
    game:GetService("Debris"):AddItem(notification, duration or Config.UI.NotificationDuration)

    return true
end

-- ========== SHOW DIALOGUE ==========
function UIManager:ShowDialogue(player, npcName, text, choices)
    local playerGui = player:WaitForChild("PlayerGui")
    local dialogueUI = playerGui:FindFirstChild("DialogueUI")

    if not dialogueUI then
        return false
    end

    local dialogueBox = dialogueUI:FindFirstChild("DialogueBox")
    local npcNameLabel = dialogueBox:FindFirstChild("NPCName")
    local dialogueText = dialogueBox:FindFirstChild("DialogueText")
    local choicesContainer = dialogueUI:FindFirstChild("ChoicesContainer")

    npcNameLabel.Text = npcName
    dialogueText.Text = text
    dialogueUI.Enabled = true

    -- Create choice buttons
    if choices then
        for i, choice in pairs(choices) do
            local button = Instance.new("TextButton")
            button.Name = "Choice" .. i
            button.Size = UDim2.new(0.45, 0, 1, 0)
            button.Position = UDim2.new((i - 1) * 0.5, 0, 0, 0)
            button.BackgroundColor3 = Color3.fromRGB(50, 50, 80)
            button.Text = choice.Text
            button.TextColor3 = Color3.fromRGB(200, 200, 200)
            button.TextSize = 12
            button.Font = Enum.Font.Gotham
            button.Parent = choicesContainer
        end
    end

    -- Auto-hide dialogue
    game:GetService("Debris"):AddItem(dialogueUI, Config.UI.DialogueBoxDuration)

    return true
end

-- ========== UPDATE MINIMAP ==========
function UIManager:UpdateMinimap(player, position)
    local playerGui = player:WaitForChild("PlayerGui")
    local hudGui = playerGui:FindFirstChild("MainHUD")

    if not hudGui then
        return false
    end

    local minimap = hudGui:FindFirstChild("Minimap")
    local playerIndicator = minimap:FindFirstChild("PlayerIndicator")

    if playerIndicator then
        -- Update position based on world position
        local mapRatio = 200 / (Config.World.MapSize / 2)
        local relativeX = position.X / (Config.World.MapSize / 2)
        local relativeZ = position.Z / (Config.World.MapSize / 2)

        playerIndicator.Position = UDim2.new(0.5 + relativeX * 0.4, -4, 0.5 + relativeZ * 0.4, -4)
    end

    return true
end

-- ========== INITIALIZE ==========
function UIManager:Initialize(player)
    self:CreateMainHUD(player)
    self:CreateInventoryUI(player)
    self:CreateDialogueUI(player)
    
    if Config.Debug then
        print("[UIManager] UI initialized for " .. player.Name)
    end
end

return UIManager
