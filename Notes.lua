-- Release notes shown once after an update (MilkshaksonUI:WhatsNew) and by the
-- "What's new" button in Options. Newest first; en = English, pt = Portuguese.
-- At each release: add the new version on top (from CHANGELOG.md).
local ADDON, ns = ...

ns.NOTES = {
    { v = "0.11.1",
      en = {
        "**Whispers open their chat:** start a whisper (`/w`, `/r`, the player menu, the friends list) or send one, and the phone goes to that private chat, also with someone you never talked to. Whispers sent by addons don't open it.",
        "**See-through typing box:** typing with the phone minimized showed the professions behind the text; the box now has a solid background.",
      },
      pt = {
        "**Sussurros abrem a conversa:** comece um sussurro (`/w`, `/r`, menu do jogador, lista de amigos) ou envie um, e o celular vai para aquela conversa privada, mesmo com quem você nunca conversou. Sussurros enviados por addons não abrem.",
        "Correção: **caixa de digitação transparente:** ao digitar com o celular minimizado, as profissões apareciam atrás do texto; agora a caixa tem fundo sólido.",
      } },
    { v = "0.11.0",
      en = {
        "**\"/\" suggests commands:** typing \"/\" opens the phone and lists what fits: chats, your channels by number, commands of the game and of your addons, emotes (from the 2nd letter). Tab, Shift+Tab or a click picks one, Enter runs it. Protected commands (`/cast`, `/target`...) work as always but are not in the list.",
        "**`/g` goes to the guild chat:** `/g`, `/p`, `/s`, `/2`... show that chat as you type, and Enter on the command alone leaves you ready to write there. No guild, party or raid? It says so.",
        "**The game's own chat in a party / raid:** joining minimizes the phone and brings the game's chat windows back; leaving gives the chat to the phone again. **On by default:** to keep the phone in groups, turn off \"Party\" and / or \"Raid\" in Options > Chat.",
        "**Easier to read:** a \"New messages\" line above the first unread one, messages in a row from the same person in one block, and a button back to the newest message while you read older ones.",
        "Lua error when opening a trainer inside a dungeon.",
        "Restoring the phone marks the chat on screen as read, and with no chat open it says \"Pick a chat on the left\" instead of showing an empty header.",
      },
      pt = {
        "**\"/\" sugere comandos:** digitar \"/\" abre o celular e lista o que combina: conversas, seus canais pelo número, comandos do jogo e dos seus addons, emotes (a partir da 2ª letra). Tab, Shift+Tab ou um clique escolhe, Enter executa. Comandos protegidos (`/cast`, `/target`...) funcionam como sempre, mas não aparecem na lista.",
        "**`/g` vai para o chat da guilda:** `/g`, `/p`, `/s`, `/2`... mostram a conversa enquanto você digita, e Enter só com o comando já deixa você pronto para escrever nela. Sem guilda, grupo ou raide? Ele avisa.",
        "**Chat padrão do jogo em grupo / raide:** ao entrar, o celular minimiza e as janelas de chat do jogo voltam; ao sair, o celular assume o chat de novo. **Vem ligado:** para manter o celular em grupo, desligue \"Grupo\" e / ou \"Raide\" em Opções > Chat.",
        "**Mais fácil de ler:** linha \"Mensagens novas\" acima da primeira não lida, mensagens seguidas da mesma pessoa num bloco só, e um botão para voltar à mais recente enquanto você lê as antigas.",
        "Correção: erro de Lua ao abrir um treinador dentro de uma masmorra.",
        "Correção: restaurar o celular marca como lida a conversa na tela, e sem conversa aberta ele mostra \"Escolha uma conversa à esquerda\" em vez de um cabeçalho vazio.",
      } },
    { v = "0.10.0",
      en = {
        "**Console chat:** what the game or an addon writes straight into the chat window (`/run print(...)`, `/dump`, addon messages, the Auction House) goes to a \"Console\" chat. Right after a slash command you type, the phone opens it.",
        "**\"Whispers\" folder:** every private chat in one row, its icon ringed in whisper pink (unread count, newest message); click to see them, \"Back\" to return. Option in Options.",
        "**Whispers you send come first:** that chat goes to the top and lights up for 2 minutes.",
        "**No Auction House chat of its own:** its lines (sold, won, outbid, Trader's prices) are in Console, without a badge or pill.",
      },
      pt = {
        "**Conversa Console:** o que o jogo ou um addon escreve direto na janela de chat (`/run print(...)`, `/dump`, mensagens de addons, a Casa de Leilões) vai para a conversa \"Console\". Logo depois de um comando com barra que você digita, o telefone a abre.",
        "**Pasta \"Sussurros\":** todas as conversas privadas numa linha, com o ícone num anel rosa de sussurro (não lidas, mensagem mais nova); clique para vê-las, \"Voltar\" para sair. Opção nas Opções.",
        "**Sussurros que você manda vêm primeiro:** a conversa sobe para o topo e fica destacada por 2 minutos.",
        "**Sem conversa própria da Casa de Leilões:** as mensagens (vendido, ganho, lance superado, preços do Trader) ficam no Console, sem selo nem pílula.",
      } },
    { v = "0.9.1",
      en = {
        "**Options in tabs:** the settings page is grouped by subject instead of one long page; the open tab is kept when you change the language.",
        "**\"[Show message]\" works:** on a message the game hid as maybe inappropriate, clicking it now shows the real text in the phone.",
        "**Open chat no longer under the professions:** when the phone opened or grew, the professions' click areas stayed over the last messages (their tooltip showed and a click opened the profession). They now follow the icons when the phone grows, moves or is resized.",
      },
      pt = {
        "**Opções em abas:** a página de configurações fica agrupada por assunto, em vez de uma página longa; a aba aberta continua ao trocar o idioma.",
        "Correção: **\"[Mostrar mensagem]\" funciona:** numa mensagem que o jogo escondeu como talvez inadequada, clicar agora mostra o texto real no telefone.",
        "Correção: **conversa aberta não fica mais sob as profissões:** quando o telefone abria ou crescia, as áreas de clique das profissões ficavam sobre as últimas mensagens (mostravam o tooltip e um clique abria a profissão). Agora acompanham os ícones quando o telefone cresce, move ou muda de tamanho.",
      } },
    { v = "0.9.0",
      en = {
        "**Loot rolls, one card per item:** the item with its icon, then who won it (\"You won!\" in gold when it was you), your own roll on its own line, and everyone else's rolls in a softer colour. Items you rolled **Need** on get an orange card.",
        "**Loot rolls as important as the group chat:** while minimized, new rolls get their own unread badge right after the group's.",
      },
      pt = {
        "**Rolagens de loot, um cartão por item:** o item com o ícone, depois quem ganhou (\"Você ganhou!\" em dourado quando foi você), sua rolagem numa linha própria e as dos outros numa cor mais suave. Itens em que você deu **Need** ficam num cartão laranja.",
        "**Rolagens com a mesma importância do chat do grupo:** minimizado, as rolagens novas ganham a própria badge de não lidas, logo depois da do grupo.",
      } },
    { v = "0.8.4",
      en = {
        "**Group chat in combat:** in combat inside an instance the game hides party / raid lines from addons. The phone now shows them live, display only (minimized: in the group lines; open: in a box at the bottom of the chat). They are not saved (a game rule) and go a minute after combat ends. If the game refuses even that, a small lock shows instead.",
        "**Minimized phone:** above the action bar's lion / gryphon art, and resizable there too: drag a side edge or the corner to change its width.",
        "**Professions bar:** on a narrow phone the levels (225/300) get a smaller font instead of being cut.",
        "The red \"messages hidden in combat\" banner is gone: a small lock in the status line instead (mouse over it for the explanation).",
      },
      pt = {
        "**Chat do grupo em combate:** em combate dentro de instância o jogo esconde as linhas da party / raide dos addons. Agora o telefone mostra elas ao vivo, só na tela (minimizado: nas linhas do grupo; aberto: numa caixa no fim da conversa). Não ficam salvas (regra do jogo) e somem um minuto depois do combate. Se o jogo recusar até isso, aparece um cadeado.",
        "**Telefone minimizado:** fica acima do leão / grifo da barra de ações, e dá para redimensionar: puxe uma borda lateral ou o canto para mudar a largura.",
        "Correção: na barra de profissões, os níveis (225/300) diminuem a fonte em vez de cortar num telefone estreito.",
        "Correção: o banner vermelho de \"mensagens ocultas em combate\" saiu; agora é um cadeado pequeno na barra de status (passe o mouse para a explicação).",
      } },
    { v = "0.8.3",
      en = {
        "**Translation packs:** a separate addon can add a new language; the language picker lists it.",
        "**Performance meter:** Options > Performance (or `/ph perf`) shows how much time the phone took this session: the worst call and how many took 16 ms or more.",
      },
      pt = {
        "**Pacotes de tradução:** um addon separado pode adicionar um idioma novo; o seletor de idioma mostra ele.",
        "**Medidor de desempenho:** Opções > Desempenho (ou `/ph perf`) mostra quanto tempo o telefone gastou nesta sessão: a pior chamada e quantas levaram 16 ms ou mais.",
      } },
    { v = "0.8.2",
      en = {
        "The banner in combat inside an instance now says it right: the game hides chat messages from addons there (a game rule); the ones sent meanwhile can't be shown, new ones show up again after combat.",
      },
      pt = {
        "Correção: o aviso em combate dentro de instância agora explica certo: o jogo esconde as mensagens do chat dos addons ali (regra do jogo); as enviadas nesse meio tempo não aparecem, as novas voltam depois do combate.",
      } },
    { v = "0.8.1",
      en = {
        "**\"AddOn tried to call the protected function\" in combat** (for example on a weapon skill up while fighting): the professions bar no longer gets locked by the game in combat.",
      },
      pt = {
        "Correção: **\"AddOn tentou chamar a função protegida\" em combate** (por exemplo ao subir skill de arma lutando): a barra de profissões não é mais travada pelo jogo em combate.",
      } },
    { v = "0.8.0",
      en = {
        "**Rolls in the group chat:** in a party or raid each item rolled on is also one line in the group chat (and under the minimized phone): who chose Need / Greed / Pass, the rolls and the winner, live. Only on your screen, nothing is sent.",
        "**Professions bar fits any width:** on a narrow phone the levels go under the icons, and the action bar's lion frame no longer covers them.",
        "**Theme switch** in the header: Alliance, Horde, Messenger (right click: back to your faction).",
        "**Windows fit your monitor** on smaller screens.",
        "**What's new** window redesigned.",
        "The theme switch, gear and -/+ moved to the status line: no icon over a profession anymore.",
      },
      pt = {
        "**Rolls no chat do grupo:** em grupo ou raide cada item rolado vira também uma linha no chat do grupo (e sob o celular minimizado): quem escolheu Need / Greed / Pass, os números e quem ganhou, ao vivo. Só na sua tela, nada é enviado.",
        "**Barra de profissões em qualquer largura:** num celular estreito o nível vai para baixo do ícone, e a moldura do leão da barra de ações não cobre mais.",
        "**Troca de tema** no cabeçalho: Aliança, Horda, Mensageiro (botão direito: volta à sua facção).",
        "**Janelas cabem no monitor** em telas menores.",
        "Janela de **novidades** redesenhada.",
        "Correção: troca de tema, engrenagem e -/+ foram para a linha de status: nenhum ícone em cima de profissão.",
      } },
    { v = "0.7.0",
      en = {
        "**Starts minimized**; the first restore opens your last chat.",
        "**Open phone on top** of the action bars and buffs (option).",
        "**Esc minimizes the phone** (option); other windows still close with the same Esc.",
        "**Group feed**: minimized in a party / raid, the group chat's last 3 messages show under the pills.",
        "The typing bar only shows inside a chat; the Chats + pills row stays when opened by the mouse.",
        "Fix: the game's typing box no longer shows over the minimized phone after login.",
        "**Fair play notice** in Options and About.",
      },
      pt = {
        "**Começa minimizado**; ao restaurar a primeira vez abre seu último chat.",
        "**Phone aberto por cima** das barras de ação e buffs (opção).",
        "**Esc minimiza o phone** (opção); outras janelas fecham com o mesmo Esc.",
        "**Feed do grupo**: minimizado em grupo / raide, as 3 últimas mensagens do chat do grupo aparecem sob as pílulas.",
        "A barra de digitação só aparece dentro de um chat; a linha Chats + pílulas fica quando aberto pelo mouse.",
        "Correção: a caixa de digitação do jogo não aparece mais sobre o phone minimizado após o login.",
        "**Aviso de fair play** nas Opções e no Sobre.",
      } },
    { v = "0.6.1",
      en = {
        "**Loot chat for your addons:** Milkshakson-Ninjas now posts your good loot (BoE, upgrades, rarity) in the Loot rolls chat.",
      },
      pt = {
        "**Chat de loot para seus addons:** o Milkshakson-Ninjas agora posta seu loot bom (BoE, upgrade, raridade) no chat de Loot.",
      } },
    { v = "0.6.0",
      en = {
        "**Money in the title bar**, after the clock, with the coin icons like the bags.",
        "Money in messages shows with the coin icons.",
        "Fix: a click on the minimized “Chats” row restores the phone.",
        "**What's new** popup after an update (this window), also from Options.",
      },
      pt = {
        "**Dinheiro na barra de título**, depois do horário, com os ícones de moedas como na bolsa.",
        "Dinheiro nas mensagens aparece com os ícones de moedas.",
        "Correção: clicar na linha “Chats” minimizada restaura o phone.",
        "Janela de **novidades** depois de atualizar (esta), também pelas Opções.",
      } },
    { v = "0.5.0",
      en = {
        "**Professions in the top bar** with their levels and colors; click opens the profession.",
        "**Trainers** you visit are remembered and listed in the profession tooltip.",
        "Round profession icons; options gear button.",
      },
      pt = {
        "**Profissões na barra de cima** com nível e cores; clique abre a profissão.",
        "**Treinadores** visitados ficam salvos e aparecem no tooltip da profissão.",
        "Ícones redondos das profissões; botão de engrenagem para as opções.",
      } },
}

local function Version()
    local get = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    return get and get(ADDON, "Version") or "?"
end

function ns:ShowWhatsNew(force)
    local UI = MilkshaksonUI
    if not (UI and UI.WhatsNew) then return end
    UI:WhatsNew({ title = "Phone", addon = ADDON, accent = ns.Theme and ns.Theme:Get().accent, version = Version(), notes = ns.NOTES,
        db = MilkshaksonPhoneDB, lang = ns.localeCode, force = force })
end

-- Options > About: the addon's description (About.lua, same text as the README / CurseForge page)
function ns:ShowAbout()
    local UI = MilkshaksonUI
    if not (UI and UI.About and ns.ABOUT) then return end
    UI:About({ title = "Phone", addon = ADDON, accent = ns.Theme and ns.Theme:Get().accent, version = Version(), about = ns.ABOUT, lang = ns.localeCode })
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", function()
    f:UnregisterAllEvents()
    ns:ShowWhatsNew(false)
end)
