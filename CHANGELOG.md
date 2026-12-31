# Changelog - Milkshakson - Phone

## Unreleased
- A message the game refuses to send now says so on screen, and the last steps of messages with links are kept in the saved settings, to find why some do not show.

## 0.11.1
- **Whispering goes to that private chat:** when you start a whisper (`/w`, `/r`, the player menu, the friends list) or send one, the phone shows that player's chat, also for someone you never talked to. Whispers sent by addons don't open it.
- **Fix: typing box see-through:** typing with the phone minimized showed the professions behind the text; the box now has a solid background.

## 0.11.0
- **"/" suggests commands:** typing "/" opens the phone and lists what fits above the typing box: chats, your channels by number, commands of the game and of your addons, emotes (from the 2nd letter). Tab / Shift+Tab or a click picks one, Enter runs it. Protected commands (/cast, /target...) work as always but are not listed. After the command the phone minimizes again if "/" was what opened it. Options "Typing "/": suggest commands" and "Typing "/" opens the minimized phone" (on).
- **"/g" goes to the guild chat:** a chat command (/g, /p, /s, /2...) shows that chat as you type it, and Enter on the command alone leaves the typing box ready there (not in a guild / party / raid: it says so); "/w Name" and "/r" show the private chat if there is one.
- **The game's own chat in a raid / party:** joining minimizes the phone and brings the game's chat windows back; leaving gives the chat to the phone again (in combat it waits for the end of the fight). One option for raid, one for party (both on).
- **Easier to read chats:** a "New messages" line above the first unread message, messages in a row from the same person grouped in one block, and a button to go back to the newest message (with how many came in) while you read older ones.
- Restoring the phone marks the chat on screen as read.
- **Fix: Lua error when opening a trainer inside a dungeon** ("attempt to index local 'l2' (a secret string value)"): when the game hides the NPC's name or title, the phone no longer tries to read it.

## 0.10.0
- **"Whispers" folder:** every private chat in one row of the list, its round icon ringed in the whisper pink (unread count, newest message, lit when you just whispered); click it to see them, "Back" to return. Pinned chats stay in the list. Option "Private chats in one \"Whispers\" folder" (on).
- **No Auction House chat:** its lines (sold, won, outbid, Trader's prices) are in the Console chat now, without a badge or pill of their own.
- **Whispers you send come first:** when you whisper someone, that chat goes to the top of the list (above groups and channels, newest first) while the talk is fresh, and its row lights up in the theme color for 2 minutes.
- **Console chat:** what the game or an addon writes straight into the chat window (`/run print(...)`, `/dump`, addon messages) went nowhere while the phone replaced the chat. It now goes to a "Console" chat (badge, and a pill while minimized); right after a slash command typed in the phone, the phone shows it. Option "Console chat" (on).

## 0.9.1
- **Options in tabs:** the settings page is grouped in tabs (one subject per tab) instead of one long page; the open tab is kept when you change the language (shared MilkshaksonUI v16).
- **"[Show message]" works:** on a message the game hid as maybe inappropriate, clicking "[Show message]" now shows the real text in the phone (before, only the game's hidden chat got it).
- **Open chat no longer under the professions:** when the phone opened (or grew from a pill), the professions' click areas stayed where the icons were before, over the chat's last messages: hovering them showed the profession tooltip and a click opened the profession. They now follow the icons whenever the phone grows, moves or is resized.

## 0.9.0
- **Loot rolls as important as the group chat:** while minimized, new rolls get their own unread pill (with the count) right after the group's; click it to open the rolls.
- **Loot rolls, one card per item:** the item with its icon on top, then who won it ("You won!" in gold when it was you, "Rolling..." while open), then your own roll on its own line, then everyone else's rolls in a softer colour. Cards are left aligned, with the time, and the ones you rolled **Need** on have an orange background.

## 0.8.4
- **Group chat in combat:** in combat inside an instance the game hides party / raid lines from addons. The phone now shows them live anyway (display only, the game's own text): minimized, in the group lines under the pills; open, in a box at the bottom of the chat. They can't be saved in the chat (a game rule) and go a minute after combat ends. Follows the option "Minimized, in a party / raid: show the group chat's last messages".
- **The minimized phone is above the action bar's lion / gryphon art**, and can be resized there too: drag a side edge or the corner to change its width (its height follows its content). Drag the top bars to move it.
- **Professions bar:** on a narrow phone the levels (225/300) get a smaller font instead of being cut.
- The red "messages hidden in combat" banner is gone: now a small lock in the status line, next to the theme button, while the game hides chat from addons (mouse over it for the explanation). It goes away when combat ends.

## 0.8.3
- **Translation packs:** a separate addon (for example "Milkshakson-Translations") can add a new language without changing this one; the language picker in the options lists it (shared MilkshaksonUI v15, see README).
- **Performance meter:** Options > Performance (or `/ph perf`) shows how much time the phone's own code took this session, per event, redraw and mouse check: the worst call and how many took 16 ms or more (a dropped frame). Kept in the saved variables, to find any freeze. Load test: 2000 Trade messages with the chat open, no new frames, no slowdown as the history grows.

## 0.8.2
- The "messages hidden in combat" banner now says it right: in combat inside an instance the game hides chat messages from addons (a game rule); the ones sent meanwhile can't be shown, new ones show up again after combat.

## 0.8.1
- **Fix: "AddOn tried to call the protected function Frame:Show()" in combat** (e.g. a weapon skill up while fighting). The professions' click areas no longer lock the professions bar in combat.

## 0.8.0

- **Windows fit your monitor:** on a smaller screen (or a bigger UI scale) a window bigger than the screen gets smaller / scaled down to fit and stays inside the screen; again when the resolution or UI scale changes (shared MilkshaksonUI v14).

- **Professions bar responsive**: on a narrower phone (or with the action bar's lion / gryphon frame over the minimized phone) the levels move under the icons; still too narrow, the icons spread evenly over the room there is. The professions always show, never covered by the action bar art.

- **Rolls in the group chat too**: in a party or raid each item rolled on is also one line in the group's chat (and in the group lines under the minimized phone): who chose Need / Greed / Pass with the rolls and who won, updated as the choices come in. Only on your screen, nothing is sent. Option "Rolls in the group chat too" (on).

- **What's new window redesigned:** header in the addon's theme color with its icon, a card per version, headings, quotes and bullets (shared MilkshaksonUI v13). README with emoji headings.
- **Top bar fixed**: the theme switch, gear and -/+ moved up to the status line (clock / money / zone), so the professions get the whole top bar and no icon sits over a skill anymore.
- **Theme switch in the chats header** (crest, left of the gear): click Alliance -> Horde -> Messenger, right click back to your faction.

## 0.7.0
- **Open phone on top**: while open (also when opened by the mouse) it shows over the action bars, buffs and unit frames; minimized it goes back under them. Option "Open phone on top of the action bars and buffs" (on).
- Opened by the mouse over a pill: the **"Chats" + pills row stays at the bottom**, where it was under the mouse (the phone grows upward; the chat you read keeps its pill, dimmed), so you can move to another pill; it all goes when the mouse leaves.
- Fix: after login / `/reload` the game's typing box showed over the minimized phone ("Chats" row) without typing; it also stays hidden when the game fades it in by itself.
- **Esc minimizes the phone** (option, on): other open windows close as usual with the same Esc, also in combat; while typing, Esc only leaves the typing box.
- **Fair play notice** at the top of the options page (and in About): the addon follows the game's rules, only shows what the game already tells you, every action needs your own click. MilkshaksonUI v12.
- **Starts minimized** on login and `/reload`; the first restore opens your last chat (it is not marked read while minimized).
- The **typing bar only shows inside a chat**: the chats list (no chat open) and the Combat chat give its room to the panes. Enter still opens the game's typing box there.
- **Group feed**: minimized and in a party / raid, the group chat's last 3 messages show under the pills, **in and out of combat**; a click opens the chat. It goes away when you leave the group or the group chat is cleared. Option "Minimized, in a party / raid: show the group chat's last messages" (on).
- "Minimize when combat starts" no longer minimizes while your party / raid chat is open.

## 0.6.1
- **About** button in Options: what the addon does and its commands, in your language (same text as the GitHub and CurseForge pages). MilkshaksonUI v11.
- Public `MilkshaksonPhone_LootMessage(addon, text)`: other addons (Milkshakson-Ninjas: good loot, roll helper) add lines to the Loot rolls chat.

## 0.6.0
- **What's new** popup: after an update, the release notes of the new version show once (Options > "What's new" shows them again; a checkbox turns it off). MilkshaksonUI v10.
- **Money in the title bar**, after the clock, with the gold / silver / copper coin icons like the bags (updates when it changes). Option "Money in the title bar" (on).
- Money in messages shows with the coin icons, like the bags: the game's "3 Silver, 20 Copper" everywhere, and "1g 2s 3c" in addon / system / Auction House lines.
- Options: changing the language changes the options page right away (it used to need /reload) — MilkshaksonUI v9.
- Fix: minimized, a click on the "Chats (n)" row did not restore the phone (only the top bar did).

## 0.5.0
- **Trainers**: every profession trainer you open is remembered (name, zone, subzone, coordinates and the ranks it teaches, account-wide per faction); a profession's tooltip in the top bar lists them (the ones in your zone first). The game has no list of trainers, so it only knows the ones you visited; with none yet, the "learn the next rank" tooltip says so.
- Round profession icons with a thin ring, like the chats list.
- Profession level colors, against the real cap of 300: **green** = 300/300, **red** = still low (under 120), **blue with a +** ("200/225+") = the next rank can be learned now at a trainer (skill within 25 of the rank's top and character level 10 / 20 / 35). The tooltip says which.
- More room between the top bar items, the pills and the buttons; the options button is a gear (like the other Milkshakson windows) instead of "...", centered with the -/+ button; the pills are centered in their row.
- **Professions in the top bar** (minimized too: top bar = professions + buttons, the row under it = "Chats (n)" + the unread pills, items centered in each row): each profession's icon with its level ("155/225"; name on hover; colors below), updated when a skill goes up; **click opens the profession** (its own spell, Mining opens Smelting; gathering skills without a window do nothing; not in combat). Option "Professions in the top bar" (on).
- The drawer arrow and the search box moved to their own row under the top bar.

## 0.4.0
- **Alliance / Horde theme** (Options > Theme: My faction (default), Alliance, Horde, Messenger (the old green)): Alliance = dark navy with gold, your messages in blue; Horde = dark red with amber, your messages in red; the faction crest very faint behind the messages. Switches live.
- **Round icons** (rings and unread badges round too) in the chats list and the chat header, with a thin ring (the player's class color for private chats, the theme color for the rest). Cleaner list: softer separators, the open chat marked with a thin accent bar.
- **Auction House chat** (option, on): your AH purchases, sales, auctions created / expired / cancelled and outbids in their own conversation, with a badge and a pill while minimized. From the AH events (the game prints them without a chat event, so they were lost while the phone replaced the chat) and the AH system messages (same text twice = once). Other addons can add lines: `MilkshaksonPhone_AuctionMessage(text)` (Milkshakson-Trader sends its purchases and sales with prices).
- Drawer initials: joined words count as words ("LocalDefense" -> LD, not LO; "LookingForGroup" -> LF).
- **Professions** chat: every skill up ("Tailoring rose to 45") gets its own conversation with a badge and preview, and a pill while the phone is minimized (they used to go to the quiet System chat). Option "Professions chat (skill ups)" (on); any client language.
- New layout: one **top bar** across the whole phone (drawer arrow over the icons column, search, options, -/+); the open chat's header (icon, name, copy) sits inside the chat pane, under it. The minimized phone is a bit lower (34 px bar).
- Chats have a thin **scroll bar** on the right (drag the thumb or click the track; dragging to the top loads older messages, like the wheel). Hidden when everything fits.
- **Message text size** option, separate from the phone's font size (list, headers, typing bar). Until you change it, it follows the phone's size.
- **Drawer:** the chats list starts collapsed to its icons (64 px) with each chat's initials on the icon (hover: name and last message); the arrow in the chats header opens / collapses it (the game's arrow icons). Slides when animations are on. Also in Options and `/ph drawer` (`/ph gaveta`).
- The search box moved up into the top bar (where "Chats" is shown while minimized); it also works with the list collapsed.
- **Loot rolls** chat: one message per item rolled on in your group — who chose Need, Greed, Disenchant or Pass (with the roll numbers, highest first) and who won it ("Everyone passed" too). Read from the game's loot messages in any client language. Option "Loot rolls chat" (on). In a dungeon or raid it sits right under the group chat.
- The Milkshakson addons show their messages in one "Milkshakson-Addons" conversation on the phone, each line tagged with the addon: `MilkshaksonPhone_AddonMessage(addon, text)` (used by Milkshakson-Trader). The game's chat window is hidden while the phone replaces it, so their chat messages were lost.

## 0.3.4
- Fix: "Milkshakson-Phone has been blocked from an action" on ESC (SpellStopCasting / SpellStopTargeting). Phone re-assigned the game's `StaticPopupDialogs` table at login, which tainted every dialog check the game does on ESC. Now it only adds its own dialog to it.

## 0.3.3
- Fix: pressing ESC could make the game block "SpellStopCasting" and offer to disable addons (seen in dungeons). The phone no longer opens the game's own player menu ("More (game menu)" removed; shift/ctrl-click on a name does nothing): opening it from addon code tainted the game's ESC handling. The phone's player menu keeps whisper, invite, guild invite, add friend, /who, copy name and ignore.
- While the phone replaces the chat, no other chat shows: the game's chat no longer comes back during combat / encounters (only the banner; messages the game hides from addons are not shown then), and **EllesmereUI Chat**'s panels are hidden too (through its own visibility rule, its settings are not changed).
- Auto-join (General/Trade/LocalDefense) is skipped inside instances and while the game locks chat.
- Resize the phone by dragging any border or corner (not only the grip at the bottom right). Off while "Lock position and size" is on or the phone is minimized.

## 0.3.2
- Fix: the **Archived** folder did not open (clicking it raised an error).

## 0.3.1
- Option: minimize when not used for 5 minutes (0 - 30, 0 = off). Not used = no mouse over the phone, no typing, no menu open; new messages do not count.

## 0.3.0
- Private chats with nothing new for 2 hours (option, 0 = off) go after the channels (General, Trade...); a new message brings them back up; unread ones stay up.
- Options and -/+ only in the chats header (always there, also minimized); the chat header keeps just the copy button.
- Fix: the Combat chat said the phone was not replacing the game's chat when it was open on /reload (the log now goes in when the phone takes the chat).
- New "Combat" chat (before System in the list): the game's own Combat Log window inside the phone. On WoW: Forever addons can't read the combat log (no API, and its lines are protected), so there is no summary. Option, on by default.
- Search box at the top of the chats list: shows the chats whose name or messages match (newest match first, with the count), and an opened chat shows only the matching messages, with the term highlighted. x or Esc clears it.
- Copy: the copy button at the top of a chat (or right-click a chat in the list) opens the whole chat as plain text, selected, in a window - Ctrl+C copies it. Right-click a message: Copy message (also for your own). Links become plain text.
- Archived: private chats with nothing new for 3 days (option, 0 = never) go to "Archived (N)" at the end of the list (with their unread count); click it to see them, "Back" to return. A new message brings a chat back. Right-click a private chat: Archive / Unarchive.
- Joining a new group clears the group chat (party, raid, instance). Option, on by default.
- Option (on by default): minimize when combat starts; it opens again when the fight ends, if combat was what minimized it.
- Every bubble uses the whole width of the chat (same margin on both sides), so the edges line up; your messages keep the text on the right. Option "Bubbles fit their text" for the previous look.
- Fix: your own messages in channels, guild and group showed as someone else's (left side, with your name). On Forever names have a last name, so you are now recognized by your GUID; old saved messages are fixed by your full name.
- Option: message alignment - Messenger (yours on the right, default), All on the left, All on the right. Your bubbles stay green.
- Option: font size of the phone (0.80x - 1.60x of the game's size), for every text; list rows grow with it; applied at once.
- Minimized: a click on the "Chats" header restores the phone (dragging it still moves it).
- Typing while minimized (Enter, "/" for a command, "r" to reply) no longer restores the phone: the typing box shows over the header while you type and goes away after sending or Escape.

## 0.2.1
- Fix: minimized, the game's typing box (always shown with some chat styles) covered the count pills, so the mouse over a pill did nothing. While minimized it is moved below the phone (outside its area), invisible and click-through, so it covers neither the pills nor the + button; Enter restores the phone.
- Chat names in the list and at the top of the open chat colored by type: Guild green, Party blue, Raid orange, Officers, channels in their own color (players keep their class color). Follows the "text colors by chat type" option.

## 0.2.0
- Minimize / restore buttons are the game's - / + buttons (as in Ready Quests).
- Smooth transition when minimizing / restoring: the height eases, the content fades in when restoring and fades out (before hiding) when minimizing. Option, on by default, with the time set by a slider (0.05 - 1 s, default 0.25 s).
- Option (on by default): when minimized, the mouse over a count pill (Guild, Party, Whispers) opens the phone right on that chat; leaving minimizes it again (after half a second; not while typing or with a menu open). A click on it while it is open this way restores it for good; - minimizes it until the mouse leaves.
- Minimized: colored count pills for Guild (green), Party / Raid (blue / orange) and Whispers (pink), in the game's chat colors, only when there is something unread. Click one to open that chat (whispers: the latest).

## 0.1.0
First version: the chat as a phone messenger.
- Two panes: chats on the left, the open chat on the right, in bubbles (yours on the right), with sender names in class color, time, day separators and clickable links.
- One chat per player (whispers, Battle.net), party, raid, instance, guild, officers, nearby (say / yell / emotes) and each channel.
- Always on top: party / raid and guild while you are in one, then General, Trade, LocalDefense and the other channels you are in. Joins General, Trade and LocalDefense by itself on login, /reload and zone change (never in combat; option).
- Replaces the game's chat (option, on by default): the game's typing box sits on the phone and types to the open chat; slash commands work as usual.
- System and NPC messages in one quiet chat at the end of the list (no count, no last message unless you monitor it); each can be switched off.
- Text colored by chat type (game's chat colors); icons for Trade (coin), LocalDefense (sword), General (map), Nearby (people).
- Players: right-click a message for whisper, invite to group / guild, add friend, /who (answer on the phone), copy name, ignore and the game's own menu; click a name for a private chat.
- Unread counts (grey for muted chats), pin, mute, clear, delete; channels used only by other addons (HarvestMate) are hidden, and any channel can be hidden.
- When the game hides messages from addons (combat / encounters), the game's chat comes back with a warning until it ends.
- Light on performance: grouped redraws, new messages only add their bubble, 50 messages at a time, nothing drawn while minimized.
- Errors are shown on the phone. `/ph probe`, `/ph status`, `/ph test` for diagnostics.
