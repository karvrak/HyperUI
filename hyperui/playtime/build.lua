--------------------------------------------------------------------
-- PlaytimeGUI — genere par HyperUI depuis ui.json
-- NE PAS EDITER A LA MAIN : modifier ui.json puis relancer build.mjs.
-- A executer dans la barre de commande de Roblox Studio, ou via run_code (MCP).
-- Reexecutable sans risque : remplace la ScreenGui existante du meme nom.
--------------------------------------------------------------------

local CONFIG = {
	PARENT = game:GetService("StarterGui"),  -- StarterGui (defaut) ; ou un PlayerGui pour tester en Play
	REPLACE_EXISTING = true,
}

local GUI_NAME = "PlaytimeGUI"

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
	N[3].Size = UDim2.new(0.74, 0, 0.9, 0)
	N[3].Position = UDim2.new(0.5, 0, 0.54, 0)
	N[3].AnchorPoint = Vector2.new(0.5, 0.5)
	N[3].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[3].BorderSizePixel = 0
	N[3].Active = true
	N[3].ZIndex = 2
	N[3].Parent = N[1]
	N[3]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-44,0.88,0],\"position\":[0.5,0,0.5,0]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 28) m.Parent = N[3] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 4 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[3] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(54, 102, 52))}) m.Rotation = 45 m.Parent = N[3] end
	do local m = Instance.new("UISizeConstraint") m.MinSize = Vector2.new(300, 340) m.MaxSize = Vector2.new(920, 470) m.Parent = N[3] end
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
	N[5].Size = UDim2.new(1, -190, 0, 44)
	N[5].Position = UDim2.new(0, 24, 0, 14)
	N[5].AnchorPoint = Vector2.new(0, 1)
	N[5].BackgroundTransparency = 1
	N[5].BorderSizePixel = 0
	N[5].ZIndex = 6
	N[5].Text = "TEMPS DE JEU"
	N[5].Font = Enum.Font.LuckiestGuy
	N[5].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[5].TextScaled = true
	N[5].TextXAlignment = Enum.TextXAlignment.Left
	N[5].TextYAlignment = Enum.TextYAlignment.Center
	N[5].Parent = N[3]
	N[5]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-120,0,38]}}")
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[5] end
	N[6] = Instance.new("Frame")
	N[6].Name = "Header"
	N[6].Size = UDim2.new(1, 0, 0, 46)
	N[6].Position = UDim2.new(0, 0, 0, 0)
	N[6].BackgroundTransparency = 1
	N[6].BorderSizePixel = 0
	N[6].Parent = N[3]
	N[7] = Instance.new("TextLabel")
	N[7].Name = "SessionChip"
	N[7].Size = UDim2.new(0, 260, 0, 24)
	N[7].Position = UDim2.new(0, 22, 0, 20)
	N[7].AnchorPoint = Vector2.new(0, 0)
	N[7].BackgroundTransparency = 1
	N[7].BorderSizePixel = 0
	N[7].Text = "Aujourd'hui : 5m05"
	N[7].Font = Enum.Font.GothamBold
	N[7].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[7].TextSize = 15
	N[7].TextXAlignment = Enum.TextXAlignment.Left
	N[7].TextYAlignment = Enum.TextYAlignment.Center
	N[7].Parent = N[6]
	N[7]:SetAttribute("HResV", "{\"portrait\":{\"size\":[0,200,0,22]}}")
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[7] end
	N[8] = Instance.new("ImageButton")
	N[8].Name = "Close"
	N[8].Size = UDim2.new(0, 54, 0, 54)
	N[8].Position = UDim2.new(1, -12, 0, 6)
	N[8].AnchorPoint = Vector2.new(0.5, 0.5)
	N[8].BackgroundTransparency = 1
	N[8].BorderSizePixel = 0
	N[8].ZIndex = 6
	N[8].Image = ""
	N[8].Parent = N[6]
	N[9] = Instance.new("ImageLabel")
	N[9].Name = "Ico"
	N[9].Size = UDim2.new(1, 0, 1, 0)
	N[9].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[9].AnchorPoint = Vector2.new(0.5, 0.5)
	N[9].BackgroundTransparency = 1
	N[9].BorderSizePixel = 0
	N[9].ZIndex = 2
	N[9].Image = "rbxassetid://17368208554"
	N[9].ScaleType = Enum.ScaleType.Fit
	N[9].Parent = N[8]
	N[10] = Instance.new("Frame")
	N[10].Name = "Progress"
	N[10].Size = UDim2.new(1, -40, 0, 20)
	N[10].Position = UDim2.new(0.5, 0, 0, 52)
	N[10].AnchorPoint = Vector2.new(0.5, 0)
	N[10].BackgroundTransparency = 1
	N[10].BorderSizePixel = 0
	N[10].Parent = N[3]
	N[11] = Instance.new("Frame")
	N[11].Name = "Track"
	N[11].Size = UDim2.new(1, 0, 1, 0)
	N[11].BackgroundColor3 = Color3.fromRGB(44, 84, 44)
	N[11].BorderSizePixel = 0
	N[11].Parent = N[10]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[11] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[11] end
	N[12] = Instance.new("Frame")
	N[12].Name = "Fill"
	N[12].Size = UDim2.new(0.35, 0, 1, 0)
	N[12].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[12].BorderSizePixel = 0
	N[12].Parent = N[11]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[12] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[12] end
	N[13] = Instance.new("Frame")
	N[13].Name = "Gloss"
	N[13].Size = UDim2.new(1, -8, 0, 6)
	N[13].Position = UDim2.new(0.5, 0, 0, 3)
	N[13].AnchorPoint = Vector2.new(0.5, 0)
	N[13].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[13].BorderSizePixel = 0
	N[13].Parent = N[12]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[13] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[13] end
	N[14] = Instance.new("Frame")
	N[14].Name = "Board"
	N[14].Size = UDim2.new(1, -40, 1, -124)
	N[14].Position = UDim2.new(0.5, 0, 0, 82)
	N[14].AnchorPoint = Vector2.new(0.5, 0)
	N[14].BackgroundTransparency = 1
	N[14].BorderSizePixel = 0
	N[14].Parent = N[3]
	N[14]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-32,1,-118]}}")
	N[15] = Instance.new("Frame")
	N[15].Name = "Tiers"
	N[15].Size = UDim2.new(0.76, -10, 1, 0)
	N[15].Position = UDim2.new(0, 0, 0, 0)
	N[15].BackgroundTransparency = 1
	N[15].BorderSizePixel = 0
	N[15].Parent = N[14]
	N[15]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0.68,-8],\"position\":[0,0,0,0]}}")
	N[16] = Instance.new("Frame")
	N[16].Name = "Row1"
	N[16].Size = UDim2.new(1, 0, 0.5, -5)
	N[16].Position = UDim2.new(0, 0, 0, 0)
	N[16].AnchorPoint = Vector2.new(0, 0)
	N[16].BackgroundTransparency = 1
	N[16].BorderSizePixel = 0
	N[16].Parent = N[15]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[16] end
	N[17] = Instance.new("TextButton")
	N[17].Name = "Tier1"
	N[17].Size = UDim2.new(0.25, -5, 1, 0)
	N[17].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[17].BorderSizePixel = 0
	N[17].ClipsDescendants = true
	N[17].LayoutOrder = 1
	N[17].AutoButtonColor = false
	N[17].Text = ""
	N[17].Parent = N[16]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[17] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[17] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[17] end
	N[18] = Instance.new("CanvasGroup")
	N[18].Name = "Fond"
	N[18].Size = UDim2.new(1, 0, 1, 0)
	N[18].Position = UDim2.new(0, 0, 0, 0)
	N[18].BackgroundTransparency = 1
	N[18].BorderSizePixel = 0
	N[18].ZIndex = 1
	N[18].Parent = N[17]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[18] end
	N[19] = Instance.new("ImageLabel")
	N[19].Name = "Burst"
	N[19].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[19].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[19].AnchorPoint = Vector2.new(0.5, 0.5)
	N[19].BackgroundTransparency = 1
	N[19].BorderSizePixel = 0
	N[19].Image = "rbxassetid://125970712929671"
	N[19].ScaleType = Enum.ScaleType.Fit
	N[19].ImageTransparency = 0.46
	N[19].Parent = N[18]
	N[20] = Instance.new("Frame")
	N[20].Name = "Gloss"
	N[20].Size = UDim2.new(1, 0, 0.5, 0)
	N[20].Position = UDim2.new(0, 0, 0, 0)
	N[20].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[20].BorderSizePixel = 0
	N[20].ZIndex = 1
	N[20].Parent = N[17]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[20] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[20] end
	N[21] = Instance.new("Frame")
	N[21].Name = "Well"
	N[21].Size = UDim2.new(0.88, 0, 0.56, 0)
	N[21].Position = UDim2.new(0.5, 0, 0.4, 0)
	N[21].AnchorPoint = Vector2.new(0.5, 0.5)
	N[21].BackgroundTransparency = 1
	N[21].BorderSizePixel = 0
	N[21].ZIndex = 2
	N[21].Parent = N[17]
	N[22] = Instance.new("TextLabel")
	N[22].Name = "Emoji"
	N[22].Size = UDim2.new(1, 0, 1, 0)
	N[22].BackgroundTransparency = 1
	N[22].BorderSizePixel = 0
	N[22].Text = ""
	N[22].Font = Enum.Font.GothamBold
	N[22].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[22].TextScaled = true
	N[22].TextXAlignment = Enum.TextXAlignment.Center
	N[22].TextYAlignment = Enum.TextYAlignment.Center
	N[22].Parent = N[21]
	N[23] = Instance.new("TextLabel")
	N[23].Name = "Time"
	N[23].Size = UDim2.new(1, -8, 0, 20)
	N[23].Position = UDim2.new(0.5, 0, 1, -28)
	N[23].AnchorPoint = Vector2.new(0.5, 1)
	N[23].BackgroundTransparency = 1
	N[23].BorderSizePixel = 0
	N[23].ZIndex = 3
	N[23].Text = "5 min"
	N[23].Font = Enum.Font.LuckiestGuy
	N[23].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[23].TextScaled = true
	N[23].TextXAlignment = Enum.TextXAlignment.Center
	N[23].TextYAlignment = Enum.TextYAlignment.Center
	N[23].Parent = N[17]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[23] end
	N[24] = Instance.new("TextLabel")
	N[24].Name = "Rar"
	N[24].Size = UDim2.new(1, -8, 0, 18)
	N[24].Position = UDim2.new(0.5, 0, 1, -6)
	N[24].AnchorPoint = Vector2.new(0.5, 1)
	N[24].BackgroundTransparency = 1
	N[24].BorderSizePixel = 0
	N[24].ZIndex = 3
	N[24].Text = "1 k $"
	N[24].Font = Enum.Font.GothamBold
	N[24].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[24].TextScaled = true
	N[24].TextXAlignment = Enum.TextXAlignment.Center
	N[24].TextYAlignment = Enum.TextYAlignment.Center
	N[24].Parent = N[17]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[24] end
	N[25] = Instance.new("Frame")
	N[25].Name = "Lock"
	N[25].Size = UDim2.new(1, 0, 1, 0)
	N[25].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[25].BackgroundTransparency = 0.5
	N[25].BorderSizePixel = 0
	N[25].ZIndex = 7
	N[25].Parent = N[17]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[25] end
	N[26] = Instance.new("ImageLabel")
	N[26].Name = "Padlock"
	N[26].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[26].Position = UDim2.new(0.5, 0, 0.38, 0)
	N[26].AnchorPoint = Vector2.new(0.5, 0.5)
	N[26].BackgroundTransparency = 1
	N[26].BorderSizePixel = 0
	N[26].ZIndex = 8
	N[26].Image = "rbxassetid://17368080973"
	N[26].ScaleType = Enum.ScaleType.Fit
	N[26].Parent = N[25]
	N[27] = Instance.new("TextLabel")
	N[27].Name = "Text"
	N[27].Size = UDim2.new(1, -8, 0, 20)
	N[27].Position = UDim2.new(0.5, 0, 0.74, 0)
	N[27].AnchorPoint = Vector2.new(0.5, 0.5)
	N[27].BackgroundTransparency = 1
	N[27].BorderSizePixel = 0
	N[27].ZIndex = 9
	N[27].Text = ""
	N[27].Font = Enum.Font.LuckiestGuy
	N[27].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[27].TextScaled = true
	N[27].TextXAlignment = Enum.TextXAlignment.Center
	N[27].TextYAlignment = Enum.TextYAlignment.Center
	N[27].Parent = N[25]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[27] end
	N[28] = Instance.new("TextButton")
	N[28].Name = "Tier2"
	N[28].Size = UDim2.new(0.25, -5, 1, 0)
	N[28].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[28].BorderSizePixel = 0
	N[28].ClipsDescendants = true
	N[28].LayoutOrder = 2
	N[28].AutoButtonColor = false
	N[28].Text = ""
	N[28].Parent = N[16]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[28] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[28] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[28] end
	N[29] = Instance.new("CanvasGroup")
	N[29].Name = "Fond"
	N[29].Size = UDim2.new(1, 0, 1, 0)
	N[29].Position = UDim2.new(0, 0, 0, 0)
	N[29].BackgroundTransparency = 1
	N[29].BorderSizePixel = 0
	N[29].ZIndex = 1
	N[29].Parent = N[28]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[29] end
	N[30] = Instance.new("ImageLabel")
	N[30].Name = "Burst"
	N[30].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[30].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[30].AnchorPoint = Vector2.new(0.5, 0.5)
	N[30].BackgroundTransparency = 1
	N[30].BorderSizePixel = 0
	N[30].Image = "rbxassetid://125970712929671"
	N[30].ScaleType = Enum.ScaleType.Fit
	N[30].ImageTransparency = 0.46
	N[30].Parent = N[29]
	N[31] = Instance.new("Frame")
	N[31].Name = "Gloss"
	N[31].Size = UDim2.new(1, 0, 0.5, 0)
	N[31].Position = UDim2.new(0, 0, 0, 0)
	N[31].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[31].BorderSizePixel = 0
	N[31].ZIndex = 1
	N[31].Parent = N[28]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[31] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[31] end
	N[32] = Instance.new("Frame")
	N[32].Name = "Well"
	N[32].Size = UDim2.new(0.88, 0, 0.56, 0)
	N[32].Position = UDim2.new(0.5, 0, 0.4, 0)
	N[32].AnchorPoint = Vector2.new(0.5, 0.5)
	N[32].BackgroundTransparency = 1
	N[32].BorderSizePixel = 0
	N[32].ZIndex = 2
	N[32].Parent = N[28]
	N[33] = Instance.new("TextLabel")
	N[33].Name = "Emoji"
	N[33].Size = UDim2.new(1, 0, 1, 0)
	N[33].BackgroundTransparency = 1
	N[33].BorderSizePixel = 0
	N[33].Text = ""
	N[33].Font = Enum.Font.GothamBold
	N[33].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[33].TextScaled = true
	N[33].TextXAlignment = Enum.TextXAlignment.Center
	N[33].TextYAlignment = Enum.TextYAlignment.Center
	N[33].Parent = N[32]
	N[34] = Instance.new("TextLabel")
	N[34].Name = "Time"
	N[34].Size = UDim2.new(1, -8, 0, 20)
	N[34].Position = UDim2.new(0.5, 0, 1, -28)
	N[34].AnchorPoint = Vector2.new(0.5, 1)
	N[34].BackgroundTransparency = 1
	N[34].BorderSizePixel = 0
	N[34].ZIndex = 3
	N[34].Text = "10 min"
	N[34].Font = Enum.Font.LuckiestGuy
	N[34].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[34].TextScaled = true
	N[34].TextXAlignment = Enum.TextXAlignment.Center
	N[34].TextYAlignment = Enum.TextYAlignment.Center
	N[34].Parent = N[28]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[34] end
	N[35] = Instance.new("TextLabel")
	N[35].Name = "Rar"
	N[35].Size = UDim2.new(1, -8, 0, 18)
	N[35].Position = UDim2.new(0.5, 0, 1, -6)
	N[35].AnchorPoint = Vector2.new(0.5, 1)
	N[35].BackgroundTransparency = 1
	N[35].BorderSizePixel = 0
	N[35].ZIndex = 3
	N[35].Text = "2 k $"
	N[35].Font = Enum.Font.GothamBold
	N[35].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[35].TextScaled = true
	N[35].TextXAlignment = Enum.TextXAlignment.Center
	N[35].TextYAlignment = Enum.TextYAlignment.Center
	N[35].Parent = N[28]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[35] end
	N[36] = Instance.new("Frame")
	N[36].Name = "Lock"
	N[36].Size = UDim2.new(1, 0, 1, 0)
	N[36].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[36].BackgroundTransparency = 0.5
	N[36].BorderSizePixel = 0
	N[36].ZIndex = 7
	N[36].Parent = N[28]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[36] end
	N[37] = Instance.new("ImageLabel")
	N[37].Name = "Padlock"
	N[37].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[37].Position = UDim2.new(0.5, 0, 0.38, 0)
	N[37].AnchorPoint = Vector2.new(0.5, 0.5)
	N[37].BackgroundTransparency = 1
	N[37].BorderSizePixel = 0
	N[37].ZIndex = 8
	N[37].Image = "rbxassetid://17368080973"
	N[37].ScaleType = Enum.ScaleType.Fit
	N[37].Parent = N[36]
	N[38] = Instance.new("TextLabel")
	N[38].Name = "Text"
	N[38].Size = UDim2.new(1, -8, 0, 20)
	N[38].Position = UDim2.new(0.5, 0, 0.74, 0)
	N[38].AnchorPoint = Vector2.new(0.5, 0.5)
	N[38].BackgroundTransparency = 1
	N[38].BorderSizePixel = 0
	N[38].ZIndex = 9
	N[38].Text = ""
	N[38].Font = Enum.Font.LuckiestGuy
	N[38].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[38].TextScaled = true
	N[38].TextXAlignment = Enum.TextXAlignment.Center
	N[38].TextYAlignment = Enum.TextYAlignment.Center
	N[38].Parent = N[36]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[38] end
	N[39] = Instance.new("TextButton")
	N[39].Name = "Tier3"
	N[39].Size = UDim2.new(0.25, -5, 1, 0)
	N[39].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[39].BorderSizePixel = 0
	N[39].ClipsDescendants = true
	N[39].LayoutOrder = 3
	N[39].AutoButtonColor = false
	N[39].Text = ""
	N[39].Parent = N[16]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[39] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[39] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[39] end
	N[40] = Instance.new("CanvasGroup")
	N[40].Name = "Fond"
	N[40].Size = UDim2.new(1, 0, 1, 0)
	N[40].Position = UDim2.new(0, 0, 0, 0)
	N[40].BackgroundTransparency = 1
	N[40].BorderSizePixel = 0
	N[40].ZIndex = 1
	N[40].Parent = N[39]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[40] end
	N[41] = Instance.new("ImageLabel")
	N[41].Name = "Burst"
	N[41].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[41].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[41].AnchorPoint = Vector2.new(0.5, 0.5)
	N[41].BackgroundTransparency = 1
	N[41].BorderSizePixel = 0
	N[41].Image = "rbxassetid://125970712929671"
	N[41].ScaleType = Enum.ScaleType.Fit
	N[41].ImageTransparency = 0.46
	N[41].Parent = N[40]
	N[42] = Instance.new("Frame")
	N[42].Name = "Gloss"
	N[42].Size = UDim2.new(1, 0, 0.5, 0)
	N[42].Position = UDim2.new(0, 0, 0, 0)
	N[42].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[42].BorderSizePixel = 0
	N[42].ZIndex = 1
	N[42].Parent = N[39]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[42] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[42] end
	N[43] = Instance.new("Frame")
	N[43].Name = "Well"
	N[43].Size = UDim2.new(0.88, 0, 0.56, 0)
	N[43].Position = UDim2.new(0.5, 0, 0.4, 0)
	N[43].AnchorPoint = Vector2.new(0.5, 0.5)
	N[43].BackgroundTransparency = 1
	N[43].BorderSizePixel = 0
	N[43].ZIndex = 2
	N[43].Parent = N[39]
	N[44] = Instance.new("TextLabel")
	N[44].Name = "Emoji"
	N[44].Size = UDim2.new(1, 0, 1, 0)
	N[44].BackgroundTransparency = 1
	N[44].BorderSizePixel = 0
	N[44].Text = ""
	N[44].Font = Enum.Font.GothamBold
	N[44].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[44].TextScaled = true
	N[44].TextXAlignment = Enum.TextXAlignment.Center
	N[44].TextYAlignment = Enum.TextYAlignment.Center
	N[44].Parent = N[43]
	N[45] = Instance.new("TextLabel")
	N[45].Name = "Time"
	N[45].Size = UDim2.new(1, -8, 0, 20)
	N[45].Position = UDim2.new(0.5, 0, 1, -28)
	N[45].AnchorPoint = Vector2.new(0.5, 1)
	N[45].BackgroundTransparency = 1
	N[45].BorderSizePixel = 0
	N[45].ZIndex = 3
	N[45].Text = "15 min"
	N[45].Font = Enum.Font.LuckiestGuy
	N[45].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[45].TextScaled = true
	N[45].TextXAlignment = Enum.TextXAlignment.Center
	N[45].TextYAlignment = Enum.TextYAlignment.Center
	N[45].Parent = N[39]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[45] end
	N[46] = Instance.new("TextLabel")
	N[46].Name = "Rar"
	N[46].Size = UDim2.new(1, -8, 0, 18)
	N[46].Position = UDim2.new(0.5, 0, 1, -6)
	N[46].AnchorPoint = Vector2.new(0.5, 1)
	N[46].BackgroundTransparency = 1
	N[46].BorderSizePixel = 0
	N[46].ZIndex = 3
	N[46].Text = "PEU COMMUN"
	N[46].Font = Enum.Font.LuckiestGuy
	N[46].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[46].TextScaled = true
	N[46].TextXAlignment = Enum.TextXAlignment.Center
	N[46].TextYAlignment = Enum.TextYAlignment.Center
	N[46].Parent = N[39]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[46] end
	N[47] = Instance.new("Frame")
	N[47].Name = "Lock"
	N[47].Size = UDim2.new(1, 0, 1, 0)
	N[47].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[47].BackgroundTransparency = 0.5
	N[47].BorderSizePixel = 0
	N[47].ZIndex = 7
	N[47].Parent = N[39]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[47] end
	N[48] = Instance.new("ImageLabel")
	N[48].Name = "Padlock"
	N[48].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[48].Position = UDim2.new(0.5, 0, 0.38, 0)
	N[48].AnchorPoint = Vector2.new(0.5, 0.5)
	N[48].BackgroundTransparency = 1
	N[48].BorderSizePixel = 0
	N[48].ZIndex = 8
	N[48].Image = "rbxassetid://17368080973"
	N[48].ScaleType = Enum.ScaleType.Fit
	N[48].Parent = N[47]
	N[49] = Instance.new("TextLabel")
	N[49].Name = "Text"
	N[49].Size = UDim2.new(1, -8, 0, 20)
	N[49].Position = UDim2.new(0.5, 0, 0.74, 0)
	N[49].AnchorPoint = Vector2.new(0.5, 0.5)
	N[49].BackgroundTransparency = 1
	N[49].BorderSizePixel = 0
	N[49].ZIndex = 9
	N[49].Text = ""
	N[49].Font = Enum.Font.LuckiestGuy
	N[49].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[49].TextScaled = true
	N[49].TextXAlignment = Enum.TextXAlignment.Center
	N[49].TextYAlignment = Enum.TextYAlignment.Center
	N[49].Parent = N[47]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[49] end
	N[50] = Instance.new("TextButton")
	N[50].Name = "Tier4"
	N[50].Size = UDim2.new(0.25, -5, 1, 0)
	N[50].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[50].BorderSizePixel = 0
	N[50].ClipsDescendants = true
	N[50].LayoutOrder = 4
	N[50].AutoButtonColor = false
	N[50].Text = ""
	N[50].Parent = N[16]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[50] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[50] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[50] end
	N[51] = Instance.new("CanvasGroup")
	N[51].Name = "Fond"
	N[51].Size = UDim2.new(1, 0, 1, 0)
	N[51].Position = UDim2.new(0, 0, 0, 0)
	N[51].BackgroundTransparency = 1
	N[51].BorderSizePixel = 0
	N[51].ZIndex = 1
	N[51].Parent = N[50]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[51] end
	N[52] = Instance.new("ImageLabel")
	N[52].Name = "Burst"
	N[52].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[52].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[52].AnchorPoint = Vector2.new(0.5, 0.5)
	N[52].BackgroundTransparency = 1
	N[52].BorderSizePixel = 0
	N[52].Image = "rbxassetid://125970712929671"
	N[52].ScaleType = Enum.ScaleType.Fit
	N[52].ImageTransparency = 0.46
	N[52].Parent = N[51]
	N[53] = Instance.new("Frame")
	N[53].Name = "Gloss"
	N[53].Size = UDim2.new(1, 0, 0.5, 0)
	N[53].Position = UDim2.new(0, 0, 0, 0)
	N[53].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[53].BorderSizePixel = 0
	N[53].ZIndex = 1
	N[53].Parent = N[50]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[53] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[53] end
	N[54] = Instance.new("Frame")
	N[54].Name = "Well"
	N[54].Size = UDim2.new(0.88, 0, 0.56, 0)
	N[54].Position = UDim2.new(0.5, 0, 0.4, 0)
	N[54].AnchorPoint = Vector2.new(0.5, 0.5)
	N[54].BackgroundTransparency = 1
	N[54].BorderSizePixel = 0
	N[54].ZIndex = 2
	N[54].Parent = N[50]
	N[55] = Instance.new("TextLabel")
	N[55].Name = "Emoji"
	N[55].Size = UDim2.new(1, 0, 1, 0)
	N[55].BackgroundTransparency = 1
	N[55].BorderSizePixel = 0
	N[55].Text = ""
	N[55].Font = Enum.Font.GothamBold
	N[55].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[55].TextScaled = true
	N[55].TextXAlignment = Enum.TextXAlignment.Center
	N[55].TextYAlignment = Enum.TextYAlignment.Center
	N[55].Parent = N[54]
	N[56] = Instance.new("TextLabel")
	N[56].Name = "Time"
	N[56].Size = UDim2.new(1, -8, 0, 20)
	N[56].Position = UDim2.new(0.5, 0, 1, -28)
	N[56].AnchorPoint = Vector2.new(0.5, 1)
	N[56].BackgroundTransparency = 1
	N[56].BorderSizePixel = 0
	N[56].ZIndex = 3
	N[56].Text = "20 min"
	N[56].Font = Enum.Font.LuckiestGuy
	N[56].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[56].TextScaled = true
	N[56].TextXAlignment = Enum.TextXAlignment.Center
	N[56].TextYAlignment = Enum.TextYAlignment.Center
	N[56].Parent = N[50]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[56] end
	N[57] = Instance.new("TextLabel")
	N[57].Name = "Rar"
	N[57].Size = UDim2.new(1, -8, 0, 18)
	N[57].Position = UDim2.new(0.5, 0, 1, -6)
	N[57].AnchorPoint = Vector2.new(0.5, 1)
	N[57].BackgroundTransparency = 1
	N[57].BorderSizePixel = 0
	N[57].ZIndex = 3
	N[57].Text = "×3 PEU COMMUN"
	N[57].Font = Enum.Font.GothamBold
	N[57].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[57].TextScaled = true
	N[57].TextXAlignment = Enum.TextXAlignment.Center
	N[57].TextYAlignment = Enum.TextYAlignment.Center
	N[57].Parent = N[50]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[57] end
	N[58] = Instance.new("Frame")
	N[58].Name = "Lock"
	N[58].Size = UDim2.new(1, 0, 1, 0)
	N[58].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[58].BackgroundTransparency = 0.5
	N[58].BorderSizePixel = 0
	N[58].ZIndex = 7
	N[58].Parent = N[50]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[58] end
	N[59] = Instance.new("ImageLabel")
	N[59].Name = "Padlock"
	N[59].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[59].Position = UDim2.new(0.5, 0, 0.38, 0)
	N[59].AnchorPoint = Vector2.new(0.5, 0.5)
	N[59].BackgroundTransparency = 1
	N[59].BorderSizePixel = 0
	N[59].ZIndex = 8
	N[59].Image = "rbxassetid://17368080973"
	N[59].ScaleType = Enum.ScaleType.Fit
	N[59].Parent = N[58]
	N[60] = Instance.new("TextLabel")
	N[60].Name = "Text"
	N[60].Size = UDim2.new(1, -8, 0, 20)
	N[60].Position = UDim2.new(0.5, 0, 0.74, 0)
	N[60].AnchorPoint = Vector2.new(0.5, 0.5)
	N[60].BackgroundTransparency = 1
	N[60].BorderSizePixel = 0
	N[60].ZIndex = 9
	N[60].Text = ""
	N[60].Font = Enum.Font.LuckiestGuy
	N[60].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[60].TextScaled = true
	N[60].TextXAlignment = Enum.TextXAlignment.Center
	N[60].TextYAlignment = Enum.TextYAlignment.Center
	N[60].Parent = N[58]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[60] end
	N[61] = Instance.new("Frame")
	N[61].Name = "Row2"
	N[61].Size = UDim2.new(1, 0, 0.5, -5)
	N[61].Position = UDim2.new(0, 0, 0.5, 5)
	N[61].AnchorPoint = Vector2.new(0, 0)
	N[61].BackgroundTransparency = 1
	N[61].BorderSizePixel = 0
	N[61].Parent = N[15]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[61] end
	N[62] = Instance.new("TextButton")
	N[62].Name = "Tier5"
	N[62].Size = UDim2.new(0.25, -5, 1, 0)
	N[62].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[62].BorderSizePixel = 0
	N[62].ClipsDescendants = true
	N[62].LayoutOrder = 1
	N[62].AutoButtonColor = false
	N[62].Text = ""
	N[62].Parent = N[61]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[62] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[62] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[62] end
	N[63] = Instance.new("CanvasGroup")
	N[63].Name = "Fond"
	N[63].Size = UDim2.new(1, 0, 1, 0)
	N[63].Position = UDim2.new(0, 0, 0, 0)
	N[63].BackgroundTransparency = 1
	N[63].BorderSizePixel = 0
	N[63].ZIndex = 1
	N[63].Parent = N[62]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[63] end
	N[64] = Instance.new("ImageLabel")
	N[64].Name = "Burst"
	N[64].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[64].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[64].AnchorPoint = Vector2.new(0.5, 0.5)
	N[64].BackgroundTransparency = 1
	N[64].BorderSizePixel = 0
	N[64].Image = "rbxassetid://125970712929671"
	N[64].ScaleType = Enum.ScaleType.Fit
	N[64].ImageTransparency = 0.46
	N[64].Parent = N[63]
	N[65] = Instance.new("Frame")
	N[65].Name = "Gloss"
	N[65].Size = UDim2.new(1, 0, 0.5, 0)
	N[65].Position = UDim2.new(0, 0, 0, 0)
	N[65].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[65].BorderSizePixel = 0
	N[65].ZIndex = 1
	N[65].Parent = N[62]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[65] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[65] end
	N[66] = Instance.new("Frame")
	N[66].Name = "Well"
	N[66].Size = UDim2.new(0.88, 0, 0.56, 0)
	N[66].Position = UDim2.new(0.5, 0, 0.4, 0)
	N[66].AnchorPoint = Vector2.new(0.5, 0.5)
	N[66].BackgroundTransparency = 1
	N[66].BorderSizePixel = 0
	N[66].ZIndex = 2
	N[66].Parent = N[62]
	N[67] = Instance.new("TextLabel")
	N[67].Name = "Emoji"
	N[67].Size = UDim2.new(1, 0, 1, 0)
	N[67].BackgroundTransparency = 1
	N[67].BorderSizePixel = 0
	N[67].Text = ""
	N[67].Font = Enum.Font.GothamBold
	N[67].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[67].TextScaled = true
	N[67].TextXAlignment = Enum.TextXAlignment.Center
	N[67].TextYAlignment = Enum.TextYAlignment.Center
	N[67].Parent = N[66]
	N[68] = Instance.new("TextLabel")
	N[68].Name = "Time"
	N[68].Size = UDim2.new(1, -8, 0, 20)
	N[68].Position = UDim2.new(0.5, 0, 1, -28)
	N[68].AnchorPoint = Vector2.new(0.5, 1)
	N[68].BackgroundTransparency = 1
	N[68].BorderSizePixel = 0
	N[68].ZIndex = 3
	N[68].Text = "30 min"
	N[68].Font = Enum.Font.LuckiestGuy
	N[68].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[68].TextScaled = true
	N[68].TextXAlignment = Enum.TextXAlignment.Center
	N[68].TextYAlignment = Enum.TextYAlignment.Center
	N[68].Parent = N[62]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[68] end
	N[69] = Instance.new("TextLabel")
	N[69].Name = "Rar"
	N[69].Size = UDim2.new(1, -8, 0, 18)
	N[69].Position = UDim2.new(0.5, 0, 1, -6)
	N[69].AnchorPoint = Vector2.new(0.5, 1)
	N[69].BackgroundTransparency = 1
	N[69].BorderSizePixel = 0
	N[69].ZIndex = 3
	N[69].Text = "RARE"
	N[69].Font = Enum.Font.LuckiestGuy
	N[69].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[69].TextScaled = true
	N[69].TextXAlignment = Enum.TextXAlignment.Center
	N[69].TextYAlignment = Enum.TextYAlignment.Center
	N[69].Parent = N[62]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[69] end
	N[70] = Instance.new("Frame")
	N[70].Name = "Lock"
	N[70].Size = UDim2.new(1, 0, 1, 0)
	N[70].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[70].BackgroundTransparency = 0.5
	N[70].BorderSizePixel = 0
	N[70].ZIndex = 7
	N[70].Parent = N[62]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[70] end
	N[71] = Instance.new("ImageLabel")
	N[71].Name = "Padlock"
	N[71].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[71].Position = UDim2.new(0.5, 0, 0.38, 0)
	N[71].AnchorPoint = Vector2.new(0.5, 0.5)
	N[71].BackgroundTransparency = 1
	N[71].BorderSizePixel = 0
	N[71].ZIndex = 8
	N[71].Image = "rbxassetid://17368080973"
	N[71].ScaleType = Enum.ScaleType.Fit
	N[71].Parent = N[70]
	N[72] = Instance.new("TextLabel")
	N[72].Name = "Text"
	N[72].Size = UDim2.new(1, -8, 0, 20)
	N[72].Position = UDim2.new(0.5, 0, 0.74, 0)
	N[72].AnchorPoint = Vector2.new(0.5, 0.5)
	N[72].BackgroundTransparency = 1
	N[72].BorderSizePixel = 0
	N[72].ZIndex = 9
	N[72].Text = ""
	N[72].Font = Enum.Font.LuckiestGuy
	N[72].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[72].TextScaled = true
	N[72].TextXAlignment = Enum.TextXAlignment.Center
	N[72].TextYAlignment = Enum.TextYAlignment.Center
	N[72].Parent = N[70]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[72] end
	N[73] = Instance.new("TextButton")
	N[73].Name = "Tier6"
	N[73].Size = UDim2.new(0.25, -5, 1, 0)
	N[73].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[73].BorderSizePixel = 0
	N[73].ClipsDescendants = true
	N[73].LayoutOrder = 2
	N[73].AutoButtonColor = false
	N[73].Text = ""
	N[73].Parent = N[61]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[73] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[73] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[73] end
	N[74] = Instance.new("CanvasGroup")
	N[74].Name = "Fond"
	N[74].Size = UDim2.new(1, 0, 1, 0)
	N[74].Position = UDim2.new(0, 0, 0, 0)
	N[74].BackgroundTransparency = 1
	N[74].BorderSizePixel = 0
	N[74].ZIndex = 1
	N[74].Parent = N[73]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[74] end
	N[75] = Instance.new("ImageLabel")
	N[75].Name = "Burst"
	N[75].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[75].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[75].AnchorPoint = Vector2.new(0.5, 0.5)
	N[75].BackgroundTransparency = 1
	N[75].BorderSizePixel = 0
	N[75].Image = "rbxassetid://125970712929671"
	N[75].ScaleType = Enum.ScaleType.Fit
	N[75].ImageTransparency = 0.46
	N[75].Parent = N[74]
	N[76] = Instance.new("Frame")
	N[76].Name = "Gloss"
	N[76].Size = UDim2.new(1, 0, 0.5, 0)
	N[76].Position = UDim2.new(0, 0, 0, 0)
	N[76].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[76].BorderSizePixel = 0
	N[76].ZIndex = 1
	N[76].Parent = N[73]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[76] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[76] end
	N[77] = Instance.new("Frame")
	N[77].Name = "Well"
	N[77].Size = UDim2.new(0.88, 0, 0.56, 0)
	N[77].Position = UDim2.new(0.5, 0, 0.4, 0)
	N[77].AnchorPoint = Vector2.new(0.5, 0.5)
	N[77].BackgroundTransparency = 1
	N[77].BorderSizePixel = 0
	N[77].ZIndex = 2
	N[77].Parent = N[73]
	N[78] = Instance.new("TextLabel")
	N[78].Name = "Emoji"
	N[78].Size = UDim2.new(1, 0, 1, 0)
	N[78].BackgroundTransparency = 1
	N[78].BorderSizePixel = 0
	N[78].Text = ""
	N[78].Font = Enum.Font.GothamBold
	N[78].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[78].TextScaled = true
	N[78].TextXAlignment = Enum.TextXAlignment.Center
	N[78].TextYAlignment = Enum.TextYAlignment.Center
	N[78].Parent = N[77]
	N[79] = Instance.new("TextLabel")
	N[79].Name = "Time"
	N[79].Size = UDim2.new(1, -8, 0, 20)
	N[79].Position = UDim2.new(0.5, 0, 1, -28)
	N[79].AnchorPoint = Vector2.new(0.5, 1)
	N[79].BackgroundTransparency = 1
	N[79].BorderSizePixel = 0
	N[79].ZIndex = 3
	N[79].Text = "45 min"
	N[79].Font = Enum.Font.LuckiestGuy
	N[79].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[79].TextScaled = true
	N[79].TextXAlignment = Enum.TextXAlignment.Center
	N[79].TextYAlignment = Enum.TextYAlignment.Center
	N[79].Parent = N[73]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[79] end
	N[80] = Instance.new("TextLabel")
	N[80].Name = "Rar"
	N[80].Size = UDim2.new(1, -8, 0, 18)
	N[80].Position = UDim2.new(0.5, 0, 1, -6)
	N[80].AnchorPoint = Vector2.new(0.5, 1)
	N[80].BackgroundTransparency = 1
	N[80].BorderSizePixel = 0
	N[80].ZIndex = 3
	N[80].Text = "×2 RARE"
	N[80].Font = Enum.Font.GothamBold
	N[80].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[80].TextScaled = true
	N[80].TextXAlignment = Enum.TextXAlignment.Center
	N[80].TextYAlignment = Enum.TextYAlignment.Center
	N[80].Parent = N[73]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[80] end
	N[81] = Instance.new("Frame")
	N[81].Name = "Lock"
	N[81].Size = UDim2.new(1, 0, 1, 0)
	N[81].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[81].BackgroundTransparency = 0.5
	N[81].BorderSizePixel = 0
	N[81].ZIndex = 7
	N[81].Parent = N[73]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[81] end
	N[82] = Instance.new("ImageLabel")
	N[82].Name = "Padlock"
	N[82].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[82].Position = UDim2.new(0.5, 0, 0.38, 0)
	N[82].AnchorPoint = Vector2.new(0.5, 0.5)
	N[82].BackgroundTransparency = 1
	N[82].BorderSizePixel = 0
	N[82].ZIndex = 8
	N[82].Image = "rbxassetid://17368080973"
	N[82].ScaleType = Enum.ScaleType.Fit
	N[82].Parent = N[81]
	N[83] = Instance.new("TextLabel")
	N[83].Name = "Text"
	N[83].Size = UDim2.new(1, -8, 0, 20)
	N[83].Position = UDim2.new(0.5, 0, 0.74, 0)
	N[83].AnchorPoint = Vector2.new(0.5, 0.5)
	N[83].BackgroundTransparency = 1
	N[83].BorderSizePixel = 0
	N[83].ZIndex = 9
	N[83].Text = ""
	N[83].Font = Enum.Font.LuckiestGuy
	N[83].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[83].TextScaled = true
	N[83].TextXAlignment = Enum.TextXAlignment.Center
	N[83].TextYAlignment = Enum.TextYAlignment.Center
	N[83].Parent = N[81]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[83] end
	N[84] = Instance.new("TextButton")
	N[84].Name = "Tier7"
	N[84].Size = UDim2.new(0.25, -5, 1, 0)
	N[84].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[84].BorderSizePixel = 0
	N[84].ClipsDescendants = true
	N[84].LayoutOrder = 3
	N[84].AutoButtonColor = false
	N[84].Text = ""
	N[84].Parent = N[61]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[84] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[84] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[84] end
	N[85] = Instance.new("CanvasGroup")
	N[85].Name = "Fond"
	N[85].Size = UDim2.new(1, 0, 1, 0)
	N[85].Position = UDim2.new(0, 0, 0, 0)
	N[85].BackgroundTransparency = 1
	N[85].BorderSizePixel = 0
	N[85].ZIndex = 1
	N[85].Parent = N[84]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[85] end
	N[86] = Instance.new("ImageLabel")
	N[86].Name = "Burst"
	N[86].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[86].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[86].AnchorPoint = Vector2.new(0.5, 0.5)
	N[86].BackgroundTransparency = 1
	N[86].BorderSizePixel = 0
	N[86].Image = "rbxassetid://125970712929671"
	N[86].ScaleType = Enum.ScaleType.Fit
	N[86].ImageTransparency = 0.46
	N[86].Parent = N[85]
	N[87] = Instance.new("Frame")
	N[87].Name = "Gloss"
	N[87].Size = UDim2.new(1, 0, 0.5, 0)
	N[87].Position = UDim2.new(0, 0, 0, 0)
	N[87].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[87].BorderSizePixel = 0
	N[87].ZIndex = 1
	N[87].Parent = N[84]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[87] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[87] end
	N[88] = Instance.new("Frame")
	N[88].Name = "Well"
	N[88].Size = UDim2.new(0.88, 0, 0.56, 0)
	N[88].Position = UDim2.new(0.5, 0, 0.4, 0)
	N[88].AnchorPoint = Vector2.new(0.5, 0.5)
	N[88].BackgroundTransparency = 1
	N[88].BorderSizePixel = 0
	N[88].ZIndex = 2
	N[88].Parent = N[84]
	N[89] = Instance.new("TextLabel")
	N[89].Name = "Emoji"
	N[89].Size = UDim2.new(1, 0, 1, 0)
	N[89].BackgroundTransparency = 1
	N[89].BorderSizePixel = 0
	N[89].Text = ""
	N[89].Font = Enum.Font.GothamBold
	N[89].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[89].TextScaled = true
	N[89].TextXAlignment = Enum.TextXAlignment.Center
	N[89].TextYAlignment = Enum.TextYAlignment.Center
	N[89].Parent = N[88]
	N[90] = Instance.new("TextLabel")
	N[90].Name = "Time"
	N[90].Size = UDim2.new(1, -8, 0, 20)
	N[90].Position = UDim2.new(0.5, 0, 1, -28)
	N[90].AnchorPoint = Vector2.new(0.5, 1)
	N[90].BackgroundTransparency = 1
	N[90].BorderSizePixel = 0
	N[90].ZIndex = 3
	N[90].Text = "60 min"
	N[90].Font = Enum.Font.LuckiestGuy
	N[90].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[90].TextScaled = true
	N[90].TextXAlignment = Enum.TextXAlignment.Center
	N[90].TextYAlignment = Enum.TextYAlignment.Center
	N[90].Parent = N[84]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[90] end
	N[91] = Instance.new("TextLabel")
	N[91].Name = "Rar"
	N[91].Size = UDim2.new(1, -8, 0, 18)
	N[91].Position = UDim2.new(0.5, 0, 1, -6)
	N[91].AnchorPoint = Vector2.new(0.5, 1)
	N[91].BackgroundTransparency = 1
	N[91].BorderSizePixel = 0
	N[91].ZIndex = 3
	N[91].Text = "ÉPIQUE"
	N[91].Font = Enum.Font.LuckiestGuy
	N[91].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[91].TextScaled = true
	N[91].TextXAlignment = Enum.TextXAlignment.Center
	N[91].TextYAlignment = Enum.TextYAlignment.Center
	N[91].Parent = N[84]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[91] end
	N[92] = Instance.new("Frame")
	N[92].Name = "Lock"
	N[92].Size = UDim2.new(1, 0, 1, 0)
	N[92].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[92].BackgroundTransparency = 0.5
	N[92].BorderSizePixel = 0
	N[92].ZIndex = 7
	N[92].Parent = N[84]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[92] end
	N[93] = Instance.new("ImageLabel")
	N[93].Name = "Padlock"
	N[93].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[93].Position = UDim2.new(0.5, 0, 0.38, 0)
	N[93].AnchorPoint = Vector2.new(0.5, 0.5)
	N[93].BackgroundTransparency = 1
	N[93].BorderSizePixel = 0
	N[93].ZIndex = 8
	N[93].Image = "rbxassetid://17368080973"
	N[93].ScaleType = Enum.ScaleType.Fit
	N[93].Parent = N[92]
	N[94] = Instance.new("TextLabel")
	N[94].Name = "Text"
	N[94].Size = UDim2.new(1, -8, 0, 20)
	N[94].Position = UDim2.new(0.5, 0, 0.74, 0)
	N[94].AnchorPoint = Vector2.new(0.5, 0.5)
	N[94].BackgroundTransparency = 1
	N[94].BorderSizePixel = 0
	N[94].ZIndex = 9
	N[94].Text = ""
	N[94].Font = Enum.Font.LuckiestGuy
	N[94].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[94].TextScaled = true
	N[94].TextXAlignment = Enum.TextXAlignment.Center
	N[94].TextYAlignment = Enum.TextYAlignment.Center
	N[94].Parent = N[92]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[94] end
	N[95] = Instance.new("TextButton")
	N[95].Name = "Tier8"
	N[95].Size = UDim2.new(0.25, -5, 1, 0)
	N[95].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[95].BorderSizePixel = 0
	N[95].ClipsDescendants = true
	N[95].LayoutOrder = 4
	N[95].AutoButtonColor = false
	N[95].Text = ""
	N[95].Parent = N[61]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[95] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[95] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[95] end
	N[96] = Instance.new("CanvasGroup")
	N[96].Name = "Fond"
	N[96].Size = UDim2.new(1, 0, 1, 0)
	N[96].Position = UDim2.new(0, 0, 0, 0)
	N[96].BackgroundTransparency = 1
	N[96].BorderSizePixel = 0
	N[96].ZIndex = 1
	N[96].Parent = N[95]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[96] end
	N[97] = Instance.new("ImageLabel")
	N[97].Name = "Burst"
	N[97].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[97].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[97].AnchorPoint = Vector2.new(0.5, 0.5)
	N[97].BackgroundTransparency = 1
	N[97].BorderSizePixel = 0
	N[97].Image = "rbxassetid://125970712929671"
	N[97].ScaleType = Enum.ScaleType.Fit
	N[97].ImageTransparency = 0.46
	N[97].Parent = N[96]
	N[98] = Instance.new("Frame")
	N[98].Name = "Gloss"
	N[98].Size = UDim2.new(1, 0, 0.5, 0)
	N[98].Position = UDim2.new(0, 0, 0, 0)
	N[98].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[98].BorderSizePixel = 0
	N[98].ZIndex = 1
	N[98].Parent = N[95]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[98] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[98] end
	N[99] = Instance.new("Frame")
	N[99].Name = "Well"
	N[99].Size = UDim2.new(0.88, 0, 0.56, 0)
	N[99].Position = UDim2.new(0.5, 0, 0.4, 0)
	N[99].AnchorPoint = Vector2.new(0.5, 0.5)
	N[99].BackgroundTransparency = 1
	N[99].BorderSizePixel = 0
	N[99].ZIndex = 2
	N[99].Parent = N[95]
	N[100] = Instance.new("TextLabel")
	N[100].Name = "Emoji"
	N[100].Size = UDim2.new(1, 0, 1, 0)
	N[100].BackgroundTransparency = 1
	N[100].BorderSizePixel = 0
	N[100].Text = ""
	N[100].Font = Enum.Font.GothamBold
	N[100].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[100].TextScaled = true
	N[100].TextXAlignment = Enum.TextXAlignment.Center
	N[100].TextYAlignment = Enum.TextYAlignment.Center
	N[100].Parent = N[99]
	N[101] = Instance.new("TextLabel")
	N[101].Name = "Time"
	N[101].Size = UDim2.new(1, -8, 0, 20)
	N[101].Position = UDim2.new(0.5, 0, 1, -28)
	N[101].AnchorPoint = Vector2.new(0.5, 1)
	N[101].BackgroundTransparency = 1
	N[101].BorderSizePixel = 0
	N[101].ZIndex = 3
	N[101].Text = "90 min"
	N[101].Font = Enum.Font.LuckiestGuy
	N[101].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[101].TextScaled = true
	N[101].TextXAlignment = Enum.TextXAlignment.Center
	N[101].TextYAlignment = Enum.TextYAlignment.Center
	N[101].Parent = N[95]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[101] end
	N[102] = Instance.new("TextLabel")
	N[102].Name = "Rar"
	N[102].Size = UDim2.new(1, -8, 0, 18)
	N[102].Position = UDim2.new(0.5, 0, 1, -6)
	N[102].AnchorPoint = Vector2.new(0.5, 1)
	N[102].BackgroundTransparency = 1
	N[102].BorderSizePixel = 0
	N[102].ZIndex = 3
	N[102].Text = "×2 ÉPIQUE"
	N[102].Font = Enum.Font.GothamBold
	N[102].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[102].TextScaled = true
	N[102].TextXAlignment = Enum.TextXAlignment.Center
	N[102].TextYAlignment = Enum.TextYAlignment.Center
	N[102].Parent = N[95]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[102] end
	N[103] = Instance.new("Frame")
	N[103].Name = "Lock"
	N[103].Size = UDim2.new(1, 0, 1, 0)
	N[103].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[103].BackgroundTransparency = 0.5
	N[103].BorderSizePixel = 0
	N[103].ZIndex = 7
	N[103].Parent = N[95]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[103] end
	N[104] = Instance.new("ImageLabel")
	N[104].Name = "Padlock"
	N[104].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[104].Position = UDim2.new(0.5, 0, 0.38, 0)
	N[104].AnchorPoint = Vector2.new(0.5, 0.5)
	N[104].BackgroundTransparency = 1
	N[104].BorderSizePixel = 0
	N[104].ZIndex = 8
	N[104].Image = "rbxassetid://17368080973"
	N[104].ScaleType = Enum.ScaleType.Fit
	N[104].Parent = N[103]
	N[105] = Instance.new("TextLabel")
	N[105].Name = "Text"
	N[105].Size = UDim2.new(1, -8, 0, 20)
	N[105].Position = UDim2.new(0.5, 0, 0.74, 0)
	N[105].AnchorPoint = Vector2.new(0.5, 0.5)
	N[105].BackgroundTransparency = 1
	N[105].BorderSizePixel = 0
	N[105].ZIndex = 9
	N[105].Text = ""
	N[105].Font = Enum.Font.LuckiestGuy
	N[105].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[105].TextScaled = true
	N[105].TextXAlignment = Enum.TextXAlignment.Center
	N[105].TextYAlignment = Enum.TextYAlignment.Center
	N[105].Parent = N[103]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[105] end
	N[106] = Instance.new("Frame")
	N[106].Name = "Jackpot"
	N[106].Size = UDim2.new(0.24, 0, 1, 0)
	N[106].Position = UDim2.new(1, 0, 0, 0)
	N[106].AnchorPoint = Vector2.new(1, 0)
	N[106].BackgroundTransparency = 1
	N[106].BorderSizePixel = 0
	N[106].Parent = N[14]
	N[106]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0.32,-8],\"position\":[0.5,0,1,0],\"anchor\":[0.5,1]}}")
	N[107] = Instance.new("TextButton")
	N[107].Name = "Tier9"
	N[107].Size = UDim2.new(1, 0, 1, 0)
	N[107].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[107].BorderSizePixel = 0
	N[107].ClipsDescendants = true
	N[107].AutoButtonColor = false
	N[107].Text = ""
	N[107].Parent = N[106]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[107] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[107] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[107] end
	N[108] = Instance.new("CanvasGroup")
	N[108].Name = "Fond"
	N[108].Size = UDim2.new(1, 0, 1, 0)
	N[108].Position = UDim2.new(0, 0, 0, 0)
	N[108].BackgroundTransparency = 1
	N[108].BorderSizePixel = 0
	N[108].ZIndex = 1
	N[108].Parent = N[107]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[108] end
	N[109] = Instance.new("ImageLabel")
	N[109].Name = "Burst"
	N[109].Size = UDim2.new(1.75, 0, 1.75, 0)
	N[109].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[109].AnchorPoint = Vector2.new(0.5, 0.5)
	N[109].BackgroundTransparency = 1
	N[109].BorderSizePixel = 0
	N[109].Image = "rbxassetid://125970712929671"
	N[109].ScaleType = Enum.ScaleType.Fit
	N[109].ImageTransparency = 0.46
	N[109].Parent = N[108]
	N[110] = Instance.new("Frame")
	N[110].Name = "Gloss"
	N[110].Size = UDim2.new(1, 0, 0.5, 0)
	N[110].Position = UDim2.new(0, 0, 0, 0)
	N[110].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[110].BorderSizePixel = 0
	N[110].ZIndex = 1
	N[110].Parent = N[107]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[110] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[110] end
	N[111] = Instance.new("Frame")
	N[111].Name = "Well"
	N[111].Size = UDim2.new(0.8, 0, 0.6, 0)
	N[111].Position = UDim2.new(0.5, 0, 0.44, 0)
	N[111].AnchorPoint = Vector2.new(0.5, 0.5)
	N[111].BackgroundTransparency = 1
	N[111].BorderSizePixel = 0
	N[111].ZIndex = 2
	N[111].Parent = N[107]
	N[112] = Instance.new("TextLabel")
	N[112].Name = "Emoji"
	N[112].Size = UDim2.new(1, 0, 1, 0)
	N[112].BackgroundTransparency = 1
	N[112].BorderSizePixel = 0
	N[112].Text = ""
	N[112].Font = Enum.Font.GothamBold
	N[112].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[112].TextScaled = true
	N[112].TextXAlignment = Enum.TextXAlignment.Center
	N[112].TextYAlignment = Enum.TextYAlignment.Center
	N[112].Parent = N[111]
	N[113] = Instance.new("TextLabel")
	N[113].Name = "Time"
	N[113].Size = UDim2.new(1, -8, 0, 22)
	N[113].Position = UDim2.new(0.5, 0, 1, -27)
	N[113].AnchorPoint = Vector2.new(0.5, 1)
	N[113].BackgroundTransparency = 1
	N[113].BorderSizePixel = 0
	N[113].ZIndex = 3
	N[113].Text = "120 min"
	N[113].Font = Enum.Font.LuckiestGuy
	N[113].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[113].TextSize = 18
	N[113].TextXAlignment = Enum.TextXAlignment.Center
	N[113].TextYAlignment = Enum.TextYAlignment.Center
	N[113].Parent = N[107]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[113] end
	N[114] = Instance.new("TextLabel")
	N[114].Name = "Rar"
	N[114].Size = UDim2.new(1, -8, 0, 18)
	N[114].Position = UDim2.new(0.5, 0, 1, -6)
	N[114].AnchorPoint = Vector2.new(0.5, 1)
	N[114].BackgroundTransparency = 1
	N[114].BorderSizePixel = 0
	N[114].ZIndex = 3
	N[114].Text = "LÉGENDAIRE + ASTRAL"
	N[114].Font = Enum.Font.LuckiestGuy
	N[114].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[114].TextScaled = true
	N[114].TextXAlignment = Enum.TextXAlignment.Center
	N[114].TextYAlignment = Enum.TextYAlignment.Center
	N[114].Parent = N[107]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[114] end
	N[115] = Instance.new("Frame")
	N[115].Name = "Lock"
	N[115].Size = UDim2.new(1, 0, 1, 0)
	N[115].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[115].BackgroundTransparency = 0.5
	N[115].BorderSizePixel = 0
	N[115].ZIndex = 7
	N[115].Parent = N[107]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[115] end
	N[116] = Instance.new("ImageLabel")
	N[116].Name = "Padlock"
	N[116].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[116].Position = UDim2.new(0.5, 0, 0.38, 0)
	N[116].AnchorPoint = Vector2.new(0.5, 0.5)
	N[116].BackgroundTransparency = 1
	N[116].BorderSizePixel = 0
	N[116].ZIndex = 8
	N[116].Image = "rbxassetid://17368080973"
	N[116].ScaleType = Enum.ScaleType.Fit
	N[116].Parent = N[115]
	N[117] = Instance.new("TextLabel")
	N[117].Name = "Text"
	N[117].Size = UDim2.new(1, -8, 0, 20)
	N[117].Position = UDim2.new(0.5, 0, 0.74, 0)
	N[117].AnchorPoint = Vector2.new(0.5, 0.5)
	N[117].BackgroundTransparency = 1
	N[117].BorderSizePixel = 0
	N[117].ZIndex = 9
	N[117].Text = ""
	N[117].Font = Enum.Font.LuckiestGuy
	N[117].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[117].TextScaled = true
	N[117].TextXAlignment = Enum.TextXAlignment.Center
	N[117].TextYAlignment = Enum.TextYAlignment.Center
	N[117].Parent = N[115]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[117] end
	N[118] = Instance.new("TextLabel")
	N[118].Name = "Hint"
	N[118].Size = UDim2.new(1, -40, 0, 30)
	N[118].Position = UDim2.new(0.5, 0, 1, -12)
	N[118].AnchorPoint = Vector2.new(0.5, 1)
	N[118].BackgroundTransparency = 1
	N[118].BorderSizePixel = 0
	N[118].Visible = false
	N[118].Text = "Reste en jeu pour débloquer le palier suivant."
	N[118].Font = Enum.Font.GothamBold
	N[118].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[118].TextSize = 14
	N[118].TextXAlignment = Enum.TextXAlignment.Center
	N[118].TextYAlignment = Enum.TextYAlignment.Center
	N[118].Parent = N[3]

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
ctrl.Name = "PlaytimeController"
ctrl.Source = [==[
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
]==]
ctrl.Parent = gui

gui.Parent = CONFIG.PARENT
print(("[HyperUI] %s construit : %d instances GUI"):format(GUI_NAME, 118))
