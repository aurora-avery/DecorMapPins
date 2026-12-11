local addonName, ns = ...

-------------------------------------------------------------------------------
-- Timewalking Calendar Check
-- Vendors with a `timewalking` field only show during that expansion's
-- Timewalking week, read from the in-game calendar.
-------------------------------------------------------------------------------

-- Set true to show every Timewalking vendor regardless of the calendar (testing)
ns.SHOW_ALL_TIMEWALKING = false

-- Keywords matched against English calendar holiday titles
local TW_KEYWORDS = {
    CLASSIC = "Classic",
    TBC     = "Burning Crusade",
    WOTLK   = "Lich King",
    CATA    = "Cataclysm",
    MOP     = "Mists of Pandaria",
    WOD     = "Warlords",
    LEGION  = "Legion",
    BFA     = "Battle for Azeroth",
    SL      = "Shadowlands",
    DF      = "Dragonflight",
}

-- Optional, works in every game language: calendar eventID -> key. Get the IDs with /decortw.
local TW_EVENT_IDS = {
    -- [123] = "WOTLK",
}

local active, lastDay, lastSig = {}, nil, ""

local function TodayKey(now)
    return now.year * 10000 + now.month * 100 + now.monthDay
end

-- Offset from the month the calendar is showing (avoids SetAbsMonth, which re-fires calendar events)
local function TodayOffset(now)
    local shown = C_Calendar.GetMonthInfo(0)
    if not shown or not shown.month then return 0 end
    return (now.year - shown.year) * 12 + (now.month - shown.month)
end

local function ForEachTodayEvent(callback)
    local now = C_DateAndTime.GetCurrentCalendarTime()
    local offset = TodayOffset(now)
    if offset < -1 or offset > 1 then return false end -- calendar UI browsed far away; keep last result
    for i = 1, C_Calendar.GetNumDayEvents(offset, now.monthDay) do
        local ev = C_Calendar.GetDayEvent(offset, now.monthDay, i)
        if ev then callback(ev) end
    end
    return true
end

local function Scan()
    if not (C_Calendar and C_DateAndTime) then return false end
    local found = {}
    local ok = ForEachTodayEvent(function(ev)
        if ev.calendarType ~= "HOLIDAY" then return end
        local key = TW_EVENT_IDS[ev.eventID]
        if not key and ev.title and ev.title:find("Timewalking", 1, true) then
            for k, word in pairs(TW_KEYWORDS) do
                if ev.title:find(word, 1, true) then key = k; break end
            end
        end
        if key then found[key] = true end
    end)
    if not ok then return false end

    active = found
    lastDay = TodayKey(C_DateAndTime.GetCurrentCalendarTime())

    -- Report whether the set of active Timewalking keys changed
    local keys = {}
    for k in pairs(found) do keys[#keys + 1] = k end
    table.sort(keys)
    local sig = table.concat(keys, ",")
    local changed = sig ~= lastSig
    lastSig = sig
    return changed
end

function ns.IsTimewalkingActive(key)
    if ns.SHOW_ALL_TIMEWALKING then return true end
    local now = C_DateAndTime.GetCurrentCalendarTime()
    if TodayKey(now) ~= lastDay then Scan() end -- daily reset / day rollover
    return active[key] == true
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("CALENDAR_UPDATE_EVENT_LIST")
f:SetScript("OnEvent", function(_, event, isLogin, isReload)
    if event == "PLAYER_ENTERING_WORLD" and (isLogin or isReload) then
        C_Calendar.OpenCalendar() -- requests calendar data; CALENDAR_UPDATE_EVENT_LIST follows
    end
    if Scan() and ns.dataProvider then
        ns.dataProvider:RefreshAllData()
    end
end)

-- /decortw : prints today's holidays + eventIDs and which Timewalking keys are active
SLASH_DECORTW1 = "/decortw"
SlashCmdList.DECORTW = function()
    print("|cff00ff88[DecorMapPins]|r Today's holidays:")
    ForEachTodayEvent(function(ev)
        if ev.calendarType == "HOLIDAY" then
            print(("  [%s] %s"):format(tostring(ev.eventID), ev.title or "?"))
        end
    end)
    local list = {}
    for k in pairs(active) do list[#list + 1] = k end
    print("  Active Timewalking: " .. (#list > 0 and table.concat(list, ", ") or "none"))
end