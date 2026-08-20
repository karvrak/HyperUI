--[[ RenaissanceController — le panneau de renaissance (shell HyperUI RenaissanceGUI)
	et sa barre de HUD.

	Reprend la logique de l'ancien RenaissanceUI (StarterPlayerScripts), qui bâtissait
	tout en code. Deux pages dans le même cadre :
		RITUEL — avant → après, ce que ça débloque, la jauge d'argent, RENAÎTRE
		AUTEL  — l'arbre de talents payé en jetons (GDD §3.13)
	La jauge « équipe conservée » a disparu : tout l'inventaire est conservé à la
	renaissance, il n'y a plus rien à compter. Le compteur de jetons vit dans l'AUTEL.

	UN SEUL APPUI : RENAÎTRE renaît. Pas de page de confirmation, pas de double-clic
	— la page RITUEL dit déjà ce qui se perd et ce qui se gagne, et on ne fait pas
	signer un joueur trois fois pour la récompense du jeu. Le seul refus qui reste
	est la garde « au moins un monstre ou un œuf », tranchée par le serveur
	(ServerScriptService.Renaissance.aDeQuoiRepartir).

	La cérémonie (4 s d'écran noir) et la barre du HUD restent bâties en code : ce
	sont des FX plein écran, pas des fenêtres.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local plr = Players.LocalPlayer
local pg = plr:WaitForChild("PlayerGui")

local Config = require(ReplicatedStorage:WaitForChild("RenaissanceConfig"))
local remotes = ReplicatedStorage:WaitForChild("RenaissanceRemotes")
local fnEtat = remotes:WaitForChild("Etat")
local fnAction = remotes:WaitForChild("Action")
local evOuvrir = remotes:WaitForChild("Ouvrir")
local evCeremonie = remotes:WaitForChild("Ceremonie")

-- ===================== palette (tokens du thème HyperUI) =====================
-- Cet écran est bâti avec l'override ROSE (hyperui/renaissance/theme-rose.json) :
-- CREUX / MUET / DOUX en recopient les valeurs — changer l'override sans les
-- suivre ici désaccorde les états repeints en Lua (PAS ENCORE, onglet éteint).
local OR         = Color3.fromRGB(240, 190, 92)
local OR_CLAIR   = Color3.fromRGB(255, 216, 130)
local OR_PROFOND = Color3.fromRGB(212, 150, 54)
local SUR_OR     = Color3.fromRGB(66, 38, 12)     -- goldInk
local VERT       = Color3.fromRGB(52, 190, 130)
local VERT_FONCE = Color3.fromRGB(30, 150, 100)
local ROUGE      = Color3.fromRGB(236, 112, 102)
local ROUGE_FONCE= Color3.fromRGB(200, 60, 56)
local AZUR       = Color3.fromRGB(86, 170, 242)
local AZUR_FONCE = Color3.fromRGB(36, 108, 190)
local CREUX      = Color3.fromRGB(116, 44, 82)    -- well (override rose) : fond d'un élément éteint
local CREUX_BAS  = Color3.fromRGB(96, 34, 66)
-- REGLE_TEXTE : le contour d'un texte est la teinte FONCÉE de ce qu'il recouvre.
-- Ces trois-là servent aux chiffres des boutons d'achat de l'AUTEL, qui changent
-- de couleur avec l'état du talent.
local VERT_CONTOUR  = Color3.fromRGB(16, 92, 62)   -- incomeStroke
local OR_CONTOUR    = Color3.fromRGB(140, 88, 24)  -- goldStroke
local CREUX_CONTOUR = Color3.fromRGB(58, 16, 40)
-- REGLE_SELECTEUR : l'onglet actif se peint dans la teinte de l'ÉCRAN (rose vif),
-- plus jamais en or — l'or reste aux CTA et aux états « à réclamer ».
local SELECTEUR_CLAIR = Color3.fromRGB(255, 150, 206) -- selectorBright (override rose)
local SELECTEUR_FONCE = Color3.fromRGB(206, 54, 128)  -- selectorDeep (override rose)
local MUET       = Color3.fromRGB(234, 178, 206)  -- labelMuted (override rose)
local DOUX       = Color3.fromRGB(252, 224, 238)  -- labelSoft (override rose)
local INK        = Color3.fromRGB(30, 41, 59)     -- ne sert qu'aux FX hors fenêtre (bannière, badge)
local PAPIER     = Color3.fromRGB(255, 255, 255)

-- Repeint une capsule déjà construite. REGLE_DEGRADE de la nouvelle DA : le fond
-- reste BLANC, c'est le UIGradient qui porte la couleur (Roblox multiplie les
-- deux). C'est comme ça que la pastille passe du creux à l'or quand la barre est
-- pleine, sans rien reconstruire.
local function peindre(objet, haut, bas, couleurTexte)
	objet.BackgroundColor3 = PAPIER
	local g = objet:FindFirstChildOfClass("UIGradient")
	if g then g.Color = ColorSequence.new(haut, bas or haut) end
	if couleurTexte then
		if objet:IsA("TextLabel") or objet:IsA("TextButton") then objet.TextColor3 = couleurTexte end
		local t = objet:FindFirstChild("Text")
		if t and t:IsA("TextLabel") then t.TextColor3 = couleurTexte end
	end
end

-- ===================== le shell =====================
local gui = script.Parent
local root = gui:WaitForChild("Root")
local window = root:WaitForChild("Window")
window.Active = true
local scrim = root:WaitForChild("Scrim")
-- Titre et croix sont des enfants directs de Window (ils DÉBORDENT du panneau,
-- recettes titreDebordant / croixNue) : plus de Header.
local closeBtn = window:WaitForChild("Close")
local tabs = window:WaitForChild("Tabs")
local tabRituel = tabs:WaitForChild("TabRituel")
local tabAutel = tabs:WaitForChild("TabAutel")
-- Le badge ⭐ sur l'onglet AUTEL : c'est lui qui apprend au joueur qu'il a une
-- monnaie à dépenser derrière cet onglet.
local badgeJetons = tabAutel:WaitForChild("JetonsBadge"):WaitForChild("Nb")

local pageRituel = window:WaitForChild("PageRituel")
local pastille = pageRituel:WaitForChild("StatusPill")
local libPastille = pastille:WaitForChild("Text")
-- L'icône Cash de la pastille remplace le glyphe « $ » (difforme en toute police
-- décorative) : allumée SEULEMENT dans l'état « ENCORE x % — il te manque … ».
local icoPastille = pastille:WaitForChild("Icon")
local corps = pageRituel:WaitForChild("Body")
local compare = corps:WaitForChild("Compare")
local carteAvant = compare:WaitForChild("CardBefore")
local carteApres = compare:WaitForChild("CardAfter")
local bandeDeblocage = corps:WaitForChild("UnlockBar")
local libDeblocage = bandeDeblocage:WaitForChild("Text")
local avertissement = corps:WaitForChild("Warn")
local jaugeArgent = corps:WaitForChild("MoneyGauge")
-- Le comparatif mobile : un bandeau d'une ligne par carte, qui remplace les
-- grosses cartes en portrait et en téléphone paysage (voir ui.json > CompareMini).
local compareMini = corps:WaitForChild("CompareMini")
local miniAvant = compareMini:WaitForChild("MiniAvant")
local miniApres = compareMini:WaitForChild("MiniApres")
local btnRenaitre = pageRituel:WaitForChild("Actions"):WaitForChild("RebirthBtn")
-- Le libellé du bouton vit dans un TextLabel enfant (contour de glyphes) :
-- écrire libRenaitre.Text, jamais btnRenaitre.Text (le bouton n'a plus de texte).
local libRenaitre = btnRenaitre:WaitForChild("Text")
local btnPasser = pageRituel.Actions:WaitForChild("SkipBtn")
local libPrixPasser = btnPasser:WaitForChild("PrixRow"):WaitForChild("Prix")

local pageAutel = window:WaitForChild("PageAutel")
local libAutelJetons = pageAutel:WaitForChild("TokenPill"):WaitForChild("Text")
local listeTalents = pageAutel:WaitForChild("Talents")
local talentTmpl = listeTalents:WaitForChild("TalentTemplate")
local btnReset = pageAutel:WaitForChild("Actions"):WaitForChild("ResetBtn")

local toast = window:WaitForChild("Toast")
local libToast = toast:WaitForChild("Text")

-- Plus de bande « Accent » sur les cartes (retour proprio du 19/08 : elle lisait
-- comme une barre grise moche) : rien à attendre ni à repeindre à cet endroit.
local function champ(carte, nom) return carte:WaitForChild(nom) end
local avant = {
	cap = champ(carteAvant, "Cap"), val = champ(carteAvant, "Val"),
	chips = {
		champ(carteAvant, "Chips"):WaitForChild("ChipTokens"):WaitForChild("Text"),
		carteAvant.Chips:WaitForChild("ChipFarms"):WaitForChild("Text"),
	},
}
local apres = {
	cap = champ(carteApres, "Cap"), val = champ(carteApres, "Val"),
	chips = {
		champ(carteApres, "Chips"):WaitForChild("ChipTokens"):WaitForChild("Text"),
		carteApres.Chips:WaitForChild("ChipFarms"):WaitForChild("Text"),
	},
}

local toggle = gui:FindFirstChild("Toggle") or Instance.new("BindableEvent")
toggle.Name = "Toggle" ; toggle.Parent = gui

-- ===================== toast =====================
local MSG_MAINS_VIDES =
	"Il te faut au moins un monstre dans ton équipe (ou un œuf dans ton sac) pour renaître."

local jetonToast = 0
local function dire(message, reussi)
	jetonToast += 1
	local mien = jetonToast
	libToast.Text = message or ""
	peindre(toast, reussi and VERT or ROUGE, reussi and VERT_FONCE or ROUGE_FONCE)
	toast.Visible = true
	task.delay(2.8, function()
		if jetonToast == mien then toast.Visible = false end
	end)
end

-- ===================== pages =====================
local pageCourante = "rituel"
local rafraichir -- défini plus bas

local function montrer(nom)
	pageCourante = nom
	pageRituel.Visible = nom == "rituel"
	pageAutel.Visible = nom == "autel"
	local actif, eteint = (nom == "autel") and tabAutel or tabRituel, (nom == "autel") and tabRituel or tabAutel
	peindre(actif, SELECTEUR_CLAIR, SELECTEUR_FONCE, PAPIER)
	peindre(eteint, CREUX, CREUX_BAS, MUET)
end

local function action(ordre, arg)
	local ok, message = fnAction:InvokeServer(ordre, arg)
	return ok, message
end

-- ===================== remplissage : page RITUEL =====================
local function remplirJauge(jauge, texte, ratio, haut, bas)
	jauge:WaitForChild("Text").Text = texte
	local fill = jauge:WaitForChild("Track"):WaitForChild("Fill")
	fill.BackgroundColor3 = PAPIER -- REGLE_DEGRADE : la couleur vit dans le dégradé
	local g = fill:FindFirstChildOfClass("UIGradient")
	if g then g.Color = ColorSequence.new(haut, bas) end
	TweenService:Create(fill, TweenInfo.new(0.35),
		{ Size = UDim2.fromScale(math.clamp(ratio, 0, 1), 1) }):Play()
end

local function peindreRituel(e)
	-- MAJUSCULES : la légende est en Luckiest Guy (police maison), qui n'a pas de
	-- minuscules.
	avant.cap.Text = "RENAISSANCE " .. e.R
	avant.val.Text = Config.formaterMult(e.mult)
	apres.cap.Text = "RENAISSANCE " .. (e.R + 1)
	apres.val.Text = Config.formaterMult(e.multApres)

	-- Les icônes (⭐/💎/🌿) sont des labels à part dans chaque chip : on n'écrit
	-- que la valeur.
	avant.chips[1].Text = tostring(e.jetons)
	apres.chips[1].Text = "+" .. e.jetonsApres
	-- Le palier de rivière n'apparaît plus ici : « Source » ne parle pas à un
	-- nouveau joueur, et le bandeau Débloque annonce déjà ce qui change.
	local farmsAvant, farmsApres = 1, 1
	for i = 2, 4 do
		if e.R >= (Config.FARM_REQUISE[i] or 0) then farmsAvant += 1 end
		if e.R + 1 >= (Config.FARM_REQUISE[i] or 0) then farmsApres += 1 end
	end
	avant.chips[2].Text = farmsAvant .. "/4"
	apres.chips[2].Text = farmsApres .. "/4"

	-- Le bandeau mobile dit la même chose que les cartes, sur une ligne chacune.
	miniAvant.Text = ("R%d  %s  ⭐%d  🏠%d/4"):format(e.R, Config.formaterMult(e.mult), e.jetons, farmsAvant)
	miniApres.Text = ("R%d  %s  ⭐+%d  🏠%d/4"):format(e.R + 1, Config.formaterMult(e.multApres), e.jetonsApres, farmsApres)

	-- Pas d'icône dans ce bandeau (choix du proprio) : le texte seul, centré,
	-- en MAJUSCULES — il est en Luckiest Guy, la police maison.
	if e.deblocage then
		-- string.upper ne touche pas aux accents (UTF-8), mais Luckiest Guy rend de
		-- toute façon chaque lettre en capitale : le préfixe accentué est écrit en dur.
		libDeblocage.Text = "DÉBLOQUE : " .. string.upper(e.deblocage.texte)
		peindre(bandeDeblocage, OR_CLAIR, OR)
		libDeblocage.TextColor3 = SUR_OR
	else
		libDeblocage.Text = "CE PALIER NE DONNE QUE LE MULTIPLICATEUR ET LES JETONS."
		peindre(bandeDeblocage, CREUX, CREUX_BAS)
		libDeblocage.TextColor3 = MUET
	end

	-- L'icône 💰 est un label à part dans la jauge : le texte reste nu.
	remplirJauge(jaugeArgent,
		("Argent  %s / %s"):format(Config.formater(e.argent), Config.formater(e.cout)),
		e.ratio, OR_CLAIR, OR)

	if not e.pret then
		-- Plus de « $ » écrit : l'icône Cash de la pastille porte la devise.
		libPastille.Text = ("Encore %d %%  —  il te manque %s")
			:format(math.floor(e.ratio * 100), Config.formater(e.cout - e.argent))
		icoPastille.Visible = true
		peindre(pastille, CREUX, CREUX_BAS, DOUX)
		libRenaitre.Text = "PAS ENCORE"
		peindre(btnRenaitre, CREUX, CREUX_BAS, MUET)
	elseif e.peutRepartir == false then
		-- L'argent est là, mais le joueur repartirait sans rien à faire produire : le
		-- serveur refusera, autant l'écrire sur le bouton plutôt que de le laisser
		-- cliquer dans le vide.
		libPastille.Text = "Il te faut un monstre ou un œuf pour renaître"
		icoPastille.Visible = false
		peindre(pastille, ROUGE, ROUGE_FONCE, PAPIER)
		libRenaitre.Text = "MAINS VIDES"
		peindre(btnRenaitre, CREUX, CREUX_BAS, MUET)
	else
		libPastille.Text = "Prêt à renaître !"
		icoPastille.Visible = false
		peindre(pastille, OR_CLAIR, OR, SUR_OR)
		libRenaitre.Text = "RENAÎTRE"
		peindre(btnRenaitre, VERT, VERT_FONCE, PAPIER)
	end

	-- Le bouton PASSER porte le logo Robux en image : seul le prix change.
	libPrixPasser.Text = tostring(e.instantanee and e.instantanee.prix or 99)
	badgeJetons.Text = tostring(e.jetons)
end

-- ===================== remplissage : page AUTEL =====================
-- L'arbre de talents : permanents, jamais perdus, et volontairement trop cher pour
-- être pris en entier avant très tard (72 jetons pour 30 à R10).
local cartesTalents = {}

local function construireTalents()
	for ordre, def in ipairs(Config.TALENTS) do
		local carte = talentTmpl:Clone()
		carte.Name = "Talent_" .. def.cle
		carte.Visible = true
		carte.LayoutOrder = ordre
		carte:WaitForChild("Icone").Image = def.icone or ""
		carte:WaitForChild("Nom").Text = def.nom
		carte:WaitForChild("Line").Text = def.ligne
		local rangs = carte:WaitForChild("Ranks")
		local bouton = carte:WaitForChild("BuyBtn")
		-- Le prix vit dans BuyBtn > Row > Nb + Etoile : un chiffre en Luckiest Guy
		-- blanc contouré et l'ÉTOILE DU PACK, plus l'emoji ⭐ écrit dans le
		-- TextButton (illisible en jeu, retour proprio 20/08).
		local ligne = bouton:WaitForChild("Row")
		local nb = ligne:WaitForChild("Nb")
		local etoile = ligne:WaitForChild("Etoile")
		bouton.MouseButton1Click:Connect(function()
			local ok, message = action("talent", def.cle)
			dire(message, ok)
			rafraichir()
		end)
		carte.Parent = listeTalents
		cartesTalents[def.cle] = { carte = carte, rangs = rangs, bouton = bouton,
			nb = nb, etoile = etoile, accent = carte:FindFirstChild("Accent") }
	end
end
construireTalents()

-- Le prix d'un talent : le chiffre reste BLANC (REGLE_TEXTE) et c'est son CONTOUR
-- qui prend la teinte foncée de l'état — un chiffre repeint en rose éteint sur un
-- fond rose éteint ne se lisait pas. L'étoile s'efface à MAX : il n'y a plus rien
-- à payer.
local function prixAchat(c, texte, avecEtoile, contour)
	c.nb.Text = texte
	c.etoile.Visible = avecEtoile
	local s = c.nb:FindFirstChildOfClass("UIStroke")
	if s then s.Color = contour end
end

local function peindreAutel(e)
	libAutelJetons.Text = ("⭐ %d jeton(s) disponibles  ·  %d gagné(s) en tout  ·  arbre à %d")
		:format(e.jetons, e.jetonsGagnes, Config.coutArbre())

	for _, def in ipairs(Config.TALENTS) do
		local c = cartesTalents[def.cle]
		local rang = e.talents[def.cle] or 0
		c.rangs.Text = ("RANG %d/%d"):format(rang, def.rangs)
		if rang >= def.rangs then
			prixAchat(c, "MAX", false, OR_CONTOUR)
			peindre(c.bouton, OR_CLAIR, OR, PAPIER)
			if c.accent then c.accent.BackgroundColor3 = OR end
		elseif e.jetons >= def.cout then
			prixAchat(c, tostring(def.cout), true, VERT_CONTOUR)
			peindre(c.bouton, VERT, VERT_FONCE, PAPIER)
			if c.accent then c.accent.BackgroundColor3 = VERT end
		else
			prixAchat(c, tostring(def.cout), true, CREUX_CONTOUR)
			peindre(c.bouton, CREUX, CREUX_BAS, PAPIER)
			if c.accent then c.accent.BackgroundColor3 = CREUX end
		end
	end

	if e.resetDispo then
		btnReset.Text = "RÉINITIALISER L'ARBRE (gratuit)"
		peindre(btnReset, OR_CLAIR, OR, SUR_OR)
	else
		btnReset.Text = "RÉINIT. À LA PROCHAINE RENAISSANCE"
		peindre(btnReset, CREUX, CREUX_BAS, MUET)
	end
end

-- ===================== rafraîchissement =====================
local etat = nil

function rafraichir()
	local ok, e = pcall(function() return fnEtat:InvokeServer() end)
	if not ok or type(e) ~= "table" then return end
	etat = e
	peindreRituel(e)
	if pageCourante == "autel" then peindreAutel(e) end
end

-- ===================== ouverture / fermeture =====================
local function ouvrir()
	if gui.Enabled then return end
	gui.Enabled = true
	montrer("rituel")
	rafraichir()
end
local function fermer() gui.Enabled = false end

closeBtn.MouseButton1Click:Connect(fermer)
-- Le scrim reçoit aussi les clics qui TRAVERSENT la fenêtre (Active n'arrête pas
-- les événements de bouton) : ne fermer que si le clic est réellement hors d'elle.
scrim.MouseButton1Click:Connect(function()
	local m = game:GetService("UserInputService"):GetMouseLocation() - game:GetService("GuiService"):GetGuiInset()
	local a, s = window.AbsolutePosition, window.AbsoluteSize
	if m.X < a.X or m.X > a.X + s.X or m.Y < a.Y or m.Y > a.Y + s.Y then fermer() end
end)
evOuvrir.OnClientEvent:Connect(ouvrir)
toggle.Event:Connect(function() if gui.Enabled then fermer() else ouvrir() end end)

tabRituel.MouseButton1Click:Connect(function() montrer("rituel") ; rafraichir() end)
tabAutel.MouseButton1Click:Connect(function() montrer("autel") ; rafraichir() end)

-- UN APPUI, UNE RENAISSANCE. Le panneau a déjà tout dit au-dessus du bouton : ce qui
-- se gagne, ce qui se perd, ce que ça débloque. Seule la garde « mains vides » refuse.
btnRenaitre.MouseButton1Click:Connect(function()
	if not etat then return end
	if not etat.pret then
		dire(("Il te manque %s $ pour la Renaissance %d.")
			:format(Config.formater(etat.cout - etat.argent), etat.R + 1), false)
		return
	end
	if etat.peutRepartir == false then
		dire(MSG_MAINS_VIDES, false)
		return
	end
	local ok, message = action("renaitre")
	dire(message, ok)
	if ok then fermer() else rafraichir() end
end)

btnReset.MouseButton1Click:Connect(function()
	local ok, message = action("reset")
	dire(message, ok)
	rafraichir()
end)

btnPasser.MouseButton1Click:Connect(function()
	local dossier = ReplicatedStorage:FindFirstChild("BoutiqueRemotes")
	local acheter = dossier and dossier:FindFirstChild("Acheter")
	if not (acheter and etat and etat.instantanee) then
		dire("La boutique n'est pas disponible pour le moment.", false)
		return
	end
	if etat.peutRepartir == false then
		-- le serveur refuserait le produit : on n'ouvre même pas la caisse
		dire(MSG_MAINS_VIDES, false)
		return
	end
	local ok, message = acheter:InvokeServer("boosts", etat.instantanee.cle)
	dire(message, ok)
	if ok then task.delay(0.6, rafraichir) end
end)

-- Tant que le panneau est ouvert, la barre d'argent doit suivre la production :
-- c'est elle qui donne envie de rester devant.
task.spawn(function()
	while true do
		task.wait(1)
		if gui.Enabled then pcall(rafraichir) end
	end
end)

montrer("rituel")

-- ===================== la cérémonie =====================
-- 4 s : l'écran s'éteint, le nouveau multiplicateur s'inscrit, la lumière revient.
local ceremonieGui = Instance.new("ScreenGui")
ceremonieGui.Name = "RenaissanceCeremonie"
ceremonieGui.ResetOnSpawn = false
ceremonieGui.IgnoreGuiInset = true
ceremonieGui.DisplayOrder = 210
ceremonieGui.Enabled = false
ceremonieGui.Parent = pg

local function grandTexte(parent, taille)
	local t = Instance.new("TextLabel")
	t.BackgroundTransparency = 1
	t.Font = Enum.Font.GothamBlack
	t.TextScaled = true
	t.TextColor3 = PAPIER
	t.Text = ""
	t.TextTransparency = 1
	t.AnchorPoint = Vector2.new(0.5, 0.5)
	t.Size = taille
	t.Parent = parent
	local s = Instance.new("UIStroke")
	s.Color = Color3.fromRGB(20, 14, 30)
	s.Thickness = 3
	s.Parent = t
	return t
end

local noir = Instance.new("Frame")
noir.Size = UDim2.fromScale(1, 1)
noir.BackgroundColor3 = Color3.fromRGB(8, 4, 14)
noir.BackgroundTransparency = 1
noir.BorderSizePixel = 0
noir.Parent = ceremonieGui

local grandTitre = grandTexte(noir, UDim2.fromScale(0.7, 0.16))
grandTitre.Position = UDim2.fromScale(0.5, 0.44)
local sousTitre = grandTexte(noir, UDim2.fromScale(0.6, 0.07))
sousTitre.Position = UDim2.fromScale(0.5, 0.58)

local function jouerCeremonie(bilan)
	ceremonieGui.Enabled = true
	grandTitre.Text = ("RENAISSANCE %d"):format(bilan.R or 1)
	grandTitre.TextColor3 = OR_CLAIR
	sousTitre.Text = ("%s d'argent  ·  +%d jeton(s)%s"):format(
		Config.formaterMult(bilan.mult or 1), bilan.jetons or 0,
		if bilan.deblocage then "  ·  " .. bilan.deblocage.texte else "")
	sousTitre.TextColor3 = PAPIER

	local entree = TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService:Create(noir, entree, { BackgroundTransparency = 0.12 }):Play()
	TweenService:Create(grandTitre, entree, { TextTransparency = 0 }):Play()
	TweenService:Create(sousTitre, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ TextTransparency = 0 }):Play()

	task.delay(2.6, function()
		local sortie = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		TweenService:Create(noir, sortie, { BackgroundTransparency = 1 }):Play()
		TweenService:Create(grandTitre, sortie, { TextTransparency = 1 }):Play()
		TweenService:Create(sousTitre, sortie, { TextTransparency = 1 }):Play()
		task.delay(1.3, function() ceremonieGui.Enabled = false end)
	end)
end

-- L'annonce serveur (R5+) doit se voir panneau fermé : elle a sa propre bannière,
-- posée en haut de l'écran et jamais dans le cadre du panneau.
local banniere = Instance.new("TextLabel")
banniere.Name = "Banniere"
banniere.AnchorPoint = Vector2.new(0.5, 0)
banniere.Position = UDim2.fromScale(0.5, 0.06)
banniere.Size = UDim2.new(0, 520, 0, 44)
banniere.BackgroundColor3 = OR
banniere.BorderSizePixel = 0
banniere.Font = Enum.Font.GothamBold
banniere.TextSize = 16
banniere.TextColor3 = SUR_OR
banniere.TextTruncate = Enum.TextTruncate.AtEnd
banniere.Text = ""
banniere.Visible = false
banniere.Parent = ceremonieGui
do
	local c = Instance.new("UICorner") ; c.CornerRadius = UDim.new(1, 0) ; c.Parent = banniere
	local g = Instance.new("UIGradient")
	g.Rotation = 90
	g.Color = ColorSequence.new(OR_CLAIR, OR)
	g.Parent = banniere
	local s = Instance.new("UIStroke") ; s.Color = OR_PROFOND ; s.Thickness = 2 ; s.Parent = banniere
end

local jetonBanniere = 0
local function annoncer(message)
	jetonBanniere += 1
	local mien = jetonBanniere
	banniere.Text = message
	banniere.Visible = true
	ceremonieGui.Enabled = true
	task.delay(4.5, function()
		if jetonBanniere ~= mien then return end
		banniere.Visible = false
		if noir.BackgroundTransparency >= 1 then ceremonieGui.Enabled = false end
	end)
end

evCeremonie.OnClientEvent:Connect(function(genre, donnees)
	if genre == "debut" then
		jouerCeremonie(donnees or {})
	elseif genre == "annonce" and donnees then
		annoncer(("⭐ %s entre dans sa %dᵉ renaissance."):format(donnees.nom, donnees.R))
	end
end)

-- ===================== la barre du HUD =====================
-- « ⭐ Renaissance R+1 — 62 % » en permanence, à côté du compteur de cash : c'est
-- l'objectif de session (GDD §3.12). Elle est INSÉRÉE DANS la pile du HUD, jamais
-- posée à un offset calculé : la pile est en AutomaticSize, un « -196 » en dur
-- atterrirait au milieu de l'écran sur un téléphone.
--[[ RETIRÉE DE L'ÉCRAN DE JEU (playtest paysage du 06/08/2026).

	Elle occupait la PREMIÈRE ligne de la pile du HUD, donc au-dessus du cash :
	tout le coin haut droit était repoussé d'une rangée de 52 px, et sur un
	téléphone couché ces 52 px sont exactement ce qui sépare la colonne d'icônes
	du bouton de saut. Le joueur n'en veut pas non plus sur PC : la renaissance
	n'a pas à être l'objectif affiché en permanence.

	L'accès reste entier — l'entrée « Rebirth » du menu latéral ouvre le même
	panneau, et la cérémonie comme la bannière R5+ sont intactes. Rien n'est
	supprimé ici : c'est une décision de maquette, `PASTILLE_HUD = true` la
	remet telle quelle. ]]
local PASTILLE_HUD = false

task.spawn(function()
	if not PASTILLE_HUD then return end
	local hud = pg:WaitForChild("HUD", 30)
	local pile = hud and hud:WaitForChild("Pills", 30)
	if not pile then
		warn("[Renaissance] pile du HUD introuvable — barre de renaissance non posée")
		return
	end
	if pile:FindFirstChild("RenaissancePill") then return end

	local barre = Instance.new("TextButton")
	barre.Name = "RenaissancePill"
	barre.LayoutOrder = 0 -- tout en haut de la pile
	barre.Size = UDim2.fromOffset(230, 52)
	barre.BackgroundColor3 = INK
	barre.BackgroundTransparency = 0.15
	barre.BorderSizePixel = 0
	barre.Text = ""
	barre.AutoButtonColor = false
	barre.Parent = pile
	do
		local c = Instance.new("UICorner") ; c.CornerRadius = UDim.new(0, 12) ; c.Parent = barre
		local s = Instance.new("UIStroke") ; s.Color = OR_PROFOND ; s.Thickness = 1.5 ; s.Parent = barre
	end

	-- L'étoile vient du pack d'icônes (ReplicatedStorage.IconesSimulateur.Stars.Star)
	local etoile = Instance.new("ImageLabel")
	etoile.Size = UDim2.fromOffset(28, 28)
	etoile.Position = UDim2.fromOffset(12, 12)
	etoile.BackgroundTransparency = 1
	etoile.Image = "rbxassetid://17368097932"
	etoile.ScaleType = Enum.ScaleType.Fit
	etoile.Parent = barre

	local cuve = Instance.new("Frame")
	cuve.Position = UDim2.fromOffset(48, 12)
	cuve.Size = UDim2.new(1, -62, 0, 28)
	cuve.BackgroundColor3 = Color3.fromRGB(16, 22, 34)
	cuve.BorderSizePixel = 0
	cuve.ClipsDescendants = true
	cuve.Parent = barre
	do local c = Instance.new("UICorner") ; c.CornerRadius = UDim.new(0, 9) ; c.Parent = cuve end

	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0, 1)
	fill.BackgroundColor3 = OR
	fill.BorderSizePixel = 0
	fill.Parent = cuve
	do
		local c = Instance.new("UICorner") ; c.CornerRadius = UDim.new(0, 9) ; c.Parent = fill
		local g = Instance.new("UIGradient")
		g.Rotation = 90
		g.Color = ColorSequence.new(OR_CLAIR, OR_PROFOND)
		g.Parent = fill
	end

	local lib = Instance.new("TextLabel")
	lib.Size = UDim2.fromScale(1, 1)
	lib.BackgroundTransparency = 1
	lib.Font = Enum.Font.GothamBold
	lib.TextSize = 15
	lib.TextColor3 = PAPIER
	lib.Text = "Renaissance 1 — 0 %"
	lib.ZIndex = 3
	lib.Parent = cuve
	do local s = Instance.new("UIStroke") ; s.Color = Color3.fromRGB(12, 10, 18) ; s.Thickness = 2 ; s.Parent = lib end

	barre.MouseButton1Click:Connect(function()
		if gui.Enabled then fermer() else ouvrir() end
	end)

	-- La barre lit les attributs répliqués et les leaderstats : aucun aller-retour
	-- serveur pour un chiffre qui bouge à chaque billet ramassé.
	local dossier = plr:WaitForChild("Renaissance", 30)
	local argent = plr:WaitForChild("leaderstats"):WaitForChild("Argent")

	local function majBarre()
		local R = (dossier and dossier:GetAttribute("Niveau")) or 0
		local cout = (dossier and dossier:GetAttribute("Cout")) or Config.coutSuivant(R)
		local ratio = math.clamp(argent.Value / math.max(cout, 1), 0, 1)
		fill.Size = UDim2.fromScale(ratio, 1)
		lib.Text = if ratio >= 1
			then ("Renaissance %d — PRÊT !"):format(R + 1)
			else ("Renaissance %d — %d %%"):format(R + 1, math.floor(ratio * 100))
	end

	argent.Changed:Connect(majBarre)
	if dossier then
		dossier:GetAttributeChangedSignal("Niveau"):Connect(majBarre)
		dossier:GetAttributeChangedSignal("Cout"):Connect(majBarre)
	end
	majBarre()
end)

-- ===================== le badge du menu =====================
-- La barre du HUD ci-dessus est retirée : il ne restait donc AUCUN signal de
-- renaissance, fenêtre fermée. La pastille sur le bouton Rebirth de la colonne
-- de gauche est PERMANENTE : elle affiche le % d'avancement vers la prochaine
-- renaissance (argent en banque / coût), pour que la progression se voie sans
-- ouvrir la fenêtre. À 100 % elle reprend le code des apps de téléphone : rouge
-- pulsant « ! », l'appel à l'action. Elle vit sur le bouton, jamais dans cette
-- ScreenGui : elle doit se voir fenêtre ÉTEINTE.
task.spawn(function()
	local dossierGui = pg:WaitForChild("Folder", 30)
	local menu = dossierGui and dossierGui:WaitForChild("SideMenu", 30)
	local bouton
	if menu then
		-- Recherche récursive bornée depuis la ScreenGui : sur téléphone en
		-- portrait, SideMenuClient reparente la rangée Rebirth de Bar vers la
		-- bande du haut — seule la ScreenGui est stable.
		local t0 = os.clock()
		repeat
			bouton = menu:FindFirstChild("RebirthButton", true)
			if not bouton then task.wait(0.2) end
		until bouton or os.clock() - t0 > 15
	end
	if not bouton then
		warn("[Renaissance] bouton Rebirth introuvable — badge non posé")
		return
	end

	-- Pastille ovale et non ronde : « 99% » doit y tenir lisiblement.
	local badge = Instance.new("Frame")
	badge.Name = "BadgeRenaissance"
	badge.AnchorPoint = Vector2.new(0.5, 0.5)
	badge.Position = UDim2.fromScale(0.8, 0.08)
	badge.Size = UDim2.fromScale(0.62, 0.34)
	badge.BackgroundColor3 = INK
	badge.BorderSizePixel = 0
	badge.ZIndex = 10
	badge.Parent = bouton
	do
		local uc = Instance.new("UICorner") ; uc.CornerRadius = UDim.new(1, 0) ; uc.Parent = badge
		local s = Instance.new("UIStroke") ; s.Color = PAPIER ; s.Thickness = 2 ; s.Parent = badge
	end

	local point = Instance.new("TextLabel")
	point.Size = UDim2.fromScale(0.86, 0.82)
	point.AnchorPoint = Vector2.new(0.5, 0.5)
	point.Position = UDim2.fromScale(0.5, 0.5)
	point.BackgroundTransparency = 1
	point.Font = Enum.Font.GothamBlack
	point.TextScaled = true
	point.Text = "0%"
	point.TextColor3 = PAPIER
	point.ZIndex = 11
	point.Parent = badge

	-- le petit battement qui attire l'œil sans écrire un mot — réservé au 100 %,
	-- une pastille qui pulse en permanence ne signalerait plus rien
	local pouls = Instance.new("UIScale")
	pouls.Parent = badge
	local battement = TweenService:Create(pouls,
		TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true),
		{ Scale = 1.18 })

	-- Même lecture que la barre retirée : attributs répliqués + leaderstats,
	-- aucun aller-retour serveur pour un seuil qui bouge à chaque billet ramassé.
	local dossier = plr:WaitForChild("Renaissance", 30)
	local argent = plr:WaitForChild("leaderstats"):WaitForChild("Argent")

	local pret = false
	local function majBadge()
		local R = (dossier and dossier:GetAttribute("Niveau")) or 0
		local cout = (dossier and dossier:GetAttribute("Cout")) or Config.coutSuivant(R)
		local ratio = argent.Value / math.max(cout, 1)
		if ratio >= 1 then
			if not pret then
				pret = true
				point.Text = "!"
				badge.BackgroundColor3 = Color3.fromRGB(235, 57, 57)
				battement:Play()
			end
		else
			if pret then
				pret = false
				badge.BackgroundColor3 = INK
				battement:Cancel()
				pouls.Scale = 1
			end
			point.Text = ("%d%%"):format(math.floor(ratio * 100))
		end
	end

	argent.Changed:Connect(majBadge)
	if dossier then
		dossier:GetAttributeChangedSignal("Niveau"):Connect(majBadge)
		dossier:GetAttributeChangedSignal("Cout"):Connect(majBadge)
	end
	majBadge()
end)

print("[Renaissance] panneau prêt — 2 pages, RENAÎTRE en un appui, badge % de progression sur le bouton Rebirth")
