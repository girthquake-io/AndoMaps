-- AndoMaps route tracker: the route's steps listed under the quest tracker
-- (Questie's list, or the game's own), like a block of the quest log.
local ADDON, AM = ...

local floor, max, min, format = math.floor, math.max, math.min, string.format

local GOLD = { 1, 0.82, 0.27 }
local WHITE = { 0.95, 0.95, 0.95 }
local GREY = { 0.62, 0.62, 0.62 }
local SAGE = { 0.56, 0.74, 0.58 }
local COMPASS = "Interface\\AddOns\\AndoMaps\\Media\\AndoMapsCompass"
local MAX_STEPS = 8
local WIDTH = 250

local HEADER_FONT = _G.ObjectiveTrackerHeaderFont and "ObjectiveTrackerHeaderFont" or "GameFontNormalMed1"
local LINE_FONT = _G.ObjectiveTrackerLineFont and "ObjectiveTrackerLineFont" or "GameFontHighlightSmall"
if not _G[HEADER_FONT] then HEADER_FONT = "GameFontNormal" end

local T = CreateFrame("Frame", "AndoMapsTracker", UIParent)
T:SetSize(WIDTH, 40)
T:SetFrameStrata("LOW")
T:SetClampedToScreen(true)
T:SetMovable(true)
T:Hide()

-- Header: "AndoMaps  12m 30s · 1.2k yd" with a collapse button, like the quest tracker's zone headers.
local header = CreateFrame("Button", nil, T)
header:SetPoint("TOPLEFT")
header:SetPoint("TOPRIGHT")
header:SetHeight(20)
header:RegisterForClicks("LeftButtonUp", "RightButtonUp")
header:RegisterForDrag("LeftButton")
local htext = header:CreateFontString(nil, "OVERLAY", HEADER_FONT)
htext:SetPoint("LEFT", 0, 0)
htext:SetPoint("RIGHT", -20, 0)
htext:SetJustifyH("LEFT")
htext:SetTextColor(unpack(GOLD))
local line = header:CreateTexture(nil, "ARTWORK")
line:SetPoint("BOTTOMLEFT", 0, 0)
line:SetPoint("BOTTOMRIGHT", 0, 0)
line:SetHeight(1)
line:SetColorTexture(GOLD[1], GOLD[2], GOLD[3], 0.35)
local toggle = header:CreateFontString(nil, "OVERLAY", HEADER_FONT)
toggle:SetPoint("RIGHT", -2, 0)
toggle:SetTextColor(unpack(GOLD))

local rows = {}
local function Row(i)
    local r = rows[i]
    if r then return r end
    r = CreateFrame("Button", nil, T)
    r:SetHeight(16)
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(14, 14)
    r.icon:SetPoint("TOPLEFT", 4, -1)
    r.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    r.time = r:CreateFontString(nil, "OVERLAY", LINE_FONT)
    r.time:SetPoint("TOPRIGHT", -2, -1)
    r.time:SetJustifyH("RIGHT")
    r.text = r:CreateFontString(nil, "OVERLAY", LINE_FONT)
    r.text:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 5, 0)
    r.text:SetPoint("RIGHT", r.time, "LEFT", -6, 0)
    r.text:SetJustifyH("LEFT")
    r.text:SetWordWrap(true)
    r.hl = r:CreateTexture(nil, "HIGHLIGHT")
    r.hl:SetAllPoints()
    r.hl:SetColorTexture(1, 1, 1, 0.06)
    r:SetScript("OnClick", function(self)
        if self.step and AM.route then AM.SetStep(self.step) end
    end)
    rows[i] = r
    return r
end

local function ShortYards(d)
    if d >= 1000 then return format("%.1fk yd", d / 1000) end
    return format("%d yd", floor(d))
end

-- Distance still to cover on foot along the route (current walk plus later walks).
local function YardsLeft()
    local route, p = AM.route, AM.PlayerPos()
    local s = 0
    for i = AM.step, #route.legs do
        local leg = route.legs[i]
        if leg.kind == "walk" then
            local d = (i == AM.step and p) and AM.Dist(p, leg.to) or AM.Dist(leg.from, leg.to)
            s = s + (d or 0)
        end
    end
    return s
end

---------------------------------------------------------------------------
-- Placement: under Questie's list when it's on screen, else under the game's
-- tracker. Shift-drag the header to place it yourself; Shift-right-click puts
-- it back under the quest tracker.
---------------------------------------------------------------------------
local anchoredTo
local function TrackerBottom()
    local q = _G.Questie_BaseFrame
    if q and q:IsShown() and q:GetBottom() then return q end
    local o = _G.ObjectiveTrackerFrame
    if o and o:IsShown() and (o:GetEffectiveScale() or 0) > 0.01 then
        if o.NineSlice and o.NineSlice:IsShown() and o.NineSlice:GetBottom() then return o.NineSlice end
        return o.Header or o
    end
    local w = _G.QuestWatchFrame or _G.WatchFrame
    if w and w:IsShown() then return w end
end

local function Place()
    if AM.db and AM.db.trackerPos then
        if anchoredTo ~= "user" then
            T:ClearAllPoints()
            T:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", AM.db.trackerPos[1], AM.db.trackerPos[2])
            anchoredTo = "user"
        end
        return
    end
    local target = TrackerBottom() or "default"
    if target == anchoredTo then return end
    anchoredTo = target
    T:ClearAllPoints()
    if target == "default" then
        T:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -90, -260)
    else
        T:SetPoint("TOPLEFT", target, "BOTTOMLEFT", 0, -10)
    end
end

header:SetScript("OnDragStart", function()
    if not IsShiftKeyDown() then return end
    T:StartMoving()
end)
header:SetScript("OnDragStop", function()
    T:StopMovingOrSizing()
    T:SetUserPlaced(false)
    local left, top = T:GetLeft(), T:GetTop()
    if left and top then AM.db.trackerPos = { left, top } end
    anchoredTo = nil
    Place()
end)

header:SetScript("OnClick", function(_, button)
    if button == "RightButton" then
        if IsShiftKeyDown() then
            AM.db.trackerPos = nil
            anchoredTo = nil
            Place()
        elseif AM.ToggleUI then
            AM.ToggleUI()
        end
        return
    end
    AM.db.trackerCollapsed = not AM.db.trackerCollapsed
    AM.UpdateTracker()
end)
header:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText("AndoMaps", 1, 1, 1)
    GameTooltip:AddLine("Click: collapse or expand the steps.", nil, nil, nil, true)
    GameTooltip:AddLine("Right-click: open the AndoMaps window.", nil, nil, nil, true)
    GameTooltip:AddLine("Shift-drag: move it. Shift-right-click: back under the quest tracker.", nil, nil, nil, true)
    GameTooltip:AddLine("Click a step to jump to it. /am tracker hides or shows this list.", nil, nil, nil, true)
    GameTooltip:Show()
end)
header:SetScript("OnLeave", GameTooltip_Hide)

---------------------------------------------------------------------------
-- Drawing
---------------------------------------------------------------------------
function AM.UpdateTracker()
    local route = AM.route
    if not AM.db or AM.db.tracker == false or not route then
        T:Hide()
        return
    end
    Place()
    T:Show()

    local remaining = AM.RemainingTime()
    local yards = YardsLeft()
    htext:SetText(yards > 0 and format("AndoMaps  %s · %s", AM.FormatTime(remaining), ShortYards(yards))
                  or format("AndoMaps  %s", AM.FormatTime(remaining)))
    toggle:SetText(AM.db.trackerCollapsed and "+" or "-")

    for _, r in ipairs(rows) do r:Hide() end
    local y = -24
    if AM.db.trackerCollapsed then
        T:SetHeight(-y)
        return
    end

    local function Put(r, icon, text, color, time, timeColor)
        r:ClearAllPoints()
        r:SetPoint("TOPLEFT", 0, y)
        r:SetPoint("RIGHT", T, "RIGHT", 0, 0)
        r.icon:SetTexture(icon)
        r.text:SetText(text)
        r.text:SetTextColor(unpack(color))
        r.time:SetText(time or "")
        r.time:SetTextColor(unpack(timeColor or GREY))
        local h = max(16, (r.text:GetStringHeight() or 12) + 4)
        r:SetHeight(h)
        r:Show()
        y = y - h
    end

    local n = 1
    local dest = Row(n)
    dest.step = nil
    Put(dest, COMPASS, "To " .. (route.name or "destination"), GOLD)

    local legs = route.legs
    local last = min(#legs, AM.step + MAX_STEPS - 1)
    local p = AM.PlayerPos()
    for i = AM.step, last do
        local leg = legs[i]
        n = n + 1
        local r = Row(n)
        r.step = i
        local cost = leg.cost or 0
        local time
        if i == AM.step then
            if leg.kind == "walk" and p then
                local d = AM.Dist(p, leg.to)
                if d then time = ShortYards(d) end
            end
            time = time or (cost > 0 and AM.FormatTime(cost) or nil)
            Put(r, AM.LegIcon and AM.LegIcon(leg) or COMPASS, leg.text, WHITE, time, SAGE)
        else
            Put(r, AM.LegIcon and AM.LegIcon(leg) or COMPASS, leg.text, GREY, cost > 0 and AM.FormatTime(cost) or nil)
        end
    end
    if #legs > last then
        n = n + 1
        local r = Row(n)
        r.step = last + 1
        Put(r, nil, format("+ %d more step%s", #legs - last, #legs - last == 1 and "" or "s"), GREY)
    end
    T:SetHeight(-y + 2)
end

-- Refresh twice a second for the live distance and time; route changes redraw at once.
local acc = 0
T:SetScript("OnUpdate", function(_, elapsed)
    acc = acc + elapsed
    if acc < 0.5 then return end
    acc = 0
    AM.UpdateTracker()
end)

table.insert(AM.callbacks, function(event)
    if event == "route" or event == "step" or event == "settings" or event == "login" then
        AM.UpdateTracker()
    end
end)

---------------------------------------------------------------------------
-- In-world marker: while the game's navigation marker points at the
-- waypoint AndoMaps placed, draw the AndoMaps compass over its icon. The
-- game still draws the edge arrow and the distance. Anyone else's target
-- (a quest, your own pin, your corpse) keeps Blizzard's icon.
---------------------------------------------------------------------------
local MARKER_SIZE = 34
local markerPin

local function MarkerIsOurs()
    local pt = AM.pinPoint
    if not pt or not AM.route then return false end
    if not (C_SuperTrack and C_SuperTrack.IsSuperTrackingUserWaypoint and C_SuperTrack.IsSuperTrackingUserWaypoint()) then
        return false
    end
    local wp = C_Map.GetUserWaypoint and C_Map.GetUserWaypoint()
    if not wp or wp.uiMapID ~= pt.map or not wp.position then return false end
    local x, y = AM.PointXY(wp.position)
    return x and math.abs(x - pt.x) < 0.001 and math.abs(y - pt.y) < 0.001
end

function AM.RefreshMarker()
    local frame = _G.SuperTrackedFrame
    if not (frame and frame.Icon) then return end
    local ours = MarkerIsOurs()
    if ours and not markerPin then
        markerPin = CreateFrame("Frame", nil, frame)
        markerPin:SetSize(MARKER_SIZE, MARKER_SIZE)
        markerPin:SetPoint("CENTER", frame.Icon, "CENTER")
        local shadow = markerPin:CreateTexture(nil, "BACKGROUND")
        shadow:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
        shadow:SetVertexColor(0, 0, 0, 0.45)
        shadow:SetPoint("CENTER", 0, -1)
        shadow:SetSize(MARKER_SIZE + 4, MARKER_SIZE + 4)
        local tex = markerPin:CreateTexture(nil, "ARTWORK")
        tex:SetAllPoints()
        tex:SetTexture(COMPASS)
    end
    if markerPin then markerPin:SetShown(ours) end
    frame.Icon:SetAlpha(ours and 0 or 1)
    if frame.IconBorder then frame.IconBorder:SetAlpha(ours and 0 or 1) end
end

C_Timer.NewTicker(0.5, function() pcall(AM.RefreshMarker) end)
table.insert(AM.callbacks, function(event)
    if event == "route" or event == "step" or event == "settings" then pcall(AM.RefreshMarker) end
end)
