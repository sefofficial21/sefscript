-- ============================================================
-- SEFSCRIPT - Criminal Simulator ESP (v11 - high-end loading + exact names + working colors)
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local TITEL = "sefscript"

-- ============================================================
-- ITEM NAMEN (exact uit jouw lijst)
-- ============================================================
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

-- Genormaliseerde lookup: lowercase, zonder spaties en zonder leestekens
local function normalize(s)
    return s:lower():gsub("%s+", ""):gsub("[%p]", "")
end

local itemSet = {}
for _, naam in ipairs(ITEM_NAMEN) do
    itemSet[normalize(naam)] = true
    -- ook exacte naam zonder normalisatie toevoegen
    itemSet[naam] = true
end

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

-- ============================================================
-- HIGH-END LAADSCHERM
-- ============================================================
local loadingGui = Instance.new("ScreenGui")
loadingGui.Name = "LaadScherm"
loadingGui.IgnoreGuiInset = true
loadingGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local loadingFrame = Instance.new("Frame")
loadingFrame.Size = UDim2.new(1, 0, 1, 0)
loadingFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
loadingFrame.Parent = loadingGui

local glow = Instance.new("Frame")
glow.Size = UDim2.new(0, 700, 0, 260)
glow.Position = UDim2.new(0.5, -350, 0.5, -130)
glow.BackgroundColor3 = guiAccent
glow.BackgroundTransparency = 0.75
glow.BorderSizePixel = 0
glow.Parent = loadingFrame
local glowCorner = Instance.new("UICorner")
glowCorner.CornerRadius = UDim.new(0, 60)
glowCorner.Parent = glow

local welcomeLabel = Instance.new("TextLabel")
welcomeLabel.Size = UDim2.new(0, 800, 0, 100)
welcomeLabel.Position = UDim2.new(0.5, -400, 0.5, -110)
welcomeLabel.BackgroundTransparency = 1
welcomeLabel.Text = "Welcome to sefscript"
welcomeLabel.TextColor3 = guiAccent
welcomeLabel.Font = Enum.Font.GothamBlack
welcomeLabel.TextSize = 56
welcomeLabel.TextTransparency = 1
welcomeLabel.Parent = loadingFrame

local subLabel = Instance.new("TextLabel")
subLabel.Size = UDim2.new(0, 800, 0, 50)
subLabel.Position = UDim2.new(0.5, -400, 0.5, 0)
subLabel.BackgroundTransparency = 1
subLabel.Text = "CRIMINAL SIMULATOR ESP"
subLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
subLabel.Font = Enum.Font.GothamMedium
subLabel.TextSize = 20
subLabel.TextTransparency = 1
subLabel.Parent = loadingFrame

local discordLabel = Instance.new("TextLabel")
discordLabel.Size = UDim2.new(0, 800, 0, 40)
discordLabel.Position = UDim2.new(0.5, -400, 0.5, 90)
discordLabel.BackgroundTransparency = 1
discordLabel.Text = "Add 16s_ on Discord to report bugs"
discordLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
discordLabel.Font = Enum.Font.GothamBold
discordLabel.TextSize = 18
discordLabel.TextTransparency = 1
discordLabel.Parent = loadingFrame

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0, 500, 0, 8)
barBg.Position = UDim2.new(0.5, -250, 0.5, 160)
barBg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
barBg.BorderSizePixel = 0
barBg.Parent = loadingFrame

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = guiAccent
barFill.BorderSizePixel = 0
barFill.Parent = barBg

local fadeIn1 = TweenService:Create(welcomeLabel, TweenInfo.new(1, Enum.EasingStyle.Back), {TextTransparency = 0})
local fadeIn2 = TweenService:Create(subLabel, TweenInfo.new(1, Enum.EasingStyle.Quad), {TextTransparency = 0})
local fadeIn3 = TweenService:Create(discordLabel, TweenInfo.new(1, Enum.EasingStyle.Quad), {TextTransparency = 0})
local barAnim = TweenService:Create(barFill, TweenInfo.new(2.5, Enum.EasingStyle.Quad), {Size = UDim2.new(1, 0, 1, 0)})

fadeIn1:Play()
fadeIn2:Play()
fadeIn3:Play()
barAnim:Play()

task.wait(3)

local fadeOut1 = TweenService:Create(welcomeLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {TextTransparency = 1})
local fadeOut2 = TweenService:Create(subLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {TextTransparency = 1})
local fadeOut3 = TweenService:Create(discordLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {TextTransparency = 1})
local barFade1 = TweenService:Create(barBg, TweenInfo.new(0.8), {BackgroundTransparency = 1})
local barFade2 = TweenService:Create(barFill, TweenInfo.new(0.8), {BackgroundTransparency = 1})

fadeOut1:Play()
fadeOut2:Play()
fadeOut3:Play()
barFade1:Play()
barFade2:Play()
fadeOut1.Completed:Wait()

loadingGui:Destroy()

-- ============================================================
-- GUI
-- ============================================================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SefscriptESP"
screenGui.ResetOnSpawn = false
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 440, 0, 560)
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
title.Text = TITEL .. " | CRIMINAL ESP"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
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
local dragging = false
local dragStart, startPos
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

local espContent, espScroll = maakTab("ESP")
local colorsContent, colorsScroll = maakTab("Colors")
local settingsContent, settingsScroll = maakTab("Settings")

local guiOpen = true
collapseBtn.MouseButton1Click:Connect(function()
    guiOpen = not guiOpen
    body.Visible = guiOpen
    mainFrame.Size = guiOpen and UDim2.new(0, 440, 0, 560) or UDim2.new(0, 440, 0, 54)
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
-- ESP TAB
-- ============================================================
local itemAdd = maakCategorie(espScroll, "ITEM ESP")
itemAdd((function()
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 36)
    f.BackgroundTransparency = 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3 = panelColor
    btn.Text = "Item ESP: OFF"
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = f
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn
    local staat = false
    btn.MouseButton1Click:Connect(function()
        staat = not staat
        itemESPEnabled = staat
        btn.Text = "Item ESP: " .. (staat and "ON" or "OFF")
        btn.TextColor3 = staat and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(200, 200, 200)
    end)
    return f
end)(), 36)

itemAdd((function()
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 58)
    f.BackgroundTransparency = 1
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 18)
    label.BackgroundTransparency = 1
    label.Text = "Detection Range: 10"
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
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = itemKleur
    fill.BorderSizePixel = 0
    fill.Parent = sliderBg
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill
    local sliderDragging = false
    local function update(mouseX)
        local rel = math.clamp((mouseX - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
        local val = math.floor(10 + 590 * rel)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        label.Text = "Detection Range: " .. val
        itemAfstand = val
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
end)(), 58)

local playerAdd = maakCategorie(espScroll, "PLAYER / NPC ESP")

local function voegToggleToe(addFn, tekst, callback)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 36)
    f.BackgroundTransparency = 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundColor3 = panelColor
    btn.Text = tekst .. ": OFF"
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.Parent = f
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = btn
    local staat = false
    btn.MouseButton1Click:Connect(function()
        staat = not staat
        callback(staat)
        btn.Text = tekst .. ": " .. (staat and "ON" or "OFF")
        btn.TextColor3 = staat and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(200, 200, 200)
    end)
    addFn(f, 36)
end

voegToggleToe(playerAdd, "Player ESP", function(v) playerESPEnabled = v end)
voegToggleToe(playerAdd, "Guard ESP", function(v) guardESPEnabled = v end)
voegToggleToe(playerAdd, "Police ESP", function(v) policeESPEnabled = v end)
voegToggleToe(playerAdd, "NPC ESP", function(v) npcESPEnabled = v end)

playerAdd((function()
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 58)
    f.BackgroundTransparency = 1
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 18)
    label.BackgroundTransparency = 1
    label.Text = "Detection Range: 10"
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
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = playerKleur
    fill.BorderSizePixel = 0
    fill.Parent = sliderBg
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill
    local sliderDragging = false
    local function update(mouseX)
        local rel = math.clamp((mouseX - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
        local val = math.floor(10 + 990 * rel)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        label.Text = "Detection Range: " .. val
        playerAfstand = val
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
end)(), 58)

-- ============================================================
-- COLORS TAB (directe updates op bestaande highlights/labels)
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
    {naam = "Item ESP", setter = function(c)
        itemKleur = c
        for obj, _ in pairs(itemHighlights) do maakHighlight(obj, itemKleur) end
        for obj, _ in pairs(itemLabels) do maakLabel(obj, obj.Name, itemKleur) end
    end},
    {naam = "Player ESP", setter = function(c)
        playerKleur = c
        for obj, _ in pairs(playerHighlights) do
            if Players:GetPlayerFromCharacter(obj) then maakHighlight(obj, playerKleur) end
        end
    end},
    {naam = "Guard ESP", setter = function(c)
        guardKleur = c
        for obj, _ in pairs(playerHighlights) do
            if obj.Name:lower():find("guard") then maakHighlight(obj, guardKleur) end
        end
    end},
    {naam = "Police ESP", setter = function(c)
        policeKleur = c
        for obj, _ in pairs(playerHighlights) do
            local n = obj.Name:lower()
            if n:find("police") or n:find("politie") or n:find("cop") then maakHighlight(obj, policeKleur) end
        end
    end},
    {naam = "NPC ESP", setter = function(c)
        npcKleur = c
        for obj, _ in pairs(playerHighlights) do
            if not Players:GetPlayerFromCharacter(obj) and not obj.Name:lower():find("guard") and not obj.Name:lower():find("police") and not obj.Name:lower():find("politie") and not obj.Name:lower():find("cop") then
                maakHighlight(obj, npcKleur)
            end
        end
    end},
    {naam = "GUI Theme", setter = function(c)
        guiAccent = c
        titleBar.BackgroundColor3 = c
        stroke.Color = c
        collapseBtn.BackgroundColor3 = c
        for naam, btn in pairs(tabs) do
            if btn.BackgroundColor3 ~= panelColor then btn.BackgroundColor3 = c end
        end
    end},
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
        btn.MouseButton1Click:Connect(function()
            target.setter(vk.kleur)
        end)
    end
end

-- ============================================================
-- SETTINGS TAB
-- ============================================================
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, 0, 0, 90)
info.BackgroundTransparency = 1
info.Text = "Press [F] to toggle mouse lock.\nDrag the title bar to move the GUI.\nUse the – / + button to collapse the GUI.\nOpen categories in ESP to toggle them."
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
    if input.KeyCode == Enum.KeyCode.F then
        toggleMuisVrij()
    end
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
    if h then
        h.FillColor = kleur
        h.OutlineColor = kleur
        return
    end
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
        existing.TextLabel.Text = tekst
        existing.TextLabel.TextColor3 = kleur
        return
    end
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESP_Label"
    billboard.Size = UDim2.new(0, 200, 0, 30)
    billboard.StudsOffset = Vector3.new(0, 2, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = parent

    local textLabel = Instance.new("TextLabel")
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
        for obj, _ in pairs(itemHighlights) do verwijderHighlight(obj) end
        for obj, _ in pairs(itemLabels) do verwijderLabel(obj) end
        itemHighlights = {}
        itemLabels = {}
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
                    if not itemHighlights[obj] then
                        maakHighlight(obj, itemKleur)
                        itemHighlights[obj] = true
                    end
                    if not itemLabels[obj] then
                        maakLabel(obj, naam, itemKleur)
                        itemLabels[obj] = true
                    end
                else
                    if itemHighlights[obj] then
                        verwijderHighlight(obj)
                        itemHighlights[obj] = nil
                    end
                    if itemLabels[obj] then
                        verwijderLabel(obj)
                        itemLabels[obj] = nil
                    end
                end
            end
        end
    end
end

local function scanPlayers()
    if not playerESPEnabled and not guardESPEnabled and not policeESPEnabled and not npcESPEnabled then
        for obj, _ in pairs(playerHighlights) do verwijderHighlight(obj) end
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
                    local isSpeler = Players:GetPlayerFromCharacter(obj) ~= nil
                    local isGuard = naamLower:find("guard") ~= nil
                    local isPolice = naamLower:find("police") ~= nil or naamLower:find("politie") ~= nil or naamLower:find("cop") ~= nil
                    local isNPC = not isSpeler and not isGuard and not isPolice

                    local actief = false
                    local kleur = playerKleur
                    if isSpeler and playerESPEnabled then actief = true; kleur = playerKleur
                    elseif isGuard and guardESPEnabled then actief = true; kleur = guardKleur
                    elseif isPolice and policeESPEnabled then actief = true; kleur = policeKleur
                    elseif isNPC and npcESPEnabled then actief = true; kleur = npcKleur
                    end

                    if actief then
                        if not playerHighlights[obj] then
                            maakHighlight(obj, kleur)
                            playerHighlights[obj] = true
                        end
                    else
                        if playerHighlights[obj] then
                            verwijderHighlight(obj)
                            playerHighlights[obj] = nil
                        end
                    end
                else
                    if playerHighlights[obj] then
                        verwijderHighlight(obj)
                        playerHighlights[obj] = nil
                    end
                end
            end
        end
    end
end

-- Scannen maar 1x per 1.5 seconde, en alleen als een toggle aan staat
task.spawn(function()
    while task.wait(1.5) do
        if itemESPEnabled then scanItems() end
        if playerESPEnabled or guardESPEnabled or policeESPEnabled or npcESPEnabled then scanPlayers() end
    end
end)

tabs["ESP"].MouseButton1Click:Fire()
print("sefscript geladen! Druk op F om de muis vrij te maken.")
