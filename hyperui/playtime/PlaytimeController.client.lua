--[[ PlaytimeController — récompenses de temps de jeu quotidien (shell HyperUI
	PlaytimeGUI).

	Reprend la logique de l'ancien PlaytimeUX.PlaytimeRewardClient : 9 paliers
	câblés sur PlaytimeRemotes (GetState / Claim), piste de progression en temps
	réel, dernier palier à 60 min. Le compteur affiche le temps joué AUJOURD'HUI,
	cumulé sur toutes les sessions — se reconnecter ne le remet pas à zéro.

	Un palier paie de l'Argent ou des œufs : le cadre `Well` reçoit la vraie
	récompense (vignette 3D d'œuf, ou liasse de billets) via le module VignetteOeuf.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local Catalog = require(ReplicatedStorage:WaitForChild("ShopCatalog"))
local Vignette = require(ReplicatedStorage:WaitForChild("VignetteOeuf"))
local Icones = require(ReplicatedStorage:WaitForChild("Icones"))
local remotes = ReplicatedStorage:WaitForChild("PlaytimeRemotes")
local fnGetState = remotes:WaitForChild("GetState")
local fnClaim = remotes:WaitForChild("Claim")

-- Les trois verdicts d'un palier, portes par son contour. « Pas encore atteint »
-- etait un GRIS ARDOISE : sur le panneau vert de la DA il faisait un lisere sale
-- autour de chaque case. C'est desormais le NOIR de contour de la DA ($panelEdge),
-- le meme que tous les autres cadres du jeu.
local OR = Color3.fromRGB(240, 190, 92)
local VERT = Color3.fromRGB(52, 190, 130)
local GRIS = Color3.fromRGB(0, 0, 0)

local gui = script.Parent
local root = gui:WaitForChild("Root")
local window = root:WaitForChild("Window")
window.Active = true
local scrim = root:WaitForChild("Scrim")
local header = window:WaitForChild("Header")
local closeBtn = header:WaitForChild("Close")
local sessionChip = header:WaitForChild("SessionChip")
local progress = window:WaitForChild("Progress")
local fill = progress:WaitForChild("Track"):WaitForChild("Fill")
local hint = window:WaitForChild("Hint")
local board = window:WaitForChild("Board")

local toggle = gui:FindFirstChild("Toggle") or Instance.new("BindableEvent")
toggle.Name = "Toggle" ; toggle.Parent = gui

local function tierBtn(i)
	return board:FindFirstChild("Tier" .. i, true)
end

-- Voile de palier PRIS, même recette que le Quotidien : plein cadre teinté vert
-- (le cadenas, lui, est ardoise) + coche du pack d'icônes dans le créneau du
-- cadenas. Construit ici et non dans le shell : une carte reste une carte, et le
-- voile suit l'état, pas la mise en page.
local function validation(c)
	local v = c:FindFirstChild("Done")
	if v then return v end
	v = Instance.new("Frame")
	v.Name = "Done"
	v.Size = UDim2.fromScale(1, 1)
	v.BackgroundColor3 = Color3.fromRGB(16, 74, 52)
	v.BackgroundTransparency = 0.42
	v.BorderSizePixel = 0
	v.ZIndex = 10
	v.Visible = false
	v.Parent = c
	local coin = c:FindFirstChildOfClass("UICorner")
	local uc = Instance.new("UICorner")
	uc.CornerRadius = coin and coin.CornerRadius or UDim.new(0, 14)
	uc.Parent = v
	-- le créneau du cadenas de CE shell : 28 px, coin haut droit
	local coche = Instance.new("Frame")
	coche.Name = "Coche"
	coche.AnchorPoint = Vector2.new(1, 0)
	coche.Position = UDim2.new(1, -8, 0, 8)
	coche.Size = UDim2.fromOffset(28, 28)
	coche.BackgroundTransparency = 1
	coche.ZIndex = 11
	coche.Parent = v
	Icones.poser(coche, Icones.VALIDER, { ZIndex = 11 })
	return v
end

local function fmtTime(sec)
	sec = math.max(0, math.floor(sec))
	if sec < 60 then return sec .. " s" end
	local m = math.floor(sec / 60)
	local s = sec % 60
	if s == 0 then return m .. " min" end
	return ("%dm%02d"):format(m, s)
end

local tiers = {}
local claimed = {}
-- instant (os.clock local) auquel le compteur du jour valait zéro
local ancreTemps = os.clock()
local function elapsedNow() return os.clock() - ancreTemps end

-- Un palier paie soit de l'Argent, soit des œufs : un seul libellé pour les deux.
local function libelle(def)
	if def.rarete then
		local n = tonumber(def.n) or 1
		local txt = (n > 1 and ("×" .. n .. " ") or "") .. Catalog.majuscules(def.rarete)
		if def.essence then txt ..= " + " .. Catalog.majuscules(def.essence.nom or "?") end
		return txt
	end
	return Catalog.formater(def.argent or 0) .. " $"
end

local function peindreWell(b, def)
	local well = b:FindFirstChild("Well")
	if not well then return end
	local signature = ("A:%s|O:%s×%s|E:%s"):format(tostring(def.argent), tostring(def.rarete),
		tostring(def.n), def.essence and tostring(def.essence.nom) or "-")
	if well:GetAttribute("Contenu") == signature then return end
	local aspect, mesure = Vignette.aspect(well, 1)
	-- Rien à cloner tant que la fenêtre n'a jamais été mise en page : refresh()
	-- tourne aussi au démarrage, panneau fermé.
	if not mesure and not gui.Enabled then return end
	for _, enfant in ipairs(well:GetChildren()) do
		if enfant:IsA("GuiObject") and enfant.Name ~= "Emoji" then enfant:Destroy() end
	end
	local emoji = well:FindFirstChild("Emoji")
	if not def.rarete then
		-- la liasse est une IMAGE, pas un viewport : elle remplit deja son cadre,
		-- on l'agrandit juste un peu pour peser autant que les oeufs d'a cote.
		Vignette.argent(well, def.argent, { Size = UDim2.fromScale(1, 1), ZIndex = well.ZIndex + 1 })
		if emoji then emoji.Visible = false end
		if mesure then well:SetAttribute("Contenu", signature) end
		return
	end
	local pose
	-- LE VIEWPORT DEBORDE SON CADRE, EXPRES — meme raison que sur le bonus quotidien.
	-- `Vignette.cadrer` recule la camera jusqu'a ce que le PIRE COIN de la boite
	-- englobante affleure le bord (+6 % de marge). Un oeuf vu de 3/4 est inscrit dans
	-- cette boite : sa silhouette n'en occupe que deux tiers, et il paraissait petit
	-- alors que le cadre etait deja au maximum de la carte. On cadre donc la boite sur
	-- 1,34 fois la hauteur disponible : la camera se rapproche d'autant et la carte
	-- (clip: true) coupe le vide qui depasse.
	if def.essence then
		local _, ok = Vignette.oeuf(well, def.rarete, {
			Size = UDim2.fromScale(0.86, 1.04), Position = UDim2.fromScale(0.29, 0.5),
			ZIndex = well.ZIndex + 1,
		}, aspect * 0.86 / 1.04)
		Vignette.essence(well, def.essence, {
			Size = UDim2.fromScale(0.46, 0.54), Position = UDim2.fromScale(0.79, 0.5),
			ZIndex = well.ZIndex + 1,
		})
		pose = ok
	else
		local _, ok = Vignette.oeuf(well, def.rarete, {
			Size = UDim2.fromScale(1.34, 1.34), ZIndex = well.ZIndex + 1,
		}, aspect)
		pose = ok
	end
	if emoji then emoji.Visible = not pose end
	if pose and mesure then well:SetAttribute("Contenu", signature) end
end

-- Libellés fixes (temps seuil + récompense) : réécrits à chaque état serveur.
local function peindreFixe()
	for i = 1, 9 do
		local b = tierBtn(i)
		local def = tiers[i]
		if b and def then
			local tt = b:FindFirstChild("Time")
			local rr = b:FindFirstChild("Rar")
			if tt then tt.Text = fmtTime(def.t) end
			if rr then
				rr.Text = libelle(def)
				-- seuls les paliers en œufs se colorent : ceux en $ gardent l'or du thème
				if def.couleur then rr.TextColor3 = def.couleur end
			end
			peindreWell(b, def)
		end
	end
end

local function majEtat()
	local el = elapsedNow()
	local prochaineT
	for i = 1, 9 do
		local b = tierBtn(i)
		local def = tiers[i]
		if b and def then
			local stroke = b:FindFirstChildOfClass("UIStroke")
			local lock = b:FindFirstChild("Lock")
			local lockTxt = lock and lock:FindFirstChild("Text")
			local estClaimed = claimed[i] == true
			local atteint = el >= def.t
			if lock then lock.Visible = not (estClaimed or atteint) end
			validation(b).Visible = estClaimed
			if lockTxt and lock and lock.Visible then lockTxt.Text = fmtTime(def.t - el) end
			if stroke then
				stroke.Color = estClaimed and VERT or (atteint and OR or GRIS)
				stroke.Thickness = (atteint and not estClaimed) and 4 or 2
			end
			b.AutoButtonColor = atteint and not estClaimed
			if not estClaimed and not prochaineT then prochaineT = def.t end
		end
	end
	sessionChip.Text = "Aujourd'hui : " .. fmtTime(el)
	if prochaineT then
		fill.Size = UDim2.fromScale(math.clamp(el / prochaineT, 0, 1), 1)
	else
		fill.Size = UDim2.fromScale(1, 1)
	end
end

local function refresh()
	local ok, state = pcall(function() return fnGetState:InvokeServer() end)
	if not (ok and type(state) == "table") then return end
	tiers = state.tiers or {}
	claimed = state.claimed or {}
	ancreTemps = os.clock() - (state.elapsed or 0)
	peindreFixe()
	majEtat()
	local tout = true
	for i = 1, 9 do
		if tiers[i] and not claimed[i] then tout = false ; break end
	end
	if tout and #tiers > 0 then hint.Text = "Tout réclamé ! Reviens demain." end
end

-- Quand le sac est plein l'œuf part en éclosion sur la base : il faut le dire,
-- sinon le joueur croit que sa récompense s'est évaporée.
local function messageRecu(recu)
	if type(recu) ~= "table" then return "Palier réclamé !" end
	if recu.argent then return "💵 +" .. Catalog.formater(recu.argent) .. " $ crédités !" end
	local n = tonumber(recu.n) or 1
	local b = recu.bilan
	local txt
	if type(b) == "table" and (b.dalle or 0) > 0 then
		txt = "🥚 " .. n .. " œuf" .. (n > 1 and "s " or " ") .. (recu.rarete or "")
			.. " — sac plein : posé sur ta base, éclosion lancée !"
	else
		txt = "🥚 " .. n .. " œuf" .. (n > 1 and "s " or " ") .. (recu.rarete or "") .. " — dans ton sac !"
	end
	local e = recu.essence
	if type(e) == "table" then
		local ne = tonumber(e.n) or 1
		txt ..= "  " .. (e.emoji or "✨") .. " +" .. ne .. " essence " .. (e.nom or "")
	end
	return txt
end

-- cadenas du pack d'icônes (le même que le Quotidien) à la place de l'emoji
for i = 1, 9 do
	local b = tierBtn(i)
	local lock = b and b:FindFirstChild("Lock")
	local padlock = lock and lock:FindFirstChild("Padlock")
	if padlock then Icones.poser(padlock, Icones.CADENAS, { ZIndex = padlock.ZIndex }) end
end

for i = 1, 9 do
	local b = tierBtn(i)
	if b then
		b.MouseButton1Click:Connect(function()
			local def = tiers[i]
			if not def or claimed[i] or elapsedNow() < def.t then return end
			local ok, reussi, recu = pcall(function() return fnClaim:InvokeServer(i) end)
			if ok and reussi then
				claimed[i] = true
				majEtat()
				hint.Text = messageRecu(recu)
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

-- le temps avance pendant que la fenêtre est ouverte
local acc = 0
RunService.Heartbeat:Connect(function(dt)
	if not gui.Enabled then return end
	acc += dt
	if acc >= 0.5 then acc = 0 ; majEtat() end
end)

refresh()

-- ===================== badge « ! » du menu =====================
-- Un palier de temps atteint mais pas réclamé doit se voir FENÊTRE FERMÉE : le
-- badge vit sur le bouton Playtime de la colonne SideMenu, jamais dans cette
-- ScreenGui qu'on éteint. Même recette que les boutons Rebirth et Quotidien :
-- rond rouge à liseré blanc + « ! », battement d'échelle. Un tic d'une seconde
-- suffit — le temps de jeu avance à la minute, pas à la frame — et il couvre
-- aussi l'extinction après un claim. Sur téléphone en portrait SideMenuClient
-- reparente la rangée de Bar vers la bande du haut — seule la ScreenGui
-- SideMenu est stable, d'où la recherche récursive bornée.
task.spawn(function()
	local pgui = Players.LocalPlayer:WaitForChild("PlayerGui")
	local dossierGui = pgui:WaitForChild("Folder", 30)
	local menu = dossierGui and dossierGui:WaitForChild("SideMenu", 30)
	local bouton
	if menu then
		local t0 = os.clock()
		repeat
			bouton = menu:FindFirstChild("PlaytimeButton", true)
			if not bouton then task.wait(0.2) end
		until bouton or os.clock() - t0 > 15
	end
	if not bouton then
		warn("[Playtime] bouton Playtime introuvable — badge non posé")
		return
	end

	local badge = Instance.new("Frame")
	badge.Name = "BadgePlaytime"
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

	-- `tiers` et `claimed` sont remplis par refresh(), `elapsedNow` avance en
	-- local : tout se lit ici, aucun aller-retour serveur dans la boucle.
	local function aReclamer()
		local el = elapsedNow()
		for i = 1, 9 do
			local def = tiers[i]
			if def and not claimed[i] and el >= (def.t or math.huge) then return true end
		end
		return false
	end

	while true do
		badge.Visible = aReclamer()
		task.wait(1)
	end
end)
