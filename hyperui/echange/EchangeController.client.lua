--[[ EchangeController — l'échange joueur ↔ joueur (shell HyperUI EchangeGUI).

	Reprend la logique de l'ancien TradeUX.TradeClient. On lit l'état que TradeServer
	envoie par Sync et on transmet des clics : ce script ne décide de rien (voir
	TradeServer, seul juge).

	TROIS VUES dans la fenêtre, jamais deux à la fois :
	  ViewList    les joueurs du serveur (6 max), recherche + bouton ÉCHANGER
	  ViewSession l'échange : deux colonnes d'offres côte à côte
	  ViewPicker  notre stock (3 onglets) — il REMPLACE la session à l'écran,
	              il ne se pose plus par-dessus (deux niveaux de fond maximum)
	et deux éléments hors fenêtre : InvitePopup et Toast.

	On échange des créatures, des œufs et des essences (pas d'argent).

	La ScreenGui reste TOUJOURS activée : la pop-up d'invitation et le toast doivent
	se voir fenêtre fermée. C'est donc Window.Visible + Scrim.Visible qui s'allument
	et s'éteignent — et le Scrim suit la fenêtre, sinon un bouton plein écran
	invisible avalerait tous les clics du jeu.

	DA « Verdure & rivière » : tout bouton est un fond BLANC × UIGradient (Roblox
	multiplie le dégradé par le BackgroundColor3) — repeindre un bouton, c'est
	changer les arrêts du dégradé, jamais le fond. Et les textes colorés (rareté,
	mutation) s'ÉCLAIRCISSENT pour rester lisibles sur le panneau vert, là où
	l'ancienne DA papier les assombrissait.
]]

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local plr = Players.LocalPlayer

local Config = require(RS:WaitForChild("Trade"):WaitForChild("TradeConfig"))
local Mutations = require(RS:WaitForChild("Mutations"))
local Vignette = require(RS:WaitForChild("VignetteCreature"))
local Icones = require(RS:WaitForChild("Icones"))
-- « Gelé 8 min 12 » s'écrit ici comme dans le sac : même module, même format.
local Oeufs = require(RS:WaitForChild("OeufsConfig"))
-- Un montant s'écrit comme dans le HUD et les boutiques : mêmes paliers.
local Catalog = require(RS:WaitForChild("ShopCatalog"))
local remotes = RS.Trade:WaitForChild("TradeRemotes")
local InviteEvent = remotes:WaitForChild("Invite")
local RespondEvent = remotes:WaitForChild("Respond")
local UpdateEvent = remotes:WaitForChild("Update")
local SetReadyEvent = remotes:WaitForChild("SetReady")
local ConfirmEvent = remotes:WaitForChild("Confirm")
local CancelEvent = remotes:WaitForChild("Cancel")
local SyncEvent = remotes:WaitForChild("Sync")
local NoticeEvent = remotes:WaitForChild("Notice")

local Phase = Config.Phase

-- La palette = les tokens du thème, à la lettre. Cet écran est bâti avec
-- l'override ORANGE (hyperui/echange/theme-orange.json) : les quatre rôles du
-- panneau ci-dessous en recopient les valeurs — changer l'override sans les
-- suivre ici désaccorde les états repeints en Lua (FERMÉ, onglets éteints).
local BLANC = Color3.fromRGB(255, 255, 255)
local NOIR = Color3.fromRGB(0, 0, 0)              -- panelEdge
local DOUX = Color3.fromRGB(252, 236, 214)        -- labelSoft (override orange)
local MUET = Color3.fromRGB(234, 198, 158)        -- labelMuted (override orange)
local CREUX = Color3.fromRGB(112, 60, 22)         -- well (override orange)
local BORD_RANGEE = Color3.fromRGB(146, 78, 28)   -- surfaceEdge (override orange)
local OR_CLAIR = Color3.fromRGB(255, 216, 130)    -- goldBright
local OR_FONCE = Color3.fromRGB(212, 150, 54)     -- goldDeep
local OR = Color3.fromRGB(240, 190, 92)           -- gold
local SUR_OR = Color3.fromRGB(66, 38, 12)         -- goldInk
-- REGLE_SELECTEUR : l'onglet actif se peint dans la teinte de l'écran (orange
-- brûlé), plus jamais en or — l'or reste aux CTA et aux états « à réclamer ».
local SELECTEUR_CLAIR = Color3.fromRGB(255, 196, 92) -- selectorBright (override orange)
local SELECTEUR_FONCE = Color3.fromRGB(222, 116, 30) -- selectorDeep (override orange)
local VERT = Color3.fromRGB(52, 190, 130)         -- income
local VERT_FONCE = Color3.fromRGB(30, 150, 100)   -- incomeDeep
local ROUGE = Color3.fromRGB(236, 112, 102)       -- danger
local ROUGE_FONCE = Color3.fromRGB(200, 60, 56)   -- dangerDeep
local AZUR = Color3.fromRGB(86, 170, 242)         -- azure
local AZUR_FONCE = Color3.fromRGB(36, 108, 190)   -- azureDeep
local TEAL = Color3.fromRGB(72, 199, 196)         -- teal

local RARETE = {
	["Commun"] = Color3.fromRGB(128, 141, 160),
	["Peu Commun"] = Color3.fromRGB(52, 190, 130),
	["Rare"] = Color3.fromRGB(64, 150, 236),
	["Épique"] = Color3.fromRGB(168, 96, 226),
	["Légendaire"] = Color3.fromRGB(240, 178, 54),
	["Mythique"] = Color3.fromRGB(232, 84, 132),
	["Secret"] = Color3.fromRGB(90, 98, 116),
	["Divin"] = Color3.fromRGB(40, 194, 186),
}

-- Une couleur de rareté ou de mutation posée en TEXTE sur le panneau vert doit
-- être CLAIRE — l'inverse exact du papier de l'ancienne DA, où on l'assombrissait.
-- On remonte la luminance jusqu'au lisible sans toucher à la teinte : c'est la
-- teinte qui nomme (l'Épique reste violet, juste un violet qui se lit sur vert).
local LUM_MIN = 0.78
local function clairSur(couleur)
	local l = couleur.R * 0.299 + couleur.G * 0.587 + couleur.B * 0.114
	if l >= LUM_MIN then return couleur end
	local t = (LUM_MIN - l) / (1 - l)
	return couleur:Lerp(BLANC, t)
end

local function argent(n)
	return (Catalog.formater(n):gsub(" ", ""):gsub("k$", "K"))
end

-- REGLE_DEGRADE : le fond reste BLANC, c'est le UIGradient qui porte la couleur
-- (Roblox multiplie les deux). L'ancienne version écrivait la couleur dans le
-- BackgroundColor3 ET dans le dégradé : sur la nouvelle DA ça sortirait au carré.
local function peindre(objet, haut, bas, couleurTexte)
	objet.BackgroundTransparency = 0
	objet.BackgroundColor3 = BLANC
	local g = objet:FindFirstChildOfClass("UIGradient")
	if g then g.Color = ColorSequence.new(haut, bas or haut) end
	if couleurTexte then objet.TextColor3 = couleurTexte end
end

-- ===================== le shell =====================
local gui = script.Parent
gui.Enabled = true
local root = gui:WaitForChild("Root")
local window = root:WaitForChild("Window")
window.Active = true
window.Visible = false
local scrim = root:WaitForChild("Scrim")
scrim.Visible = false
-- Titre et croix sont des enfants directs de Window (ils DÉBORDENT du panneau,
-- recettes titreDebordant / croixNue) : plus de Header.
local titre = window:WaitForChild("Titre")
local closeBtn = window:WaitForChild("Close")

local viewList = window:WaitForChild("ViewList")
local listEmpty = viewList:WaitForChild("Empty")
local listScroll = viewList:WaitForChild("Players")
local playerTmpl = listScroll:WaitForChild("PlayerTemplate")
local searchBox = viewList:WaitForChild("SearchBloc"):WaitForChild("SearchBox")

local viewSession = window:WaitForChild("ViewSession")
local colYou = viewSession:WaitForChild("ColYou")
local colThem = viewSession:WaitForChild("ColThem")
local youHead = colYou:WaitForChild("Head")
local themHead = colThem:WaitForChild("Head")
local youScroll = colYou:WaitForChild("Offer")
local themScroll = colThem:WaitForChild("Offer")
local offerTmpl = youScroll:WaitForChild("OfferCardTemplate")
local statusLbl = viewSession:WaitForChild("Status")
local addBtn = viewSession:WaitForChild("AddBtn")
local readyBtn = viewSession:WaitForChild("ReadyBtn")
local confirmBtn = viewSession:WaitForChild("ConfirmBtn")

local viewPicker = window:WaitForChild("ViewPicker")
local pickTabs = viewPicker:WaitForChild("Tabs")
local backBtn = viewPicker:WaitForChild("BackBtn")
local pickEmpty = viewPicker:WaitForChild("Empty")
local pickScroll = viewPicker:WaitForChild("Stock")
local stockTmpl = pickScroll:WaitForChild("StockCardTemplate")

local invite = root:WaitForChild("InvitePopup")
local invAv = invite:WaitForChild("Avatar")
local invWho = invite:WaitForChild("Who")
local invTimer = invite:WaitForChild("Timer")
local invAccept = invite:WaitForChild("AcceptBtn")
local invDecline = invite:WaitForChild("DeclineBtn")

local toast = root:WaitForChild("Toast")
local toastMsg = toast:WaitForChild("Text")

local toggle = gui:FindFirstChild("Toggle") or Instance.new("BindableEvent")
toggle.Name = "Toggle" ; toggle.Parent = gui

-- ===================== état =====================
local state = nil       -- dernier payload de session (ou nil)
local mode = "list"     -- "list" | "session"
local pickTab = "creature"
local recherche = ""    -- filtre de la liste des joueurs (minuscules)

local renderList, renderSession, renderPicker, refreshPlayers

local function ouvert() return window.Visible end
local function openWindow() window.Visible = true ; scrim.Visible = true end
local function closeWindow() window.Visible = false ; scrim.Visible = false ; viewPicker.Visible = false end

local function showList()
	mode = "list"
	viewList.Visible = true
	viewSession.Visible = false
	viewPicker.Visible = false
	titre.Text = "ÉCHANGER"
	refreshPlayers()
end

local function showSession()
	mode = "session"
	viewList.Visible = false
	viewSession.Visible = true
	viewPicker.Visible = false
	titre.Text = "ÉCHANGE EN COURS"
	renderSession()
end

-- ===================== vue 1 : la liste des joueurs =====================
local function ligneJoueur(other, ordre)
	local row = playerTmpl:Clone()
	row.Name = "Player_" .. other.UserId
	row.Visible = true
	row.LayoutOrder = ordre
	row:WaitForChild("Nom").Text = other.DisplayName
	local av = row:WaitForChild("Avatar")
	task.spawn(function()
		local ok, img = pcall(function()
			return Players:GetUserThumbnailAsync(other.UserId,
				Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
		if ok and av.Parent then av.Image = img end
	end)
	local inv = row:WaitForChild("InviteBtn")

	-- Un joueur peut fermer ses demandes d'échange dans les paramètres : on grise
	-- plutôt que de laisser cliquer pour rien (le serveur refuserait de toute
	-- façon). Le réglage vit en attribut du dossier Reglages du Player, donc
	-- Roblox le réplique à tous les clients sans aucun remote.
	local function accepteLesDemandes()
		local r = other:FindFirstChild("Reglages")
		return (r == nil) or r:GetAttribute(Config.CleReglageEchanges) ~= false
	end
	local libre = accepteLesDemandes()
	if not libre then inv.Text = "FERMÉ" end
	if state or not libre then
		peindre(inv, CREUX, CREUX, MUET)
		inv.AutoButtonColor = false
		local trait = inv:FindFirstChildOfClass("UIStroke")
		if trait then trait.Color = BORD_RANGEE end
	end
	-- La ligne est reclonée depuis le gabarit à chaque refresh : pour retrouver le
	-- bouton or quand l'autre rouvre sa porte, on redessine la liste.
	local reglages = other:FindFirstChild("Reglages")
	if reglages then
		local co = reglages:GetAttributeChangedSignal(Config.CleReglageEchanges):Connect(function()
			if mode == "list" and ouvert() then refreshPlayers() end
		end)
		row.Destroying:Connect(function() co:Disconnect() end)
	end

	inv.MouseButton1Click:Connect(function()
		if state or not accepteLesDemandes() then return end
		InviteEvent:FireServer(other.UserId)
	end)
	row.Parent = listScroll
end

-- 6 joueurs max par serveur : les 5 autres tiennent tous à l'écran d'un coup.
-- La recherche n'est là qu'au cas où — elle filtre par DisplayName ET par @nom.
local function correspond(other)
	if recherche == "" then return true end
	return other.DisplayName:lower():find(recherche, 1, true) ~= nil
		or other.Name:lower():find(recherche, 1, true) ~= nil
end

refreshPlayers = function()
	for _, c in ipairs(listScroll:GetChildren()) do
		if c ~= playerTmpl and c:IsA("GuiObject") then c:Destroy() end
	end
	local total, n = 0, 0
	for _, other in ipairs(Players:GetPlayers()) do
		if other ~= plr then
			total += 1
			if correspond(other) then n += 1 ; ligneJoueur(other, n) end
		end
	end
	if total == 0 then
		listEmpty.Text = "Personne d'autre sur le serveur.\nReviens quand un ami est là !"
	elseif n == 0 then
		listEmpty.Text = "Aucun joueur ne correspond à « " .. searchBox.Text .. " »."
	end
	listEmpty.Visible = n == 0
	listScroll.Visible = n > 0
end
searchBox:GetPropertyChangedSignal("Text"):Connect(function()
	recherche = searchBox.Text:lower()
	if mode == "list" and ouvert() then refreshPlayers() end
end)
Players.PlayerAdded:Connect(function()
	if mode == "list" and ouvert() then refreshPlayers() end
end)
Players.PlayerRemoving:Connect(function()
	task.defer(function() if mode == "list" and ouvert() then refreshPlayers() end end)
end)

-- ===================== cartes d'objet =====================
-- CE QUE PORTE UNE CARTE, partout dans l'échange :
--   le liséré (et une pointe de teinte du fond)  la RARETÉ, comme au sac
--   la pastille du coin          le niveau (monstre), le ×N d'incubation (œuf),
--                                la quantité (essence)
--   `Nom`                        l'identité
--   `Sub`                        la MUTATION, dans sa teinte, avec le chiffre
--                                que CET objet touche (l'Or vaut ×2 sur Commun)
--   `Tag`                        l'ÉTAT : le gel d'un œuf, la valeur d'un monstre
--
-- Le liséré ne prend pas la couleur de la mutation : elle mangerait la rareté,
-- qui est la première chose qu'on regarde en échange. La mutation vit sur sa
-- ligne colorée (`Sub`). `Bubble` est le cadre de la vignette 3D, PLEINE CARTE
-- et sans décor : le modèle se pose sur le dégradé de la carte, comme au sac.
local chrono = {}  -- les gels à décompter : { lbl = TextLabel, fin = os.clock }

local function carte(gabarit, parent, o)
	local c = gabarit:Clone()
	c.Visible = true
	c.AutoButtonColor = o.onClick ~= nil
	local trait = c:FindFirstChildOfClass("UIStroke")
	if trait then trait.Color = o.edge or NOIR end
	-- Le fond de la carte est blanc × dégradé vert : on teinte LE BLANC vers la
	-- rareté, le dégradé fait le reste — la carte prend une pointe de sa couleur.
	if o.edge then c.BackgroundColor3 = BLANC:Lerp(o.edge, 0.18) end
	local bubble = c:FindFirstChild("Bubble")
	if bubble then
		-- Le visuel du sac et du dex, sur les deux plateaux : on signe un échange
		-- sur ce qu'on VOIT. Le repli, quand les modèles ne sont pas encore
		-- répliqués, est l'icône du pack passée par l'appelant (`repli`).
		local pose = if o.creature then Vignette.creature(bubble, o.creature)
			elseif o.oeuf then Vignette.oeuf(bubble, o.oeuf)
			elseif o.essence then Vignette.essence(bubble, o.essence)
			else nil
		if not pose then
			local cadre = bubble:FindFirstChild("Emoji") or bubble
			Icones.poser(cadre, o.repli or Icones.MONSTRE, { ImageColor3 = o.repliTeinte or Color3.new(1, 1, 1) })
		end
	end
	c:WaitForChild("Nom").Text = o.title or ""
	local sub = c:WaitForChild("Sub")
	sub.Text = o.sub or ""
	sub.TextColor3 = o.subColor or MUET
	local tag = c:WaitForChild("Tag")
	tag.Text = o.tag or ""
	tag.TextColor3 = o.tagColor or MUET
	local count = c:FindFirstChild("Count")
	if count then
		count.Visible = o.count ~= nil
		local t = count:FindFirstChild("Text")
		if t and o.count then t.Text = o.count end
	end
	-- Un gel se périme pendant qu'on lit la carte : on l'inscrit au chrono, qui le
	-- décompte à l'écran. Le délai part de MAINTENANT et non d'une heure absolue :
	-- le serveur envoie des secondes restantes, l'horloge de la machine du joueur
	-- n'entre nulle part dans le calcul.
	if o.gel and o.gel > 0 then
		table.insert(chrono, { lbl = tag, fin = os.clock() + o.gel })
	end
	if o.onClick then c.MouseButton1Click:Connect(o.onClick) end
	c.Parent = parent
	return c
end

-- La mutation telle qu'elle s'écrit partout : son nom et le chiffre que CET
-- objet touche. `Mutations.mult(nom, rarete)` et non le nominal de la table —
-- l'échange annonçait « Or ×1.5 » sur un Commun qui en rapporte ×2 (§3.5).
local function texteMut(mut, rarete)
	if not mut then return nil end
	return mut.nom .. " ×" .. Mutations.mult(mut.nom, rarete)
end

local function carteCreature(gabarit, parent, e, onClick)
	-- La rareté d'abord, la couleur propre de la créature en repli : c'est l'ordre
	-- du sac, et deux cartes côte à côte doivent être comparables.
	local coul = RARETE[e.rarete] or e.couleur or MUET
	local mut = Mutations.pour(e.mutation)
	return carte(gabarit, parent, {
		repli = Icones.MONSTRE, creature = e.nom, edge = coul,
		title = e.label,
		sub = texteMut(mut, e.rarete) or (e.rarete or "?"),
		subColor = clairSur(mut and mut.couleur or coul),
		count = "Nv" .. (e.niveau or 1),
		tag = argent(e.valeur or 0) .. " $", tagColor = clairSur(VERT),
		onClick = onClick,
	})
end

-- L'ŒUF, ET SON GEL. Un œuf qui se remet d'une rupture (§3.3) ne peut ni éclore
-- ni retourner à l'incubateur pendant 10 min (Commun) à 1 h (Divin) : c'est la
-- seule information de l'échange qui se paie en heures d'attente. Elle passe
-- donc devant tout le reste, en rouge.
--
-- « Libre » quand il n'y en a pas : sans lui, une carte muette ne dit pas si
-- l'œuf va bien ou si l'information manque — or c'est exactement ce qu'on vient
-- vérifier avant de signer. Un œuf figé est toujours au ×1, la pastille
-- d'incubation et le gel ne se disputent donc jamais la place.
local function carteOeuf(gabarit, parent, e, onClick)
	local coul = RARETE[e.rarete] or MUET
	local mut = Mutations.pour(e.mutation)
	local gel = e.gel or 0
	return carte(gabarit, parent, {
		repli = Icones.OEUF, oeuf = e.rarete, edge = coul,
		title = "Œuf " .. (e.rarete or "?"),
		sub = texteMut(mut, e.rarete) or "Sans mutation",
		subColor = mut and clairSur(mut.couleur) or MUET,
		count = (e.mult or 1) > 1 and ("×" .. e.mult) or nil,
		tag = gel > 0 and ("Gelé " .. Oeufs.gelTexte(gel)) or "Libre",
		tagColor = gel > 0 and clairSur(ROUGE) or clairSur(VERT),
		gel = gel,
		onClick = onClick,
	})
end

-- Une essence n'est encore posée sur RIEN : son multiplicateur est le nominal,
-- et ses exceptions par rareté (l'Or vaut ×2 sur Commun) doivent se lire aussi,
-- sinon on échange une essence pour un chiffre qu'on ne touchera pas.
-- Le nominal en `Sub`, l'exception en `Tag` : sur une seule ligne c'était trop
-- long pour 96 px, la carte le tronquait.
local function exceptionsTexte(mut)
	local exc = Mutations.exceptions(mut)
	if not exc then return nil end
	local bouts = {}
	for rarete, valeur in pairs(exc) do
		table.insert(bouts, ("×%s sur %s"):format(valeur, rarete))
	end
	table.sort(bouts)
	return table.concat(bouts, " · ")
end

local function carteEssence(gabarit, parent, e, onClick)
	local m = Mutations.pour(e.mut)
	local coul = m and m.couleur or MUET
	return carte(gabarit, parent, {
		repli = Icones.ESSENCE, repliTeinte = coul, essence = e.mut, edge = coul,
		title = "Essence " .. e.mut,
		sub = m and ("mutation ×" .. m.mult) or nil,
		subColor = clairSur(coul),
		count = e.count and ("×" .. e.count) or nil,
		tag = exceptionsTexte(e.mut), tagColor = MUET,
		onClick = onClick,
	})
end

-- ===================== vue 2 : la session =====================
local function grise(btn, actif, haut, bas, libelle, couleurTexte)
	btn.Text = libelle
	btn.AutoButtonColor = actif
	btn.Active = actif
	if actif then peindre(btn, haut, bas, couleurTexte or BLANC)
	else peindre(btn, CREUX, CREUX, MUET) end
end

local function remplirColonne(scroll, offer, mine)
	for _, c in ipairs(scroll:GetChildren()) do
		if c ~= offerTmpl and c:IsA("GuiObject") then c:Destroy() end
	end
	local ordre = 0
	for _, e in ipairs(offer.creatures) do
		ordre += 1
		local click = mine and function() UpdateEvent:FireServer("remove", "creature", e.uid) end or nil
		carteCreature(offerTmpl, scroll, e, click).LayoutOrder = ordre
	end
	for _, e in ipairs(offer.eggs) do
		ordre += 1
		local click = mine and function() UpdateEvent:FireServer("remove", "egg", e.uid) end or nil
		carteOeuf(offerTmpl, scroll, e, click).LayoutOrder = ordre
	end
	for _, e in ipairs(offer.essences) do
		ordre += 1
		local click = mine and function() UpdateEvent:FireServer("remove", "essence", e.mut) end or nil
		carteEssence(offerTmpl, scroll, e, click).LayoutOrder = ordre
	end
end

-- Le liséré du puits d'offre dit l'état du côté : or = confirmé, vert = prêt,
-- noir = en cours d'édition (le contour noir est le neutre de cette DA).
local function edgeEtat(scroll, side)
	local edge = scroll:FindFirstChildOfClass("UIStroke")
	if not edge then return end
	if side.confirmed then edge.Color = OR
	elseif side.ready then edge.Color = VERT
	else edge.Color = NOIR end
	edge.Transparency = 0
end

local function statutTexte(s)
	local them = s.them.name or "l'autre"
	if s.phase == Phase.Done then return "Échange réussi !" end
	if s.phase == Phase.Confirming then
		if s.you.confirmed then return "En attente de " .. them .. "…" end
		return "Revérifie l'offre, puis CONFIRME."
	end
	if s.phase == Phase.Locked then return "Offre gelée : relis ce que tu signes." end
	if s.you.ready then return "En attente de " .. them .. "…" end
	if s.them.ready then return them .. " est prêt. À toi." end
	return "Compose ton offre, puis clique PRÊT."
end

renderSession = function()
	local s = state
	if not s or mode ~= "session" then return end
	youHead.Text = "TON OFFRE"
	themHead.Text = string.upper(s.them.name or "?")
	remplirColonne(youScroll, s.you.offer, true)
	remplirColonne(themScroll, s.them.offer, false)
	edgeEtat(youScroll, s.you)
	edgeEtat(themScroll, s.them)

	local live = s.phase ~= Phase.Done
	grise(addBtn, live, AZUR, AZUR_FONCE, "+  AJOUTER UN OBJET")
	if s.you.ready then
		grise(readyBtn, live, ROUGE, ROUGE_FONCE, "ANNULER")
	else
		grise(readyBtn, live, OR_CLAIR, OR_FONCE, "PRÊT", SUR_OR)
	end
	local canConfirm = s.phase == Phase.Confirming and not s.you.confirmed
	grise(confirmBtn, canConfirm, VERT, VERT_FONCE, s.you.confirmed and "CONFIRMÉ" or "CONFIRMER")
	statusLbl.Text = statutTexte(s)
	statusLbl.TextColor3 = (s.phase == Phase.Done) and clairSur(VERT) or DOUX
end

-- décompte du gel de l'OFFRE : lockUntil est un instant de l'horloge serveur
-- partagée (rien à voir avec le gel des œufs, juste en dessous).
RunService.Heartbeat:Connect(function()
	if not state or state.phase ~= Phase.Locked then return end
	local left = math.max(0, (state.lockUntil or 0) - workspace:GetServerTimeNow())
	confirmBtn.Text = ("CONFIRMER (%d)"):format(math.ceil(left))
end)

-- décompte du gel des ŒUFS (§3.3). Une seule boucle pour toutes les cartes —
-- les deux colonnes et le picker — plutôt qu'un Heartbeat par carte : un gel se
-- lit à la seconde, pas à la frame. Une carte détruite (redessin, session
-- fermée) sort de la liste d'elle-même, et un œuf qui dégèle sous les yeux du
-- joueur passe à « Libre » sans attendre le Sync suivant.
task.spawn(function()
	while true do
		task.wait(0.25)
		for i = #chrono, 1, -1 do
			local e = chrono[i]
			if not e.lbl.Parent then
				table.remove(chrono, i)
			else
				local restant = e.fin - os.clock()
				if restant <= 0 then
					e.lbl.Text = "Libre"
					e.lbl.TextColor3 = clairSur(VERT)
					table.remove(chrono, i)
				else
					e.lbl.Text = "Gelé " .. Oeufs.gelTexte(restant)
				end
			end
		end
	end
end)

-- ===================== vue 3 : le picker (notre stock) =====================
-- Il REMPLACE la session à l'écran : ses cartes se posent directement sur le
-- panneau, la session revient au RETOUR. L'icône du pack borde chaque onglet
-- (Icones.prefixe, texte laissé centré) et le libellé porte le mot et son compte.
local ONGLETS = {
	{ cle = "creature", btn = "TabCreatures", label = "Monstres", icone = Icones.MONSTRE },
	{ cle = "egg", btn = "TabEggs", label = "Œufs", icone = Icones.OEUF },
	{ cle = "essence", btn = "TabEssences", label = "Essences", icone = Icones.ESSENCE },
}
local ongletBtns = {}
for _, o in ipairs(ONGLETS) do
	local b = pickTabs:FindFirstChild(o.btn)
	if b then
		ongletBtns[o.cle] = b
		Icones.prefixe(b, o.icone, 18, true)
		b.MouseButton1Click:Connect(function() pickTab = o.cle ; renderPicker() end)
	end
end
-- La flèche du pack devant RETOUR : sans elle, le bouton se lisait comme un
-- quatrième onglet éteint.
Icones.prefixe(backBtn, Icones.RETOUR, 18, true)

local function openPicker()
	viewSession.Visible = false
	viewPicker.Visible = true
	titre.Text = "TON SAC"
	renderPicker()
end
local function closePicker()
	viewPicker.Visible = false
	if mode == "session" and state then
		viewSession.Visible = true
		titre.Text = "ÉCHANGE EN COURS"
	end
end

renderPicker = function()
	if not (state and viewPicker.Visible) then return end
	for _, c in ipairs(pickScroll:GetChildren()) do
		if c ~= stockTmpl and c:IsA("GuiObject") then c:Destroy() end
	end
	local stock = state.you.stock or { creatures = {}, eggs = {}, essences = {} }
	for _, o in ipairs(ONGLETS) do
		local b = ongletBtns[o.cle]
		if b then
			if o.cle == pickTab then peindre(b, SELECTEUR_CLAIR, SELECTEUR_FONCE, BLANC)
			else peindre(b, CREUX, CREUX, MUET) end
		end
	end
	local n = 0
	if pickTab == "creature" then
		for _, e in ipairs(stock.creatures) do
			n += 1
			carteCreature(stockTmpl, pickScroll, e, function()
				UpdateEvent:FireServer("add", "creature", e.uid)
			end).LayoutOrder = n
		end
		if n == 0 then pickEmpty.Text = "Aucun monstre libre à échanger." end
	elseif pickTab == "egg" then
		for _, e in ipairs(stock.eggs) do
			n += 1
			carteOeuf(stockTmpl, pickScroll, e, function()
				UpdateEvent:FireServer("add", "egg", e.uid)
			end).LayoutOrder = n
		end
		if n == 0 then pickEmpty.Text = "Aucun œuf dans le sac." end
	else
		for _, e in ipairs(stock.essences) do
			n += 1
			carteEssence(stockTmpl, pickScroll, e, function()
				UpdateEvent:FireServer("add", "essence", e.mut)
			end).LayoutOrder = n
		end
		if n == 0 then pickEmpty.Text = "Aucune essence disponible." end
	end
	pickEmpty.Visible = n == 0
	pickScroll.Visible = n > 0
	-- compteurs d'onglet
	if ongletBtns.creature then ongletBtns.creature.Text = ("Monstres (%d)"):format(#stock.creatures) end
	if ongletBtns.egg then ongletBtns.egg.Text = ("Œufs (%d)"):format(#stock.eggs) end
	if ongletBtns.essence then ongletBtns.essence.Text = ("Essences (%d)"):format(#stock.essences) end
end

addBtn.MouseButton1Click:Connect(function()
	if not addBtn.Active then return end
	openPicker()
end)
backBtn.MouseButton1Click:Connect(closePicker)
readyBtn.MouseButton1Click:Connect(function()
	if not (state and readyBtn.Active) then return end
	SetReadyEvent:FireServer(not state.you.ready)
end)
confirmBtn.MouseButton1Click:Connect(function()
	if not confirmBtn.Active then return end
	ConfirmEvent:FireServer()
end)

-- ===================== l'invitation reçue =====================
local pendingInvite = nil
local inviteDeadline = 0
local function hideInvite() pendingInvite = nil ; invite.Visible = false end

InviteEvent.OnClientEvent:Connect(function(payload)
	-- payload non-table = le serveur retire l'invitation (l'émetteur est parti, ou
	-- on vient de fermer ses demandes d'échange) : on range la pop-up.
	if type(payload) ~= "table" then hideInvite() ; return end
	pendingInvite = payload
	inviteDeadline = os.clock() + (payload.timeout or Config.InviteTimeout)
	invWho.Text = payload.name or "?"
	invTimer.Text = ""
	invAv.Image = ""
	invite.Visible = true
	task.spawn(function()
		local ok, img = pcall(function()
			return Players:GetUserThumbnailAsync(payload.fromUserId,
				Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
		if ok and pendingInvite == payload then invAv.Image = img end
	end)
end)
invAccept.MouseButton1Click:Connect(function()
	if not pendingInvite then return end
	RespondEvent:FireServer(pendingInvite.fromUserId, true) ; hideInvite()
end)
invDecline.MouseButton1Click:Connect(function()
	if not pendingInvite then return end
	RespondEvent:FireServer(pendingInvite.fromUserId, false) ; hideInvite()
end)
task.spawn(function()
	while true do
		task.wait(0.25)
		if pendingInvite then
			local left = inviteDeadline - os.clock()
			if left <= 0 then hideInvite()
			else invTimer.Text = ("%ds"):format(math.ceil(left)) end
		end
	end
end)

-- ===================== toast (messages du serveur) =====================
local toastTok = 0
NoticeEvent.OnClientEvent:Connect(function(msg, kind)
	toastTok += 1
	local mine = toastTok
	local trait = toast:FindFirstChildOfClass("UIStroke")
	if trait then trait.Color = (kind == "warn") and ROUGE or TEAL end
	toastMsg.Text = msg
	toast.Visible = true
	task.delay(3.5, function() if toastTok == mine then toast.Visible = false end end)
end)

-- ===================== l'état vient du serveur =====================
SyncEvent.OnClientEvent:Connect(function(payload)
	if type(payload) ~= "table" then
		-- session terminée / annulée : on range
		state = nil
		viewPicker.Visible = false
		if ouvert() then showList() else mode = "list" end
		return
	end
	local opening = state == nil
	state = payload
	if opening then
		hideInvite()
		showSession()
		openWindow()
	else
		-- les deux : la session se re-rend même cachée derrière le picker,
		-- sinon elle reviendrait périmée au RETOUR.
		if mode == "session" then renderSession() end
		if viewPicker.Visible then renderPicker() end
	end
end)

-- ===================== ouverture / fermeture =====================
toggle.Event:Connect(function()
	if ouvert() then closeWindow() ; return end
	if state then showSession() else showList() end
	openWindow()
end)

closeBtn.MouseButton1Click:Connect(function()
	if mode == "session" and state then CancelEvent:FireServer() end
	closeWindow()
end)
-- clic hors fenêtre = fermeture (sans annuler la session côté serveur). Le scrim
-- reçoit aussi les clics qui TRAVERSENT la fenêtre (Active n'arrête pas les
-- événements de bouton) : ne fermer que si le clic est réellement hors d'elle.
scrim.MouseButton1Click:Connect(function()
	local m = game:GetService("UserInputService"):GetMouseLocation() - game:GetService("GuiService"):GetGuiInset()
	local a, s = window.AbsolutePosition, window.AbsoluteSize
	if m.X < a.X or m.X > a.X + s.X or m.Y < a.Y or m.Y > a.Y + s.Y then closeWindow() end
end)

-- Échap : fermer le picker, sinon annuler la session, sinon refuser l'invite.
UserInputService.InputBegan:Connect(function(input, processed)
	if processed or input.KeyCode ~= Enum.KeyCode.Escape then return end
	if viewPicker.Visible then closePicker()
	elseif state then CancelEvent:FireServer()
	elseif pendingInvite then
		RespondEvent:FireServer(pendingInvite.fromUserId, false) ; hideInvite()
	elseif ouvert() then closeWindow() end
end)

showList()
closeWindow()
