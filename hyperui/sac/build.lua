--------------------------------------------------------------------
-- SacGUI — genere par HyperUI depuis ui.json
-- NE PAS EDITER A LA MAIN : modifier ui.json puis relancer build.mjs.
-- A executer dans la barre de commande de Roblox Studio, ou via run_code (MCP).
-- Reexecutable sans risque : remplace la ScreenGui existante du meme nom.
--------------------------------------------------------------------

local CONFIG = {
	PARENT = game:GetService("StarterGui"),  -- StarterGui (defaut) ; ou un PlayerGui pour tester en Play
	REPLACE_EXISTING = true,
}

local GUI_NAME = "SacGUI"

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
	N[3].Size = UDim2.new(0.9, 0, 0.86, 0)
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
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(116, 176, 240)), ColorSequenceKeypoint.new(1, Color3.fromRGB(42, 90, 160))}) m.Rotation = 45 m.Parent = N[3] end
	do local m = Instance.new("UISizeConstraint") m.MinSize = Vector2.new(300, 340) m.MaxSize = Vector2.new(1200, 760) m.Parent = N[3] end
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
	N[5].Size = UDim2.new(1, -240, 0, 44)
	N[5].Position = UDim2.new(0, 24, 0, 14)
	N[5].AnchorPoint = Vector2.new(0, 1)
	N[5].BackgroundTransparency = 1
	N[5].BorderSizePixel = 0
	N[5].ZIndex = 6
	N[5].Text = "INVENTAIRE"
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
	N[6].BackgroundTransparency = 1
	N[6].BorderSizePixel = 0
	N[6].Parent = N[3]
	N[7] = Instance.new("TextLabel")
	N[7].Name = "Count"
	N[7].Size = UDim2.new(0, 150, 0, 26)
	N[7].Position = UDim2.new(1, -64, 0, 8)
	N[7].AnchorPoint = Vector2.new(1, 0)
	N[7].BackgroundTransparency = 1
	N[7].BorderSizePixel = 0
	N[7].ZIndex = 6
	N[7].Text = "0 objet(s)"
	N[7].Font = Enum.Font.LuckiestGuy
	N[7].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[7].TextSize = 17
	N[7].TextWrapped = false
	N[7].TextXAlignment = Enum.TextXAlignment.Right
	N[7].TextYAlignment = Enum.TextYAlignment.Center
	N[7].Parent = N[6]
	N[7]:SetAttribute("HResV", "{\"portrait\":{\"visible\":false}}")
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[7] end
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
	N[10].Name = "Tabs"
	N[10].Size = UDim2.new(1, -48, 0, 40)
	N[10].Position = UDim2.new(0.5, 0, 0, 46)
	N[10].AnchorPoint = Vector2.new(0.5, 0)
	N[10].BackgroundTransparency = 1
	N[10].BorderSizePixel = 0
	N[10].Parent = N[3]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[10] end
	N[11] = Instance.new("TextButton")
	N[11].Name = "TabMonstres"
	N[11].Size = UDim2.new(0.25, -5, 1, 0)
	N[11].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[11].BorderSizePixel = 0
	N[11].LayoutOrder = 1
	N[11].Text = "Monstres"
	N[11].Font = Enum.Font.GothamBold
	N[11].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[11].TextSize = 13
	N[11].TextWrapped = false
	N[11].TextTruncate = Enum.TextTruncate.AtEnd
	N[11].Parent = N[10]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[11] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[11] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(136, 222, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 140, 214))}) m.Rotation = 90 m.Parent = N[11] end
	N[12] = Instance.new("Frame")
	N[12].Name = "Badge"
	N[12].Size = UDim2.new(0, 22, 0, 22)
	N[12].Position = UDim2.new(1, -2, 0, -4)
	N[12].AnchorPoint = Vector2.new(1, 0)
	N[12].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[12].BorderSizePixel = 0
	N[12].Visible = false
	N[12].ZIndex = 3
	N[12].Parent = N[11]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[12] end
	N[13] = Instance.new("TextLabel")
	N[13].Name = "Text"
	N[13].Size = UDim2.new(1, 0, 1, 0)
	N[13].BackgroundTransparency = 1
	N[13].BorderSizePixel = 0
	N[13].Text = "0"
	N[13].Font = Enum.Font.GothamBold
	N[13].TextColor3 = Color3.fromRGB(255, 216, 130)
	N[13].TextSize = 12
	N[13].TextYAlignment = Enum.TextYAlignment.Center
	N[13].Parent = N[12]
	N[14] = Instance.new("TextButton")
	N[14].Name = "TabOeufs"
	N[14].Size = UDim2.new(0.25, -5, 1, 0)
	N[14].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[14].BorderSizePixel = 0
	N[14].LayoutOrder = 2
	N[14].Text = "Œufs"
	N[14].Font = Enum.Font.GothamBold
	N[14].TextColor3 = Color3.fromRGB(166, 196, 230)
	N[14].TextSize = 13
	N[14].TextWrapped = false
	N[14].TextTruncate = Enum.TextTruncate.AtEnd
	N[14].Parent = N[10]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[14] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[14] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 64, 108)), ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 64, 108))}) m.Rotation = 90 m.Parent = N[14] end
	N[15] = Instance.new("Frame")
	N[15].Name = "Badge"
	N[15].Size = UDim2.new(0, 22, 0, 22)
	N[15].Position = UDim2.new(1, -2, 0, -4)
	N[15].AnchorPoint = Vector2.new(1, 0)
	N[15].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[15].BorderSizePixel = 0
	N[15].Visible = false
	N[15].ZIndex = 3
	N[15].Parent = N[14]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[15] end
	N[16] = Instance.new("TextLabel")
	N[16].Name = "Text"
	N[16].Size = UDim2.new(1, 0, 1, 0)
	N[16].BackgroundTransparency = 1
	N[16].BorderSizePixel = 0
	N[16].Text = "0"
	N[16].Font = Enum.Font.GothamBold
	N[16].TextColor3 = Color3.fromRGB(255, 216, 130)
	N[16].TextSize = 12
	N[16].TextYAlignment = Enum.TextYAlignment.Center
	N[16].Parent = N[15]
	N[17] = Instance.new("TextButton")
	N[17].Name = "TabEssences"
	N[17].Size = UDim2.new(0.25, -5, 1, 0)
	N[17].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[17].BorderSizePixel = 0
	N[17].LayoutOrder = 3
	N[17].Text = "Essences"
	N[17].Font = Enum.Font.GothamBold
	N[17].TextColor3 = Color3.fromRGB(166, 196, 230)
	N[17].TextSize = 13
	N[17].TextWrapped = false
	N[17].TextTruncate = Enum.TextTruncate.AtEnd
	N[17].Parent = N[10]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[17] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[17] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 64, 108)), ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 64, 108))}) m.Rotation = 90 m.Parent = N[17] end
	N[18] = Instance.new("Frame")
	N[18].Name = "Badge"
	N[18].Size = UDim2.new(0, 22, 0, 22)
	N[18].Position = UDim2.new(1, -2, 0, -4)
	N[18].AnchorPoint = Vector2.new(1, 0)
	N[18].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[18].BorderSizePixel = 0
	N[18].Visible = false
	N[18].ZIndex = 3
	N[18].Parent = N[17]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[18] end
	N[19] = Instance.new("TextLabel")
	N[19].Name = "Text"
	N[19].Size = UDim2.new(1, 0, 1, 0)
	N[19].BackgroundTransparency = 1
	N[19].BorderSizePixel = 0
	N[19].Text = "0"
	N[19].Font = Enum.Font.GothamBold
	N[19].TextColor3 = Color3.fromRGB(255, 216, 130)
	N[19].TextSize = 12
	N[19].TextYAlignment = Enum.TextYAlignment.Center
	N[19].Parent = N[18]
	N[20] = Instance.new("TextButton")
	N[20].Name = "TabCristaux"
	N[20].Size = UDim2.new(0.25, -5, 1, 0)
	N[20].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[20].BorderSizePixel = 0
	N[20].LayoutOrder = 4
	N[20].Text = "Cristaux"
	N[20].Font = Enum.Font.GothamBold
	N[20].TextColor3 = Color3.fromRGB(166, 196, 230)
	N[20].TextSize = 13
	N[20].TextWrapped = false
	N[20].TextTruncate = Enum.TextTruncate.AtEnd
	N[20].Parent = N[10]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[20] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[20] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 64, 108)), ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 64, 108))}) m.Rotation = 90 m.Parent = N[20] end
	N[21] = Instance.new("Frame")
	N[21].Name = "Badge"
	N[21].Size = UDim2.new(0, 22, 0, 22)
	N[21].Position = UDim2.new(1, -2, 0, -4)
	N[21].AnchorPoint = Vector2.new(1, 0)
	N[21].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[21].BorderSizePixel = 0
	N[21].Visible = false
	N[21].ZIndex = 3
	N[21].Parent = N[20]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[21] end
	N[22] = Instance.new("TextLabel")
	N[22].Name = "Text"
	N[22].Size = UDim2.new(1, 0, 1, 0)
	N[22].BackgroundTransparency = 1
	N[22].BorderSizePixel = 0
	N[22].Text = "0"
	N[22].Font = Enum.Font.GothamBold
	N[22].TextColor3 = Color3.fromRGB(255, 216, 130)
	N[22].TextSize = 12
	N[22].TextYAlignment = Enum.TextYAlignment.Center
	N[22].Parent = N[21]
	N[23] = Instance.new("TextLabel")
	N[23].Name = "Empty"
	N[23].Size = UDim2.new(1, -140, 0, 60)
	N[23].Position = UDim2.new(0.5, 0, 0.5, 24)
	N[23].AnchorPoint = Vector2.new(0.5, 0.5)
	N[23].BackgroundTransparency = 1
	N[23].BorderSizePixel = 0
	N[23].Visible = false
	N[23].ZIndex = 3
	N[23].Text = "Aucun monstre dans ton équipe.\nPrends-en un sur une dalle de ta base."
	N[23].Font = Enum.Font.GothamBold
	N[23].TextColor3 = Color3.fromRGB(222, 238, 252)
	N[23].TextSize = 16
	N[23].TextWrapped = true
	N[23].TextYAlignment = Enum.TextYAlignment.Center
	N[23].Parent = N[3]
	N[24] = Instance.new("ScrollingFrame")
	N[24].Name = "Grid"
	N[24].Size = UDim2.new(1, -48, 1, -158)
	N[24].Position = UDim2.new(0.5, 0, 0, 96)
	N[24].AnchorPoint = Vector2.new(0.5, 0)
	N[24].BackgroundTransparency = 1
	N[24].BorderSizePixel = 0
	N[24].CanvasSize = UDim2.new(0, 0, 0, 0)
	N[24].ScrollBarThickness = 6
	N[24].AutomaticCanvasSize = Enum.AutomaticSize.Y
	N[24].Parent = N[3]
	N[24]:SetAttribute("HResV", "{\"portrait\":{\"layout\":{\"cell\":[0,142,0,172],\"gap\":[0,10,0,10]}}}")
	do local m = Instance.new("UIPadding") m.PaddingTop = UDim.new(0,6) m.PaddingRight = UDim.new(0,6) m.PaddingBottom = UDim.new(0,6) m.PaddingLeft = UDim.new(0,6) m.Parent = N[24] end
	do local m = Instance.new("UIGridLayout") m.CellSize = UDim2.new(0, 152, 0, 182) m.CellPadding = UDim2.new(0, 12, 0, 12) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.SortOrder = Enum.SortOrder.LayoutOrder m.FillDirection = Enum.FillDirection.Horizontal m.Parent = N[24] end
	N[25] = Instance.new("TextButton")
	N[25].Name = "CardTemplate"
	N[25].Size = UDim2.new(0, 152, 0, 182)
	N[25].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[25].BorderSizePixel = 0
	N[25].Visible = false
	N[25].ClipsDescendants = true
	N[25].AutoButtonColor = false
	N[25].Text = ""
	N[25].Parent = N[24]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[25] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(128, 141, 160) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[25] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(116, 176, 240)), ColorSequenceKeypoint.new(1, Color3.fromRGB(78, 134, 206))}) m.Rotation = 45 m.Parent = N[25] end
	N[26] = Instance.new("Frame")
	N[26].Name = "View"
	N[26].Size = UDim2.new(1, 0, 1, 0)
	N[26].Position = UDim2.new(0, 0, 0, 0)
	N[26].BackgroundTransparency = 1
	N[26].BorderSizePixel = 0
	N[26].ZIndex = 1
	N[26].Parent = N[25]
	N[27] = Instance.new("TextLabel")
	N[27].Name = "Emoji"
	N[27].Size = UDim2.new(0.7, 0, 0.7, 0)
	N[27].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[27].AnchorPoint = Vector2.new(0.5, 0.5)
	N[27].BackgroundTransparency = 1
	N[27].BorderSizePixel = 0
	N[27].Text = ""
	N[27].Font = Enum.Font.GothamBold
	N[27].TextColor3 = Color3.fromRGB(222, 238, 252)
	N[27].TextSize = 40
	N[27].TextYAlignment = Enum.TextYAlignment.Center
	N[27].Parent = N[26]
	N[28] = Instance.new("Frame")
	N[28].Name = "VoileHaut"
	N[28].Size = UDim2.new(1, 0, 0, 62)
	N[28].Position = UDim2.new(0, 0, 0, 0)
	N[28].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[28].BorderSizePixel = 0
	N[28].ZIndex = 2
	N[28].Parent = N[25]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[28] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[28] end
	N[29] = Instance.new("Frame")
	N[29].Name = "VoileBas"
	N[29].Size = UDim2.new(1, 0, 0, 54)
	N[29].Position = UDim2.new(0, 0, 1, 0)
	N[29].AnchorPoint = Vector2.new(0, 1)
	N[29].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[29].BorderSizePixel = 0
	N[29].ZIndex = 2
	N[29].Parent = N[25]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[29] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.5)}) m.Parent = N[29] end
	N[30] = Instance.new("TextLabel")
	N[30].Name = "Lvl"
	N[30].Size = UDim2.new(0, 38, 0, 24)
	N[30].Position = UDim2.new(0, 8, 0, 8)
	N[30].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[30].BorderSizePixel = 0
	N[30].ZIndex = 4
	N[30].Text = "1"
	N[30].Font = Enum.Font.GothamBold
	N[30].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[30].TextSize = 14
	N[30].TextWrapped = false
	N[30].TextYAlignment = Enum.TextYAlignment.Center
	N[30].Parent = N[25]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[30] end
	N[31] = Instance.new("TextLabel")
	N[31].Name = "Nom"
	N[31].Size = UDim2.new(1, -58, 0, 36)
	N[31].Position = UDim2.new(1, -9, 0, 45)
	N[31].AnchorPoint = Vector2.new(1, 1)
	N[31].BackgroundTransparency = 1
	N[31].BorderSizePixel = 0
	N[31].ZIndex = 4
	N[31].Text = "Monstre"
	N[31].Font = Enum.Font.GothamBold
	N[31].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[31].TextSize = 14
	N[31].TextWrapped = true
	N[31].TextTruncate = Enum.TextTruncate.AtEnd
	N[31].TextXAlignment = Enum.TextXAlignment.Right
	N[31].TextYAlignment = Enum.TextYAlignment.Bottom
	N[31].Parent = N[25]
	N[32] = Instance.new("TextLabel")
	N[32].Name = "Sub"
	N[32].Size = UDim2.new(1, -58, 0, 15)
	N[32].Position = UDim2.new(1, -9, 0, 46)
	N[32].AnchorPoint = Vector2.new(1, 0)
	N[32].BackgroundTransparency = 1
	N[32].BorderSizePixel = 0
	N[32].ZIndex = 4
	N[32].Text = "Doré ×2"
	N[32].Font = Enum.Font.GothamBold
	N[32].TextColor3 = Color3.fromRGB(255, 216, 130)
	N[32].TextSize = 12
	N[32].TextWrapped = false
	N[32].TextTruncate = Enum.TextTruncate.AtEnd
	N[32].TextXAlignment = Enum.TextXAlignment.Right
	N[32].TextYAlignment = Enum.TextYAlignment.Center
	N[32].Parent = N[25]
	N[33] = Instance.new("TextLabel")
	N[33].Name = "Inc"
	N[33].Size = UDim2.new(1, -28, 0, 22)
	N[33].Position = UDim2.new(1, -9, 1, -8)
	N[33].AnchorPoint = Vector2.new(1, 1)
	N[33].BackgroundTransparency = 1
	N[33].BorderSizePixel = 0
	N[33].ZIndex = 4
	N[33].Text = "25K"
	N[33].Font = Enum.Font.LuckiestGuy
	N[33].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[33].TextSize = 17
	N[33].TextWrapped = false
	N[33].TextTruncate = Enum.TextTruncate.AtEnd
	N[33].TextXAlignment = Enum.TextXAlignment.Right
	N[33].TextYAlignment = Enum.TextYAlignment.Center
	N[33].Parent = N[25]
	N[34] = Instance.new("TextLabel")
	N[34].Name = "Etat"
	N[34].Size = UDim2.new(0, 70, 0, 20)
	N[34].Position = UDim2.new(0, 8, 1, -8)
	N[34].AnchorPoint = Vector2.new(0, 1)
	N[34].BackgroundColor3 = Color3.fromRGB(240, 190, 92)
	N[34].BorderSizePixel = 0
	N[34].Visible = false
	N[34].ZIndex = 4
	N[34].Text = "EN MAIN"
	N[34].Font = Enum.Font.LuckiestGuy
	N[34].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[34].TextSize = 11
	N[34].TextWrapped = false
	N[34].TextYAlignment = Enum.TextYAlignment.Center
	N[34].Parent = N[25]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[34] end
	N[35] = Instance.new("Frame")
	N[35].Name = "Lisere"
	N[35].Size = UDim2.new(1, 0, 1, 0)
	N[35].BackgroundTransparency = 1
	N[35].BorderSizePixel = 0
	N[35].ZIndex = 10
	N[35].Parent = N[25]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[35] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(128, 141, 160) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[35] end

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
ctrl.Name = "SacController"
ctrl.Source = [==[
--[[ SacController — l'inventaire (shell HyperUI SacGUI).

	Reprend la logique de l'ancien InventoryUX.InventoryClient. 4 onglets
	(Monstres / Œufs / Essences / Cristaux) et une grille de cartes clonées depuis
	Grid>CardTemplate. Le cadre `View` de la carte est le RÉCEPTACLE : on y parente
	un ViewportFrame (monstre, œuf) ou une ImageLabel (essence, cristal).

	LA CARTE EST LE MODÈLE. `View` occupe TOUT le cadre — plus de vignette rangée
	dans une case — et les quatre coins portent le texte par-dessus : le niveau
	SEUL (sans « Nv ») dans une pastille encre en haut à gauche, le nom et son
	qualificatif en haut à droite, le montant en bas à droite, « EN MAIN » en bas à
	gauche. Une carte de 152 px ne peut pas montrer un monstre ET l'entourer de
	libellés : ce qu'on reconnaît d'abord, c'est la bête.

	AUCUN EMOJI, ET AUCUNE ICÔNE DÉCORATIVE : ce qui a un modèle 3D (monstre, œuf)
	est montré en 3D, ce qui n'en a pas (essence, cristal) porte son icône, et le
	repli quand les modèles ne sont pas encore répliqués est une icône du pack de
	simulateur, pas un 🐾 — les vingt-neuf monstres n'étaient pas discernables au
	repli. Une mutation se nomme et se colore, elle ne se pictogramme pas.

	La barre du bas est l'INVENTAIRE complet (monstres + œufs, modèles 3D), pas
	l'équipe : elle défile si pleine et se pilote aux touches 1-9. Elle vit dans sa
	propre ScreenGui — SacGUI est désactivée quand la fenêtre est fermée, la barre
	doit rester là. Cliquer un œuf le prend EN MAIN (remote ChoisirOeuf → Tool
	éphémère côté serveur) pour le poser sur une dalle. L'équipe se compose sur le
	terrain (ce qu'on pose dans les chasses / sur les dalles).

	Ouvert par la colonne SideMenu (signal Toggle) ou la touche B.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local ContextActionService = game:GetService("ContextActionService")

local plr = Players.LocalPlayer
local pg = plr:WaitForChild("PlayerGui")

local Mutations = require(ReplicatedStorage:WaitForChild("Mutations"))
local ZonesConfig = require(ReplicatedStorage:WaitForChild("ZonesConfig"))
local Oeufs = require(ReplicatedStorage:WaitForChild("OeufsConfig"))
local VignetteOeuf = require(ReplicatedStorage:WaitForChild("VignetteOeuf"))
local Icones = require(ReplicatedStorage:WaitForChild("Icones"))
-- La hotbar doit tenir dans la largeur d'un telephone : MobileUI dit quand.
local MobileUI = require(ReplicatedStorage:WaitForChild("MobileUI"))
-- Un montant s'écrit ici comme dans le HUD et les boutiques : mêmes paliers.
local Catalog = require(ReplicatedStorage:WaitForChild("ShopCatalog"))
local invRemotes = ReplicatedStorage:WaitForChild("InventaireRemotes")
local evChoisirOeuf = invRemotes:WaitForChild("ChoisirOeuf")
-- Prendre une essence en main : le serveur fabrique un Tool éphémère à partir du
-- StringValue du sac, exactement comme pour un œuf. C'est ce qui permet d'aller
-- l'appliquer sur un œuf en éclosion (prompt G, LaboAlchimie).
local evChoisirEssence = invRemotes:WaitForChild("ChoisirEssence", 20)
-- délai borné : un inventaire qui ne s'ouvre plus parce qu'un remote secondaire
-- manque serait une régression bien pire que l'absence du bouton

-- Habiller ses travailleurs ne se fait PLUS depuis l'inventaire : le bouton posé
-- sur chaque carte mangeait l'aperçu et le clic. La tenue se choisit au kiosque
-- du hub (SkinTravailleurKiosque), qui appelle le même remote SkinTravailleur.

-- Le sac est BLEU (override hyperui/sac/theme-bleu.json, demande proprio 19/08 :
-- trop d'écrans verts) : MUET / CREUX / SELECTEUR_* recopient les tokens de cet
-- override — changer l'un sans l'autre désaccorde les états repeints en Lua.
-- INK et PAPIER restent l'encre et le blanc des capsules de la hotbar.
local INK = Color3.fromRGB(30, 41, 59)
local PAPIER = Color3.fromRGB(255, 255, 255)
local LABEL = Color3.fromRGB(255, 255, 252)   -- label
local MUET = Color3.fromRGB(166, 196, 230)    -- labelMuted (override bleu)
local OR = Color3.fromRGB(240, 190, 92)       -- gold
local OR_CLAIR = Color3.fromRGB(255, 216, 130) -- goldBright
local OR_FONCE = Color3.fromRGB(212, 150, 54) -- goldDeep
local SUR_OR = Color3.fromRGB(66, 38, 12)     -- goldInk
local CREUX = Color3.fromRGB(32, 64, 108)     -- well (override bleu) : onglet éteint
-- REGLE_SELECTEUR : l'onglet actif se peint dans la teinte de l'écran (cyan),
-- plus jamais en or — l'or reste aux CTA et aux états « à réclamer ».
local SELECTEUR_CLAIR = Color3.fromRGB(136, 222, 255) -- selectorBright (override bleu)
local SELECTEUR_FONCE = Color3.fromRGB(40, 140, 214)  -- selectorDeep (override bleu)
local VERT = Color3.fromRGB(52, 190, 130)     -- income (le vert de l'argent)
-- Le seul rouge des cartes : l'œuf dont la coquille a cédé (§3.3). Rien d'autre
-- n'est définitif dans ce sac, rien d'autre ne doit être écrit dans cette teinte.
local ROUGE_FENDU = Color3.fromRGB(236, 112, 102) -- danger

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
local MAXVIS = 9 -- au-delà, la barre du bas défile (touches 1-9)

-- rareté → nom du modèle voxel publié dans ReplicatedStorage.OeufVisuels (FarmGame).
-- Dérivé de OeufsConfig, jamais recopié. La palette RARETE ci-dessus, elle, reste
-- propre à cet écran : c'est un thème clair, volontairement différent du §3.2.
local OEUF_MODELE = {}
for _, r in ipairs(require(ReplicatedStorage:WaitForChild("OeufsConfig")).RARETES) do
	OEUF_MODELE[r.name] = r.modele
end

-- ===================== le sac à dos Roblox reste coupé =====================
-- Cet inventaire REMPLACE le sac à dos Roblox : celui-ci ne doit jamais réapparaître.
-- Un seul appel au démarrage ne tient pas sur le vrai client (le CoreGui finit de se
-- charger APRÈS nous, et n'importe quel script qui rallume CoreGuiType.All — la
-- cinématique de boss par exemple — le ramène par-dessus).
local function couperBackpack()
	pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false) end)
end
couperBackpack()
task.spawn(function()
	while true do
		task.wait(1)
		local ok, actif = pcall(function()
			return StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack)
		end)
		if ok and actif then couperBackpack() end
	end
end)
plr.CharacterAdded:Connect(couperBackpack)

-- ===================== sources de données =====================
local backpack = plr:WaitForChild("Backpack")
local sacOeufs = plr:WaitForChild("SacOeufs")
local sacEssences = plr:WaitForChild("SacEssences")

local function listeCreatures()
	local out = {}
	for _, conteneur in ipairs({ backpack, plr.Character }) do
		if conteneur then
			for _, c in ipairs(conteneur:GetChildren()) do
				if c:IsA("Tool") and c:GetAttribute("Creature") then table.insert(out, c) end
			end
		end
	end
	table.sort(out, function(a, b)
		return (a:GetAttribute("CaptureeLe") or 0) < (b:GetAttribute("CaptureeLe") or 0)
	end)
	return out
end

-- Élément → la zone de farm qui le drope. C'est la seule chose utile à lire sur une
-- carte de cristal (« où est-ce que j'en retrouve ? »).
local ZONE_PAR_ELEMENT = {}
for _, z in ipairs(ZonesConfig.ZONES) do
	ZONE_PAR_ELEMENT[z.element] = ZONE_PAR_ELEMENT[z.element] or z
end

-- Un cristal n'est pas un objet : ce sont 12 IntValue (4 éléments × 3 tiers) dans un
-- dossier répliqué par le module serveur Cristaux. Cherché à l'appel et jamais
-- attendu — ce dossier arrive avec la sauvegarde, bien après nous.
local function pilesCristaux()
	local d = plr:FindFirstChild("Cristaux")
	if not d then return {} end
	local out = {}
	for _, e in ipairs(ZonesConfig.ELEMENTS) do
		for tier = 1, ZonesConfig.TIERS do
			local v = d:FindFirstChild(ZonesConfig.cle(e.cle, tier))
			if v and v.Value > 0 then
				table.insert(out, { element = e, tier = tier, nombre = v.Value })
			end
		end
	end
	return out
end

local function pilesEssences()
	local parNom = {}
	for _, item in ipairs(sacEssences:GetChildren()) do
		if item.Name == "Essence" then parNom[item.Value] = (parNom[item.Value] or 0) + 1 end
	end
	local out = {}
	for _, m in ipairs(Mutations.liste()) do
		if parNom[m.nom] then table.insert(out, { mutation = m, nombre = parNom[m.nom] }) end
	end
	return out
end

local function itemEssence(nom)
	for _, it in ipairs(sacEssences:GetChildren()) do
		if it:IsA("StringValue") and it.Name == "Essence" and it.Value == nom then return it end
	end
	return nil
end

-- ===================== le shell =====================
local gui = script.Parent
local root = gui:WaitForChild("Root")
local window = root:WaitForChild("Window")
window.Active = true
local scrim = root:WaitForChild("Scrim")
local header = window:WaitForChild("Header")
local closeBtn = header:WaitForChild("Close")
local compteur = header:WaitForChild("Count")
local tabsBar = window:WaitForChild("Tabs")
local videLabel = window:WaitForChild("Empty")
local grid = window:WaitForChild("Grid")
local cardTmpl = grid:WaitForChild("CardTemplate")

local toggle = gui:FindFirstChild("Toggle") or Instance.new("BindableEvent")
toggle.Name = "Toggle" ; toggle.Parent = gui

-- ===================== vignettes 3D =====================
-- `echelle` déborde volontairement du réceptacle. Le cadrage inscrit la boîte
-- englobante ENTIÈRE, coins compris : vue de trois quarts, un modèle cubique ne
-- remplit alors que les deux tiers du cadre, et la carte n'était pas « le monstre »
-- mais « un monstre au milieu de blanc ». On agrandit le viewport de 25 % et la
-- carte, qui rogne ses descendants, coupe le vide des coins — pas la bête.
local function viewport(receptacle, echelle)
	local e = echelle or 1
	local vp = Instance.new("ViewportFrame")
	vp.Name = "Vue"
	vp.Size = UDim2.fromScale(e, e)
	vp.AnchorPoint = Vector2.new(0.5, 0.5)
	vp.Position = UDim2.fromScale(0.5, 0.5)
	vp.BackgroundTransparency = 1
	vp.BorderSizePixel = 0
	vp.Ambient = Color3.fromRGB(170, 170, 180)
	vp.LightColor = Color3.fromRGB(255, 250, 240)
	vp.LightDirection = Vector3.new(-1, -1, -0.6)
	vp.Parent = receptacle
	return vp
end

-- Le cadrage historique posait la caméra à un offset FIXE (0,85 / 0,4 / 1,05
-- stud par stud de modèle), et il avait deux défauts que l'œuf, symétrique et
-- rond, ne trahissait pas : le +Z le mettait DERRIÈRE la créature (les modèles
-- du bestiaire regardent −Z), et à cette distance le champ ne montrait que les
-- trois quarts du modèle, qui débordait du cadre. `suivre` projette les huit
-- coins de la boîte englobante, cadre par l'avant, et recadre à la première
-- mesure fiable de la carte.
--
-- `aspect` est le rapport du cadre AVANT sa première mise en page (AbsoluteSize
-- vaut alors 0) : une carte est plus HAUTE que large, un emplacement de la barre
-- plus large que haut. Passer 1 pour les deux cadrait de travers le temps d'un
-- redessin, sur le cadre qui remplit maintenant toute la carte.
--
-- Les deux endroits où l'on monte un modèle sont donc décrits une fois pour toutes,
-- proportions ET débordement ensemble : une carte n'a pas les mêmes que la barre.
local CARTE = { aspect = 152 / 182, echelle = 1.25 }
local SLOT_VUE = { aspect = 50 / 40, echelle = 1 }

local function monterOutil(receptacle, outil, cadre)
	local visuel = outil:FindFirstChild("Visuel")
	if not visuel then return false end
	cadre = cadre or SLOT_VUE
	local vp = viewport(receptacle, cadre.echelle)
	local clone = visuel:Clone() ; clone.Parent = vp
	VignetteOeuf.suivre(vp, clone, cadre.aspect)
	return true
end

local function monterOeuf(receptacle, rarete, cadre)
	local dossier = ReplicatedStorage:FindFirstChild("OeufVisuels")
	local template = dossier and dossier:FindFirstChild(OEUF_MODELE[rarete] or "OeufCommun")
	if not template then return false end
	cadre = cadre or SLOT_VUE
	local vp = viewport(receptacle, cadre.echelle)
	local clone = template:Clone() ; clone.Parent = vp
	VignetteOeuf.suivre(vp, clone, cadre.aspect)
	return true
end

local function monterImage(receptacle, image)
	if not image or image == "" then return false end
	local img = Instance.new("ImageLabel")
	img.Name = "Icone"
	img.Size = UDim2.fromScale(0.86, 0.86)
	img.AnchorPoint = Vector2.new(0.5, 0.5)
	img.Position = UDim2.fromScale(0.5, 0.5)
	img.BackgroundTransparency = 1
	img.BorderSizePixel = 0
	img.Image = image
	img.ScaleType = Enum.ScaleType.Fit
	img.Parent = receptacle
	return true
end

-- Texte sombre sur une capsule claire (Astral, Divin) : le blanc y disparaît.
local function encre(fond)
	local l = fond.R * 0.299 + fond.G * 0.587 + fond.B * 0.114
	return if l > 0.6 then INK else PAPIER
end

-- L'INVERSE, pour un texte posé sur le voile SOMBRE de la carte : les couleurs
-- de mutation sont faites pour une capsule, et l'ombre comme le violet profond
-- s'effacent sur du noir. On remonte leur luminance jusqu'au lisible sans
-- toucher à la teinte (même recette que l'échange) — c'est la teinte qui nomme
-- la mutation.
local LUM_MIN = 0.78
local function clairSur(couleur)
	local l = couleur.R * 0.299 + couleur.G * 0.587 + couleur.B * 0.114
	if l >= LUM_MIN then return couleur end
	local t = (LUM_MIN - l) / (1 - l)
	return couleur:Lerp(PAPIER, t)
end

-- Le montant doit tenir dans le coin d'une carte de 152 px : même échelle et même
-- écriture que le HUD (ShopCatalog.formater), resserrée — « 25K » et non « 25 k ».
local function argent(n)
	return (Catalog.formater(n):gsub(" ", ""):gsub("k$", "K"))
end

-- ===================== cartes =====================
local reconstruire
local oeufSelection = nil
local essenceSelection = nil
local actionSlot    -- la barre du bas est construite avant sa logique de clic
local planifierMaj

-- Tout part ÉTEINT : chaque fabrique n'allume que ce qu'elle a à dire, et une
-- carte d'œuf n'a pas à effacer le niveau d'un monstre.
local function nouvelleCarte(ordre, couleur)
	local c = cardTmpl:Clone()
	c.Name = "Card" .. ordre
	c.Visible = true
	c.LayoutOrder = ordre
	-- Deux traits à peindre : celui de la carte (sa moitié extérieure) et sa redite
	-- dans `Lisere`, posée AU-DESSUS du viewport — le modèle 3D déborde jusqu'aux
	-- bords et recouvrait la moitié intérieure du contour.
	local trait = c:FindFirstChildOfClass("UIStroke")
	if trait then trait.Color = couleur end
	local lisere = c:FindFirstChild("Lisere")
	local traitLisere = lisere and lisere:FindFirstChildOfClass("UIStroke")
	if traitLisere then traitLisere.Color = couleur end
	-- Le fond de la carte est blanc × dégradé vert (REGLE_DEGRADE) : on teinte LE
	-- BLANC vers la rareté, le dégradé fait le reste — c'est le fond qui dit la
	-- rareté, le libellé « Peu Commun » ne la redit plus. (Même recette que l'échange.)
	c.BackgroundColor3 = PAPIER:Lerp(couleur, 0.18)
	local view = c:WaitForChild("View")
	local w = {
		card = c, view = view, emoji = view:FindFirstChild("Emoji"),
		nom = c:WaitForChild("Nom"), lvl = c:WaitForChild("Lvl"),
		sub = c:WaitForChild("Sub"), inc = c:WaitForChild("Inc"),
		etat = c:WaitForChild("Etat"),
	}
	w.lvl.Visible = false
	w.sub.Visible = false
	w.etat.Visible = false
	w.inc.Text = ""
	return w
end

-- La pastille du coin haut-gauche : le NOMBRE seul (niveau, pile, tier). « Nv 4 »
-- sur une carte qui montre déjà la bête ne disait rien de plus que « 4 ».
local function setLvl(w, texte)
	w.lvl.Visible = texte ~= nil
	w.lvl.Text = texte or ""
end

-- La ligne sous le nom ne porte que la MUTATION (c'est ce qui vaut le plus cher),
-- écrite dans sa couleur, assombrie pour le papier. La rareté, elle, n'est plus
-- écrite nulle part : le fond et le liseré de la carte la disent déjà — un mot de
-- plus par carte, c'est vingt mots de plus par grille.
local function setSub(w, texte, couleur)
	w.sub.Visible = texte ~= nil and texte ~= ""
	w.sub.Text = texte or ""
	if couleur then w.sub.TextColor3 = clairSur(couleur) end
end

-- Le coin bas-droit : le montant en vert, tout le reste (gel, incubation, stock)
-- en blanc — le vert de l'argent ne doit pas mentir sur ce qu'on lit.
local function setInc(w, texte, argentReel)
	w.inc.Text = texte or ""
	w.inc.TextColor3 = argentReel and VERT or LABEL
end

-- La mutation, telle qu'elle s'écrit partout : son nom et son ×N.
--
-- Avec une `rarete` (un œuf, un monstre — des objets concrets) : le chiffre que
-- CET objet touche, l'Or valant ×2 sur Commun (§3.5). Sans (une essence, qui
-- n'est encore posée sur rien) : le nominal suivi de ses exceptions.
local function texteMut(mutation, rarete)
	if not mutation then return nil end
	if rarete then
		return mutation.nom .. " ×" .. Mutations.mult(mutation.nom, rarete)
	end
	return mutation.nom .. " ×" .. Mutations.texteMult(mutation.nom)
end

local function carteMonstre(outil, ordre)
	local rarete = outil:GetAttribute("Rarete")
	local couleur = RARETE[rarete] or outil:GetAttribute("Couleur") or MUET
	local enMain = outil.Parent == plr.Character
	local w = nouvelleCarte(ordre, enMain and OR or couleur)
	-- Le modèle 3D d'abord ; s'il manque encore, la silhouette du pack et non un
	-- emoji de patte — la carte doit dire QUEL monstre, or ils partageaient l'emoji.
	if monterOutil(w.view, outil, CARTE) then
		if w.emoji then w.emoji.Visible = false end
	elseif w.emoji then
		Icones.poser(w.emoji, Icones.MONSTRE)
	end
	w.nom.Text = outil:GetAttribute("Label") or outil.Name
	setLvl(w, tostring(outil:GetAttribute("Niveau") or 1))
	local mut = Mutations.pour(outil:GetAttribute("Mutation"))
	setSub(w, texteMut(mut, rarete), mut and mut.couleur or couleur)
	setInc(w, argent(outil:GetAttribute("ValeurBillet") or 0), true)
	w.etat.Visible = enMain

	w.card.MouseButton1Click:Connect(function()
		local char = plr.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health <= 0 or not outil.Parent then return end
		if outil.Parent == char then hum:UnequipTools() else hum:EquipTool(outil) end
		oeufSelection = nil -- prendre/ranger un monstre vide l'œuf en main (serveur idem)
		reconstruire()
	end)
	w.card.Parent = grid
end

local function carteOeuf(item, ordre)
	local couleur = RARETE[item.Value] or MUET
	local choisi = oeufSelection == item
	local w = nouvelleCarte(ordre, choisi and OR or couleur)
	if monterOeuf(w.view, item.Value, CARTE) then
		if w.emoji then w.emoji.Visible = false end
	elseif w.emoji then
		Icones.poser(w.emoji, Icones.OEUF)
	end
	-- Le nom porte déjà la rareté : la ligne du dessous ne redit pas « Rare », elle
	-- ne sert qu'à la mutation, qui est la seule chose qui distingue deux œufs.
	w.nom.Text = "Œuf " .. (item.Value or "")
	-- item.Value = la rareté de l'œuf : la carte annonce ce que ce monstre-là vaudra
	setSub(w, texteMut(Mutations.pour(item:GetAttribute("Mutation")), item.Value), couleur)
	local mult = item:GetAttribute("Multiplicateur") or 1
	-- Un œuf qui se remet d'une rupture (GDD §3.3) affiche son gel à la place du
	-- multiplicateur : la case est forcément libre, un œuf figé est toujours au ×1.
	local gel = Oeufs.gelRestant(item)
	-- Et si la coquille a cédé, la case le dit UNE FOIS LE GEL ÉCOULÉ. Le gel est
	-- la nouvelle du moment (il se compte en minutes), la fêlure est l'état
	-- permanent de l'œuf — et comme tout gel vient d'une rupture, l'un implique
	-- déjà l'autre : les afficher tous les deux serait se répéter.
	-- Un œuf fêlé est forcément au ×1 (la rupture remet le compteur à zéro), donc
	-- cette branche ne vole jamais la place d'un « Incub ×N ».
	-- POURQUOI ICI. Sans marque dans le sac, le joueur ne découvre la fêlure qu'au
	-- refus de l'incubateur, machine en face — la fiche de playtest du 07/08 le
	-- disait : le marquer dans le sac « éviterait le refus tout court ».
	local fendue = item:GetAttribute("CoquilleFendue") == true
	setInc(w, if gel > 0 then "Gelé " .. Oeufs.gelTexte(gel)
		elseif fendue then "Coquille fêlée"
		elseif mult > 1 then "Incub ×" .. mult
		else "", false)
	if fendue and gel <= 0 then w.inc.TextColor3 = ROUGE_FENDU end
	w.etat.Visible = choisi
	w.card.MouseButton1Click:Connect(function()
		if oeufSelection == item then oeufSelection = nil ; evChoisirOeuf:FireServer(nil)
		else oeufSelection = item ; evChoisirOeuf:FireServer(item) end
		reconstruire()
	end)
	w.card.Parent = grid
end

local function carteEssence(pile, ordre)
	local m = pile.mutation
	local choisi = essenceSelection == m.nom
	local w = nouvelleCarte(ordre, choisi and OR or m.couleur)
	if monterImage(w.view, Mutations.icone(m.nom)) then
		if w.emoji then w.emoji.Visible = false end
	elseif w.emoji then
		-- une essence n'a pas de modèle 3D : sans son icône de mutation, la fiole du
		-- pack tient le rôle, teintée à la couleur de la mutation
		Icones.poser(w.emoji, Icones.ESSENCE, { ImageColor3 = m.couleur })
	end
	w.nom.Text = "Essence"
	setLvl(w, "×" .. pile.nombre)
	setSub(w, texteMut(m), m.couleur)
	w.etat.Visible = choisi
	if evChoisirEssence then
		w.card.MouseButton1Click:Connect(function()
			if essenceSelection == m.nom then
				essenceSelection = nil
				evChoisirEssence:FireServer(nil)
			else
				local item = itemEssence(m.nom)
				if item then
					essenceSelection = m.nom
					evChoisirEssence:FireServer(item)
				end
			end
			reconstruire()
		end)
	end
	w.card.Parent = grid
end

-- Un cristal ne se prend pas en main : il n'a pas de modèle 3D, ne se ramasse pas au
-- sol et ne quitte le compteur qu'au labo d'alchimie. Sa carte est une fiche de
-- stock — même gabarit, mais sans clic.
local function carteCristal(pile, ordre)
	local e = pile.element
	local w = nouvelleCarte(ordre, e.couleur)
	if monterImage(w.view, ZonesConfig.icone(e.cle, pile.tier)) then
		if w.emoji then w.emoji.Visible = false end
	elseif w.emoji then
		Icones.poser(w.emoji, Icones.CRISTAL, { ImageColor3 = e.couleur })
	end
	-- Le tier est ce qui distingue deux cartes du même élément : il prend la
	-- pastille, là où les monstres mettent leur niveau. La zone reste écrite sous le
	-- nom : « où est-ce que j'en retrouve ? » est la seule question qu'on se pose
	-- devant un cristal.
	w.nom.Text = e.nom
	setLvl(w, "T" .. pile.tier)
	local zone = ZONE_PAR_ELEMENT[e.cle]
	setSub(w, zone and zone.nom or nil, e.couleur)
	setInc(w, "×" .. ZonesConfig.formater(pile.nombre), false)
	w.card.Parent = grid
end

-- ===================== onglets =====================
local ONGLETS = {
	{ btn = "TabMonstres", cle = "monstres" },
	{ btn = "TabOeufs", cle = "oeufs" },
	{ btn = "TabEssences", cle = "essences" },
	{ btn = "TabCristaux", cle = "cristaux" },
}
local ongletActif = "monstres"
local tabByCle = {}
for _, o in ipairs(ONGLETS) do
	local b = tabsBar:FindFirstChild(o.btn)
	if b then
		tabByCle[o.cle] = b
		b.MouseButton1Click:Connect(function() ongletActif = o.cle ; reconstruire() end)
	end
end

-- Chaque onglet garde son fond BLANC (REGLE_DEGRADE : Roblox multiplie le
-- UIGradient par le fond) : c'est le dégradé qu'on repeint — la teinte de
-- l'écran (REGLE_SELECTEUR) si actif, le creux (well) sinon — jamais la
-- transparence.
local function peindreOnglet(b, actif)
	b.TextColor3 = actif and PAPIER or MUET
	local g = b:FindFirstChildOfClass("UIGradient")
	if g then
		g.Color = if actif then ColorSequence.new(SELECTEUR_CLAIR, SELECTEUR_FONCE) else ColorSequence.new(CREUX, CREUX)
	end
end

local function comptes()
	local oeufs = 0
	for _, it in ipairs(sacOeufs:GetChildren()) do if it.Name == "Oeuf" then oeufs += 1 end end
	-- Cristaux : le badge compte les TYPES en stock (12 au plus), pas les unités —
	-- une pastille à quatre chiffres ne rentre pas dans la capsule.
	return {
		monstres = #listeCreatures(), oeufs = oeufs,
		essences = #sacEssences:GetChildren(), cristaux = #pilesCristaux(),
	}
end

local function majTabs(cnt)
	for _, o in ipairs(ONGLETS) do
		local b = tabByCle[o.cle]
		if b then
			local badge = b:FindFirstChild("Badge")
			if badge then
				badge.Visible = cnt[o.cle] > 0
				local t = badge:FindFirstChild("Text")
				if t then t.Text = tostring(cnt[o.cle]) end
			end
			peindreOnglet(b, o.cle == ongletActif)
		end
	end
end

reconstruire = function()
	for _, c in ipairs(grid:GetChildren()) do
		if c ~= cardTmpl and c:IsA("GuiObject") then c:Destroy() end
	end
	if oeufSelection and oeufSelection.Parent ~= sacOeufs then oeufSelection = nil end
	-- la dernière essence de la pile a pu partir (appliquée ou échangée)
	if essenceSelection and not itemEssence(essenceSelection) then essenceSelection = nil end
	local cnt = comptes()
	local vide
	-- une carte qui plante ne doit pas emporter tout l'onglet avec elle : on perd la
	-- vignette fautive, pas les vingt autres ni la mise à jour des tabs
	local function poser(fabrique, item, i)
		local ok, err = pcall(fabrique, item, i)
		if not ok then warn("[Sac] carte ignorée : " .. tostring(err)) end
	end
	if ongletActif == "monstres" then
		local cr = listeCreatures()
		for i, o in ipairs(cr) do poser(carteMonstre, o, i) end
		if #cr == 0 then vide = "Aucun monstre dans ton équipe.\nPrends-en un sur une dalle de ta base." end
	elseif ongletActif == "oeufs" then
		local items = {}
		for _, it in ipairs(sacOeufs:GetChildren()) do if it.Name == "Oeuf" then table.insert(items, it) end end
		for i, it in ipairs(items) do poser(carteOeuf, it, i) end
		if #items == 0 then vide = "Aucun œuf dans le sac.\nAchète ceux qui descendent la rivière !" end
	elseif ongletActif == "essences" then
		local piles = pilesEssences()
		for i, p in ipairs(piles) do poser(carteEssence, p, i) end
		if #piles == 0 then vide = "Aucune essence de mutation.\nFabrique-en au labo d'alchimie du hub." end
	else
		local piles = pilesCristaux()
		for i, p in ipairs(piles) do poser(carteCristal, p, i) end
		if #piles == 0 then vide = "Aucun cristal.\nEnvoie ton équipe en expédition depuis un portail de farm." end
	end
	videLabel.Text = vide or ""
	videLabel.Visible = vide ~= nil
	compteur.Text = tostring(cnt[ongletActif]) .. " objet(s)"
	majTabs(cnt)
end

-- ===================== la barre du bas =====================
-- Sa propre ScreenGui : SacGUI est désactivée fenêtre fermée, la barre doit rester.
local SLOT, GAP = 58, 8
-- Largeur d'une flèche de défilement. Sur tactile, MobileHud la porte au minimum
-- de cible (44 px) : le budget de largeur ci-dessous doit compter la même chose,
-- sinon la barre sort 36 px plus large que ce qu'on a calculé pour elle.
local FLECHE = 26

local barreGui = pg:FindFirstChild("SacHotbar")
if not barreGui then
	barreGui = Instance.new("ScreenGui")
	barreGui.Name = "SacHotbar"
	barreGui.ResetOnSpawn = false
	barreGui.DisplayOrder = 20
	barreGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	barreGui.Parent = pg
end
barreGui:ClearAllChildren()

local hotbar = Instance.new("Frame")
hotbar.Name = "Hotbar"
hotbar.AnchorPoint = Vector2.new(0.5, 1)
hotbar.Position = UDim2.new(0.5, 0, 1, -14)
hotbar.Size = UDim2.fromOffset(0, SLOT)
hotbar.AutomaticSize = Enum.AutomaticSize.X
hotbar.BackgroundTransparency = 1
hotbar.Parent = barreGui
do
	local l = Instance.new("UIListLayout")
	l.FillDirection = Enum.FillDirection.Horizontal
	l.VerticalAlignment = Enum.VerticalAlignment.Center
	l.Padding = UDim.new(0, 6)
	l.SortOrder = Enum.SortOrder.LayoutOrder
	l.Parent = hotbar
end

-- Les flèches du pack, et non ◀ ▶ : ces deux glyphes n'existent pas dans Gotham,
-- ils passaient par la police de secours et n'avaient donc ni le même poids ni la
-- même taille optique que le reste de la barre.
local function fleche(asset, ordre)
	local f = Instance.new("TextButton")
	f.Name = "Fleche" .. ordre
	f.LayoutOrder = ordre
	f.Size = UDim2.fromOffset(FLECHE, SLOT)
	f.BackgroundColor3 = INK
	f.BackgroundTransparency = 0.2
	f.BorderSizePixel = 0
	f.Text = ""
	f.Visible = false
	f.Parent = hotbar
	local c = Instance.new("UICorner") ; c.CornerRadius = UDim.new(0, 12) ; c.Parent = f
	Icones.poser(f, asset, { Size = UDim2.fromScale(0.72, 0.4), ImageColor3 = PAPIER })
	return f
end
local flecheG = fleche(Icones.GAUCHE, 1)

local piste = Instance.new("ScrollingFrame")
piste.Name = "Piste"
piste.LayoutOrder = 2
piste.Size = UDim2.fromOffset(SLOT, SLOT)
piste.BackgroundTransparency = 1
piste.BorderSizePixel = 0
piste.ScrollingDirection = Enum.ScrollingDirection.X
piste.ScrollBarThickness = 0
piste.AutomaticCanvasSize = Enum.AutomaticSize.X
piste.CanvasSize = UDim2.new()
piste.ClipsDescendants = true
piste.Parent = hotbar
do
	local l = Instance.new("UIListLayout")
	l.FillDirection = Enum.FillDirection.Horizontal
	l.Padding = UDim.new(0, GAP)
	l.SortOrder = Enum.SortOrder.LayoutOrder
	l.Parent = piste
end

local flecheD = fleche(Icones.DROITE, 3)
flecheG.MouseButton1Click:Connect(function()
	piste.CanvasPosition = Vector2.new(math.max(0, piste.CanvasPosition.X - (SLOT + GAP) * 3), 0)
end)
flecheD.MouseButton1Click:Connect(function()
	piste.CanvasPosition = Vector2.new(piste.CanvasPosition.X + (SLOT + GAP) * 3, 0)
end)

local slots = {}

local function majHotbar()
	for _, s in ipairs(slots) do s.bouton:Destroy() end
	table.clear(slots)

	-- inventaire = monstres (Tools d'équipe) puis œufs (SacOeufs)
	local items = {}
	for _, outil in ipairs(listeCreatures()) do table.insert(items, { kind = "creature", outil = outil }) end
	for _, it in ipairs(sacOeufs:GetChildren()) do
		if it.Name == "Oeuf" then table.insert(items, { kind = "oeuf", item = it }) end
	end

	for i, entry in ipairs(items) do
		local enMain, couleur, repli, nomTxt, mut
		if entry.kind == "creature" then
			enMain = entry.outil.Parent == plr.Character
			couleur = RARETE[entry.outil:GetAttribute("Rarete")] or MUET
			repli = Icones.MONSTRE
			nomTxt = entry.outil:GetAttribute("Label") or entry.outil.Name
			mut = Mutations.pour(entry.outil:GetAttribute("Mutation"))
		else
			enMain = oeufSelection == entry.item
			couleur = RARETE[entry.item.Value] or MUET
			repli = Icones.OEUF
			nomTxt = entry.item.Value
			mut = Mutations.pour(entry.item:GetAttribute("Mutation"))
		end

		local s = Instance.new("TextButton")
		s.Name = "Slot" .. i
		s.LayoutOrder = i
		s.Size = UDim2.fromOffset(SLOT, SLOT)
		s.BackgroundColor3 = enMain and PAPIER or INK
		s.BackgroundTransparency = enMain and 0.1 or 0.2
		s.BorderSizePixel = 0
		s.Text = ""
		s.Parent = piste
		do
			local c = Instance.new("UICorner") ; c.CornerRadius = UDim.new(0, 12) ; c.Parent = s
			-- La barre ne dit plus seulement QUOI, mais AVEC QUELLE MUTATION : son liseré
			-- prend la couleur du muté, et une pastille porte son icône.
			local st = Instance.new("UIStroke")
			st.Color = enMain and OR or (mut and mut.couleur or couleur)
			st.Thickness = 2
			st.Parent = s
		end

		local recept = Instance.new("Frame")
		recept.Name = "View"
		recept.Size = UDim2.new(1, -8, 0, 40)
		recept.Position = UDim2.fromOffset(4, 3)
		recept.BackgroundTransparency = 1
		recept.Parent = s
		local ok = if entry.kind == "creature" then monterOutil(recept, entry.outil, SLOT_VUE)
			else monterOeuf(recept, entry.item.Value, SLOT_VUE)

		if not ok then
			Icones.image(s, repli, {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.44, 0),
				Size = UDim2.fromOffset(34, 30),
			})
		end

		if i <= MAXVIS then
			local num = Instance.new("TextLabel")
			num.BackgroundTransparency = 1
			num.Size = UDim2.fromOffset(14, 12)
			num.Position = UDim2.fromOffset(5, 4)
			num.Font = Enum.Font.GothamBold
			num.TextSize = 11
			num.TextColor3 = enMain and INK or MUET
			num.Text = tostring(i)
			num.ZIndex = 3
			num.Parent = s
		end

		local nom = Instance.new("TextLabel")
		nom.BackgroundTransparency = 1
		nom.AnchorPoint = Vector2.new(0.5, 1)
		nom.Position = UDim2.new(0.5, 0, 1, -3)
		nom.Size = UDim2.new(1, -6, 0, 11)
		nom.Font = Enum.Font.GothamBold
		nom.TextSize = 9
		nom.TextColor3 = enMain and INK or MUET
		nom.TextTruncate = Enum.TextTruncate.AtEnd
		nom.Text = nomTxt
		nom.ZIndex = 3
		nom.Parent = s

		if mut then
			local pastille = Instance.new("Frame")
			pastille.Name = "Mut"
			pastille.AnchorPoint = Vector2.new(1, 0)
			pastille.Position = UDim2.new(1, -3, 0, 3)
			pastille.Size = UDim2.fromOffset(18, 18)
			pastille.BackgroundColor3 = mut.couleur
			pastille.BorderSizePixel = 0
			pastille.ZIndex = 4
			pastille.Parent = s
			local c = Instance.new("UICorner") ; c.CornerRadius = UDim.new(1, 0) ; c.Parent = pastille
			-- L'icône de la mutation si elle en a une (assets/essence), sinon la fiole
			-- du pack encrée sur la pastille : dans les deux cas une image, jamais un
			-- emoji à 11 px, où aucun ne se distinguait d'un autre.
			Icones.poser(pastille, Mutations.icone(mut.nom) or Icones.ESSENCE, {
				Size = UDim2.fromScale(0.82, 0.82),
				ImageColor3 = if Mutations.icone(mut.nom) then Color3.new(1, 1, 1) else encre(mut.couleur),
				ZIndex = 5,
			})
		end

		s.MouseButton1Click:Connect(function() actionSlot(entry) end)
		-- `outil` sert au défilement manette : c'est lui qui dit quel emplacement est
		-- en main, donc d'où repartir (cf. le signal `Defiler`, plus bas).
		slots[i] = { bouton = s, action = function() actionSlot(entry) end, outil = entry.outil }
	end

	local n = #items
	local contenu = math.max(0, n * (SLOT + GAP) - GAP)
	local visMax = MAXVIS * (SLOT + GAP) - GAP
	--[[ Sur un écran tactile, 9 cases (586 px) ne tiennent pas : la barre, centrée
		et plus large que la place disponible, gardait ses flèches HORS champ, et la
		piste — dimensionnée à son contenu — n'avait rien à faire défiler. On
		plafonne au nombre de cases ENTIÈRES qui tiennent entre les deux flèches et
		les marges : flèches visibles, et le surplus défile au doigt comme aux
		flèches.

		La place, ce n'est PAS la largeur de l'écran. Le joystick et le bouton de
		saut sont dessinés par le CoreGui par-dessus le jeu : une barre qui prend
		tout l'écran finit sous le saut, ce qu'elle faisait encore au playtest du
		07/08/2026. `largeurBasCentree` borne la demi-largeur sur la zone réservée
		la plus avancée vers le centre.

		Seule exception : sur TÉLÉPHONE EN PORTRAIT, MobileHud remonte la barre
		au-dessus des commandes (y = -220), elle a alors tout l'écran pour elle. Les
		deux règles vont ensemble — déplacer la barre là-bas, c'est changer sa
		largeur ici. ]]
	if MobileUI.tactile() then
		local remontee = MobileUI.estTelephone() and MobileUI.orientation() == "portrait"
		local largFleche = math.max(FLECHE, MobileUI.CIBLE_MIN)
		local place = (if remontee then MobileUI.taille().X - 16 else MobileUI.largeurBasCentree(8))
			- 2 * (largFleche + 6)
		local cases = math.max(1, math.floor((place + GAP) / (SLOT + GAP)))
		visMax = math.min(visMax, cases * (SLOT + GAP) - GAP)
	end
	local vis = math.min(contenu, visMax)
	piste.Size = UDim2.fromOffset(math.max(SLOT, vis), SLOT)
	local overflow = contenu > vis + 1
	flecheG.Visible = overflow
	flecheD.Visible = overflow
end

local function basculerOutil(outil)
	local char = plr.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 or not outil or not outil.Parent then return end
	if outil.Parent == char then hum:UnequipTools() else hum:EquipTool(outil) end
	oeufSelection = nil -- prendre/ranger un monstre vide l'œuf en main
	planifierMaj()
end

-- action d'un emplacement : monstre → équipe/déséquipe ; œuf → prise/repose en main
-- (le serveur monte le Tool éphémère via ChoisirOeuf)
actionSlot = function(entry)
	if not entry then return end
	if entry.kind == "creature" then
		basculerOutil(entry.outil)
	else
		if oeufSelection == entry.item then oeufSelection = nil ; evChoisirOeuf:FireServer(nil)
		else oeufSelection = entry.item ; evChoisirOeuf:FireServer(entry.item) end
		planifierMaj()
	end
end

-- ===================== ouverture / fermeture =====================
local function ouvrir()
	if gui.Enabled then return end
	gui.Enabled = true
	reconstruire()
end
local function fermer() gui.Enabled = false end
local function basculer() if gui.Enabled then fermer() else ouvrir() end end

closeBtn.MouseButton1Click:Connect(fermer)
-- Le scrim reçoit aussi les clics qui TRAVERSENT la fenêtre (Active n'arrête pas
-- les événements de bouton) : ne fermer que si le clic est réellement hors d'elle.
scrim.MouseButton1Click:Connect(function()
	local m = game:GetService("UserInputService"):GetMouseLocation() - game:GetService("GuiService"):GetGuiInset()
	local a, s = window.AbsolutePosition, window.AbsoluteSize
	if m.X < a.X or m.X > a.X + s.X or m.Y < a.Y or m.Y > a.Y + s.Y then fermer() end
end)
toggle.Event:Connect(basculer)

--[[ DÉFILEMENT DE LA HOTBAR À LA MANETTE (croix gauche / droite).

	La croix ne déplace pas une sélection à l'écran : elle change ce que le
	personnage a EN MAIN, exactement comme les chiffres 1..9 au clavier. On part
	donc de l'emplacement dont l'outil est équipé et on active le voisin —
	`Humanoid:EquipTool` range tout seul le précédent.

	Rien en main (ou un œuf, qui n'est pas un Tool du personnage) : on entre par
	le premier emplacement vers la droite, par le dernier vers la gauche.

	GamepadUI ne connaît que le SENS : c'est ici qu'on sait ce qui est équipé. ]]
local defiler = gui:FindFirstChild("Defiler")
if not defiler then
	defiler = Instance.new("BindableEvent")
	defiler.Name = "Defiler" ; defiler.Parent = gui
end
--[[ Le curseur SURVIT d'un appui a l'autre. Un œuf « en main » n'est pas un Tool
	du personnage (le serveur monte un Tool ephemere de son cote) : on ne peut
	donc pas toujours deduire l'emplacement courant en regardant le perso. Sans
	cette memoire, la croix repartait de l'emplacement 1 a chaque appui et se
	contentait de l'allumer puis de l'eteindre — mesure : œuf, rien, œuf, rien. ]]
local curseur = 0
defiler.Event:Connect(function(pas)
	if #slots == 0 then return end
	pas = if tonumber(pas) and tonumber(pas) < 0 then -1 else 1
	-- Un outil REELLEMENT equipe fait foi : le joueur a pu le prendre au clavier
	-- ou a la souris depuis le dernier defilement.
	local char = plr.Character
	local courant = curseur
	for i, s in ipairs(slots) do
		if char and s.outil and s.outil.Parent == char then courant = i break end
	end
	local cible = if courant >= 1 and courant <= #slots
		then ((courant - 1 + pas) % #slots) + 1
		else (if pas > 0 then 1 else #slots)
	curseur = cible
	slots[cible].action()
end)

--[[ Croix bas = rendre les mains vides.

	Deux choses peuvent s'y trouver, et il faut couper les DEUX : une créature
	(un vrai Tool du personnage, qu'on déséquipe) et un œuf (un Tool éphémère
	monté par le serveur — le déséquiper ici ne suffit pas, il faut annuler la
	sélection côté serveur, sinon il le remonte).

	Le curseur repart de zéro : après avoir vidé ses mains, le prochain défilement
	doit reprendre au premier emplacement, pas là où on s'était arrêté. ]]
local vider = gui:FindFirstChild("Vider")
if not vider then
	vider = Instance.new("BindableEvent")
	vider.Name = "Vider" ; vider.Parent = gui
end
vider.Event:Connect(function()
	local char = plr.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then hum:UnequipTools() end
	if oeufSelection ~= nil then
		oeufSelection = nil
		evChoisirOeuf:FireServer(nil)
	end
	curseur = 0
	planifierMaj()
end)

-- ===================== touches & rafraîchissement =====================
local TOUCHES = { Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three, Enum.KeyCode.Four,
	Enum.KeyCode.Five, Enum.KeyCode.Six, Enum.KeyCode.Seven, Enum.KeyCode.Eight, Enum.KeyCode.Nine }
for i, touche in ipairs(TOUCHES) do
	ContextActionService:BindAction("SacSlot" .. i, function(_, etat)
		if etat == Enum.UserInputState.Begin then
			local s = slots[i]
			if s then s.action() end
		end
		return Enum.ContextActionResult.Pass
	end, false, touche)
end
ContextActionService:BindAction("SacOuvrir", function(_, etat)
	if etat == Enum.UserInputState.Begin then basculer() end
	return Enum.ContextActionResult.Pass
end, false, Enum.KeyCode.B)

local majPrevue = false
planifierMaj = function()
	if majPrevue then return end
	majPrevue = true
	task.defer(function()
		majPrevue = false
		majHotbar()
		if gui.Enabled then reconstruire() else majTabs(comptes()) end
	end)
end

sacOeufs.ChildAdded:Connect(planifierMaj) ; sacOeufs.ChildRemoved:Connect(planifierMaj)
sacEssences.ChildAdded:Connect(planifierMaj) ; sacEssences.ChildRemoved:Connect(planifierMaj)

-- Les 12 compteurs de cristaux : dossier posé par le serveur après nous, et valeurs
-- qui bougent à chaque retour d'expédition et à chaque craft du labo.
task.spawn(function()
	local d = plr:WaitForChild("Cristaux", 60)
	if not d then return end
	local function suivre(v)
		if v:IsA("IntValue") then v.Changed:Connect(planifierMaj) end
	end
	for _, v in ipairs(d:GetChildren()) do suivre(v) end
	d.ChildAdded:Connect(suivre)
	planifierMaj()
end)

local function brancher(conteneur)
	if not conteneur then return end
	conteneur.ChildAdded:Connect(planifierMaj) ; conteneur.ChildRemoved:Connect(planifierMaj)
end
brancher(backpack)
if plr.Character then brancher(plr.Character) end
plr.CharacterAdded:Connect(function(char)
	backpack = plr:WaitForChild("Backpack") ; brancher(backpack) ; brancher(char) ; planifierMaj()
end)

majHotbar()
majTabs(comptes())

-- La largeur de la hotbar depend de l'appareil : on la refait quand il change
-- (rotation — et banc d'essai MobileUI.forcer, qui passe par des attributs).
MobileUI.surChangement(function() planifierMaj() end)
local socleMobile = ReplicatedStorage:WaitForChild("MobileUI")
for _, attr in ipairs({ "ForceClasse", "ForceOrientation", "ForceTaille" }) do
	socleMobile:GetAttributeChangedSignal(attr):Connect(planifierMaj)
end
]==]
ctrl.Parent = gui

gui.Parent = CONFIG.PARENT
print(("[HyperUI] %s construit : %d instances GUI"):format(GUI_NAME, 35))
