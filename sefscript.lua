-- ==========================================
-- Sefscript GUI (F1 = muis vrij, 2 sliders, alle items, max 25 highlights, geen lag)
-- ==========================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local playerGui = LocalPlayer:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("SefscriptLoader") then playerGui.SefscriptLoader:Destroy() end
if playerGui:FindFirstChild("Sefscript") then playerGui.Sefscript:Destroy() end

-- ==========================================
-- LAADSCHERM
-- ==========================================
local LoaderGui = Instance.new("ScreenGui")
LoaderGui.Name = "SefscriptLoader"
LoaderGui.ResetOnSpawn = false
LoaderGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
LoaderGui.DisplayOrder = 999
LoaderGui.Parent = playerGui

local LoaderFrame = Instance.new("Frame")
LoaderFrame.Size = UDim2.new(0, 300, 0, 120)
LoaderFrame.Position = UDim2.new(0.5, -150, 0.5, -60)
LoaderFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
LoaderFrame.BorderSizePixel = 0
LoaderFrame.Parent = LoaderGui

local LoaderCorner = Instance.new("UICorner")
LoaderCorner.CornerRadius = UDim.new(0, 12)
LoaderCorner.Parent = LoaderFrame

local LoaderStroke = Instance.new("UIStroke")
LoaderStroke.Color = Color3.fromRGB(100, 200, 255)
LoaderStroke.Thickness = 1
LoaderStroke.Parent = LoaderFrame

local LoaderTitle = Instance.new("TextLabel")
LoaderTitle.Size = UDim2.new(1, -20, 0, 40)
LoaderTitle.Position = UDim2.new(0, 12, 0, 10)
LoaderTitle.BackgroundTransparency = 1
LoaderTitle.Text = "👨‍💻 SEFOFFICIAL"
LoaderTitle.TextColor3 = Color3.fromRGB(220, 220, 255)
LoaderTitle.Font = Enum.Font.GothamBold
LoaderTitle.TextSize = 15
LoaderTitle.TextXAlignment = Enum.TextXAlignment.Left
LoaderTitle.Parent = LoaderFrame

local LoaderSub = Instance.new("TextLabel")
LoaderSub.Size = UDim2.new(1, -20, 0, 18)
LoaderSub.Position = UDim2.new(0, 12, 0, 38)
LoaderSub.BackgroundTransparency = 1
LoaderSub.Text = "SEFSCRIPT LOADING..."
LoaderSub.TextColor3 = Color3.fromRGB(150, 150, 180)
LoaderSub.Font = Enum.Font.Gotham
LoaderSub.TextSize = 11
LoaderSub.TextXAlignment = Enum.TextXAlignment.Left
LoaderSub.Parent = LoaderFrame

local BarBg = Instance.new("Frame")
BarBg.Size = UDim2.new(1, -40, 0, 14)
BarBg.Position = UDim2.new(0, 20, 0, 76)
BarBg.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
BarBg.BorderSizePixel = 0
BarBg.Parent = LoaderFrame

local BarBgCorner = Instance.new("UICorner")
BarBgCorner.CornerRadius = UDim.new(0, 6)
BarBgCorner.Parent = BarBg

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
BarFill.BorderSizePixel = 0
BarFill.Parent = BarBg

local BarFillCorner = Instance.new("UICorner")
BarFillCorner.CornerRadius = UDim.new(0, 6)
BarFillCorner.Parent = BarFill

task.spawn(function()
    for i = 0, 100 do
        BarFill.Size = UDim2.new(i / 100, 0, 1, 0)
        task.wait(0.02)
    end
end)

task.wait(2.2)
LoaderGui:Destroy()

-- ==========================================
-- HOOFD GUI
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Sefscript"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = playerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 310, 0, 470)
MainFrame.Position = UDim2.new(0.5, -155, 0.5, -235)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(60, 60, 80)
MainStroke.Thickness = 1
MainStroke.Parent = MainFrame

local Watermark = Instance.new("TextLabel")
Watermark.Size = UDim2.new(1, -20, 0, 60)
Watermark.Position = UDim2.new(0, 10, 1, -80)
Watermark.BackgroundTransparency = 1
Watermark.Text = "👨‍💻 SEFOFFICIAL"
Watermark.TextColor3 = Color3.fromRGB(255, 80, 80)
Watermark.TextTransparency = 0.75
Watermark.Font = Enum.Font.GothamBold
Watermark.TextSize = 26
Watermark.TextXAlignment = Enum.TextXAlignment.Center
Watermark.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 32)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -70, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "👨‍💻 SEFOFFICIAL"
Title.TextColor3 = Color3.fromRGB(220, 220, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 24, 0, 24)
MinimizeBtn.Position = UDim2.new(1, -58, 0, 4)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 100)
MinimizeBtn.Text = "—"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 13
MinimizeBtn.Parent = TitleBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 5)
MinCorner.Parent = MinimizeBtn

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -30, 0, 4)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 5)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -16, 1, -42)
Scroll.Position = UDim2.new(0, 8, 0, 36)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 3
Scroll.ScrollBarImageColor3 = Color3.fromRGB(100, 200, 255)
Scroll.Parent = MainFrame

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 5)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Parent = Scroll

local isCollapsed = false
MinimizeBtn.MouseButton1Click:Connect(function()
    isCollapsed = not isCollapsed
    Scroll.Visible = not isCollapsed
    MainFrame.Size = isCollapsed and UDim2.new(0, 310, 0, 32) or UDim2.new(0, 310, 0, 470)
    MinimizeBtn.Text = isCollapsed and "+" or "—"
end)

local dragging, dragInput, dragStart, startPos
TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
TitleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local playerEspEnabled = false
local playerCategory = "all"
local playerRange = 500
local itemEspEnabled = false
local itemRange = 500
local minRange = 50
local maxRange = 1000
local MAX_ITEM_HIGHLIGHTS = 25
local createdHighlights = {}
local itemTags = {}
local itemCache = {} -- cache van items in de buurt

local function createButton(text, callback, parent, defaultColor, height)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -8, 0, height or 28)
    Btn.BackgroundColor3 = defaultColor or Color3.fromRGB(35, 35, 50)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(230, 230, 245)
    Btn.Font = Enum.Font.Gotham
    Btn.TextSize = 12
    Btn.AutoButtonColor = false
    Btn.Parent = parent or Scroll

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Btn

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(90, 90, 130)
    Stroke.Thickness = 1
    Stroke.Parent = Btn

    Btn.MouseButton1Click:Connect(function()
        callback(Btn, Stroke)
    end)
    return Btn
end

local function getCategoryFromText(txt)
    local all = txt:lower()
    if all:find("police") or all:find("cop") or all:find("sheriff") or all:find("officer") or all:find("detective") then
        return "police"
    elseif all:find("guard") or all:find("security") then
        return "guard"
    else
        return "npc"
    end
end

local function getNpcCategory(model)
    local parts = { model.Name }
    if model:FindFirstChild("Humanoid") and model.Humanoid.DisplayName ~= "" then
        table.insert(parts, model.Humanoid.DisplayName)
    end
    for _, child in ipairs(model:GetChildren()) do
        if child:IsA("StringValue") or child:IsA("ObjectValue") then
            table.insert(parts, tostring(child.Value))
            table.insert(parts, child.Name)
        end
    end
    for attrName, attrValue in pairs(model:GetAttributes()) do
        if type(attrValue) == "string" then
            table.insert(parts, attrValue)
        end
        table.insert(parts, attrName)
    end
    return getCategoryFromText(table.concat(parts, " "))
end

local function setHighlight(instance, enabled, color)
    local existing = instance:FindFirstChild("ESP_Highlight")
    if enabled and not existing then
        if #createdHighlights >= MAX_ITEM_HIGHLIGHTS then return end
        local h = Instance.new("Highlight")
        h.Name = "ESP_Highlight"
        h.Parent = instance
        h.FillColor = color
        h.OutlineColor = Color3.fromRGB(255, 255, 255)
        h.FillTransparency = 0.5
        h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        createdHighlights[instance] = h
    elseif not enabled and existing then
        existing:Destroy()
        createdHighlights[instance] = nil
    elseif enabled and existing then
        existing.FillColor = color
        existing.OutlineColor = Color3.fromRGB(255, 255, 255)
        existing.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    end
end

local npcCache = {}

local function updatePlayerESP()
    local myPos = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myPos then return end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local cat = getCategoryFromText(player.Name .. " " .. (player.Team and player.Team.Name or ""))
            local shouldShow = false
            local color = Color3.fromRGB(80, 255, 120)

            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local dist = root and (root.Position - myPos.Position).Magnitude or 0
            local inRange = dist <= playerRange

            if playerEspEnabled and inRange then
                if playerCategory == "all" then
                    shouldShow = true
                    if cat == "police" then color = Color3.fromRGB(80, 120, 255)
                    elseif cat == "guard" then color = Color3.fromRGB(255, 60, 60)
                    else color = Color3.fromRGB(80, 255, 120) end
                elseif playerCategory == "police" and cat == "police" then
                    shouldShow = true
                    color = Color3.fromRGB(80, 120, 255)
                elseif playerCategory == "guard" and cat == "guard" then
                    shouldShow = true
                    color = Color3.fromRGB(255, 60, 60)
                elseif playerCategory == "npc" and cat == "npc" then
                    shouldShow = true
                    color = Color3.fromRGB(80, 255, 120)
                end
            end
            setHighlight(player.Character, shouldShow, color)
        end
    end

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj ~= LocalPlayer.Character and obj:FindFirstChildOfClass("Humanoid") then
            if not Players:GetPlayerFromCharacter(obj) and not npcCache[obj] then
                npcCache[obj] = getNpcCategory(obj)
            end
        end
    end

    for obj, cat in pairs(npcCache) do
        if obj.Parent == nil then
            npcCache[obj] = nil
        else
            local shouldShow = false
            local color = Color3.fromRGB(80, 255, 120)
            local root = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
            local dist = root and (root.Position - myPos.Position).Magnitude or 9999
            local inRange = dist <= playerRange

            if playerEspEnabled and inRange then
                if playerCategory == "all" then
                    shouldShow = true
                    if cat == "police" then color = Color3.fromRGB(80, 120, 255)
                    elseif cat == "guard" then color = Color3.fromRGB(255, 60, 60)
                    else color = Color3.fromRGB(80, 255, 120) end
                elseif playerCategory == "police" and cat == "police" then
                    shouldShow = true
                    color = Color3.fromRGB(80, 120, 255)
                elseif playerCategory == "guard" and cat == "guard" then
                    shouldShow = true
                    color = Color3.fromRGB(255, 60, 60)
                elseif playerCategory == "npc" and cat == "npc" then
                    shouldShow = true
                    color = Color3.fromRGB(80, 255, 120)
                end
            end
            setHighlight(obj, shouldShow, color)
        end
    end
end

local function cleanItemName(rawName)
    local name = tostring(rawName)
    name = name:gsub("^.*/", "")
    name = name:gsub("%.%.*$", "")
    name = name:gsub("^%s+", ""):gsub("%s+$", "")
    return name
end

-- Alleen echte items; sluit gebouwen/voertuigen/omgeving uit
local function isItemObject(obj)
    if not (obj:IsA("BasePart") or obj:IsA("Model")) then return false end
    if obj:FindFirstChildOfClass("Humanoid") then return false end
    if Players:GetPlayerFromCharacter(obj) then return false end
    if obj.Name == "Baseplate" or obj.Name == "Workspace" then return false end

    if obj:IsA("BasePart") and obj.Parent and obj.Parent:IsA("Model") then
        return false
    end

    local n = cleanItemName(obj.Name):lower()

    if n == "part" or n == "parts" or n:find("rimpart") or n:find("hitbox")
        or n:find("spawn") or n:find("location") or n:find("point") or n:find("area") or n:find("zone")
        or n:find("pad") or n:find("marker") or n:find("floor") or n:find("wall") or n:find("door")
        or n:find("building") or n:find("house") or n:find("character") or n:find("humanoid")
        or n:find("truck") or n:find("loader") or n:find("vehicle") or n:find("car")
        or n:find("wheel") or n:find("engine") or n:find("chassis") or n:find("trailer")
        or n:find("forklift") or n:find("container")
        or n:find("tree") or n:find("fence") or n:find("bush") or n:find("grass")
        or n:find("shelf") or n:find("stairs") or n:find("lamp") or n:find("booth")
        or n:find("chopshop") or n:find("shop") or n:find("road") or n:find("shell")
        or n:find("frame") or n:find("environment") or n:find("fountain")
        or n:find("bench") or n:find("street") or n:find("sign") or n:find("pole")
        or n:find("mailbox") or n:find("hydrant") or n:find("trash") or n:find("bin") then
        return false
    end

    return n:find("bag") or n:find("safe") or n:find("gold") or n:find("ring") or n:find("loot")
        or n:find("cash") or n:find("money") or n:find("case") or n:find("crate") or n:find("box")
        or n:find("item") or n:find("drop") or n:find("pickup") or n:find("vault") or n:find("weapon")
        or n:find("gun") or n:find("ammo") or n:find("key") or n:find("tool") or n:find("collect")
        or n:find("diamond") or n:find("jewel") or n:find("treasure") or n:find("artifact")
        or n:find("drug") or n:find("coke") or n:find("weed") or n:find("meth") or n:find("brick")
        or n:find("gallery") or n:find("bank") or n:find("pallet") or n:find("tv")
        or n:find("iphone") or n:find("phone") or n:find("handbag") or n:find("purse")
        or n:find("jewelry") or n:find("jewerly") or n:find("cashbox") or n:find("goldbar")
        or n:find("gold bar") or n:find("laptop") or n:find("computer") or n:find("watch")
        or n:find("necklace") or n:find("bracelet") or n:find("painting") or n:find("art")
        or n:find("tvstand") or n:find("speaker") or n:find("headphone")
        or n:find("microwave") or n:find("oven") or n:find("fridge") or n:find("radio")
        or n:find("camera") or n:find("console") or n:find("tablet") or n:find("ipad")
        or n:find("samsung") or n:find("apple") or n:find("coin") or n:find("bar")
        or n:find("crypto") or n:find("cold key") or n:find("black card") or n:find("card")
        or n:find("silver") or n:find("scooter") or n:find("bicycle") or n:find("bike")
        or n:find("drone") or n:find("vase") or n:find("starry") or n:find("malevich")
        or n:find("egg") or n:find("dragon")
end

local function addItemTag(obj)
    if itemTags[obj] then return end
    if obj:FindFirstChild("ItemNameGui", true) then return end

    local part = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
    if not part then return end

    local gui = Instance.new("BillboardGui")
    gui.Name = "ItemNameGui"
    gui.Size = UDim2.new(0, 150, 0, 24)
    gui.StudsOffset = Vector3.new(0, 2, 0)
    gui.AlwaysOnTop = true
    gui.MaxDistance = itemRange
    gui.Parent = part

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = cleanItemName(obj.Name)
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextStrokeTransparency = 0
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
    label.Parent = gui

    itemTags[obj] = gui
end

local function clearAllItemTags()
    for obj, gui in pairs(itemTags) do
        if gui then gui:Destroy() end
    end
    itemTags = {}
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") or obj:IsA("Model") then
            local g = obj:FindFirstChild("ItemNameGui")
            if g then g:Destroy() end
        end
    end
end

local function scanItemsOnce()
    local myPos = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myPos then return end
    itemCache = {}
    local count = 0
    for _, obj in ipairs(workspace:GetDescendants()) do
        if count >= MAX_ITEM_HIGHLIGHTS then break end
        if isItemObject(obj) then
            local pos = obj:IsA("Model") and obj:GetPivot().Position or obj.Position
            if (pos - myPos.Position).Magnitude <= itemRange then
                itemCache[obj] = true
                count = count + 1
                local existing = obj:FindFirstChild("ItemESP_Highlight")
                if not existing then
                    local h = Instance.new("Highlight")
                    h.Name = "ItemESP_Highlight"
                    h.Parent = obj
                    h.FillColor = Color3.fromRGB(80, 255, 120)
                    h.OutlineColor = Color3.fromRGB(255, 255, 255)
                    h.FillTransparency = 0.6
                    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    createdHighlights[obj] = h
                end
                addItemTag(obj)
            end
        end
    end
end

local function clearItemESP()
    for inst, h in pairs(createdHighlights) do
        if h and h.Name == "ItemESP_Highlight" then
            h:Destroy()
            createdHighlights[inst] = nil
        end
    end
    clearAllItemTags()
    itemCache = {}
end

local function updateItemESP()
    if not itemEspEnabled then return end
    local myPos = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myPos then return end
    for obj, gui in pairs(itemTags) do
        if obj.Parent == nil or gui.Parent == nil then
            itemTags[obj] = nil
        else
            local pos = obj:IsA("Model") and obj:GetPivot().Position or obj.Position
            local dist = (pos - myPos.Position).Magnitude
            gui.Enabled = dist <= itemRange
            local h = obj:FindFirstChild("ItemESP_Highlight")
            if h then
                h.Enabled = dist <= itemRange
            end
        end
    end
end

local function createSection(titleText, headerColor)
    local Section = Instance.new("Frame")
    Section.Size = UDim2.new(1, -8, 0, 28)
    Section.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    Section.BorderSizePixel = 0
    Section.Parent = Scroll

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Section

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(70, 70, 100)
    Stroke.Thickness = 1
    Stroke.Parent = Section

    local HeaderBtn = Instance.new("TextButton")
    HeaderBtn.Size = UDim2.new(1, 0, 0, 28)
    HeaderBtn.BackgroundTransparency = 1
    HeaderBtn.Text = titleText .. "  ▶"
    HeaderBtn.TextColor3 = headerColor
    HeaderBtn.Font = Enum.Font.GothamBold
    HeaderBtn.TextSize = 12
    HeaderBtn.TextXAlignment = Enum.TextXAlignment.Left
    HeaderBtn.Parent = Section

    local Content = Instance.new("Frame")
    Content.Size = UDim2.new(1, 0, 0, 0)
    Content.BackgroundTransparency = 1
    Content.Parent = Section
    Content.Position = UDim2.new(0, 0, 0, 28)

    local ContentList = Instance.new("UIListLayout")
    ContentList.Padding = UDim.new(0, 4)
    ContentList.SortOrder = Enum.SortOrder.LayoutOrder
    ContentList.Parent = Content

    local isOpen = false

    local function update()
        local total = 0
        for _, child in ipairs(Content:GetChildren()) do
            if child:IsA("GuiObject") then
                total = total + child.Size.Y.Offset + 4
            end
        end
        if isOpen then
            Section.Size = UDim2.new(1, -8, 0, 28 + total + 6)
            Content.Size = UDim2.new(1, 0, 0, total)
        else
            Section.Size = UDim2.new(1, -8, 0, 28)
            Content.Size = UDim2.new(1, 0, 0, 0)
        end
        Content.Visible = isOpen
        HeaderBtn.Text = titleText .. (isOpen and "  ▼" or "  ▶")
    end

    HeaderBtn.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        update()
    end)

    update()
    return Content, update
end

-- PLAYER ESP
local playerContent, updatePlayerSection = createSection("PLAYER ESP", Color3.fromRGB(100, 200, 255))

local playerToggleBtn = createButton("Player ESP : OFF", function(b, stroke)
    playerEspEnabled = not playerEspEnabled
    if playerEspEnabled then
        b.Text = "Player ESP : ON"
        b.BackgroundColor3 = Color3.fromRGB(50, 120, 80)
        stroke.Color = Color3.fromRGB(80, 200, 120)
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        b.Text = "Player ESP : OFF"
        b.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
        stroke.Color = Color3.fromRGB(70, 70, 100)
        b.TextColor3 = Color3.fromRGB(230, 230, 245)
    end
    updatePlayerESP()
end, playerContent, Color3.fromRGB(35, 35, 50), 28)

local playerButtons = {}
local function refreshPlayerButtons()
    for cat, data in pairs(playerButtons) do
        if cat == playerCategory then
            data.Btn.BackgroundColor3 = Color3.fromRGB(50, 120, 80)
            data.Stroke.Color = Color3.fromRGB(80, 200, 120)
            data.Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            data.Btn.BackgroundColor3 = data.DefaultColor
            data.Stroke.Color = Color3.fromRGB(70, 70, 100)
            data.Btn.TextColor3 = Color3.fromRGB(230, 230, 245)
        end
    end
end

local function createPlayerCategoryButton(label, category, defaultColor)
    local Btn = createButton(label, function(b, stroke)
        playerCategory = category
        refreshPlayerButtons()
        updatePlayerESP()
    end, playerContent, defaultColor, 26)
    playerButtons[category] = { Btn = Btn, Stroke = Btn:FindFirstChildOfClass("UIStroke"), DefaultColor = defaultColor }
    updatePlayerSection()
    return Btn
end

createPlayerCategoryButton("All", "all", Color3.fromRGB(70, 50, 100))
createPlayerCategoryButton("Police", "police", Color3.fromRGB(40, 70, 130))
createPlayerCategoryButton("Guard", "guard", Color3.fromRGB(120, 100, 30))
createPlayerCategoryButton("NPC", "npc", Color3.fromRGB(40, 110, 70))

refreshPlayerButtons()

-- Player range slider
local playerRangeLabel = Instance.new("TextLabel")
playerRangeLabel.Size = UDim2.new(1, -8, 0, 16)
playerRangeLabel.BackgroundTransparency = 1
playerRangeLabel.Text = "Player Range: " .. playerRange
playerRangeLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
playerRangeLabel.Font = Enum.Font.Gotham
playerRangeLabel.TextSize = 11
playerRangeLabel.TextXAlignment = Enum.TextXAlignment.Left
playerRangeLabel.Parent = playerContent

local playerRangeSlider = Instance.new("TextButton")
playerRangeSlider.Size = UDim2.new(1, -8, 0, 22)
playerRangeSlider.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
playerRangeSlider.Text = ""
playerRangeSlider.AutoButtonColor = false
playerRangeSlider.Parent = playerContent

local prCorner = Instance.new("UICorner")
prCorner.CornerRadius = UDim.new(0, 6)
prCorner.Parent = playerRangeSlider

local prStroke = Instance.new("UIStroke")
prStroke.Color = Color3.fromRGB(255, 255, 255)
prStroke.Thickness = 1
prStroke.Parent = playerRangeSlider

local prFill = Instance.new("Frame")
prFill.Size = UDim2.new(0, 0, 1, 0)
prFill.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
prFill.BorderSizePixel = 0
prFill.Parent = playerRangeSlider

local prFillCorner = Instance.new("UICorner")
prFillCorner.CornerRadius = UDim.new(0, 6)
prFillCorner.Parent = prFill

local function setPlayerRangeFromX(x, width)
    local ratio = math.clamp(x / width, 0, 1)
    playerRange = math.floor(minRange + (maxRange - minRange) * ratio)
    playerRangeLabel.Text = "Player Range: " .. playerRange
    prFill.Size = UDim2.new(ratio, 0, 1, 0)
    updatePlayerESP()
end

playerRangeSlider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        setPlayerRangeFromX(input.Position.X - playerRangeSlider.AbsolutePosition.X, playerRangeSlider.AbsoluteSize.X)
    end
end)
playerRangeSlider.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            setPlayerRangeFromX(input.Position.X - playerRangeSlider.AbsolutePosition.X, playerRangeSlider.AbsoluteSize.X)
        end
    end
end)

updatePlayerSection()

-- ITEM ESP
local itemContent, updateItemSection = createSection("ITEM ESP", Color3.fromRGB(255, 180, 80))

local itemToggleBtn = createButton("Item ESP : OFF", function(b, stroke)
    itemEspEnabled = not itemEspEnabled
    if itemEspEnabled then
        b.Text = "Item ESP : ON"
        b.BackgroundColor3 = Color3.fromRGB(50, 120, 80)
        stroke.Color = Color3.fromRGB(80, 200, 120)
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        scanItemsOnce()
    else
        b.Text = "Item ESP : OFF"
        b.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
        stroke.Color = Color3.fromRGB(70, 70, 100)
        b.TextColor3 = Color3.fromRGB(230, 230, 245)
        clearItemESP()
    end
end, itemContent, Color3.fromRGB(35, 35, 50), 28)

local rangeLabel = Instance.new("TextLabel")
rangeLabel.Size = UDim2.new(1, -8, 0, 16)
rangeLabel.BackgroundTransparency = 1
rangeLabel.Text = "Item Range: " .. itemRange
rangeLabel.TextColor3 = Color3.fromRGB(100, 200, 255)
rangeLabel.Font = Enum.Font.Gotham
rangeLabel.TextSize = 11
rangeLabel.TextXAlignment = Enum.TextXAlignment.Left
rangeLabel.Parent = itemContent

local rangeSlider = Instance.new("TextButton")
rangeSlider.Size = UDim2.new(1, -8, 0, 22)
rangeSlider.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
rangeSlider.Text = ""
rangeSlider.AutoButtonColor = false
rangeSlider.Parent = itemContent

local rangeCorner = Instance.new("UICorner")
rangeCorner.CornerRadius = UDim.new(0, 6)
rangeCorner.Parent = rangeSlider

local rangeStroke = Instance.new("UIStroke")
rangeStroke.Color = Color3.fromRGB(255, 255, 255)
rangeStroke.Thickness = 1
rangeStroke.Parent = rangeSlider

local rangeFill = Instance.new("Frame")
rangeFill.Size = UDim2.new(0, 0, 1, 0)
rangeFill.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
rangeFill.BorderSizePixel = 0
rangeFill.Parent = rangeSlider

local rangeFillCorner = Instance.new("UICorner")
rangeFillCorner.CornerRadius = UDim.new(0, 6)
rangeFillCorner.Parent = rangeFill

local function setRangeFromX(x, width)
    local ratio = math.clamp(x / width, 0, 1)
    itemRange = math.floor(minRange + (maxRange - minRange) * ratio)
    rangeLabel.Text = "Item Range: " .. itemRange
    rangeFill.Size = UDim2.new(ratio, 0, 1, 0)
    updateItemESP()
end

rangeSlider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        setRangeFromX(input.Position.X - rangeSlider.AbsolutePosition.X, rangeSlider.AbsoluteSize.X)
    end
end)
rangeSlider.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            setRangeFromX(input.Position.X - rangeSlider.AbsolutePosition.X, rangeSlider.AbsoluteSize.X)
        end
    end
end)

updateItemSection()

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        task.wait(0.5)
        updatePlayerESP()
    end)
end)

workspace.DescendantAdded:Connect(function(obj)
    if not itemEspEnabled then return end
    if not isItemObject(obj) then return end
    task.wait(0.1)
    local myPos = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myPos then return end
    local pos = obj:IsA("Model") and obj:GetPivot().Position or obj.Position
    if (pos - myPos.Position).Magnitude <= itemRange then
        if #createdHighlights >= MAX_ITEM_HIGHLIGHTS then return end
        local h = Instance.new("Highlight")
        h.Name = "ItemESP_Highlight"
        h.Parent = obj
        h.FillColor = Color3.fromRGB(80, 255, 120)
        h.OutlineColor = Color3.fromRGB(255, 255, 255)
        h.FillTransparency = 0.6
        h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        createdHighlights[obj] = h
        addItemTag(obj)
    end
end)

task.spawn(function()
    while ScreenGui.Parent do
        updatePlayerESP()
        updateItemESP()
        task.wait(1.0)
    end
end)

-- ==========================================
-- F1 = MUIS VRIJ / VAST
-- ==========================================
local mouseFree = false

local function forceMouse()
    if mouseFree then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
    end
end

RunService:BindToRenderStep("SefMouseFree", Enum.RenderPriority.Camera.Value + 1, forceMouse)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.F1 then
        mouseFree = not mouseFree
        if mouseFree then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            UserInputService.MouseIconEnabled = true
        else
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end
    end
end)

print("Sefscript GUI loaded")
