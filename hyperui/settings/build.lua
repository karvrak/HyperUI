--------------------------------------------------------------------
-- SettingsGUI — genere par HyperUI depuis ui.json
-- NE PAS EDITER A LA MAIN : modifier ui.json puis relancer build.mjs.
-- A executer dans la barre de commande de Roblox Studio, ou via run_code (MCP).
-- Reexecutable sans risque : remplace la ScreenGui existante du meme nom.
--------------------------------------------------------------------

local CONFIG = {
	PARENT = game:GetService("StarterGui"),  -- StarterGui (defaut) ; ou un PlayerGui pour tester en Play
	REPLACE_EXISTING = true,
}

local GUI_NAME = "SettingsGUI"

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
	N[3].Size = UDim2.new(0.44, 0, 0, 334)
	N[3].Position = UDim2.new(0.5, 0, 0.54, 0)
	N[3].AnchorPoint = Vector2.new(0.5, 0.5)
	N[3].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[3].BorderSizePixel = 0
	N[3].Active = true
	N[3].ZIndex = 2
	N[3].Parent = N[1]
	N[3]:SetAttribute("HResV", "{\"portrait\":{\"size\":[1,-44,0,334],\"position\":[0.5,0,0.5,0]}}")
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 28) m.Parent = N[3] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 4 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[3] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 146, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(114, 78, 46))}) m.Rotation = 45 m.Parent = N[3] end
	do local m = Instance.new("UISizeConstraint") m.MinSize = Vector2.new(300, 334) m.MaxSize = Vector2.new(520, 334) m.Parent = N[3] end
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
	N[5].Size = UDim2.new(1, -120, 0, 46)
	N[5].Position = UDim2.new(0, 24, 0, 14)
	N[5].AnchorPoint = Vector2.new(0, 1)
	N[5].BackgroundTransparency = 1
	N[5].BorderSizePixel = 0
	N[5].ZIndex = 6
	N[5].Text = "PARAMÈTRES"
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
	N[8].Name = "Body"
	N[8].Size = UDim2.new(1, -44, 1, -64)
	N[8].Position = UDim2.new(0.5, 0, 0, 44)
	N[8].AnchorPoint = Vector2.new(0.5, 0)
	N[8].BackgroundTransparency = 1
	N[8].BorderSizePixel = 0
	N[8].Parent = N[3]
	N[9] = Instance.new("Frame")
	N[9].Name = "MusiqueBloc"
	N[9].Size = UDim2.new(1, 0, 0, 86)
	N[9].Position = UDim2.new(0, 0, 0, 0)
	N[9].BackgroundTransparency = 1
	N[9].BorderSizePixel = 0
	N[9].Parent = N[8]
	N[10] = Instance.new("TextLabel")
	N[10].Name = "Titre"
	N[10].Size = UDim2.new(1, -110, 0, 26)
	N[10].Position = UDim2.new(0, 2, 0, 0)
	N[10].BackgroundTransparency = 1
	N[10].BorderSizePixel = 0
	N[10].Text = "MUSIQUE"
	N[10].Font = Enum.Font.LuckiestGuy
	N[10].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[10].TextSize = 21
	N[10].TextXAlignment = Enum.TextXAlignment.Left
	N[10].TextYAlignment = Enum.TextYAlignment.Center
	N[10].Parent = N[9]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[10] end
	N[11] = Instance.new("TextLabel")
	N[11].Name = "Valeur"
	N[11].Size = UDim2.new(0, 100, 0, 26)
	N[11].Position = UDim2.new(1, 0, 0, 0)
	N[11].AnchorPoint = Vector2.new(1, 0)
	N[11].BackgroundTransparency = 1
	N[11].BorderSizePixel = 0
	N[11].Text = "100 %"
	N[11].Font = Enum.Font.LuckiestGuy
	N[11].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[11].TextSize = 21
	N[11].TextXAlignment = Enum.TextXAlignment.Right
	N[11].TextYAlignment = Enum.TextYAlignment.Center
	N[11].Parent = N[9]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[11] end
	N[12] = Instance.new("ImageButton")
	N[12].Name = "MuteBtn"
	N[12].Size = UDim2.new(0, 52, 0, 52)
	N[12].Position = UDim2.new(0, 0, 0, 34)
	N[12].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[12].BorderSizePixel = 0
	N[12].Image = ""
	N[12].Parent = N[9]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[12] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[12] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 170, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 108, 190))}) m.Rotation = 90 m.Parent = N[12] end
	N[13] = Instance.new("Frame")
	N[13].Name = "Gloss"
	N[13].Size = UDim2.new(1, 0, 0.5, 0)
	N[13].Position = UDim2.new(0, 0, 0, 0)
	N[13].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[13].BorderSizePixel = 0
	N[13].Parent = N[12]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[13] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[13] end
	N[14] = Instance.new("ImageLabel")
	N[14].Name = "IcoOn"
	N[14].Size = UDim2.new(0.62, 0, 0.62, 0)
	N[14].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[14].AnchorPoint = Vector2.new(0.5, 0.5)
	N[14].BackgroundTransparency = 1
	N[14].BorderSizePixel = 0
	N[14].ZIndex = 2
	N[14].Image = "rbxassetid://126420099797067"
	N[14].ScaleType = Enum.ScaleType.Fit
	N[14].Parent = N[12]
	N[15] = Instance.new("ImageLabel")
	N[15].Name = "IcoOff"
	N[15].Size = UDim2.new(0.62, 0, 0.62, 0)
	N[15].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[15].AnchorPoint = Vector2.new(0.5, 0.5)
	N[15].BackgroundTransparency = 1
	N[15].BorderSizePixel = 0
	N[15].ZIndex = 2
	N[15].Image = "rbxassetid://78540890913606"
	N[15].ScaleType = Enum.ScaleType.Fit
	N[15].ImageTransparency = 1
	N[15].Parent = N[12]
	N[16] = Instance.new("Frame")
	N[16].Name = "Track"
	N[16].Size = UDim2.new(1, -66, 0, 18)
	N[16].Position = UDim2.new(0, 66, 0, 60)
	N[16].AnchorPoint = Vector2.new(0, 0.5)
	N[16].BackgroundColor3 = Color3.fromRGB(96, 62, 34)
	N[16].BorderSizePixel = 0
	N[16].Parent = N[9]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[16] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[16] end
	N[17] = Instance.new("Frame")
	N[17].Name = "Fill"
	N[17].Size = UDim2.new(1, 0, 1, 0)
	N[17].Position = UDim2.new(0, 0, 0.5, 0)
	N[17].AnchorPoint = Vector2.new(0, 0.5)
	N[17].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[17].BorderSizePixel = 0
	N[17].Parent = N[16]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[17] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 170, 242)), ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 108, 190))}) m.Rotation = 90 m.Parent = N[17] end
	N[18] = Instance.new("Frame")
	N[18].Name = "Knob"
	N[18].Size = UDim2.new(0, 28, 0, 28)
	N[18].Position = UDim2.new(1, 0, 0.5, 0)
	N[18].AnchorPoint = Vector2.new(0.5, 0.5)
	N[18].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[18].BorderSizePixel = 0
	N[18].Parent = N[16]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[18] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[18] end
	N[19] = Instance.new("Frame")
	N[19].Name = "EffetsBloc"
	N[19].Size = UDim2.new(1, 0, 0, 86)
	N[19].Position = UDim2.new(0, 0, 0, 102)
	N[19].BackgroundTransparency = 1
	N[19].BorderSizePixel = 0
	N[19].Parent = N[8]
	N[20] = Instance.new("TextLabel")
	N[20].Name = "Titre"
	N[20].Size = UDim2.new(1, -110, 0, 26)
	N[20].Position = UDim2.new(0, 2, 0, 0)
	N[20].BackgroundTransparency = 1
	N[20].BorderSizePixel = 0
	N[20].Text = "EFFETS"
	N[20].Font = Enum.Font.LuckiestGuy
	N[20].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[20].TextSize = 21
	N[20].TextXAlignment = Enum.TextXAlignment.Left
	N[20].TextYAlignment = Enum.TextYAlignment.Center
	N[20].Parent = N[19]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[20] end
	N[21] = Instance.new("TextLabel")
	N[21].Name = "Valeur"
	N[21].Size = UDim2.new(0, 100, 0, 26)
	N[21].Position = UDim2.new(1, 0, 0, 0)
	N[21].AnchorPoint = Vector2.new(1, 0)
	N[21].BackgroundTransparency = 1
	N[21].BorderSizePixel = 0
	N[21].Text = "100 %"
	N[21].Font = Enum.Font.LuckiestGuy
	N[21].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[21].TextSize = 21
	N[21].TextXAlignment = Enum.TextXAlignment.Right
	N[21].TextYAlignment = Enum.TextYAlignment.Center
	N[21].Parent = N[19]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[21] end
	N[22] = Instance.new("ImageButton")
	N[22].Name = "MuteBtn"
	N[22].Size = UDim2.new(0, 52, 0, 52)
	N[22].Position = UDim2.new(0, 0, 0, 34)
	N[22].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[22].BorderSizePixel = 0
	N[22].Image = ""
	N[22].Parent = N[19]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[22] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[22] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 182, 96)), ColorSequenceKeypoint.new(1, Color3.fromRGB(206, 96, 24))}) m.Rotation = 90 m.Parent = N[22] end
	N[23] = Instance.new("Frame")
	N[23].Name = "Gloss"
	N[23].Size = UDim2.new(1, 0, 0.5, 0)
	N[23].Position = UDim2.new(0, 0, 0, 0)
	N[23].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[23].BorderSizePixel = 0
	N[23].Parent = N[22]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[23] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[23] end
	N[24] = Instance.new("ImageLabel")
	N[24].Name = "IcoOn"
	N[24].Size = UDim2.new(0.62, 0, 0.62, 0)
	N[24].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[24].AnchorPoint = Vector2.new(0.5, 0.5)
	N[24].BackgroundTransparency = 1
	N[24].BorderSizePixel = 0
	N[24].ZIndex = 2
	N[24].Image = "rbxassetid://126420099797067"
	N[24].ScaleType = Enum.ScaleType.Fit
	N[24].Parent = N[22]
	N[25] = Instance.new("ImageLabel")
	N[25].Name = "IcoOff"
	N[25].Size = UDim2.new(0.62, 0, 0.62, 0)
	N[25].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[25].AnchorPoint = Vector2.new(0.5, 0.5)
	N[25].BackgroundTransparency = 1
	N[25].BorderSizePixel = 0
	N[25].ZIndex = 2
	N[25].Image = "rbxassetid://78540890913606"
	N[25].ScaleType = Enum.ScaleType.Fit
	N[25].ImageTransparency = 1
	N[25].Parent = N[22]
	N[26] = Instance.new("Frame")
	N[26].Name = "Track"
	N[26].Size = UDim2.new(1, -66, 0, 18)
	N[26].Position = UDim2.new(0, 66, 0, 60)
	N[26].AnchorPoint = Vector2.new(0, 0.5)
	N[26].BackgroundColor3 = Color3.fromRGB(96, 62, 34)
	N[26].BorderSizePixel = 0
	N[26].Parent = N[19]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[26] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[26] end
	N[27] = Instance.new("Frame")
	N[27].Name = "Fill"
	N[27].Size = UDim2.new(1, 0, 1, 0)
	N[27].Position = UDim2.new(0, 0, 0.5, 0)
	N[27].AnchorPoint = Vector2.new(0, 0.5)
	N[27].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[27].BorderSizePixel = 0
	N[27].Parent = N[26]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[27] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 182, 96)), ColorSequenceKeypoint.new(1, Color3.fromRGB(206, 96, 24))}) m.Rotation = 90 m.Parent = N[27] end
	N[28] = Instance.new("Frame")
	N[28].Name = "Knob"
	N[28].Size = UDim2.new(0, 28, 0, 28)
	N[28].Position = UDim2.new(1, 0, 0.5, 0)
	N[28].AnchorPoint = Vector2.new(0.5, 0.5)
	N[28].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[28].BorderSizePixel = 0
	N[28].Parent = N[26]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[28] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[28] end
	N[29] = Instance.new("Frame")
	N[29].Name = "Sep"
	N[29].Size = UDim2.new(1, 0, 0, 2)
	N[29].Position = UDim2.new(0, 0, 0, 206)
	N[29].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	N[29].BackgroundTransparency = 0.55
	N[29].BorderSizePixel = 0
	N[29].Parent = N[8]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[29] end
	N[30] = Instance.new("Frame")
	N[30].Name = "EchangesBloc"
	N[30].Size = UDim2.new(1, 0, 0, 52)
	N[30].Position = UDim2.new(0, 0, 0, 218)
	N[30].BackgroundTransparency = 1
	N[30].BorderSizePixel = 0
	N[30].Parent = N[8]
	N[31] = Instance.new("ImageButton")
	N[31].Name = "TradeBtn"
	N[31].Size = UDim2.new(0, 52, 0, 52)
	N[31].Position = UDim2.new(0, 0, 0, 0)
	N[31].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[31].BorderSizePixel = 0
	N[31].Image = ""
	N[31].Parent = N[30]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[31] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[31] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 228, 223)), ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 132, 134))}) m.Rotation = 90 m.Parent = N[31] end
	N[32] = Instance.new("Frame")
	N[32].Name = "Gloss"
	N[32].Size = UDim2.new(1, 0, 0.5, 0)
	N[32].Position = UDim2.new(0, 0, 0, 0)
	N[32].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	N[32].BorderSizePixel = 0
	N[32].Parent = N[31]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 14) m.Parent = N[32] end
	do local m = Instance.new("UIGradient") m.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))}) m.Rotation = 90 m.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(1, 1)}) m.Parent = N[32] end
	N[33] = Instance.new("ImageLabel")
	N[33].Name = "Ico"
	N[33].Size = UDim2.new(0.66, 0, 0.66, 0)
	N[33].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[33].AnchorPoint = Vector2.new(0.5, 0.5)
	N[33].BackgroundTransparency = 1
	N[33].BorderSizePixel = 0
	N[33].ZIndex = 2
	N[33].Image = "rbxassetid://15403064919"
	N[33].ScaleType = Enum.ScaleType.Fit
	N[33].Parent = N[31]
	N[34] = Instance.new("Frame")
	N[34].Name = "Barre"
	N[34].Size = UDim2.new(0, 56, 0, 7)
	N[34].Position = UDim2.new(0.5, 0, 0.5, 0)
	N[34].AnchorPoint = Vector2.new(0.5, 0.5)
	N[34].Rotation = 45
	N[34].BackgroundColor3 = Color3.fromRGB(236, 112, 102)
	N[34].BorderSizePixel = 0
	N[34].Visible = false
	N[34].ZIndex = 3
	N[34].Parent = N[31]
	do local m = Instance.new("UICorner") m.CornerRadius = UDim.new(0, 1000) m.Parent = N[34] end
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 1.5 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Border m.Parent = N[34] end
	N[35] = Instance.new("TextLabel")
	N[35].Name = "Titre"
	N[35].Size = UDim2.new(1, -66, 1, 0)
	N[35].Position = UDim2.new(0, 66, 0, 0)
	N[35].BackgroundTransparency = 1
	N[35].BorderSizePixel = 0
	N[35].Text = "ÉCHANGE"
	N[35].Font = Enum.Font.LuckiestGuy
	N[35].TextColor3 = Color3.fromRGB(255, 255, 255)
	N[35].TextSize = 21
	N[35].TextXAlignment = Enum.TextXAlignment.Left
	N[35].TextYAlignment = Enum.TextYAlignment.Center
	N[35].Parent = N[30]
	do local m = Instance.new("UIStroke") m.Color = Color3.fromRGB(0, 0, 0) m.Thickness = 2 m.Transparency = 0 m.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual m.Parent = N[35] end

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
ctrl.Name = "SettingsController"
ctrl.Source = [==[
--[[ SettingsController — PARAMÈTRES (shell HyperUI SettingsGUI, DA « Verdure & rivière »).

	Trois réglages :
	  MUSIQUE  — curseur + bouton mute (SoundGroup MusicGroup)
	  EFFETS   — curseur + bouton mute (SoundGroup SfxGroup)
	  ÉCHANGE — bouton barrable (clé `EchangesOuverts`) : pictogramme du pack barré quand c'est coupé

	Persistance : le SERVEUR est propriétaire de la valeur (ServerScriptService.Reglages,
	attributs de `plr.Reglages`, proposés par ReglagesRemotes.Definir). Le client ne fait
	que PROPOSER : une clé absente de `Reglages.DEFS` est refusée en silence. Les trois
	clés d'ici y sont déjà (Musique, Sfx, EchangesOuverts) — rien à ajouter côté serveur.

	Ouvert par le bouton "Reglages" de la colonne SideMenu (signal Toggle, créé ici).

	Contrats de nommage avec le ui.json — piste : bloc > Track > Fill,Knob, bloc > Valeur
	(TextLabel), bloc > MuteBtn > IcoOn,IcoOff ; échange : bloc > TradeBtn > Ico,Barre.

	LE MUTE N'EST PAS UN RÉGLAGE À PART. Il n'y a pas de clé « MusiqueMuette » : couper
	le son, c'est mettre le volume à 0, et le bouton se souvient du volume d'avant pour
	le rendre au clic suivant. Une clé de plus aurait pu contredire le curseur (muet à
	100 %) et il aurait fallu décider qui gagne ; là, la question ne se pose pas.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local plr = Players.LocalPlayer
local gui = script.Parent
local root = gui:WaitForChild("Root")
local window = root:WaitForChild("Window")
local body = window:WaitForChild("Body")
window.Active = true  -- le panneau absorbe les clics (sinon ils passent au voile derrière → fermeture)
local scrim = root:WaitForChild("Scrim")
local closeBtn = window:WaitForChild("Close")

-- Le signal d'ouverture doit exister DÈS LA 1re frame : la colonne SideMenu fait
-- WaitForChild("Toggle", 15) et abandonne au-delà. On le crée donc en tout premier,
-- avant le routage audio / setup ; le handler est branché plus bas.
local toggle = gui:FindFirstChild("Toggle") or Instance.new("BindableEvent")
toggle.Name = "Toggle" ; toggle.Parent = gui
-- handler branché AVANT le setup audio (sinon un clic pendant la boucle
-- game:GetDescendants() ne trouve pas encore de handler et le bouton semble mort)
toggle.Event:Connect(function() gui.Enabled = not gui.Enabled end)

-- ===================== icônes =====================
-- LE CONTROLEUR NE CHARGE PLUS AUCUNE IMAGE. Les deux pictogrammes de chaque
-- bouton mute (SoundOn / SoundOff) et la croix (Deny) sont poses dans la ScreenGui
-- par le ui.json, donc charges une fois a l'ouverture ; ici on ne bascule que leur
-- `Visible`. Avant, on ecrivait `.Image` sur un seul ImageLabel a chaque clic :
-- Roblox devait aller chercher le nouvel asset et on voyait l'icone disparaitre
-- avant que l'autre apparaisse. Un pictogramme d'ETAT se pre-charge, il ne se pose
-- pas au clic.
-- On joue sur la TRANSPARENCE, pas sur `Visible`. Un ImageLabel invisible n'est pas
-- rendu : sa texture sort de la memoire video et il refallait 2 frames pour la
-- remettre a chaque bascule (mesure en jeu : 29 ms). A transparence 1, les deux
-- pictogrammes restent rendus, donc le passage est instantane.
local function basculerIcone(bouton, actif)
	local on, off = bouton:FindFirstChild("IcoOn"), bouton:FindFirstChild("IcoOff")
	if on then on.ImageTransparency = actif and 0 or 1 end
	if off then off.ImageTransparency = actif and 1 or 0 end
end

-- ROBLOX NE CHARGE PAS L'IMAGE D'UN IMAGELABEL INVISIBLE. Verifie en jeu :
-- IcoOff.IsLoaded valait false a l'ouverture, donc le PREMIER clic sur un bouton
-- mute attendait encore le telechargement et clignotait quand meme. On precharge
-- donc tout ce que la ScreenGui porte comme image. PreloadAsync BLOQUE : il part
-- dans son propre thread, sinon il retarderait l'ouverture de l'ecran.
task.spawn(function()
	local ContentProvider = game:GetService("ContentProvider")
	local aCharger = {}
	for _, d in ipairs(gui:GetDescendants()) do
		if d:IsA("ImageLabel") and d.Image ~= "" then table.insert(aCharger, d) end
	end
	if #aCharger > 0 then pcall(function() ContentProvider:PreloadAsync(aCharger) end) end
end)

-- Couleurs de la DA « Verdure & rivière » recopiées de theme.json : un interrupteur
-- change d'état à l'exécution, donc ses couleurs ne peuvent pas vivre uniquement
-- dans le JSON. Les garder synchrones avec .claude/skills/hyperui/theme.json.
local TEINTES = {
	teal       = Color3.fromRGB(72, 199, 196),
	tealBright = Color3.fromRGB(124, 228, 223),
	tealDeep    = Color3.fromRGB(26, 132, 134),
	well        = Color3.fromRGB(96, 62, 34),
	surfaceEdge = Color3.fromRGB(112, 74, 42),
	white       = Color3.fromRGB(255, 255, 255),
	labelMuted  = Color3.fromRGB(214, 190, 160),
	panelEdge   = Color3.fromRGB(0, 0, 0),
}

-- ===================== mixeur audio =====================
local function ensureGroup(name)
	local g = SoundService:FindFirstChild(name)
	if not g then g = Instance.new("SoundGroup") ; g.Name = name ; g.Volume = 1 ; g.Parent = SoundService end
	return g
end
local musicGroup = ensureGroup("MusicGroup")
local sfxGroup = ensureGroup("SfxGroup")

-- Tout Sound qui naît sans groupe part dans les EFFETS — y compris ce qui boucle.
--
-- La règle d'avant classait sur `Looped` (bouclé = musique). Or les sons de
-- personnage que Roblox crée lui-même (RbxCharacterSounds) sont bouclés pour
-- quatre d'entre eux : Running, Climbing, Swimming, FreeFalling. Ils partaient
-- donc dans la MUSIQUE, et le curseur « Effets » ne les touchait pas : baisser
-- les effets rendait le saut presque inaudible pendant que le bruit de pas —
-- celui qu'on entend en traversant la rivière — restait à plein volume.
--
-- La musique, elle, se NOMME : AmbianceMusique et BossCinema s'assignent
-- MusicGroup avant de se parenter. C'est toute la musique du jeu. Une nouvelle
-- piste qui oublierait de le faire finirait dans les effets — c'est le bon sens
-- de la panne : un morceau mal rangé s'entend tout de suite, un bruitage qui
-- échappe au curseur ne se remarque qu'en playtest.
local function route(s)
	if not s:IsA("Sound") then return end
	if s.SoundGroup ~= nil then return end
	s.SoundGroup = sfxGroup
end
for _, d in ipairs(game:GetDescendants()) do route(d) end
game.DescendantAdded:Connect(route)

-- ===================== état serveur =====================
local dossierReglages, evDefinir
local function pousser(cle, valeur) if evDefinir then evDefinir:FireServer(cle, valeur) end end
local function valeurServeur(cle)
	local v = dossierReglages and dossierReglages:GetAttribute(cle)
	return (typeof(v) == "number") and math.clamp(v, 0, 1) or 1
end
-- `or defaut` serait un piège pour un booléen : false est une valeur valide, pas
-- une absence. On teste donc le type, comme le fait Reglages.lire côté serveur.
local function valeurBool(cle, defaut)
	local v = dossierReglages and dossierReglages:GetAttribute(cle)
	if typeof(v) == "boolean" then return v end
	return defaut
end

-- ===================== curseur =====================
-- Rend `set` (poser une valeur sans prévenir personne) et `get` (la lire) : le
-- bouton mute a besoin des deux, il n'est pas maître de la valeur.
local function wireSlider(bloc, onChange)
	local track = bloc:WaitForChild("Track")
	local fill = track:WaitForChild("Fill")
	local knob = track:WaitForChild("Knob")
	local valeur = bloc:WaitForChild("Valeur")
	track.Active = true ; knob.Active = true
	local value, dragging = 1, false
	local function render()
		fill.Size = UDim2.new(value, 0, 1, 0)
		knob.Position = UDim2.new(value, 0, 0.5, 0)
		valeur.Text = ("%d %%"):format(math.floor(value * 100 + 0.5))
	end
	local function valueAt(x)
		local w = track.AbsoluteSize.X
		if w <= 0 then return value end
		return math.clamp((x - track.AbsolutePosition.X) / w, 0, 1)
	end
	local function isPtr(t) return t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch end
	local function begin(input)
		if not isPtr(input.UserInputType) then return end
		dragging = true ; value = valueAt(input.Position.X) ; render() ; onChange(value, false)
	end
	track.InputBegan:Connect(begin)
	knob.InputBegan:Connect(begin)
	UserInputService.InputChanged:Connect(function(input)
		if not dragging then return end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
		value = valueAt(input.Position.X) ; render() ; onChange(value, false)
	end)
	UserInputService.InputEnded:Connect(function(input)
		if dragging and isPtr(input.UserInputType) then dragging = false ; onChange(value, true) end
	end)
	return {
		set = function(v) value = math.clamp(v, 0, 1) ; render() end,
		get = function() return value end,
	}
end

-- ===================== bouton barrable =====================
-- Les invitations d'echange ne sont plus un libelle + un interrupteur mais UN bouton :
-- le pictogramme d'echange, barre d'un trait rouge quand c'est coupe. Le bouton porte
-- donc l'etat et l'action, comme les boutons mute au-dessus.
--
-- Le degrade teal vit dans le ui.json ; a l'etat coupe on l'eteint (`Enabled`) et on
-- repeint le fond en creux. On ne le detruit pas : basculer cent fois ne doit pas
-- creer cent instances.
local TWEEN_BARRE = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function wireBoutonBarre(bloc, onChange)
	local btn = bloc:WaitForChild("TradeBtn")
	local ico = btn:WaitForChild("Ico")
	local barre = btn:WaitForChild("Barre")
	local titre = bloc:FindFirstChild("Titre")
	local stroke = btn:FindFirstChildOfClass("UIStroke")
	local grad = btn:FindFirstChildOfClass("UIGradient")

	local state = false
	local function render()
		if grad then grad.Enabled = state end
		btn.BackgroundColor3 = state and TEINTES.white or TEINTES.well
		if stroke then stroke.Color = TEINTES.panelEdge end
		-- Coupe : la barre rouge apparait et le libelle passe en gris chaud.
		--
		-- PAS de TextTransparency et PAS d'ImageTransparency ici. Le libelle porte un
		-- UIStroke noir, qui a SA propre transparence : effacer le remplissage laissait
		-- un mot creux, cerne de noir et vide dedans. Et un pictogramme a moitie efface
		-- sur le brun du bouton devenait une tache illisible. On change donc la COULEUR,
		-- pas l'opacite : le glyphe reste net, il est juste eteint.
		barre.Visible = not state
		barre.Size = UDim2.new(0, state and 0 or 56, 0, 7)
		if titre then titre.TextColor3 = state and TEINTES.white or TEINTES.labelMuted end
	end

	btn.MouseButton1Click:Connect(function()
		state = not state
		render()
		onChange(state)
	 end)

	return function(v)
		state = v and true or false
		render()
	end
end

-- ===================== les deux pistes =====================
-- Il y avait ici une 3e piste, le curseur « Chance » (rangee LuckRow), sans groupe
-- audio : elle ne pilotait qu'une cle de persistance serveur. Cette cle est
-- supprimee (GDD v1.4 §3.12) et le palier actif la remplace ; le curseur est parti
-- avec elle. Ne pas le rebrancher : `Reglages.DEFS` ne connait plus la cle, donc
-- `M.definir` la refuserait et le curseur mentirait au joueur.
local PISTES = {
	{ cle = "Musique", bloc = "MusiqueBloc", groupe = musicGroup },
	{ cle = "Sfx",     bloc = "EffetsBloc",  groupe = sfxGroup },
}

for _, piste in ipairs(PISTES) do
	local bloc = body:WaitForChild(piste.bloc)
	piste.muteBtn = bloc:WaitForChild("MuteBtn")

	local function peindreIcone(v)
		basculerIcone(piste.muteBtn, v > 0)
	end

	-- `avant` = le volume d'où l'on revient. Il ne descend jamais à 0, sinon le
	-- clic de démute rendrait le silence : un joueur qui traîne le curseur à 0
	-- puis appuie sur le pictogramme veut ré-entendre quelque chose.
	piste.avant = 1

	piste.curseur = wireSlider(bloc, function(v, definitif)
		if piste.groupe then piste.groupe.Volume = v end
		if v > 0 then piste.avant = v end
		peindreIcone(v)
		if definitif then pousser(piste.cle, v) end
	end)

	piste.muteBtn.MouseButton1Click:Connect(function()
		local v = piste.curseur.get() > 0 and 0 or piste.avant
		piste.curseur.set(v)
		if piste.groupe then piste.groupe.Volume = v end
		peindreIcone(v)
		pousser(piste.cle, v)
	end)

	local v0 = valeurServeur(piste.cle)
	if piste.groupe then piste.groupe.Volume = v0 end
	if v0 > 0 then piste.avant = v0 end
	piste.curseur.set(v0)
	peindreIcone(v0)
end

-- ===================== l'interrupteur d'échange =====================
-- `EchangesOuverts` était déjà dans Reglages.DEFS, déjà persistée, et coupait
-- vraiment les invitations côté TradeServer — mais aucune interface ne permettait
-- de la régler. C'est le seul réglage non audio qui reste ici : le confort visuel
-- (particules, qualité, masquage) est géré ailleurs.
local INTERRUPTEURS = {
	{ cle = "EchangesOuverts", bloc = "EchangesBloc", defaut = true },
}
for _, inter in ipairs(INTERRUPTEURS) do
	inter.set = wireBoutonBarre(body:WaitForChild(inter.bloc), function(v) pousser(inter.cle, v) end)
	inter.set(valeurBool(inter.cle, inter.defaut))
end

-- ===================== recalage sur le serveur =====================
local function recaler(cle)
	for _, piste in ipairs(PISTES) do
		if piste.cle == cle then
			local v = valeurServeur(cle)
			if piste.groupe then piste.groupe.Volume = v end
			if v > 0 then piste.avant = v end
			piste.curseur.set(v)
			basculerIcone(piste.muteBtn, v > 0)
		end
	end
	for _, inter in ipairs(INTERRUPTEURS) do
		if inter.cle == cle then inter.set(valeurBool(cle, inter.defaut)) end
	end
end
task.spawn(function()
	local d = ReplicatedStorage:WaitForChild("ReglagesRemotes", 30)
	evDefinir = d and d:WaitForChild("Definir", 10) or nil
	dossierReglages = plr:WaitForChild("Reglages", 30)
	if not dossierReglages then
		warn("[Reglages] dossier serveur absent - les réglages ne seront pas mémorisés.")
		return
	end
	for _, piste in ipairs(PISTES) do recaler(piste.cle) end
	for _, inter in ipairs(INTERRUPTEURS) do recaler(inter.cle) end
	dossierReglages.AttributeChanged:Connect(recaler)
end)

-- ===================== ouverture / fermeture =====================
local function fermer() gui.Enabled = false end
closeBtn.MouseButton1Click:Connect(fermer)
-- Le scrim reçoit aussi les clics qui TRAVERSENT la fenêtre (Active n'arrête pas
-- les événements de bouton) : ne fermer que si le clic est réellement hors d'elle.
-- La marge de 30 px couvre le titre et la croix, qui DÉBORDENT du panneau : sans
-- elle, un clic sur la croix comptait comme un clic dehors.
scrim.MouseButton1Click:Connect(function()
	local m = UserInputService:GetMouseLocation() - game:GetService("GuiService"):GetGuiInset()
	local a, s = window.AbsolutePosition, window.AbsoluteSize
	local marge = 30
	if m.X < a.X - marge or m.X > a.X + s.X + marge or m.Y < a.Y - marge or m.Y > a.Y + s.Y then fermer() end
end)

-- ===================== pas de bouton « quitter le jeu » =====================
--[[ Il y en avait un ici. Il appelait `Kick`, et c'est par lui que des joueurs se
	sont retrouves deconnectes sans l'avoir voulu — parfois pour avoir simplement
	ouvert les Reglages.

	On quitte le jeu par le bouton natif de Roblox, comme dans n'importe quel autre
	jeu. Ne PAS reintroduire de depart maison ici : Roblox ne laisse pas intercepter
	son propre « Leave », donc un bouton de plus n'apporte rien qu'un risque de
	deconnexion accidentelle. ]]
]==]
ctrl.Parent = gui

gui.Parent = CONFIG.PARENT
print(("[HyperUI] %s construit : %d instances GUI"):format(GUI_NAME, 35))
