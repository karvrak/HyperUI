--------------------------------------------------------------------
-- EchangeGUI — genere par HyperUI depuis ui.json
-- NE PAS EDITER A LA MAIN : modifier ui.json puis relancer build.mjs.
-- A executer dans la barre de commande de Roblox Studio, ou via run_code (MCP).
-- Reexecutable sans risque : remplace la ScreenGui existante du meme nom.
--------------------------------------------------------------------

local CONFIG = {
	PARENT = game:GetService("StarterGui"),  -- StarterGui (defaut) ; ou un PlayerGui pour tester en Play
	REPLACE_EXISTING = true,
}

local GUI_NAME = "EchangeGUI"

if CONFIG.REPLACE_EXISTING then
	local old = CONFIG.PARENT:FindFirstChild(GUI_NAME)
	if old then old:Destroy() end
end

local gui = Instance.new("ScreenGui")
gui.Name = GUI_NAME
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.DisplayOrder = 100
gui.Enabled = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local N = {}  -- une table d'instances plutot que 200+ locals (plafond Luau)

	N[1] = Instance.new("Frame")
	N[1].Name = "Root"
	N[1].Size = UDim2.new(1, 0, 1, 0)
	N[1].BackgroundTransparency = 1
	N[1].BorderSizePixel = 0
	N[1].Parent = gui
	N[2] = Instance.new("TextButton")
	N[2].Name = "Scrim"
	N[2].Size = UDim2.new(1, 0, 1, 0)
	N[2].BackgroundTransparency = 1
	N[2].BorderSizePixel = 0
	N[2].ZIndex = 1
	N[2].AutoButtonColor = false
	N[2].Text = ""
	N[2].Parent = N[1]
	N[3] = Instance.new("Frame")
	N[3].Name = "Window"
	N[3].Size = UDim2.new(0.78, 0, 0.9, 0)
	N[3].Position = UDim2.new(0.5, 0, 0.53, 0)
	N[3].AnchorPoint = Vector2.new(0.5, 0.5)
	N[3].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[3].BorderSizePixel = 0
	N[3].Active = true
	N[3].ZIndex = 2
	N[3].Parent = N[1]
	N[3]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-44,0.88,0],\"position\":[0.5,0,0.5,0]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 28) m.Parent = N[3] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 4 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[3] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 178, 98)), ColorSequenceKeypoint.new(1, Color3.fromRGB(176, 96, 36))}) m.Rotation = 45 m.Parent = N[3] end
	do local m = Instance.new("UISizeConstraint") m.MinSize = Vector2.new(300, 340) m.MaxSize = Vector2.new(960, 600) m.Parent = N[3] end
	N[4] = Instance.new("ImageLabel")
	N[4].Name = "Studs"
	N[4].Size = UDim2.new(1, 0, 1, 0)
	N[4].BackgroundTransparency = 1
	N[4].BorderSizePixel = 0
	N[4].ZIndex = 0
	N[4].Image = "rbxassetid://6927295847"
	N[4].ScaleType = Enum.ScaleType.Tile
	N[4].ImageTransparency = 0.86
	N[4].TileSize = UDim2.new(0, 56, 0, 56)
	N[4].Parent = N[3]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 28) m.Parent = N[4] end
	N[5] = Instance.new("TextLabel")
	N[5].Name = "Titre"
	N[5].Size = UDim2.new(1, -130, 0, 44)
	N[5].Position = UDim2.new(0, 24, 0, 14)
	N[5].AnchorPoint = Vector2.new(0, 1)
	N[5].BackgroundTransparency = 1
	N[5].BorderSizePixel = 0
	N[5].ZIndex = 6
	N[5].Text = "ÉCHANGER"
	N[5].Font = Enum.Font.LuckiestGuy
	N[5].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[5].TextScaled = true
	N[5].TextXAlignment = Enum.TextXAlignment.Left
	N[5].TextYAlignment = Enum.TextYAlignment.Center
	N[5].Parent = N[3]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[5] end
	N[6] = Instance.new("ImageButton")
	N[6].Name = "Close"
	N[6].Size = UDim2.new(0, 54, 0, 54)
	N[6].Position = UDim2.new(1, -12, 0, 6)
	N[6].AnchorPoint = Vector2.new(0.5, 0.5)
	N[6].BackgroundTransparency = 1
	N[6].BorderSizePixel = 0
	N[6].ZIndex = 6
	N[6].Image = ""
	N[6].Parent = N[3]
	N[7] = Instance.new("ImageLabel")
	N[7].Name = "Ico"
	N[7].Size = UDim2.new(1, 0, 1, 0)
	N[7].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[7].AnchorPoint = Vector2.new(0.5, 0.5)
	N[7].BackgroundTransparency = 1
	N[7].BorderSizePixel = 0
	N[7].ZIndex = 2
	N[7].Image = "rbxassetid://17368208554"
	N[7].ScaleType = Enum.ScaleType.Fit
	N[7].Parent = N[6]
	N[8] = Instance.new("Frame")
	N[8].Name = "ViewList"
	N[8].Size = UDim2.new(1, -48, 1, -62)
	N[8].Position = UDim2.new(0.5, 0, 0, 46)
	N[8].AnchorPoint = Vector2.new(0.5, 0)
	N[8].BackgroundTransparency = 1
	N[8].BorderSizePixel = 0
	N[8].Parent = N[3]
	N[9] = Instance.new("Frame")
	N[9].Name = "SearchBloc"
	N[9].Size = UDim2.new(1, 0, 0, 44)
	N[9].BackgroundTransparency = 1
	N[9].BorderSizePixel = 0
	N[9].Parent = N[8]
	N[10] = Instance.new("TextBox")
	N[10].Name = "SearchBox"
	N[10].Size = UDim2.new(1, 0, 1, 0)
	N[10].BackgroundColor3 = Color3.fromRGB(112, 60, 22)
	N[10].BorderSizePixel = 0
	N[10].Text = ""
	N[10].PlaceholderText = "Chercher un joueur…"
	N[10].Font = Enum.Font.GothamBold
	N[10].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[10].TextSize = 15
	N[10].TextXAlignment = Enum.TextXAlignment.Left
	N[10].TextYAlignment = Enum.TextYAlignment.Center
	N[10].Parent = N[9]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[10] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[10] end
	do local m = Instance.new("UIPadding") m.PaddingTop = UDim.new(0,0) m.PaddingRight = UDim.new(0,16) m.PaddingBottom = UDim.new(0,0) m.PaddingLeft = UDim.new(0,46) m.Parent = N[10] end
	N[11] = Instance.new("ImageLabel")
	N[11].Name = "Loupe"
	N[11].Size = UDim2.new(0, 22, 0, 22)
	N[11].Position = UDim2.new(0, 15, 0.5, 0)
	N[11].AnchorPoint = Vector2.new(0, 0.5)
	N[11].BackgroundTransparency = 1
	N[11].BorderSizePixel = 0
	N[11].ZIndex = 3
	N[11].Image = "rbxassetid://15402908284"
	N[11].ScaleType = Enum.ScaleType.Fit
	N[11].Parent = N[9]
	N[12] = Instance.new("TextLabel")
	N[12].Name = "Empty"
	N[12].Size = UDim2.new(1, -40, 0, 60)
	N[12].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[12].AnchorPoint = Vector2.new(0.5, 0.5)
	N[12].BackgroundTransparency = 1
	N[12].BorderSizePixel = 0
	N[12].Text = "Personne d'autre sur le serveur.\nReviens quand un ami est là !"
	N[12].Font = Enum.Font.GothamBold
	N[12].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[12].TextSize = 16
	N[12].TextWrapped = true
	N[12].TextYAlignment = Enum.TextYAlignment.Center
	N[12].Parent = N[8]
	N[13] = Instance.new("ScrollingFrame")
	N[13].Name = "Players"
	N[13].Size = UDim2.new(1, 0, 1, -56)
	N[13].Position = UDim2.new(0, 0, 0, 56)
	N[13].BackgroundTransparency = 1
	N[13].BorderSizePixel = 0
	N[13].CanvasSize = UDim2.new(0, 0, 0, 0)
	N[13].ScrollBarThickness = 0
	N[13].AutomaticCanvasSize = Enum.AutomaticSize.Y
	N[13].Parent = N[8]
	do local m = Instance.new("UIPadding") m.PaddingTop = UDim.new(0,6) m.PaddingRight = UDim.new(0,4) m.PaddingBottom = UDim.new(0,6) m.PaddingLeft = UDim.new(0,4) m.Parent = N[13] end
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Vertical m.Padding = UDim.new(0, 10) m.HorizontalAlignment = Enum.HorizontalAlignment.Center m.VerticalAlignment = Enum.VerticalAlignment.Top m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[13] end
	N[14] = Instance.new("TextButton")
	N[14].Name = "PlayerTemplate"
	N[14].Size = UDim2.new(1, -8, 0, 62)
	N[14].BackgroundColor3 = Color3.fromRGB(232, 152, 74)
	N[14].BorderSizePixel = 0
	N[14].Visible = false
	N[14].AutoButtonColor = false
	N[14].Text = ""
	N[14].Parent = N[13]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[14] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(146, 78, 28) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[14] end
	N[15] = Instance.new("ImageLabel")
	N[15].Name = "Avatar"
	N[15].Size = UDim2.new(0, 46, 0, 46)
	N[15].Position = UDim2.new(0, 10, 0.5, 0)
	N[15].AnchorPoint = Vector2.new(0, 0.5)
	N[15].BackgroundColor3 = Color3.fromRGB(112, 60, 22)
	N[15].BorderSizePixel = 0
	N[15].Image = ""
	N[15].ScaleType = Enum.ScaleType.Fit
	N[15].Parent = N[14]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[15] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[15] end
	N[16] = Instance.new("TextLabel")
	N[16].Name = "Nom"
	N[16].Size = UDim2.new(1, -232, 1, 0)
	N[16].Position = UDim2.new(0, 68, 0, 0)
	N[16].BackgroundTransparency = 1
	N[16].BorderSizePixel = 0
	N[16].Text = "Joueur"
	N[16].Font = Enum.Font.GothamBold
	N[16].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[16].TextSize = 16
	N[16].TextWrapped = false
	N[16].TextTruncate = Enum.TextTruncate.AtEnd
	N[16].TextXAlignment = Enum.TextXAlignment.Left
	N[16].TextYAlignment = Enum.TextYAlignment.Center
	N[16].Parent = N[14]
	N[17] = Instance.new("TextButton")
	N[17].Name = "InviteBtn"
	N[17].Size = UDim2.new(0, 142, 0, 42)
	N[17].Position = UDim2.new(1, -10, 0.5, 0)
	N[17].AnchorPoint = Vector2.new(1, 0.5)
	N[17].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[17].BorderSizePixel = 0
	N[17].Text = "ÉCHANGER"
	N[17].Font = Enum.Font.LuckiestGuy
	N[17].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[17].TextSize = 15
	N[17].TextStrokeColor3 = Color3.fromRGB(140, 88, 24)
	N[17].TextStrokeTransparency = 0
	N[17].Parent = N[14]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[17] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[17] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[17] end
	N[18] = Instance.new("Frame")
	N[18].Name = "Gloss"
	N[18].Size = UDim2.new(1, 0, 0.5, 0)
	N[18].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[18].BorderSizePixel = 0
	N[18].Parent = N[17]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[18] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[18] end
	N[19] = Instance.new("Frame")
	N[19].Name = "ViewSession"
	N[19].Size = UDim2.new(1, -48, 1, -62)
	N[19].Position = UDim2.new(0.5, 0, 0, 46)
	N[19].AnchorPoint = Vector2.new(0.5, 0)
	N[19].BackgroundTransparency = 1
	N[19].BorderSizePixel = 0
	N[19].Visible = false
	N[19].Parent = N[3]
	N[20] = Instance.new("Frame")
	N[20].Name = "ColYou"
	N[20].Size = UDim2.new(0.5, -6, 1, -80)
	N[20].BackgroundTransparency = 1
	N[20].BorderSizePixel = 0
	N[20].Parent = N[19]
	N[20]:SetAttribute("HResV", "{\"portrait\":{\"size\":[0.5,-6,1,-140]}}")
	N[21] = Instance.new("TextLabel")
	N[21].Name = "Head"
	N[21].Size = UDim2.new(1, -4, 0, 26)
	N[21].Position = UDim2.new(0, 2, 0, 0)
	N[21].BackgroundTransparency = 1
	N[21].BorderSizePixel = 0
	N[21].Text = "TON OFFRE"
	N[21].Font = Enum.Font.LuckiestGuy
	N[21].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[21].TextSize = 16
	N[21].TextWrapped = false
	N[21].TextTruncate = Enum.TextTruncate.AtEnd
	N[21].TextXAlignment = Enum.TextXAlignment.Left
	N[21].TextYAlignment = Enum.TextYAlignment.Center
	N[21].Parent = N[20]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[21] end
	N[22] = Instance.new("ScrollingFrame")
	N[22].Name = "Offer"
	N[22].Size = UDim2.new(1, 0, 1, -28)
	N[22].Position = UDim2.new(0, 0, 0, 28)
	N[22].BackgroundColor3 = Color3.fromRGB(112, 60, 22)
	N[22].BorderSizePixel = 0
	N[22].CanvasSize = UDim2.new(0, 0, 0, 0)
	N[22].ScrollBarThickness = 0
	N[22].AutomaticCanvasSize = Enum.AutomaticSize.Y
	N[22].Parent = N[20]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[22] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(52, 190, 130) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[22] end
	do local m = Instance.new("UIPadding") m.PaddingTop = UDim.new(0,6) m.PaddingRight = UDim.new(0,6) m.PaddingBottom = UDim.new(0,6) m.PaddingLeft = UDim.new(0,6) m.Parent = N[22] end
	do local m = Instance.new("UIGridLayout") m.CellSize = UDim2.new(0, 112, 0, 128) m.CellPadding = UDim2.new(0, 8, 0, 8) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.SortOrder = Enum.SortOrder.LayoutOrder m.FillDirection = Enum.FillDirection.Horizontal m.Parent = N[22] end
	N[23] = Instance.new("TextButton")
	N[23].Name = "OfferCardTemplate"
	N[23].Size = UDim2.new(0, 112, 0, 128)
	N[23].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[23].BorderSizePixel = 0
	N[23].Visible = false
	N[23].ClipsDescendants = true
	N[23].Text = ""
	N[23].Parent = N[22]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[23] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(128, 141, 160) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[23] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 178, 98)), ColorSequenceKeypoint.new(1, Color3.fromRGB(228, 142, 64))}) m.Rotation = 45 m.Parent = N[23] end
	N[24] = Instance.new("Frame")
	N[24].Name = "Bubble"
	N[24].Size = UDim2.new(1, 0, 1, 0)
	N[24].BackgroundTransparency = 1
	N[24].BorderSizePixel = 0
	N[24].ZIndex = 1
	N[24].Parent = N[23]
	N[25] = Instance.new("TextLabel")
	N[25].Name = "Emoji"
	N[25].Size = UDim2.new(0.56, 0, 0.56, 0)
	N[25].Position = UDim2.new(0.5, 0, 0.36, 0)
	N[25].AnchorPoint = Vector2.new(0.5, 0.5)
	N[25].BackgroundTransparency = 1
	N[25].BorderSizePixel = 0
	N[25].Text = ""
	N[25].Font = Enum.Font.GothamBold
	N[25].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[25].TextSize = 26
	N[25].TextYAlignment = Enum.TextYAlignment.Center
	N[25].Parent = N[24]
	N[26] = Instance.new("Frame")
	N[26].Name = "VoileBas"
	N[26].Size = UDim2.new(1, 0, 0, 54)
	N[26].Position = UDim2.new(0, 0, 1, 0)
	N[26].AnchorPoint = Vector2.new(0, 1)
	N[26].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[26].BorderSizePixel = 0
	N[26].ZIndex = 2
	N[26].Parent = N[23]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[26] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.45)}) m.Parent = N[26] end
	N[27] = Instance.new("TextLabel")
	N[27].Name = "Nom"
	N[27].Size = UDim2.new(1, -10, 0, 15)
	N[27].Position = UDim2.new(0.5, 0, 1, -36)
	N[27].AnchorPoint = Vector2.new(0.5, 1)
	N[27].BackgroundTransparency = 1
	N[27].BorderSizePixel = 0
	N[27].ZIndex = 4
	N[27].Text = "Monstre"
	N[27].Font = Enum.Font.GothamBold
	N[27].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[27].TextSize = 12
	N[27].TextWrapped = false
	N[27].TextTruncate = Enum.TextTruncate.AtEnd
	N[27].TextYAlignment = Enum.TextYAlignment.Center
	N[27].Parent = N[23]
	N[28] = Instance.new("TextLabel")
	N[28].Name = "Sub"
	N[28].Size = UDim2.new(1, -10, 0, 13)
	N[28].Position = UDim2.new(0.5, 0, 1, -22)
	N[28].AnchorPoint = Vector2.new(0.5, 1)
	N[28].BackgroundTransparency = 1
	N[28].BorderSizePixel = 0
	N[28].ZIndex = 4
	N[28].Text = ""
	N[28].Font = Enum.Font.GothamBold
	N[28].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[28].TextSize = 11
	N[28].TextWrapped = false
	N[28].TextTruncate = Enum.TextTruncate.AtEnd
	N[28].TextYAlignment = Enum.TextYAlignment.Center
	N[28].Parent = N[23]
	N[29] = Instance.new("TextLabel")
	N[29].Name = "Tag"
	N[29].Size = UDim2.new(1, -10, 0, 13)
	N[29].Position = UDim2.new(0.5, 0, 1, -7)
	N[29].AnchorPoint = Vector2.new(0.5, 1)
	N[29].BackgroundTransparency = 1
	N[29].BorderSizePixel = 0
	N[29].ZIndex = 4
	N[29].Text = ""
	N[29].Font = Enum.Font.GothamBold
	N[29].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[29].TextSize = 11
	N[29].TextWrapped = false
	N[29].TextTruncate = Enum.TextTruncate.AtEnd
	N[29].TextYAlignment = Enum.TextYAlignment.Center
	N[29].Parent = N[23]
	N[30] = Instance.new("Frame")
	N[30].Name = "Count"
	N[30].Size = UDim2.new(0, 34, 0, 18)
	N[30].Position = UDim2.new(1, -6, 0, 6)
	N[30].AnchorPoint = Vector2.new(1, 0)
	N[30].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[30].BorderSizePixel = 0
	N[30].Visible = false
	N[30].ZIndex = 4
	N[30].Parent = N[23]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[30] end
	N[31] = Instance.new("TextLabel")
	N[31].Name = "Text"
	N[31].Size = UDim2.new(1, 0, 1, 0)
	N[31].BackgroundTransparency = 1
	N[31].BorderSizePixel = 0
	N[31].Text = "x1"
	N[31].Font = Enum.Font.GothamBold
	N[31].TextColor3 = Color3.fromRGB(255, 216, 130)
	N[31].TextSize = 11
	N[31].TextYAlignment = Enum.TextYAlignment.Center
	N[31].Parent = N[30]
	N[32] = Instance.new("Frame")
	N[32].Name = "ColThem"
	N[32].Size = UDim2.new(0.5, -6, 1, -80)
	N[32].Position = UDim2.new(1, 0, 0, 0)
	N[32].AnchorPoint = Vector2.new(1, 0)
	N[32].BackgroundTransparency = 1
	N[32].BorderSizePixel = 0
	N[32].Parent = N[19]
	N[32]:SetAttribute("HResV", "{\"portrait\":{\"size\":[0.5,-6,1,-140]}}")
	N[33] = Instance.new("TextLabel")
	N[33].Name = "Head"
	N[33].Size = UDim2.new(1, -4, 0, 26)
	N[33].Position = UDim2.new(0, 2, 0, 0)
	N[33].BackgroundTransparency = 1
	N[33].BorderSizePixel = 0
	N[33].Text = "SON OFFRE"
	N[33].Font = Enum.Font.LuckiestGuy
	N[33].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[33].TextSize = 16
	N[33].TextWrapped = false
	N[33].TextTruncate = Enum.TextTruncate.AtEnd
	N[33].TextXAlignment = Enum.TextXAlignment.Left
	N[33].TextYAlignment = Enum.TextYAlignment.Center
	N[33].Parent = N[32]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[33] end
	N[34] = Instance.new("ScrollingFrame")
	N[34].Name = "Offer"
	N[34].Size = UDim2.new(1, 0, 1, -28)
	N[34].Position = UDim2.new(0, 0, 0, 28)
	N[34].BackgroundColor3 = Color3.fromRGB(112, 60, 22)
	N[34].BorderSizePixel = 0
	N[34].CanvasSize = UDim2.new(0, 0, 0, 0)
	N[34].ScrollBarThickness = 0
	N[34].AutomaticCanvasSize = Enum.AutomaticSize.Y
	N[34].Parent = N[32]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[34] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[34] end
	do local m = Instance.new("UIPadding") m.PaddingTop = UDim.new(0,6) m.PaddingRight = UDim.new(0,6) m.PaddingBottom = UDim.new(0,6) m.PaddingLeft = UDim.new(0,6) m.Parent = N[34] end
	do local m = Instance.new("UIGridLayout") m.CellSize = UDim2.new(0, 112, 0, 128) m.CellPadding = UDim2.new(0, 8, 0, 8) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.SortOrder = Enum.SortOrder.LayoutOrder m.FillDirection = Enum.FillDirection.Horizontal m.Parent = N[34] end
	N[35] = Instance.new("TextLabel")
	N[35].Name = "Status"
	N[35].Size = UDim2.new(1, 0, 0, 16)
	N[35].Position = UDim2.new(0, 0, 1, -56)
	N[35].AnchorPoint = Vector2.new(0, 1)
	N[35].BackgroundTransparency = 1
	N[35].BorderSizePixel = 0
	N[35].Text = "Compose ton offre, puis clique PRÊT."
	N[35].Font = Enum.Font.GothamBold
	N[35].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[35].TextSize = 14
	N[35].TextWrapped = false
	N[35].TextTruncate = Enum.TextTruncate.AtEnd
	N[35].TextXAlignment = Enum.TextXAlignment.Left
	N[35].TextYAlignment = Enum.TextYAlignment.Center
	N[35].Parent = N[19]
	N[35]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0,20],\"position\":[0,0,1,-112]}}")
	N[36] = Instance.new("TextButton")
	N[36].Name = "AddBtn"
	N[36].Size = UDim2.new(0.36, -6, 0, 46)
	N[36].Position = UDim2.new(0, 0, 1, 0)
	N[36].AnchorPoint = Vector2.new(0, 1)
	N[36].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[36].BorderSizePixel = 0
	N[36].Text = "+  AJOUTER UN OBJET"
	N[36].Font = Enum.Font.LuckiestGuy
	N[36].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[36].TextSize = 14
	N[36].TextTruncate = Enum.TextTruncate.AtEnd
	N[36].Parent = N[19]
	N[36]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0,42],\"position\":[0,0,1,-62]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[36] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[36] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 170, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 108, 190))}) m.Rotation = 90 m.Parent = N[36] end
	N[37] = Instance.new("Frame")
	N[37].Name = "Gloss"
	N[37].Size = UDim2.new(1, 0, 0.5, 0)
	N[37].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[37].BorderSizePixel = 0
	N[37].Parent = N[36]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[37] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[37] end
	N[38] = Instance.new("TextButton")
	N[38].Name = "ReadyBtn"
	N[38].Size = UDim2.new(0.31, -6, 0, 46)
	N[38].Position = UDim2.new(0.38, 0, 1, 0)
	N[38].AnchorPoint = Vector2.new(0, 1)
	N[38].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[38].BorderSizePixel = 0
	N[38].Text = "PRÊT"
	N[38].Font = Enum.Font.LuckiestGuy
	N[38].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[38].TextSize = 17
	N[38].TextStrokeColor3 = Color3.fromRGB(140, 88, 24)
	N[38].TextStrokeTransparency = 0
	N[38].Parent = N[19]
	N[38]:SetAttribute("HResV", "{\"portrait\":{\"size\":[0.5,-6,0,50],\"position\":[0,0,1,0]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[38] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[38] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[38] end
	N[39] = Instance.new("Frame")
	N[39].Name = "Gloss"
	N[39].Size = UDim2.new(1, 0, 0.5, 0)
	N[39].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[39].BorderSizePixel = 0
	N[39].Parent = N[38]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[39] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[39] end
	N[40] = Instance.new("TextButton")
	N[40].Name = "ConfirmBtn"
	N[40].Size = UDim2.new(0.31, -6, 0, 46)
	N[40].Position = UDim2.new(1, 0, 1, 0)
	N[40].AnchorPoint = Vector2.new(1, 1)
	N[40].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[40].BorderSizePixel = 0
	N[40].Text = "CONFIRMER"
	N[40].Font = Enum.Font.LuckiestGuy
	N[40].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[40].TextSize = 17
	N[40].Parent = N[19]
	N[40]:SetAttribute("HResV", "{\"portrait\":{\"size\":[0.5,-6,0,50]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[40] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[40] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 190, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 150, 100))}) m.Rotation = 90 m.Parent = N[40] end
	N[41] = Instance.new("Frame")
	N[41].Name = "Gloss"
	N[41].Size = UDim2.new(1, 0, 0.5, 0)
	N[41].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[41].BorderSizePixel = 0
	N[41].Parent = N[40]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[41] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[41] end
	N[42] = Instance.new("Frame")
	N[42].Name = "ViewPicker"
	N[42].Size = UDim2.new(1, -48, 1, -62)
	N[42].Position = UDim2.new(0.5, 0, 0, 46)
	N[42].AnchorPoint = Vector2.new(0.5, 0)
	N[42].BackgroundTransparency = 1
	N[42].BorderSizePixel = 0
	N[42].Visible = false
	N[42].Parent = N[3]
	N[43] = Instance.new("Frame")
	N[43].Name = "Tabs"
	N[43].Size = UDim2.new(1, -142, 0, 40)
	N[43].BackgroundTransparency = 1
	N[43].BorderSizePixel = 0
	N[43].Parent = N[42]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[43] end
	N[44] = Instance.new("TextButton")
	N[44].Name = "TabCreatures"
	N[44].Size = UDim2.new(0.31, 0, 1, 0)
	N[44].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[44].BorderSizePixel = 0
	N[44].LayoutOrder = 1
	N[44].Text = "Monstres"
	N[44].Font = Enum.Font.GothamBold
	N[44].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[44].TextSize = 13
	N[44].TextWrapped = false
	N[44].TextTruncate = Enum.TextTruncate.AtEnd
	N[44].Parent = N[43]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[44] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[44] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 196, 92)), ColorSequenceKeypoint.new(1, Color3.fromRGB(222, 116, 30))}) m.Rotation = 90 m.Parent = N[44] end
	N[45] = Instance.new("TextButton")
	N[45].Name = "TabEggs"
	N[45].Size = UDim2.new(0.31, 0, 1, 0)
	N[45].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[45].BorderSizePixel = 0
	N[45].LayoutOrder = 2
	N[45].Text = "Œufs"
	N[45].Font = Enum.Font.GothamBold
	N[45].TextColor3 = Color3.fromRGB(234, 198, 158)
	N[45].TextSize = 13
	N[45].TextWrapped = false
	N[45].TextTruncate = Enum.TextTruncate.AtEnd
	N[45].Parent = N[43]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[45] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[45] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(112, 60, 22)), ColorSequenceKeypoint.new(1, Color3.fromRGB(112, 60, 22))}) m.Rotation = 90 m.Parent = N[45] end
	N[46] = Instance.new("TextButton")
	N[46].Name = "TabEssences"
	N[46].Size = UDim2.new(0.31, 0, 1, 0)
	N[46].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[46].BorderSizePixel = 0
	N[46].LayoutOrder = 3
	N[46].Text = "Essences"
	N[46].Font = Enum.Font.GothamBold
	N[46].TextColor3 = Color3.fromRGB(234, 198, 158)
	N[46].TextSize = 13
	N[46].TextWrapped = false
	N[46].TextTruncate = Enum.TextTruncate.AtEnd
	N[46].Parent = N[43]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[46] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[46] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(112, 60, 22)), ColorSequenceKeypoint.new(1, Color3.fromRGB(112, 60, 22))}) m.Rotation = 90 m.Parent = N[46] end
	N[47] = Instance.new("TextButton")
	N[47].Name = "BackBtn"
	N[47].Size = UDim2.new(0, 130, 0, 40)
	N[47].Position = UDim2.new(1, 0, 0, 0)
	N[47].AnchorPoint = Vector2.new(1, 0)
	N[47].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[47].BorderSizePixel = 0
	N[47].Text = "RETOUR"
	N[47].Font = Enum.Font.LuckiestGuy
	N[47].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[47].TextSize = 14
	N[47].TextStrokeColor3 = Color3.fromRGB(28, 58, 30)
	N[47].TextStrokeTransparency = 0
	N[47].Parent = N[42]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[47] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[47] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(196, 116, 50)), ColorSequenceKeypoint.new(1, Color3.fromRGB(156, 86, 32))}) m.Rotation = 90 m.Parent = N[47] end
	N[48] = Instance.new("TextLabel")
	N[48].Name = "Empty"
	N[48].Size = UDim2.new(1, -40, 0, 40)
	N[48].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[48].AnchorPoint = Vector2.new(0.5, 0.5)
	N[48].BackgroundTransparency = 1
	N[48].BorderSizePixel = 0
	N[48].Text = "Aucun monstre libre à échanger."
	N[48].Font = Enum.Font.GothamBold
	N[48].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[48].TextSize = 15
	N[48].TextWrapped = true
	N[48].TextYAlignment = Enum.TextYAlignment.Center
	N[48].Parent = N[42]
	N[49] = Instance.new("ScrollingFrame")
	N[49].Name = "Stock"
	N[49].Size = UDim2.new(1, 0, 1, -52)
	N[49].Position = UDim2.new(0, 0, 0, 52)
	N[49].BackgroundTransparency = 1
	N[49].BorderSizePixel = 0
	N[49].CanvasSize = UDim2.new(0, 0, 0, 0)
	N[49].ScrollBarThickness = 0
	N[49].AutomaticCanvasSize = Enum.AutomaticSize.Y
	N[49].Parent = N[42]
	do local m = Instance.new("UIPadding") m.PaddingTop = UDim.new(0,6) m.PaddingRight = UDim.new(0,6) m.PaddingBottom = UDim.new(0,6) m.PaddingLeft = UDim.new(0,6) m.Parent = N[49] end
	do local m = Instance.new("UIGridLayout") m.CellSize = UDim2.new(0, 112, 0, 128) m.CellPadding = UDim2.new(0, 10, 0, 10) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.SortOrder = Enum.SortOrder.LayoutOrder m.FillDirection = Enum.FillDirection.Horizontal m.Parent = N[49] end
	N[50] = Instance.new("TextButton")
	N[50].Name = "StockCardTemplate"
	N[50].Size = UDim2.new(0, 112, 0, 128)
	N[50].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[50].BorderSizePixel = 0
	N[50].Visible = false
	N[50].ClipsDescendants = true
	N[50].Text = ""
	N[50].Parent = N[49]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[50] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(128, 141, 160) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[50] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 178, 98)), ColorSequenceKeypoint.new(1, Color3.fromRGB(228, 142, 64))}) m.Rotation = 45 m.Parent = N[50] end
	N[51] = Instance.new("Frame")
	N[51].Name = "Bubble"
	N[51].Size = UDim2.new(1, 0, 1, 0)
	N[51].BackgroundTransparency = 1
	N[51].BorderSizePixel = 0
	N[51].ZIndex = 1
	N[51].Parent = N[50]
	N[52] = Instance.new("TextLabel")
	N[52].Name = "Emoji"
	N[52].Size = UDim2.new(0.56, 0, 0.56, 0)
	N[52].Position = UDim2.new(0.5, 0, 0.36, 0)
	N[52].AnchorPoint = Vector2.new(0.5, 0.5)
	N[52].BackgroundTransparency = 1
	N[52].BorderSizePixel = 0
	N[52].Text = ""
	N[52].Font = Enum.Font.GothamBold
	N[52].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[52].TextSize = 26
	N[52].TextYAlignment = Enum.TextYAlignment.Center
	N[52].Parent = N[51]
	N[53] = Instance.new("Frame")
	N[53].Name = "VoileBas"
	N[53].Size = UDim2.new(1, 0, 0, 54)
	N[53].Position = UDim2.new(0, 0, 1, 0)
	N[53].AnchorPoint = Vector2.new(0, 1)
	N[53].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[53].BorderSizePixel = 0
	N[53].ZIndex = 2
	N[53].Parent = N[50]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[53] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.45)}) m.Parent = N[53] end
	N[54] = Instance.new("TextLabel")
	N[54].Name = "Nom"
	N[54].Size = UDim2.new(1, -10, 0, 15)
	N[54].Position = UDim2.new(0.5, 0, 1, -36)
	N[54].AnchorPoint = Vector2.new(0.5, 1)
	N[54].BackgroundTransparency = 1
	N[54].BorderSizePixel = 0
	N[54].ZIndex = 4
	N[54].Text = "Œuf"
	N[54].Font = Enum.Font.GothamBold
	N[54].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[54].TextSize = 12
	N[54].TextWrapped = false
	N[54].TextTruncate = Enum.TextTruncate.AtEnd
	N[54].TextYAlignment = Enum.TextYAlignment.Center
	N[54].Parent = N[50]
	N[55] = Instance.new("TextLabel")
	N[55].Name = "Sub"
	N[55].Size = UDim2.new(1, -10, 0, 13)
	N[55].Position = UDim2.new(0.5, 0, 1, -22)
	N[55].AnchorPoint = Vector2.new(0.5, 1)
	N[55].BackgroundTransparency = 1
	N[55].BorderSizePixel = 0
	N[55].ZIndex = 4
	N[55].Text = ""
	N[55].Font = Enum.Font.GothamBold
	N[55].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[55].TextSize = 11
	N[55].TextWrapped = false
	N[55].TextTruncate = Enum.TextTruncate.AtEnd
	N[55].TextYAlignment = Enum.TextYAlignment.Center
	N[55].Parent = N[50]
	N[56] = Instance.new("TextLabel")
	N[56].Name = "Tag"
	N[56].Size = UDim2.new(1, -10, 0, 13)
	N[56].Position = UDim2.new(0.5, 0, 1, -7)
	N[56].AnchorPoint = Vector2.new(0.5, 1)
	N[56].BackgroundTransparency = 1
	N[56].BorderSizePixel = 0
	N[56].ZIndex = 4
	N[56].Text = ""
	N[56].Font = Enum.Font.GothamBold
	N[56].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[56].TextSize = 11
	N[56].TextWrapped = false
	N[56].TextTruncate = Enum.TextTruncate.AtEnd
	N[56].TextYAlignment = Enum.TextYAlignment.Center
	N[56].Parent = N[50]
	N[57] = Instance.new("Frame")
	N[57].Name = "Count"
	N[57].Size = UDim2.new(0, 34, 0, 18)
	N[57].Position = UDim2.new(1, -6, 0, 6)
	N[57].AnchorPoint = Vector2.new(1, 0)
	N[57].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[57].BorderSizePixel = 0
	N[57].Visible = false
	N[57].ZIndex = 4
	N[57].Parent = N[50]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[57] end
	N[58] = Instance.new("TextLabel")
	N[58].Name = "Text"
	N[58].Size = UDim2.new(1, 0, 1, 0)
	N[58].BackgroundTransparency = 1
	N[58].BorderSizePixel = 0
	N[58].Text = "x1"
	N[58].Font = Enum.Font.GothamBold
	N[58].TextColor3 = Color3.fromRGB(255, 216, 130)
	N[58].TextSize = 11
	N[58].TextYAlignment = Enum.TextYAlignment.Center
	N[58].Parent = N[57]
	N[59] = Instance.new("Frame")
	N[59].Name = "InvitePopup"
	N[59].Size = UDim2.new(0, 400, 0, 150)
	N[59].Position = UDim2.new(0.5, 0, 0, 24)
	N[59].AnchorPoint = Vector2.new(0.5, 0)
	N[59].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[59].BorderSizePixel = 0
	N[59].Visible = false
	N[59].Active = true
	N[59].ZIndex = 30
	N[59].Parent = N[1]
	N[59]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-24,0,150]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 20) m.Parent = N[59] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 4 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[59] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 178, 98)), ColorSequenceKeypoint.new(1, Color3.fromRGB(176, 96, 36))}) m.Rotation = 45 m.Parent = N[59] end
	N[60] = Instance.new("ImageLabel")
	N[60].Name = "Avatar"
	N[60].Size = UDim2.new(0, 52, 0, 52)
	N[60].Position = UDim2.new(0, 14, 0, 14)
	N[60].BackgroundColor3 = Color3.fromRGB(112, 60, 22)
	N[60].BorderSizePixel = 0
	N[60].Image = ""
	N[60].ScaleType = Enum.ScaleType.Fit
	N[60].Parent = N[59]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[60] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[60] end
	N[61] = Instance.new("TextLabel")
	N[61].Name = "Who"
	N[61].Size = UDim2.new(1, -150, 0, 26)
	N[61].Position = UDim2.new(0, 78, 0, 16)
	N[61].BackgroundTransparency = 1
	N[61].BorderSizePixel = 0
	N[61].Text = "JOUEUR"
	N[61].Font = Enum.Font.LuckiestGuy
	N[61].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[61].TextSize = 19
	N[61].TextWrapped = false
	N[61].TextTruncate = Enum.TextTruncate.AtEnd
	N[61].TextXAlignment = Enum.TextXAlignment.Left
	N[61].TextYAlignment = Enum.TextYAlignment.Center
	N[61].Parent = N[59]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[61] end
	N[62] = Instance.new("TextLabel")
	N[62].Name = "Sub"
	N[62].Size = UDim2.new(1, -150, 0, 18)
	N[62].Position = UDim2.new(0, 78, 0, 44)
	N[62].BackgroundTransparency = 1
	N[62].BorderSizePixel = 0
	N[62].Text = "veut échanger avec toi"
	N[62].Font = Enum.Font.GothamBold
	N[62].TextColor3 = Color3.fromRGB(252, 236, 214)
	N[62].TextSize = 13
	N[62].TextWrapped = false
	N[62].TextXAlignment = Enum.TextXAlignment.Left
	N[62].TextYAlignment = Enum.TextYAlignment.Center
	N[62].Parent = N[59]
	N[63] = Instance.new("TextLabel")
	N[63].Name = "Timer"
	N[63].Size = UDim2.new(0, 56, 0, 26)
	N[63].Position = UDim2.new(1, -14, 0, 16)
	N[63].AnchorPoint = Vector2.new(1, 0)
	N[63].BackgroundTransparency = 1
	N[63].BorderSizePixel = 0
	N[63].Text = "20s"
	N[63].Font = Enum.Font.LuckiestGuy
	N[63].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[63].TextSize = 17
	N[63].TextXAlignment = Enum.TextXAlignment.Right
	N[63].TextYAlignment = Enum.TextYAlignment.Center
	N[63].Parent = N[59]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[63] end
	N[64] = Instance.new("TextButton")
	N[64].Name = "AcceptBtn"
	N[64].Size = UDim2.new(0.5, -20, 0, 46)
	N[64].Position = UDim2.new(0, 14, 1, -12)
	N[64].AnchorPoint = Vector2.new(0, 1)
	N[64].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[64].BorderSizePixel = 0
	N[64].Text = "ACCEPTER"
	N[64].Font = Enum.Font.LuckiestGuy
	N[64].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[64].TextSize = 16
	N[64].Parent = N[59]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[64] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[64] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 190, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 150, 100))}) m.Rotation = 90 m.Parent = N[64] end
	N[65] = Instance.new("TextButton")
	N[65].Name = "DeclineBtn"
	N[65].Size = UDim2.new(0.5, -20, 0, 46)
	N[65].Position = UDim2.new(1, -14, 1, -12)
	N[65].AnchorPoint = Vector2.new(1, 1)
	N[65].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[65].BorderSizePixel = 0
	N[65].Text = "REFUSER"
	N[65].Font = Enum.Font.LuckiestGuy
	N[65].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[65].TextSize = 16
	N[65].Parent = N[59]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[65] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(124, 30, 28) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[65] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(236, 112, 102)), ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 60, 56))}) m.Rotation = 90 m.Parent = N[65] end
	N[66] = Instance.new("Frame")
	N[66].Name = "Toast"
	N[66].Size = UDim2.new(0, 460, 0, 44)
	N[66].Position = UDim2.new(0.5, 0, 0, 190)
	N[66].AnchorPoint = Vector2.new(0.5, 0)
	N[66].BackgroundColor3 = Color3.fromRGB(176, 96, 36)
	N[66].BorderSizePixel = 0
	N[66].Visible = false
	N[66].ZIndex = 40
	N[66].Parent = N[1]
	N[66]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-32,0,44]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[66] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[66] end
	N[67] = Instance.new("TextLabel")
	N[67].Name = "Text"
	N[67].Size = UDim2.new(1, -24, 1, 0)
	N[67].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[67].AnchorPoint = Vector2.new(0.5, 0.5)
	N[67].BackgroundTransparency = 1
	N[67].BorderSizePixel = 0
	N[67].Text = ""
	N[67].Font = Enum.Font.GothamBold
	N[67].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[67].TextSize = 15
	N[67].TextWrapped = false
	N[67].TextTruncate = Enum.TextTruncate.AtEnd
	N[67].TextYAlignment = Enum.TextYAlignment.Center
	N[67].Parent = N[66]

local resp = Instance.new("LocalScript")
resp.Name = "HResController"
resp.Source = [==[
-- HResController : applique les surcharges responsives (attribut HResV) selon le
-- viewport (breakpoint : portrait / phone / tablet / desktop). Genere par HyperUI.
local HttpService = game:GetService("HttpService")
local gui = script.Parent
local cam = workspace.CurrentCamera

local function bpFor(vp)
	local w, h = vp.X, vp.Y
	if h > w then return "portrait" elseif w < 760 then return "phone" elseif w < 1120 then return "tablet" else return "desktop" end
end
local function ud(a) return UDim2.new(a[1], a[2], a[3], a[4]) end

local reg = {}
for _, inst in ipairs(gui:GetDescendants()) do
	local raw = inst:GetAttribute("HResV")
	if raw then
		local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if ok then
			local ll = inst:FindFirstChildOfClass("UIListLayout")
			local gl = inst:FindFirstChildOfClass("UIGridLayout")
			local base = { Size = inst.Size, Position = inst.Position, AnchorPoint = inst.AnchorPoint,
				Visible = inst.Visible, BackgroundTransparency = inst.BackgroundTransparency }
			if ll then base.llDir, base.llPad = ll.FillDirection, ll.Padding end
			if gl then base.glCell, base.glPad = gl.CellSize, gl.CellPadding end
			reg[#reg + 1] = { inst = inst, data = data, base = base, ll = ll, gl = gl }
		end
	end
end

local function apply(bp)
	for _, e in ipairs(reg) do
		local i, b = e.inst, e.base
		i.Size, i.Position, i.AnchorPoint = b.Size, b.Position, b.AnchorPoint
		i.Visible, i.BackgroundTransparency = b.Visible, b.BackgroundTransparency
		if e.ll then e.ll.FillDirection, e.ll.Padding = b.llDir, b.llPad end
		if e.gl then e.gl.CellSize, e.gl.CellPadding = b.glCell, b.glPad end
		local ov = e.data[bp]
		if ov then
			if ov.size then i.Size = ud(ov.size) end
			if ov.position then i.Position = ud(ov.position) end
			if ov.anchor then i.AnchorPoint = Vector2.new(ov.anchor[1], ov.anchor[2]) end
			if ov.visible ~= nil then i.Visible = ov.visible end
			if ov.transparency then i.BackgroundTransparency = ov.transparency end
			if ov.layout then
				if e.ll then
					if ov.layout.dir then e.ll.FillDirection = Enum.FillDirection[ov.layout.dir] end
					if ov.layout.padding then e.ll.Padding = UDim.new(0, ov.layout.padding) end
				end
				if e.gl then
					if ov.layout.cell then e.gl.CellSize = ud(ov.layout.cell) end
					if ov.layout.gap then e.gl.CellPadding = ud(ov.layout.gap) end
				end
			end
		end
	end
end

local last
local function upd()
	local bp = bpFor(cam.ViewportSize)
	if bp ~= last then last = bp apply(bp) end
end
cam:GetPropertyChangedSignal("ViewportSize"):Connect(upd)
task.defer(upd)
]==]
resp.Parent = gui

local ctrl = Instance.new("LocalScript")
ctrl.Name = "EchangeController"
ctrl.Source = [==[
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
]==]
ctrl.Parent = gui

gui.Parent = CONFIG.PARENT
print(("[HyperUI] %s construit : %d instances GUI"):format(GUI_NAME, 67))
