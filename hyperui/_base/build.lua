--------------------------------------------------------------------
-- BaseKitGUI — genere par HyperUI depuis ui.json
-- NE PAS EDITER A LA MAIN : modifier ui.json puis relancer build.mjs.
-- A executer dans la barre de commande de Roblox Studio, ou via run_code (MCP).
-- Reexecutable sans risque : remplace la ScreenGui existante du meme nom.
--------------------------------------------------------------------

local CONFIG = {
	PARENT = game:GetService("StarterGui"),  -- StarterGui (defaut) ; ou un PlayerGui pour tester en Play
	REPLACE_EXISTING = true,
}

local GUI_NAME = "BaseKitGUI"

if CONFIG.REPLACE_EXISTING then
	local old = CONFIG.PARENT:FindFirstChild(GUI_NAME)
	if old then old:Destroy() end
end

local gui = Instance.new("ScreenGui")
gui.Name = GUI_NAME
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.DisplayOrder = 999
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
	N[3].Size = UDim2.new(0.66, 0, 0.92, 0)
	N[3].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[3].AnchorPoint = Vector2.new(0.5, 0.5)
	N[3].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[3].BorderSizePixel = 0
	N[3].Active = true
	N[3].ZIndex = 2
	N[3].Parent = N[1]
	N[3]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-44,0.94,0]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 28) m.Parent = N[3] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 3 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[3] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(54, 102, 52))}) m.Rotation = 45 m.Parent = N[3] end
	do local m = Instance.new("UISizeConstraint") m.MaxSize = Vector2.new(880, 620) m.Parent = N[3] end
	N[4] = Instance.new("ImageLabel")
	N[4].Name = "Studs"
	N[4].Size = UDim2.new(1, 0, 1, 0)
	N[4].Position = UDim2.new(0, 0, 0, 0)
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
	N[5].Size = UDim2.new(1, -130, 0, 46)
	N[5].Position = UDim2.new(0, 26, 0, 14)
	N[5].AnchorPoint = Vector2.new(0, 1)
	N[5].BackgroundTransparency = 1
	N[5].BorderSizePixel = 0
	N[5].ZIndex = 6
	N[5].Text = "MODÈLE DE BASE"
	N[5].Font = Enum.Font.LuckiestGuy
	N[5].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[5].TextScaled = true
	N[5].TextXAlignment = Enum.TextXAlignment.Left
	N[5].TextYAlignment = Enum.TextYAlignment.Center
	N[5].Parent = N[3]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[5] end
	N[6] = Instance.new("ImageButton")
	N[6].Name = "CloseBtn"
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
	N[8].Name = "Tabs"
	N[8].Size = UDim2.new(1, -32, 0, 40)
	N[8].Position = UDim2.new(0.5, 0, 0, 46)
	N[8].AnchorPoint = Vector2.new(0.5, 0)
	N[8].BackgroundTransparency = 1
	N[8].BorderSizePixel = 0
	N[8].Parent = N[3]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[8] end
	N[9] = Instance.new("TextButton")
	N[9].Name = "TabOn"
	N[9].Size = UDim2.new(0, 150, 1, 0)
	N[9].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[9].BorderSizePixel = 0
	N[9].LayoutOrder = 1
	N[9].Text = "ONGLET ACTIF"
	N[9].Font = Enum.Font.GothamBold
	N[9].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[9].TextSize = 13
	N[9].Parent = N[8]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[9] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[9] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[9] end
	N[10] = Instance.new("TextButton")
	N[10].Name = "TabOff"
	N[10].Size = UDim2.new(0, 150, 1, 0)
	N[10].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[10].BorderSizePixel = 0
	N[10].LayoutOrder = 2
	N[10].Text = "ONGLET INACTIF"
	N[10].Font = Enum.Font.GothamBold
	N[10].TextColor3 = Color3.fromRGB(176, 200, 170)
	N[10].TextSize = 13
	N[10].Parent = N[8]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[10] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[10] end
	N[11] = Instance.new("ScrollingFrame")
	N[11].Name = "Body"
	N[11].Size = UDim2.new(1, -32, 1, -114)
	N[11].Position = UDim2.new(0.5, 0, 0, 98)
	N[11].AnchorPoint = Vector2.new(0.5, 0)
	N[11].BackgroundTransparency = 1
	N[11].BorderSizePixel = 0
	N[11].CanvasSize = UDim2.new(0, 0, 0, 0)
	N[11].ScrollBarThickness = 6
	N[11].AutomaticCanvasSize = Enum.AutomaticSize.Y
	N[11].Parent = N[3]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Vertical m.Padding = UDim.new(0, 10) m.HorizontalAlignment = Enum.HorizontalAlignment.Center m.VerticalAlignment = Enum.VerticalAlignment.Top m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[11] end
	N[12] = Instance.new("Frame")
	N[12].Name = "SecPisteAudio"
	N[12].Size = UDim2.new(1, -8, 0, 114)
	N[12].BackgroundTransparency = 1
	N[12].BorderSizePixel = 0
	N[12].LayoutOrder = 0
	N[12].Parent = N[11]
	N[13] = Instance.new("TextLabel")
	N[13].Name = "SecTitle"
	N[13].Size = UDim2.new(1, 0, 0, 20)
	N[13].BackgroundTransparency = 1
	N[13].BorderSizePixel = 0
	N[13].Text = "PISTE AUDIO (SANS CADRE)"
	N[13].Font = Enum.Font.LuckiestGuy
	N[13].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[13].TextSize = 12
	N[13].TextXAlignment = Enum.TextXAlignment.Left
	N[13].TextYAlignment = Enum.TextYAlignment.Center
	N[13].Parent = N[12]
	N[14] = Instance.new("TextLabel")
	N[14].Name = "Titre"
	N[14].Size = UDim2.new(1, -110, 0, 26)
	N[14].Position = UDim2.new(0, 2, 0, 28)
	N[14].BackgroundTransparency = 1
	N[14].BorderSizePixel = 0
	N[14].Text = "MUSIQUE"
	N[14].Font = Enum.Font.LuckiestGuy
	N[14].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[14].TextSize = 21
	N[14].TextXAlignment = Enum.TextXAlignment.Left
	N[14].TextYAlignment = Enum.TextYAlignment.Center
	N[14].Parent = N[12]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[14] end
	N[15] = Instance.new("TextLabel")
	N[15].Name = "Valeur"
	N[15].Size = UDim2.new(0, 100, 0, 26)
	N[15].Position = UDim2.new(1, 0, 0, 28)
	N[15].AnchorPoint = Vector2.new(1, 0)
	N[15].BackgroundTransparency = 1
	N[15].BorderSizePixel = 0
	N[15].Text = "100 %"
	N[15].Font = Enum.Font.LuckiestGuy
	N[15].TextColor3 = Color3.fromRGB(86, 170, 242)
	N[15].TextSize = 21
	N[15].TextXAlignment = Enum.TextXAlignment.Right
	N[15].TextYAlignment = Enum.TextYAlignment.Center
	N[15].Parent = N[12]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[15] end
	N[16] = Instance.new("ImageButton")
	N[16].Name = "MuteBtn"
	N[16].Size = UDim2.new(0, 52, 0, 52)
	N[16].Position = UDim2.new(0, 0, 0, 62)
	N[16].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[16].BorderSizePixel = 0
	N[16].Image = ""
	N[16].Parent = N[12]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[16] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[16] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 170, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 108, 190))}) m.Rotation = 90 m.Parent = N[16] end
	N[17] = Instance.new("Frame")
	N[17].Name = "Gloss"
	N[17].Size = UDim2.new(1, 0, 0.5, 0)
	N[17].Position = UDim2.new(0, 0, 0, 0)
	N[17].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[17].BorderSizePixel = 0
	N[17].Parent = N[16]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[17] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[17] end
	N[18] = Instance.new("ImageLabel")
	N[18].Name = "IcoOn"
	N[18].Size = UDim2.new(0.62, 0, 0.62, 0)
	N[18].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[18].AnchorPoint = Vector2.new(0.5, 0.5)
	N[18].BackgroundTransparency = 1
	N[18].BorderSizePixel = 0
	N[18].ZIndex = 2
	N[18].Image = "rbxassetid://126420099797067"
	N[18].ScaleType = Enum.ScaleType.Fit
	N[18].Parent = N[16]
	N[19] = Instance.new("ImageLabel")
	N[19].Name = "IcoOff"
	N[19].Size = UDim2.new(0.62, 0, 0.62, 0)
	N[19].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[19].AnchorPoint = Vector2.new(0.5, 0.5)
	N[19].BackgroundTransparency = 1
	N[19].BorderSizePixel = 0
	N[19].ZIndex = 2
	N[19].Image = "rbxassetid://78540890913606"
	N[19].ScaleType = Enum.ScaleType.Fit
	N[19].ImageTransparency = 1
	N[19].Parent = N[16]
	N[20] = Instance.new("Frame")
	N[20].Name = "Track"
	N[20].Size = UDim2.new(1, -66, 0, 18)
	N[20].Position = UDim2.new(0, 66, 0, 88)
	N[20].AnchorPoint = Vector2.new(0, 0.5)
	N[20].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[20].BorderSizePixel = 0
	N[20].Parent = N[12]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[20] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[20] end
	N[21] = Instance.new("Frame")
	N[21].Name = "Fill"
	N[21].Size = UDim2.new(0.7, 0, 1, 0)
	N[21].Position = UDim2.new(0, 0, 0.5, 0)
	N[21].AnchorPoint = Vector2.new(0, 0.5)
	N[21].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[21].BorderSizePixel = 0
	N[21].Parent = N[20]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[21] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 170, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 108, 190))}) m.Rotation = 90 m.Parent = N[21] end
	N[22] = Instance.new("Frame")
	N[22].Name = "Knob"
	N[22].Size = UDim2.new(0, 28, 0, 28)
	N[22].Position = UDim2.new(0.7, 0, 0.5, 0)
	N[22].AnchorPoint = Vector2.new(0.5, 0.5)
	N[22].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[22].BorderSizePixel = 0
	N[22].Parent = N[20]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[22] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[22] end
	N[23] = Instance.new("Frame")
	N[23].Name = "SecCurseurs"
	N[23].Size = UDim2.new(1, -8, 0, 142)
	N[23].BackgroundTransparency = 1
	N[23].BorderSizePixel = 0
	N[23].LayoutOrder = 1
	N[23].Parent = N[11]
	N[24] = Instance.new("TextLabel")
	N[24].Name = "SecTitle"
	N[24].Size = UDim2.new(1, 0, 0, 20)
	N[24].BackgroundTransparency = 1
	N[24].BorderSizePixel = 0
	N[24].Text = "RANGÉE + CURSEUR"
	N[24].Font = Enum.Font.LuckiestGuy
	N[24].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[24].TextSize = 12
	N[24].TextXAlignment = Enum.TextXAlignment.Left
	N[24].TextYAlignment = Enum.TextYAlignment.Center
	N[24].Parent = N[23]
	N[25] = Instance.new("Frame")
	N[25].Name = "SliderRow"
	N[25].Size = UDim2.new(1, 0, 0, 52)
	N[25].Position = UDim2.new(0, 0, 0, 28)
	N[25].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[25].BorderSizePixel = 0
	N[25].Parent = N[23]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[25] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[25] end
	N[26] = Instance.new("TextLabel")
	N[26].Name = "Label"
	N[26].Size = UDim2.new(0, 110, 1, 0)
	N[26].Position = UDim2.new(0, 16, 0, 0)
	N[26].BackgroundTransparency = 1
	N[26].BorderSizePixel = 0
	N[26].Text = "Musique"
	N[26].Font = Enum.Font.GothamBold
	N[26].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[26].TextSize = 15
	N[26].TextXAlignment = Enum.TextXAlignment.Left
	N[26].TextYAlignment = Enum.TextYAlignment.Center
	N[26].Parent = N[25]
	N[27] = Instance.new("Frame")
	N[27].Name = "Value"
	N[27].Size = UDim2.new(0, 52, 1, 0)
	N[27].Position = UDim2.new(1, -14, 0.5, 0)
	N[27].AnchorPoint = Vector2.new(1, 0.5)
	N[27].BackgroundTransparency = 1
	N[27].BorderSizePixel = 0
	N[27].Parent = N[25]
	N[28] = Instance.new("TextLabel")
	N[28].Name = "Text"
	N[28].Size = UDim2.new(1, 0, 1, 0)
	N[28].BackgroundTransparency = 1
	N[28].BorderSizePixel = 0
	N[28].Text = "72 %"
	N[28].Font = Enum.Font.LuckiestGuy
	N[28].TextColor3 = Color3.fromRGB(72, 199, 196)
	N[28].TextSize = 14
	N[28].TextXAlignment = Enum.TextXAlignment.Right
	N[28].TextYAlignment = Enum.TextYAlignment.Center
	N[28].Parent = N[27]
	N[29] = Instance.new("Frame")
	N[29].Name = "Track"
	N[29].Size = UDim2.new(1, -206, 0, 10)
	N[29].Position = UDim2.new(0, 130, 0.5, 0)
	N[29].AnchorPoint = Vector2.new(0, 0.5)
	N[29].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[29].BorderSizePixel = 0
	N[29].Parent = N[25]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[29] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[29] end
	N[30] = Instance.new("Frame")
	N[30].Name = "Fill"
	N[30].Size = UDim2.new(0.72, 0, 1, 0)
	N[30].Position = UDim2.new(0, 0, 0.5, 0)
	N[30].AnchorPoint = Vector2.new(0, 0.5)
	N[30].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[30].BorderSizePixel = 0
	N[30].Parent = N[29]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[30] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 228, 223)), ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 132, 134))}) m.Rotation = 0 m.Parent = N[30] end
	N[31] = Instance.new("Frame")
	N[31].Name = "Knob"
	N[31].Size = UDim2.new(0, 22, 0, 22)
	N[31].Position = UDim2.new(0.72, 0, 0.5, 0)
	N[31].AnchorPoint = Vector2.new(0.5, 0.5)
	N[31].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[31].BorderSizePixel = 0
	N[31].Parent = N[29]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[31] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(15, 95, 99) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[31] end
	N[32] = Instance.new("Frame")
	N[32].Name = "SliderRowMuet"
	N[32].Size = UDim2.new(1, 0, 0, 52)
	N[32].Position = UDim2.new(0, 0, 0, 90)
	N[32].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[32].BorderSizePixel = 0
	N[32].Parent = N[23]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[32] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[32] end
	N[33] = Instance.new("TextLabel")
	N[33].Name = "Label"
	N[33].Size = UDim2.new(0, 110, 1, 0)
	N[33].Position = UDim2.new(0, 16, 0, 0)
	N[33].BackgroundTransparency = 1
	N[33].BorderSizePixel = 0
	N[33].Text = "Effets"
	N[33].Font = Enum.Font.GothamBold
	N[33].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[33].TextSize = 15
	N[33].TextXAlignment = Enum.TextXAlignment.Left
	N[33].TextYAlignment = Enum.TextYAlignment.Center
	N[33].Parent = N[32]
	N[34] = Instance.new("Frame")
	N[34].Name = "Value"
	N[34].Size = UDim2.new(0, 52, 1, 0)
	N[34].Position = UDim2.new(1, -14, 0.5, 0)
	N[34].AnchorPoint = Vector2.new(1, 0.5)
	N[34].BackgroundTransparency = 1
	N[34].BorderSizePixel = 0
	N[34].Parent = N[32]
	N[35] = Instance.new("TextLabel")
	N[35].Name = "Text"
	N[35].Size = UDim2.new(1, 0, 1, 0)
	N[35].BackgroundTransparency = 1
	N[35].BorderSizePixel = 0
	N[35].Text = "0 %"
	N[35].Font = Enum.Font.LuckiestGuy
	N[35].TextColor3 = Color3.fromRGB(176, 200, 170)
	N[35].TextSize = 14
	N[35].TextXAlignment = Enum.TextXAlignment.Right
	N[35].TextYAlignment = Enum.TextYAlignment.Center
	N[35].Parent = N[34]
	N[36] = Instance.new("Frame")
	N[36].Name = "Track"
	N[36].Size = UDim2.new(1, -206, 0, 10)
	N[36].Position = UDim2.new(0, 130, 0.5, 0)
	N[36].AnchorPoint = Vector2.new(0, 0.5)
	N[36].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[36].BorderSizePixel = 0
	N[36].Parent = N[32]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[36] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[36] end
	N[37] = Instance.new("Frame")
	N[37].Name = "Fill"
	N[37].Size = UDim2.new(0, 0, 1, 0)
	N[37].Position = UDim2.new(0, 0, 0.5, 0)
	N[37].AnchorPoint = Vector2.new(0, 0.5)
	N[37].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[37].BorderSizePixel = 0
	N[37].Parent = N[36]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[37] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 228, 223)), ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 132, 134))}) m.Rotation = 0 m.Parent = N[37] end
	N[38] = Instance.new("Frame")
	N[38].Name = "Knob"
	N[38].Size = UDim2.new(0, 22, 0, 22)
	N[38].Position = UDim2.new(0, 0, 0.5, 0)
	N[38].AnchorPoint = Vector2.new(0.5, 0.5)
	N[38].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[38].BorderSizePixel = 0
	N[38].Parent = N[36]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[38] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[38] end
	N[39] = Instance.new("Frame")
	N[39].Name = "SecInterrupteurs"
	N[39].Size = UDim2.new(1, -8, 0, 142)
	N[39].BackgroundTransparency = 1
	N[39].BorderSizePixel = 0
	N[39].LayoutOrder = 2
	N[39].Parent = N[11]
	N[40] = Instance.new("TextLabel")
	N[40].Name = "SecTitle"
	N[40].Size = UDim2.new(1, 0, 0, 20)
	N[40].BackgroundTransparency = 1
	N[40].BorderSizePixel = 0
	N[40].Text = "RANGÉE + INTERRUPTEUR (ON / OFF)"
	N[40].Font = Enum.Font.LuckiestGuy
	N[40].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[40].TextSize = 12
	N[40].TextXAlignment = Enum.TextXAlignment.Left
	N[40].TextYAlignment = Enum.TextYAlignment.Center
	N[40].Parent = N[39]
	N[41] = Instance.new("Frame")
	N[41].Name = "ToggleRowOn"
	N[41].Size = UDim2.new(1, 0, 0, 52)
	N[41].Position = UDim2.new(0, 0, 0, 28)
	N[41].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[41].BorderSizePixel = 0
	N[41].Parent = N[39]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[41] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[41] end
	N[42] = Instance.new("TextLabel")
	N[42].Name = "Label"
	N[42].Size = UDim2.new(0.6, -16, 0, 18)
	N[42].Position = UDim2.new(0, 16, 0, 9)
	N[42].BackgroundTransparency = 1
	N[42].BorderSizePixel = 0
	N[42].Text = "Particules"
	N[42].Font = Enum.Font.GothamBold
	N[42].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[42].TextSize = 15
	N[42].TextXAlignment = Enum.TextXAlignment.Left
	N[42].TextYAlignment = Enum.TextYAlignment.Center
	N[42].Parent = N[41]
	N[43] = Instance.new("TextLabel")
	N[43].Name = "Hint"
	N[43].Size = UDim2.new(0.6, -16, 0, 14)
	N[43].Position = UDim2.new(0, 16, 0, 28)
	N[43].BackgroundTransparency = 1
	N[43].BorderSizePixel = 0
	N[43].Text = "Explique le réglage en une ligne."
	N[43].Font = Enum.Font.GothamMedium
	N[43].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[43].TextSize = 12
	N[43].TextXAlignment = Enum.TextXAlignment.Left
	N[43].TextYAlignment = Enum.TextYAlignment.Center
	N[43].Parent = N[41]
	N[44] = Instance.new("TextButton")
	N[44].Name = "Switch"
	N[44].Size = UDim2.new(0, 56, 0, 28)
	N[44].Position = UDim2.new(1, -16, 0.5, 0)
	N[44].AnchorPoint = Vector2.new(1, 0.5)
	N[44].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[44].BorderSizePixel = 0
	N[44].Text = ""
	N[44].Parent = N[41]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[44] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(15, 95, 99) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[44] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 228, 223)), ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 132, 134))}) m.Rotation = 90 m.Parent = N[44] end
	N[45] = Instance.new("Frame")
	N[45].Name = "Knob"
	N[45].Size = UDim2.new(0, 22, 0, 22)
	N[45].Position = UDim2.new(1, -14, 0.5, 0)
	N[45].AnchorPoint = Vector2.new(0.5, 0.5)
	N[45].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[45].BorderSizePixel = 0
	N[45].Parent = N[44]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[45] end
	N[46] = Instance.new("Frame")
	N[46].Name = "ToggleRowOff"
	N[46].Size = UDim2.new(1, 0, 0, 52)
	N[46].Position = UDim2.new(0, 0, 0, 90)
	N[46].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[46].BorderSizePixel = 0
	N[46].Parent = N[39]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[46] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[46] end
	N[47] = Instance.new("TextLabel")
	N[47].Name = "Label"
	N[47].Size = UDim2.new(0.6, -16, 0, 18)
	N[47].Position = UDim2.new(0, 16, 0, 9)
	N[47].BackgroundTransparency = 1
	N[47].BorderSizePixel = 0
	N[47].Text = "Mode basse qualité"
	N[47].Font = Enum.Font.GothamBold
	N[47].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[47].TextSize = 15
	N[47].TextXAlignment = Enum.TextXAlignment.Left
	N[47].TextYAlignment = Enum.TextYAlignment.Center
	N[47].Parent = N[46]
	N[48] = Instance.new("TextLabel")
	N[48].Name = "Hint"
	N[48].Size = UDim2.new(0.6, -16, 0, 14)
	N[48].Position = UDim2.new(0, 16, 0, 28)
	N[48].BackgroundTransparency = 1
	N[48].BorderSizePixel = 0
	N[48].Text = "État OFF : piste en creux, pastille à gauche."
	N[48].Font = Enum.Font.GothamMedium
	N[48].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[48].TextSize = 12
	N[48].TextXAlignment = Enum.TextXAlignment.Left
	N[48].TextYAlignment = Enum.TextYAlignment.Center
	N[48].Parent = N[46]
	N[49] = Instance.new("TextButton")
	N[49].Name = "Switch"
	N[49].Size = UDim2.new(0, 56, 0, 28)
	N[49].Position = UDim2.new(1, -16, 0.5, 0)
	N[49].AnchorPoint = Vector2.new(1, 0.5)
	N[49].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[49].BorderSizePixel = 0
	N[49].Text = ""
	N[49].Parent = N[46]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[49] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[49] end
	N[50] = Instance.new("Frame")
	N[50].Name = "Knob"
	N[50].Size = UDim2.new(0, 22, 0, 22)
	N[50].Position = UDim2.new(0, 14, 0.5, 0)
	N[50].AnchorPoint = Vector2.new(0.5, 0.5)
	N[50].BackgroundColor3 = Color3.fromRGB(176, 200, 170)
	N[50].BorderSizePixel = 0
	N[50].Parent = N[49]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[50] end
	N[51] = Instance.new("Frame")
	N[51].Name = "SecBoutons"
	N[51].Size = UDim2.new(1, -8, 0, 76)
	N[51].BackgroundTransparency = 1
	N[51].BorderSizePixel = 0
	N[51].LayoutOrder = 3
	N[51].Parent = N[11]
	N[52] = Instance.new("TextLabel")
	N[52].Name = "SecTitle"
	N[52].Size = UDim2.new(1, 0, 0, 20)
	N[52].BackgroundTransparency = 1
	N[52].BorderSizePixel = 0
	N[52].Text = "BOUTONS"
	N[52].Font = Enum.Font.LuckiestGuy
	N[52].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[52].TextSize = 12
	N[52].TextXAlignment = Enum.TextXAlignment.Left
	N[52].TextYAlignment = Enum.TextYAlignment.Center
	N[52].Parent = N[51]
	N[53] = Instance.new("Frame")
	N[53].Name = "Btns"
	N[53].Size = UDim2.new(1, 0, 0, 44)
	N[53].Position = UDim2.new(0, 0, 0, 28)
	N[53].BackgroundTransparency = 1
	N[53].BorderSizePixel = 0
	N[53].Parent = N[51]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 10) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[53] end
	N[54] = Instance.new("TextButton")
	N[54].Name = "PrimaryBtn"
	N[54].Size = UDim2.new(0, 170, 1, 0)
	N[54].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[54].BorderSizePixel = 0
	N[54].LayoutOrder = 1
	N[54].Text = "VALIDER"
	N[54].Font = Enum.Font.LuckiestGuy
	N[54].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[54].TextSize = 14
	N[54].Parent = N[53]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[54] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[54] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[54] end
	N[55] = Instance.new("TextButton")
	N[55].Name = "SecondaryBtn"
	N[55].Size = UDim2.new(0, 170, 1, 0)
	N[55].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[55].BorderSizePixel = 0
	N[55].LayoutOrder = 2
	N[55].Text = "SECONDAIRE"
	N[55].Font = Enum.Font.LuckiestGuy
	N[55].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[55].TextSize = 14
	N[55].Parent = N[53]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[55] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[55] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 122, 62)), ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 90, 48))}) m.Rotation = 90 m.Parent = N[55] end
	N[56] = Instance.new("TextButton")
	N[56].Name = "DangerBtn"
	N[56].Size = UDim2.new(0, 150, 1, 0)
	N[56].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[56].BorderSizePixel = 0
	N[56].LayoutOrder = 3
	N[56].Text = "SUPPRIMER"
	N[56].Font = Enum.Font.LuckiestGuy
	N[56].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[56].TextSize = 14
	N[56].Parent = N[53]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[56] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(124, 30, 28) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[56] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(236, 112, 102)), ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 60, 56))}) m.Rotation = 90 m.Parent = N[56] end
	N[57] = Instance.new("TextButton")
	N[57].Name = "DiscordBtn"
	N[57].Size = UDim2.new(0, 150, 1, 0)
	N[57].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[57].BorderSizePixel = 0
	N[57].LayoutOrder = 4
	N[57].Text = "DISCORD"
	N[57].Font = Enum.Font.LuckiestGuy
	N[57].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[57].TextSize = 14
	N[57].Parent = N[53]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[57] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(60, 69, 165) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[57] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(88, 101, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(71, 82, 196))}) m.Rotation = 90 m.Parent = N[57] end
	N[58] = Instance.new("Frame")
	N[58].Name = "SecCartes"
	N[58].Size = UDim2.new(1, -8, 0, 186)
	N[58].BackgroundTransparency = 1
	N[58].BorderSizePixel = 0
	N[58].LayoutOrder = 4
	N[58].Parent = N[11]
	N[59] = Instance.new("TextLabel")
	N[59].Name = "SecTitle"
	N[59].Size = UDim2.new(1, 0, 0, 20)
	N[59].BackgroundTransparency = 1
	N[59].BorderSizePixel = 0
	N[59].Text = "CARTE DE CRÉATURE (LISERÉ DE RARETÉ)"
	N[59].Font = Enum.Font.LuckiestGuy
	N[59].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[59].TextSize = 12
	N[59].TextXAlignment = Enum.TextXAlignment.Left
	N[59].TextYAlignment = Enum.TextYAlignment.Center
	N[59].Parent = N[58]
	N[60] = Instance.new("Frame")
	N[60].Name = "Cards"
	N[60].Size = UDim2.new(1, 0, 0, 154)
	N[60].Position = UDim2.new(0, 0, 0, 28)
	N[60].BackgroundTransparency = 1
	N[60].BorderSizePixel = 0
	N[60].Parent = N[58]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 10) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[60] end
	N[61] = Instance.new("Frame")
	N[61].Name = "CardRare"
	N[61].Size = UDim2.new(0, 132, 1, 0)
	N[61].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[61].BorderSizePixel = 0
	N[61].ClipsDescendants = true
	N[61].LayoutOrder = 1
	N[61].Parent = N[60]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[61] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[61] end
	N[62] = Instance.new("Frame")
	N[62].Name = "Liseré"
	N[62].Size = UDim2.new(1, 0, 0, 5)
	N[62].BackgroundColor3 = Color3.fromRGB(64, 150, 236)
	N[62].BorderSizePixel = 0
	N[62].Parent = N[61]
	N[63] = Instance.new("ImageLabel")
	N[63].Name = "Thumb"
	N[63].Size = UDim2.new(1, -20, 0, 76)
	N[63].Position = UDim2.new(0.5, 0, 0, 15)
	N[63].AnchorPoint = Vector2.new(0.5, 0)
	N[63].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[63].BorderSizePixel = 0
	N[63].Image = "rbxassetid://THUMB"
	N[63].ScaleType = Enum.ScaleType.Fit
	N[63].Parent = N[61]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[63] end
	N[64] = Instance.new("TextLabel")
	N[64].Name = "Name"
	N[64].Size = UDim2.new(1, -16, 0, 18)
	N[64].Position = UDim2.new(0.5, 0, 0, 98)
	N[64].AnchorPoint = Vector2.new(0.5, 0)
	N[64].BackgroundTransparency = 1
	N[64].BorderSizePixel = 0
	N[64].Text = "Tralalero Tralala"
	N[64].Font = Enum.Font.GothamBold
	N[64].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[64].TextSize = 13
	N[64].TextXAlignment = Enum.TextXAlignment.Center
	N[64].TextYAlignment = Enum.TextYAlignment.Center
	N[64].Parent = N[61]
	N[65] = Instance.new("TextLabel")
	N[65].Name = "Rate"
	N[65].Size = UDim2.new(1, -16, 0, 16)
	N[65].Position = UDim2.new(0.5, 0, 0, 120)
	N[65].AnchorPoint = Vector2.new(0.5, 0)
	N[65].BackgroundTransparency = 1
	N[65].BorderSizePixel = 0
	N[65].Text = "42 $/s"
	N[65].Font = Enum.Font.LuckiestGuy
	N[65].TextColor3 = Color3.fromRGB(52, 190, 130)
	N[65].TextSize = 12
	N[65].TextXAlignment = Enum.TextXAlignment.Center
	N[65].TextYAlignment = Enum.TextYAlignment.Center
	N[65].Parent = N[61]
	N[66] = Instance.new("Frame")
	N[66].Name = "CardLegend"
	N[66].Size = UDim2.new(0, 132, 1, 0)
	N[66].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[66].BorderSizePixel = 0
	N[66].ClipsDescendants = true
	N[66].LayoutOrder = 2
	N[66].Parent = N[60]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[66] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(240, 178, 54) m.Thickness = 1.5 m.Transparency = 0.4 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[66] end
	N[67] = Instance.new("Frame")
	N[67].Name = "Liseré"
	N[67].Size = UDim2.new(1, 0, 0, 5)
	N[67].BackgroundColor3 = Color3.fromRGB(240, 178, 54)
	N[67].BorderSizePixel = 0
	N[67].Parent = N[66]
	N[68] = Instance.new("ImageLabel")
	N[68].Name = "Thumb"
	N[68].Size = UDim2.new(1, -20, 0, 76)
	N[68].Position = UDim2.new(0.5, 0, 0, 15)
	N[68].AnchorPoint = Vector2.new(0.5, 0)
	N[68].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[68].BorderSizePixel = 0
	N[68].Image = "rbxassetid://THUMB"
	N[68].ScaleType = Enum.ScaleType.Fit
	N[68].Parent = N[66]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[68] end
	N[69] = Instance.new("TextLabel")
	N[69].Name = "Name"
	N[69].Size = UDim2.new(1, -16, 0, 18)
	N[69].Position = UDim2.new(0.5, 0, 0, 98)
	N[69].AnchorPoint = Vector2.new(0.5, 0)
	N[69].BackgroundTransparency = 1
	N[69].BorderSizePixel = 0
	N[69].Text = "Tung Tung Sahur"
	N[69].Font = Enum.Font.GothamBold
	N[69].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[69].TextSize = 13
	N[69].TextXAlignment = Enum.TextXAlignment.Center
	N[69].TextYAlignment = Enum.TextYAlignment.Center
	N[69].Parent = N[66]
	N[70] = Instance.new("TextLabel")
	N[70].Name = "Rate"
	N[70].Size = UDim2.new(1, -16, 0, 16)
	N[70].Position = UDim2.new(0.5, 0, 0, 120)
	N[70].AnchorPoint = Vector2.new(0.5, 0)
	N[70].BackgroundTransparency = 1
	N[70].BorderSizePixel = 0
	N[70].Text = "2,1 k $/s"
	N[70].Font = Enum.Font.LuckiestGuy
	N[70].TextColor3 = Color3.fromRGB(52, 190, 130)
	N[70].TextSize = 12
	N[70].TextXAlignment = Enum.TextXAlignment.Center
	N[70].TextYAlignment = Enum.TextYAlignment.Center
	N[70].Parent = N[66]
	N[71] = Instance.new("Frame")
	N[71].Name = "CardLocked"
	N[71].Size = UDim2.new(0, 132, 1, 0)
	N[71].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[71].BorderSizePixel = 0
	N[71].ClipsDescendants = true
	N[71].LayoutOrder = 3
	N[71].Parent = N[60]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[71] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[71] end
	N[72] = Instance.new("Frame")
	N[72].Name = "Liseré"
	N[72].Size = UDim2.new(1, 0, 0, 5)
	N[72].BackgroundColor3 = Color3.fromRGB(90, 98, 116)
	N[72].BorderSizePixel = 0
	N[72].Parent = N[71]
	N[73] = Instance.new("ImageLabel")
	N[73].Name = "Thumb"
	N[73].Size = UDim2.new(1, -20, 0, 76)
	N[73].Position = UDim2.new(0.5, 0, 0, 15)
	N[73].AnchorPoint = Vector2.new(0.5, 0)
	N[73].BackgroundColor3 = Color3.fromRGB(88, 148, 76)
	N[73].BorderSizePixel = 0
	N[73].Image = ""
	N[73].ScaleType = Enum.ScaleType.Fit
	N[73].Parent = N[71]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[73] end
	N[74] = Instance.new("TextLabel")
	N[74].Name = "Q"
	N[74].Size = UDim2.new(1, 0, 1, 0)
	N[74].BackgroundTransparency = 1
	N[74].BorderSizePixel = 0
	N[74].Text = "?"
	N[74].Font = Enum.Font.LuckiestGuy
	N[74].TextColor3 = Color3.fromRGB(176, 200, 170)
	N[74].TextSize = 34
	N[74].TextXAlignment = Enum.TextXAlignment.Center
	N[74].TextYAlignment = Enum.TextYAlignment.Center
	N[74].Parent = N[73]
	N[75] = Instance.new("TextLabel")
	N[75].Name = "Name"
	N[75].Size = UDim2.new(1, -16, 0, 18)
	N[75].Position = UDim2.new(0.5, 0, 0, 98)
	N[75].AnchorPoint = Vector2.new(0.5, 0)
	N[75].BackgroundTransparency = 1
	N[75].BorderSizePixel = 0
	N[75].Text = "? ? ?"
	N[75].Font = Enum.Font.GothamBold
	N[75].TextColor3 = Color3.fromRGB(176, 200, 170)
	N[75].TextSize = 13
	N[75].TextXAlignment = Enum.TextXAlignment.Center
	N[75].TextYAlignment = Enum.TextYAlignment.Center
	N[75].Parent = N[71]
	N[76] = Instance.new("TextLabel")
	N[76].Name = "Rate"
	N[76].Size = UDim2.new(1, -16, 0, 16)
	N[76].Position = UDim2.new(0.5, 0, 0, 120)
	N[76].AnchorPoint = Vector2.new(0.5, 0)
	N[76].BackgroundTransparency = 1
	N[76].BorderSizePixel = 0
	N[76].Text = "verrouillé"
	N[76].Font = Enum.Font.GothamMedium
	N[76].TextColor3 = Color3.fromRGB(176, 200, 170)
	N[76].TextSize = 12
	N[76].TextXAlignment = Enum.TextXAlignment.Center
	N[76].TextYAlignment = Enum.TextYAlignment.Center
	N[76].Parent = N[71]
	N[77] = Instance.new("Frame")
	N[77].Name = "SecBadges"
	N[77].Size = UDim2.new(1, -8, 0, 70)
	N[77].BackgroundTransparency = 1
	N[77].BorderSizePixel = 0
	N[77].LayoutOrder = 5
	N[77].Parent = N[11]
	N[78] = Instance.new("TextLabel")
	N[78].Name = "SecTitle"
	N[78].Size = UDim2.new(1, 0, 0, 20)
	N[78].BackgroundTransparency = 1
	N[78].BorderSizePixel = 0
	N[78].Text = "BADGE DE MONNAIE & PUCES DE RARETÉ"
	N[78].Font = Enum.Font.LuckiestGuy
	N[78].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[78].TextSize = 12
	N[78].TextXAlignment = Enum.TextXAlignment.Left
	N[78].TextYAlignment = Enum.TextYAlignment.Center
	N[78].Parent = N[77]
	N[79] = Instance.new("Frame")
	N[79].Name = "Chips"
	N[79].Size = UDim2.new(1, 0, 0, 34)
	N[79].Position = UDim2.new(0, 0, 0, 28)
	N[79].BackgroundTransparency = 1
	N[79].BorderSizePixel = 0
	N[79].Parent = N[77]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[79] end
	N[80] = Instance.new("Frame")
	N[80].Name = "CashBadge"
	N[80].Size = UDim2.new(0, 130, 1, 0)
	N[80].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[80].BorderSizePixel = 0
	N[80].LayoutOrder = 1
	N[80].Parent = N[79]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[80] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1.5 m.Transparency = 0.35 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[80] end
	N[81] = Instance.new("Frame")
	N[81].Name = "Coin"
	N[81].Size = UDim2.new(0, 22, 0, 22)
	N[81].Position = UDim2.new(0, 6, 0.5, 0)
	N[81].AnchorPoint = Vector2.new(0, 0.5)
	N[81].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[81].BorderSizePixel = 0
	N[81].Parent = N[80]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[81] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[81] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[81] end
	N[82] = Instance.new("TextLabel")
	N[82].Name = "Amount"
	N[82].Size = UDim2.new(1, -40, 1, 0)
	N[82].Position = UDim2.new(0, 34, 0, 0)
	N[82].BackgroundTransparency = 1
	N[82].BorderSizePixel = 0
	N[82].Text = "1,25 M $"
	N[82].Font = Enum.Font.LuckiestGuy
	N[82].TextColor3 = Color3.fromRGB(240, 190, 92)
	N[82].TextSize = 14
	N[82].TextXAlignment = Enum.TextXAlignment.Left
	N[82].TextYAlignment = Enum.TextYAlignment.Center
	N[82].Parent = N[80]
	N[83] = Instance.new("Frame")
	N[83].Name = "ChipCommun"
	N[83].Size = UDim2.new(0, 104, 1, 0)
	N[83].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[83].BorderSizePixel = 0
	N[83].LayoutOrder = 2
	N[83].Parent = N[79]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[83] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[83] end
	N[84] = Instance.new("Frame")
	N[84].Name = "Dot"
	N[84].Size = UDim2.new(0, 10, 0, 10)
	N[84].Position = UDim2.new(0, 10, 0.5, 0)
	N[84].AnchorPoint = Vector2.new(0, 0.5)
	N[84].BackgroundColor3 = Color3.fromRGB(128, 141, 160)
	N[84].BorderSizePixel = 0
	N[84].Parent = N[83]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[84] end
	N[85] = Instance.new("TextLabel")
	N[85].Name = "Label"
	N[85].Size = UDim2.new(1, -28, 1, 0)
	N[85].Position = UDim2.new(0, 26, 0, 0)
	N[85].BackgroundTransparency = 1
	N[85].BorderSizePixel = 0
	N[85].Text = "COMMUN"
	N[85].Font = Enum.Font.GothamBold
	N[85].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[85].TextSize = 12
	N[85].TextXAlignment = Enum.TextXAlignment.Left
	N[85].TextYAlignment = Enum.TextYAlignment.Center
	N[85].Parent = N[83]
	N[86] = Instance.new("Frame")
	N[86].Name = "ChipEpique"
	N[86].Size = UDim2.new(0, 104, 1, 0)
	N[86].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[86].BorderSizePixel = 0
	N[86].LayoutOrder = 3
	N[86].Parent = N[79]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[86] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(168, 96, 226) m.Thickness = 1 m.Transparency = 0.3 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[86] end
	N[87] = Instance.new("Frame")
	N[87].Name = "Dot"
	N[87].Size = UDim2.new(0, 10, 0, 10)
	N[87].Position = UDim2.new(0, 10, 0.5, 0)
	N[87].AnchorPoint = Vector2.new(0, 0.5)
	N[87].BackgroundColor3 = Color3.fromRGB(168, 96, 226)
	N[87].BorderSizePixel = 0
	N[87].Parent = N[86]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[87] end
	N[88] = Instance.new("TextLabel")
	N[88].Name = "Label"
	N[88].Size = UDim2.new(1, -28, 1, 0)
	N[88].Position = UDim2.new(0, 26, 0, 0)
	N[88].BackgroundTransparency = 1
	N[88].BorderSizePixel = 0
	N[88].Text = "ÉPIQUE"
	N[88].Font = Enum.Font.GothamBold
	N[88].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[88].TextSize = 12
	N[88].TextXAlignment = Enum.TextXAlignment.Left
	N[88].TextYAlignment = Enum.TextYAlignment.Center
	N[88].Parent = N[86]
	N[89] = Instance.new("Frame")
	N[89].Name = "ChipDivin"
	N[89].Size = UDim2.new(0, 104, 1, 0)
	N[89].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[89].BorderSizePixel = 0
	N[89].LayoutOrder = 4
	N[89].Parent = N[79]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[89] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(40, 194, 186) m.Thickness = 1 m.Transparency = 0.3 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[89] end
	N[90] = Instance.new("Frame")
	N[90].Name = "Dot"
	N[90].Size = UDim2.new(0, 10, 0, 10)
	N[90].Position = UDim2.new(0, 10, 0.5, 0)
	N[90].AnchorPoint = Vector2.new(0, 0.5)
	N[90].BackgroundColor3 = Color3.fromRGB(40, 194, 186)
	N[90].BorderSizePixel = 0
	N[90].Parent = N[89]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[90] end
	N[91] = Instance.new("TextLabel")
	N[91].Name = "Label"
	N[91].Size = UDim2.new(1, -28, 1, 0)
	N[91].Position = UDim2.new(0, 26, 0, 0)
	N[91].BackgroundTransparency = 1
	N[91].BorderSizePixel = 0
	N[91].Text = "DIVIN"
	N[91].Font = Enum.Font.GothamBold
	N[91].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[91].TextSize = 12
	N[91].TextXAlignment = Enum.TextXAlignment.Left
	N[91].TextYAlignment = Enum.TextYAlignment.Center
	N[91].Parent = N[89]
	N[92] = Instance.new("Frame")
	N[92].Name = "SecProgression"
	N[92].Size = UDim2.new(1, -8, 0, 78)
	N[92].BackgroundTransparency = 1
	N[92].BorderSizePixel = 0
	N[92].LayoutOrder = 6
	N[92].Parent = N[11]
	N[93] = Instance.new("TextLabel")
	N[93].Name = "SecTitle"
	N[93].Size = UDim2.new(1, 0, 0, 20)
	N[93].BackgroundTransparency = 1
	N[93].BorderSizePixel = 0
	N[93].Text = "BARRE DE PROGRESSION & TEXTE D'AIDE"
	N[93].Font = Enum.Font.LuckiestGuy
	N[93].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[93].TextSize = 12
	N[93].TextXAlignment = Enum.TextXAlignment.Left
	N[93].TextYAlignment = Enum.TextYAlignment.Center
	N[93].Parent = N[92]
	N[94] = Instance.new("Frame")
	N[94].Name = "Track"
	N[94].Size = UDim2.new(1, 0, 0, 18)
	N[94].Position = UDim2.new(0, 0, 0, 28)
	N[94].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[94].BorderSizePixel = 0
	N[94].Parent = N[92]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[94] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[94] end
	N[95] = Instance.new("Frame")
	N[95].Name = "Fill"
	N[95].Size = UDim2.new(0.78, 0, 1, 0)
	N[95].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[95].BorderSizePixel = 0
	N[95].Parent = N[94]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[95] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 190, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 150, 100))}) m.Rotation = 90 m.Parent = N[95] end
	N[96] = Instance.new("TextLabel")
	N[96].Name = "Text"
	N[96].Size = UDim2.new(1, 0, 1, 0)
	N[96].BackgroundTransparency = 1
	N[96].BorderSizePixel = 0
	N[96].Text = "RENAISSANCE 78 %"
	N[96].Font = Enum.Font.LuckiestGuy
	N[96].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[96].TextSize = 12
	N[96].TextXAlignment = Enum.TextXAlignment.Center
	N[96].TextYAlignment = Enum.TextYAlignment.Center
	N[96].Parent = N[94]
	N[97] = Instance.new("TextLabel")
	N[97].Name = "Hint"
	N[97].Size = UDim2.new(1, 0, 0, 16)
	N[97].Position = UDim2.new(0, 0, 0, 54)
	N[97].BackgroundTransparency = 1
	N[97].BorderSizePixel = 0
	N[97].Text = "Le texte d'aide est en chalkMuted, taille micro, jamais en gras."
	N[97].Font = Enum.Font.GothamMedium
	N[97].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[97].TextSize = 12
	N[97].TextXAlignment = Enum.TextXAlignment.Left
	N[97].TextYAlignment = Enum.TextYAlignment.Center
	N[97].Parent = N[92]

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

gui.Parent = CONFIG.PARENT
print(("[HyperUI] %s construit : %d instances GUI"):format(GUI_NAME, 97))
