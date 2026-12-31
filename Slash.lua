-- "/" in the typing box: opens the phone, suggests commands above the box and
-- goes to the chat of a chat command ("/g" = guild, "/2" = that channel...).
-- Display + text only: the game still reads and runs what is typed (Enter).
-- Protected commands (/cast, /target...) are never filled in by the addon: text
-- written by an addon would taint them, so they are not in the list.
local _, ns = ...
local L = ns.L
local Store = ns.Store
local S = { list = {}, rows = {}, byCmd = {} }
ns.Slash = S

local MAX_ROWS, ROW = 8, 20
local PAUSE = 0.35   -- "/g" and nothing more for this long: its chat ("/ginvite" is not "/g")

-- chat commands: game id -> the phone's chat (none: only the text) and when it exists
local function InGroup() return IsInGroup and IsInGroup() end
local function InGuild() return IsInGuild and IsInGuild() end
local CHAT = {
    { "GUILD", "guild", InGuild }, { "PARTY", "party", InGroup },
    { "RAID", "raid", function() return IsInRaid and IsInRaid() end },
    { "INSTANCE_CHAT", "instance", function() return IsInGroup and IsInGroup(LE_PARTY_CATEGORY_INSTANCE or 2) end },
    { "OFFICER", "officer", InGuild }, { "WHISPER" }, { "REPLY" },
    { "SAY", "local" }, { "YELL", "local" }, { "EMOTE", "local" },
}

local function Secret(v) return issecretvalue and issecretvalue(v) end
local function Text(e)
    local ok, t = pcall(e.GetText, e)
    if ok and not Secret(t) and type(t) == "string" then return t end
end
local function Box() return (ChatFrame1 and ChatFrame1.editBox) or _G.ChatFrame1EditBox end
local function Protected(cmd)
    if type(IsSecureCmd) ~= "function" then return false end
    local ok, r = pcall(IsSecureCmd, cmd)
    return not ok or (r and true or false)
end

-- The aliases of a command ("/g", "/guild"...), from the game's SLASH_* names.
local function Aliases(id)
    local t, seen, i = {}, {}, 1
    local a = _G["SLASH_" .. id .. i]
    while type(a) == "string" do
        a = a:lower()
        if a:sub(1, 1) == "/" and #a > 1 and not seen[a] then seen[a] = true; t[#t + 1] = a end
        i = i + 1
        a = _G["SLASH_" .. id .. i]
    end
    return t
end

-- Every command of the game and the addons. Kept for a minute (addons loaded
-- on demand bring new ones). Only reads the game's tables.
function S:Collect()
    local now = GetTime()
    if S.all and now - S.at < 60 then return S.all end
    local all, by, done = {}, {}, { CHANNEL = true }
    local function add(e)
        if #e.cmds == 0 then return end
        all[#all + 1] = e
        if e.rank <= 2 then for _, c in ipairs(e.cmds) do by[c] = by[c] or e end end
    end
    for i, c in ipairs(CHAT) do
        done[c[1]] = true
        add({ rank = 1, ord = i, id = c[1], key = c[2], when = c[3], cmds = Aliases(c[1]),
            label = c[1] == "REPLY" and L.SLASH_REPLY or c[2] and L["K_" .. c[2]] or L.ACT_WHISPER })
    end
    local function command(id)
        if type(id) ~= "string" or done[id] then return end
        done[id] = true
        local ok = {}
        for _, a in ipairs(Aliases(id)) do if not by[a] and not Protected(a) then ok[#ok + 1] = a end end
        add({ rank = 3, ord = 0, id = id, cmds = ok })
    end
    for id in pairs(SlashCmdList or {}) do command(id) end
    -- (the game moves the used ones to this table)
    for _, id in pairs(type(hash_ChatTypeInfoList) == "table" and hash_ChatTypeInfoList or {}) do command(id) end
    for tag in pairs(type(hash_EmoteTokenList) == "table" and hash_EmoteTokenList or {}) do
        if type(tag) == "string" then add({ rank = 4, ord = 0, cmds = { tag:lower() }, label = L.SLASH_EMOTE }) end
    end
    S.all, S.byCmd, S.at = all, by, now
    return all
end

-- My channels by their number: "/2".
local function ChannelEntries()
    local t = {}
    for _, x in ipairs(ns.Channels and ns.Channels() or {}) do
        local c = x.joined and x.conv
        if c and c.chan then
            t[#t + 1] = { rank = 2, ord = c.chan, id = "CHANNEL", key = c.key, cmds = { "/" .. c.chan }, label = ns.Title(c) }
        end
    end
    return t
end

local function Find(cmd)
    S:Collect()
    local e = S.byCmd[cmd]
    if e then return e end
    if cmd:match("^/%d+$") then
        for _, c in ipairs(ChannelEntries()) do if c.cmds[1] == cmd then return c end end
    end
end

-- Why a chat command leads nowhere now ("You are not in a guild"), or nil.
local function Off(e)
    if e.when and not e.when() then return L["SLASH_NO_" .. e.key] end
end

-- What fits what was typed: the exact one, chats, channels, commands, emotes.
function S:Match(typed)
    typed = typed:lower()
    local out = {}
    local function try(e)
        local off = Off(e) -- typed in full it is listed with the reason, else left out
        if e.rank == 4 and #typed < 3 then return end -- (hundreds of emotes: from the 2nd letter)
        local best
        for _, c in ipairs(e.cmds) do
            if c == typed then best = c break end
            if c:sub(1, #typed) == typed and (not best or #c < #best) then best = c end
        end
        if off and best ~= typed then return end
        if best then out[#out + 1] = { e = e, cmd = best, exact = best == typed, off = off } end
    end
    for _, e in ipairs(S:Collect()) do try(e) end
    for _, e in ipairs(ChannelEntries()) do try(e) end
    table.sort(out, function(a, b)
        if a.exact ~= b.exact then return a.exact end
        if a.e.rank ~= b.e.rank then return a.e.rank < b.e.rank end
        if a.e.ord ~= b.e.ord then return a.e.ord < b.e.ord end
        return a.cmd < b.cmd
    end)
    return out
end

---------------------------------------------------------------------------
-- The list above the typing box
---------------------------------------------------------------------------
local function Build()
    local f = CreateFrame("Frame", "MilkshaksonPhoneSlash", UIParent)
    f:SetFrameStrata("DIALOG")
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f.edge = f:CreateTexture(nil, "BACKGROUND", nil, -1)
    f.edge:SetPoint("TOPLEFT", -1, 1)
    f.edge:SetPoint("BOTTOMRIGHT", 1, -1)
    f.bg = f:CreateTexture(nil, "BACKGROUND")
    f.bg:SetAllPoints()
    f.hint = ns.Font(f, "GameFontHighlightSmall", ns.COL.sub)
    f.hint:SetPoint("BOTTOMLEFT", 8, 5)
    f.hint:SetPoint("RIGHT", -8, 0)
    f.hint:SetWordWrap(false)
    -- never left behind: the box closed or lost the focus in any way -> closed too
    -- (runs only while the list is on screen)
    local acc = 0
    f:SetScript("OnUpdate", function(_, dt)
        acc = acc + dt
        if acc < 0.1 then return end
        acc = 0
        local e = Box()
        if not (e and e:IsShown() and e:HasFocus()) then ns.Safe(S.End, S) end
    end)
    f:Hide()
    S.frame = f
end

local function RowOf(i)
    local r = S.rows[i]
    if r then return r end
    r = CreateFrame("Button", nil, S.frame)
    r:SetHeight(ROW)
    r:SetPoint("TOPLEFT", 0, -4 - (i - 1) * ROW)
    r:SetPoint("RIGHT")
    r.sel = r:CreateTexture(nil, "BACKGROUND", nil, 1)
    r.sel:SetAllPoints()
    r.hl = r:CreateTexture(nil, "HIGHLIGHT")
    r.hl:SetAllPoints()
    r.hl:SetColorTexture(1, 1, 1, 0.08)
    r.label = ns.Font(r, "GameFontHighlightSmall", ns.COL.sub, "RIGHT")
    r.label:SetPoint("RIGHT", -8, 0)
    r.cmd = ns.Font(r, "GameFontHighlight", ns.COL.text)
    r.cmd:SetPoint("LEFT", 8, 0)
    r.cmd:SetPoint("RIGHT", r.label, "LEFT", -8, 0)
    r.cmd:SetWordWrap(false)
    r:SetScript("OnClick", function(self) ns.Safe(S.Pick, S, self.item) end)
    S.rows[i] = r
    return r
end

function S:Draw()
    local e, n = Box(), math.min(#S.list, MAX_ROWS)
    if n == 0 or not e then return S:Hide() end
    if not S.frame then Build() end
    local f, C = S.frame, ns.COL
    f.bg:SetColorTexture(C.bg[1], C.bg[2], C.bg[3], 0.97)
    f.edge:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.6)
    -- the selected one stays in view (Tab goes past the last row)
    local off = math.max(0, (S.idx or 0) - n)
    for i = 1, n do
        local r, m = RowOf(i), S.list[i + off]
        r.item = m
        r.cmd:SetText(m.cmd)
        local label = m.off or m.e.label
        local c = m.off and C.sub or C.text
        r.cmd:SetTextColor(c[1], c[2], c[3])
        if not label then -- a command: its other names
            local t = {}
            for _, c in ipairs(m.e.cmds) do if c ~= m.cmd and #t < 2 then t[#t + 1] = c end end
            label = table.concat(t, "  ")
        end
        r.label:SetText(label)
        r.sel:SetColorTexture(C.accent[1], C.accent[2], C.accent[3], 0.25)
        r.sel:SetShown(i + off == S.idx)
        r:Show()
    end
    for i = n + 1, #S.rows do S.rows[i]:Hide() end
    f.hint:SetText(#S.list > n and L.SLASH_HINT_MORE:format(#S.list - n) or L.SLASH_HINT)
    f:SetSize(300, n * ROW + 26)
    f:ClearAllPoints()
    f:SetPoint("BOTTOMLEFT", e, "TOPLEFT", 2, 6)
    f:Show()
end

function S:Hide()
    S.idx, S.filled = nil, nil
    if S.frame then S.frame:Hide() end
end
function S:Shown() return S.frame and S.frame:IsShown() and true or false end

---------------------------------------------------------------------------
-- Opening the phone / a chat
---------------------------------------------------------------------------
local function Min() return ns.settings.min and not ns.peek end

-- Minimized stays minimized with the option off, or in combat (combat minimizes it).
local function MayOpen()
    if not Min() then return true end
    return ns.settings.slashOpen and not (ns.settings.combatMinimize and InCombatLockdown and InCombatLockdown()) and true or false
end

function S:Go(e)
    if not (e and e.key) or (e.when and not e.when()) or not MayOpen() then return false end
    if e.id ~= "CHANNEL" and e.id ~= "WHISPER" then Store:Ensure(e.key, e.key) end
    if not Store:Get(e.key) then return false end
    if ns.OpenKey() ~= e.key or Min() then ns:Open(e.key) end
    S.stay = true -- a chat was asked for: the phone stays open after the command
    return true
end

-- A suggestion clicked: its chat opens; the text goes in the box with a space,
-- and the game itself turns "/g " into the guild header.
function S:Pick(m)
    local e = Box()
    if not (e and m) or m.off then return end
    S.back = nil
    S:Go(m.e)
    S:Hide()
    e:SetText(m.cmd .. " ")
    if e.SetFocus then e:SetFocus() end
end

-- Tab / Shift+Tab: next / previous suggestion (after the game's own Tab ran).
function S:Tab(e)
    if not S:Shown() or #S.list == 0 then return end
    local back = IsShiftKeyDown and IsShiftKeyDown()
    S.idx = back and ((S.idx or 1) - 2) % #S.list + 1 or (S.idx or 0) % #S.list + 1
    S.filled = S.list[S.idx].cmd
    e:SetText(S.filled)
    if e.SetCursorPosition then e:SetCursorPosition(#S.filled) end
    S:Draw()
end

-- The game took a chat command ("/g ", "/2 ", "/w Name "): show that chat.
local TYPE_OF = { REPLY = { WHISPER = true, BN_WHISPER = true }, WHISPER = { WHISPER = true, BN_WHISPER = true } }
function S:Converted(box, before)
    local e = Find((before:match("^(/%S+)") or ""):lower())
    if not e then return end
    local t = box:GetAttribute("chatType")
    if Secret(t) or not (t == e.id or (TYPE_OF[e.id] and TYPE_OF[e.id][t])) then return end -- (Escape, not taken)
    if e.key then S:Go(e) return end
    if e.id == "WHISPER" or e.id == "REPLY" then S:Private(box) end
end

-- The box is now whispering someone: that private chat (a new one for a player
-- without any; it is only listed once it has messages).
function S:Private(box)
    if not (ns.docked and MayOpen()) then return end
    local kind, who = box:GetAttribute("chatType"), box:GetAttribute("tellTarget")
    if Secret(kind) or Secret(who) or type(who) ~= "string" or who == "" then return end
    if kind ~= "WHISPER" and kind ~= "BN_WHISPER" then return end
    local full = who
    who = who:lower()
    for _, c in pairs(Store:Char().convs) do
        if (c.kind == "whisper" or c.kind == "bn")
            and ((c.target or ""):lower() == who or (c.name or ""):lower() == who) then
            S:Go({ id = "WHISPER", key = c.key })
            return
        end
    end
    if kind == "BN_WHISPER" then return end -- (its chat's key comes with the message)
    local c = Store:Ensure("w:" .. who, "whisper", Ambiguate and Ambiguate(full, "short") or full)
    c.target = c.target or full
    S:Go({ id = "WHISPER", key = c.key })
end

-- My whisper went out: its chat, when I typed it here (not one an addon sent).
function S:Told(key)
    local at = S.tellAt
    if not at or GetTime() - at > 5 then return end
    S.tellAt = nil
    S:Go({ id = "WHISPER", key = key })
end

local function Later(t, f) if C_Timer and C_Timer.After then C_Timer.After(t, f) end end

---------------------------------------------------------------------------
-- Item / quest links: what happened to them, step by step (user, 2026-12-31: a
-- link from the bags "does not show"). MilkshaksonPhoneDB.linkLog, last 30.
---------------------------------------------------------------------------
local function HasLink(t) return type(t) == "string" and t:find("|H", 1, true) ~= nil end

function S:Note(what)
    if not ns.settings then return end
    local e, log = Box(), ns.settings.linkLog or {}
    ns.settings.linkLog = log
    local function get(f, ...)
        if type(f) ~= "function" then return "-" end
        local ok, v = pcall(f, ...)
        if not ok then return "error" elseif Secret(v) then return "secret" end
        return tostring(v)
    end
    log[#log + 1] = ("%s | %s | chat %s, shown %s, focus %s, alpha %s | min %s, docked %s | combat %s, lockdown %s, place %s"):format(
        date("%d/%m %H:%M:%S"), what, get(e and e.GetAttribute, e, "chatType"), get(e and e.IsShown, e),
        get(e and e.HasFocus, e), get(e and e.GetAlpha, e), tostring(ns.settings.min), tostring(ns.docked),
        get(InCombatLockdown), get(C_ChatInfo and C_ChatInfo.InChatMessagingLockdown),
        get(function() return (select(2, GetInstanceInfo())) end))
    while #log > 30 do table.remove(log, 1) end
end

-- The game refused what the box sent (it does with text an addon has touched,
-- in some fights): say so, instead of a message that just vanishes.
local function Refused()
    if not (S.refusedAt and S.sentAt) or math.abs(S.refusedAt - S.sentAt) > 1 then return end
    S.refusedAt = nil
    if UIErrorsFrame and UIErrorsFrame.AddMessage then UIErrorsFrame:AddMessage(L.SEND_REFUSED, 1, 0.3, 0.3) end
end

local watch = CreateFrame("Frame")
for _, ev in ipairs({ "ADDON_ACTION_BLOCKED", "ADDON_ACTION_FORBIDDEN" }) do pcall(watch.RegisterEvent, watch, ev) end
watch:SetScript("OnEvent", function(_, event, addon, func)
    if (event ~= "ADDON_ACTION_BLOCKED" and event ~= "ADDON_ACTION_FORBIDDEN") or addon ~= "Milkshakson-Phone" then return end
    S:Note(event .. " " .. tostring(func))
    S.refusedAt = GetTime()
    Refused()
end)

function S:LinkTyped(t)
    if HasLink(t) then
        if not S.link then S.link = true; S:Note("link in the box") end
    elseif t and t ~= "" then
        S.link = nil
    end
end

-- (after the game's own Enter)
function S:LinkSent()
    S.sentAt = GetTime()
    Refused()
    if not S.link then return end
    S.link, S.waiting = nil, true
    S:Note("sent")
    Later(3, function()
        if S.waiting then S.waiting = nil; S:Note("nothing came back") end
    end)
end

-- From ns.OnChat: my message came back from the game (or as a secret value).
function S:LinkBack(text, secret)
    if not S.waiting or not (secret or HasLink(text)) then return end
    S:Note(secret and "a hidden message came" or "came back")
    if not secret then S.waiting = nil end
end

function S:Changed(e, user)
    if not ns.settings then return end
    local t = Text(e)
    S:LinkTyped(t)
    if not ns.docked then return end
    if t and t:sub(1, 1) == "/" and not (e.HasFocus and e:HasFocus()) then return end -- not being typed
    if not t or t:sub(1, 1) ~= "/" then
        local before = S.prev
        S.prev, S.back, S.ended = nil, nil, before
        S:Hide()
        -- (only while typing: Enter is S:Sent, Escape goes nowhere)
        if t and t ~= "" and e.HasFocus and e:HasFocus() then
            local k = e:GetAttribute("chatType") -- (Enter resets it before S:Sent)
            S.telling = not Secret(k) and (k == "WHISPER" or k == "BN_WHISPER")
        end
        if t and before and e.HasFocus and e:HasFocus() then S:Converted(e, before) end
        return
    end
    S.prev = t
    if not S.active then
        S.active, S.stay = true, nil
        if Min() and MayOpen() then
            ns:Minimize(false)
            S.opened, S.openedKey = true, ns.OpenKey()
        end
    end
    if S.back and t:lower() ~= S.backCmd then -- "/g" became "/gi": back to the chat that was open
        local k = S.back
        S.back, S.stay = nil, nil
        if ns.OpenKey() == S.went and Store:Get(k) and not t:find("%s") then ns:Open(k) end
    end
    local cmd = t:match("^/%S*$")
    if not cmd then S:Hide() return end
    if not (user == false and S:Shown()) and S.filled ~= t then -- (Tab filling the box keeps the list)
        S.idx, S.filled = nil, nil
        S.list = ns.settings.slashSuggest and S:Match(cmd) or {}
        S:Draw()
    end
    -- exactly a chat's command: after a short pause, that chat
    local x = Find(cmd:lower())
    if x and x.key and x.key ~= ns.OpenKey() then
        Later(PAUSE, function()
            if S.prev ~= t or not (e.HasFocus and e:HasFocus()) then return end
            local from = ns.OpenKey()
            if ns.Safe(function() S.moved = S:Go(x) end) and S.moved then
                S.back, S.went, S.backCmd = from, x.key, t:lower()
            end
        end)
    end
end

-- Sent / Escape: a phone that only "/" opened goes back to minimized, unless
-- the command took it to a chat (or its output to the Console).
function S:End()
    S:Hide()
    if S.prev then S.ended = S.prev end -- (Enter: the box closes before S:Sent and the text event)
    S.active, S.prev, S.back = nil, nil, nil
    if not S.opened then return end
    S.opened = nil
    local key = S.openedKey
    Later(0, function()
        local e = Box()
        if S.stay or S.active or (e and e.HasFocus and e:HasFocus()) or Min() or ns.peek then return end
        if ns.OpenKey() ~= key then return end
        ns.Safe(ns.Minimize, ns, true)
    end)
end

-- Enter on a chat command alone ("/g"): its chat, with the box ready to type.
-- Runs after the game's own Enter, which has already closed the box.
function S:Sent()
    S:LinkSent()
    local t = S.prev or S.ended
    S:End()
    S.ended = nil
    if S.telling and not t and ns.docked then S.tellAt = GetTime() end
    S.telling = nil
    if not (ns.docked and t) then return end
    local cmd = t:lower():match("^(/%S+)%s*$")
    local e = cmd and Find(cmd)
    if not (e and e.key) then return end
    local off = Off(e)
    if off then
        if UIErrorsFrame and UIErrorsFrame.AddMessage then UIErrorsFrame:AddMessage(off, 1, 0.3, 0.3) end
        return
    end
    if not S:Go(e) then return end
    Later(0, function() if ns.OpenKey() == e.key and not Min() then ns.Safe(ns.Compose, ns) end end)
end

function S:Start()
    local e = Box()
    if S.started or not (e and e.HookScript) then return end
    S.started = true
    e:HookScript("OnTextChanged", function(self, user) ns.Timed("commands", ns.Safe, S.Changed, S, self, user) end)
    e:HookScript("OnEnterPressed", function() ns.Safe(S.Sent, S) end)
    e:HookScript("OnTabPressed", function(self) ns.Safe(S.Tab, S, self) end)
    e:HookScript("OnEditFocusLost", function() ns.Safe(S.End, S) end)
    e:HookScript("OnHide", function() ns.Safe(S.End, S) end)
    -- whisper started without typing "/w" (player menu, friends list, reply key):
    -- the game fills the box a frame later
    if hooksecurefunc then
        local function started()
            Later(0.1, function() if e.HasFocus and e:HasFocus() then ns.Safe(S.Private, S, e) end end)
        end
        local U = ChatFrameUtil
        for _, n in ipairs({ "SendTellWithMessage", "SendBNetTell", "ReplyTell", "ReplyTell2" }) do
            if type(U) == "table" and type(U[n]) == "function" then hooksecurefunc(U, n, started) end
        end
        if type(U) ~= "table" then -- older clients
            for _, n in ipairs({ "ChatFrame_SendTell", "ChatFrame_SendBNetTell", "ChatFrame_ReplyTell", "ChatFrame_ReplyTell2" }) do
                if type(_G[n]) == "function" then hooksecurefunc(n, started) end
            end
        end
    end
end
