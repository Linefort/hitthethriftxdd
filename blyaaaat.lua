local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local success, uiTarget = pcall(function() return CoreGui end)
if not success then
    uiTarget = Players.LocalPlayer:WaitForChild("PlayerGui")
end

if uiTarget:FindFirstChild("PremiumHub") then 
    uiTarget.PremiumHub:Destroy() 
end

local ItemDatabase = {
    SpaceyWhiteTee = "Rare", SpaceyBlackTee = "Rare", SpaceyRedTee = "Rare",
    SpaceyRedHoodie = "Rare", SpaceyGreenHoodie = "Rare", SpaceyBlackHoodie = "Rare",
    sc4rpionBlueHoodie = "Rare", sc4rpionPinkHoodie = "Rare", RoflLangfordSweater = "Rare",
    GorkenSlippers = "Rare", GorkenSlippersGreen = "Rare", GorkenSlippersBlue = "Rare",
    GorkenSlippersBlack = "Rare", DrystixBoots = "Rare", DrystixBootsBrown = "Rare",
    DrystixBootsChrome = "Rare", DrystixBootsPaint = "Rare", BandzGreenShades = "Rare",
    KindAngelShades = "Rare", KindAngelShadesPink = "Rare", RoflLangfordGoldChain = "Rare",
    
    MDOSBlueJeans = "Epic", MDOSBlackJeans = "Epic", MDOSCamoJeans = "Epic",
    MorieliPaintJeans = "Epic", MorieliPaintBlackJeans = "Epic", MorieliRATs = "Epic",
    MorieliRATsRED = "Epic", MorieliRATsBLUE = "Epic", MorieliRATsBROWN = "Epic",
    MorieliSilverGlasses = "Epic", MorieliPendant = "Epic",
    
    MDOSLeatherJacketBlack = "Legendary", MDOSLeatherJacketBrown = "Legendary",
    MorieliPaintRATs = "Legendary", SilverSpadesHoodie = "Legendary", SilverSpadesTee = "Legendary",
    SilverSpadesLongsleeve = "Legendary", SilverSpadesJeans = "Legendary",
    SolidHardwareTeeBlue = "Legendary", SolidHardwareTeeRed = "Legendary",
    MorieliCheetahGlasses = "Legendary", SilverSpadesGlasses = "Legendary",
    SilverSpadesGlassesTransparent = "Legendary", SilverSpadesChain = "Legendary",
    
    DENMXDistressedGraphicJorts = "Mythical", SilverSpadesVintageTee = "Mythical",
    SilverSpadesVintageTeeBlack = "Mythical", OnyxCargoJeans = "Mythical", OnyxCamoJeans = "Mythical",
    SolidHardwareHoodieBlue = "Mythical", SolidHardwareHoodieRed = "Mythical",
    SolidHardwareHoodieGreen = "Mythical", SolidHardwareHoodieBlack = "Mythical",
    BlackLeopardPrintHoodie = "Mythical", UnknownContestShirt = "Mythical",
    UnknownContestShirtBlack = "Mythical", UnknownContestShirtRed = "Mythical",
    UnknownHalloweenTee = "Mythical", SovereinChain = "Mythical", SovereinGlasses = "Mythical",
    SolidHardwareShades = "Mythical"
}

local RarityColors = {
    Rare = Color3.fromRGB(0, 150, 255),
    Epic = Color3.fromRGB(150, 70, 255),
    Legendary = Color3.fromRGB(255, 190, 50),
    Mythical = Color3.fromRGB(255, 80, 200)
}

local Toggles = { Rare = false, Epic = false, Legendary = false, Mythical = false }
local CachedRacks = {}
local ActiveESPs = {} 

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PremiumHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = uiTarget

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 320)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner") 
MainCorner.CornerRadius = UDim.new(0, 10) 
MainCorner.Parent = MainFrame

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundTransparency = 1
Header.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Hit The Thrift - Premium Hub"
Title.TextColor3 = Color3.fromRGB(200, 200, 200)
Title.TextSize = 14
Title.Font = Enum.Font.GothamMedium
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(100, 100, 100)
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = Header

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, -30, 0, 30)
TabContainer.Position = UDim2.new(0, 15, 0, 45)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = MainFrame

local ActiveTab = Instance.new("TextLabel")
ActiveTab.Size = UDim2.new(0, 120, 1, 0)
ActiveTab.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
ActiveTab.Text = "ESP (Rarity)"
ActiveTab.TextColor3 = Color3.fromRGB(20, 20, 20)
ActiveTab.TextSize = 13
ActiveTab.Font = Enum.Font.GothamMedium
ActiveTab.Parent = TabContainer

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 15)
TabCorner.Parent = ActiveTab

local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, -30, 1, -115)
ContentFrame.Position = UDim2.new(0, 15, 0, 90)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ContentFrame

local CreditsLabel = Instance.new("TextLabel")
CreditsLabel.Size = UDim2.new(1, -30, 0, 20)
CreditsLabel.Position = UDim2.new(0, 15, 1, -25)
CreditsLabel.BackgroundTransparency = 1
CreditsLabel.Text = "credits meffday"
CreditsLabel.TextColor3 = Color3.fromRGB(80, 80, 80)
CreditsLabel.TextSize = 12
CreditsLabel.Font = Enum.Font.Gotham
CreditsLabel.TextXAlignment = Enum.TextXAlignment.Right
CreditsLabel.Parent = MainFrame

local function removeEsp(rarity)
    if not ActiveESPs[rarity] then return end
    for _, espData in pairs(ActiveESPs[rarity]) do
        if espData.Highlight then espData.Highlight:Destroy() end
    end
    table.clear(ActiveESPs[rarity])
end

local function applyEspToSlot(slot, itemKey, rarity)
    if not Toggles[rarity] then return end
    if slot:FindFirstChild("EspHighlight") then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "EspHighlight"
    highlight.FillColor = RarityColors[rarity]
    highlight.FillTransparency = 0.6
    highlight.OutlineColor = RarityColors[rarity]
    highlight.OutlineTransparency = 0.2
    highlight.Adornee = slot
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = slot
    
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 100, 0, 20)
    billboard.AlwaysOnTop = true
    billboard.StudsOffset = Vector3.new(0, 1.5, 0)
    billboard.Parent = highlight
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = itemKey
    textLabel.TextColor3 = RarityColors[rarity]
    textLabel.TextSize = 11
    textLabel.Font = Enum.Font.GothamMedium
    textLabel.Parent = billboard

    if not ActiveESPs[rarity] then ActiveESPs[rarity] = {} end
    table.insert(ActiveESPs[rarity], {Highlight = highlight, Slot = slot})
end

local function scanRack(rack)
    for _, slot in pairs(rack:GetChildren()) do
        if tonumber(slot.Name) then
            local itemKey = slot:GetAttribute("ItemKey")
            if itemKey and ItemDatabase[itemKey] then
                applyEspToSlot(slot, itemKey, ItemDatabase[itemKey])
            end
        end
    end
end

local function runFullScan()
    for _, rack in pairs(CachedRacks) do
        if rack.Parent then scanRack(rack) end
    end
end

local function createToggleRow(textName, rarityKey, layoutOrder)
    local RowFrame = Instance.new("Frame")
    RowFrame.Size = UDim2.new(1, 0, 0, 40)
    RowFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    RowFrame.LayoutOrder = layoutOrder
    RowFrame.Parent = ContentFrame
    
    local RowCorner = Instance.new("UICorner")
    RowCorner.CornerRadius = UDim.new(0, 8)
    RowCorner.Parent = RowFrame
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -70, 1, 0)
    Label.Position = UDim2.new(0, 15, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = textName
    Label.TextColor3 = Color3.fromRGB(210, 210, 210)
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.TextSize = 13
    Label.Font = Enum.Font.GothamMedium
    Label.Parent = RowFrame

    local ToggleBG = Instance.new("TextButton")
    ToggleBG.Size = UDim2.new(0, 44, 0, 22)
    ToggleBG.Position = UDim2.new(1, -55, 0.5, -11)
    ToggleBG.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    ToggleBG.Text = ""
    ToggleBG.AutoButtonColor = false
    ToggleBG.Parent = RowFrame
    
    local BGCorner = Instance.new("UICorner") 
    BGCorner.CornerRadius = UDim.new(1, 0) 
    BGCorner.Parent = ToggleBG
    
    local ToggleStroke = Instance.new("UIStroke")
    ToggleStroke.Color = Color3.fromRGB(45, 45, 45)
    ToggleStroke.Thickness = 1
    ToggleStroke.Parent = ToggleBG

    local Indicator = Instance.new("Frame")
    Indicator.Size = UDim2.new(0, 16, 0, 16)
    Indicator.Position = UDim2.new(0, 3, 0.5, -8)
    Indicator.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    Indicator.Parent = ToggleBG
    
    local IndCorner = Instance.new("UICorner") 
    IndCorner.CornerRadius = UDim.new(1, 0) 
    IndCorner.Parent = Indicator

    local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

    ToggleBG.MouseButton1Click:Connect(function()
        Toggles[rarityKey] = not Toggles[rarityKey]
        local isEnabled = Toggles[rarityKey]
        
        local targetPos = isEnabled and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        local targetColor = isEnabled and Color3.fromRGB(0, 160, 255) or Color3.fromRGB(70, 70, 70)

        TweenService:Create(Indicator, tweenInfo, {Position = targetPos, BackgroundColor3 = targetColor}):Play()
        
        if isEnabled then
            runFullScan()
        else
            removeEsp(rarityKey)
        end
    end)
end

createToggleRow("Show Rare Items", "Rare", 1)
createToggleRow("Show Epic Items", "Epic", 2)
createToggleRow("Show Legendary Items", "Legendary", 3)
createToggleRow("Show Mythical Items", "Mythical", 4)

for _, obj in ipairs(Workspace:GetDescendants()) do
    if obj.Name == "Rack_Main" then
        table.insert(CachedRacks, obj)
    end
end

Workspace.DescendantAdded:Connect(function(obj)
    if obj.Name == "Rack_Main" then
        table.insert(CachedRacks, obj)
        task.delay(1, function() scanRack(obj) end)
    end
end)

task.spawn(function()
    while task.wait(2) do
        runFullScan()
    end
end)