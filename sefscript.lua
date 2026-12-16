-- ============================================================
-- SEFSCRIPT - Criminal Simulator Aimbot + ESP (v15 - full lag-free)
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local TITEL = "sefscript"

local ITEM_NAMEN = {
    "50 Gift Card", "$100 Gift Card", "$200 Gift Card", "$500 Gift Card",
    "Among the Sierra Nevada", "Antique Coffee Grinder", "Antique Vase",
    "Armored Truck Key", "Backup Hard Drives", "Bag of Cash", "Bearer Bonds",
    "Bicycle", "Big Screen TV", "Binoculars", "Black Square by Malevich",
    "Boombox", "Box of Candy Bars", "Box of Fine Chocolates", "Brick of Cash",
    "Briefcase of Cash", "Camera", "Car Engine", "Car Tire", "Carton of Gum",
    "Case of Energy Drinks", "Case of Soda", "Case of Watches", "Cash Box",
    "Cast Iron Skillet", "Chainsaw", "Composition", "Copper Wire Spool",
    "Crate of Electronics", "Crate of Gold Bullion", "Crate of Hot Sauce",
    "Credit Card", "Crypto Hardware Wallet", "Crypto Miner", "Crystal Award",
    "Crystal Decanter", "Desert Map (Police Station)", "Designer Handbag",
    "Designer Jacket", "Designer Shirt", "Designer Suitcase",
    "Designer Sunglasses", "Desktop Computer", "Diamond Grillz",
    "Diamond Necklace", "Diamond Ring", "Diamond Tiara", "Drone",
    "Emerald Necklace", "Espresso Machine", "Evidence Bag: Diamonds (Police Station)",
    "Flat Screen TV", "Game Console", "Gaming PC", "Gold Bars", "Gold Chain",
    "Gold Coins", "Gold Fountain Pen", "Gold Pocket Watch", "Gold Service Bell",
    "Gold Watch", "Gold-Plated Phone", "Golden Fitz Statue", "Hair Dryer",
    "Headphones", "Jade Dragon", "Jar of Coins", "Jeweled Imperial Egg",
    "Jeweled Skull", "Jewelry Box", "Land Deed", "Laptop", "Lottery Tickets",
    "Ltd Sneakers (Black)", "Ltd Sneakers (Blue)", "Ltd Sneakers (Green)",
    "Ltd Sneakers (Purple)", "Ltd Sneakers (Red)", "Ltd Sneakers (White)",
    "Luxury Watch", "Mail", "Master Key Card", "Microwave", "Moped",
    "Motor Oil", "Package", "Painting", "Perfume", "Persian Rug", "Phone",
    "Pizza Box", "Platinum Record", "Police Radio (Police Station)",
    "Power Drill", "Riot Shield (Police Station)", "Seized Cash (Police Station)",
    "Silk Scarf", "Silver Candlesticks", "Silver Hand Mirror", "Silver Ingot",
    "Silverware Set", "Skateboard", "Smart Speaker", "Smartwatch", "Sneakers",
    "Stack of Cash", "Stack of Gold Ingots", "Stand Mixer", "Straight Razor",
    "Street Art Canvas", "Sweet Tea", "Tablet", "The Starry Night", "Tip Jar",
    "Toolbox", "TV", "Typewriter", "Vinyl Records", "Wallet",
    "Watch Collection", "Water Lilies by Monet", "Wireless Earbuds"
}

local function normalize(s)
    return s:lower():gsub("%s+", ""):gsub("[%p]", "")
end

local itemSet = {}
for _, naam in ipairs(ITEM_NAMEN) do
    itemSet[naam] = true
    itemSet[normalize(naam)] = true
end

-- ============================================================
-- STATE
-- ============================================================
local itemESPEnabled = false
local playerESPEnabled = false
local guardESPEnabled = false
local policeESPEnabled = false
local npcESPEnabled = false

local itemAfstand = 10
local playerAfstand = 10

local itemKleur = Color3.fromRGB(0, 255, 100)
local playerKleur = Color3.fromRGB(255, 50, 50)
local guardKleur = Color3.fromRGB(255, 200, 0)
local policeKleur = Color3.fromRGB(0, 150, 255)
local npcKleur = Color3.fromRGB(200, 0, 255)
local guiAccent = Color3.fromRGB(0, 140, 255)
local bgColor = Color3.fromRGB(14, 14, 20)
local panelColor = Color3.fromRGB(22, 22, 30)

-- Aimbot state
local aimbotEnabled = false
local aimbotTargetMode = "Head"
local aimbotTeamMode = "Players"
local aimbotSmoothness = 50
local aimbotPrediction = 0
local aimbotFOV = 25

-- ============================================================
-- LAADSCHERM
-- ============================================================
local loadingGui = Instance.new("ScreenGui")
loadingGui.Name = "LaadScherm"
loadingGui.IgnoreGuiInset = true
loadingGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local loadingFrame = Instance.new("Frame")
loadingFrame.Size = UDim2.new(1, 0, 1, 0)
loadingFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
loadingFrame.Parent = loadingGui

local welcomeLabel = Instance.new("TextLabel")
welcomeLabel.Size = UDim2.new(0, 800, 0, 100)
welcomeLabel.Position = UDim2.new(0.5, -400, 0.5, -110)
welcomeLabel.BackgroundTransparency = 1
welcomeLabel.Text = "Welcome to sefscript"
welcomeLabel.TextColor3 = guiAccent
welcomeLabel.Font = Enum.Font.GothamBlack
welcomeLabel.TextSize = 56
welcomeLabel.Parent = loadingFrame

local discordLabel = Instance.new("TextLabel")
discordLabel.Size = UDim2.new(0, 800, 0, 40)
discordLabel.Position = UDim2.new(0.5, -400, 0.5, 60)
discordLabel.BackgroundTransparency = 1
discordLabel.Text = "Add 16s_ on Discord to report bugs"
discordLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
discordLabel.Font = Enum.Font.GothamBold
discordLabel.TextSize = 18
discordLabel.Parent = loadingFrame

task.wait(2)
loadingGui:Destroy()

-- ============================================================
-- GUI
-- ============================================================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SefscriptAimbotESP"
screenGui.ResetOnSpawn = false
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 440, 0, 600)
mainFrame.Position = UDim2.new(0, 20, 0, 20)
mainFrame.BackgroundColor3 = bgColor
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = mainFrame

local stroke = Instance.new("UIStroke")
stroke.Color = guiAccent
stroke.Thickness = 1.5
stroke.Transparency = 0.5
stroke.Parent = mainFrame

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 54)
titleBar.BackgroundColor3 = panelColor
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame
local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 14)
titleCorner.Parent = titleBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -120, 1, 0)
title.Position = UDim2.new(0, 16, 0, 0)
title.BackgroundTransparency = 1
title.Text = TITEL .. " | CRIMINAL AIMBOT + ESP"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar

local collapseBtn = Instance.new("TextButton")
collapseBtn.Size = UDim2.new(0, 28, 0, 28)
collapseBtn.Position = UDim2.new(1, -76, 0, 13)
collapseBtn.BackgroundColor3 = guiAccent
collapseBtn.Text = "–"
collapseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
collapseBtn.Font = Enum.Font.GothamBold
collapseBtn.TextSize = 18
collapseBtn.Parent = titleBar
local collapseCorner = Instance.new("UICorner")
collapseCorner.CornerRadius = UDim.new(0, 6)
collapseCorner.Parent = collapseBtn

local muisStatus = Instance.new("TextLabel")
muisStatus.Size = UDim2.new(0, 120, 0, 20)
muisStatus.Position = UDim2.new(1, -135, 0, 17)
muisStatus.BackgroundTransparency = 1
muisStatus.Text = "MOUSE: LOCKED"
muisStatus.TextColor3 = Color3.fromRGB(255, 200, 0)
muisStatus.Font = Enum.Font.GothamBold
muisStatus.TextSize = 11
muisStatus.TextXAlignment = Enum.TextXAlignment.Right
muisStatus.Parent = titleBar

-- versleepbaar
local dragging, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 1, -54)
body.Position = UDim2.new(0, 0, 0, 54)
body.BackgroundTransparency = 1
body.Parent = mainFrame

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, -24, 0, 40)
tabBar.Position = UDim2.new(0, 12, 0, 10)
tabBar.BackgroundTransparency = 1
tabBar.Parent = body

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 8)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabBar

local tabs = {}
local tabFrames = {}

local function maakTab(naam)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 130, 0, 34)
    btn.BackgroundColor3 = panelColor
    btn.Text = naam
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = tabBar
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn

    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -24, 1, -66)
    content.Position = UDim2.new(0, 12, 0, 58)
    content.BackgroundTransparency = 1
    content.Visible = false
    content.Parent = body

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 1, 0)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 4
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.Parent = content

    local list = Instance.new("UIListLayout")
    list.Padding = UDim.new(0, 12)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Parent = scroll

    tabs[naam] = btn
    tabFrames[naam] = content

    btn.MouseButton1Click:Connect(function()
        for naam2, frame in pairs(tabFrames) do
            frame.Visible = (naam2 == naam)
            tabs[naam2].BackgroundColor3 = (naam2 == naam) and guiAccent or panelColor
            tabs[naam2].TextColor3 = (naam2 == naam) and Color3.fromRGB(255,255,255) or Color3.fromRGB(200,200,200)
        end
    end)

    return content, scroll
end

local aimbotContent, aimbotScroll = maakTab("Aimbot")
local espContent, espScroll = maakTab("ESP")
local colorsContent, colorsScroll = maakTab("Colors")
local settingsContent, settingsScroll = maakTab("Settings")

local guiOpen = true
collapseBtn.MouseButton1Click:Connect(function()
    guiOpen = not guiOpen
    body.Visible = guiOpen
    mainFrame.Size = guiOpen and UDim2.new(0, 440, 0, 600) or UDim2.new(0, 440, 0, 54)
    collapseBtn.Text = guiOpen and "–" or "+"
end)

-- ============================================================
-- CATEGORIE
-- ============================================================
local function maakCategorie(parent, naam)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 36)
    holder.BackgroundTransparency = 1
    holder.Parent = parent

    local header = Instance.new("TextButton")
    header.Size = UDim2.new(1, 0, 0, 36)
    header.BackgroundColor3 = panelColor
    header.Text = "  ▶  " .. naam
    header.TextColor3 = Color3.fromRGB(230, 230, 230)
    header.Font = Enum.Font.GothamBold
    header.TextSize = 13
    header.TextXAlignment = Enum.TextXAlignment.Left
    header.Parent = holder
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = header

    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, 0, 0, 0)
    content.Position = UDim2.new(0, 0, 0, 44)
    content.BackgroundTransparency = 1
    content.Visible = false
    content.Parent = holder

    local items = {}
    local total = 0

    local function herbereken()
        total = 0
        for _, item in ipairs(items) do
            item.obj.Position = UDim2.new(0, 0, 0, total)
            total = total + item.hoogte + 8
        end
        content.Size = UDim2.new(1, 0, 0, total)
        holder.Size = UDim2.new(1, 0, 0, content.Visible and (44 + total) or 36)
    end

    local function voegToe(obj, hoogte)
        obj.Parent = content
        table.insert(items, {obj = obj, hoogte = hoogte})
        herbereken()
    end

    local open = false
    header.MouseButton1Click:Connect(function()
        open = not open
        content.Visible = open
        header.Text = (open and "  ▼  " or "  ▶  ") .. naam
        holder.Size = UDim2.new(1, 0, 0, open and (44 + total) or 36)
    end)

    return voegToe
end

-- ============================================================
-- TOGGLE
-- ============================================================
local function maakToggle(tekst, startWaarde, callback)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 36)
    f.BackgroundTransparency = 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3 = panelColor
    btn.Text = tekst .. ": " .. (startWaarde and "ON" or "OFF")
    btn.TextColor3 = startWaarde and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = f
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn
    local staat = startWaarde
    btn.MouseButton1Click:Connect(function()
        staat = not staat
        callback(staat)
        btn.Text = tekst .. ": " .. (staat and "ON" or "OFF")
        btn.TextColor3 = staat and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(200, 200, 200)
    end)
    return f
end

-- ============================================================
-- SLIDER
-- ============================================================
local function maakSlider(labelText, minVal, maxVal, startVal, callback)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 58)
    f.BackgroundTransparency = 1
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 18)
    label.BackgroundTransparency = 1
    label.Text = labelText .. ": " .. startVal
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = f
    local sliderBg = Instance.new("Frame")
    sliderBg.Size = UDim2.new(1, 0, 0, 14)
    sliderBg.Position = UDim2.new(0, 0, 0, 24)
    sliderBg.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    sliderBg.BorderSizePixel = 0
    sliderBg.Parent = f
    local bgCorner = Instance.new("UICorner")
    bgCorner.CornerRadius = UDim.new(1, 0)
    bgCorner.Parent = sliderBg
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((startVal - minVal) / (maxVal - minVal), 0, 1, 0)
    fill.BackgroundColor3 = guiAccent
    fill.BorderSizePixel = 0
    fill.Parent = sliderBg
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill
    local sliderDragging = false
    local function update(mouseX)
        local rel = math.clamp((mouseX - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
        local val = math.floor(minVal + (maxVal - minVal) * rel)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        label.Text = labelText .. ": " .. val
        callback(val)
    end
    sliderBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            sliderDragging = true
            update(input.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if sliderDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            sliderDragging = false
        end
    end)
    return f
end

-- ============================================================
-- AIMBOT TAB
-- ============================================================
local aimbotCat = maakCategorie(aimbotScroll, "AIMBOT")
aimbotCat(maakToggle("Aimbot", false, function(v) aimbotEnabled = v end), 36)

aimbotCat((function()
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 36)
    f.BackgroundTransparency = 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3 = panelColor
    btn.Text = "Target: Head"
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = f
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn
    local modes = {"Head", "Body", "Legs"}
    local index = 1
    btn.MouseButton1Click:Connect(function()
        index = index % #modes + 1
        aimbotTargetMode = modes[index]
        btn.Text = "Target: " .. aimbotTargetMode
    end)
    return f
end)(), 36)

aimbotCat((function()
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 36)
    f.BackgroundTransparency = 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3 = panelColor
    btn.Text = "Target Type: Players"
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = f
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn
    local modes = {"Players", "Guards", "Police", "NPCs"}
    local index = 1
    btn.MouseButton1Click:Connect(function()
        index = index % #modes + 1
        aimbotTeamMode = modes[index]
        btn.Text = "Target Type: " .. aimbotTeamMode
    end)
    return f
end)(), 36)

aimbotCat(maakSlider("Smoothness", 1, 100, aimbotSmoothness, function(v) aimbotSmoothness = v end), 58)
aimbotCat(maakSlider("Prediction", 0, 10, aimbotPrediction, function(v) aimbotPrediction = v end), 58)
aimbotCat(maakSlider("FOV Circle", 5, 200, aimbotFOV, function(v) aimbotFOV = v end), 58)

-- ============================================================
-- ESP TAB
-- ============================================================
local itemCat = maakCategorie(espScroll, "ITEM ESP")
itemCat(maakToggle("Item ESP", false, function(v) itemESPEnabled = v end), 36)
itemCat(maakSlider("Item Range", 10, 600, itemAfstand, function(v) itemAfstand = v end), 58)

local playerCat = maakCategorie(espScroll, "PLAYER / NPC ESP")
playerCat(maakToggle("Player ESP", false, function(v) playerESPEnabled = v end), 36)
playerCat(maakToggle("Guard ESP", false, function(v) guardESPEnabled = v end), 36)
playerCat(maakToggle("Police ESP", false, function(v) policeESPEnabled = v end), 36)
playerCat(maakToggle("NPC ESP", false, function(v) npcESPEnabled = v end), 36)
playerCat(maakSlider("Player Range", 10, 1000, playerAfstand, function(v) playerAfstand = v end), 58)

-- ============================================================
-- COLORS TAB
-- ============================================================
local vasteKleuren = {
    {naam = "Red", kleur = Color3.fromRGB(255, 0, 0)},
    {naam = "White", kleur = Color3.fromRGB(255, 255, 255)},
    {naam = "Black", kleur = Color3.fromRGB(0, 0, 0)},
    {naam = "Purple", kleur = Color3.fromRGB(160, 0, 255)},
    {naam = "Green", kleur = Color3.fromRGB(0, 255, 100)},
    {naam = "Blue", kleur = Color3.fromRGB(0, 150, 255)},
    {naam = "Yellow", kleur = Color3.fromRGB(255, 255, 0)},
}

local kleurTargets = {
    {naam = "Item ESP", setter = function(c) itemKleur = c; for obj in pairs(itemHighlights) do maakHighlight(obj, itemKleur) end; for obj in pairs(itemLabels) do maakLabel(obj, obj.Name, itemKleur) end end},
    {naam = "Player ESP", setter = function(c) playerKleur = c; for obj in pairs(playerHighlights) do if Players:GetPlayerFromCharacter(obj) and obj ~= LocalPlayer.Character then maakHighlight(obj, playerKleur) end end end},
    {naam = "Guard ESP", setter = function(c) guardKleur = c; for obj in pairs(playerHighlights) do if obj.Name:lower():find("guard") then maakHighlight(obj, guardKleur) end end end},
    {naam = "Police ESP", setter = function(c) policeKleur = c; for obj in pairs(playerHighlights) do local n = obj.Name:lower(); if n:find("police") or n:find("politie") or n:find("cop") then maakHighlight(obj, policeKleur) end end end},
    {naam = "NPC ESP", setter = function(c) npcKleur = c; for obj in pairs(playerHighlights) do local n = obj.Name:lower(); if not Players:GetPlayerFromCharacter(obj) and not n:find("guard") and not n:find("police") and not n:find("politie") and not n:find("cop") then maakHighlight(obj, npcKleur) end end end},
    {naam = "GUI Theme", setter = function(c) guiAccent = c; titleBar.BackgroundColor3 = c; stroke.Color = c; collapseBtn.BackgroundColor3 = c; for _, btn in pairs(tabs) do if btn.BackgroundColor3 ~= panelColor then btn.BackgroundColor3 = c end end end},
}

for _, target in ipairs(kleurTargets) do
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 0, 80)
    holder.BackgroundTransparency = 1
    holder.Parent = colorsScroll
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 20)
    label.BackgroundTransparency = 1
    label.Text = target.naam
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = holder
    local btnRow = Instance.new("Frame")
    btnRow.Size = UDim2.new(1, 0, 0, 34)
    btnRow.Position = UDim2.new(0, 0, 0, 26)
    btnRow.BackgroundTransparency = 1
    btnRow.Parent = holder
    local rowLayout = Instance.new("UIListLayout")
    rowLayout.FillDirection = Enum.FillDirection.Horizontal
    rowLayout.Padding = UDim.new(0, 6)
    rowLayout.Parent = btnRow
    for _, vk in ipairs(vasteKleuren) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 50, 0, 30)
        btn.BackgroundColor3 = vk.kleur
        btn.Text = ""
        btn.Parent = btnRow
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 6)
        c.Parent = btn
        btn.MouseButton1Click:Connect(function() target.setter(vk.kleur) end)
    end
end

-- ============================================================
-- SETTINGS TAB
-- ============================================================
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, 0, 0, 90)
info.BackgroundTransparency = 1
info.Text = "Press [F] to toggle mouse lock.\nDrag the title bar to move the GUI.\nUse the – / + button to collapse the GUI.\nUse the Aimbot tab for aimbot settings.\nUse the ESP tab for ESP settings."
info.TextColor3 = Color3.fromRGB(180, 180, 180)
info.Font = Enum.Font.Gotham
info.TextSize = 13
info.TextWrapped = true
info.TextXAlignment = Enum.TextXAlignment.Left
info.Parent = settingsScroll

-- ============================================================
-- MUISBEVRIJDING
-- ============================================================
local muisVrij = false
local function toggleMuisVrij()
    muisVrij = not muisVrij
    if muisVrij then
        muisStatus.Text = "MOUSE: FREE"
        muisStatus.TextColor3 = Color3.fromRGB(0, 255, 100)
    else
        muisStatus.Text = "MOUSE: LOCKED"
        muisStatus.TextColor3 = Color3.fromRGB(255, 200, 0)
    end
end
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F then toggleMuisVrij() end
end)
RunService.RenderStepped:Connect(function()
    if muisVrij then
        UserInputService.MouseIconEnabled = true
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
end)

-- ============================================================
-- ESP LOGICA
-- ============================================================
local itemHighlights = {}
local playerHighlights = {}
local itemLabels = {}

local function maakHighlight(parent, kleur)
    local h = parent:FindFirstChild("ESP_Highlight")
    if h then h.FillColor = kleur; h.OutlineColor = kleur; return end
    h = Instance.new("Highlight")
    h.Name = "ESP_Highlight"
    h.FillColor = kleur
    h.FillTransparency = 0.7
    h.OutlineColor = kleur
    h.OutlineTransparency = 0.2
    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    h.Parent = parent
end
local function verwijderHighlight(parent)
    local h = parent:FindFirstChild("ESP_Highlight")
    if h then h:Destroy() end
end
local function maakLabel(parent, tekst, kleur)
    local existing = parent:FindFirstChild("ESP_Label")
    if existing then
        local tl = existing:FindFirstChild("TextLabel")
        if tl then tl.Text = tekst; tl.TextColor3 = kleur end
        return
    end
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESP_Label"
    billboard.Size = UDim2.new(0, 200, 0, 30)
    billboard.StudsOffset = Vector3.new(0, 2, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = parent
    local textLabel = Instance.new("TextLabel")
    textLabel.Name = "TextLabel"
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = tekst
    textLabel.TextColor3 = kleur
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 14
    textLabel.TextStrokeTransparency = 0
    textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    textLabel.Parent = billboard
end
local function verwijderLabel(parent)
    local l = parent:FindFirstChild("ESP_Label")
    if l then l:Destroy() end
end

local function scanItems()
    if not itemESPEnabled then
        for obj in pairs(itemHighlights) do verwijderHighlight(obj) end
        for obj in pairs(itemLabels) do verwijderLabel(obj) end
        itemHighlights = {}; itemLabels = {}
        return
    end
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    local pos = character.HumanoidRootPart.Position
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local naam = obj.Name
            if itemSet[naam] or itemSet[normalize(naam)] then
                local afstand = (obj.Position - pos).Magnitude
                if afstand <= itemAfstand then
                    if not itemHighlights[obj] then maakHighlight(obj, itemKleur); itemHighlights[obj] = true end
                    if not itemLabels[obj] then maakLabel(obj, naam, itemKleur); itemLabels[obj] = true end
                else
                    if itemHighlights[obj] then verwijderHighlight(obj); itemHighlights[obj] = nil end
                    if itemLabels[obj] then verwijderLabel(obj); itemLabels[obj] = nil end
                end
            end
        end
    end
end

local function scanPlayers()
    if not playerESPEnabled and not guardESPEnabled and not policeESPEnabled and not npcESPEnabled then
        for obj in pairs(playerHighlights) do verwijderHighlight(obj) end
        playerHighlights = {}
        return
    end
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    local pos = character.HumanoidRootPart.Position
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChild("Humanoid") then
            local root = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso") or obj:FindFirstChild("UpperTorso")
            if root then
                local afstand = (root.Position - pos).Magnitude
                if afstand <= playerAfstand then
                    local naamLower = obj.Name:lower()
                    local isSpeler = Players:GetPlayerFromCharacter(obj) ~= nil and obj ~= LocalPlayer.Character
                    local isGuard = naamLower:find("guard") ~= nil
                    local isPolice = naamLower:find("police") ~= nil or naamLower:find("politie") ~= nil or naamLower:find("cop") ~= nil
                    local isNPC = not isSpeler and not isGuard and not isPolice
                    local actief, kleur = false, playerKleur
                    if isSpeler and playerESPEnabled then actief = true; kleur = playerKleur
                    elseif isGuard and guardESPEnabled then actief = true; kleur = guardKleur
                    elseif isPolice and policeESPEnabled then actief = true; kleur = policeKleur
                    elseif isNPC and npcESPEnabled then actief = true; kleur = npcKleur
                    end
                    if actief then
                        if not playerHighlights[obj] then maakHighlight(obj, kleur); playerHighlights[obj] = true end
                    else
                        if playerHighlights[obj] then verwijderHighlight(obj); playerHighlights[obj] = nil end
                    end
                else
                    if playerHighlights[obj] then verwijderHighlight(obj); playerHighlights[obj] = nil end
                end
            end
        end
    end
end

-- ============================================================
-- AIMBOT + FOV CIRCLE (lag-free)
-- ============================================================
local fovCircleGui = Instance.new("ScreenGui")
fovCircleGui.Name = "FOVCircle"
fovCircleGui.IgnoreGuiInset = true
fovCircleGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local fovCircle = Instance.new("Frame")
fovCircle.BackgroundTransparency = 1
fovCircle.Parent = fovCircleGui
local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = fovCircle
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(255, 255, 255)
fovStroke.Thickness = 2
fovStroke.Transparency = 0.3
fovStroke.Parent = fovCircle

local lastFOV = -1
local function updateFOVCircle()
    if lastFOV == aimbotFOV then
        fovCircle.Visible = aimbotEnabled
        return
    end
    lastFOV = aimbotFOV
    fovCircle.Size = UDim2.new(0, aimbotFOV * 2, 0, aimbotFOV * 2)
    fovCircle.Position = UDim2.new(0.5, -aimbotFOV, 0.5, -aimbotFOV)
    fovCircle.Visible = aimbotEnabled
end

local npcCache = {}
local npcCacheTime = 0
local function refreshNpcCache()
    local now = tick()
    if now - npcCacheTime < 2 then return end
    npcCacheTime = now
    npcCache = {}
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChild("Humanoid") then
            table.insert(npcCache, obj)
        end
    end
end

local function getTarget()
    local character = LocalPlayer.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return nil end
    local camera = workspace.CurrentCamera
    local screenCenter = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
    local closest, closestDist = nil, aimbotFOV

    if aimbotTeamMode == "Players" then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local partName = aimbotTargetMode == "Head" and "Head" or (aimbotTargetMode == "Body" and "UpperTorso" or "LowerTorso")
                local targetPart = player.Character:FindFirstChild(partName) or player.Character:FindFirstChild("HumanoidRootPart")
                if targetPart then
                    local screenPos, onScreen = camera:WorldToViewportPoint(targetPart.Position)
                    if onScreen then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                        if dist < closestDist then closestDist = dist; closest = targetPart end
                    end
                end
            end
        end
        return closest
    end

    refreshNpcCache()
    for _, obj in ipairs(npcCache) do
        local naamLower = obj.Name:lower()
        local isGuard = naamLower:find("guard") ~= nil
        local isPolice = naamLower:find("police") ~= nil or naamLower:find("politie") ~= nil or naamLower:find("cop") ~= nil
        local isNPC = not isGuard and not isPolice and not Players:GetPlayerFromCharacter(obj)
        local match = (aimbotTeamMode == "Guards" and isGuard)
            or (aimbotTeamMode == "Police" and isPolice)
            or (aimbotTeamMode == "NPCs" and isNPC)
        if match then
            local partName = aimbotTargetMode == "Head" and "Head" or (aimbotTargetMode == "Body" and "UpperTorso" or "LowerTorso")
            local targetPart = obj:FindFirstChild(partName) or obj:FindFirstChild("HumanoidRootPart")
            if targetPart then
                local screenPos, onScreen = camera:WorldToViewportPoint(targetPart.Position)
                if onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                    if dist < closestDist then closestDist = dist; closest = targetPart end
                end
            end
        end
    end
    return closest
end

local cachedTarget = nil
local lastTargetScan = 0

RunService.RenderStepped:Connect(function()
    if aimbotEnabled then
        updateFOVCircle()

        local now = tick()
        if now - lastTargetScan > 0.15 then
            cachedTarget = getTarget()
            lastTargetScan = now
        end

        if cachedTarget and cachedTarget.Parent then
            local camera = workspace.CurrentCamera
            local predictedPos = cachedTarget.Position + cachedTarget.AssemblyLinearVelocity * (aimbotPrediction / 10)
            local targetCFrame = CFrame.new(camera.CFrame.Position, predictedPos)
            camera.CFrame = camera.CFrame:Lerp(targetCFrame, math.clamp(1 / (aimbotSmoothness / 10), 0.01, 1))
        end
    else
        fovCircle.Visible = false
    end
end)

-- Scannen
task.spawn(function()
    while task.wait(1.5) do
        if itemESPEnabled then scanItems() end
        if playerESPEnabled or guardESPEnabled or policeESPEnabled or npcESPEnabled then scanPlayers() end
    end
end)

tabs["Aimbot"].MouseButton1Click:Fire()
print("sefscript geladen! Druk op F om de muis vrij te maken.")
