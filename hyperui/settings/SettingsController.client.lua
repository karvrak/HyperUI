--[[ SettingsController — PARAMÈTRES (shell HyperUI SettingsGUI, DA « Verdure & rivière »).

	Trois réglages :
	  MUSIQUE  — curseur + bouton mute (SoundGroup MusicGroup)
	  EFFETS   — curseur + bouton mute (SoundGroup SfxGroup)
	  ÉCHANGE — bouton barrable (clé `EchangesOuverts`) : pictogramme du pack barré quand c'est coupé

	Persistance : le SERVEUR est propriétaire de la valeur (ServerScriptService.Reglages,
	attributs de `plr.Reglages`, proposés par ReglagesRemotes.Definir). Le client ne fait
	que PROPOSER : une clé absente de `Reglages.DEFS` est refusée en silence. Les trois
	clés d'ici y sont déjà (Musique, Sfx, EchangesOuverts) — rien à ajouter côté serveur.

	Ouvert par le bouton "Reglages" de la colonne SideMenu (signal Toggle, créé ici).

	Contrats de nommage avec le ui.json — piste : bloc > Track > Fill,Knob, bloc > Valeur
	(TextLabel), bloc > MuteBtn > IcoOn,IcoOff ; échange : bloc > TradeBtn > Ico,Barre.

	LE MUTE N'EST PAS UN RÉGLAGE À PART. Il n'y a pas de clé « MusiqueMuette » : couper
	le son, c'est mettre le volume à 0, et le bouton se souvient du volume d'avant pour
	le rendre au clic suivant. Une clé de plus aurait pu contredire le curseur (muet à
	100 %) et il aurait fallu décider qui gagne ; là, la question ne se pose pas.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local plr = Players.LocalPlayer
local gui = script.Parent
local root = gui:WaitForChild("Root")
local window = root:WaitForChild("Window")
local body = window:WaitForChild("Body")
window.Active = true  -- le panneau absorbe les clics (sinon ils passent au voile derrière → fermeture)
local scrim = root:WaitForChild("Scrim")
local closeBtn = window:WaitForChild("Close")

-- Le signal d'ouverture doit exister DÈS LA 1re frame : la colonne SideMenu fait
-- WaitForChild("Toggle", 15) et abandonne au-delà. On le crée donc en tout premier,
-- avant le routage audio / setup ; le handler est branché plus bas.
local toggle = gui:FindFirstChild("Toggle") or Instance.new("BindableEvent")
toggle.Name = "Toggle" ; toggle.Parent = gui
-- handler branché AVANT le setup audio (sinon un clic pendant la boucle
-- game:GetDescendants() ne trouve pas encore de handler et le bouton semble mort)
toggle.Event:Connect(function() gui.Enabled = not gui.Enabled end)

-- ===================== icônes =====================
-- LE CONTROLEUR NE CHARGE PLUS AUCUNE IMAGE. Les deux pictogrammes de chaque
-- bouton mute (SoundOn / SoundOff) et la croix (Deny) sont poses dans la ScreenGui
-- par le ui.json, donc charges une fois a l'ouverture ; ici on ne bascule que leur
-- `Visible`. Avant, on ecrivait `.Image` sur un seul ImageLabel a chaque clic :
-- Roblox devait aller chercher le nouvel asset et on voyait l'icone disparaitre
-- avant que l'autre apparaisse. Un pictogramme d'ETAT se pre-charge, il ne se pose
-- pas au clic.
-- On joue sur la TRANSPARENCE, pas sur `Visible`. Un ImageLabel invisible n'est pas
-- rendu : sa texture sort de la memoire video et il refallait 2 frames pour la
-- remettre a chaque bascule (mesure en jeu : 29 ms). A transparence 1, les deux
-- pictogrammes restent rendus, donc le passage est instantane.
local function basculerIcone(bouton, actif)
	local on, off = bouton:FindFirstChild("IcoOn"), bouton:FindFirstChild("IcoOff")
	if on then on.ImageTransparency = actif and 0 or 1 end
	if off then off.ImageTransparency = actif and 1 or 0 end
end

-- ROBLOX NE CHARGE PAS L'IMAGE D'UN IMAGELABEL INVISIBLE. Verifie en jeu :
-- IcoOff.IsLoaded valait false a l'ouverture, donc le PREMIER clic sur un bouton
-- mute attendait encore le telechargement et clignotait quand meme. On precharge
-- donc tout ce que la ScreenGui porte comme image. PreloadAsync BLOQUE : il part
-- dans son propre thread, sinon il retarderait l'ouverture de l'ecran.
task.spawn(function()
	local ContentProvider = game:GetService("ContentProvider")
	local aCharger = {}
	for _, d in ipairs(gui:GetDescendants()) do
		if d:IsA("ImageLabel") and d.Image ~= "" then table.insert(aCharger, d) end
	end
	if #aCharger > 0 then pcall(function() ContentProvider:PreloadAsync(aCharger) end) end
end)

-- Couleurs de la DA « Verdure & rivière » recopiées de theme.json : un interrupteur
-- change d'état à l'exécution, donc ses couleurs ne peuvent pas vivre uniquement
-- dans le JSON. Les garder synchrones avec .claude/skills/hyperui/theme.json.
local TEINTES = {
	teal       = Color3.fromRGB(72, 199, 196),
	tealBright = Color3.fromRGB(124, 228, 223),
	tealDeep    = Color3.fromRGB(26, 132, 134),
	well        = Color3.fromRGB(96, 62, 34),
	surfaceEdge = Color3.fromRGB(112, 74, 42),
	white       = Color3.fromRGB(255, 255, 255),
	labelMuted  = Color3.fromRGB(214, 190, 160),
	panelEdge   = Color3.fromRGB(0, 0, 0),
}

-- ===================== mixeur audio =====================
local function ensureGroup(name)
	local g = SoundService:FindFirstChild(name)
	if not g then g = Instance.new("SoundGroup") ; g.Name = name ; g.Volume = 1 ; g.Parent = SoundService end
	return g
end
local musicGroup = ensureGroup("MusicGroup")
local sfxGroup = ensureGroup("SfxGroup")

-- Tout Sound qui naît sans groupe part dans les EFFETS — y compris ce qui boucle.
--
-- La règle d'avant classait sur `Looped` (bouclé = musique). Or les sons de
-- personnage que Roblox crée lui-même (RbxCharacterSounds) sont bouclés pour
-- quatre d'entre eux : Running, Climbing, Swimming, FreeFalling. Ils partaient
-- donc dans la MUSIQUE, et le curseur « Effets » ne les touchait pas : baisser
-- les effets rendait le saut presque inaudible pendant que le bruit de pas —
-- celui qu'on entend en traversant la rivière — restait à plein volume.
--
-- La musique, elle, se NOMME : AmbianceMusique et BossCinema s'assignent
-- MusicGroup avant de se parenter. C'est toute la musique du jeu. Une nouvelle
-- piste qui oublierait de le faire finirait dans les effets — c'est le bon sens
-- de la panne : un morceau mal rangé s'entend tout de suite, un bruitage qui
-- échappe au curseur ne se remarque qu'en playtest.
local function route(s)
	if not s:IsA("Sound") then return end
	if s.SoundGroup ~= nil then return end
	s.SoundGroup = sfxGroup
end
for _, d in ipairs(game:GetDescendants()) do route(d) end
game.DescendantAdded:Connect(route)

-- ===================== état serveur =====================
local dossierReglages, evDefinir
local function pousser(cle, valeur) if evDefinir then evDefinir:FireServer(cle, valeur) end end
local function valeurServeur(cle)
	local v = dossierReglages and dossierReglages:GetAttribute(cle)
	return (typeof(v) == "number") and math.clamp(v, 0, 1) or 1
end
-- `or defaut` serait un piège pour un booléen : false est une valeur valide, pas
-- une absence. On teste donc le type, comme le fait Reglages.lire côté serveur.
local function valeurBool(cle, defaut)
	local v = dossierReglages and dossierReglages:GetAttribute(cle)
	if typeof(v) == "boolean" then return v end
	return defaut
end

-- ===================== curseur =====================
-- Rend `set` (poser une valeur sans prévenir personne) et `get` (la lire) : le
-- bouton mute a besoin des deux, il n'est pas maître de la valeur.
local function wireSlider(bloc, onChange)
	local track = bloc:WaitForChild("Track")
	local fill = track:WaitForChild("Fill")
	local knob = track:WaitForChild("Knob")
	local valeur = bloc:WaitForChild("Valeur")
	track.Active = true ; knob.Active = true
	local value, dragging = 1, false
	local function render()
		fill.Size = UDim2.new(value, 0, 1, 0)
		knob.Position = UDim2.new(value, 0, 0.5, 0)
		valeur.Text = ("%d %%"):format(math.floor(value * 100 + 0.5))
	end
	local function valueAt(x)
		local w = track.AbsoluteSize.X
		if w <= 0 then return value end
		return math.clamp((x - track.AbsolutePosition.X) / w, 0, 1)
	end
	local function isPtr(t) return t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch end
	local function begin(input)
		if not isPtr(input.UserInputType) then return end
		dragging = true ; value = valueAt(input.Position.X) ; render() ; onChange(value, false)
	end
	track.InputBegan:Connect(begin)
	knob.InputBegan:Connect(begin)
	UserInputService.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
		value = valueAt(input.Position.X) ; render() ; onChange(value, false)
	end)
	UserInputService.InputEnded:Connect(function(input)
		if dragging and isPtr(input.UserInputType) then dragging = false ; onChange(value, true) end
	end)
	return {
		set = function(v) value = math.clamp(v, 0, 1) ; render() end,
		get = function() return value end,
	}
end

-- ===================== bouton barrable =====================
-- Les invitations d'echange ne sont plus un libelle + un interrupteur mais UN bouton :
-- le pictogramme d'echange, barre d'un trait rouge quand c'est coupe. Le bouton porte
-- donc l'etat et l'action, comme les boutons mute au-dessus.
--
-- Le degrade teal vit dans le ui.json ; a l'etat coupe on l'eteint (`Enabled`) et on
-- repeint le fond en creux. On ne le detruit pas : basculer cent fois ne doit pas
-- creer cent instances.
local TWEEN_BARRE = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function wireBoutonBarre(bloc, onChange)
	local btn = bloc:WaitForChild("TradeBtn")
	local ico = btn:WaitForChild("Ico")
	local barre = btn:WaitForChild("Barre")
	local titre = bloc:FindFirstChild("Titre")
	local stroke = btn:FindFirstChildOfClass("UIStroke")
	local grad = btn:FindFirstChildOfClass("UIGradient")

	local state = false
	local function render()
		if grad then grad.Enabled = state end
		btn.BackgroundColor3 = state and TEINTES.white or TEINTES.well
		if stroke then stroke.Color = TEINTES.panelEdge end
		-- Coupe : la barre rouge apparait et le libelle passe en gris chaud.
		--
		-- PAS de TextTransparency et PAS d'ImageTransparency ici. Le libelle porte un
		-- UIStroke noir, qui a SA propre transparence : effacer le remplissage laissait
		-- un mot creux, cerne de noir et vide dedans. Et un pictogramme a moitie efface
		-- sur le brun du bouton devenait une tache illisible. On change donc la COULEUR,
		-- pas l'opacite : le glyphe reste net, il est juste eteint.
		barre.Visible = not state
		barre.Size = UDim2.new(0, state and 0 or 56, 0, 7)
		if titre then titre.TextColor3 = state and TEINTES.white or TEINTES.labelMuted end
	end

	btn.MouseButton1Click:Connect(function()
		state = not state
		render()
		onChange(state)
	 end)

	return function(v)
		state = v and true or false
		render()
	end
end

-- ===================== les deux pistes =====================
-- Il y avait ici une 3e piste, le curseur « Chance » (rangee LuckRow), sans groupe
-- audio : elle ne pilotait qu'une cle de persistance serveur. Cette cle est
-- supprimee (GDD v1.4 §3.12) et le palier actif la remplace ; le curseur est parti
-- avec elle. Ne pas le rebrancher : `Reglages.DEFS` ne connait plus la cle, donc
-- `M.definir` la refuserait et le curseur mentirait au joueur.
local PISTES = {
	{ cle = "Musique", bloc = "MusiqueBloc", groupe = musicGroup },
	{ cle = "Sfx",     bloc = "EffetsBloc",  groupe = sfxGroup },
}

for _, piste in ipairs(PISTES) do
	local bloc = body:WaitForChild(piste.bloc)
	piste.muteBtn = bloc:WaitForChild("MuteBtn")

	local function peindreIcone(v)
		basculerIcone(piste.muteBtn, v > 0)
	end

	-- `avant` = le volume d'où l'on revient. Il ne descend jamais à 0, sinon le
	-- clic de démute rendrait le silence : un joueur qui traîne le curseur à 0
	-- puis appuie sur le pictogramme veut ré-entendre quelque chose.
	piste.avant = 1

	piste.curseur = wireSlider(bloc, function(v, definitif)
		if piste.groupe then piste.groupe.Volume = v end
		if v > 0 then piste.avant = v end
		peindreIcone(v)
		if definitif then pousser(piste.cle, v) end
	end)

	piste.muteBtn.MouseButton1Click:Connect(function()
		local v = piste.curseur.get() > 0 and 0 or piste.avant
		piste.curseur.set(v)
		if piste.groupe then piste.groupe.Volume = v end
		peindreIcone(v)
		pousser(piste.cle, v)
	end)

	local v0 = valeurServeur(piste.cle)
	if piste.groupe then piste.groupe.Volume = v0 end
	if v0 > 0 then piste.avant = v0 end
	piste.curseur.set(v0)
	peindreIcone(v0)
end

-- ===================== l'interrupteur d'échange =====================
-- `EchangesOuverts` était déjà dans Reglages.DEFS, déjà persistée, et coupait
-- vraiment les invitations côté TradeServer — mais aucune interface ne permettait
-- de la régler. C'est le seul réglage non audio qui reste ici : le confort visuel
-- (particules, qualité, masquage) est géré ailleurs.
local INTERRUPTEURS = {
	{ cle = "EchangesOuverts", bloc = "EchangesBloc", defaut = true },
}
for _, inter in ipairs(INTERRUPTEURS) do
	inter.set = wireBoutonBarre(body:WaitForChild(inter.bloc), function(v) pousser(inter.cle, v) end)
	inter.set(valeurBool(inter.cle, inter.defaut))
end

-- ===================== recalage sur le serveur =====================
local function recaler(cle)
	for _, piste in ipairs(PISTES) do
		if piste.cle == cle then
			local v = valeurServeur(cle)
			if piste.groupe then piste.groupe.Volume = v end
			if v > 0 then piste.avant = v end
			piste.curseur.set(v)
			basculerIcone(piste.muteBtn, v > 0)
		end
	end
	for _, inter in ipairs(INTERRUPTEURS) do
		if inter.cle == cle then inter.set(valeurBool(cle, inter.defaut)) end
	end
end
task.spawn(function()
	local d = ReplicatedStorage:WaitForChild("ReglagesRemotes", 30)
	evDefinir = d and d:WaitForChild("Definir", 10) or nil
	dossierReglages = plr:WaitForChild("Reglages", 30)
	if not dossierReglages then
		warn("[Reglages] dossier serveur absent - les réglages ne seront pas mémorisés.")
		return
	end
	for _, piste in ipairs(PISTES) do recaler(piste.cle) end
	for _, inter in ipairs(INTERRUPTEURS) do recaler(inter.cle) end
	dossierReglages.AttributeChanged:Connect(recaler)
end)

-- ===================== ouverture / fermeture =====================
local function fermer() gui.Enabled = false end
closeBtn.MouseButton1Click:Connect(fermer)
-- Le scrim reçoit aussi les clics qui TRAVERSENT la fenêtre (Active n'arrête pas
-- les événements de bouton) : ne fermer que si le clic est réellement hors d'elle.
-- La marge de 30 px couvre le titre et la croix, qui DÉBORDENT du panneau : sans
-- elle, un clic sur la croix comptait comme un clic dehors.
scrim.MouseButton1Click:Connect(function()
	local m = UserInputService:GetMouseLocation() - game:GetService("GuiService"):GetGuiInset()
	local a, s = window.AbsolutePosition, window.AbsoluteSize
	local marge = 30
	if m.X < a.X - marge or m.X > a.X + s.X + marge or m.Y < a.Y - marge or m.Y > a.Y + s.Y then fermer() end
end)

-- ===================== pas de bouton « quitter le jeu » =====================
--[[ Il y en avait un ici. Il appelait `Kick`, et c'est par lui que des joueurs se
	sont retrouves deconnectes sans l'avoir voulu — parfois pour avoir simplement
	ouvert les Reglages.

	On quitte le jeu par le bouton natif de Roblox, comme dans n'importe quel autre
	jeu. Ne PAS reintroduire de depart maison ici : Roblox ne laisse pas intercepter
	son propre « Leave », donc un bouton de plus n'apporte rien qu'un risque de
	deconnexion accidentelle. ]]
