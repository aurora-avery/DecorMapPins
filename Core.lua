local addonName, ns = ...

-------------------------------------------------------------------------------
-- 1. SavedVariables Initialization & Merging
-------------------------------------------------------------------------------
local function InitDB()
    if type(DecorMapPinsDB) ~= "table" then
        DecorMapPinsDB = {}
    end
    if type(DecorMapPinsDB.customVendors) ~= "table" then
        DecorMapPinsDB.customVendors = {}
    end
end

-- Helper to check if a vendor is already near (x, y) on a mapID (prevents duplicates)
local function IsVendorAlreadyKnown(uiMapID, name, x, y)
    local function CheckList(list)
        if not list then return false end
        for _, v in ipairs(list) do
            if (v.name and name and v.name:lower() == name:lower()) or
               (math.abs(v.x - x) < 1.2 and math.abs(v.y - y) < 1.2) then
                return true
            end
        end
        return false
    end
    return CheckList(ns.VendorData[uiMapID])
        or CheckList(ns.TimewalkingVendorData and ns.TimewalkingVendorData[uiMapID])
        or CheckList(DecorMapPinsDB.customVendors[uiMapID])
end

-------------------------------------------------------------------------------
-- 2. Map Pin Mixin (Handles Appearance, Sizing, and Currency Tooltip)
-------------------------------------------------------------------------------
DecorMapPinMixin = CreateFromMixins(MapCanvasPinMixin)

function DecorMapPinMixin:OnLoad()
    self:SetScalingLimits(1, 0.85, 1.25)
    self:UseFrameLevelType("PIN_FRAME_LEVEL_AREA_POI")
end

function DecorMapPinMixin:OnAcquired(vendorInfo, isContinentView)
    self.vendorInfo = vendorInfo

    local size = isContinentView and 22 or 28
    self:SetSize(size, size)

    if not self.Texture then
        self.Texture = self:CreateTexture(nil, "ARTWORK")
        self.Texture:SetAllPoints()
    end

    if not self.Highlight then
        self.Highlight = self:CreateTexture(nil, "HIGHLIGHT")
        self.Highlight:SetAllPoints()
        self.Highlight:SetBlendMode("ADD")
        self.Highlight:SetAlpha(0.35)
    end

    if ns.ATLAS_NAME and C_Texture.GetAtlasInfo(ns.ATLAS_NAME) then
        self.Texture:SetAtlas(ns.ATLAS_NAME, false)
        self.Highlight:SetAtlas(ns.ATLAS_NAME, false)
    else
        self.Texture:SetTexture(ns.ICON_PATH)
        self.Highlight:SetTexture(ns.ICON_PATH)
    end
end

function DecorMapPinMixin:OnMouseEnter()
    if not self.vendorInfo then return end

    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:AddLine(self.vendorInfo.name or "Housing Decor Vendor", 1, 0.82, 0)

    if self.vendorInfo.note then
        GameTooltip:AddLine(self.vendorInfo.note, 0.9, 0.9, 0.9, true)
    end

    if self.vendorInfo.currency then
        GameTooltip:AddDoubleLine("Currency:", self.vendorInfo.currency, 0.65, 0.85, 1, 1, 1, 1)
    end

    if self.vendorInfo.covenant then
        local COVENANT_NAMES = { KYRIAN = "Kyrian", NECROLORD = "Necrolord", NIGHTFAE = "Night Fae", VENTHYR = "Venthyr" }
        GameTooltip:AddLine((COVENANT_NAMES[self.vendorInfo.covenant] or self.vendorInfo.covenant) .. " covenant vendor", 0.8, 0.6, 1)
    end

    if self.vendorInfo.timewalking then
        GameTooltip:AddLine("Timewalking vendor (active this week)", 0.4, 0.8, 1)
    end

    if self.vendorInfo.zoneName then
        GameTooltip:AddLine("Zone: " .. self.vendorInfo.zoneName, 0.5, 0.8, 1)
    end

    GameTooltip:AddLine(string.format("Coordinates: %.1f, %.1f", self.vendorInfo.x, self.vendorInfo.y), 0.6, 0.6, 0.6)

    if self.vendorInfo.isCustom then
        GameTooltip:AddLine("Saved via Auto-Harvest / User Custom", 0.3, 1, 0.5)
    end

    GameTooltip:Show()
end

function DecorMapPinMixin:OnMouseLeave()
    GameTooltip:Hide()
end

-------------------------------------------------------------------------------
-- 3. Pin Pool Registration
-------------------------------------------------------------------------------
local PIN_TEMPLATE = "DecorMapPinTemplate"

local function EnsurePinPool(mapFrame)
    if not mapFrame.pinPools[PIN_TEMPLATE] then
        local function Creator(pool)
            local frame = CreateFrame("Button", nil, mapFrame:GetCanvas())
            Mixin(frame, DecorMapPinMixin)
            frame:OnLoad()
            frame:SetScript("OnEnter", frame.OnMouseEnter)
            frame:SetScript("OnLeave", frame.OnMouseLeave)
            return frame
        end
        local function Resetter(pool, frame)
            frame:Hide()
            frame:ClearAllPoints()
        end
        mapFrame.pinPools[PIN_TEMPLATE] = CreateObjectPool(Creator, Resetter)
    end
end

-------------------------------------------------------------------------------
-- 4. Coordinate Projection Helper (Continent <-> Zone <-> City)
-------------------------------------------------------------------------------
local function GetProjectedMapPosition(sourceMapID, x, y, targetMapID)
    local normX, normY = x / 100, y / 100

    if sourceMapID == targetMapID then
        return normX, normY
    end

    local instanceID, worldPos = C_Map.GetWorldPosFromMapPos(sourceMapID, CreateVector2D(normX, normY))
    if not instanceID or not worldPos then
        return nil, nil
    end

    local _, targetPos = C_Map.GetMapPosFromWorldPos(instanceID, worldPos, targetMapID)
    if not targetPos then
        return nil, nil
    end

    local projX, projY = targetPos:GetXY()
    if projX and projY and projX >= 0.01 and projX <= 0.99 and projY >= 0.01 and projY <= 0.99 then
        return projX, projY
    end

    return nil, nil
end

local function ShareContinentOrParent(sourceMapID, targetMapID)
    if sourceMapID == targetMapID then return true end

    local targetInfo = C_Map.GetMapInfo(targetMapID)
    if not targetInfo or targetInfo.mapType < Enum.UIMapType.Continent then
        return false
    end

    local curr = C_Map.GetMapInfo(sourceMapID)
    local depth = 0
    while curr and curr.parentMapID and curr.parentMapID > 0 and depth < 6 do
        if curr.parentMapID == targetMapID then
            return true
        end
        curr = C_Map.GetMapInfo(curr.parentMapID)
        depth = depth + 1
    end

    return false
end

-------------------------------------------------------------------------------
-- 5. MapCanvas DataProvider (ElvUI & Native WorldMap Compatible)
-------------------------------------------------------------------------------
-- Covenant filter: C_Covenants IDs -> the `covenant` strings used in Data.lua
-- Set ns.SHOW_ALL_COVENANTS = true to show every covenant's vendors (testing)
ns.SHOW_ALL_COVENANTS = false
local COVENANT_KEYS = { [1] = "KYRIAN", [2] = "VENTHYR", [3] = "NIGHTFAE", [4] = "NECROLORD" }

local function GetPlayerCovenantKey()
    if not (C_Covenants and C_Covenants.GetActiveCovenantID) then return nil end
    return COVENANT_KEYS[C_Covenants.GetActiveCovenantID()]
end

DecorMapDataProviderMixin = CreateFromMixins(MapCanvasDataProviderMixin)

function DecorMapDataProviderMixin:RemoveAllData()
    if self:GetMap() then
        self:GetMap():RemoveAllPinsByTemplate(PIN_TEMPLATE)
    end
end

function DecorMapDataProviderMixin:RefreshAllData(fromOnShow)
    local mapFrame = self:GetMap()
    if not mapFrame then return end

    InitDB()
    EnsurePinPool(mapFrame)
    self:RemoveAllData()

    local targetMapID = mapFrame:GetMapID()
    if not targetMapID then return end

    local targetMapInfo = C_Map.GetMapInfo(targetMapID)
    if not targetMapInfo then return end

    local isContinentView = (targetMapInfo.mapType == Enum.UIMapType.Continent)
    local playerFaction = UnitFactionGroup("player")
    local _, playerClass = UnitClass("player") -- e.g. "MAGE", "HUNTER", "PALADIN"
    local playerCovenant = GetPlayerCovenantKey()

    local function ProcessVendorTable(dataTable, isCustomFlag)
        for sourceMapID, vendors in pairs(dataTable) do
            if ShareContinentOrParent(sourceMapID, targetMapID) then
                local sourceMapInfo = C_Map.GetMapInfo(sourceMapID)
                local sourceMapName = sourceMapInfo and sourceMapInfo.name or nil

                for _, vendor in ipairs(vendors) do
                    local factionMatch = (not vendor.faction) or (vendor.faction == playerFaction)
                    local classMatch = (not vendor.class) or (vendor.class == playerClass)
                    local covenantMatch = (not vendor.covenant) or ns.SHOW_ALL_COVENANTS
                        or (vendor.covenant == playerCovenant)
                    local twMatch = (not vendor.timewalking)
                        or (ns.IsTimewalkingActive and ns.IsTimewalkingActive(vendor.timewalking))

                    if factionMatch and classMatch and covenantMatch and twMatch then
                        local projX, projY = GetProjectedMapPosition(sourceMapID, vendor.x, vendor.y, targetMapID)
                        if projX and projY then
                            local pinData = {
                                name = vendor.name,
                                note = vendor.note,
                                currency = vendor.currency,
                                x = vendor.x,
                                y = vendor.y,
                                zoneName = (sourceMapID ~= targetMapID) and sourceMapName or nil,
                                isCustom = isCustomFlag,
                                timewalking = vendor.timewalking,
                                covenant = vendor.covenant,
                            }
                            local pin = mapFrame:AcquirePin(PIN_TEMPLATE, pinData, isContinentView)
                            pin:SetPosition(projX, projY)
                            pin:Show()
                        end
                    end
                end
            end
        end
    end

    -- Render Built-In Database + User's Auto-Harvested/Custom Database
    ProcessVendorTable(ns.VendorData, false)
    if ns.TimewalkingVendorData then ProcessVendorTable(ns.TimewalkingVendorData, false) end
    ProcessVendorTable(DecorMapPinsDB.customVendors, true)
end

-------------------------------------------------------------------------------
-- 6. Auto-Harvester (Detects New Decor Vendors Automatically on MERCHANT_SHOW)
-------------------------------------------------------------------------------
local function DoesMerchantSellDecor()
    local numItems = GetMerchantNumItems()
    for i = 1, numItems do
        local itemID = GetMerchantItemID(i)
        if itemID then
            -- Check 1: Modern C_Housing / C_Item Decor API if present
            if C_Housing and C_Housing.IsDecorItem and C_Housing.IsDecorItem(itemID) then
                return true
            end
            if C_Item and C_Item.IsDecorItem and C_Item.IsDecorItem(itemID) then
                return true
            end
            -- Check 2: Item SubType or Tooltip scan for "Housing Decor" / "Decor"
            local _, _, _, _, _, itemType, itemSubType = C_Item.GetItemInfoInstant(itemID)
            if (itemType and itemType:find("Decor")) or (itemSubType and itemSubType:find("Decor")) then
                return true
            end
            if C_TooltipInfo and C_TooltipInfo.GetMerchantItem then
                local tipData = C_TooltipInfo.GetMerchantItem(i)
                if tipData and tipData.lines then
                    for _, line in ipairs(tipData.lines) do
                        if line.leftText and (line.leftText:find("Housing Decor") or line.leftText:find("Room Decor")) then
                            return true
                        end
                    end
                end
            end
        end
    end
    return false
end

local function SaveVendorAtPlayerLocation(vendorName, customNote)
    InitDB()
    local uiMapID = C_Map.GetBestMapForUnit("player")
    if not uiMapID then return false end

    local pos = C_Map.GetPlayerMapPosition(uiMapID, "player")
    if not pos then return false end

    local x, y = pos:GetXY()
    local normX = math.floor((x * 100) * 10 + 0.5) / 10
    local normY = math.floor((y * 100) * 10 + 0.5) / 10

    if IsVendorAlreadyKnown(uiMapID, vendorName, normX, normY) then
        return false, "Already known"
    end

    DecorMapPinsDB.customVendors[uiMapID] = DecorMapPinsDB.customVendors[uiMapID] or {}
    table.insert(DecorMapPinsDB.customVendors[uiMapID], {
        x = normX,
        y = normY,
        name = vendorName or "Decor Vendor",
        note = customNote or GetSubZoneText() or "Auto-Discovered Decor Vendor",
    })

    if ns.dataProvider then
        ns.dataProvider:RefreshAllData()
    end
    return true, uiMapID, normX, normY
end

-------------------------------------------------------------------------------
-- 7. Slash Commands (/dmp add, /dmp list, /dmp clear) & Event Loader
-------------------------------------------------------------------------------
SLASH_DECORMAPPINS1 = "/dmp"
SLASH_DECORMAPPINS2 = "/decormappins"

SlashCmdList["DECORMAPPINS"] = function(msg)
    InitDB()
    local cmd, rest = msg:match("^(%S*)%s*(.-)$")
    cmd = (cmd or ""):lower()

    if cmd == "add" then
        local targetName = UnitExists("target") and UnitName("target") or (rest ~= "" and rest or "Custom Decor Vendor")
        local noteText = (UnitExists("target") and rest ~= "") and rest or GetSubZoneText()
        local added, mapID, x, y = SaveVendorAtPlayerLocation(targetName, noteText)
        if added then
            print(string.format("|cff00ff88[DecorMapPins]|r Added '%s' at %.1f, %.1f (MapID %d)!", targetName, x, y, mapID))
        else
            print("|cffffcc00[DecorMapPins]|r Vendor is already recorded at this location (or inside an unmapped instance).")
        end
    elseif cmd == "list" then
        print("|cff00ff88[DecorMapPins]|r Custom / Auto-Harvested Vendors:")
        local count = 0
        for mapID, list in pairs(DecorMapPinsDB.customVendors) do
            local mapInfo = C_Map.GetMapInfo(mapID)
            local mapName = mapInfo and mapInfo.name or ("Map " .. mapID)
            for _, v in ipairs(list) do
                count = count + 1
                print(string.format("  - [%s (%d)] %s (%.1f, %.1f) - %s", mapName, mapID, v.name, v.x, v.y, v.note or ""))
            end
        end
        if count == 0 then print("  None saved yet.") end
    elseif cmd == "clear" then
        DecorMapPinsDB.customVendors = {}
        if ns.dataProvider then ns.dataProvider:RefreshAllData() end
        print("|cff00ff88[DecorMapPins]|r Cleared all custom-saved vendors.")
    else
        print("|cff00ff88[DecorMapPins Commands]|r")
        print("  |cffffcc00/dmp add [note]|r - Save your target (or current spot) as a Decor Vendor pin")
        print("  |cffffcc00/dmp list|r - List all auto-harvested & custom vendors")
        print("  |cffffcc00/dmp clear|r - Clear custom saved vendors")
    end
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:RegisterEvent("PLAYER_LOGIN")
loader:RegisterEvent("MERCHANT_SHOW")
loader:RegisterEvent("COVENANT_CHOSEN")

local function TryRegisterDataProvider()
    if ns.dataProvider then return end
    if WorldMapFrame and WorldMapFrame.AddDataProvider then
        ns.dataProvider = CreateFromMixins(DecorMapDataProviderMixin)
        WorldMapFrame:AddDataProvider(ns.dataProvider)
    end
end

loader:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" and (arg1 == "Blizzard_WorldMap" or arg1 == addonName) then
        InitDB()
        TryRegisterDataProvider()
    elseif event == "PLAYER_LOGIN" then
        InitDB()
        TryRegisterDataProvider()
    elseif event == "COVENANT_CHOSEN" then
        -- Swapped covenants: re-filter pins
        if ns.dataProvider then ns.dataProvider:RefreshAllData() end
    elseif event == "MERCHANT_SHOW" then
        -- Wait a brief moment for merchant item data to cache, then check for Decor
        C_Timer.After(0.3, function()
            if MerchantFrame and MerchantFrame:IsShown() and DoesMerchantSellDecor() then
                local npcName = UnitName("npc") or "Decor Vendor"
                local added, mapID, x, y = SaveVendorAtPlayerLocation(npcName, GetSubZoneText())
                if added then
                    print(string.format("|cff00ff88[DecorMapPins]|r Auto-discovered new Decor Vendor: %s (%.1f, %.1f)!", npcName, x, y))
                end
            end
        end)
    end
end)