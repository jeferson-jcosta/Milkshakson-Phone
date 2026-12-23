-- Console chat: what the game or an addon writes straight into the main chat
-- window (print, /run, /dump, addon messages) and no chat event carries. The
-- phone hides that window while it replaces the chat, so these lines went
-- nowhere. They go to the "Console" conversation (key "console"); right after
-- a slash command typed in the phone, the phone (when open) shows it.
--
-- How a line is told apart from a chat message: the window's own event
-- handler adds chat messages while it runs; a hook after that handler drops
-- every line added during it. What is left was written from outside.
local _, ns = ...
local C = {}
ns.Console = C

local KEY = "console"
C.KEY = KEY
local CMD_WINDOW = 3          -- seconds after a typed slash command: its output opens the chat

local issecret = function(v) local f = issecretvalue return f ~= nil and f(v) or false end
local pending, queued = {}, false
local lastText, cmdAt = nil, -100

local function Now() return GetTime and GetTime() or 0 end
local function On() return ns.replacing and not (ns.settings and ns.settings.showConsole == false) end

local function Hex(r, g, b)
    local function c(v) v = tonumber(v) or 1; return math.max(0, math.min(255, math.floor(v * 255 + 0.5))) end
    return ("%02x%02x%02x"):format(c(r), c(g), c(b))
end

-- one line into the conversation
function C:Add(text)
    if type(text) ~= "string" or text == "" or not ns.Store then return false end
    if ns.Auction and ns.Auction:Matches(text) then return ns.Auction:Add(text) end   -- (once: AH event + its line)
    ns.Store:Ensure(KEY, "console")
    local open = ns.IsOpen and ns:IsOpen(KEY)
    ns.Store:Add({ key = KEY, kind = "console", msg = { t = time(), text = text, info = true, ev = "SYSTEM" } }, open)
    return true
end

function C:Flush()
    queued = false
    local list = pending
    pending = {}
    local any = false
    for _, t in ipairs(list) do if C:Add(t) then any = true end end
    -- the output of a command you just typed: show it (phone open, not minimized)
    if any and Now() - cmdAt <= CMD_WINDOW and ns.IsUp and ns:IsUp() and ns.Open and not (ns.IsOpen and ns:IsOpen(KEY)) then
        ns:Open(KEY)
    end
end

local function Queue()
    if queued then return end
    queued = true
    if C_Timer and C_Timer.After then C_Timer.After(0, function() ns.Timed("console", C.Flush, C) end) else C:Flush() end
end

-- AddMessage on the main chat window (after the game's own)
function C.OnAdd(_, text, r, g, b)
    if not On() then return end
    if text == nil or issecret(text) then return end
    text = tostring(text)
    if text == "" then return end
    if r ~= nil and not issecret(r) and not text:find("^|c") then text = "|cff" .. Hex(r, g, b) .. text .. "|r" end
    pending[#pending + 1] = text
    Queue()
end

-- The window's chat events: a message filter (the game's API) is called by the
-- window before it adds the line; a hook after its event handler drops what it
-- added from there. Without the filter API: lines holding the event's text.
local mark = nil
function C.Filter(self)
    if self == C.frame and not mark then mark = #pending + 1 end
    return false
end

function C.AfterEvent(_, event, msg)
    if mark then
        for i = #pending, mark, -1 do table.remove(pending, i) end
        mark = nil
    elseif type(msg) == "string" and not issecret(msg) and msg ~= "" then
        for i = #pending, 1, -1 do
            if pending[i]:find(msg, 1, true) then table.remove(pending, i) end
        end
    end
end

function C:Start()
    if C.started then return end
    local f = DEFAULT_CHAT_FRAME or ChatFrame1
    if type(f) ~= "table" or not hooksecurefunc then return end
    C.started = true
    C.frame = f
    hooksecurefunc(f, "AddMessage", C.OnAdd)
    if f.HookScript then f:HookScript("OnEvent", C.AfterEvent) end
    local add = (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter) or ChatFrame_AddMessageEventFilter
    if add and ns.Route and ns.Route.EVENTS then
        for _, e in ipairs(ns.Route.EVENTS) do pcall(add, e, C.Filter) end
    end
    -- a slash command typed in the chat box: its output is wanted on screen
    local eb = f.editBox or _G.ChatFrame1EditBox
    if eb and eb.HookScript then
        eb:HookScript("OnTextChanged", function(self)
            local ok, t = pcall(self.GetText, self)
            if ok and type(t) == "string" and not issecret(t) then lastText = t end
        end)
    end
    if ChatEdit_SendText then
        hooksecurefunc("ChatEdit_SendText", function()
            if type(lastText) == "string" and lastText:find("^%s*/") then cmdAt = Now() end
        end)
    end
end
C:Start()
