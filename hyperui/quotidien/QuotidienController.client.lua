--[[ QuotidienController — bonus quotidien (shell HyperUI QuotidienGUI).

	Reprend la logique de l'ancien DailyUX.DailyClient : 7 cartes câblées sur
	DailyRemotes (GetState / Claim), ouverture par la colonne SideMenu (signal
	Toggle) et POP-UP D'ACCUEIL — une récompense qui attend ouvre la fenêtre
	d'elle-même, c'est le hook de retour quotidien.

	On n'ouvre la pop-up QUE sur un état chargé : tant que le serveur n'a pas lu le
	DataStore il répond `charge = false`, et ouvrir dessus c'est montrer la pop-up
	à quelqu'un qui a déjà pris son cadeau.

	La carte porte DayLabel / BlockLabel / Icon / Lock ; l'œuf réel est une vignette
	3D clonée dans `Icon` par le module VignetteOeuf, partagé avec les récompenses
	de temps de jeu.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Catalog = require(ReplicatedStorage:WaitForChild("ShopCatalog"))
local Vignette = require(ReplicatedStorage:WaitForChild("VignetteOeuf"))
local Icones = require(ReplicatedStorage:WaitForChild("Icones"))
local remotes = ReplicatedStorage:WaitForChild("DailyRemotes")
local fnGetState = remotes:WaitForChild("GetState")
local fnClaim = remotes:WaitForChild("Claim")

-- Les trois verdicts d'une carte, portes par son contour.
-- « A venir » etait un GRIS ARDOISE : sur le panneau vert de la DA il faisait un
-- lisere sale autour de chaque case. C'est desormais le NOIR de contour de la DA
-- ($panelEdge), le meme que tous les autres cadres du jeu : une carte a venir n'a
-- pas a se signaler, elle a juste a ne pas briller.
local OR = Color3.fromRGB(240, 190, 92)
local VERT = Color3.fromRGB(52, 190, 130)
local GRIS = Color3.fromRGB(0, 0, 0)

local gui = script.Parent
local root = gui:WaitForChild("Root")
local window = root:WaitForChild("Window")
window.Active = true
local scrim = root:WaitForChild("Scrim")
local closeBtn = window:WaitForChild("Header"):WaitForChild("Close")
local streak = window:WaitForChild("Header"):WaitForChild("Streak")
local hint = window:WaitForChild("Hint")
local board = window:WaitForChild("Board")

-- La flamme de la série, posée une fois : `render` tourne à chaque rafraîchissement
-- et ne doit réécrire que le compte de jours.
Icones.prefixe(streak, Icones.FEU, 18)

local toggle = gui:FindFirstChild("Toggle") or Instance.new("BindableEvent")
toggle.Name = "Toggle" ; toggle.Parent = gui

-- Les six petites cartes vivent dans Days1to6.Row1/Row2, la grande dans Day7Wrap.
local function carte(i)
	return board:FindFirstChild("Day" .. i, true)
end

-- ===================== pastille « réclamé » =====================
-- Un jour déjà pris ne se distinguait que par sa bordure verte : à l'ouverture, le
-- jour 1 restait ALLUMÉ comme s'il attendait encore un clic. On lui pose donc le
-- même genre de voile que le cadenas des jours à venir — plein cadre, ZIndex 7 —
-- mais vert et coché. Construit ici et non dans le shell : une carte reste une
-- carte, et le voile suit l'état, pas la mise en page.
local function validation(c)
	local v = c:FindFirstChild("Done")
	if v then return v end
	v = Instance.new("Frame")
	v.Name = "Done"
	v.Size = UDim2.fromScale(1, 1)
	-- teinté VERT là où le cadenas est ardoise : les deux voiles se lisent côte à
	-- côte sur la même planche, il faut pouvoir les distinguer d'un coup d'œil.
	-- Assez SOMBRE pour que le libellé de récompense reste lisible par-dessus : il
	-- est peint à la couleur de la rareté, et celle de « peu commun » est verte.
	v.BackgroundColor3 = Color3.fromRGB(16, 74, 52)
	v.BackgroundTransparency = 0.42
	v.BorderSizePixel = 0
	v.ZIndex = 7
	v.Visible = false
	v.Parent = c
	local coin = c:FindFirstChildOfClass("UICorner")
	local uc = Instance.new("UICorner")
	uc.CornerRadius = coin and coin.CornerRadius or UDim.new(0, 10)
	uc.Parent = v
	-- Le CRÉNEAU DU CADENAS, au pixel près : coin haut droit, 0,24 de carte. Un
	-- jour pris et un jour à venir portent alors leur verdict au même endroit, et
	-- la coche ne mange pas la vignette de l'œuf. ScaleType Fit (posé par Icones)
	-- la garde carrée sur des cartes qui ne le sont pas — les six petites et le
	-- grand jour 7 n'ont pas le même format.
	local coche = Instance.new("Frame")
	coche.Name = "Coche"
	coche.AnchorPoint = Vector2.new(1, 0)
	coche.Position = UDim2.fromScale(0.95, 0.05)
	coche.Size = UDim2.fromScale(0.24, 0.24)
	coche.BackgroundTransparency = 1
	coche.ZIndex = 8
	coche.Parent = v
	Icones.poser(coche, Icones.VALIDER, { ZIndex = 8 })
	return v
end

-- ===================== icône de carte =====================
-- Vu de 3/4 un œuf est presque CARRÉ : dans un cadre coupé en deux il faut une
-- boîte large et courte, pas une demi-colonne — une boîte trop élancée fait tenir
-- l'œuf sur sa largeur et le fait paraître PLUS PETIT dans un cadre plus grand.
local function peindreIcone(icon, def)
	local signature = ("O:%s|E:%s"):format(tostring(def.rarete),
		def.essence and tostring(def.essence.nom) or "-")
	if icon:GetAttribute("Contenu") == signature then return end
	local aspect, mesure = Vignette.aspect(icon, 1)
	-- Rien à cloner tant que la fenêtre n'a jamais été mise en page : render()
	-- tourne aussi au démarrage et depuis la boucle de pop-up, panneau fermé.
	if not mesure and not gui.Enabled then return end
	for _, enfant in ipairs(icon:GetChildren()) do
		if enfant:IsA("GuiObject") and enfant.Name ~= "Emoji" then enfant:Destroy() end
	end
	local emoji = icon:FindFirstChild("Emoji")
	local pose
	-- LE VIEWPORT DEBORDE SON CADRE, EXPRES. `Vignette.cadrer` recule la camera
	-- jusqu'a ce que le PIRE COIN de la boite englobante affleure le bord, plus 6 %
	-- de respiration (VignetteOeuf, MARGE). Un oeuf vu de 3/4 est inscrit dans cette
	-- boite : sa silhouette n'en occupe qu'environ deux tiers, et il paraissait donc
	-- petit alors que le cadre etait deja au maximum de la carte.
	--
	-- Agrandir le cadre `Icon` ne servait a rien — il ne reste que ~15 px entre le
	-- titre et le libelle de rarete. On agrandit donc le VIEWPORT au-dela du cadre :
	-- la boite englobante est cadree sur 1,34 fois la hauteur disponible, ce qui
	-- rapproche la camera d'autant, et la carte (clip: true) coupe le vide qui
	-- depasse. Ne pas monter beaucoup plus haut : au-dela, c'est l'oeuf lui-meme qui
	-- se fait rogner, pas le vide autour.
	if def.essence then
		local _, ok = Vignette.oeuf(icon, def.rarete, {
			Size = UDim2.fromScale(0.86, 1.04), Position = UDim2.fromScale(0.29, 0.5),
			ZIndex = icon.ZIndex + 1,
		}, aspect * 0.86 / 1.04)
		Vignette.essence(icon, def.essence, {
			Size = UDim2.fromScale(0.46, 0.54), Position = UDim2.fromScale(0.79, 0.5),
			ZIndex = icon.ZIndex + 1,
		})
		pose = ok
	else
		local _, ok = Vignette.oeuf(icon, def.rarete, {
			Size = UDim2.fromScale(1.34, 1.34), ZIndex = icon.ZIndex + 1,
		}, aspect)
		pose = ok
	end
	-- Le repli n'est qu'un repli : il s'efface dès que la vignette 3D est posée.
	-- C'est désormais l'icône d'œuf du pack, la seule chose à montrer quand les
	-- modèles d'OeufVisuels ne sont pas encore répliqués.
	if emoji then
		emoji.Visible = not pose
		if not pose then Icones.poser(emoji, Icones.OEUF) end
	end
	-- Signature gravée seulement si le cadrage vaut quelque chose : sinon la carte
	-- se repeint (bien) à la prochaine ouverture.
	if pose and mesure then icon:SetAttribute("Contenu", signature) end
end

-- ===================== badge « ! » du menu =====================
-- Une récompense qui attend doit se voir FENÊTRE FERMÉE : le badge vit sur le
-- bouton Quotidien de la colonne SideMenu, jamais dans cette ScreenGui qu'on
-- éteint. `majBadge` mémorise l'état tant que le bouton n'est pas trouvé — la
-- colonne se pose après nous.
local badgeAllume = false
local poserBadge = function() end -- remplacée quand le bouton est trouvé
local function majBadge(v)
	badgeAllume = v == true
	poserBadge()
end

local function render(state)
	if type(state) ~= "table" then return end
	majBadge(state.charge == true and state.canClaim == true)
	local days = state.days or {}
	for i = 1, 7 do
		local c = carte(i)
		if c then
			local dayLabel = c:FindFirstChild("DayLabel")
			local blockLabel = c:FindFirstChild("BlockLabel")
			local lock = c:FindFirstChild("Lock")
			local stroke = c:FindFirstChildOfClass("UIStroke")
			local accent = c:FindFirstChild("Accent")
			local def = days[i]
			if dayLabel then dayLabel.Text = (i == 7) and "JOUR 7 — GROS LOT" or ("JOUR " .. i) end
			if blockLabel and type(def) == "table" then
				local n = tonumber(def.n) or 1
				local txt = (n > 1 and ("×" .. n .. " ") or "") .. Catalog.majuscules(def.rarete or "?")
				-- L'essence est dessinée à côté de l'œuf : le libellé n'a plus qu'à la
				-- NOMMER. Court volontairement — la ligne tient sur un seul rang.
				if def.essence then
					txt ..= " + " .. Catalog.majuscules(def.essence.nom or "?")
				end
				blockLabel.Text = txt
				if def.couleur then blockLabel.TextColor3 = def.couleur end
			end
			local icon = c:FindFirstChild("Icon")
			if icon and type(def) == "table" then peindreIcone(icon, def) end

			local claimable = (i == state.nextDay) and state.canClaim == true
			local claimed = i <= (state.claimedStreak or 0)
			if lock then lock.Visible = not (claimed or claimable) end
			-- le voile passe APRÈS le réclamable : un jour à prendre ne se coche pas,
			-- même si le serveur renvoyait un jour compté deux fois.
			validation(c).Visible = claimed and not claimable
			if stroke then
				stroke.Color = claimable and OR or (claimed and VERT or GRIS)
				stroke.Thickness = claimable and 4 or 2
			end
			if accent then accent.BackgroundColor3 = claimable and OR or (claimed and VERT or GRIS) end
			c.AutoButtonColor = claimable
		end
	end
	streak.Text = ("série : %d jour%s"):format(state.claimedStreak or 0,
		(state.claimedStreak or 0) > 1 and "s" or "")
	if state.charge == false then
		-- le serveur n'a pas encore pu lire le DataStore : ne rien promettre
		hint.Text = "Chargement de ta progression…"
	else
		hint.Text = state.canClaim and "Réclame ta récompense du jour !"
			or "Reviens demain pour le jour suivant."
	end
end

local function refresh()
	local ok, state = pcall(function() return fnGetState:InvokeServer() end)
	if ok then render(state) end
end

-- Ce que le joueur vient de recevoir, et surtout OÙ c'est parti : quand le sac est
-- plein l'œuf atterrit sur une dalle et démarre son éclosion, il faut le dire ou
-- le joueur croira l'avoir perdu.
local function messageRecu(recu)
	if type(recu) ~= "table" then return "Récompense réclamée !" end
	local n = tonumber(recu.n) or 1
	local oeufs = n .. " œuf" .. (n > 1 and "s " or " ") .. (recu.rarete or "")
	local b = recu.bilan
	local txt
	if type(b) == "table" and (b.dalle or 0) > 0 then
		txt = oeufs .. " — sac plein : " .. b.dalle .. " posé" .. (b.dalle > 1 and "s" or "")
			.. " sur ta base, éclosion lancée !"
	else
		txt = oeufs .. " — dans ton sac !"
	end
	local e = recu.essence
	if type(e) == "table" then
		local ne = tonumber(e.n) or 1
		-- une ligne de toast ne porte que du texte : le nom de l'essence, pas son emoji
		txt ..= "  ·  +" .. ne .. " essence " .. (e.nom or "")
	end
	return txt
end

-- clic sur une carte : ne réclame que si c'est le jour réclamable
for i = 1, 7 do
	local c = carte(i)
	if c then
		c.MouseButton1Click:Connect(function()
			local ok, state = pcall(function() return fnGetState:InvokeServer() end)
			if not (ok and type(state) == "table") then return end
			if i == state.nextDay and state.canClaim then
				local cok, reussi, recu = pcall(function() return fnClaim:InvokeServer() end)
				if cok and reussi then
					refresh()
					hint.Text = messageRecu(recu)
				end
			end
		end)
	end
end

local function ouvrir() gui.Enabled = true ; refresh() end
local function fermer() gui.Enabled = false end
closeBtn.MouseButton1Click:Connect(fermer)
-- Le scrim reçoit aussi les clics qui TRAVERSENT la fenêtre (Active n'arrête pas
-- les événements de bouton) : ne fermer que si le clic est réellement hors d'elle.
scrim.MouseButton1Click:Connect(function()
	local m = game:GetService("UserInputService"):GetMouseLocation() - game:GetService("GuiService"):GetGuiInset()
	local a, s = window.AbsolutePosition, window.AbsoluteSize
	if m.X < a.X or m.X > a.X + s.X or m.Y < a.Y or m.Y > a.Y + s.Y then fermer() end
end)
toggle.Event:Connect(function() if gui.Enabled then fermer() else ouvrir() end end)

refresh()

-- Pop-up d'accueil. Le délai laisse le HUD et la colonne SideMenu se poser.
task.spawn(function()
	task.wait(2)
	for _ = 1, 8 do
		local ok, state = pcall(function() return fnGetState:InvokeServer() end)
		if ok and type(state) == "table" and state.charge then
			render(state)
			if state.canClaim and not gui.Enabled then
				ouvrir()
				print("[Quotidien] pop-up ouverte — jour " .. tostring(state.nextDay) .. " à réclamer")
			else
				print("[Quotidien] rien à réclamer aujourd'hui — pas de pop-up")
			end
			return
		end
		task.wait(2)
	end
	print("[Quotidien] état indisponible — pas de pop-up")
end)

-- Construction du badge, même recette que celui du bouton Rebirth
-- (RenaissanceController) : rond rouge à liseré blanc + « ! » sur le coin du
-- bouton, battement d'échelle. Sur téléphone en portrait SideMenuClient
-- reparente la rangée Daily de Bar vers la bande du haut — seule la ScreenGui
-- SideMenu est stable, d'où la recherche récursive bornée.
task.spawn(function()
	local pgui = Players.LocalPlayer:WaitForChild("PlayerGui")
	local dossierGui = pgui:WaitForChild("Folder", 30)
	local menu = dossierGui and dossierGui:WaitForChild("SideMenu", 30)
	local bouton
	if menu then
		local t0 = os.clock()
		repeat
			bouton = menu:FindFirstChild("DailyButton", true)
			if not bouton then task.wait(0.2) end
		until bouton or os.clock() - t0 > 15
	end
	if not bouton then
		warn("[Quotidien] bouton Daily introuvable — badge non posé")
		return
	end

	local badge = Instance.new("Frame")
	badge.Name = "BadgeQuotidien"
	badge.AnchorPoint = Vector2.new(0.5, 0.5)
	badge.Position = UDim2.fromScale(0.92, 0.1)
	badge.Size = UDim2.fromScale(0.42, 0.42)
	badge.BackgroundColor3 = Color3.fromRGB(235, 57, 57)
	badge.BorderSizePixel = 0
	badge.ZIndex = 10
	badge.Visible = false
	badge.Parent = bouton
	do
		local uc = Instance.new("UICorner") ; uc.CornerRadius = UDim.new(1, 0) ; uc.Parent = badge
		local rond = Instance.new("UIAspectRatioConstraint") ; rond.AspectRatio = 1 ; rond.Parent = badge
		local s = Instance.new("UIStroke") ; s.Color = Color3.new(1, 1, 1) ; s.Thickness = 2 ; s.Parent = badge
	end

	local point = Instance.new("TextLabel")
	point.Size = UDim2.fromScale(1, 1)
	point.BackgroundTransparency = 1
	point.Font = Enum.Font.GothamBlack
	point.TextScaled = true
	point.Text = "!"
	point.TextColor3 = Color3.new(1, 1, 1)
	point.ZIndex = 11
	point.Parent = badge

	-- le petit battement qui attire l'œil sans écrire un mot
	local pouls = Instance.new("UIScale")
	pouls.Parent = badge
	TweenService:Create(pouls,
		TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true),
		{ Scale = 1.18 }):Play()

	poserBadge = function() badge.Visible = badgeAllume end
	poserBadge()

	-- Le passage de minuit n'appelle render() pour personne : un sondage lent
	-- rallume le badge si un nouveau jour devient réclamable en cours de session.
	while true do
		task.wait(60)
		local ok, state = pcall(function() return fnGetState:InvokeServer() end)
		if ok and type(state) == "table" and state.charge then
			majBadge(state.canClaim == true)
		end
	end
end)
