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
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 4 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[3] end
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
	N[9].Text = ""
	N[9].Parent = N[8]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[9] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[9] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[9] end
	N[10] = Instance.new("TextLabel")
	N[10].Name = "Txt"
	N[10].Size = UDim2.new(1, -8, 1, 0)
	N[10].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[10].AnchorPoint = Vector2.new(0.5, 0.5)
	N[10].BackgroundTransparency = 1
	N[10].BorderSizePixel = 0
	N[10].ZIndex = 2
	N[10].Text = "ONGLET ACTIF"
	N[10].Font = Enum.Font.LuckiestGuy
	N[10].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[10].TextSize = 15
	N[10].TextXAlignment = Enum.TextXAlignment.Center
	N[10].TextYAlignment = Enum.TextYAlignment.Center
	N[10].Parent = N[9]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[10] end
	N[11] = Instance.new("TextButton")
	N[11].Name = "TabOff"
	N[11].Size = UDim2.new(0, 150, 1, 0)
	N[11].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[11].BorderSizePixel = 0
	N[11].LayoutOrder = 2
	N[11].Text = ""
	N[11].Parent = N[8]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[11] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[11] end
	N[12] = Instance.new("TextLabel")
	N[12].Name = "Txt"
	N[12].Size = UDim2.new(1, -8, 1, 0)
	N[12].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[12].AnchorPoint = Vector2.new(0.5, 0.5)
	N[12].BackgroundTransparency = 1
	N[12].BorderSizePixel = 0
	N[12].ZIndex = 2
	N[12].Text = "ONGLET INACTIF"
	N[12].Font = Enum.Font.LuckiestGuy
	N[12].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[12].TextSize = 15
	N[12].TextXAlignment = Enum.TextXAlignment.Center
	N[12].TextYAlignment = Enum.TextYAlignment.Center
	N[12].Parent = N[11]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[12] end
	N[13] = Instance.new("ScrollingFrame")
	N[13].Name = "Body"
	N[13].Size = UDim2.new(1, -32, 1, -114)
	N[13].Position = UDim2.new(0.5, 0, 0, 98)
	N[13].AnchorPoint = Vector2.new(0.5, 0)
	N[13].BackgroundTransparency = 1
	N[13].BorderSizePixel = 0
	N[13].CanvasSize = UDim2.new(0, 0, 0, 0)
	N[13].ScrollBarThickness = 6
	N[13].AutomaticCanvasSize = Enum.AutomaticSize.Y
	N[13].Parent = N[3]
	do local m = Instance.new("UIPadding") m.PaddingTop = UDim.new(0,4) m.PaddingRight = UDim.new(0,6) m.PaddingBottom = UDim.new(0,6) m.PaddingLeft = UDim.new(0,6) m.Parent = N[13] end
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Vertical m.Padding = UDim.new(0, 10) m.HorizontalAlignment = Enum.HorizontalAlignment.Center m.VerticalAlignment = Enum.VerticalAlignment.Top m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[13] end
	N[14] = Instance.new("Frame")
	N[14].Name = "SecPisteAudio"
	N[14].Size = UDim2.new(1, -8, 0, 114)
	N[14].BackgroundTransparency = 1
	N[14].BorderSizePixel = 0
	N[14].LayoutOrder = 0
	N[14].Parent = N[13]
	N[15] = Instance.new("TextLabel")
	N[15].Name = "SecTitle"
	N[15].Size = UDim2.new(1, 0, 0, 20)
	N[15].BackgroundTransparency = 1
	N[15].BorderSizePixel = 0
	N[15].Text = "PISTE AUDIO"
	N[15].Font = Enum.Font.LuckiestGuy
	N[15].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[15].TextSize = 15
	N[15].TextXAlignment = Enum.TextXAlignment.Left
	N[15].TextYAlignment = Enum.TextYAlignment.Center
	N[15].Parent = N[14]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[15] end
	N[16] = Instance.new("TextLabel")
	N[16].Name = "Titre"
	N[16].Size = UDim2.new(1, -110, 0, 26)
	N[16].Position = UDim2.new(0, 2, 0, 28)
	N[16].BackgroundTransparency = 1
	N[16].BorderSizePixel = 0
	N[16].Text = "MUSIQUE"
	N[16].Font = Enum.Font.LuckiestGuy
	N[16].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[16].TextSize = 21
	N[16].TextXAlignment = Enum.TextXAlignment.Left
	N[16].TextYAlignment = Enum.TextYAlignment.Center
	N[16].Parent = N[14]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[16] end
	N[17] = Instance.new("TextLabel")
	N[17].Name = "Valeur"
	N[17].Size = UDim2.new(0, 100, 0, 26)
	N[17].Position = UDim2.new(1, 0, 0, 28)
	N[17].AnchorPoint = Vector2.new(1, 0)
	N[17].BackgroundTransparency = 1
	N[17].BorderSizePixel = 0
	N[17].Text = "100 %"
	N[17].Font = Enum.Font.LuckiestGuy
	N[17].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[17].TextSize = 21
	N[17].TextXAlignment = Enum.TextXAlignment.Right
	N[17].TextYAlignment = Enum.TextYAlignment.Center
	N[17].Parent = N[14]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[17] end
	N[18] = Instance.new("ImageButton")
	N[18].Name = "MuteBtn"
	N[18].Size = UDim2.new(0, 52, 0, 52)
	N[18].Position = UDim2.new(0, 0, 0, 62)
	N[18].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[18].BorderSizePixel = 0
	N[18].Image = ""
	N[18].Parent = N[14]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[18] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[18] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 170, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 108, 190))}) m.Rotation = 90 m.Parent = N[18] end
	N[19] = Instance.new("Frame")
	N[19].Name = "Gloss"
	N[19].Size = UDim2.new(1, 0, 0.5, 0)
	N[19].Position = UDim2.new(0, 0, 0, 0)
	N[19].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[19].BorderSizePixel = 0
	N[19].Parent = N[18]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[19] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[19] end
	N[20] = Instance.new("ImageLabel")
	N[20].Name = "IcoOn"
	N[20].Size = UDim2.new(0.62, 0, 0.62, 0)
	N[20].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[20].AnchorPoint = Vector2.new(0.5, 0.5)
	N[20].BackgroundTransparency = 1
	N[20].BorderSizePixel = 0
	N[20].ZIndex = 2
	N[20].Image = "rbxassetid://126420099797067"
	N[20].ScaleType = Enum.ScaleType.Fit
	N[20].Parent = N[18]
	N[21] = Instance.new("ImageLabel")
	N[21].Name = "IcoOff"
	N[21].Size = UDim2.new(0.62, 0, 0.62, 0)
	N[21].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[21].AnchorPoint = Vector2.new(0.5, 0.5)
	N[21].BackgroundTransparency = 1
	N[21].BorderSizePixel = 0
	N[21].ZIndex = 2
	N[21].Image = "rbxassetid://78540890913606"
	N[21].ScaleType = Enum.ScaleType.Fit
	N[21].ImageTransparency = 1
	N[21].Parent = N[18]
	N[22] = Instance.new("Frame")
	N[22].Name = "Track"
	N[22].Size = UDim2.new(1, -66, 0, 18)
	N[22].Position = UDim2.new(0, 66, 0, 88)
	N[22].AnchorPoint = Vector2.new(0, 0.5)
	N[22].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[22].BorderSizePixel = 0
	N[22].Parent = N[14]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[22] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[22] end
	N[23] = Instance.new("Frame")
	N[23].Name = "Fill"
	N[23].Size = UDim2.new(0.7, 0, 1, 0)
	N[23].Position = UDim2.new(0, 0, 0.5, 0)
	N[23].AnchorPoint = Vector2.new(0, 0.5)
	N[23].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[23].BorderSizePixel = 0
	N[23].Parent = N[22]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[23] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 170, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 108, 190))}) m.Rotation = 90 m.Parent = N[23] end
	N[24] = Instance.new("Frame")
	N[24].Name = "Knob"
	N[24].Size = UDim2.new(0, 28, 0, 28)
	N[24].Position = UDim2.new(0.7, 0, 0.5, 0)
	N[24].AnchorPoint = Vector2.new(0.5, 0.5)
	N[24].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[24].BorderSizePixel = 0
	N[24].Parent = N[22]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[24] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[24] end
	N[25] = Instance.new("Frame")
	N[25].Name = "SecInterrupteurs"
	N[25].Size = UDim2.new(1, -8, 0, 104)
	N[25].BackgroundTransparency = 1
	N[25].BorderSizePixel = 0
	N[25].LayoutOrder = 1
	N[25].Parent = N[13]
	N[26] = Instance.new("TextLabel")
	N[26].Name = "SecTitle"
	N[26].Size = UDim2.new(1, 0, 0, 20)
	N[26].BackgroundTransparency = 1
	N[26].BorderSizePixel = 0
	N[26].Text = "INTERRUPTEURS (ON / OFF)"
	N[26].Font = Enum.Font.LuckiestGuy
	N[26].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[26].TextSize = 15
	N[26].TextXAlignment = Enum.TextXAlignment.Left
	N[26].TextYAlignment = Enum.TextYAlignment.Center
	N[26].Parent = N[25]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[26] end
	N[27] = Instance.new("Frame")
	N[27].Name = "LigneParticules"
	N[27].Size = UDim2.new(1, 0, 0, 34)
	N[27].Position = UDim2.new(0, 0, 0, 28)
	N[27].BackgroundTransparency = 1
	N[27].BorderSizePixel = 0
	N[27].Parent = N[25]
	N[28] = Instance.new("TextLabel")
	N[28].Name = "Label"
	N[28].Size = UDim2.new(1, -80, 1, 0)
	N[28].BackgroundTransparency = 1
	N[28].BorderSizePixel = 0
	N[28].Text = "PARTICULES"
	N[28].Font = Enum.Font.LuckiestGuy
	N[28].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[28].TextSize = 21
	N[28].TextXAlignment = Enum.TextXAlignment.Left
	N[28].TextYAlignment = Enum.TextYAlignment.Center
	N[28].Parent = N[27]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[28] end
	N[29] = Instance.new("TextButton")
	N[29].Name = "Switch"
	N[29].Size = UDim2.new(0, 56, 0, 28)
	N[29].Position = UDim2.new(1, 0, 0.5, 0)
	N[29].AnchorPoint = Vector2.new(1, 0.5)
	N[29].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[29].BorderSizePixel = 0
	N[29].Text = ""
	N[29].Parent = N[27]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[29] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(15, 95, 99) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[29] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 228, 223)), ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 132, 134))}) m.Rotation = 90 m.Parent = N[29] end
	N[30] = Instance.new("Frame")
	N[30].Name = "Knob"
	N[30].Size = UDim2.new(0, 22, 0, 22)
	N[30].Position = UDim2.new(1, -14, 0.5, 0)
	N[30].AnchorPoint = Vector2.new(0.5, 0.5)
	N[30].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[30].BorderSizePixel = 0
	N[30].Parent = N[29]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[30] end
	N[31] = Instance.new("Frame")
	N[31].Name = "LigneBasseQualite"
	N[31].Size = UDim2.new(1, 0, 0, 34)
	N[31].Position = UDim2.new(0, 0, 0, 70)
	N[31].BackgroundTransparency = 1
	N[31].BorderSizePixel = 0
	N[31].Parent = N[25]
	N[32] = Instance.new("TextLabel")
	N[32].Name = "Label"
	N[32].Size = UDim2.new(1, -80, 1, 0)
	N[32].BackgroundTransparency = 1
	N[32].BorderSizePixel = 0
	N[32].Text = "MODE BASSE QUALITÉ"
	N[32].Font = Enum.Font.LuckiestGuy
	N[32].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[32].TextSize = 21
	N[32].TextXAlignment = Enum.TextXAlignment.Left
	N[32].TextYAlignment = Enum.TextYAlignment.Center
	N[32].Parent = N[31]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[32] end
	N[33] = Instance.new("TextButton")
	N[33].Name = "Switch"
	N[33].Size = UDim2.new(0, 56, 0, 28)
	N[33].Position = UDim2.new(1, 0, 0.5, 0)
	N[33].AnchorPoint = Vector2.new(1, 0.5)
	N[33].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[33].BorderSizePixel = 0
	N[33].Text = ""
	N[33].Parent = N[31]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[33] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[33] end
	N[34] = Instance.new("Frame")
	N[34].Name = "Knob"
	N[34].Size = UDim2.new(0, 22, 0, 22)
	N[34].Position = UDim2.new(0, 14, 0.5, 0)
	N[34].AnchorPoint = Vector2.new(0.5, 0.5)
	N[34].BackgroundColor3 = Color3.fromRGB(176, 200, 170)
	N[34].BorderSizePixel = 0
	N[34].Parent = N[33]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[34] end
	N[35] = Instance.new("Frame")
	N[35].Name = "SecBoutons"
	N[35].Size = UDim2.new(1, -8, 0, 76)
	N[35].BackgroundTransparency = 1
	N[35].BorderSizePixel = 0
	N[35].LayoutOrder = 2
	N[35].Parent = N[13]
	N[36] = Instance.new("TextLabel")
	N[36].Name = "SecTitle"
	N[36].Size = UDim2.new(1, 0, 0, 20)
	N[36].BackgroundTransparency = 1
	N[36].BorderSizePixel = 0
	N[36].Text = "BOUTONS"
	N[36].Font = Enum.Font.LuckiestGuy
	N[36].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[36].TextSize = 15
	N[36].TextXAlignment = Enum.TextXAlignment.Left
	N[36].TextYAlignment = Enum.TextYAlignment.Center
	N[36].Parent = N[35]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[36] end
	N[37] = Instance.new("Frame")
	N[37].Name = "Btns"
	N[37].Size = UDim2.new(1, 0, 0, 44)
	N[37].Position = UDim2.new(0, 0, 0, 28)
	N[37].BackgroundTransparency = 1
	N[37].BorderSizePixel = 0
	N[37].Parent = N[35]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 10) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[37] end
	N[38] = Instance.new("TextButton")
	N[38].Name = "PrimaryBtn"
	N[38].Size = UDim2.new(0, 170, 1, 0)
	N[38].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[38].BorderSizePixel = 0
	N[38].LayoutOrder = 1
	N[38].Text = ""
	N[38].Parent = N[37]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[38] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[38] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[38] end
	N[39] = Instance.new("TextLabel")
	N[39].Name = "Txt"
	N[39].Size = UDim2.new(1, -8, 1, 0)
	N[39].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[39].AnchorPoint = Vector2.new(0.5, 0.5)
	N[39].BackgroundTransparency = 1
	N[39].BorderSizePixel = 0
	N[39].ZIndex = 2
	N[39].Text = "VALIDER"
	N[39].Font = Enum.Font.LuckiestGuy
	N[39].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[39].TextSize = 16
	N[39].TextXAlignment = Enum.TextXAlignment.Center
	N[39].TextYAlignment = Enum.TextYAlignment.Center
	N[39].Parent = N[38]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[39] end
	N[40] = Instance.new("TextButton")
	N[40].Name = "SecondaryBtn"
	N[40].Size = UDim2.new(0, 170, 1, 0)
	N[40].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[40].BorderSizePixel = 0
	N[40].LayoutOrder = 2
	N[40].Text = ""
	N[40].Parent = N[37]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[40] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(28, 58, 30) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[40] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 122, 62)), ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 90, 48))}) m.Rotation = 90 m.Parent = N[40] end
	N[41] = Instance.new("TextLabel")
	N[41].Name = "Txt"
	N[41].Size = UDim2.new(1, -8, 1, 0)
	N[41].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[41].AnchorPoint = Vector2.new(0.5, 0.5)
	N[41].BackgroundTransparency = 1
	N[41].BorderSizePixel = 0
	N[41].ZIndex = 2
	N[41].Text = "SECONDAIRE"
	N[41].Font = Enum.Font.LuckiestGuy
	N[41].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[41].TextSize = 16
	N[41].TextXAlignment = Enum.TextXAlignment.Center
	N[41].TextYAlignment = Enum.TextYAlignment.Center
	N[41].Parent = N[40]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(28, 58, 30) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[41] end
	N[42] = Instance.new("TextButton")
	N[42].Name = "DangerBtn"
	N[42].Size = UDim2.new(0, 150, 1, 0)
	N[42].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[42].BorderSizePixel = 0
	N[42].LayoutOrder = 3
	N[42].Text = ""
	N[42].Parent = N[37]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[42] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(124, 30, 28) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[42] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(236, 112, 102)), ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 60, 56))}) m.Rotation = 90 m.Parent = N[42] end
	N[43] = Instance.new("TextLabel")
	N[43].Name = "Txt"
	N[43].Size = UDim2.new(1, -8, 1, 0)
	N[43].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[43].AnchorPoint = Vector2.new(0.5, 0.5)
	N[43].BackgroundTransparency = 1
	N[43].BorderSizePixel = 0
	N[43].ZIndex = 2
	N[43].Text = "SUPPRIMER"
	N[43].Font = Enum.Font.LuckiestGuy
	N[43].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[43].TextSize = 16
	N[43].TextXAlignment = Enum.TextXAlignment.Center
	N[43].TextYAlignment = Enum.TextYAlignment.Center
	N[43].Parent = N[42]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(124, 30, 28) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[43] end
	N[44] = Instance.new("TextButton")
	N[44].Name = "DiscordBtn"
	N[44].Size = UDim2.new(0, 150, 1, 0)
	N[44].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[44].BorderSizePixel = 0
	N[44].LayoutOrder = 4
	N[44].Text = ""
	N[44].Parent = N[37]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[44] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(60, 69, 165) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[44] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(88, 101, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(71, 82, 196))}) m.Rotation = 90 m.Parent = N[44] end
	N[45] = Instance.new("TextLabel")
	N[45].Name = "Txt"
	N[45].Size = UDim2.new(1, -8, 1, 0)
	N[45].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[45].AnchorPoint = Vector2.new(0.5, 0.5)
	N[45].BackgroundTransparency = 1
	N[45].BorderSizePixel = 0
	N[45].ZIndex = 2
	N[45].Text = "DISCORD"
	N[45].Font = Enum.Font.LuckiestGuy
	N[45].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[45].TextSize = 16
	N[45].TextXAlignment = Enum.TextXAlignment.Center
	N[45].TextYAlignment = Enum.TextYAlignment.Center
	N[45].Parent = N[44]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(60, 69, 165) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[45] end
	N[46] = Instance.new("Frame")
	N[46].Name = "SecCartes"
	N[46].Size = UDim2.new(1, -8, 0, 186)
	N[46].BackgroundTransparency = 1
	N[46].BorderSizePixel = 0
	N[46].LayoutOrder = 3
	N[46].Parent = N[13]
	N[47] = Instance.new("TextLabel")
	N[47].Name = "SecTitle"
	N[47].Size = UDim2.new(1, 0, 0, 20)
	N[47].BackgroundTransparency = 1
	N[47].BorderSizePixel = 0
	N[47].Text = "CARTE DE CRÉATURE (LISERÉ DE RARETÉ)"
	N[47].Font = Enum.Font.LuckiestGuy
	N[47].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[47].TextSize = 15
	N[47].TextXAlignment = Enum.TextXAlignment.Left
	N[47].TextYAlignment = Enum.TextYAlignment.Center
	N[47].Parent = N[46]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[47] end
	N[48] = Instance.new("Frame")
	N[48].Name = "Cards"
	N[48].Size = UDim2.new(1, 0, 0, 154)
	N[48].Position = UDim2.new(0, 0, 0, 28)
	N[48].BackgroundTransparency = 1
	N[48].BorderSizePixel = 0
	N[48].Parent = N[46]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 10) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[48] end
	N[49] = Instance.new("Frame")
	N[49].Name = "CardRare"
	N[49].Size = UDim2.new(0, 132, 1, 0)
	N[49].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[49].BorderSizePixel = 0
	N[49].ClipsDescendants = true
	N[49].LayoutOrder = 1
	N[49].Parent = N[48]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[49] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[49] end
	N[50] = Instance.new("Frame")
	N[50].Name = "Liseré"
	N[50].Size = UDim2.new(1, 0, 0, 5)
	N[50].BackgroundColor3 = Color3.fromRGB(64, 150, 236)
	N[50].BorderSizePixel = 0
	N[50].Parent = N[49]
	N[51] = Instance.new("ImageLabel")
	N[51].Name = "Thumb"
	N[51].Size = UDim2.new(1, -20, 0, 76)
	N[51].Position = UDim2.new(0.5, 0, 0, 15)
	N[51].AnchorPoint = Vector2.new(0.5, 0)
	N[51].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[51].BorderSizePixel = 0
	N[51].Image = "rbxassetid://THUMB"
	N[51].ScaleType = Enum.ScaleType.Fit
	N[51].Parent = N[49]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[51] end
	N[52] = Instance.new("TextLabel")
	N[52].Name = "Name"
	N[52].Size = UDim2.new(1, -16, 0, 18)
	N[52].Position = UDim2.new(0.5, 0, 0, 98)
	N[52].AnchorPoint = Vector2.new(0.5, 0)
	N[52].BackgroundTransparency = 1
	N[52].BorderSizePixel = 0
	N[52].Text = "Tralalero Tralala"
	N[52].Font = Enum.Font.GothamBold
	N[52].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[52].TextSize = 13
	N[52].TextXAlignment = Enum.TextXAlignment.Center
	N[52].TextYAlignment = Enum.TextYAlignment.Center
	N[52].Parent = N[49]
	N[53] = Instance.new("TextLabel")
	N[53].Name = "Rate"
	N[53].Size = UDim2.new(1, -16, 0, 16)
	N[53].Position = UDim2.new(0.5, 0, 0, 120)
	N[53].AnchorPoint = Vector2.new(0.5, 0)
	N[53].BackgroundTransparency = 1
	N[53].BorderSizePixel = 0
	N[53].Text = "42 $/s"
	N[53].Font = Enum.Font.LuckiestGuy
	N[53].TextColor3 = Color3.fromRGB(52, 190, 130)
	N[53].TextSize = 12
	N[53].TextXAlignment = Enum.TextXAlignment.Center
	N[53].TextYAlignment = Enum.TextYAlignment.Center
	N[53].Parent = N[49]
	N[54] = Instance.new("Frame")
	N[54].Name = "CardLegend"
	N[54].Size = UDim2.new(0, 132, 1, 0)
	N[54].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[54].BorderSizePixel = 0
	N[54].ClipsDescendants = true
	N[54].LayoutOrder = 2
	N[54].Parent = N[48]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[54] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(240, 178, 54) m.Thickness = 1.5 m.Transparency = 0.4 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[54] end
	N[55] = Instance.new("Frame")
	N[55].Name = "Liseré"
	N[55].Size = UDim2.new(1, 0, 0, 5)
	N[55].BackgroundColor3 = Color3.fromRGB(240, 178, 54)
	N[55].BorderSizePixel = 0
	N[55].Parent = N[54]
	N[56] = Instance.new("ImageLabel")
	N[56].Name = "Thumb"
	N[56].Size = UDim2.new(1, -20, 0, 76)
	N[56].Position = UDim2.new(0.5, 0, 0, 15)
	N[56].AnchorPoint = Vector2.new(0.5, 0)
	N[56].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[56].BorderSizePixel = 0
	N[56].Image = "rbxassetid://THUMB"
	N[56].ScaleType = Enum.ScaleType.Fit
	N[56].Parent = N[54]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[56] end
	N[57] = Instance.new("TextLabel")
	N[57].Name = "Name"
	N[57].Size = UDim2.new(1, -16, 0, 18)
	N[57].Position = UDim2.new(0.5, 0, 0, 98)
	N[57].AnchorPoint = Vector2.new(0.5, 0)
	N[57].BackgroundTransparency = 1
	N[57].BorderSizePixel = 0
	N[57].Text = "Tung Tung Sahur"
	N[57].Font = Enum.Font.GothamBold
	N[57].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[57].TextSize = 13
	N[57].TextXAlignment = Enum.TextXAlignment.Center
	N[57].TextYAlignment = Enum.TextYAlignment.Center
	N[57].Parent = N[54]
	N[58] = Instance.new("TextLabel")
	N[58].Name = "Rate"
	N[58].Size = UDim2.new(1, -16, 0, 16)
	N[58].Position = UDim2.new(0.5, 0, 0, 120)
	N[58].AnchorPoint = Vector2.new(0.5, 0)
	N[58].BackgroundTransparency = 1
	N[58].BorderSizePixel = 0
	N[58].Text = "2,1 k $/s"
	N[58].Font = Enum.Font.LuckiestGuy
	N[58].TextColor3 = Color3.fromRGB(52, 190, 130)
	N[58].TextSize = 12
	N[58].TextXAlignment = Enum.TextXAlignment.Center
	N[58].TextYAlignment = Enum.TextYAlignment.Center
	N[58].Parent = N[54]
	N[59] = Instance.new("Frame")
	N[59].Name = "CardLocked"
	N[59].Size = UDim2.new(0, 132, 1, 0)
	N[59].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[59].BorderSizePixel = 0
	N[59].ClipsDescendants = true
	N[59].LayoutOrder = 3
	N[59].Parent = N[48]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[59] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[59] end
	N[60] = Instance.new("Frame")
	N[60].Name = "Liseré"
	N[60].Size = UDim2.new(1, 0, 0, 5)
	N[60].BackgroundColor3 = Color3.fromRGB(90, 98, 116)
	N[60].BorderSizePixel = 0
	N[60].Parent = N[59]
	N[61] = Instance.new("ImageLabel")
	N[61].Name = "Thumb"
	N[61].Size = UDim2.new(1, -20, 0, 76)
	N[61].Position = UDim2.new(0.5, 0, 0, 15)
	N[61].AnchorPoint = Vector2.new(0.5, 0)
	N[61].BackgroundColor3 = Color3.fromRGB(88, 148, 76)
	N[61].BorderSizePixel = 0
	N[61].Image = ""
	N[61].ScaleType = Enum.ScaleType.Fit
	N[61].Parent = N[59]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[61] end
	N[62] = Instance.new("TextLabel")
	N[62].Name = "Q"
	N[62].Size = UDim2.new(1, 0, 1, 0)
	N[62].BackgroundTransparency = 1
	N[62].BorderSizePixel = 0
	N[62].Text = "?"
	N[62].Font = Enum.Font.LuckiestGuy
	N[62].TextColor3 = Color3.fromRGB(176, 200, 170)
	N[62].TextSize = 34
	N[62].TextXAlignment = Enum.TextXAlignment.Center
	N[62].TextYAlignment = Enum.TextYAlignment.Center
	N[62].Parent = N[61]
	N[63] = Instance.new("TextLabel")
	N[63].Name = "Name"
	N[63].Size = UDim2.new(1, -16, 0, 18)
	N[63].Position = UDim2.new(0.5, 0, 0, 98)
	N[63].AnchorPoint = Vector2.new(0.5, 0)
	N[63].BackgroundTransparency = 1
	N[63].BorderSizePixel = 0
	N[63].Text = "? ? ?"
	N[63].Font = Enum.Font.GothamBold
	N[63].TextColor3 = Color3.fromRGB(176, 200, 170)
	N[63].TextSize = 13
	N[63].TextXAlignment = Enum.TextXAlignment.Center
	N[63].TextYAlignment = Enum.TextYAlignment.Center
	N[63].Parent = N[59]
	N[64] = Instance.new("TextLabel")
	N[64].Name = "Rate"
	N[64].Size = UDim2.new(1, -16, 0, 16)
	N[64].Position = UDim2.new(0.5, 0, 0, 120)
	N[64].AnchorPoint = Vector2.new(0.5, 0)
	N[64].BackgroundTransparency = 1
	N[64].BorderSizePixel = 0
	N[64].Text = "verrouillé"
	N[64].Font = Enum.Font.GothamMedium
	N[64].TextColor3 = Color3.fromRGB(176, 200, 170)
	N[64].TextSize = 12
	N[64].TextXAlignment = Enum.TextXAlignment.Center
	N[64].TextYAlignment = Enum.TextYAlignment.Center
	N[64].Parent = N[59]
	N[65] = Instance.new("Frame")
	N[65].Name = "SecBadges"
	N[65].Size = UDim2.new(1, -8, 0, 70)
	N[65].BackgroundTransparency = 1
	N[65].BorderSizePixel = 0
	N[65].LayoutOrder = 4
	N[65].Parent = N[13]
	N[66] = Instance.new("TextLabel")
	N[66].Name = "SecTitle"
	N[66].Size = UDim2.new(1, 0, 0, 20)
	N[66].BackgroundTransparency = 1
	N[66].BorderSizePixel = 0
	N[66].Text = "BADGE DE MONNAIE & PUCES DE RARETÉ"
	N[66].Font = Enum.Font.LuckiestGuy
	N[66].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[66].TextSize = 15
	N[66].TextXAlignment = Enum.TextXAlignment.Left
	N[66].TextYAlignment = Enum.TextYAlignment.Center
	N[66].Parent = N[65]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[66] end
	N[67] = Instance.new("Frame")
	N[67].Name = "Chips"
	N[67].Size = UDim2.new(1, 0, 0, 34)
	N[67].Position = UDim2.new(0, 0, 0, 28)
	N[67].BackgroundTransparency = 1
	N[67].BorderSizePixel = 0
	N[67].Parent = N[65]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[67] end
	N[68] = Instance.new("Frame")
	N[68].Name = "CashBadge"
	N[68].Size = UDim2.new(0, 130, 1, 0)
	N[68].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[68].BorderSizePixel = 0
	N[68].LayoutOrder = 1
	N[68].Parent = N[67]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[68] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1.5 m.Transparency = 0.35 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[68] end
	N[69] = Instance.new("Frame")
	N[69].Name = "Coin"
	N[69].Size = UDim2.new(0, 22, 0, 22)
	N[69].Position = UDim2.new(0, 6, 0.5, 0)
	N[69].AnchorPoint = Vector2.new(0, 0.5)
	N[69].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[69].BorderSizePixel = 0
	N[69].Parent = N[68]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[69] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[69] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[69] end
	N[70] = Instance.new("TextLabel")
	N[70].Name = "Amount"
	N[70].Size = UDim2.new(1, -40, 1, 0)
	N[70].Position = UDim2.new(0, 34, 0, 0)
	N[70].BackgroundTransparency = 1
	N[70].BorderSizePixel = 0
	N[70].Text = "1,25 M $"
	N[70].Font = Enum.Font.LuckiestGuy
	N[70].TextColor3 = Color3.fromRGB(240, 190, 92)
	N[70].TextSize = 14
	N[70].TextXAlignment = Enum.TextXAlignment.Left
	N[70].TextYAlignment = Enum.TextYAlignment.Center
	N[70].Parent = N[68]
	N[71] = Instance.new("Frame")
	N[71].Name = "ChipCommun"
	N[71].Size = UDim2.new(0, 104, 1, 0)
	N[71].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[71].BorderSizePixel = 0
	N[71].LayoutOrder = 2
	N[71].Parent = N[67]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[71] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[71] end
	N[72] = Instance.new("Frame")
	N[72].Name = "Dot"
	N[72].Size = UDim2.new(0, 10, 0, 10)
	N[72].Position = UDim2.new(0, 10, 0.5, 0)
	N[72].AnchorPoint = Vector2.new(0, 0.5)
	N[72].BackgroundColor3 = Color3.fromRGB(128, 141, 160)
	N[72].BorderSizePixel = 0
	N[72].Parent = N[71]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[72] end
	N[73] = Instance.new("TextLabel")
	N[73].Name = "Label"
	N[73].Size = UDim2.new(1, -28, 1, 0)
	N[73].Position = UDim2.new(0, 26, 0, 0)
	N[73].BackgroundTransparency = 1
	N[73].BorderSizePixel = 0
	N[73].Text = "COMMUN"
	N[73].Font = Enum.Font.GothamBold
	N[73].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[73].TextSize = 12
	N[73].TextXAlignment = Enum.TextXAlignment.Left
	N[73].TextYAlignment = Enum.TextYAlignment.Center
	N[73].Parent = N[71]
	N[74] = Instance.new("Frame")
	N[74].Name = "ChipEpique"
	N[74].Size = UDim2.new(0, 104, 1, 0)
	N[74].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[74].BorderSizePixel = 0
	N[74].LayoutOrder = 3
	N[74].Parent = N[67]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[74] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(168, 96, 226) m.Thickness = 1 m.Transparency = 0.3 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[74] end
	N[75] = Instance.new("Frame")
	N[75].Name = "Dot"
	N[75].Size = UDim2.new(0, 10, 0, 10)
	N[75].Position = UDim2.new(0, 10, 0.5, 0)
	N[75].AnchorPoint = Vector2.new(0, 0.5)
	N[75].BackgroundColor3 = Color3.fromRGB(168, 96, 226)
	N[75].BorderSizePixel = 0
	N[75].Parent = N[74]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[75] end
	N[76] = Instance.new("TextLabel")
	N[76].Name = "Label"
	N[76].Size = UDim2.new(1, -28, 1, 0)
	N[76].Position = UDim2.new(0, 26, 0, 0)
	N[76].BackgroundTransparency = 1
	N[76].BorderSizePixel = 0
	N[76].Text = "ÉPIQUE"
	N[76].Font = Enum.Font.GothamBold
	N[76].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[76].TextSize = 12
	N[76].TextXAlignment = Enum.TextXAlignment.Left
	N[76].TextYAlignment = Enum.TextYAlignment.Center
	N[76].Parent = N[74]
	N[77] = Instance.new("Frame")
	N[77].Name = "ChipDivin"
	N[77].Size = UDim2.new(0, 104, 1, 0)
	N[77].BackgroundColor3 = Color3.fromRGB(92, 148, 80)
	N[77].BorderSizePixel = 0
	N[77].LayoutOrder = 4
	N[77].Parent = N[67]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[77] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(40, 194, 186) m.Thickness = 1 m.Transparency = 0.3 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[77] end
	N[78] = Instance.new("Frame")
	N[78].Name = "Dot"
	N[78].Size = UDim2.new(0, 10, 0, 10)
	N[78].Position = UDim2.new(0, 10, 0.5, 0)
	N[78].AnchorPoint = Vector2.new(0, 0.5)
	N[78].BackgroundColor3 = Color3.fromRGB(40, 194, 186)
	N[78].BorderSizePixel = 0
	N[78].Parent = N[77]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[78] end
	N[79] = Instance.new("TextLabel")
	N[79].Name = "Label"
	N[79].Size = UDim2.new(1, -28, 1, 0)
	N[79].Position = UDim2.new(0, 26, 0, 0)
	N[79].BackgroundTransparency = 1
	N[79].BorderSizePixel = 0
	N[79].Text = "DIVIN"
	N[79].Font = Enum.Font.GothamBold
	N[79].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[79].TextSize = 12
	N[79].TextXAlignment = Enum.TextXAlignment.Left
	N[79].TextYAlignment = Enum.TextYAlignment.Center
	N[79].Parent = N[77]
	N[80] = Instance.new("Frame")
	N[80].Name = "SecProgression"
	N[80].Size = UDim2.new(1, -8, 0, 54)
	N[80].BackgroundTransparency = 1
	N[80].BorderSizePixel = 0
	N[80].LayoutOrder = 5
	N[80].Parent = N[13]
	N[81] = Instance.new("TextLabel")
	N[81].Name = "SecTitle"
	N[81].Size = UDim2.new(1, 0, 0, 20)
	N[81].BackgroundTransparency = 1
	N[81].BorderSizePixel = 0
	N[81].Text = "BARRE DE PROGRESSION"
	N[81].Font = Enum.Font.LuckiestGuy
	N[81].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[81].TextSize = 15
	N[81].TextXAlignment = Enum.TextXAlignment.Left
	N[81].TextYAlignment = Enum.TextYAlignment.Center
	N[81].Parent = N[80]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[81] end
	N[82] = Instance.new("Frame")
	N[82].Name = "Track"
	N[82].Size = UDim2.new(1, 0, 0, 18)
	N[82].Position = UDim2.new(0, 0, 0, 28)
	N[82].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[82].BorderSizePixel = 0
	N[82].Parent = N[80]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[82] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(46, 88, 46) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[82] end
	N[83] = Instance.new("Frame")
	N[83].Name = "Fill"
	N[83].Size = UDim2.new(0.78, 0, 1, 0)
	N[83].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[83].BorderSizePixel = 0
	N[83].Parent = N[82]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[83] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 190, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 150, 100))}) m.Rotation = 90 m.Parent = N[83] end
	N[84] = Instance.new("TextLabel")
	N[84].Name = "Text"
	N[84].Size = UDim2.new(1, 0, 1, 0)
	N[84].BackgroundTransparency = 1
	N[84].BorderSizePixel = 0
	N[84].Text = "RENAISSANCE 78 %"
	N[84].Font = Enum.Font.LuckiestGuy
	N[84].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[84].TextSize = 12
	N[84].TextXAlignment = Enum.TextXAlignment.Center
	N[84].TextYAlignment = Enum.TextYAlignment.Center
	N[84].Parent = N[82]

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
print(("[HyperUI] %s construit : %d instances GUI"):format(GUI_NAME, 84))
