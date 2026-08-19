--------------------------------------------------------------------
-- RenaissanceGUI — genere par HyperUI depuis ui.json
-- NE PAS EDITER A LA MAIN : modifier ui.json puis relancer build.mjs.
-- A executer dans la barre de commande de Roblox Studio, ou via run_code (MCP).
-- Reexecutable sans risque : remplace la ScreenGui existante du meme nom.
--------------------------------------------------------------------

local CONFIG = {
	PARENT = game:GetService("StarterGui"),  -- StarterGui (defaut) ; ou un PlayerGui pour tester en Play
	REPLACE_EXISTING = true,
}

local GUI_NAME = "RenaissanceGUI"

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
	N[3].Position = UDim2.new(0.5, 0, 0.53, 0)
	N[3].AnchorPoint = Vector2.new(0.5, 0.5)
	N[3].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[3].BorderSizePixel = 0
	N[3].Active = true
	N[3].ZIndex = 2
	N[3].Parent = N[1]
	N[3]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-44,0,448],\"position\":[0.5,0,0.5,0]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 28) m.Parent = N[3] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 3 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[3] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 158, 196)), ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 72, 122))}) m.Rotation = 45 m.Parent = N[3] end
	do local m = Instance.new("UISizeConstraint") m.MinSize = Vector2.new(420, 360) m.MaxSize = Vector2.new(880, 600) m.Parent = N[3] end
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
	N[5].Text = "RENAISSANCE"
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
	N[8].Name = "Tabs"
	N[8].Size = UDim2.new(0, 300, 0, 40)
	N[8].Position = UDim2.new(0, 24, 0, 46)
	N[8].BackgroundTransparency = 1
	N[8].BorderSizePixel = 0
	N[8].Parent = N[3]
	N[8]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-48,0,40]}}")
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Left m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[8] end
	N[9] = Instance.new("TextButton")
	N[9].Name = "TabRituel"
	N[9].Size = UDim2.new(0.48, 0, 1, 0)
	N[9].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[9].BorderSizePixel = 0
	N[9].LayoutOrder = 1
	N[9].Text = "RITUEL"
	N[9].Font = Enum.Font.LuckiestGuy
	N[9].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[9].TextSize = 16
	N[9].Parent = N[8]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[9] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[9] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[9] end
	N[10] = Instance.new("TextButton")
	N[10].Name = "TabAutel"
	N[10].Size = UDim2.new(0.48, 0, 1, 0)
	N[10].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[10].BorderSizePixel = 0
	N[10].LayoutOrder = 2
	N[10].Text = "AUTEL"
	N[10].Font = Enum.Font.LuckiestGuy
	N[10].TextColor3 = Color3.fromRGB(234, 178, 206)
	N[10].TextSize = 16
	N[10].Parent = N[8]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[10] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[10] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(116, 44, 82)), ColorSequenceKeypoint.new(1, Color3.fromRGB(116, 44, 82))}) m.Rotation = 90 m.Parent = N[10] end
	N[11] = Instance.new("Frame")
	N[11].Name = "JetonsBadge"
	N[11].Size = UDim2.new(0, 56, 0, 22)
	N[11].Position = UDim2.new(1, 10, 0, -10)
	N[11].AnchorPoint = Vector2.new(1, 0)
	N[11].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[11].BorderSizePixel = 0
	N[11].ZIndex = 5
	N[11].Parent = N[10]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[11] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[11] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[11] end
	N[12] = Instance.new("ImageLabel")
	N[12].Name = "Etoile"
	N[12].Size = UDim2.new(0, 15, 0, 15)
	N[12].Position = UDim2.new(0, 6, 0.5, 0)
	N[12].AnchorPoint = Vector2.new(0, 0.5)
	N[12].BackgroundTransparency = 1
	N[12].BorderSizePixel = 0
	N[12].Image = "rbxassetid://17368097932"
	N[12].ScaleType = Enum.ScaleType.Fit
	N[12].Parent = N[11]
	N[13] = Instance.new("TextLabel")
	N[13].Name = "Nb"
	N[13].Size = UDim2.new(1, -25, 1, 0)
	N[13].Position = UDim2.new(0, 23, 0, 0)
	N[13].BackgroundTransparency = 1
	N[13].BorderSizePixel = 0
	N[13].Text = "0"
	N[13].Font = Enum.Font.GothamBold
	N[13].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[13].TextSize = 13
	N[13].TextWrapped = false
	N[13].TextXAlignment = Enum.TextXAlignment.Center
	N[13].TextYAlignment = Enum.TextYAlignment.Center
	N[13].Parent = N[11]
	N[14] = Instance.new("Frame")
	N[14].Name = "PageRituel"
	N[14].Size = UDim2.new(1, -48, 1, -62)
	N[14].Position = UDim2.new(0.5, 0, 0, 46)
	N[14].AnchorPoint = Vector2.new(0.5, 0)
	N[14].BackgroundTransparency = 1
	N[14].BorderSizePixel = 0
	N[14].Parent = N[3]
	N[15] = Instance.new("Frame")
	N[15].Name = "StatusPill"
	N[15].Size = UDim2.new(1, -316, 0, 40)
	N[15].Position = UDim2.new(1, 0, 0, 0)
	N[15].AnchorPoint = Vector2.new(1, 0)
	N[15].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[15].BorderSizePixel = 0
	N[15].Parent = N[14]
	N[15]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0,36],\"position\":[1,0,0,48]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[15] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[15] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[15] end
	N[16] = Instance.new("TextLabel")
	N[16].Name = "Text"
	N[16].Size = UDim2.new(1, -20, 1, 0)
	N[16].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[16].AnchorPoint = Vector2.new(0.5, 0.5)
	N[16].BackgroundTransparency = 1
	N[16].BorderSizePixel = 0
	N[16].Text = "PRÊT À RENAÎTRE !"
	N[16].Font = Enum.Font.LuckiestGuy
	N[16].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[16].TextSize = 16
	N[16].TextWrapped = false
	N[16].TextTruncate = Enum.TextTruncate.AtEnd
	N[16].TextYAlignment = Enum.TextYAlignment.Center
	N[16].Parent = N[15]
	N[17] = Instance.new("ScrollingFrame")
	N[17].Name = "Body"
	N[17].Size = UDim2.new(1, 0, 1, -118)
	N[17].Position = UDim2.new(0, 0, 0, 50)
	N[17].BackgroundTransparency = 1
	N[17].BorderSizePixel = 0
	N[17].CanvasSize = UDim2.new(0, 0, 0, 0)
	N[17].ScrollBarThickness = 0
	N[17].AutomaticCanvasSize = Enum.AutomaticSize.Y
	N[17].Parent = N[14]
	N[17]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,1,-162],\"position\":[0,0,0,94],\"layout\":{\"padding\":8}},\"tablet\":{\"size\":[1,0,1,-114],\"position\":[0,0,0,48],\"layout\":{\"padding\":8}}}")
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Vertical m.Padding = UDim.new(0, 14) m.HorizontalAlignment = Enum.HorizontalAlignment.Center m.VerticalAlignment = Enum.VerticalAlignment.Top m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[17] end
	N[18] = Instance.new("Frame")
	N[18].Name = "Compare"
	N[18].Size = UDim2.new(1, -6, 0, 210)
	N[18].BackgroundTransparency = 1
	N[18].BorderSizePixel = 0
	N[18].LayoutOrder = 1
	N[18].Parent = N[17]
	N[18]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-6,0,0],\"visible\":false},\"tablet\":{\"size\":[1,-6,0,0],\"visible\":false}}")
	N[19] = Instance.new("Frame")
	N[19].Name = "CardBefore"
	N[19].Size = UDim2.new(0.47, 0, 1, 0)
	N[19].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[19].BorderSizePixel = 0
	N[19].Parent = N[18]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[19] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[19] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 158, 196)), ColorSequenceKeypoint.new(1, Color3.fromRGB(230, 120, 168))}) m.Rotation = 45 m.Parent = N[19] end
	N[20] = Instance.new("TextLabel")
	N[20].Name = "Cap"
	N[20].Size = UDim2.new(1, -24, 0, 24)
	N[20].Position = UDim2.new(0.5, 0, 0, 16)
	N[20].AnchorPoint = Vector2.new(0.5, 0)
	N[20].BackgroundTransparency = 1
	N[20].BorderSizePixel = 0
	N[20].Text = "RENAISSANCE 0"
	N[20].Font = Enum.Font.LuckiestGuy
	N[20].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[20].TextSize = 17
	N[20].TextWrapped = false
	N[20].TextTruncate = Enum.TextTruncate.AtEnd
	N[20].TextXAlignment = Enum.TextXAlignment.Center
	N[20].TextYAlignment = Enum.TextYAlignment.Center
	N[20].Parent = N[19]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[20] end
	N[21] = Instance.new("TextLabel")
	N[21].Name = "Val"
	N[21].Size = UDim2.new(1, -24, 0, 76)
	N[21].Position = UDim2.new(0.5, 0, 0, 40)
	N[21].AnchorPoint = Vector2.new(0.5, 0)
	N[21].BackgroundTransparency = 1
	N[21].BorderSizePixel = 0
	N[21].Text = "×1"
	N[21].Font = Enum.Font.LuckiestGuy
	N[21].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[21].TextSize = 54
	N[21].TextWrapped = false
	N[21].TextXAlignment = Enum.TextXAlignment.Center
	N[21].TextYAlignment = Enum.TextYAlignment.Center
	N[21].Parent = N[19]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 3 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[21] end
	N[22] = Instance.new("Frame")
	N[22].Name = "Chips"
	N[22].Size = UDim2.new(1, -20, 0, 42)
	N[22].Position = UDim2.new(0.5, 0, 1, -14)
	N[22].AnchorPoint = Vector2.new(0.5, 1)
	N[22].BackgroundTransparency = 1
	N[22].BorderSizePixel = 0
	N[22].Parent = N[19]
	N[22]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-16,0,60],\"layout\":{\"dir\":\"Vertical\"}}}")
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Center m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[22] end
	N[23] = Instance.new("Frame")
	N[23].Name = "ChipTokens"
	N[23].Size = UDim2.new(0.48, -3, 1, 0)
	N[23].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[23].BorderSizePixel = 0
	N[23].LayoutOrder = 1
	N[23].Parent = N[22]
	N[23]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0,28]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[23] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[23] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[23] end
	N[24] = Instance.new("ImageLabel")
	N[24].Name = "Icon"
	N[24].Size = UDim2.new(0, 30, 0, 30)
	N[24].Position = UDim2.new(0, 8, 0.5, 0)
	N[24].AnchorPoint = Vector2.new(0, 0.5)
	N[24].BackgroundTransparency = 1
	N[24].BorderSizePixel = 0
	N[24].Image = "rbxassetid://17368097932"
	N[24].ScaleType = Enum.ScaleType.Fit
	N[24].Parent = N[23]
	N[25] = Instance.new("TextLabel")
	N[25].Name = "Text"
	N[25].Size = UDim2.new(1, -44, 1, 0)
	N[25].Position = UDim2.new(0, 40, 0, 0)
	N[25].BackgroundTransparency = 1
	N[25].BorderSizePixel = 0
	N[25].Text = "0"
	N[25].Font = Enum.Font.LuckiestGuy
	N[25].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[25].TextSize = 17
	N[25].TextWrapped = false
	N[25].TextTruncate = Enum.TextTruncate.AtEnd
	N[25].TextXAlignment = Enum.TextXAlignment.Center
	N[25].TextYAlignment = Enum.TextYAlignment.Center
	N[25].Parent = N[23]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[25] end
	N[26] = Instance.new("Frame")
	N[26].Name = "ChipFarms"
	N[26].Size = UDim2.new(0.48, -3, 1, 0)
	N[26].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[26].BorderSizePixel = 0
	N[26].LayoutOrder = 3
	N[26].Parent = N[22]
	N[26]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0,28]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[26] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[26] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 190, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 150, 100))}) m.Rotation = 90 m.Parent = N[26] end
	N[27] = Instance.new("ImageLabel")
	N[27].Name = "Icon"
	N[27].Size = UDim2.new(0, 30, 0, 30)
	N[27].Position = UDim2.new(0, 8, 0.5, 0)
	N[27].AnchorPoint = Vector2.new(0, 0.5)
	N[27].BackgroundTransparency = 1
	N[27].BorderSizePixel = 0
	N[27].Image = "rbxassetid://17368164592"
	N[27].ScaleType = Enum.ScaleType.Fit
	N[27].Parent = N[26]
	N[28] = Instance.new("TextLabel")
	N[28].Name = "Text"
	N[28].Size = UDim2.new(1, -38, 1, 0)
	N[28].Position = UDim2.new(0, 34, 0, 0)
	N[28].BackgroundTransparency = 1
	N[28].BorderSizePixel = 0
	N[28].Text = "1/4"
	N[28].Font = Enum.Font.LuckiestGuy
	N[28].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[28].TextSize = 16
	N[28].TextWrapped = false
	N[28].TextTruncate = Enum.TextTruncate.AtEnd
	N[28].TextXAlignment = Enum.TextXAlignment.Center
	N[28].TextYAlignment = Enum.TextYAlignment.Center
	N[28].Parent = N[26]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[28] end
	N[29] = Instance.new("ImageLabel")
	N[29].Name = "Arrow"
	N[29].Size = UDim2.new(0, 54, 0, 54)
	N[29].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[29].AnchorPoint = Vector2.new(0.5, 0.5)
	N[29].BackgroundTransparency = 1
	N[29].BorderSizePixel = 0
	N[29].ZIndex = 3
	N[29].Image = "rbxassetid://15403015683"
	N[29].ScaleType = Enum.ScaleType.Fit
	N[29].Parent = N[18]
	N[30] = Instance.new("Frame")
	N[30].Name = "CardAfter"
	N[30].Size = UDim2.new(0.47, 0, 1, 0)
	N[30].Position = UDim2.new(1, 0, 0, 0)
	N[30].AnchorPoint = Vector2.new(1, 0)
	N[30].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[30].BorderSizePixel = 0
	N[30].Parent = N[18]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[30] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[30] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 158, 196)), ColorSequenceKeypoint.new(1, Color3.fromRGB(230, 120, 168))}) m.Rotation = 45 m.Parent = N[30] end
	N[31] = Instance.new("TextLabel")
	N[31].Name = "Cap"
	N[31].Size = UDim2.new(1, -24, 0, 24)
	N[31].Position = UDim2.new(0.5, 0, 0, 16)
	N[31].AnchorPoint = Vector2.new(0.5, 0)
	N[31].BackgroundTransparency = 1
	N[31].BorderSizePixel = 0
	N[31].Text = "RENAISSANCE 1"
	N[31].Font = Enum.Font.LuckiestGuy
	N[31].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[31].TextSize = 17
	N[31].TextWrapped = false
	N[31].TextTruncate = Enum.TextTruncate.AtEnd
	N[31].TextXAlignment = Enum.TextXAlignment.Center
	N[31].TextYAlignment = Enum.TextYAlignment.Center
	N[31].Parent = N[30]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[31] end
	N[32] = Instance.new("TextLabel")
	N[32].Name = "Val"
	N[32].Size = UDim2.new(1, -24, 0, 76)
	N[32].Position = UDim2.new(0.5, 0, 0, 40)
	N[32].AnchorPoint = Vector2.new(0.5, 0)
	N[32].BackgroundTransparency = 1
	N[32].BorderSizePixel = 0
	N[32].Text = "×1,5"
	N[32].Font = Enum.Font.LuckiestGuy
	N[32].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[32].TextSize = 54
	N[32].TextWrapped = false
	N[32].TextXAlignment = Enum.TextXAlignment.Center
	N[32].TextYAlignment = Enum.TextYAlignment.Center
	N[32].Parent = N[30]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 3 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[32] end
	N[33] = Instance.new("Frame")
	N[33].Name = "Chips"
	N[33].Size = UDim2.new(1, -20, 0, 42)
	N[33].Position = UDim2.new(0.5, 0, 1, -14)
	N[33].AnchorPoint = Vector2.new(0.5, 1)
	N[33].BackgroundTransparency = 1
	N[33].BorderSizePixel = 0
	N[33].Parent = N[30]
	N[33]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-16,0,60],\"layout\":{\"dir\":\"Vertical\"}}}")
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Center m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[33] end
	N[34] = Instance.new("Frame")
	N[34].Name = "ChipTokens"
	N[34].Size = UDim2.new(0.48, -3, 1, 0)
	N[34].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[34].BorderSizePixel = 0
	N[34].LayoutOrder = 1
	N[34].Parent = N[33]
	N[34]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0,28]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[34] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[34] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[34] end
	N[35] = Instance.new("ImageLabel")
	N[35].Name = "Icon"
	N[35].Size = UDim2.new(0, 30, 0, 30)
	N[35].Position = UDim2.new(0, 8, 0.5, 0)
	N[35].AnchorPoint = Vector2.new(0, 0.5)
	N[35].BackgroundTransparency = 1
	N[35].BorderSizePixel = 0
	N[35].Image = "rbxassetid://17368097932"
	N[35].ScaleType = Enum.ScaleType.Fit
	N[35].Parent = N[34]
	N[36] = Instance.new("TextLabel")
	N[36].Name = "Text"
	N[36].Size = UDim2.new(1, -44, 1, 0)
	N[36].Position = UDim2.new(0, 40, 0, 0)
	N[36].BackgroundTransparency = 1
	N[36].BorderSizePixel = 0
	N[36].Text = "+1"
	N[36].Font = Enum.Font.LuckiestGuy
	N[36].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[36].TextSize = 17
	N[36].TextWrapped = false
	N[36].TextTruncate = Enum.TextTruncate.AtEnd
	N[36].TextXAlignment = Enum.TextXAlignment.Center
	N[36].TextYAlignment = Enum.TextYAlignment.Center
	N[36].Parent = N[34]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[36] end
	N[37] = Instance.new("Frame")
	N[37].Name = "ChipFarms"
	N[37].Size = UDim2.new(0.48, -3, 1, 0)
	N[37].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[37].BorderSizePixel = 0
	N[37].LayoutOrder = 3
	N[37].Parent = N[33]
	N[37]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0,28]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[37] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[37] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 190, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 150, 100))}) m.Rotation = 90 m.Parent = N[37] end
	N[38] = Instance.new("ImageLabel")
	N[38].Name = "Icon"
	N[38].Size = UDim2.new(0, 30, 0, 30)
	N[38].Position = UDim2.new(0, 8, 0.5, 0)
	N[38].AnchorPoint = Vector2.new(0, 0.5)
	N[38].BackgroundTransparency = 1
	N[38].BorderSizePixel = 0
	N[38].Image = "rbxassetid://17368164592"
	N[38].ScaleType = Enum.ScaleType.Fit
	N[38].Parent = N[37]
	N[39] = Instance.new("TextLabel")
	N[39].Name = "Text"
	N[39].Size = UDim2.new(1, -38, 1, 0)
	N[39].Position = UDim2.new(0, 34, 0, 0)
	N[39].BackgroundTransparency = 1
	N[39].BorderSizePixel = 0
	N[39].Text = "2/4"
	N[39].Font = Enum.Font.LuckiestGuy
	N[39].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[39].TextSize = 16
	N[39].TextWrapped = false
	N[39].TextTruncate = Enum.TextTruncate.AtEnd
	N[39].TextXAlignment = Enum.TextXAlignment.Center
	N[39].TextYAlignment = Enum.TextYAlignment.Center
	N[39].Parent = N[37]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[39] end
	N[40] = Instance.new("Frame")
	N[40].Name = "CompareMini"
	N[40].Size = UDim2.new(1, -6, 0, 48)
	N[40].BackgroundTransparency = 1
	N[40].BorderSizePixel = 0
	N[40].Visible = false
	N[40].LayoutOrder = 2
	N[40].Parent = N[17]
	N[40]:SetAttribute("HResV", "{\"portrait\":{\"visible\":true},\"tablet\":{\"visible\":true}}")
	N[41] = Instance.new("TextLabel")
	N[41].Name = "MiniAvant"
	N[41].Size = UDim2.new(0.5, -22, 1, 0)
	N[41].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[41].BorderSizePixel = 0
	N[41].Text = "R0  ×1  ⭐0  🏠1/4"
	N[41].Font = Enum.Font.LuckiestGuy
	N[41].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[41].TextSize = 15
	N[41].TextWrapped = false
	N[41].TextTruncate = Enum.TextTruncate.AtEnd
	N[41].TextXAlignment = Enum.TextXAlignment.Center
	N[41].TextYAlignment = Enum.TextYAlignment.Center
	N[41].TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	N[41].TextStrokeTransparency = 0
	N[41].Parent = N[40]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[41] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[41] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 158, 196)), ColorSequenceKeypoint.new(1, Color3.fromRGB(230, 120, 168))}) m.Rotation = 45 m.Parent = N[41] end
	N[42] = Instance.new("ImageLabel")
	N[42].Name = "Fleche"
	N[42].Size = UDim2.new(0, 26, 0, 26)
	N[42].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[42].AnchorPoint = Vector2.new(0.5, 0.5)
	N[42].BackgroundTransparency = 1
	N[42].BorderSizePixel = 0
	N[42].ZIndex = 3
	N[42].Image = "rbxassetid://15403015683"
	N[42].ScaleType = Enum.ScaleType.Fit
	N[42].Parent = N[40]
	N[43] = Instance.new("TextLabel")
	N[43].Name = "MiniApres"
	N[43].Size = UDim2.new(0.5, -22, 1, 0)
	N[43].Position = UDim2.new(1, 0, 0, 0)
	N[43].AnchorPoint = Vector2.new(1, 0)
	N[43].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[43].BorderSizePixel = 0
	N[43].Text = "R1  ×1,5  ⭐+1  🏠2/4"
	N[43].Font = Enum.Font.LuckiestGuy
	N[43].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[43].TextSize = 15
	N[43].TextWrapped = false
	N[43].TextTruncate = Enum.TextTruncate.AtEnd
	N[43].TextXAlignment = Enum.TextXAlignment.Center
	N[43].TextYAlignment = Enum.TextYAlignment.Center
	N[43].TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	N[43].TextStrokeTransparency = 0
	N[43].Parent = N[40]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[43] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[43] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(246, 158, 196)), ColorSequenceKeypoint.new(1, Color3.fromRGB(230, 120, 168))}) m.Rotation = 45 m.Parent = N[43] end
	N[44] = Instance.new("Frame")
	N[44].Name = "UnlockBar"
	N[44].Size = UDim2.new(1, -6, 0, 40)
	N[44].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[44].BorderSizePixel = 0
	N[44].LayoutOrder = 3
	N[44].Parent = N[17]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[44] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[44] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[44] end
	N[45] = Instance.new("TextLabel")
	N[45].Name = "Text"
	N[45].Size = UDim2.new(1, -24, 1, 0)
	N[45].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[45].AnchorPoint = Vector2.new(0.5, 0.5)
	N[45].BackgroundTransparency = 1
	N[45].BorderSizePixel = 0
	N[45].Text = "DÉBLOQUE : LA ZONE DE FARM DU VOLCAN"
	N[45].Font = Enum.Font.LuckiestGuy
	N[45].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[45].TextSize = 16
	N[45].TextWrapped = false
	N[45].TextTruncate = Enum.TextTruncate.AtEnd
	N[45].TextXAlignment = Enum.TextXAlignment.Center
	N[45].TextYAlignment = Enum.TextYAlignment.Center
	N[45].Parent = N[44]
	N[46] = Instance.new("Frame")
	N[46].Name = "Warn"
	N[46].Size = UDim2.new(1, -6, 0, 34)
	N[46].BackgroundTransparency = 1
	N[46].BorderSizePixel = 0
	N[46].LayoutOrder = 4
	N[46].Parent = N[17]
	N[47] = Instance.new("ImageLabel")
	N[47].Name = "IcoG"
	N[47].Size = UDim2.new(0, 30, 0, 30)
	N[47].Position = UDim2.new(0.5, -272, 0.5, 0)
	N[47].AnchorPoint = Vector2.new(1, 0.5)
	N[47].BackgroundTransparency = 1
	N[47].BorderSizePixel = 0
	N[47].Image = "rbxassetid://15402956142"
	N[47].ScaleType = Enum.ScaleType.Fit
	N[47].Parent = N[46]
	N[47]:SetAttribute("HResV", "{\"portrait\":{\"visible\":false}}")
	N[48] = Instance.new("TextLabel")
	N[48].Name = "Text"
	N[48].Size = UDim2.new(0, 520, 1, 0)
	N[48].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[48].AnchorPoint = Vector2.new(0.5, 0.5)
	N[48].BackgroundTransparency = 1
	N[48].BorderSizePixel = 0
	N[48].Text = "Ton argent, tes monstres posés et tes caisses repartent à zéro !"
	N[48].Font = Enum.Font.GothamBold
	N[48].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[48].TextSize = 15
	N[48].TextWrapped = true
	N[48].TextXAlignment = Enum.TextXAlignment.Center
	N[48].TextYAlignment = Enum.TextYAlignment.Center
	N[48].Parent = N[46]
	N[48]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-12,1,0]}}")
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[48] end
	N[49] = Instance.new("ImageLabel")
	N[49].Name = "IcoD"
	N[49].Size = UDim2.new(0, 30, 0, 30)
	N[49].Position = UDim2.new(0.5, 272, 0.5, 0)
	N[49].AnchorPoint = Vector2.new(0, 0.5)
	N[49].BackgroundTransparency = 1
	N[49].BorderSizePixel = 0
	N[49].Image = "rbxassetid://15402956142"
	N[49].ScaleType = Enum.ScaleType.Fit
	N[49].Parent = N[46]
	N[49]:SetAttribute("HResV", "{\"portrait\":{\"visible\":false}}")
	N[50] = Instance.new("Frame")
	N[50].Name = "MoneyGauge"
	N[50].Size = UDim2.new(1, -6, 0, 48)
	N[50].BackgroundTransparency = 1
	N[50].BorderSizePixel = 0
	N[50].LayoutOrder = 5
	N[50].Parent = N[17]
	N[51] = Instance.new("ImageLabel")
	N[51].Name = "Icon"
	N[51].Size = UDim2.new(0, 48, 0, 48)
	N[51].Position = UDim2.new(0, 0, 0.5, 0)
	N[51].AnchorPoint = Vector2.new(0, 0.5)
	N[51].BackgroundTransparency = 1
	N[51].BorderSizePixel = 0
	N[51].ZIndex = 6
	N[51].Image = "rbxassetid://15402864619"
	N[51].ScaleType = Enum.ScaleType.Fit
	N[51].Parent = N[50]
	N[52] = Instance.new("Frame")
	N[52].Name = "Track"
	N[52].Size = UDim2.new(1, -58, 1, -6)
	N[52].Position = UDim2.new(0, 58, 0.5, 0)
	N[52].AnchorPoint = Vector2.new(0, 0.5)
	N[52].BackgroundColor3 = Color3.fromRGB(116, 44, 82)
	N[52].BorderSizePixel = 0
	N[52].ClipsDescendants = true
	N[52].Parent = N[50]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[52] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[52] end
	N[53] = Instance.new("Frame")
	N[53].Name = "Fill"
	N[53].Size = UDim2.new(0.62, 0, 1, 0)
	N[53].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[53].BorderSizePixel = 0
	N[53].Parent = N[52]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[53] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 0 m.Parent = N[53] end
	N[54] = Instance.new("TextLabel")
	N[54].Name = "Text"
	N[54].Size = UDim2.new(1, -78, 1, 0)
	N[54].Position = UDim2.new(0, 68, 0.5, 0)
	N[54].AnchorPoint = Vector2.new(0, 0.5)
	N[54].BackgroundTransparency = 1
	N[54].BorderSizePixel = 0
	N[54].ZIndex = 6
	N[54].Text = "Argent  620 k / 1 M"
	N[54].Font = Enum.Font.GothamBold
	N[54].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[54].TextSize = 16
	N[54].TextWrapped = false
	N[54].TextTruncate = Enum.TextTruncate.AtEnd
	N[54].TextXAlignment = Enum.TextXAlignment.Center
	N[54].TextYAlignment = Enum.TextYAlignment.Center
	N[54].Parent = N[50]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[54] end
	N[55] = Instance.new("Frame")
	N[55].Name = "Actions"
	N[55].Size = UDim2.new(1, 0, 0, 56)
	N[55].Position = UDim2.new(0.5, 0, 1, 0)
	N[55].AnchorPoint = Vector2.new(0.5, 1)
	N[55].BackgroundTransparency = 1
	N[55].BorderSizePixel = 0
	N[55].Parent = N[14]
	N[56] = Instance.new("TextButton")
	N[56].Name = "RebirthBtn"
	N[56].Size = UDim2.new(0.62, -6, 1, 0)
	N[56].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[56].BorderSizePixel = 0
	N[56].Text = ""
	N[56].Font = Enum.Font.LuckiestGuy
	N[56].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[56].TextSize = 20
	N[56].Parent = N[55]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[56] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[56] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 190, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 150, 100))}) m.Rotation = 90 m.Parent = N[56] end
	N[57] = Instance.new("Frame")
	N[57].Name = "Gloss"
	N[57].Size = UDim2.new(1, 0, 0.5, 0)
	N[57].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[57].BorderSizePixel = 0
	N[57].Parent = N[56]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[57] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[57] end
	N[58] = Instance.new("TextLabel")
	N[58].Name = "Text"
	N[58].Size = UDim2.new(1, -76, 1, 0)
	N[58].Position = UDim2.new(0, 62, 0, 0)
	N[58].BackgroundTransparency = 1
	N[58].BorderSizePixel = 0
	N[58].ZIndex = 2
	N[58].Text = "RENAÎTRE"
	N[58].Font = Enum.Font.LuckiestGuy
	N[58].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[58].TextSize = 20
	N[58].TextWrapped = false
	N[58].TextTruncate = Enum.TextTruncate.AtEnd
	N[58].TextXAlignment = Enum.TextXAlignment.Center
	N[58].TextYAlignment = Enum.TextYAlignment.Center
	N[58].Parent = N[56]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[58] end
	N[59] = Instance.new("Frame")
	N[59].Name = "Logo"
	N[59].Size = UDim2.new(0, 46, 0, 46)
	N[59].Position = UDim2.new(0, 8, 0.5, 0)
	N[59].AnchorPoint = Vector2.new(0, 0.5)
	N[59].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[59].BorderSizePixel = 0
	N[59].ZIndex = 3
	N[59].Parent = N[56]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[59] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[59] end
	N[60] = Instance.new("ImageLabel")
	N[60].Name = "Glyph"
	N[60].Size = UDim2.new(1, -8, 1, -8)
	N[60].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[60].AnchorPoint = Vector2.new(0.5, 0.5)
	N[60].BackgroundTransparency = 1
	N[60].BorderSizePixel = 0
	N[60].Image = "rbxassetid://17368214873"
	N[60].ScaleType = Enum.ScaleType.Fit
	N[60].Parent = N[59]
	N[61] = Instance.new("TextButton")
	N[61].Name = "SkipBtn"
	N[61].Size = UDim2.new(0.38, -6, 1, 0)
	N[61].Position = UDim2.new(1, 0, 0, 0)
	N[61].AnchorPoint = Vector2.new(1, 0)
	N[61].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[61].BorderSizePixel = 0
	N[61].Text = ""
	N[61].Parent = N[55]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[61] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[61] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 170, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 108, 190))}) m.Rotation = 90 m.Parent = N[61] end
	N[62] = Instance.new("Frame")
	N[62].Name = "Gloss"
	N[62].Size = UDim2.new(1, 0, 0.5, 0)
	N[62].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[62].BorderSizePixel = 0
	N[62].Parent = N[61]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[62] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[62] end
	N[63] = Instance.new("Frame")
	N[63].Name = "PrixRow"
	N[63].Size = UDim2.new(1, -12, 1, 0)
	N[63].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[63].AnchorPoint = Vector2.new(0.5, 0.5)
	N[63].BackgroundTransparency = 1
	N[63].BorderSizePixel = 0
	N[63].ZIndex = 2
	N[63].Parent = N[61]
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Horizontal m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Center m.VerticalAlignment = Enum.VerticalAlignment.Center m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[63] end
	N[64] = Instance.new("TextLabel")
	N[64].Name = "Text"
	N[64].Size = UDim2.new(0, 76, 1, 0)
	N[64].BackgroundTransparency = 1
	N[64].BorderSizePixel = 0
	N[64].LayoutOrder = 1
	N[64].Text = "PASSER"
	N[64].Font = Enum.Font.LuckiestGuy
	N[64].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[64].TextSize = 17
	N[64].TextWrapped = false
	N[64].TextXAlignment = Enum.TextXAlignment.Center
	N[64].TextYAlignment = Enum.TextYAlignment.Center
	N[64].Parent = N[63]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[64] end
	N[65] = Instance.new("ImageLabel")
	N[65].Name = "RobuxIcon"
	N[65].Size = UDim2.new(0, 38, 0, 38)
	N[65].BackgroundTransparency = 1
	N[65].BorderSizePixel = 0
	N[65].LayoutOrder = 2
	N[65].Image = "rbxassetid://17368048685"
	N[65].ScaleType = Enum.ScaleType.Fit
	N[65].Parent = N[63]
	N[66] = Instance.new("TextLabel")
	N[66].Name = "Prix"
	N[66].Size = UDim2.new(0, 48, 1, 0)
	N[66].BackgroundTransparency = 1
	N[66].BorderSizePixel = 0
	N[66].LayoutOrder = 3
	N[66].Text = "199"
	N[66].Font = Enum.Font.LuckiestGuy
	N[66].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[66].TextSize = 17
	N[66].TextWrapped = false
	N[66].TextXAlignment = Enum.TextXAlignment.Left
	N[66].TextYAlignment = Enum.TextYAlignment.Center
	N[66].Parent = N[63]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[66] end
	N[67] = Instance.new("Frame")
	N[67].Name = "PageAutel"
	N[67].Size = UDim2.new(1, -48, 1, -62)
	N[67].Position = UDim2.new(0.5, 0, 0, 46)
	N[67].AnchorPoint = Vector2.new(0.5, 0)
	N[67].BackgroundTransparency = 1
	N[67].BorderSizePixel = 0
	N[67].Visible = false
	N[67].Parent = N[3]
	N[68] = Instance.new("Frame")
	N[68].Name = "TokenPill"
	N[68].Size = UDim2.new(1, -316, 0, 40)
	N[68].Position = UDim2.new(1, 0, 0, 0)
	N[68].AnchorPoint = Vector2.new(1, 0)
	N[68].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[68].BorderSizePixel = 0
	N[68].Parent = N[67]
	N[68]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,0,36],\"position\":[1,0,0,48]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[68] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[68] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 170, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 108, 190))}) m.Rotation = 90 m.Parent = N[68] end
	N[69] = Instance.new("TextLabel")
	N[69].Name = "Text"
	N[69].Size = UDim2.new(1, -20, 1, 0)
	N[69].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[69].AnchorPoint = Vector2.new(0.5, 0.5)
	N[69].BackgroundTransparency = 1
	N[69].BorderSizePixel = 0
	N[69].Text = "⭐ 6 jetons disponibles  ·  14 gagnés en tout  ·  arbre à 72"
	N[69].Font = Enum.Font.GothamBold
	N[69].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[69].TextSize = 14
	N[69].TextWrapped = false
	N[69].TextTruncate = Enum.TextTruncate.AtEnd
	N[69].TextYAlignment = Enum.TextYAlignment.Center
	N[69].Parent = N[68]
	N[70] = Instance.new("ScrollingFrame")
	N[70].Name = "Talents"
	N[70].Size = UDim2.new(1, 0, 1, -118)
	N[70].Position = UDim2.new(0, 0, 0, 50)
	N[70].BackgroundTransparency = 1
	N[70].BorderSizePixel = 0
	N[70].CanvasSize = UDim2.new(0, 0, 0, 0)
	N[70].ScrollBarThickness = 0
	N[70].AutomaticCanvasSize = Enum.AutomaticSize.Y
	N[70].Parent = N[67]
	N[70]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,0,1,-162],\"position\":[0,0,0,94]}}")
	do local m = Instance.new("UIListLayout") m.FillDirection = Enum.FillDirection.Vertical m.Padding = UDim.new(0, 6) m.HorizontalAlignment = Enum.HorizontalAlignment.Center m.VerticalAlignment = Enum.VerticalAlignment.Top m.SortOrder = Enum.SortOrder.LayoutOrder m.Parent = N[70] end
	N[71] = Instance.new("Frame")
	N[71].Name = "TalentTemplate"
	N[71].Size = UDim2.new(1, -6, 0, 66)
	N[71].BackgroundColor3 = Color3.fromRGB(234, 130, 176)
	N[71].BorderSizePixel = 0
	N[71].Visible = false
	N[71].Parent = N[70]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[71] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(150, 62, 106) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[71] end
	N[72] = Instance.new("Frame")
	N[72].Name = "Accent"
	N[72].Size = UDim2.new(0, 6, 1, -16)
	N[72].Position = UDim2.new(0, 10, 0.5, 0)
	N[72].AnchorPoint = Vector2.new(0, 0.5)
	N[72].BackgroundColor3 = Color3.fromRGB(86, 170, 242)
	N[72].BorderSizePixel = 0
	N[72].Parent = N[71]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[72] end
	N[73] = Instance.new("ImageLabel")
	N[73].Name = "Icone"
	N[73].Size = UDim2.new(0, 40, 0, 40)
	N[73].Position = UDim2.new(0, 22, 0.5, 0)
	N[73].AnchorPoint = Vector2.new(0, 0.5)
	N[73].BackgroundColor3 = Color3.fromRGB(116, 44, 82)
	N[73].BorderSizePixel = 0
	N[73].Image = ""
	N[73].ScaleType = Enum.ScaleType.Fit
	N[73].Parent = N[71]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 8) m.Parent = N[73] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[73] end
	N[74] = Instance.new("TextLabel")
	N[74].Name = "Nom"
	N[74].Size = UDim2.new(0.52, -76, 0, 22)
	N[74].Position = UDim2.new(0, 72, 0, 10)
	N[74].BackgroundTransparency = 1
	N[74].BorderSizePixel = 0
	N[74].Text = "Trèfle"
	N[74].Font = Enum.Font.GothamBold
	N[74].TextColor3 = Color3.fromRGB(255, 255, 252)
	N[74].TextSize = 16
	N[74].TextWrapped = false
	N[74].TextTruncate = Enum.TextTruncate.AtEnd
	N[74].TextXAlignment = Enum.TextXAlignment.Left
	N[74].TextYAlignment = Enum.TextYAlignment.Center
	N[74].Parent = N[71]
	N[75] = Instance.new("TextLabel")
	N[75].Name = "Line"
	N[75].Size = UDim2.new(0.66, -76, 0, 20)
	N[75].Position = UDim2.new(0, 72, 0, 34)
	N[75].BackgroundTransparency = 1
	N[75].BorderSizePixel = 0
	N[75].Text = "+3 % de chance de rareté par rang"
	N[75].Font = Enum.Font.GothamMedium
	N[75].TextColor3 = Color3.fromRGB(252, 224, 238)
	N[75].TextSize = 13
	N[75].TextWrapped = false
	N[75].TextTruncate = Enum.TextTruncate.AtEnd
	N[75].TextXAlignment = Enum.TextXAlignment.Left
	N[75].TextYAlignment = Enum.TextYAlignment.Center
	N[75].Parent = N[71]
	N[76] = Instance.new("TextLabel")
	N[76].Name = "Ranks"
	N[76].Size = UDim2.new(0, 90, 0, 22)
	N[76].Position = UDim2.new(1, -140, 0, 10)
	N[76].AnchorPoint = Vector2.new(1, 0)
	N[76].BackgroundTransparency = 1
	N[76].BorderSizePixel = 0
	N[76].Text = "rang 0/5"
	N[76].Font = Enum.Font.GothamBold
	N[76].TextColor3 = Color3.fromRGB(234, 178, 206)
	N[76].TextSize = 13
	N[76].TextWrapped = false
	N[76].TextXAlignment = Enum.TextXAlignment.Right
	N[76].TextYAlignment = Enum.TextYAlignment.Center
	N[76].Parent = N[71]
	N[77] = Instance.new("TextButton")
	N[77].Name = "BuyBtn"
	N[77].Size = UDim2.new(0, 120, 0, 40)
	N[77].Position = UDim2.new(1, -14, 0.5, 0)
	N[77].AnchorPoint = Vector2.new(1, 0.5)
	N[77].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[77].BorderSizePixel = 0
	N[77].Text = "+  2 ⭐"
	N[77].Font = Enum.Font.GothamBold
	N[77].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[77].TextSize = 15
	N[77].Parent = N[71]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[77] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[77] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 190, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 150, 100))}) m.Rotation = 90 m.Parent = N[77] end
	N[78] = Instance.new("Frame")
	N[78].Name = "Actions"
	N[78].Size = UDim2.new(1, 0, 0, 56)
	N[78].Position = UDim2.new(0.5, 0, 1, 0)
	N[78].AnchorPoint = Vector2.new(0.5, 1)
	N[78].BackgroundTransparency = 1
	N[78].BorderSizePixel = 0
	N[78].Parent = N[67]
	N[79] = Instance.new("TextButton")
	N[79].Name = "ResetBtn"
	N[79].Size = UDim2.new(1, 0, 1, 0)
	N[79].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[79].BorderSizePixel = 0
	N[79].Text = "RÉINITIALISER L'ARBRE (gratuit)"
	N[79].Font = Enum.Font.LuckiestGuy
	N[79].TextColor3 = Color3.fromRGB(66, 38, 12)
	N[79].TextSize = 16
	N[79].Parent = N[78]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[79] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(140, 88, 24) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[79] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 216, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 150, 54))}) m.Rotation = 90 m.Parent = N[79] end
	N[80] = Instance.new("Frame")
	N[80].Name = "Gloss"
	N[80].Size = UDim2.new(1, 0, 0.5, 0)
	N[80].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[80].BorderSizePixel = 0
	N[80].Parent = N[79]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[80] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[80] end
	N[81] = Instance.new("Frame")
	N[81].Name = "Toast"
	N[81].Size = UDim2.new(0.8, 0, 0, 40)
	N[81].Position = UDim2.new(0.5, 0, 1, -14)
	N[81].AnchorPoint = Vector2.new(0.5, 1)
	N[81].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[81].BorderSizePixel = 0
	N[81].Visible = false
	N[81].ZIndex = 20
	N[81].Parent = N[3]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[81] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[81] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 190, 130)), ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 150, 100))}) m.Rotation = 90 m.Parent = N[81] end
	N[82] = Instance.new("TextLabel")
	N[82].Name = "Text"
	N[82].Size = UDim2.new(1, -20, 1, 0)
	N[82].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[82].AnchorPoint = Vector2.new(0.5, 0.5)
	N[82].BackgroundTransparency = 1
	N[82].BorderSizePixel = 0
	N[82].Text = ""
	N[82].Font = Enum.Font.GothamBold
	N[82].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[82].TextSize = 15
	N[82].TextWrapped = false
	N[82].TextTruncate = Enum.TextTruncate.AtEnd
	N[82].TextYAlignment = Enum.TextYAlignment.Center
	N[82].Parent = N[81]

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
ctrl.Name = "RenaissanceController"
ctrl.Source = [==[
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
	peindre(actif, OR_CLAIR, OR_PROFOND, SUR_OR)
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
		libPastille.Text = ("ENCORE %d %%  —  il te manque %s $")
			:format(math.floor(e.ratio * 100), Config.formater(e.cout - e.argent))
		peindre(pastille, CREUX, CREUX_BAS, DOUX)
		libRenaitre.Text = "PAS ENCORE"
		peindre(btnRenaitre, CREUX, CREUX_BAS, MUET)
	elseif e.peutRepartir == false then
		-- L'argent est là, mais le joueur repartirait sans rien à faire produire : le
		-- serveur refusera, autant l'écrire sur le bouton plutôt que de le laisser
		-- cliquer dans le vide.
		libPastille.Text = "IL TE FAUT UN MONSTRE OU UN ŒUF POUR RENAÎTRE"
		peindre(pastille, ROUGE, ROUGE_FONCE, PAPIER)
		libRenaitre.Text = "MAINS VIDES"
		peindre(btnRenaitre, CREUX, CREUX_BAS, MUET)
	else
		libPastille.Text = "PRÊT À RENAÎTRE !"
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
		bouton.MouseButton1Click:Connect(function()
			local ok, message = action("talent", def.cle)
			dire(message, ok)
			rafraichir()
		end)
		carte.Parent = listeTalents
		cartesTalents[def.cle] = { carte = carte, rangs = rangs, bouton = bouton,
			accent = carte:FindFirstChild("Accent") }
	end
end
construireTalents()

local function peindreAutel(e)
	libAutelJetons.Text = ("⭐ %d jeton(s) disponibles  ·  %d gagné(s) en tout  ·  arbre à %d")
		:format(e.jetons, e.jetonsGagnes, Config.coutArbre())

	for _, def in ipairs(Config.TALENTS) do
		local c = cartesTalents[def.cle]
		local rang = e.talents[def.cle] or 0
		c.rangs.Text = ("rang %d/%d"):format(rang, def.rangs)
		if rang >= def.rangs then
			c.bouton.Text = "MAX"
			peindre(c.bouton, OR_CLAIR, OR, SUR_OR)
			if c.accent then c.accent.BackgroundColor3 = OR end
		elseif e.jetons >= def.cout then
			c.bouton.Text = "+  " .. def.cout .. " ⭐"
			peindre(c.bouton, VERT, VERT_FONCE, PAPIER)
			if c.accent then c.accent.BackgroundColor3 = VERT end
		else
			c.bouton.Text = def.cout .. " ⭐"
			peindre(c.bouton, CREUX, CREUX_BAS, MUET)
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
]==]
ctrl.Parent = gui

gui.Parent = CONFIG.PARENT
print(("[HyperUI] %s construit : %d instances GUI"):format(GUI_NAME, 82))
