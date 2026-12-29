# 📱 Milkshakson - Phone

> **Your chat as a phone messenger for WoW: Forever** — one conversation per player, group, guild and channel, in bubbles, with unread counts, professions and your gold always in view.

![WoW: Forever](https://img.shields.io/badge/WoW-Forever%201.60.1-orange) ![License: MIT](https://img.shields.io/badge/license-MIT-blue) ![Languages](https://img.shields.io/badge/lang-English%20%7C%20Portugu%C3%AAs-green)

## 💬 Chats
- **Two panes:** your chats on the left, the open chat on the right; a drawer folds the list into round icons.
- **Bubbles** with class-colored names, time and day separators; links stay clickable; search and copy.
- Party / raid and guild on top, then **General, Trade, LocalDefense** (joined by itself, never in combat).
- **Replaces the game's chat** (option): Enter types to the open chat.
- **"/" suggests commands** (chats, channels, game and addon commands, emotes); `/g` goes to the guild chat, `/2` to that channel.
- **In a raid / party** (one option each) the phone stays minimized and the game's own chat is on screen.

## ⭐ Special chats
- **Loot rolls** (who chose Need / Greed / Pass and who won), **Professions** (skill ups), **Combat**, **Console** (output of `/run`, `print`, addon messages and the Auction House: sold, won, outbid) and a quiet **System** chat.

## 👀 Always in view
- **Your gold** in the title bar with the coin icons, like the bags.
- **Professions** with their level and colors (maxed, learn the next rank, too low) and the trainers you visited; click opens the profession.
- Starts **minimized**; the typing bar only shows inside a chat. In a party / raid the minimized phone keeps the group chat's last messages on screen, in and out of combat. Open, it shows over the action bars and buffs (option).
- Unread pills when minimized, pin, mute, archive; **Alliance / Horde** themes; **What's new** after each update.

## 🤝 Fair play
This addon follows the game's rules: it only shows what the game already tells you, and every action needs your own click. No automation, no unfair advantage: play fair and respect the other players.

## ⌨️ Commands
| Command | |
| --- | --- |
| `/ph` (`/mph`, `/phone`) | minimize / restore |
| `/ph config` | options |
| `/ph chat on|off` | replace the game's chat |
| `/ph help` | all commands |

Every command is also a button in the addon's window or options page (Options > AddOns > Milkshakson).

## 🔌 Optional integrations
None needed. Everything works with the game alone.

## 📦 Install
CurseForge app, or download the zip from [Releases](../../releases) and extract it into `World of Warcraft\_forever_\Interface\AddOns`.

---

## 🇧🇷 Português (Brasil)

**Seu chat como um mensageiro de celular no WoW: Forever** — uma conversa por jogador, grupo, guilda e canal, em balões, com não lidas, profissões e seu ouro sempre à vista.

### 💬 Conversas
- **Duas colunas:** conversas à esquerda, a conversa aberta à direita; uma gaveta recolhe a lista em ícones redondos.
- **Balões** com nomes na cor da classe, hora e separadores de dia; links clicáveis; busca e copiar.
- Grupo / raide e guilda no topo, depois **Geral, Comércio, DefesaLocal** (entra sozinho, nunca em combate).
- **Substitui o chat do jogo** (opção): Enter escreve na conversa aberta.
- **"/" sugere comandos** (conversas, canais, comandos do jogo e de addons, emotes); `/g` vai para a guilda, `/2` para aquele canal.
- **Em raide / grupo** (uma opção para cada) o celular fica minimizado e o chat padrão do jogo aparece.

### ⭐ Conversas especiais
- **Rolagens de loot** (quem deu Need / Greed / Passar e quem ganhou), **Profissões** (skill subindo), **Combate**, **Console** (saída de `/run`, `print`, mensagens de addons e da Casa de Leilões: vendido, ganho, superado) e um chat de **Sistema** quieto.

### 👀 Sempre à vista
- **Seu ouro** na barra de título com os ícones de moedas, como na bolsa.
- **Profissões** com nível e cores (no máximo, aprender o próximo nível, muito baixo) e os treinadores visitados; clique abre a profissão.
- Começa **minimizado**; a barra de digitação só aparece dentro de uma conversa. Em grupo / raide o celular minimizado mantém as últimas mensagens do grupo na tela, dentro e fora de combate. Aberto, fica por cima das barras de ação e buffs (opção).
- Contadores de não lidas minimizado, fixar, silenciar, arquivar; temas **Aliança / Horda**; **Novidades** a cada atualização.

### 🤝 Jogo limpo
Este addon segue as regras do jogo: só mostra o que o próprio jogo já informa, e toda ação precisa do seu clique. Sem automação, sem vantagem injusta: jogue limpo e respeite os outros jogadores.

**Comandos:** `/ph` (`/mph`, `/phone`) minimizar / restaurar · `/ph config` opções · `/ph chat on|off` substituir o chat do jogo · `/ph help` todos os comandos

---

**More Milkshakson addons for WoW: Forever / Mais addons Milkshakson:** Ready Quests, Run Away Little Girl, Ninjas, Rivals, Trader.

MIT License · by JJC

## 🌐 Translation packs

English and Portuguese come with the addon (Options > Language; Auto follows your game client). Another language can come from a separate addon, without changing this one: it fills

```lua
MilkshaksonLocalePacks = MilkshaksonLocalePacks or {}
MilkshaksonLocalePacks["Milkshakson-Phone"] = MilkshaksonLocalePacks["Milkshakson-Phone"] or {}
MilkshaksonLocalePacks["Milkshakson-Phone"].deDE = { _name = "Deutsch", --[[ keys of Locales/enUS.lua ]] }
```

Missing keys stay in English. Named `Milkshakson-Translations`, it loads before the addon. Names of the game's things (zones, dungeons, items) always come from the game, in your client's language.
