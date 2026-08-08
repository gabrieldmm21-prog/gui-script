-- ============================================================
-- LOJA GAMEPASSES - Script de Command Bar (Roblox)
-- Cole no Command Bar do Studio e pressione Enter
-- Apenas GUI visual, sem scripts funcionais
-- ============================================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Remove instância anterior se existir
if PlayerGui:FindFirstChild("LojaGamepasses") then
	PlayerGui:FindFirstChild("LojaGamepasses"):Destroy()
end

-- ============================================================
-- SCREENGUI PRINCIPAL
-- ============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LojaGamepasses"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

-- ============================================================
-- FUNDO ESCURO (OVERLAY)
-- ============================================================
local Overlay = Instance.new("Frame")
Overlay.Name = "Overlay"
Overlay.Size = UDim2.new(1, 0, 1, 0)
Overlay.Position = UDim2.new(0, 0, 0, 0)
Overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Overlay.BackgroundTransparency = 0.4
Overlay.BorderSizePixel = 0
Overlay.ZIndex = 1
Overlay.Parent = ScreenGui

-- ============================================================
-- JANELA PRINCIPAL
-- ============================================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 980, 0, 620)
MainFrame.Position = UDim2.new(0.5, -490, 0.5, -310)
MainFrame.BackgroundColor3 = Color3.fromRGB(8, 6, 18)
MainFrame.BorderSizePixel = 0
MainFrame.ZIndex = 2
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

-- Borda dourada
local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(160, 120, 40)
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

-- Gradiente de fundo
local MainGrad = Instance.new("UIGradient")
MainGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 8, 30)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(18, 10, 40)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 5, 20)),
})
MainGrad.Rotation = 135
MainGrad.Parent = MainFrame

-- ============================================================
-- BARRA DE TOPO
-- ============================================================
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 50)
TopBar.Position = UDim2.new(0, 0, 0, 0)
TopBar.BackgroundColor3 = Color3.fromRGB(5, 3, 15)
TopBar.BorderSizePixel = 0
TopBar.ZIndex = 3
TopBar.Parent = MainFrame

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 12)
TopCorner.Parent = TopBar

-- Moedas (canto superior direito)
local CoinFrame = Instance.new("Frame")
CoinFrame.Name = "CoinFrame"
CoinFrame.Size = UDim2.new(0, 110, 0, 34)
CoinFrame.Position = UDim2.new(1, -160, 0.5, -17)
CoinFrame.BackgroundColor3 = Color3.fromRGB(20, 15, 40)
CoinFrame.BorderSizePixel = 0
CoinFrame.ZIndex = 4
CoinFrame.Parent = TopBar

local CoinCorner = Instance.new("UICorner")
CoinCorner.CornerRadius = UDim.new(0, 8)
CoinCorner.Parent = CoinFrame

local CoinStroke = Instance.new("UIStroke")
CoinStroke.Color = Color3.fromRGB(100, 80, 20)
CoinStroke.Thickness = 1
CoinStroke.Parent = CoinFrame

local CoinIcon = Instance.new("TextLabel")
CoinIcon.Size = UDim2.new(0, 28, 1, 0)
CoinIcon.Position = UDim2.new(0, 4, 0, 0)
CoinIcon.BackgroundTransparency = 1
CoinIcon.Text = "🪙"
CoinIcon.TextSize = 18
CoinIcon.ZIndex = 5
CoinIcon.Parent = CoinFrame

local CoinAmount = Instance.new("TextLabel")
CoinAmount.Size = UDim2.new(1, -36, 1, 0)
CoinAmount.Position = UDim2.new(0, 32, 0, 0)
CoinAmount.BackgroundTransparency = 1
CoinAmount.Text = "1,250"
CoinAmount.TextColor3 = Color3.fromRGB(255, 220, 80)
CoinAmount.TextSize = 16
CoinAmount.Font = Enum.Font.GothamBold
CoinAmount.TextXAlignment = Enum.TextXAlignment.Left
CoinAmount.ZIndex = 5
CoinAmount.Parent = CoinFrame

-- Botão fechar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Size = UDim2.new(0, 36, 0, 36)
CloseBtn.Position = UDim2.new(1, -46, 0.5, -18)
CloseBtn.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(220, 100, 100)
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.ZIndex = 4
CloseBtn.Parent = TopBar

local CloseBtnCorner = Instance.new("UICorner")
CloseBtnCorner.CornerRadius = UDim.new(0, 6)
CloseBtnCorner.Parent = CloseBtn

-- ============================================================
-- SIDEBAR ESQUERDA
-- ============================================================
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 190, 1, -50)
Sidebar.Position = UDim2.new(0, 0, 0, 50)
Sidebar.BackgroundColor3 = Color3.fromRGB(6, 4, 16)
Sidebar.BorderSizePixel = 0
Sidebar.ZIndex = 3
Sidebar.Parent = MainFrame

-- Logo / Título da sidebar
local LogoFrame = Instance.new("Frame")
LogoFrame.Size = UDim2.new(1, 0, 0, 80)
LogoFrame.BackgroundTransparency = 1
LogoFrame.ZIndex = 4
LogoFrame.Parent = Sidebar

local LockIcon = Instance.new("TextLabel")
LockIcon.Size = UDim2.new(0, 40, 0, 40)
LockIcon.Position = UDim2.new(0, 10, 0, 10)
LockIcon.BackgroundColor3 = Color3.fromRGB(30, 20, 60)
LockIcon.Text = "🔓"
LockIcon.TextSize = 22
LockIcon.ZIndex = 5
LockIcon.Parent = LogoFrame

local LockCorner = Instance.new("UICorner")
LockCorner.CornerRadius = UDim.new(0, 6)
LockCorner.Parent = LockIcon

local LogoTitle = Instance.new("TextLabel")
LogoTitle.Size = UDim2.new(1, -60, 0, 26)
LogoTitle.Position = UDim2.new(0, 58, 0, 10)
LogoTitle.BackgroundTransparency = 1
LogoTitle.Text = "LOJA"
LogoTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
LogoTitle.TextSize = 20
LogoTitle.Font = Enum.Font.GothamBlack
LogoTitle.TextXAlignment = Enum.TextXAlignment.Left
LogoTitle.ZIndex = 5
LogoTitle.Parent = LogoFrame

local LogoSub = Instance.new("TextLabel")
LogoSub.Size = UDim2.new(1, -60, 0, 18)
LogoSub.Position = UDim2.new(0, 58, 0, 36)
LogoSub.BackgroundTransparency = 1
LogoSub.Text = "GAMEPASSES"
LogoSub.TextColor3 = Color3.fromRGB(220, 160, 40)
LogoSub.TextSize = 11
LogoSub.Font = Enum.Font.GothamBold
LogoSub.TextXAlignment = Enum.TextXAlignment.Left
LogoSub.ZIndex = 5
LogoSub.Parent = LogoFrame

-- Separador
local Sep = Instance.new("Frame")
Sep.Size = UDim2.new(0.85, 0, 0, 1)
Sep.Position = UDim2.new(0.075, 0, 0, 80)
Sep.BackgroundColor3 = Color3.fromRGB(60, 40, 100)
Sep.BorderSizePixel = 0
Sep.ZIndex = 4
Sep.Parent = Sidebar

-- Menu items da sidebar
local menuItems = {
	{ icon = "🏷️", label = "GAMEPASSES", active = true },
	{ icon = "🐉", label = "PASSES DE\nDRAGÃO", active = false },
	{ icon = "🪙", label = "MOEDAS", active = false },
	{ icon = "⚡", label = "BOOSTS", active = false },
	{ icon = "🧰", label = "ITENS", active = false },
	{ icon = "🎁", label = "CÓDIGOS", active = false },
}

for i, item in ipairs(menuItems) do
	local MenuBtn = Instance.new("TextButton")
	MenuBtn.Name = "Menu_" .. item.label
	MenuBtn.Size = UDim2.new(1, -10, 0, 50)
	MenuBtn.Position = UDim2.new(0, 5, 0, 88 + (i - 1) * 55)
	MenuBtn.BackgroundColor3 = item.active and Color3.fromRGB(35, 22, 70) or Color3.fromRGB(0, 0, 0)
	MenuBtn.BackgroundTransparency = item.active and 0 or 1
	MenuBtn.BorderSizePixel = 0
	MenuBtn.AutoButtonColor = false
	MenuBtn.ZIndex = 4
	MenuBtn.Parent = Sidebar

	local MenuCorner = Instance.new("UICorner")
	MenuCorner.CornerRadius = UDim.new(0, 8)
	MenuCorner.Parent = MenuBtn

	if item.active then
		local MenuStroke = Instance.new("UIStroke")
		MenuStroke.Color = Color3.fromRGB(180, 130, 40)
		MenuStroke.Thickness = 1.5
		MenuStroke.Parent = MenuBtn
	end

	local MenuIcon = Instance.new("TextLabel")
	MenuIcon.Size = UDim2.new(0, 34, 1, 0)
	MenuIcon.Position = UDim2.new(0, 8, 0, 0)
	MenuIcon.BackgroundTransparency = 1
	MenuIcon.Text = item.icon
	MenuIcon.TextSize = 20
	MenuIcon.ZIndex = 5
	MenuIcon.Parent = MenuBtn

	local MenuLabel = Instance.new("TextLabel")
	MenuLabel.Size = UDim2.new(1, -50, 1, 0)
	MenuLabel.Position = UDim2.new(0, 46, 0, 0)
	MenuLabel.BackgroundTransparency = 1
	MenuLabel.Text = item.label
	MenuLabel.TextColor3 = item.active and Color3.fromRGB(255, 200, 60) or Color3.fromRGB(180, 160, 200)
	MenuLabel.TextSize = 12
	MenuLabel.Font = item.active and Enum.Font.GothamBold or Enum.Font.Gotham
	MenuLabel.TextXAlignment = Enum.TextXAlignment.Left
	MenuLabel.ZIndex = 5
	MenuLabel.Parent = MenuBtn
end

-- Botão PRESENTEAR
local GiftFrame = Instance.new("Frame")
GiftFrame.Size = UDim2.new(1, -10, 0, 80)
GiftFrame.Position = UDim2.new(0, 5, 1, -90)
GiftFrame.BackgroundColor3 = Color3.fromRGB(25, 18, 55)
GiftFrame.BorderSizePixel = 0
GiftFrame.ZIndex = 4
GiftFrame.Parent = Sidebar

local GiftCorner = Instance.new("UICorner")
GiftCorner.CornerRadius = UDim.new(0, 8)
GiftCorner.Parent = GiftFrame

local GiftStroke = Instance.new("UIStroke")
GiftStroke.Color = Color3.fromRGB(80, 60, 120)
GiftStroke.Thickness = 1
GiftStroke.Parent = GiftFrame

local GiftBtn = Instance.new("TextButton")
GiftBtn.Size = UDim2.new(0.85, 0, 0, 34)
GiftBtn.Position = UDim2.new(0.075, 0, 0, 6)
GiftBtn.BackgroundColor3 = Color3.fromRGB(40, 28, 80)
GiftBtn.Text = "🎁  PRESENTEAR"
GiftBtn.TextColor3 = Color3.fromRGB(220, 200, 255)
GiftBtn.TextSize = 13
GiftBtn.Font = Enum.Font.GothamBold
GiftBtn.BorderSizePixel = 0
GiftBtn.ZIndex = 5
GiftBtn.Parent = GiftFrame

local GiftBtnCorner = Instance.new("UICorner")
GiftBtnCorner.CornerRadius = UDim.new(0, 6)
GiftBtnCorner.Parent = GiftBtn

local GiftSubtext = Instance.new("TextLabel")
GiftSubtext.Size = UDim2.new(1, 0, 0, 30)
GiftSubtext.Position = UDim2.new(0, 0, 0, 44)
GiftSubtext.BackgroundTransparency = 1
GiftSubtext.Text = "Envie Gamepasses\npara seus amigos!"
GiftSubtext.TextColor3 = Color3.fromRGB(140, 120, 180)
GiftSubtext.TextSize = 11
GiftSubtext.Font = Enum.Font.Gotham
GiftSubtext.ZIndex = 5
GiftSubtext.Parent = GiftFrame

-- ============================================================
-- ÁREA DE CONTEÚDO PRINCIPAL
-- ============================================================
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -195, 1, -55)
Content.Position = UDim2.new(0, 193, 0, 53)
Content.BackgroundTransparency = 1
Content.ZIndex = 3
Content.Parent = MainFrame

-- Título principal
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 30)
TitleLabel.Position = UDim2.new(0, 0, 0, 10)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "— LIBERE TODO O PODER DO SEU DRAGÃO —"
TitleLabel.TextColor3 = Color3.fromRGB(255, 240, 200)
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.ZIndex = 4
TitleLabel.Parent = Content

local SubTitle = Instance.new("TextLabel")
SubTitle.Size = UDim2.new(1, 0, 0, 20)
SubTitle.Position = UDim2.new(0, 0, 0, 42)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "✦ Adquira Gamepasses e tenha vantagens exclusivas! ✦"
SubTitle.TextColor3 = Color3.fromRGB(180, 150, 220)
SubTitle.TextSize = 12
SubTitle.Font = Enum.Font.GothamMedium
SubTitle.ZIndex = 4
SubTitle.Parent = Content

-- ============================================================
-- CARDS DE GAMEPASSES
-- ============================================================
local cardsData = {
	{
		name = "VIP",
		badge = "BEST SELLER",
		badgeColor = Color3.fromRGB(200, 150, 20),
		icon = "👑",
		iconColor = Color3.fromRGB(255, 190, 40),
		nameColor = Color3.fromRGB(255, 200, 50),
		features = { "1.5x Moedas", "Acesso ao Chat VIP", "Tag VIP no chat", "+10% de EXP" },
		price = "399",
		glowColor = Color3.fromRGB(180, 130, 20),
		bgColor = Color3.fromRGB(30, 22, 8),
	},
	{
		name = "VOO\nRÁPIDO",
		badge = "",
		icon = "🐲",
		iconColor = Color3.fromRGB(60, 160, 255),
		nameColor = Color3.fromRGB(100, 200, 255),
		features = { "Voe 50% mais rápido", "Mais agilidade", "Melhor para exploração" },
		price = "249",
		glowColor = Color3.fromRGB(20, 80, 180),
		bgColor = Color3.fromRGB(8, 18, 38),
	},
	{
		name = "CHOCADEIRA\nÉPICA",
		badge = "POPULAR",
		badgeColor = Color3.fromRGB(100, 50, 180),
		icon = "🥚",
		iconColor = Color3.fromRGB(160, 80, 220),
		nameColor = Color3.fromRGB(200, 140, 255),
		features = { "Ovos épicos mais rápidos", "+20% de chance", "Fila de chocar reduzida" },
		price = "349",
		glowColor = Color3.fromRGB(120, 40, 200),
		bgColor = Color3.fromRGB(18, 8, 38),
	},
	{
		name = "MAIS\nMOEDAS",
		badge = "",
		icon = "💰",
		iconColor = Color3.fromRGB(60, 180, 60),
		nameColor = Color3.fromRGB(100, 220, 80),
		features = { "2x mais moedas", "Bônus em missões", "Mais ouro em baús" },
		price = "299",
		glowColor = Color3.fromRGB(30, 140, 30),
		bgColor = Color3.fromRGB(8, 22, 8),
	},
	{
		name = "FORÇA\nDO DRAGÃO",
		badge = "",
		icon = "🔴",
		iconColor = Color3.fromRGB(220, 60, 40),
		nameColor = Color3.fromRGB(255, 100, 60),
		features = { "+20% de dano", "Mais força em ataques", "Ideal para batalhas" },
		price = "399",
		glowColor = Color3.fromRGB(180, 40, 20),
		bgColor = Color3.fromRGB(28, 6, 4),
	},
}

local cardW = 138
local cardStartX = 4

for i, card in ipairs(cardsData) do
	local CardFrame = Instance.new("Frame")
	CardFrame.Name = "Card_" .. i
	CardFrame.Size = UDim2.new(0, cardW, 0, 310)
	CardFrame.Position = UDim2.new(0, cardStartX + (i - 1) * (cardW + 10), 0, 68)
	CardFrame.BackgroundColor3 = card.bgColor
	CardFrame.BorderSizePixel = 0
	CardFrame.ZIndex = 4
	CardFrame.Parent = Content

	local CardCorner = Instance.new("UICorner")
	CardCorner.CornerRadius = UDim.new(0, 10)
	CardCorner.Parent = CardFrame

	local CardStroke = Instance.new("UIStroke")
	CardStroke.Color = card.glowColor
	CardStroke.Thickness = 2
	CardStroke.Parent = CardFrame

	-- Badge (BEST SELLER / POPULAR)
	if card.badge and card.badge ~= "" then
		local Badge = Instance.new("Frame")
		Badge.Size = UDim2.new(1, 0, 0, 22)
		Badge.Position = UDim2.new(0, 0, 0, -22)
		Badge.BackgroundColor3 = card.badgeColor or Color3.fromRGB(100, 80, 20)
		Badge.BorderSizePixel = 0
		Badge.ZIndex = 6
		Badge.Parent = CardFrame

		local BadgeCorner = Instance.new("UICorner")
		BadgeCorner.CornerRadius = UDim.new(0, 6)
		BadgeCorner.Parent = Badge

		local BadgeText = Instance.new("TextLabel")
		BadgeText.Size = UDim2.new(1, 0, 1, 0)
		BadgeText.BackgroundTransparency = 1
		BadgeText.Text = card.badge
		BadgeText.TextColor3 = Color3.fromRGB(255, 255, 255)
		BadgeText.TextSize = 11
		BadgeText.Font = Enum.Font.GothamBold
		BadgeText.ZIndex = 7
		BadgeText.Parent = Badge
	end

	-- Ícone circular
	local IconCircle = Instance.new("Frame")
	IconCircle.Size = UDim2.new(0, 70, 0, 70)
	IconCircle.Position = UDim2.new(0.5, -35, 0, 16)
	IconCircle.BackgroundColor3 = card.glowColor
	IconCircle.BorderSizePixel = 0
	IconCircle.ZIndex = 5
	IconCircle.Parent = CardFrame

	local IconCircleCorner = Instance.new("UICorner")
	IconCircleCorner.CornerRadius = UDim.new(0.5, 0)
	IconCircleCorner.Parent = IconCircle

	local IconGrad = Instance.new("UIGradient")
	IconGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(
			math.min(card.glowColor.R * 255 + 60, 255),
			math.min(card.glowColor.G * 255 + 60, 255),
			math.min(card.glowColor.B * 255 + 60, 255)
		)),
		ColorSequenceKeypoint.new(1, card.glowColor),
	})
	IconGrad.Rotation = 135
	IconGrad.Parent = IconCircle

	local IconLabel = Instance.new("TextLabel")
	IconLabel.Size = UDim2.new(1, 0, 1, 0)
	IconLabel.BackgroundTransparency = 1
	IconLabel.Text = card.icon
	IconLabel.TextSize = 32
	IconLabel.ZIndex = 6
	IconLabel.Parent = IconCircle

	-- Nome do gamepass
	local CardName = Instance.new("TextLabel")
	CardName.Size = UDim2.new(1, -8, 0, 50)
	CardName.Position = UDim2.new(0, 4, 0, 92)
	CardName.BackgroundTransparency = 1
	CardName.Text = card.name
	CardName.TextColor3 = card.nameColor
	CardName.TextSize = 15
	CardName.Font = Enum.Font.GothamBlack
	CardName.ZIndex = 5
	CardName.Parent = CardFrame

	-- Linha separadora
	local CardSep = Instance.new("Frame")
	CardSep.Size = UDim2.new(0.8, 0, 0, 1)
	CardSep.Position = UDim2.new(0.1, 0, 0, 148)
	CardSep.BackgroundColor3 = card.glowColor
	CardSep.BorderSizePixel = 0
	CardSep.ZIndex = 5
	CardSep.Parent = CardFrame

	-- Features
	for fi, feat in ipairs(card.features) do
		local FeatLabel = Instance.new("TextLabel")
		FeatLabel.Size = UDim2.new(1, -12, 0, 22)
		FeatLabel.Position = UDim2.new(0, 6, 0, 154 + (fi - 1) * 23)
		FeatLabel.BackgroundTransparency = 1
		FeatLabel.Text = "+ " .. feat
		FeatLabel.TextColor3 = Color3.fromRGB(200, 190, 220)
		FeatLabel.TextSize = 10
		FeatLabel.Font = Enum.Font.Gotham
		FeatLabel.TextXAlignment = Enum.TextXAlignment.Left
		FeatLabel.ZIndex = 5
		FeatLabel.Parent = CardFrame
	end

	-- Botão de preço
	local PriceBtn = Instance.new("TextButton")
	PriceBtn.Size = UDim2.new(1, -16, 0, 38)
	PriceBtn.Position = UDim2.new(0, 8, 1, -46)
	PriceBtn.BackgroundColor3 = Color3.fromRGB(30, 130, 40)
	PriceBtn.Text = "🪙  " .. card.price
	PriceBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	PriceBtn.TextSize = 15
	PriceBtn.Font = Enum.Font.GothamBold
	PriceBtn.BorderSizePixel = 0
	PriceBtn.ZIndex = 5
	PriceBtn.Parent = CardFrame

	local PriceBtnCorner = Instance.new("UICorner")
	PriceBtnCorner.CornerRadius = UDim.new(0, 8)
	PriceBtnCorner.Parent = PriceBtn

	local PriceGrad = Instance.new("UIGradient")
	PriceGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 180, 60)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 110, 30)),
	})
	PriceGrad.Rotation = 90
	PriceGrad.Parent = PriceBtn
end

-- ============================================================
-- BANNER PASSE SUPREMO
-- ============================================================
local SupremoBanner = Instance.new("Frame")
SupremoBanner.Name = "SupremoBanner"
SupremoBanner.Size = UDim2.new(1, -8, 0, 120)
SupremoBanner.Position = UDim2.new(0, 4, 1, -128)
SupremoBanner.BackgroundColor3 = Color3.fromRGB(15, 8, 40)
SupremoBanner.BorderSizePixel = 0
SupremoBanner.ZIndex = 4
SupremoBanner.Parent = Content

local SupremoCorner = Instance.new("UICorner")
SupremoCorner.CornerRadius = UDim.new(0, 10)
SupremoCorner.Parent = SupremoBanner

local SupremoStroke = Instance.new("UIStroke")
SupremoStroke.Color = Color3.fromRGB(160, 120, 30)
SupremoStroke.Thickness = 2
SupremoStroke.Parent = SupremoBanner

local SupremoGrad = Instance.new("UIGradient")
SupremoGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 10, 70)),
	ColorSequenceKeypoint.new(0.6, Color3.fromRGB(15, 8, 45)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 20, 10)),
})
SupremoGrad.Rotation = 0
SupremoGrad.Parent = SupremoBanner

-- Ícone dragão dourado
local SupremoIcon = Instance.new("Frame")
SupremoIcon.Size = UDim2.new(0, 56, 0, 56)
SupremoIcon.Position = UDim2.new(0, 14, 0.5, -28)
SupremoIcon.BackgroundColor3 = Color3.fromRGB(160, 110, 15)
SupremoIcon.BorderSizePixel = 0
SupremoIcon.ZIndex = 5
SupremoIcon.Parent = SupremoBanner

local SupremoIconCorner = Instance.new("UICorner")
SupremoIconCorner.CornerRadius = UDim.new(0, 8)
SupremoIconCorner.Parent = SupremoIcon

local SupremoIconLabel = Instance.new("TextLabel")
SupremoIconLabel.Size = UDim2.new(1, 0, 1, 0)
SupremoIconLabel.BackgroundTransparency = 1
SupremoIconLabel.Text = "🐉"
SupremoIconLabel.TextSize = 28
SupremoIconLabel.ZIndex = 6
SupremoIconLabel.Parent = SupremoIcon

-- Título Passe Supremo
local SupremoTitle = Instance.new("TextLabel")
SupremoTitle.Size = UDim2.new(0, 280, 0, 28)
SupremoTitle.Position = UDim2.new(0, 82, 0, 14)
SupremoTitle.BackgroundTransparency = 1
SupremoTitle.Text = "PASSE SUPREMO"
SupremoTitle.TextColor3 = Color3.fromRGB(255, 215, 60)
SupremoTitle.TextSize = 20
SupremoTitle.Font = Enum.Font.GothamBlack
SupremoTitle.TextXAlignment = Enum.TextXAlignment.Left
SupremoTitle.ZIndex = 5
SupremoTitle.Parent = SupremoBanner

local SupremoDesc = Instance.new("TextLabel")
SupremoDesc.Size = UDim2.new(0, 300, 0, 32)
SupremoDesc.Position = UDim2.new(0, 82, 0, 40)
SupremoDesc.BackgroundTransparency = 1
SupremoDesc.Text = "Todos os Gamepasses, vantagens exclusivas\ne bônus incríveis!"
SupremoDesc.TextColor3 = Color3.fromRGB(190, 170, 220)
SupremoDesc.TextSize = 11
SupremoDesc.Font = Enum.Font.Gotham
SupremoDesc.TextXAlignment = Enum.TextXAlignment.Left
SupremoDesc.ZIndex = 5
SupremoDesc.Parent = SupremoBanner

-- Mini ícones do passe supremo
local miniItems = {
	{ icon = "🪙", label = "2x\nMOEDAS" },
	{ icon = "🐲", label = "VOO\nRÁPIDO" },
	{ icon = "🥚", label = "CHOCADEIRA\nÉPICA" },
	{ icon = "⚔️", label = "+20%\nDANO" },
	{ icon = "👑", label = "TODOS OS\nBENEFÍCIOS" },
}

local arrowSpacing = 74

for mi, mitem in ipairs(miniItems) do
	local MiniIcon = Instance.new("TextLabel")
	MiniIcon.Size = UDim2.new(0, 36, 0, 30)
	MiniIcon.Position = UDim2.new(0, 80 + (mi - 1) * arrowSpacing, 0, 76)
	MiniIcon.BackgroundTransparency = 1
	MiniIcon.Text = mitem.icon
	MiniIcon.TextSize = 18
	MiniIcon.ZIndex = 5
	MiniIcon.Parent = SupremoBanner

	local MiniLabel = Instance.new("TextLabel")
	MiniLabel.Size = UDim2.new(0, 60, 0, 28)
	MiniLabel.Position = UDim2.new(0, 64 + (mi - 1) * arrowSpacing, 0, 88)
	MiniLabel.BackgroundTransparency = 1
	MiniLabel.Text = mitem.label
	MiniLabel.TextColor3 = Color3.fromRGB(180, 160, 210)
	MiniLabel.TextSize = 9
	MiniLabel.Font = Enum.Font.GothamBold
	MiniLabel.ZIndex = 5
	MiniLabel.Parent = SupremoBanner

	if mi < #miniItems then
		local Arrow = Instance.new("TextLabel")
		Arrow.Size = UDim2.new(0, 20, 0, 20)
		Arrow.Position = UDim2.new(0, 118 + (mi - 1) * arrowSpacing, 0, 80)
		Arrow.BackgroundTransparency = 1
		Arrow.Text = "→"
		Arrow.TextColor3 = Color3.fromRGB(140, 120, 180)
		Arrow.TextSize = 14
		Arrow.ZIndex = 5
		Arrow.Parent = SupremoBanner
	end
end

-- Preço do Passe Supremo
local SupremoPrice = Instance.new("TextButton")
SupremoPrice.Size = UDim2.new(0, 130, 0, 46)
SupremoPrice.Position = UDim2.new(1, -144, 0, 14)
SupremoPrice.BackgroundColor3 = Color3.fromRGB(200, 150, 20)
SupremoPrice.Text = "🪙  899"
SupremoPrice.TextColor3 = Color3.fromRGB(255, 255, 255)
SupremoPrice.TextSize = 20
SupremoPrice.Font = Enum.Font.GothamBlack
SupremoPrice.BorderSizePixel = 0
SupremoPrice.ZIndex = 5
SupremoPrice.Parent = SupremoBanner

local SupremoPriceCorner = Instance.new("UICorner")
SupremoPriceCorner.CornerRadius = UDim.new(0, 8)
SupremoPriceCorner.Parent = SupremoPrice

local SupremoPriceGrad = Instance.new("UIGradient")
SupremoPriceGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 190, 40)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 120, 10)),
})
SupremoPriceGrad.Rotation = 90
SupremoPriceGrad.Parent = SupremoPrice

local BestDealBtn = Instance.new("TextButton")
BestDealBtn.Size = UDim2.new(0, 130, 0, 28)
BestDealBtn.Position = UDim2.new(1, -144, 0, 66)
BestDealBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 20)
BestDealBtn.Text = "MELHOR OFERTA!"
BestDealBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
BestDealBtn.TextSize = 11
BestDealBtn.Font = Enum.Font.GothamBold
BestDealBtn.BorderSizePixel = 0
BestDealBtn.ZIndex = 5
BestDealBtn.Parent = SupremoBanner

local BestDealCorner = Instance.new("UICorner")
BestDealCorner.CornerRadius = UDim.new(0, 6)
BestDealCorner.Parent = BestDealBtn

-- Rodapé
local FooterBar = Instance.new("Frame")
FooterBar.Size = UDim2.new(1, -8, 0, 22)
FooterBar.Position = UDim2.new(0, 4, 1, -24)
FooterBar.BackgroundColor3 = Color3.fromRGB(10, 7, 25)
FooterBar.BorderSizePixel = 0
FooterBar.ZIndex = 4
FooterBar.Parent = Content

local FooterCorner = Instance.new("UICorner")
FooterCorner.CornerRadius = UDim.new(0, 6)
FooterCorner.Parent = FooterBar

local FooterText = Instance.new("TextLabel")
FooterText.Size = UDim2.new(1, 0, 1, 0)
FooterText.BackgroundTransparency = 1
FooterText.Text = "ℹ  Ao comprar um Gamepass, ele será seu para sempre neste jogo!"
FooterText.TextColor3 = Color3.fromRGB(140, 120, 180)
FooterText.TextSize = 11
FooterText.Font = Enum.Font.Gotham
FooterText.ZIndex = 5
FooterText.Parent = FooterBar

-- ============================================================
-- FECHAR GUI (CloseBtn funcional)
-- ============================================================
CloseBtn.MouseButton1Click:Connect(function()
	ScreenGui:Destroy()
end)

print("✅ Loja Gamepasses criada com sucesso!")