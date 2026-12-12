-- NXO CALI SHOOTOUT HUB — Safe UI edition
-- Intended for your own Roblox experience. No aimbot, triggerbot, hitbox edits,
-- player fling, autofarm, or other exploit functionality.
-- Install as a LocalScript in StarterPlayer > StarterPlayerScripts.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("NXOCaliSafeHub")
if old then old:Destroy() end

local function make(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

-- Christmas loading screen
local loading = make("ScreenGui", {
    Name = "NXOChristmasLoading",
    IgnoreGuiInset = true,
    ResetOnSpawn = false,
    DisplayOrder = 20
}, playerGui)

local cover = make("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(8, 18, 15),
    BorderSizePixel = 0
}, loading)

make("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 25, 20)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 8, 15))
    }),
    Rotation = 35
}, cover)

local loadingTitle = make("TextLabel", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.44),
    Size = UDim2.fromOffset(320, 54),
    BackgroundTransparency = 1,
    Text = "🎅  NXO CALI SHOOTOUT",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 24,
    Font = Enum.Font.GothamBold
}, cover)

local loadingSub = make("TextLabel", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.53),
    Size = UDim2.fromOffset(280, 28),
    BackgroundTransparency = 1,
    Text = "Preparing your experience...",
    TextColor3 = Color3.fromRGB(190, 210, 200),
    TextSize = 14,
    Font = Enum.Font.Gotham
}, cover)

task.wait(1.4)
TweenService:Create(cover, TweenInfo.new(0.45), {BackgroundTransparency = 1}):Play()
TweenService:Create(loadingTitle, TweenInfo.new(0.35), {TextTransparency = 1}):Play()
TweenService:Create(loadingSub, TweenInfo.new(0.35), {TextTransparency = 1}):Play()
task.wait(0.5)
loading:Destroy()

-- Main interface
local gui = make("ScreenGui", {
    Name = "NXOCaliSafeHub",
    ResetOnSpawn = false
}, playerGui)

local panel = make("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(340, 280),
    BackgroundColor3 = Color3.fromRGB(15, 19, 22),
    BorderSizePixel = 0
}, gui)
make("UICorner", {CornerRadius = UDim.new(0, 14)}, panel)
make("UIStroke", {Color = Color3.fromRGB(40, 190, 120), Thickness = 1.3, Transparency = 0.15}, panel)

local header = make("Frame", {
    Size = UDim2.new(1, 0, 0, 54),
    BackgroundColor3 = Color3.fromRGB(22, 31, 29),
    BorderSizePixel = 0
}, panel)
make("UICorner", {CornerRadius = UDim.new(0, 14)}, header)

make("TextLabel", {
    Position = UDim2.fromOffset(16, 7),
    Size = UDim2.new(1, -70, 0, 22),
    BackgroundTransparency = 1,
    Text = "NXO CALI SHOOTOUT",
    TextColor3 = Color3.fromRGB(245, 255, 249),
    TextXAlignment = Enum.TextXAlignment.Left,
    TextSize = 16,
    Font = Enum.Font.GothamBold
}, header)

make("TextLabel", {
    Position = UDim2.fromOffset(16, 29),
    Size = UDim2.new(1, -70, 0, 16),
    BackgroundTransparency = 1,
    Text = "SAFE EXPERIENCE TOOLS",
    TextColor3 = Color3.fromRGB(90, 210, 150),
    TextXAlignment = Enum.TextXAlignment.Left,
    TextSize = 10,
    Font = Enum.Font.GothamBold
}, header)

local close = make("TextButton", {
    Position = UDim2.new(1, -42, 0, 10),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = Color3.fromRGB(55, 35, 38),
    Text = "×",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 22,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = true
}, header)
make("UICorner", {CornerRadius = UDim.new(0, 8)}, close)
close.Activated:Connect(function() gui:Destroy() end)

local status = make("TextLabel", {
    Position = UDim2.fromOffset(18, 70),
    Size = UDim2.new(1, -36, 0, 34),
    BackgroundTransparency = 1,
    Text = "Welcome! These settings affect only your own client.",
    TextColor3 = Color3.fromRGB(185, 195, 190),
    TextWrapped = true,
    TextSize = 12,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left
}, panel)

local function addButton(text, y)
    local button = make("TextButton", {
        Position = UDim2.fromOffset(18, y),
        Size = UDim2.new(1, -36, 0, 42),
        BackgroundColor3 = Color3.fromRGB(27, 42, 36),
        Text = text,
        TextColor3 = Color3.fromRGB(240, 250, 245),
        TextSize = 13,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = true
    }, panel)
    make("UICorner", {CornerRadius = UDim.new(0, 9)}, button)
    make("UIStroke", {Color = Color3.fromRGB(45, 120, 85), Transparency = 0.45}, button)
    return button
end

local camera = workspace.CurrentCamera
local originalFov = camera and camera.FieldOfView or 70
local fovButton = addButton("Enable wider camera view", 116)
local wide = false
fovButton.Activated:Connect(function()
    camera = workspace.CurrentCamera
    if not camera then return end
    wide = not wide
    camera.FieldOfView = wide and 85 or originalFov
    fovButton.Text = wide and "Reset camera view" or "Enable wider camera view"
    status.Text = wide and "Wider camera view enabled." or "Camera view restored."
end)

local resetButton = addButton("Restore default camera view", 166)
resetButton.Activated:Connect(function()
    camera = workspace.CurrentCamera
    if camera then camera.FieldOfView = originalFov end
    wide = false
    fovButton.Text = "Enable wider camera view"
    status.Text = "Camera settings restored."
end)

local infoButton = addButton("About this safe edition", 216)
infoButton.Activated:Connect(function()
    status.Text = "NXO safe edition: interface and client camera settings only. No cheats or player-targeting tools."
end)

-- Keep the panel usable on touch screens.
local scale = make("UIScale", {Scale = 1}, panel)
local function updateScale()
    local size = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
    if size then scale.Scale = math.clamp(math.min(size.X / 390, size.Y / 340), 0.72, 1) end
end
updateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end
