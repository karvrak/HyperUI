--------------------------------------------------------------------
-- QuotidienGUI — genere par HyperUI depuis ui.json
-- NE PAS EDITER A LA MAIN : modifier ui.json puis relancer build.mjs.
-- A executer dans la barre de commande de Roblox Studio, ou via run_code (MCP).
-- Reexecutable sans risque : remplace la ScreenGui existante du meme nom.
--------------------------------------------------------------------

local CONFIG = {
	PARENT = game:GetService("StarterGui"),  -- StarterGui (defaut) ; ou un PlayerGui pour tester en Play
	REPLACE_EXISTING = true,
}

local GUI_NAME = "QuotidienGUI"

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
	N[3].Size = UDim2.new(0.72, 0, 0.88, 0)
	N[3].Position = UDim2.new(0.5, 0, 0.54, 0)
	N[3].AnchorPoint = Vector2.new(0.5, 0.5)
	N[3].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[3].BorderSizePixel = 0
	N[3].Active = true
	N[3].ZIndex = 2
	N[3].Parent = N[1]
	N[3]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-44,0.86,0],\"position\":[0.5,0,0.5,0]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 28) m.Parent = N[3] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 4 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[3] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(54, 102, 52))}) m.Rotation = 45 m.Parent = N[3] end
	do local m = Instance.new("UISizeConstraint") m.MinSize = Vector2.new(300, 320) m.MaxSize = Vector2.new(880, 460) m.Parent = N[3] end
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
	N[5].Text = "BONUS QUOTIDIEN"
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
	N[7].Name = "Streak"
	N[7].Size = UDim2.new(0, 250, 0, 24)
	N[7].Position = UDim2.new(0, 22, 0, 20)
	N[7].AnchorPoint = Vector2.new(0, 0)
	N[7].BackgroundTransparency = 1
	N[7].BorderSizePixel = 0
	N[7].Visible = false
	N[7].Text = "série : 0 jour"
	N[7].Font = Enum.Font.GothamBold
	N[7].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[7].TextSize = 15
	N[7].TextXAlignment = Enum.TextXAlignment.Left
	N[7].TextYAlignment = Enum.TextYAlignment.Center
	N[7].Parent = N[6]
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
	N[10].Name = "Board"
	N[10].Size = UDim2.new(1, -40, 1, -100)
	N[10].Position = UDim2.new(0.5, 0, 0, 52)
	N[10].AnchorPoint = Vector2.new(0.5, 0)
	N[10].BackgroundTransparency = 1
	N[10].BorderSizePixel = 0
	N[10].Parent = N[3]
	N[10]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-32,1,-96]}}")
	N[11] = Instance.new("Frame")
	N[11].Name = "Days1to6"
	N[11].Size = UDim2.new(0.68, -10, 1, 0)
	N[11].Position = UDim2.new(0, 0, 0, 0)
	N[11].BackgroundTransparency = 1
	N[11].BorderSizePixel = 0
	N[11].Parent = N[10]
	N[11]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0.68,-8],\"position\":[0,0,0,0]}}")
	N[12] = Instance.new("Frame")
	N[12].Name = "Row1"
	N[12].Size = UDim2.new(1, 0, 0.5, -5)
	N[12].Position = UDim2.new(0, 0, 0, 0)
	N[12].AnchorPoint = Vector2.new(0, 0)
	N[12].BackgroundTransparency = 1
	N[12].BorderSizePixel = 0
	N[12].Parent = N[11]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[12] end
	N[13] = Instance.new("TextButton")
	N[13].Name = "Day1"
	N[13].Size = UDim2.new(0.333, -4, 1, 0)
	N[13].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[13].BorderSizePixel = 0
	N[13].ClipsDescendants = true
	N[13].LayoutOrder = 1
	N[13].AutoButtonColor = false
	N[13].Text = ""
	N[13].Parent = N[12]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[13] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[13] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[13] end
	N[14] = Instance.new("CanvasGroup")
	N[14].Name = "Fond"
	N[14].Size = UDim2.new(1, 0, 1, 0)
	N[14].Position = UDim2.new(0, 0, 0, 0)
	N[14].BackgroundTransparency = 1
	N[14].BorderSizePixel = 0
	N[14].ZIndex = 1
	N[14].Parent = N[13]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[14] end
	N[15] = Instance.new("ImageLabel")
	N[15].Name = "Burst"
	N[15].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[15].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[15].AnchorPoint = Vector2.new(0.5, 0.5)
	N[15].BackgroundTransparency = 1
	N[15].BorderSizePixel = 0
	N[15].Image = "rbxassetid://125970712929671"
	N[15].ScaleType = Enum.ScaleType.Fit
	N[15].ImageTransparency = 0.46
	N[15].Parent = N[14]
	N[16] = Instance.new("Frame")
	N[16].Name = "Gloss"
	N[16].Size = UDim2.new(1, 0, 0.5, 0)
	N[16].Position = UDim2.new(0, 0, 0, 0)
	N[16].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[16].BorderSizePixel = 0
	N[16].ZIndex = 1
	N[16].Parent = N[13]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[16] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[16] end
	N[17] = Instance.new("TextLabel")
	N[17].Name = "DayLabel"
	N[17].Size = UDim2.new(1, -12, 0, 18)
	N[17].Position = UDim2.new(0.5, 0, 0, 10)
	N[17].AnchorPoint = Vector2.new(0.5, 0)
	N[17].BackgroundTransparency = 1
	N[17].BorderSizePixel = 0
	N[17].ZIndex = 3
	N[17].Text = "JOUR 1"
	N[17].Font = Enum.Font.LuckiestGuy
	N[17].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[17].TextScaled = true
	N[17].TextXAlignment = Enum.TextXAlignment.Center
	N[17].TextYAlignment = Enum.TextYAlignment.Center
	N[17].Parent = N[13]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[17] end
	N[18] = Instance.new("Frame")
	N[18].Name = "Icon"
	N[18].Size = UDim2.new(0.84, 0, 0.6, 0)
	N[18].Position = UDim2.new(0.5, 0, 0.53, 0)
	N[18].AnchorPoint = Vector2.new(0.5, 0.5)
	N[18].BackgroundTransparency = 1
	N[18].BorderSizePixel = 0
	N[18].ZIndex = 2
	N[18].Parent = N[13]
	N[19] = Instance.new("TextLabel")
	N[19].Name = "Emoji"
	N[19].Size = UDim2.new(1, 0, 1, 0)
	N[19].BackgroundTransparency = 1
	N[19].BorderSizePixel = 0
	N[19].Text = ""
	N[19].Font = Enum.Font.GothamBold
	N[19].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[19].TextScaled = true
	N[19].TextXAlignment = Enum.TextXAlignment.Center
	N[19].TextYAlignment = Enum.TextYAlignment.Center
	N[19].Parent = N[18]
	N[20] = Instance.new("TextLabel")
	N[20].Name = "BlockLabel"
	N[20].Size = UDim2.new(1, -8, 0, 18)
	N[20].Position = UDim2.new(0.5, 0, 1, -7)
	N[20].AnchorPoint = Vector2.new(0.5, 1)
	N[20].BackgroundTransparency = 1
	N[20].BorderSizePixel = 0
	N[20].ZIndex = 3
	N[20].Text = "COMMUN"
	N[20].Font = Enum.Font.LuckiestGuy
	N[20].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[20].TextScaled = true
	N[20].TextXAlignment = Enum.TextXAlignment.Center
	N[20].TextYAlignment = Enum.TextYAlignment.Center
	N[20].Parent = N[13]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[20] end
	N[21] = Instance.new("Frame")
	N[21].Name = "Lock"
	N[21].Size = UDim2.new(1, 0, 1, 0)
	N[21].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[21].BackgroundTransparency = 0.5
	N[21].BorderSizePixel = 0
	N[21].ZIndex = 7
	N[21].Parent = N[13]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[21] end
	N[22] = Instance.new("ImageLabel")
	N[22].Name = "Padlock"
	N[22].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[22].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[22].AnchorPoint = Vector2.new(0.5, 0.5)
	N[22].BackgroundTransparency = 1
	N[22].BorderSizePixel = 0
	N[22].ZIndex = 8
	N[22].Image = "rbxassetid://17368080973"
	N[22].ScaleType = Enum.ScaleType.Fit
	N[22].Parent = N[21]
	N[23] = Instance.new("TextButton")
	N[23].Name = "Day2"
	N[23].Size = UDim2.new(0.333, -4, 1, 0)
	N[23].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[23].BorderSizePixel = 0
	N[23].ClipsDescendants = true
	N[23].LayoutOrder = 2
	N[23].AutoButtonColor = false
	N[23].Text = ""
	N[23].Parent = N[12]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[23] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[23] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[23] end
	N[24] = Instance.new("CanvasGroup")
	N[24].Name = "Fond"
	N[24].Size = UDim2.new(1, 0, 1, 0)
	N[24].Position = UDim2.new(0, 0, 0, 0)
	N[24].BackgroundTransparency = 1
	N[24].BorderSizePixel = 0
	N[24].ZIndex = 1
	N[24].Parent = N[23]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[24] end
	N[25] = Instance.new("ImageLabel")
	N[25].Name = "Burst"
	N[25].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[25].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[25].AnchorPoint = Vector2.new(0.5, 0.5)
	N[25].BackgroundTransparency = 1
	N[25].BorderSizePixel = 0
	N[25].Image = "rbxassetid://125970712929671"
	N[25].ScaleType = Enum.ScaleType.Fit
	N[25].ImageTransparency = 0.46
	N[25].Parent = N[24]
	N[26] = Instance.new("Frame")
	N[26].Name = "Gloss"
	N[26].Size = UDim2.new(1, 0, 0.5, 0)
	N[26].Position = UDim2.new(0, 0, 0, 0)
	N[26].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[26].BorderSizePixel = 0
	N[26].ZIndex = 1
	N[26].Parent = N[23]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[26] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[26] end
	N[27] = Instance.new("TextLabel")
	N[27].Name = "DayLabel"
	N[27].Size = UDim2.new(1, -12, 0, 18)
	N[27].Position = UDim2.new(0.5, 0, 0, 10)
	N[27].AnchorPoint = Vector2.new(0.5, 0)
	N[27].BackgroundTransparency = 1
	N[27].BorderSizePixel = 0
	N[27].ZIndex = 3
	N[27].Text = "JOUR 2"
	N[27].Font = Enum.Font.LuckiestGuy
	N[27].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[27].TextScaled = true
	N[27].TextXAlignment = Enum.TextXAlignment.Center
	N[27].TextYAlignment = Enum.TextYAlignment.Center
	N[27].Parent = N[23]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[27] end
	N[28] = Instance.new("Frame")
	N[28].Name = "Icon"
	N[28].Size = UDim2.new(0.84, 0, 0.6, 0)
	N[28].Position = UDim2.new(0.5, 0, 0.53, 0)
	N[28].AnchorPoint = Vector2.new(0.5, 0.5)
	N[28].BackgroundTransparency = 1
	N[28].BorderSizePixel = 0
	N[28].ZIndex = 2
	N[28].Parent = N[23]
	N[29] = Instance.new("TextLabel")
	N[29].Name = "Emoji"
	N[29].Size = UDim2.new(1, 0, 1, 0)
	N[29].BackgroundTransparency = 1
	N[29].BorderSizePixel = 0
	N[29].Text = ""
	N[29].Font = Enum.Font.GothamBold
	N[29].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[29].TextScaled = true
	N[29].TextXAlignment = Enum.TextXAlignment.Center
	N[29].TextYAlignment = Enum.TextYAlignment.Center
	N[29].Parent = N[28]
	N[30] = Instance.new("TextLabel")
	N[30].Name = "BlockLabel"
	N[30].Size = UDim2.new(1, -8, 0, 18)
	N[30].Position = UDim2.new(0.5, 0, 1, -7)
	N[30].AnchorPoint = Vector2.new(0.5, 1)
	N[30].BackgroundTransparency = 1
	N[30].BorderSizePixel = 0
	N[30].ZIndex = 3
	N[30].Text = "×2 COMMUN"
	N[30].Font = Enum.Font.GothamBold
	N[30].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[30].TextScaled = true
	N[30].TextXAlignment = Enum.TextXAlignment.Center
	N[30].TextYAlignment = Enum.TextYAlignment.Center
	N[30].Parent = N[23]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[30] end
	N[31] = Instance.new("Frame")
	N[31].Name = "Lock"
	N[31].Size = UDim2.new(1, 0, 1, 0)
	N[31].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[31].BackgroundTransparency = 0.5
	N[31].BorderSizePixel = 0
	N[31].ZIndex = 7
	N[31].Parent = N[23]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[31] end
	N[32] = Instance.new("ImageLabel")
	N[32].Name = "Padlock"
	N[32].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[32].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[32].AnchorPoint = Vector2.new(0.5, 0.5)
	N[32].BackgroundTransparency = 1
	N[32].BorderSizePixel = 0
	N[32].ZIndex = 8
	N[32].Image = "rbxassetid://17368080973"
	N[32].ScaleType = Enum.ScaleType.Fit
	N[32].Parent = N[31]
	N[33] = Instance.new("TextButton")
	N[33].Name = "Day3"
	N[33].Size = UDim2.new(0.333, -4, 1, 0)
	N[33].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[33].BorderSizePixel = 0
	N[33].ClipsDescendants = true
	N[33].LayoutOrder = 3
	N[33].AutoButtonColor = false
	N[33].Text = ""
	N[33].Parent = N[12]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[33] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[33] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[33] end
	N[34] = Instance.new("CanvasGroup")
	N[34].Name = "Fond"
	N[34].Size = UDim2.new(1, 0, 1, 0)
	N[34].Position = UDim2.new(0, 0, 0, 0)
	N[34].BackgroundTransparency = 1
	N[34].BorderSizePixel = 0
	N[34].ZIndex = 1
	N[34].Parent = N[33]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[34] end
	N[35] = Instance.new("ImageLabel")
	N[35].Name = "Burst"
	N[35].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[35].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[35].AnchorPoint = Vector2.new(0.5, 0.5)
	N[35].BackgroundTransparency = 1
	N[35].BorderSizePixel = 0
	N[35].Image = "rbxassetid://125970712929671"
	N[35].ScaleType = Enum.ScaleType.Fit
	N[35].ImageTransparency = 0.46
	N[35].Parent = N[34]
	N[36] = Instance.new("Frame")
	N[36].Name = "Gloss"
	N[36].Size = UDim2.new(1, 0, 0.5, 0)
	N[36].Position = UDim2.new(0, 0, 0, 0)
	N[36].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[36].BorderSizePixel = 0
	N[36].ZIndex = 1
	N[36].Parent = N[33]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[36] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[36] end
	N[37] = Instance.new("TextLabel")
	N[37].Name = "DayLabel"
	N[37].Size = UDim2.new(1, -12, 0, 18)
	N[37].Position = UDim2.new(0.5, 0, 0, 10)
	N[37].AnchorPoint = Vector2.new(0.5, 0)
	N[37].BackgroundTransparency = 1
	N[37].BorderSizePixel = 0
	N[37].ZIndex = 3
	N[37].Text = "JOUR 3"
	N[37].Font = Enum.Font.LuckiestGuy
	N[37].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[37].TextScaled = true
	N[37].TextXAlignment = Enum.TextXAlignment.Center
	N[37].TextYAlignment = Enum.TextYAlignment.Center
	N[37].Parent = N[33]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[37] end
	N[38] = Instance.new("Frame")
	N[38].Name = "Icon"
	N[38].Size = UDim2.new(0.84, 0, 0.6, 0)
	N[38].Position = UDim2.new(0.5, 0, 0.53, 0)
	N[38].AnchorPoint = Vector2.new(0.5, 0.5)
	N[38].BackgroundTransparency = 1
	N[38].BorderSizePixel = 0
	N[38].ZIndex = 2
	N[38].Parent = N[33]
	N[39] = Instance.new("TextLabel")
	N[39].Name = "Emoji"
	N[39].Size = UDim2.new(1, 0, 1, 0)
	N[39].BackgroundTransparency = 1
	N[39].BorderSizePixel = 0
	N[39].Text = ""
	N[39].Font = Enum.Font.GothamBold
	N[39].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[39].TextScaled = true
	N[39].TextXAlignment = Enum.TextXAlignment.Center
	N[39].TextYAlignment = Enum.TextYAlignment.Center
	N[39].Parent = N[38]
	N[40] = Instance.new("TextLabel")
	N[40].Name = "BlockLabel"
	N[40].Size = UDim2.new(1, -8, 0, 18)
	N[40].Position = UDim2.new(0.5, 0, 1, -7)
	N[40].AnchorPoint = Vector2.new(0.5, 1)
	N[40].BackgroundTransparency = 1
	N[40].BorderSizePixel = 0
	N[40].ZIndex = 3
	N[40].Text = "×3 PEU COMMUN"
	N[40].Font = Enum.Font.GothamBold
	N[40].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[40].TextScaled = true
	N[40].TextXAlignment = Enum.TextXAlignment.Center
	N[40].TextYAlignment = Enum.TextYAlignment.Center
	N[40].Parent = N[33]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[40] end
	N[41] = Instance.new("Frame")
	N[41].Name = "Lock"
	N[41].Size = UDim2.new(1, 0, 1, 0)
	N[41].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[41].BackgroundTransparency = 0.5
	N[41].BorderSizePixel = 0
	N[41].ZIndex = 7
	N[41].Parent = N[33]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[41] end
	N[42] = Instance.new("ImageLabel")
	N[42].Name = "Padlock"
	N[42].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[42].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[42].AnchorPoint = Vector2.new(0.5, 0.5)
	N[42].BackgroundTransparency = 1
	N[42].BorderSizePixel = 0
	N[42].ZIndex = 8
	N[42].Image = "rbxassetid://17368080973"
	N[42].ScaleType = Enum.ScaleType.Fit
	N[42].Parent = N[41]
	N[43] = Instance.new("Frame")
	N[43].Name = "Row2"
	N[43].Size = UDim2.new(1, 0, 0.5, -5)
	N[43].Position = UDim2.new(0, 0, 0.5, 5)
	N[43].AnchorPoint = Vector2.new(0, 0)
	N[43].BackgroundTransparency = 1
	N[43].BorderSizePixel = 0
	N[43].Parent = N[11]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[43] end
	N[44] = Instance.new("TextButton")
	N[44].Name = "Day4"
	N[44].Size = UDim2.new(0.333, -4, 1, 0)
	N[44].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[44].BorderSizePixel = 0
	N[44].ClipsDescendants = true
	N[44].LayoutOrder = 1
	N[44].AutoButtonColor = false
	N[44].Text = ""
	N[44].Parent = N[43]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[44] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[44] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[44] end
	N[45] = Instance.new("CanvasGroup")
	N[45].Name = "Fond"
	N[45].Size = UDim2.new(1, 0, 1, 0)
	N[45].Position = UDim2.new(0, 0, 0, 0)
	N[45].BackgroundTransparency = 1
	N[45].BorderSizePixel = 0
	N[45].ZIndex = 1
	N[45].Parent = N[44]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[45] end
	N[46] = Instance.new("ImageLabel")
	N[46].Name = "Burst"
	N[46].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[46].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[46].AnchorPoint = Vector2.new(0.5, 0.5)
	N[46].BackgroundTransparency = 1
	N[46].BorderSizePixel = 0
	N[46].Image = "rbxassetid://125970712929671"
	N[46].ScaleType = Enum.ScaleType.Fit
	N[46].ImageTransparency = 0.46
	N[46].Parent = N[45]
	N[47] = Instance.new("Frame")
	N[47].Name = "Gloss"
	N[47].Size = UDim2.new(1, 0, 0.5, 0)
	N[47].Position = UDim2.new(0, 0, 0, 0)
	N[47].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[47].BorderSizePixel = 0
	N[47].ZIndex = 1
	N[47].Parent = N[44]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[47] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[47] end
	N[48] = Instance.new("TextLabel")
	N[48].Name = "DayLabel"
	N[48].Size = UDim2.new(1, -12, 0, 18)
	N[48].Position = UDim2.new(0.5, 0, 0, 10)
	N[48].AnchorPoint = Vector2.new(0.5, 0)
	N[48].BackgroundTransparency = 1
	N[48].BorderSizePixel = 0
	N[48].ZIndex = 3
	N[48].Text = "JOUR 4"
	N[48].Font = Enum.Font.LuckiestGuy
	N[48].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[48].TextScaled = true
	N[48].TextXAlignment = Enum.TextXAlignment.Center
	N[48].TextYAlignment = Enum.TextYAlignment.Center
	N[48].Parent = N[44]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[48] end
	N[49] = Instance.new("Frame")
	N[49].Name = "Icon"
	N[49].Size = UDim2.new(0.84, 0, 0.6, 0)
	N[49].Position = UDim2.new(0.5, 0, 0.53, 0)
	N[49].AnchorPoint = Vector2.new(0.5, 0.5)
	N[49].BackgroundTransparency = 1
	N[49].BorderSizePixel = 0
	N[49].ZIndex = 2
	N[49].Parent = N[44]
	N[50] = Instance.new("TextLabel")
	N[50].Name = "Emoji"
	N[50].Size = UDim2.new(1, 0, 1, 0)
	N[50].BackgroundTransparency = 1
	N[50].BorderSizePixel = 0
	N[50].Text = ""
	N[50].Font = Enum.Font.GothamBold
	N[50].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[50].TextScaled = true
	N[50].TextXAlignment = Enum.TextXAlignment.Center
	N[50].TextYAlignment = Enum.TextYAlignment.Center
	N[50].Parent = N[49]
	N[51] = Instance.new("TextLabel")
	N[51].Name = "BlockLabel"
	N[51].Size = UDim2.new(1, -8, 0, 18)
	N[51].Position = UDim2.new(0.5, 0, 1, -7)
	N[51].AnchorPoint = Vector2.new(0.5, 1)
	N[51].BackgroundTransparency = 1
	N[51].BorderSizePixel = 0
	N[51].ZIndex = 3
	N[51].Text = "×4 RARE"
	N[51].Font = Enum.Font.GothamBold
	N[51].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[51].TextScaled = true
	N[51].TextXAlignment = Enum.TextXAlignment.Center
	N[51].TextYAlignment = Enum.TextYAlignment.Center
	N[51].Parent = N[44]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[51] end
	N[52] = Instance.new("Frame")
	N[52].Name = "Lock"
	N[52].Size = UDim2.new(1, 0, 1, 0)
	N[52].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[52].BackgroundTransparency = 0.5
	N[52].BorderSizePixel = 0
	N[52].ZIndex = 7
	N[52].Parent = N[44]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[52] end
	N[53] = Instance.new("ImageLabel")
	N[53].Name = "Padlock"
	N[53].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[53].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[53].AnchorPoint = Vector2.new(0.5, 0.5)
	N[53].BackgroundTransparency = 1
	N[53].BorderSizePixel = 0
	N[53].ZIndex = 8
	N[53].Image = "rbxassetid://17368080973"
	N[53].ScaleType = Enum.ScaleType.Fit
	N[53].Parent = N[52]
	N[54] = Instance.new("TextButton")
	N[54].Name = "Day5"
	N[54].Size = UDim2.new(0.333, -4, 1, 0)
	N[54].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[54].BorderSizePixel = 0
	N[54].ClipsDescendants = true
	N[54].LayoutOrder = 2
	N[54].AutoButtonColor = false
	N[54].Text = ""
	N[54].Parent = N[43]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[54] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[54] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[54] end
	N[55] = Instance.new("CanvasGroup")
	N[55].Name = "Fond"
	N[55].Size = UDim2.new(1, 0, 1, 0)
	N[55].Position = UDim2.new(0, 0, 0, 0)
	N[55].BackgroundTransparency = 1
	N[55].BorderSizePixel = 0
	N[55].ZIndex = 1
	N[55].Parent = N[54]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[55] end
	N[56] = Instance.new("ImageLabel")
	N[56].Name = "Burst"
	N[56].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[56].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[56].AnchorPoint = Vector2.new(0.5, 0.5)
	N[56].BackgroundTransparency = 1
	N[56].BorderSizePixel = 0
	N[56].Image = "rbxassetid://125970712929671"
	N[56].ScaleType = Enum.ScaleType.Fit
	N[56].ImageTransparency = 0.46
	N[56].Parent = N[55]
	N[57] = Instance.new("Frame")
	N[57].Name = "Gloss"
	N[57].Size = UDim2.new(1, 0, 0.5, 0)
	N[57].Position = UDim2.new(0, 0, 0, 0)
	N[57].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[57].BorderSizePixel = 0
	N[57].ZIndex = 1
	N[57].Parent = N[54]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[57] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[57] end
	N[58] = Instance.new("TextLabel")
	N[58].Name = "DayLabel"
	N[58].Size = UDim2.new(1, -12, 0, 18)
	N[58].Position = UDim2.new(0.5, 0, 0, 10)
	N[58].AnchorPoint = Vector2.new(0.5, 0)
	N[58].BackgroundTransparency = 1
	N[58].BorderSizePixel = 0
	N[58].ZIndex = 3
	N[58].Text = "JOUR 5"
	N[58].Font = Enum.Font.LuckiestGuy
	N[58].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[58].TextScaled = true
	N[58].TextXAlignment = Enum.TextXAlignment.Center
	N[58].TextYAlignment = Enum.TextYAlignment.Center
	N[58].Parent = N[54]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[58] end
	N[59] = Instance.new("Frame")
	N[59].Name = "Icon"
	N[59].Size = UDim2.new(0.84, 0, 0.6, 0)
	N[59].Position = UDim2.new(0.5, 0, 0.53, 0)
	N[59].AnchorPoint = Vector2.new(0.5, 0.5)
	N[59].BackgroundTransparency = 1
	N[59].BorderSizePixel = 0
	N[59].ZIndex = 2
	N[59].Parent = N[54]
	N[60] = Instance.new("TextLabel")
	N[60].Name = "Emoji"
	N[60].Size = UDim2.new(1, 0, 1, 0)
	N[60].BackgroundTransparency = 1
	N[60].BorderSizePixel = 0
	N[60].Text = ""
	N[60].Font = Enum.Font.GothamBold
	N[60].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[60].TextScaled = true
	N[60].TextXAlignment = Enum.TextXAlignment.Center
	N[60].TextYAlignment = Enum.TextYAlignment.Center
	N[60].Parent = N[59]
	N[61] = Instance.new("TextLabel")
	N[61].Name = "BlockLabel"
	N[61].Size = UDim2.new(1, -8, 0, 18)
	N[61].Position = UDim2.new(0.5, 0, 1, -7)
	N[61].AnchorPoint = Vector2.new(0.5, 1)
	N[61].BackgroundTransparency = 1
	N[61].BorderSizePixel = 0
	N[61].ZIndex = 3
	N[61].Text = "×5 RARE"
	N[61].Font = Enum.Font.GothamBold
	N[61].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[61].TextScaled = true
	N[61].TextXAlignment = Enum.TextXAlignment.Center
	N[61].TextYAlignment = Enum.TextYAlignment.Center
	N[61].Parent = N[54]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[61] end
	N[62] = Instance.new("Frame")
	N[62].Name = "Lock"
	N[62].Size = UDim2.new(1, 0, 1, 0)
	N[62].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[62].BackgroundTransparency = 0.5
	N[62].BorderSizePixel = 0
	N[62].ZIndex = 7
	N[62].Parent = N[54]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[62] end
	N[63] = Instance.new("ImageLabel")
	N[63].Name = "Padlock"
	N[63].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[63].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[63].AnchorPoint = Vector2.new(0.5, 0.5)
	N[63].BackgroundTransparency = 1
	N[63].BorderSizePixel = 0
	N[63].ZIndex = 8
	N[63].Image = "rbxassetid://17368080973"
	N[63].ScaleType = Enum.ScaleType.Fit
	N[63].Parent = N[62]
	N[64] = Instance.new("TextButton")
	N[64].Name = "Day6"
	N[64].Size = UDim2.new(0.333, -4, 1, 0)
	N[64].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[64].BorderSizePixel = 0
	N[64].ClipsDescendants = true
	N[64].LayoutOrder = 3
	N[64].AutoButtonColor = false
	N[64].Text = ""
	N[64].Parent = N[43]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[64] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[64] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[64] end
	N[65] = Instance.new("CanvasGroup")
	N[65].Name = "Fond"
	N[65].Size = UDim2.new(1, 0, 1, 0)
	N[65].Position = UDim2.new(0, 0, 0, 0)
	N[65].BackgroundTransparency = 1
	N[65].BorderSizePixel = 0
	N[65].ZIndex = 1
	N[65].Parent = N[64]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[65] end
	N[66] = Instance.new("ImageLabel")
	N[66].Name = "Burst"
	N[66].Size = UDim2.new(1.4, 0, 1.4, 0)
	N[66].Position = UDim2.new(0.5, 0, 0.55, 0)
	N[66].AnchorPoint = Vector2.new(0.5, 0.5)
	N[66].BackgroundTransparency = 1
	N[66].BorderSizePixel = 0
	N[66].Image = "rbxassetid://125970712929671"
	N[66].ScaleType = Enum.ScaleType.Fit
	N[66].ImageTransparency = 0.46
	N[66].Parent = N[65]
	N[67] = Instance.new("Frame")
	N[67].Name = "Gloss"
	N[67].Size = UDim2.new(1, 0, 0.5, 0)
	N[67].Position = UDim2.new(0, 0, 0, 0)
	N[67].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[67].BorderSizePixel = 0
	N[67].ZIndex = 1
	N[67].Parent = N[64]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[67] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[67] end
	N[68] = Instance.new("TextLabel")
	N[68].Name = "DayLabel"
	N[68].Size = UDim2.new(1, -12, 0, 18)
	N[68].Position = UDim2.new(0.5, 0, 0, 10)
	N[68].AnchorPoint = Vector2.new(0.5, 0)
	N[68].BackgroundTransparency = 1
	N[68].BorderSizePixel = 0
	N[68].ZIndex = 3
	N[68].Text = "JOUR 6"
	N[68].Font = Enum.Font.LuckiestGuy
	N[68].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[68].TextScaled = true
	N[68].TextXAlignment = Enum.TextXAlignment.Center
	N[68].TextYAlignment = Enum.TextYAlignment.Center
	N[68].Parent = N[64]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[68] end
	N[69] = Instance.new("Frame")
	N[69].Name = "Icon"
	N[69].Size = UDim2.new(0.84, 0, 0.6, 0)
	N[69].Position = UDim2.new(0.5, 0, 0.53, 0)
	N[69].AnchorPoint = Vector2.new(0.5, 0.5)
	N[69].BackgroundTransparency = 1
	N[69].BorderSizePixel = 0
	N[69].ZIndex = 2
	N[69].Parent = N[64]
	N[70] = Instance.new("TextLabel")
	N[70].Name = "Emoji"
	N[70].Size = UDim2.new(1, 0, 1, 0)
	N[70].BackgroundTransparency = 1
	N[70].BorderSizePixel = 0
	N[70].Text = ""
	N[70].Font = Enum.Font.GothamBold
	N[70].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[70].TextScaled = true
	N[70].TextXAlignment = Enum.TextXAlignment.Center
	N[70].TextYAlignment = Enum.TextYAlignment.Center
	N[70].Parent = N[69]
	N[71] = Instance.new("TextLabel")
	N[71].Name = "BlockLabel"
	N[71].Size = UDim2.new(1, -8, 0, 18)
	N[71].Position = UDim2.new(0.5, 0, 1, -7)
	N[71].AnchorPoint = Vector2.new(0.5, 1)
	N[71].BackgroundTransparency = 1
	N[71].BorderSizePixel = 0
	N[71].ZIndex = 3
	N[71].Text = "×6 ÉPIQUE"
	N[71].Font = Enum.Font.GothamBold
	N[71].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[71].TextScaled = true
	N[71].TextXAlignment = Enum.TextXAlignment.Center
	N[71].TextYAlignment = Enum.TextYAlignment.Center
	N[71].Parent = N[64]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[71] end
	N[72] = Instance.new("Frame")
	N[72].Name = "Lock"
	N[72].Size = UDim2.new(1, 0, 1, 0)
	N[72].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[72].BackgroundTransparency = 0.5
	N[72].BorderSizePixel = 0
	N[72].ZIndex = 7
	N[72].Parent = N[64]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[72] end
	N[73] = Instance.new("ImageLabel")
	N[73].Name = "Padlock"
	N[73].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[73].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[73].AnchorPoint = Vector2.new(0.5, 0.5)
	N[73].BackgroundTransparency = 1
	N[73].BorderSizePixel = 0
	N[73].ZIndex = 8
	N[73].Image = "rbxassetid://17368080973"
	N[73].ScaleType = Enum.ScaleType.Fit
	N[73].Parent = N[72]
	N[74] = Instance.new("Frame")
	N[74].Name = "Day7Wrap"
	N[74].Size = UDim2.new(0.32, 0, 1, 0)
	N[74].Position = UDim2.new(1, 0, 0, 0)
	N[74].AnchorPoint = Vector2.new(1, 0)
	N[74].BackgroundTransparency = 1
	N[74].BorderSizePixel = 0
	N[74].Parent = N[10]
	N[74]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0.32,-8],\"position\":[0.5,0,1,0],\"anchor\":[0.5,1]}}")
	N[75] = Instance.new("TextButton")
	N[75].Name = "Day7"
	N[75].Size = UDim2.new(1, 0, 1, 0)
	N[75].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[75].BorderSizePixel = 0
	N[75].ClipsDescendants = true
	N[75].AutoButtonColor = false
	N[75].Text = ""
	N[75].Parent = N[74]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[75] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[75] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 180, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 148, 76))}) m.Rotation = 45 m.Parent = N[75] end
	N[76] = Instance.new("CanvasGroup")
	N[76].Name = "Fond"
	N[76].Size = UDim2.new(1, 0, 1, 0)
	N[76].Position = UDim2.new(0, 0, 0, 0)
	N[76].BackgroundTransparency = 1
	N[76].BorderSizePixel = 0
	N[76].ZIndex = 1
	N[76].Parent = N[75]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[76] end
	N[77] = Instance.new("ImageLabel")
	N[77].Name = "Burst"
	N[77].Size = UDim2.new(1.75, 0, 1.75, 0)
	N[77].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[77].AnchorPoint = Vector2.new(0.5, 0.5)
	N[77].BackgroundTransparency = 1
	N[77].BorderSizePixel = 0
	N[77].Image = "rbxassetid://125970712929671"
	N[77].ScaleType = Enum.ScaleType.Fit
	N[77].ImageTransparency = 0.46
	N[77].Parent = N[76]
	N[78] = Instance.new("Frame")
	N[78].Name = "Gloss"
	N[78].Size = UDim2.new(1, 0, 0.5, 0)
	N[78].Position = UDim2.new(0, 0, 0, 0)
	N[78].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[78].BorderSizePixel = 0
	N[78].ZIndex = 1
	N[78].Parent = N[75]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[78] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[78] end
	N[79] = Instance.new("TextLabel")
	N[79].Name = "DayLabel"
	N[79].Size = UDim2.new(1, -12, 0, 20)
	N[79].Position = UDim2.new(0.5, 0, 0, 9)
	N[79].AnchorPoint = Vector2.new(0.5, 0)
	N[79].BackgroundTransparency = 1
	N[79].BorderSizePixel = 0
	N[79].ZIndex = 3
	N[79].Text = "JOUR 7 — GROS LOT"
	N[79].Font = Enum.Font.LuckiestGuy
	N[79].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[79].TextSize = 16
	N[79].TextXAlignment = Enum.TextXAlignment.Center
	N[79].TextYAlignment = Enum.TextYAlignment.Center
	N[79].Parent = N[75]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[79] end
	N[80] = Instance.new("Frame")
	N[80].Name = "Icon"
	N[80].Size = UDim2.new(0.82, 0, 0.62, 0)
	N[80].Position = UDim2.new(0.5, 0, 0.53, 0)
	N[80].AnchorPoint = Vector2.new(0.5, 0.5)
	N[80].BackgroundTransparency = 1
	N[80].BorderSizePixel = 0
	N[80].ZIndex = 2
	N[80].Parent = N[75]
	N[81] = Instance.new("TextLabel")
	N[81].Name = "Emoji"
	N[81].Size = UDim2.new(1, 0, 1, 0)
	N[81].BackgroundTransparency = 1
	N[81].BorderSizePixel = 0
	N[81].Text = ""
	N[81].Font = Enum.Font.GothamBold
	N[81].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[81].TextScaled = true
	N[81].TextXAlignment = Enum.TextXAlignment.Center
	N[81].TextYAlignment = Enum.TextYAlignment.Center
	N[81].Parent = N[80]
	N[82] = Instance.new("TextLabel")
	N[82].Name = "BlockLabel"
	N[82].Size = UDim2.new(1, -8, 0, 18)
	N[82].Position = UDim2.new(0.5, 0, 1, -7)
	N[82].AnchorPoint = Vector2.new(0.5, 1)
	N[82].BackgroundTransparency = 1
	N[82].BorderSizePixel = 0
	N[82].ZIndex = 3
	N[82].Text = "×3 LÉGENDAIRE + ASTRAL"
	N[82].Font = Enum.Font.GothamBold
	N[82].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[82].TextScaled = true
	N[82].TextXAlignment = Enum.TextXAlignment.Center
	N[82].TextYAlignment = Enum.TextYAlignment.Center
	N[82].Parent = N[75]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[82] end
	N[83] = Instance.new("Frame")
	N[83].Name = "Lock"
	N[83].Size = UDim2.new(1, 0, 1, 0)
	N[83].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[83].BackgroundTransparency = 0.5
	N[83].BorderSizePixel = 0
	N[83].ZIndex = 7
	N[83].Parent = N[75]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[83] end
	N[84] = Instance.new("ImageLabel")
	N[84].Name = "Padlock"
	N[84].Size = UDim2.new(0.34, 0, 0.34, 0)
	N[84].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[84].AnchorPoint = Vector2.new(0.5, 0.5)
	N[84].BackgroundTransparency = 1
	N[84].BorderSizePixel = 0
	N[84].ZIndex = 8
	N[84].Image = "rbxassetid://17368080973"
	N[84].ScaleType = Enum.ScaleType.Fit
	N[84].Parent = N[83]
	N[85] = Instance.new("TextLabel")
	N[85].Name = "Hint"
	N[85].Size = UDim2.new(1, -40, 0, 30)
	N[85].Position = UDim2.new(0.5, 0, 1, -12)
	N[85].AnchorPoint = Vector2.new(0.5, 1)
	N[85].BackgroundTransparency = 1
	N[85].BorderSizePixel = 0
	N[85].Text = "Réclame ta récompense du jour !"
	N[85].Font = Enum.Font.GothamBold
	N[85].TextColor3 = Color3.fromRGB(226, 240, 220)
	N[85].TextSize = 14
	N[85].TextXAlignment = Enum.TextXAlignment.Center
	N[85].TextYAlignment = Enum.TextYAlignment.Center
	N[85].Parent = N[3]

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
ctrl.Name = "QuotidienController"
ctrl.Source = [==[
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
]==]
ctrl.Parent = gui

gui.Parent = CONFIG.PARENT
print(("[HyperUI] %s construit : %d instances GUI"):format(GUI_NAME, 85))
