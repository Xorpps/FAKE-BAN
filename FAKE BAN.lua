-- PRANK BAN (hanya tampilan, akun tidak diapa-apakan)
local player = game:GetService("Players").LocalPlayer
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn, gui.IgnoreGuiInset, gui.DisplayOrder = false, true, 999
gui.Parent = (gethui and gethui()) or player:WaitForChild("PlayerGui")

local shade = Instance.new("TextButton", gui)
shade.Size, shade.Text, shade.AutoButtonColor = UDim2.fromScale(1, 1), "", false
shade.BackgroundColor3, shade.BackgroundTransparency = Color3.new(0, 0, 0), 0.4

local panel = Instance.new("Frame", shade)
panel.AnchorPoint, panel.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
panel.Size, panel.BackgroundColor3 = UDim2.fromOffset(400, 285), Color3.fromRGB(57, 59, 61)
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
local scale = Instance.new("UIScale", panel)
scale.Scale = math.min(1, workspace.CurrentCamera.ViewportSize.Y * 0.9 / 285)

local function label(y, h, text, size, font, color)
    local l = Instance.new("TextLabel", panel)
    l.Position, l.Size = UDim2.fromOffset(20, y), UDim2.fromOffset(360, h)
    l.BackgroundTransparency, l.TextWrapped = 1, true
    l.Text, l.TextSize, l.Font = text, size, font
    l.TextColor3 = color or Color3.fromRGB(190, 190, 190)
    return l
end
label(10, 30, "Koneksi Terputus", 20, Enum.Font.SourceSansBold, Color3.new(1, 1, 1))
local line = Instance.new("Frame", panel)
line.Position, line.Size = UDim2.fromOffset(20, 50), UDim2.fromOffset(360, 1)
line.BorderSizePixel, line.BackgroundColor3 = 0, Color3.fromRGB(150, 150, 150)
local message = label(58, 165,
    "Kamu dikeluarkan oleh pengalaman virtual ini atau moderatornya. Pesan moderasi:\n\n"
    .. "This account has been permanently suspended from this game due to using exploit/executor\n"
    .. "(Kode Eror: 267)", 18, Enum.Font.SourceSans)

local button = Instance.new("TextButton", panel)
button.Position, button.Size = UDim2.fromOffset(20, 232), UDim2.fromOffset(360, 37)
button.BackgroundColor3, button.TextColor3 = Color3.new(1, 1, 1), Color3.fromRGB(40, 40, 40)
button.Text, button.TextSize, button.Font = "Keluar", 18, Enum.Font.SourceSansSemibold
Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

local revealed = false
local function reveal()
    if revealed then return end
    revealed = true
    message.Text, message.TextSize = "KENA PRANK!\nTenang, akunmu aman. Ini cuma tampilan.", 22
    button.Text = "Tutup"
    task.delay(5, function() gui:Destroy() end)
end
button.MouseButton1Click:Connect(function()
    if revealed then gui:Destroy() else reveal() end
end)
task.delay(10, reveal) -- terbongkar sendiri setelah 10 detik
