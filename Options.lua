-- Options panel: Options > AddOns > Milkshakson > Phone
local _, ns = ...
local L = ns.L

function ns:BuildOptions(db)
    local UI = MilkshaksonUI
    if not UI then return end
    local R = function() if ns.Refresh then ns:Refresh() end end

    local root = UI:NewPanel("Phone", L.CFG_DESC)
    if UI.FairPlay then UI:FairPlay(root, ns.localeCode) end -- fair play notice (all Milkshakson addons)
    -- settings grouped in tabs (lib v16; older lib: one long page with sections)
    local function Tab(name, section)
        if UI.Tab then return UI:Tab(root, name) end
        UI:Section(root, section or name)
        return root
    end

    local p = Tab(L.CFG_CHAT_SECTION)
    UI:Check(p, L.CFG_CHAT, L.CFG_CHAT_TIP, function() return db.replaceChat end, function(v) ns:SetReplace(v) end)
    UI:Slider(p, L.CFG_FONT, 0.8, 1.6, 0.05, "%.2fx", function() return db.fontScale end,
        function(v) db.fontScale = math.floor(v * 100 + 0.5) / 100; if ns.ApplyFontScale then ns:ApplyFontScale() end end, L.CFG_FONT_TIP)
    UI:Slider(p, L.CFG_CHATFONT, 0.8, 2.0, 0.05, "%.2fx", function() return db.chatFontScale or db.fontScale end,
        function(v) db.chatFontScale = math.floor(v * 100 + 0.5) / 100; if ns.ApplyFontScale then ns:ApplyFontScale() end end, L.CFG_CHATFONT_TIP)
    UI:Note(p, L.CFG_THEME)
    UI:Radio(p, { { "auto", L.THEME_AUTO }, { "alliance", L.THEME_ALLIANCE }, { "horde", L.THEME_HORDE }, { "messenger", L.THEME_MESSENGER } },
        function() return db.theme or "auto" end, function(v) db.theme = v; if ns.ApplyTheme then ns:ApplyTheme() end end)
    UI:Note(p, L.CFG_ALIGN)
    UI:Radio(p, { { "messenger", L.ALIGN_MESSENGER }, { "left", L.ALIGN_LEFT }, { "right", L.ALIGN_RIGHT } },
        function() return db.align end, function(v) db.align = v; if ns.Redraw then ns:Redraw() end end)
    UI:Check(p, L.CFG_FIT, nil, function() return db.fitBubbles end, function(v) db.fitBubbles = v or nil; if ns.Redraw then ns:Redraw() end end)
    UI:Check(p, L.CFG_COMBAT, L.CFG_COMBAT_TIP, function() return db.combatMinimize end, function(v) db.combatMinimize = v end)
    UI:Note(p, L.CFG_NATIVE)
    UI:Check(p, L.CFG_NATIVE_RAID, L.CFG_NATIVE_TIP, function() return db.nativeRaid end, function(v) db.nativeRaid = v; ns:SyncReplace() end)
    UI:Check(p, L.CFG_NATIVE_PARTY, L.CFG_NATIVE_TIP, function() return db.nativeParty end, function(v) db.nativeParty = v; ns:SyncReplace() end)
    UI:Check(p, L.CFG_SLASH, L.CFG_SLASH_TIP, function() return db.slashSuggest end, function(v) db.slashSuggest = v end)
    UI:Check(p, L.CFG_SLASHOPEN, L.CFG_SLASHOPEN_TIP, function() return db.slashOpen end, function(v) db.slashOpen = v end)
    UI:Check(p, L.CFG_ESC, L.CFG_ESC_TIP, function() return db.escMinimize end, function(v) db.escMinimize = v; if ns.SyncEsc then ns:SyncEsc() end end)
    UI:Check(p, L.CFG_ONTOP, L.CFG_ONTOP_TIP, function() return db.onTop end, function(v) db.onTop = v; if ns.SyncStrata then ns:SyncStrata() end end)
    UI:Check(p, L.CFG_GROUPFEED, L.CFG_GROUPFEED_TIP, function() return db.groupFeed end, function(v) db.groupFeed = v; if ns.UpdateFeed then ns:UpdateFeed() end end)
    UI:Slider(p, L.CFG_IDLE, 0, 30, 1, "%d min", function() return db.idleMinutes end,
        function(v) db.idleMinutes = math.floor(v + 0.5) end, L.CFG_IDLE_TIP)
    UI:Check(p, L.CFG_HOVER, L.CFG_HOVER_TIP, function() return db.hoverExpand end, function(v) db.hoverExpand = v end)
    UI:Check(p, L.CFG_ANIMATE, nil, function() return db.animate end, function(v) db.animate = v end)
    UI:Slider(p, L.CFG_ANIM_TIME, 0.05, 1, 0.05, "%.2f s", function() return db.animTime end,
        function(v) db.animTime = math.floor(v * 100 + 0.5) / 100 end, L.CFG_ANIM_TIME_TIP)
    UI:Check(p, L.CFG_LOCK, nil, function() return db.locked end, function(v) db.locked = v or nil; ns:Layout() end)
    UI:Check(p, L.CFG_DRAWER, L.CFG_DRAWER_TIP, function() return db.listCollapsed end, function(v) ns:SetCollapsed(v) end)
    UI:Buttons(p, {
        { L.CFG_RESET, function() SlashCmdList.MILKSHAKSONPHONE("reset") end },
    })

    p = Tab(L.TAB_EXTRAS, L.CFG_CONVS)
    if UI.Tab then UI:Section(p, L.CFG_CONVS) end
    UI:Check(p, L.CFG_AUTOJOIN, L.CFG_AUTOJOIN_TIP, function() return db.autoJoin end, function(v) db.autoJoin = v; if v then ns:AutoJoin() end end)
    UI:Section(p, L.CFG_FILTERS)
    local function Hide(kind, on) if not on and ns.CloseKind then ns:CloseKind(kind) end R() end
    UI:Check(p, L.CFG_SYSTEM, L.CFG_SYSTEM_TIP, function() return db.showSystem end, function(v) db.showSystem = v; if not v and not db.showNPC then Hide("system", v) end; R() end)
    UI:Check(p, L.CFG_NPC, nil, function() return db.showNPC end, function(v) db.showNPC = v; if not v and not db.showSystem then Hide("system", v) end; R() end)
    UI:Check(p, L.CFG_COMBATLOG, L.CFG_COMBATLOG_TIP, function() return db.combatLog end, function(v) db.combatLog = v; if not v and ns.CloseKind then ns:CloseKind("combat") end; R() end)
    UI:Check(p, L.CFG_ROLLS, L.CFG_ROLLS_TIP, function() return db.showRolls end, function(v) db.showRolls = v; if not v and ns.CloseKind then ns:CloseKind("rolls") end; R() end)
    UI:Check(p, L.CFG_ROLLS_GROUP, L.CFG_ROLLS_GROUP_TIP, function() return db.rollsInGroup end, function(v) db.rollsInGroup = v end)
    UI:Check(p, L.CFG_SKILLS, L.CFG_SKILLS_TIP, function() return db.showSkills end, function(v) db.showSkills = v; R() end)
    UI:Check(p, L.CFG_MONEY, L.CFG_MONEY_TIP, function() return db.showMoney end,
        function(v) db.showMoney = v; if ns.UpdateProfessions then ns:UpdateProfessions() end end)
    UI:Check(p, L.CFG_PROFLEVELS, L.CFG_PROFLEVELS_TIP, function() return db.showProfLevels end,
        function(v) db.showProfLevels = v; if ns.UpdateProfessions then ns:UpdateProfessions() end end)
    UI:Check(p, L.CFG_CONSOLE, L.CFG_CONSOLE_TIP, function() return db.showConsole end, function(v) db.showConsole = v; R() end)
    UI:Buttons(p, {
        { L.CFG_ROLLS_DIAG, function() SlashCmdList.MILKSHAKSONPHONE("rolls") end },
        { L.CFG_PERF, function() SlashCmdList.MILKSHAKSONPHONE("perf") end, L.CFG_PERF_TIP },
    })
    UI:Check(p, L.CFG_MONITOR, L.CFG_MONITOR_TIP, function() return db.monitorSystem end, function(v) db.monitorSystem = v; R() end)
    UI:Check(p, L.CFG_COLORS, L.CFG_COLORS_TIP, function() return db.typeColors end, function(v) db.typeColors = v; if ns.Redraw then ns:Redraw() end end)
    p.y = p.y - 8
    UI:Check(p, L.CFG_RESETPARTY, nil, function() return db.resetParty end, function(v) db.resetParty = v end)
    UI:Check(p, L.CFG_WFOLDER, L.CFG_WFOLDER_TIP, function() return db.whisperFolder end, function(v) db.whisperFolder = v; if not v then ns.listMode = "main" end; R() end)
    UI:Slider(p, L.CFG_STALE, 0, 24, 1, "%d h", function() return db.staleHours end,
        function(v) db.staleHours = math.floor(v + 0.5); R() end, L.CFG_STALE_TIP)
    UI:Slider(p, L.CFG_ARCHIVE, 0, 30, 1, "%d", function() return db.archiveDays end,
        function(v) db.archiveDays = math.floor(v + 0.5); R() end, L.CFG_ARCHIVE_TIP)
    UI:Check(p, L.CFG_MUTE_CH, nil, function() return db.muteChannels end, function(v) db.muteChannels = v end)
    UI:Check(p, L.CFG_MUTE_SYS, nil, function() return db.muteSystem end, function(v) db.muteSystem = v end)
    UI:Slider(p, L.CFG_MAX, 50, 1000, 50, "%d", function() return db.maxMsgs end,
        function(v) db.maxMsgs = v end, L.CFG_MAX_TIP)
    UI:Buttons(p, {
        { L.CFG_CLEAR, function() SlashCmdList.MILKSHAKSONPHONE("clear") end },
    })

    p = Tab(L.TAB_GENERAL, L.CFG_DATA)
    UI:Buttons(p, { { L.ABOUT, function() if ns.ShowAbout then ns:ShowAbout() end end }, { L.WHATS_NEW, function() if ns.ShowWhatsNew then ns:ShowWhatsNew(true) end end } })
    if UI.Tab then UI:Section(p, L.CFG_DATA) end
    UI:Note(p, L.CFG_DATA_NOTE)
    p.y = p.y - 12

    UI:Section(p, L.CFG_LANGUAGE)
    UI:Language(p, ns, db, R)

    UI:Support(p)

    ns.optionsPanel = root
    ns.optionsCategory = UI:Register(root, "Phone")
end

function ns:OpenOptions()
    if MilkshaksonUI then MilkshaksonUI:Open(ns.optionsCategory) end
end
