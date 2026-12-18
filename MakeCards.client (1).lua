-- MakeCards.client.lua
-- Taruh sebagai LocalScript di StarterPlayer > StarterPlayerScripts
-- Cara kerja: ketik nama di kotak teks -> script cari di CardLibrary -> kartu muncul dengan gambar.
-- Roblox TIDAK bisa memuat gambar langsung dari link internet. Gambar harus kamu upload dulu
-- ke Roblox (Creator Hub > Assets > Decals/Images), lalu ID-nya ditaruh di CardLibrary.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- ====== ISI PERPUSTAKAAN KARTU KAMU DI SINI ======
-- Pakai gambar milik sendiri / karakter original / gambar yang kamu punya haknya.
local CardLibrary = {
	["naga api"] = { image = "rbxassetid://0", title = "Naga Api", rarity = "Legendary" },
	["ksatria"]  = { image = "rbxassetid://0", title = "Ksatria Fajar", rarity = "Epic" },
	["penyihir"] = { image = "rbxassetid://0", title = "Penyihir Bulan", rarity = "Rare" },
}
-- Ganti angka 0 dengan ID asset gambar yang sudah kamu upload.

local RarityColors = {
	Common = Color3.fromRGB(180, 180, 180),
	Rare = Color3.fromRGB(70, 140, 255),
	Epic = Color3.fromRGB(170, 80, 255),
	Legendary = Color3.fromRGB(255, 190, 40),
}

-- ====== UI ======
local gui = Instance.new("ScreenGui")
gui.Name = "MakeCardsGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local box = Instance.new("TextBox")
box.Size = UDim2.new(0, 280, 0, 40)
box.Position = UDim2.new(0.5, -140, 1, -70)
box.PlaceholderText = "Ketik nama kartu lalu Enter..."
box.Text = ""
box.ClearTextOnFocus = false
box.Font = Enum.Font.GothamMedium
box.TextSize = 18
box.TextColor3 = Color3.new(1, 1, 1)
box.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
box.Parent = gui
Instance.new("UICorner", box).CornerRadius = UDim.new(0, 10)

local currentCard

local function showCard(data)
	if currentCard then currentCard:Destroy() end

	local color = RarityColors[data.rarity] or RarityColors.Common

	local card = Instance.new("Frame")
	card.Size = UDim2.new(0, 0, 0, 0)
	card.Position = UDim2.new(0.5, 0, 0.45, 0)
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
	card.Parent = gui
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)

	local stroke = Instance.new("UIStroke")
	stroke.Color = color
	stroke.Thickness = 4
	stroke.Parent = card

	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new(Color3.fromRGB(45, 45, 65), Color3.fromRGB(15, 15, 25))
	grad.Rotation = 90
	grad.Parent = card

	local img = Instance.new("ImageLabel")
	img.Size = UDim2.new(1, -24, 0.72, 0)
	img.Position = UDim2.new(0, 12, 0, 12)
	img.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
	img.Image = data.image
	img.ScaleType = Enum.ScaleType.Crop
	img.Parent = card
	Instance.new("UICorner", img).CornerRadius = UDim.new(0, 10)

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -24, 0, 30)
	title.Position = UDim2.new(0, 12, 0.76, 0)
	title.BackgroundTransparency = 1
	title.Text = data.title
	title.Font = Enum.Font.GothamBold
	title.TextSize = 22
	title.TextColor3 = Color3.new(1, 1, 1)
	title.Parent = card

	local rar = Instance.new("TextLabel")
	rar.Size = UDim2.new(1, -24, 0, 22)
	rar.Position = UDim2.new(0, 12, 0.88, 0)
	rar.BackgroundTransparency = 1
	rar.Text = string.upper(data.rarity or "COMMON")
	rar.Font = Enum.Font.GothamMedium
	rar.TextSize = 16
	rar.TextColor3 = color
	rar.Parent = card

	currentCard = card
	TweenService:Create(card, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
		Size = UDim2.new(0, 260, 0, 380),
	}):Play()
end

box.FocusLost:Connect(function(enter)
	if not enter then return end
	local key = string.lower(box.Text):gsub("^%s+", ""):gsub("%s+$", "")
	local data = CardLibrary[key]
	if data then
		showCard(data)
	else
		box.Text = ""
		box.PlaceholderText = "Kartu '" .. key .. "' belum ada di CardLibrary"
	end
end)
