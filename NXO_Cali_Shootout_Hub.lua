-- NXO CALI SHOOTOUT HUB - Christmas Santa loading screen
do
    local Players = game:GetService("Players")
    local TweenService = game:GetService("TweenService")
    local CoreGui = game:GetService("CoreGui")

    local loadingGui = Instance.new("ScreenGui")
    loadingGui.Name = "NXOChristmasLoading"
    loadingGui.IgnoreGuiInset = true
    loadingGui.ResetOnSpawn = false
    loadingGui.DisplayOrder = 999999
    loadingGui.Parent = CoreGui

    local background = Instance.new("Frame")
    background.Size = UDim2.fromScale(1, 1)
    background.BackgroundColor3 = Color3.fromRGB(8, 18, 15)
    background.BorderSizePixel = 0
    background.Parent = loadingGui

    local bgGradient = Instance.new("UIGradient")
    bgGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 25, 20)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 8, 15))
    })
    bgGradient.Rotation = 35
    bgGradient.Parent = background

    local snowflakes = {"❄", "✦", "❅"}
    for i = 1, 18 do
        local flake = Instance.new("TextLabel")
        flake.BackgroundTransparency = 1
        flake.Text = snowflakes[(i % #snowflakes) + 1]
        flake.TextColor3 = Color3.fromRGB(235, 248, 255)
        flake.TextTransparency = 0.12
        flake.TextSize = math.random(14, 25)
        flake.Font = Enum.Font.Gotham
        flake.Size = UDim2.fromOffset(30, 30)
        flake.Position = UDim2.new(math.random(), 0, -0.12, math.random(-80, 0))
        flake.Parent = background
        TweenService:Create(
            flake,
            TweenInfo.new(math.random(25, 45) / 10, Enum.EasingStyle.Linear),
            {Position = UDim2.new(flake.Position.X.Scale, 0, 1.1, 0), Rotation = math.random(-160, 160)}
        ):Play()
    end

    local card = Instance.new("Frame")
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Position = UDim2.fromScale(0.5, 0.5)
    card.Size = UDim2.new(0.86, 0, 0, 230)
    card.BackgroundColor3 = Color3.fromRGB(17, 28, 24)
    card.BorderSizePixel = 0
    card.Parent = background
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 18)

    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(190, 35, 48)
    outline.Thickness = 2
    outline.Parent = card

    local santa = Instance.new("TextLabel")
    santa.BackgroundTransparency = 1
    santa.Size = UDim2.new(1, 0, 0, 62)
    santa.Position = UDim2.fromOffset(0, 14)
    santa.Font = Enum.Font.GothamBlack
    santa.Text = "🎅"
    santa.TextSize = 48
    santa.Parent = card

    local heading = Instance.new("TextLabel")
    heading.BackgroundTransparency = 1
    heading.Position = UDim2.fromOffset(12, 78)
    heading.Size = UDim2.new(1, -24, 0, 34)
    heading.Font = Enum.Font.GothamBold
    heading.Text = "NXO CALI SHOOTOUT HUB"
    heading.TextColor3 = Color3.fromRGB(255, 255, 255)
    heading.TextScaled = true
    heading.Parent = card

    local subtitle = Instance.new("TextLabel")
    subtitle.BackgroundTransparency = 1
    subtitle.Position = UDim2.fromOffset(12, 116)
    subtitle.Size = UDim2.new(1, -24, 0, 24)
    subtitle.Font = Enum.Font.Gotham
    subtitle.Text = "Santa is getting everything ready..."
    subtitle.TextColor3 = Color3.fromRGB(194, 220, 205)
    subtitle.TextSize = 14
    subtitle.Parent = card

    local track = Instance.new("Frame")
    track.Position = UDim2.new(0.1, 0, 0, 165)
    track.Size = UDim2.new(0.8, 0, 0, 10)
    track.BackgroundColor3 = Color3.fromRGB(48, 58, 52)
    track.BorderSizePixel = 0
    track.Parent = card
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.fromScale(0, 1)
    fill.BackgroundColor3 = Color3.fromRGB(195, 40, 52)
    fill.BorderSizePixel = 0
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local status = Instance.new("TextLabel")
    status.BackgroundTransparency = 1
    status.Position = UDim2.new(0.1, 0, 0, 181)
    status.Size = UDim2.new(0.8, 0, 0, 22)
    status.Font = Enum.Font.GothamMedium
    status.Text = "Loading • Please wait"
    status.TextColor3 = Color3.fromRGB(220, 225, 220)
    status.TextSize = 12
    status.Parent = card

    TweenService:Create(fill, TweenInfo.new(3.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1, 1)
    }):Play()
    task.wait(3.35)

    TweenService:Create(background, TweenInfo.new(0.45), {
        BackgroundTransparency = 1
    }):Play()
    TweenService:Create(card, TweenInfo.new(0.45), {
        BackgroundTransparency = 1
    }):Play()
    task.wait(0.5)
    loadingGui:Destroy()
end

local OrionLib = loadstring(game:HttpGet(('https://[Log in to view URL]')))()

local Window = OrionLib:MakeWindow({
    Name = "NXO CALI SHOOTOUT HUB",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "OrionTest",
    IntroEnabled = true,
    IntroText = "NXO CALI SHOOTOUT HUB",
    IntroIcon = "rbxassetid://4483345998",
    Icon = "rbxassetid://4483345998",
    CloseCallback = function()
        OrionLib:MakeNotification({
            Name = "Goodbye!",
            Content = "The script window has been closed.",
            Image = "rbxassetid://4483345998",
            Time = 5
        })
    end
})






OrionLib:MakeNotification({
    Name = "Success",
    Content = "You successfully executed the script! Enjoy!",
    Image = "rbxassetid://4483345998",
    Time = 5
})




Tab = Window:MakeTab({
	Name = "Main",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})


local uis = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextButton = Instance.new("TextButton")
ScreenGui.Parent = game.CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.Position = UDim2.new(1, -120, 0, 30)
Frame.Size = UDim2.new(0, 60, 0, 60)

local imageLabel = Instance.new("ImageLabel")
imageLabel.Parent = Frame
imageLabel.Size = UDim2.new(1, 0, 1, 0)
imageLabel.Position = UDim2.new(0, 0, 0, 0)
imageLabel.Image = "rbxassetid://72659524259944"
imageLabel.BackgroundTransparency = 1

TextButton.Parent = imageLabel
TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextButton.BackgroundTransparency = 1.000
TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextButton.BorderSizePixel = 0
TextButton.Size = UDim2.new(1, 0, 1, 0)
TextButton.Font = Enum.Font.SourceSans
TextButton.Text = ""
TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TextButton.TextSize = 27

local function createTextShadow(button)
    local shadowOffset = 2
    local shadowLabel = Instance.new("TextLabel", Frame)
    shadowLabel.Size = button.Size
    shadowLabel.Position = button.Position + UDim2.new(0, shadowOffset, 0, shadowOffset)
    shadowLabel.Text = button.Text
    shadowLabel.TextScaled = button.TextScaled
    shadowLabel.Font = button.Font
    shadowLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
    shadowLabel.BackgroundTransparency = 1
    shadowLabel.TextSize = button.TextSize
    shadowLabel.TextTransparency = 0.5
end

createTextShadow(TextButton)

local glowStroke = Instance.new("UIStroke", Frame)
glowStroke.Thickness = 3
glowStroke.Transparency = 0.8
glowStroke.Color = Color3.fromRGB(255, 20, 147)

local gradient = Instance.new("UIGradient", glowStroke)
gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 20, 147)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 105, 180))
}
gradient.Rotation = 45

local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local tweenShowFrame = TweenService:Create(Frame, tweenInfo, {Position = UDim2.new(0.5, 0, 0.3, 0)})

local function createGlowEffect(stroke)
    local glowTweenInfo = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
    local tween = TweenService:Create(stroke, glowTweenInfo, {Transparency = 0.1, Thickness = 5})
    tween:Play()
end
createGlowEffect(glowStroke)

function findOrion(parent)
    for _, child in ipairs(parent:GetChildren()) do
        if child.Name == "Orion" then
            return child
        end
        local found = findOrion(child)
        if found then
            return found
        end
    end
    return nil
end

local Orion = findOrion(game.CoreGui)

TextButton.MouseButton1Click:Connect(function()
    if Orion then
        if Orion.Enabled then
            Orion.Enabled = false
        else
            Orion.Enabled = true
        end
    end
end)



local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function getExecutorName()
    if identifyexecutor then
        return identifyexecutor()
    else
        return "Unknown Executor"
    end
end

hwid = game:GetService("RbxAnalyticsService"):GetClientId()
playerName = LocalPlayer.Name
userId = LocalPlayer.UserId
gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
executorName = getExecutorName()
currentDate = os.date("%Y-%m-%d")

Tab:AddParagraph("Welcome!", "Thank you for using NXO CALI SHOOTOUT HUB.")
Section = Tab:AddSection({
	Name = "User Information"
})

Tab:AddLabel("Player: " .. playerName)
Tab:AddLabel("User ID: " .. userId)
Section = Tab:AddSection({
	Name = "Game and Executer"
})

Tab:AddLabel("Game: " .. gameName)
Tab:AddLabel("Executor: " .. executorName)
Section = Tab:AddSection({
	Name = "Hard Ware ID"
})

Tab:AddLabel("HWID: " .. hwid)
Section = Tab:AddSection({
	Name = "Data + Time"
})

Tab:AddLabel("Date: " .. currentDate)

local timeLabel = Tab:AddLabel("Time: --:--:-- AM/PM")

local function updateTime()
    while true do
        local currentTime = os.date("%I:%M:%S %p")
        timeLabel:Set("Time: " .. currentTime)
        wait(1)
    end
end

spawn(updateTime)











local Section = Tab:AddSection({
	Name = "Credits"
})


Tab:AddLabel("By They_fwdan")





Tab:AddButton({
    Name = "Join Discord!",
    Callback = function()
        setclipboard("https://[Log in to view URL]")

        OrionLib:MakeNotification({
            Name = "Copied!",
            Content = "The discord link has been copied to your clipboard!",
            Image = "rbxassetid://4483362458",
            Time = 6.5
        })
    end
}) 






Tab = Window:MakeTab({
	Name = "Autofarm",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})



Section = Tab:AddSection({
	Name = "Box Autofarm"
})



local autofarmRunning = false
local targetPosition1 = Vector3.new(-1943.447998, 3.407532, -48.730820)
local targetPosition2 = Vector3.new(-1925.296265, 3.107532, -22.598623)
local walkSpeed = 16
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

function walkToTarget(targetPos)
    if not character or not character:FindFirstChild("Humanoid") then return end
    local humanoid = character:WaitForChild("Humanoid")
    humanoid.WalkSpeed = walkSpeed
    humanoid:MoveTo(targetPos)
    humanoid.MoveToFinished:Wait()
end

Tab:AddToggle({
    Name = "Box Autofarm",
    Default = false,
    Callback = function(Value)
        if Value then
            if not autofarmRunning then
                autofarmRunning = true
                character:SetPrimaryPartCFrame(CFrame.new(targetPosition1))
                wait(0.1)

                while autofarmRunning do
                    for _, v in ipairs(game:GetService("Workspace"):GetDescendants()) do
                        if v:IsA("ProximityPrompt") then
                            v.HoldDuration = 0
                        end
                    end

                    for _, item in ipairs(player.Backpack:GetChildren()) do
                        if item.Name == "BOX" then
                            item.Parent = character
                        end
                    end
                    wait(0)

                    fireproximityprompt(workspace["Job System"].BoxPickingJob.BOX1.ProximityPrompt)
                    wait(0.3)

                    walkToTarget(targetPosition2)
                    wait(1)

                    walkToTarget(targetPosition1)
                    wait(1)
                end
            end
        else
            autofarmRunning = false
        end
    end
})




Section = Tab:AddSection({
	Name = "Garbage Autofarm"
})



local autofarmRunning = false
local targetPosition1 = Vector3.new(-1384.321777, 3.407532, 24.331875)
local targetPosition2 = Vector3.new(-1409.781860, 3.383504, 28.311769)
local walkSpeed = 16
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

function walkToTarget(targetPos)
    if not character or not character:FindFirstChild("Humanoid") then return end
    local humanoid = character:WaitForChild("Humanoid")
    humanoid.WalkSpeed = walkSpeed
    humanoid:MoveTo(targetPos)
    humanoid.MoveToFinished:Wait()
end

Tab:AddToggle({
    Name = "Garbage Autofarm",
    Default = false,
    Callback = function(Value)
        if Value then
            if not autofarmRunning then
                autofarmRunning = true
                character:SetPrimaryPartCFrame(CFrame.new(targetPosition1))
                wait(0.1)

                while autofarmRunning do
                    for _, v in ipairs(game:GetService("Workspace"):GetDescendants()) do
                        if v:IsA("ProximityPrompt") then
                            v.HoldDuration = 0
                        end
                    end

                    for _, item in ipairs(player.Backpack:GetChildren()) do
                        if item.Name == "Garbage" then
                            item.Parent = character
                        end
                    end
                    wait(0)

                    fireproximityprompt(workspace["Job System"].GarbageJob.BOX1.ProximityPrompt)
                    wait(0.3)

                    walkToTarget(targetPosition2)
                    wait(1)

                    walkToTarget(targetPosition1)
                    wait(1)
                end
            end
        else
            autofarmRunning = false
        end
    end
})



Section = Tab:AddSection({
	Name = "Mop Autofarm"
})




local mopAutofarmRunning = false
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

function getSafePosition(position)
    local raycastResult = workspace:Raycast(position, Vector3.new(0, -10, 0))
    if raycastResult then
        return position + Vector3.new(0, 5, 0)
    else
        return position
    end
end

function teleportAndFire(prompt)
    local cleanPart = prompt.Parent
    game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(cleanPart.CFrame)
    wait(0.3)
    fireproximityprompt(prompt)
end

Tab:AddToggle({
    Name = "Mop Autofarm",
    Default = false,
    Callback = function(Value)
        if Value then
            if not mopAutofarmRunning then
                mopAutofarmRunning = true

                local safePosition = getSafePosition(CFrame.new(-1655.081543, 3.507527, 42.390194).Position)
                game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(safePosition))
                wait(0.3)
                
                game:GetService("ReplicatedStorage").giveMop:FireServer()
                wait(1)

                local mop = player.Backpack:FindFirstChild("Mop")
                if mop then
                    mop.Parent = character
                    mop.Handle.Anchored = false
                    mop.Handle.CFrame = character:WaitForChild("RightHand").CFrame
                end

                local prompts = {
                    workspace.Cleaning_System.Dirt_Spawn:GetChildren()[9].Main.ProximityPrompt,
                    workspace.Cleaning_System.Dirt_Spawn.Dirt.Main.ProximityPrompt,
                    workspace.Cleaning_System.Dirt_Spawn:GetChildren()[5].Main.ProximityPrompt,
                    workspace.Cleaning_System.Dirt_Spawn:GetChildren()[2].Main.ProximityPrompt,
                    workspace.Cleaning_System.Dirt_Spawn:GetChildren()[7].Main.ProximityPrompt,
                    workspace.Cleaning_System.Dirt_Spawn:GetChildren()[6].Main.ProximityPrompt,
                    workspace.Cleaning_System.Dirt_Spawn:GetChildren()[8].Main.ProximityPrompt,
                    workspace.Cleaning_System.Dirt_Spawn:GetChildren()[4].Main.ProximityPrompt,
                    workspace.Cleaning_System.Dirt_Spawn:GetChildren()[3].Main.ProximityPrompt
                }

                while mopAutofarmRunning do
                    for _, prompt in ipairs(prompts) do
                        local cleanPart = prompt.Parent
                        game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(cleanPart.CFrame)
                        wait(0.3)
                        fireproximityprompt(prompt)
                        wait(0.3)
                    end
                end

                mopAutofarmRunning = false
            end
        else
            mopAutofarmRunning = false
        end
    end
})





Section = Tab:AddSection({
	Name = "Fake check"
})





Tab:AddParagraph("Note","If the autofarm does not work when toggled go near the bank and it should work.")



local autofarmRunning = false

Tab:AddToggle({
    Name = "Fake Checks Autofarm",
    Default = false,
    Callback = function(Value)
        if Value then
            if not autofarmRunning then
                autofarmRunning = true

                for _, v in ipairs(game:GetService("Workspace"):GetDescendants()) do
                    if v:IsA("ProximityPrompt") then
                        v.HoldDuration = 0
                    end
                end

                local prompts = {
                    game:GetService("Workspace").OtherItems.CheckTable.CloneC.ProximityPrompt1,
                    game:GetService("Workspace").OtherItems.CheckTable.ActivateC.ProximityPrompt2,
                    game:GetService("Workspace").OtherItems:GetChildren()[599]["Vender cc"].Vender
                }

                local cframes = {
                    CFrame.new(-2405.316650, 3.407532, -42.879230),
                    CFrame.new(-2454.811523, 109.807449, -218.501816),
                    CFrame.new(-2450.307617, 109.807449, -218.223892),
                    CFrame.new(-2358.492676, 3.535766, 131.445221)
                }

                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = cframes[1]
                wait(3)

                while autofarmRunning do
                    for i, prompt in ipairs(prompts) do
                        game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(cframes[i + 1])
                        wait(0.3)
                        fireproximityprompt(prompt)
                        wait(1)
                    end
                end
            end
        else
            autofarmRunning = false
        end
    end
})



Section = Tab:AddSection({
	Name = "Car"
})


local teleporting = false

function findPrompts(root)
    local prompts = {}
    for _, item in ipairs(root:GetDescendants()) do
        if item:IsA("ProximityPrompt") then
            table.insert(prompts, item)
        end
    end
    return prompts
end

local prompts = findPrompts(workspace.CarRobberys)
local character = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()

function teleportToPrompts()
    for _, prompt in ipairs(prompts) do
        if not teleporting then return end
        local parentPosition = prompt.Parent.Position
        character:SetPrimaryPartCFrame(CFrame.new(parentPosition))
        wait(1)
        fireproximityprompt(prompt)
    end
end

Tab:AddToggle({
    Name = "Car Rob Autofarm",
    Default = false,
    Callback = function(Value)
        print(Value)
        if Value then
            teleporting = true
            while teleporting do
                teleportToPrompts()
                wait(1)
            end
        else
            teleporting = false
        end
    end
})



Section = Tab:AddSection({
	Name = "Grass"
})


local targetCFrames = {
    CFrame.new(-1989.46448, 6.79505634, 182.808807, 0, 0, 1, 0, 1, 0, -1, 0, 0),
    CFrame.new(-1981.86438, 6.79505634, 182.808807, 0, 0, 1, 0, 1, 0, -1, 0, 0),
    CFrame.new(-1985.76453, 6.79505634, 182.808807, 0, 0, 1, 0, 1, 0, -1, 0, 0),
    CFrame.new(-1975.26453, 6.79505634, 182.808807, 0, 0, 1, 0, 1, 0, -1, 0, 0),
    CFrame.new(-1967.66443, 6.79505634, 182.808807, 0, 0, 1, 0, 1, 0, -1, 0, 0),
    CFrame.new(-1971.56458, 6.79505634, 182.808807, 0, 0, 1, 0, 1, 0, -1, 0, 0)
}

local secondaryCFrame = CFrame.new(-2005.133301, 3.489641, 196.952301)

local function equipGrass()
    for _, item in ipairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
        if item.Name == "Grass" then
            item.Parent = game.Players.LocalPlayer.Character
        end
    end
end

local function teleportAndFirePrompt(targetCFrame)
    game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(targetCFrame)
    wait(0.1)
    for _, part in ipairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") and part.CFrame == targetCFrame then
            local prompt = part:FindFirstChildOfClass("ProximityPrompt")
            if prompt then
                fireproximityprompt(prompt)
                break
            end
        end
    end
end

local looping = false

Tab:AddToggle({
    Name = "Grass Autofarm",
    Default = false,
    Callback = function(Value)
        if Value then
            looping = true
            while looping do
                for _, cframe in ipairs(targetCFrames) do
                    equipGrass()
                    teleportAndFirePrompt(cframe)
                    wait(1)
                    teleportAndFirePrompt(secondaryCFrame)
                    wait(1)
                end
            end
        else
            looping = false
        end
    end
})




Section = Tab:AddSection({
	Name = "Other"
})




Tab:AddToggle({
    Name = "Instant Prompts",
    Callback = function()
        for _, v in ipairs(game:GetService("Workspace"):GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                v.HoldDuration = 0
            end
        end
    end
})



Tab:AddButton({
    Name = "Anti AFK",
    Callback = function()
        local ca = Instance.new("TextLabel")
        local da = Instance.new("Frame")
        local _b = Instance.new("TextLabel")
        local ab = Instance.new("TextLabel")
        local ba = Instance.new("ScreenGui")  -- Make sure to create a ScreenGui for the UI elements


        ba.Parent = game.CoreGui
        ba.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ca.Parent = ba
        ca.Active = true
        ca.BackgroundColor3 = Color3.new(0, 0, 0) -- Black background color
        ca.Draggable = true
        ca.Position = UDim2.new(0.698610067, 0, 0.098096624, 0)
        ca.Size = UDim2.new(0, 370, 0, 52)
        ca.Font = Enum.Font.SourceSansSemibold
        ca.Text = "By They_fwdan"
        ca.TextColor3 = Color3.new(1, 1, 1) -- White text color
        ca.TextSize = 22


        da.Parent = ca
        da.BackgroundColor3 = Color3.new(0.196078, 0.196078, 0.196078) -- Keeping this as it is
        da.Position = UDim2.new(0, 0, 1.0192306, 0)
        da.Size = UDim2.new(0, 370, 0, 107)


        _b.Parent = da
        _b.BackgroundColor3 = Color3.new(0.176471, 0.176471, 0.176471) -- Keeping this as it is
        _b.Position = UDim2.new(0, 0, 0.800455689, 0)
        _b.Size = UDim2.new(0, 370, 0, 21)
        _b.Font = Enum.Font.Arial
        _b.Text = "Express Hub | Anti AFK"
        _b.TextColor3 = Color3.new(1, 1, 1) -- White text color
        _b.TextSize = 20


        ab.Parent = da
        ab.BackgroundColor3 = Color3.new(0.176471, 0.176471, 0.176471) -- Keeping this as it is
        ab.Position = UDim2.new(0, 0, 0.158377, 0)
        ab.Size = UDim2.new(0, 370, 0, 44)
        ab.Font = Enum.Font.ArialBold
        ab.Text = "Status: Working!"
        ab.TextColor3 = Color3.new(1, 1, 1) -- White text color
        ab.TextSize = 20


        local bb = game:GetService('VirtualUser')
        game:GetService('Players').LocalPlayer.Idled:connect(function()
            bb:CaptureController()
            bb:ClickButton2(Vector2.new())
            ab.Text = "Anti AFK Enabled"
            wait(2)
            ab.Text = "Status : Working"
        end)
    end    
})





local Tab = Window:MakeTab({
	Name = "Teleportation",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})



Section = Tab:AddSection({
	Name = "Locations"
})




Tab:AddButton({
    Name = "Car Dealer",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1416.143799, 3.407532, -108.810730)
    end    
})

Tab:AddButton({
    Name = "Nightclub",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1212.186401, 3.389667, -62.607635)
    end    
})

Tab:AddButton({
    Name = "Swipe",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1539.552002, 3.489916, -321.099121)
    end    
})

Tab:AddButton({
    Name = "Mop Job",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1687.656982, 3.407531, 32.106224)
    end    
})

Tab:AddButton({
    Name = "Box Job",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1935.622314, 3.007532, -28.727577)
    end    
})

Tab:AddButton({
    Name = "Gun Shop",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1667.938843, 3.389667, -73.624130)
    end    
})

Tab:AddButton({
    Name = "Bank",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2370.300293, 3.389629, 70.315506)
    end    
})

Tab:AddButton({
    Name = "Grass Job",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2016.400146, 3.407532, 181.181412)
    end    
})

Tab:AddButton({
    Name = "Police Station",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2375.463623, 3.407531, 530.623596)
    end    
})

Tab:AddButton({
    Name = "Diamond Resort",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2375.463623, 3.407531, 530.623596)
    end    
})

Tab:AddButton({
    Name = "Shop",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1891.924927, 3.407531, 91.447639)
    end    
})

Tab:AddButton({
    Name = "Fake Check Station",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2453.073242, 109.807449, -218.500519)
    end    
})








Section = Tab:AddSection({
    Name = "Player Teleport"
})

local Dropdown
local selectedPlayerName = "None"

local function getPlayerNames()
    local playerNames = {"None"}
    for _, player in ipairs(game.Players:GetPlayers()) do
        table.insert(playerNames, player.Name)
    end
    return playerNames
end

local function updateDropdown()
    if Dropdown then
        Dropdown.Options = getPlayerNames()
    end
end

Dropdown = Tab:AddDropdown({
    Name = "Select Player",
    Default = "None",
    Options = getPlayerNames(),
    Callback = function(Value)
        selectedPlayerName = Value
    end
})

local function teleportToPlayer()
    if selectedPlayerName and selectedPlayerName ~= "None" then
        local player = game.Players:FindFirstChild(selectedPlayerName)
        if player then
            local character = player.Character
            if character then
                local humanoidRootPart = character:WaitForChild("HumanoidRootPart", 10)
                if humanoidRootPart then
                    local localCharacter = game.Players.LocalPlayer.Character
                    if localCharacter then
                        local localHumanoidRootPart = localCharacter:FindFirstChild("HumanoidRootPart")
                        if localHumanoidRootPart then
                            localHumanoidRootPart.CFrame = humanoidRootPart.CFrame
                        end
                    end
                end
            end
        end
    end
end

Tab:AddButton({
    Name = "Teleport!",
    Callback = teleportToPlayer
})

game.Players.PlayerAdded:Connect(function()
    updateDropdown()
end)

game.Players.PlayerRemoving:Connect(function()
    updateDropdown()
end)

updateDropdown()
















Tab = Window:MakeTab({
	Name = "Aimbot",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})






Section = Tab:AddSection({
	Name = "Aimbot Settings"
})



Camera = workspace.CurrentCamera
Players = game:GetService("Players")
RunService = game:GetService("RunService")
UserInputService = game:GetService("UserInputService")
TweenService = game:GetService("TweenService")
Players = game:GetService("Players")
CurrentTarget = nil
isAiming = false

_G.AimbotEnabled = false
_G.TeamCheck = false
_G.AimPart = "Head"
_G.Sensitivity = 0
fov = 80
fovColor = Color3.fromRGB(255, 0, 0)
fovEnabled = false
fovPosition = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

_G.AimlockConfig = _G.AimlockConfig or {}
_G.AimlockConfig.Keybind = _G.AimlockConfig.Keybind or Enum.KeyCode.E

FOVring = Drawing.new("Circle")
FOVring.Visible = false
FOVring.Thickness = 1.5
FOVring.Radius = fov
FOVring.Transparency = 0.5
FOVring.Color = fovColor

local keybindMapping = {
    A = Enum.KeyCode.A, B = Enum.KeyCode.B, C = Enum.KeyCode.C, D = Enum.KeyCode.D,
    E = Enum.KeyCode.E, F = Enum.KeyCode.F, G = Enum.KeyCode.G, H = Enum.KeyCode.H,
    I = Enum.KeyCode.I, J = Enum.KeyCode.J, K = Enum.KeyCode.K, L = Enum.KeyCode.L,
    M = Enum.KeyCode.M, N = Enum.KeyCode.N, O = Enum.KeyCode.O, P = Enum.KeyCode.P,
    Q = Enum.KeyCode.Q, R = Enum.KeyCode.R, S = Enum.KeyCode.S, T = Enum.KeyCode.T,
    U = Enum.KeyCode.U, V = Enum.KeyCode.V, W = Enum.KeyCode.W, X = Enum.KeyCode.X,
    Y = Enum.KeyCode.Y, Z = Enum.KeyCode.Z,
    ["1"] = Enum.KeyCode.One, ["2"] = Enum.KeyCode.Two,
    ["3"] = Enum.KeyCode.Three, ["4"] = Enum.KeyCode.Four, ["5"] = Enum.KeyCode.Five,
    ["6"] = Enum.KeyCode.Six, ["7"] = Enum.KeyCode.Seven, ["8"] = Enum.KeyCode.Eight,
    ["9"] = Enum.KeyCode.Nine, ["0"] = Enum.KeyCode.Zero, ["-"] = Enum.KeyCode.Minus,
    ["="] = Enum.KeyCode.Equals, ["["] = Enum.KeyCode.LeftBracket, ["]"] = Enum.KeyCode.RightBracket,
    [","] = Enum.KeyCode.Comma, ["."] = Enum.KeyCode.Period,
    ["/"] = Enum.KeyCode.Slash, [";"] = Enum.KeyCode.Semicolon, [":"] = Enum.KeyCode.Semicolon,
    ["'"] = Enum.KeyCode.Quote, ["MouseButton2"] = Enum.UserInputType.MouseButton2
}

function GetClosestPlayer()
    local MaximumDistance = 80
    local Target = nil

    for _, v in next, Players:GetPlayers() do
        if v.Name ~= LocalPlayer.Name then
            if _G.TeamCheck and v.Team == LocalPlayer.Team then
                Target = nil
                break
            end
            if v.Character and v.Character:FindFirstChild("HumanoidRootPart") and 
               v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then

                local ScreenPoint = Camera:WorldToScreenPoint(v.Character.HumanoidRootPart.Position)
                local VectorDistance = (Vector2.new(UserInputService:GetMouseLocation().X, UserInputService:GetMouseLocation().Y) - Vector2.new(ScreenPoint.X, ScreenPoint.Y)).Magnitude
                
                if VectorDistance < MaximumDistance then
                    Target = v
                    break
                end
            end
        end
    end

    return Target
end


function onKeyPress(Input)
    if Input.UserInputType == Enum.UserInputType.Keyboard or Input.UserInputType == Enum.UserInputType.MouseButton2 then
        if Input.KeyCode == _G.AimlockConfig.Keybind or Input.UserInputType == Enum.UserInputType.MouseButton2 then
            if _G.AimbotEnabled then
                isAiming = true
                CurrentTarget = GetClosestPlayer()
            end
        end
    end
end

function onKeyRelease(Input)
    if Input.UserInputType == Enum.UserInputType.Keyboard or Input.UserInputType == Enum.UserInputType.MouseButton2 then
        if Input.KeyCode == _G.AimlockConfig.Keybind or Input.UserInputType == Enum.UserInputType.MouseButton2 then
            isAiming = false
            CurrentTarget = nil
        end
    end
end

UserInputService.InputBegan:Connect(onKeyPress)
UserInputService.InputEnded:Connect(onKeyRelease)

UserInputService.InputChanged:Connect(function(moveInput)
    if moveInput.UserInputType == Enum.UserInputType.MouseMovement and fovEnabled then
        fovPosition = UserInputService:GetMouseLocation()
    end
end)

RunService.RenderStepped:Connect(function()
    if CurrentTarget and _G.AimbotEnabled and isAiming then
        local aimPosition
        if _G.AimPart == "Torso" then
            aimPosition = CurrentTarget.Character.HumanoidRootPart.Position
        else
            aimPosition = CurrentTarget.Character[_G.AimPart].Position
        end

        TweenService:Create(Camera, TweenInfo.new(_G.Sensitivity, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), 
        {CFrame = CFrame.new(Camera.CFrame.Position, aimPosition)}):Play()
    end

    if fovEnabled then
        FOVring.Position = fovPosition
        FOVring.Visible = true
        FOVring.Radius = fov
        FOVring.Color = fovColor
        FOVring.Transparency = 0.5
    else
        FOVring.Visible = false
    end
end)

Tab:AddToggle({
    Name = "Enable Aimbot",
    Default = false,
    Callback = function(Value)
        _G.AimbotEnabled = Value
    end
})

Tab:AddDropdown({
    Name = "Aim Part",
    Default = "Head",
    Options = {"Head", "Torso"},
    Callback = function(Value)
        _G.AimPart = Value
    end    
})

Tab:AddDropdown({
    Name = "Keybind",
    Default = "MouseButton2",
    Options = {
        "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z",
        "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-", "=", "[", "]", "\\", ",", ".", "/", ";", ":", "MouseButton2"
    },
    Callback = function(input)
        _G.AimlockConfig.Keybind = keybindMapping[input]
    end
}) 






local Section = Tab:AddSection({
	Name = "TriggerBot"
})





local function AWXGJ_fake_script() -- TriggerBot.LocalScript 
    local script = Instance.new('LocalScript', TriggerBot)

    getfenv().script = Instance.new('Script', TriggerBot)

    local TriggerBotToggle = false -- Initialize the triggerbot toggle state

Tab:AddToggle({
    Name = "TriggerBot",  -- Name of the toggle
    Default = false,  -- Set default to false
    Callback = function(Value)
        TriggerBotToggle = Value  -- Update the toggle variable based on the toggle's state
    end,
})

    local HoldClick = true
    local Players = game:GetService('Players')
    local RunService = game:GetService('RunService')
    local LocalPlayer = Players.LocalPlayer
    local Mouse = LocalPlayer:GetMouse()
    local CurrentlyPressed = false

    RunService.RenderStepped:Connect(function()
        if TriggerBotToggle then
            if Mouse.Target then
                local targetPlayer = Players:GetPlayerFromCharacter(Mouse.Target.Parent)
                local targetHumanoid = Mouse.Target.Parent:FindFirstChild('Humanoid')

                if targetHumanoid then
                    local isOpponent = true
                    
                    -- Check if team check is enabled and if the target is on the same team
                    if TeamCheckToggle and targetPlayer then
                        isOpponent = LocalPlayer.Team ~= targetPlayer.Team
                    end

                    if isOpponent then
                        if HoldClick then
                            if not CurrentlyPressed then
                                CurrentlyPressed = true
                                mouse1press() -- Hold the mouse button down
                            end
                        else
                            mouse1click() -- Click once
                        end
                    end
                else
                    if HoldClick and CurrentlyPressed then
                        CurrentlyPressed = false
                        mouse1release() -- Release the mouse button if not targeting a humanoid
                    end
                end
            elseif HoldClick and CurrentlyPressed then
                CurrentlyPressed = false
                mouse1release() -- Release if the target is not valid
            end
        end
    end)
end
coroutine.wrap(AWXGJ_fake_script)()









Section = Tab:AddSection({
	Name = "HitBox"
})




        
local hitboxEnabled = false
local noCollisionEnabled = false
local hitbox_original_properties = {}
local hitboxSize = 21
local hitboxTransparency = 6
local teamCheck = "FFA"

local defaultBodyParts = {
    "HumanoidRootPart"
}

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function savedPart(player, part)
    if not hitbox_original_properties[player] then
        hitbox_original_properties[player] = {}
    end
    if not hitbox_original_properties[player][part.Name] then
        hitbox_original_properties[player][part.Name] = {
            CanCollide = part.CanCollide,
            Transparency = part.Transparency,
            Size = part.Size
        }
    end
end

local function restoredPart(player)
    if hitbox_original_properties[player] then
        for partName, properties in pairs(hitbox_original_properties[player]) do
            local part = player.Character and player.Character:FindFirstChild(partName)
            if part and part:IsA("BasePart") then
                part.CanCollide = properties.CanCollide
                part.Transparency = properties.Transparency
                part.Size = properties.Size
            end
        end
    end
end

local function findClosestPart(player, partName)
    if not player.Character then return nil end
    local characterParts = player.Character:GetChildren()
    for _, part in ipairs(characterParts) do
        if part:IsA("BasePart") and part.Name:lower():match(partName:lower()) then
            return part
        end
    end
    return nil
end

local function extendHitbox(player)
    for _, partName in ipairs(defaultBodyParts) do
        local part = player.Character and (player.Character:FindFirstChild(partName) or findClosestPart(player, partName))
        if part and part:IsA("BasePart") then
            savedPart(player, part)
            part.CanCollide = not noCollisionEnabled
            part.Transparency = hitboxTransparency / 10
            part.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
        end
    end
end

local function isEnemy(player)
    if teamCheck == "FFA" or teamCheck == "Everyone" then
        return true
    end
    local localPlayerTeam = LocalPlayer.Team
    return player.Team ~= localPlayerTeam
end

local function shouldExtendHitbox(player)
    return isEnemy(player)
end

local function updateHitboxes()
    for _, v in ipairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            if shouldExtendHitbox(v) then
                extendHitbox(v)
            else
                restoredPart(v)
            end
        end
    end
end

local function onCharacterAdded(character)
    task.wait(0.1)
    if hitboxEnabled then
        updateHitboxes()
    end
end

local function onPlayerAdded(player)
    player.CharacterAdded:Connect(onCharacterAdded)
    player.CharacterRemoving:Connect(function()
        restoredPart(player)
        hitbox_original_properties[player] = nil
    end)
end

local function checkForDeadPlayers()
    for player, properties in pairs(hitbox_original_properties) do
        if not player.Parent or not player.Character or not player.Character:IsDescendantOf(game) then
            restoredPart(player)
            hitbox_original_properties[player] = nil
        end
    end
end

Players.PlayerAdded:Connect(onPlayerAdded)

for _, player in ipairs(Players:GetPlayers()) do
    onPlayerAdded(player)
end

Tab:AddToggle({
    Name = "Enable Hitbox Expander",
    Default = false,
    Callback = function(enabled)
        hitboxEnabled = enabled
        if not enabled then
            for _, player in ipairs(Players:GetPlayers()) do
                restoredPart(player)
            end
            hitbox_original_properties = {}
        else
            updateHitboxes()
            coroutine.wrap(function()
                while hitboxEnabled do
                    updateHitboxes()
                    checkForDeadPlayers()
                    task.wait(0.1)
                end
            end)()
        end
    end    
})

Tab:AddSlider({
    Name = "Hitbox Size",
    Min = 1,
    Max = 25,
    Default = hitboxSize,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "Units",
    Callback = function(Value)
        hitboxSize = Value
        if hitboxEnabled then
            updateHitboxes()
        end
    end    
})


Tab:AddTextbox({
    Name = "Hitbox Size (Mobile)",
    Default = tostring(hitboxSize),
    TextDisappear = true,
    Callback = function(Value)
        local numericValue = tonumber(Value)
        if numericValue then
            hitboxSize = math.clamp(numericValue, 1, 25)
            if hitboxEnabled then
                updateHitboxes()
            end
        end
    end    
})


Tab:AddSlider({
    Name = "Hitbox Transparency",
    Min = 1,
    Max = 10,
    Default = hitboxTransparency,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "Transparency",
    Callback = function(Value)
        hitboxTransparency = Value
        if hitboxEnabled then
            updateHitboxes()
        end
    end    
})


Tab:AddTextbox({
    Name = "Hitbox Transparency (Mobile)",
    Default = tostring(hitboxTransparency),
    TextDisappear = true,
    Callback = function(Value)
        local numericValue = tonumber(Value)
        if numericValue then
            hitboxTransparency = math.clamp(numericValue, 1, 10)
            if hitboxEnabled then
                updateHitboxes()
            end
        end
    end    
})

        
Tab:AddToggle({
    Name = "No Collision",
    Default = false,
    Callback = function(Value)
        noCollisionEnabled = Value
        if hitboxEnabled then
            updateHitboxes()
        end
    end    
})











Tab = Window:MakeTab({
	Name = "Trolling",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})




Tab:AddParagraph("Warning","Use these features at your own risk, people may report.")



        
Section = Tab:AddSection({
	Name = "Player"
})




local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local AllBool = false
local selectedPlayer = nil
local dropdown
local loopTeleporting = false
local loopBringing = false
local spectating = false

local GetPlayer = function(Name)
    Name = Name:lower()
    if Name == "all" or Name == "others" then
        AllBool = true
        return
    elseif Name == "random" then
        local GetPlayers = Players:GetPlayers()
        if table.find(GetPlayers, Player) then table.remove(GetPlayers, table.find(GetPlayers, Player)) end
        return GetPlayers[math.random(#GetPlayers)]
    elseif Name ~= "random" and Name ~= "all" and Name ~= "others" then
        for _, x in next, Players:GetPlayers() do
            if x ~= Player then
                if x.Name:lower():match("^" .. Name) then
                    return x
                elseif x.DisplayName:lower():match("^" .. Name) then
                    return x
                end
            end
        end
    end
end

local Message = function(_Title, _Text, Time)
    game:GetService("StarterGui"):SetCore("SendNotification", {Title = _Title, Text = _Text, Duration = Time})
end

local SkidFling = function(TargetPlayer)
    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local RootPart = Humanoid and Humanoid.RootPart
    local TCharacter = TargetPlayer.Character
    local THumanoid = TCharacter and TCharacter:FindFirstChildOfClass("Humanoid")
    local TRootPart = THumanoid and THumanoid.RootPart
    local THead = TCharacter and TCharacter:FindFirstChild("Head")
    local Accessory = TCharacter and TCharacter:FindFirstChildOfClass("Accessory")
    local Handle = Accessory and Accessory:FindFirstChild("Handle")

    if Character and Humanoid and RootPart then
        if RootPart.Velocity.Magnitude < 50 then
            getgenv().OldPos = RootPart.CFrame
        end
        if THumanoid and THumanoid.Sit and not AllBool then
            return Message("Error Occurred", "Targeting is sitting", 5)
        end
        if THead then
            workspace.CurrentCamera.CameraSubject = THead
        elseif Handle then
            workspace.CurrentCamera.CameraSubject = Handle
        elseif THumanoid and TRootPart then
            workspace.CurrentCamera.CameraSubject = THumanoid
        end
        if not TCharacter:FindFirstChildWhichIsA("BasePart") then
            return
        end

        local FPos = function(BasePart, Pos, Ang)
            RootPart.CFrame = CFrame.new(BasePart.Position) * Pos * Ang
            Character:SetPrimaryPartCFrame(CFrame.new(BasePart.Position) * Pos * Ang)
            RootPart.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7)
            RootPart.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
        end

        local SFBasePart = function(BasePart)
            local TimeToWait = 2
            local Time = tick()
            local Angle = 0

            repeat
                if RootPart and THumanoid then
                    if BasePart.Velocity.Magnitude < 50 then
                        Angle = Angle + 100
                        FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(2.25, 1.5, -2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(-2.25, -1.5, 2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection, CFrame.Angles(math.rad(Angle), 0, 0))
                        task.wait()
                    else
                        FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, -THumanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, -TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0))
                        task.wait()
                        FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()
                    end
                else
                    break
                end
            until BasePart.Velocity.Magnitude > 500 or BasePart.Parent ~= TargetPlayer.Character or TargetPlayer.Parent ~= Players or not TargetPlayer.Character == TCharacter or THumanoid.Sit or Humanoid.Health <= 0 or tick() > Time + TimeToWait
        end

        workspace.FallenPartsDestroyHeight = 0/0

        local BV = Instance.new("BodyVelocity")
        BV.Name = "EpixVel"
        BV.Parent = RootPart
        BV.Velocity = Vector3.new(9e8, 9e8, 9e8)
        BV.MaxForce = Vector3.new(1/0, 1/0, 1/0)

        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

        if TRootPart and THead then
            if (TRootPart.CFrame.p - THead.CFrame.p).Magnitude > 5 then
                SFBasePart(THead)
            else
                SFBasePart(TRootPart)
            end
        elseif TRootPart then
            SFBasePart(TRootPart)
        elseif THead then
            SFBasePart(THead)
        elseif Handle then
            SFBasePart(Handle)
        else
            return Message("Error Occurred", "Target is missing everything", 5)
        end

        BV:Destroy()
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        workspace.CurrentCamera.CameraSubject = Humanoid

        repeat
            RootPart.CFrame = getgenv().OldPos * CFrame.new(0, .5, 0)
            Character:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, .5, 0))
            Humanoid:ChangeState("GettingUp")
            table.foreach(Character:GetChildren(), function(_, x)
                if x:IsA("BasePart") then
                    x.Velocity, x.RotVelocity = Vector3.new(), Vector3.new()
                end
            end)
            task.wait()
        until (RootPart.Position - getgenv().OldPos.p).Magnitude < 25
        workspace.FallenPartsDestroyHeight = getgenv().FPDH
    else
        return Message("Error Occurred", "Random error", 5)
    end
end

local function GetPlayerNames()
    local playerNames = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Name ~= Player.Name then
            table.insert(playerNames, player.Name)
        end
    end
    return playerNames
end

local function refreshPlayerList()
    local playerNames = GetPlayerNames()
    dropdown:UpdateOptions(playerNames)
end

local function spectatePlayer(player)
    if player and player.Character then
        local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            game.Workspace.CurrentCamera.CameraSubject = humanoid
            game.Workspace.CurrentCamera.CameraType = Enum.CameraType.Attach
        end
    end
end

local function stopSpectating()
    local localPlayer = Players.LocalPlayer
    local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        game.Workspace.CurrentCamera.CameraSubject = humanoid
        game.Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end
end

local function teleportToPlayer()
    if selectedPlayer then
        local character = selectedPlayer.Character
        if character then
            local humanoidRootPart = character:WaitForChild("HumanoidRootPart", 10)
            if humanoidRootPart then
                local localCharacter = Players.LocalPlayer.Character
                if localCharacter then
                    local localHumanoidRootPart = localCharacter:FindFirstChild("HumanoidRootPart")
                    if localHumanoidRootPart then
                        localHumanoidRootPart.CFrame = humanoidRootPart.CFrame
                    end
                end
            end
        end
    end
end

local function loopTeleportToPlayer()
    loopTeleporting = true
    while loopTeleporting do
        teleportToPlayer()
        task.wait(0.5)
    end
end

local function stopLoopTeleport()
    loopTeleporting = false
end

local function teleportPlayerToMe()
    if selectedPlayer then
        local character = selectedPlayer.Character
        if character then
            local humanoidRootPart = character:WaitForChild("HumanoidRootPart", 10)
            if humanoidRootPart then
                local localCharacter = Players.LocalPlayer.Character
                if localCharacter then
                    local localHumanoidRootPart = localCharacter:FindFirstChild("HumanoidRootPart")
                    if localHumanoidRootPart then
                        humanoidRootPart.CFrame = localHumanoidRootPart.CFrame
                    end
                end
            end
        end
    end
end

local function loopBringPlayer()
    loopBringing = true
    while loopBringing do
        teleportPlayerToMe()
        task.wait(0)
    end
end

local function stopLoopBring()
    loopBringing = false
end

Tab:AddButton({
    Name = "Refresh List",
    Callback = refreshPlayerList
})



local dropdownOptions = GetPlayerNames()
dropdown = Tab:AddDropdown({
    Name = "Select Player",
    Default = dropdownOptions[1] or "",
    Options = dropdownOptions,
    Callback = function(Value)
        selectedPlayer = GetPlayer(Value)
        print("Selected Player: " .. (selectedPlayer and selectedPlayer.Name or "None"))
    end
})

Section = Tab:AddSection({
	Name = "Fling"
})




Tab:AddButton({
    Name = "Fling Selected Player",
    Callback = function()
        if selectedPlayer then
            SkidFling(selectedPlayer)
        else
            Message("Error", "Please select a player first.", 5)
        end
    end
})

Tab:AddButton({
    Name = "Fling All Players",
    Callback = function()
        for _, player in ipairs(Players:GetPlayers()) do
            if player.Name ~= Player.Name then
                SkidFling(player)
            end
        end
    end
})

Section = Tab:AddSection({
	Name = "Spectate"
})


Tab:AddToggle({
    Name = "Spectate Selected Player",
    Default = false,
    Callback = function(isChecked)
        if selectedPlayer then
            if isChecked then
                spectatePlayer(selectedPlayer)
            else
                stopSpectating()
            end
        end
    end
})

Section = Tab:AddSection({
	Name = "Teleport"
})


Tab:AddButton({
    Name = "Teleport to Selected Player",
    Callback = teleportToPlayer
})

Tab:AddToggle({
    Name = "Loop Teleport to Selected Player",
    Default = false,
    Callback = function(isChecked)
        if isChecked then
            loopTeleportToPlayer()
        else
            stopLoopTeleport()
        end
    end
})

Tab:AddToggle({
    Name = "Loop Bring Selected Player",
    Default = false,
    Callback = function(isChecked)
        if isChecked then
            loopBringPlayer()
        else
            stopLoopBring()
        end
    end
})

Players.PlayerAdded:Connect(function()
    refreshPlayerList()
end)

Players.PlayerRemoving:Connect(function()
    refreshPlayerList()
end)







Tab = Window:MakeTab({
	Name = "Misc",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})


Section = Tab:AddSection({
	Name = "Switch teams"
})




Tab:AddDropdown({
    Name = "Team Selection",
    Default = "Prisoner",
    Options = {"Prisoner", "Civilian", "Police"},
    Callback = function(Value)
        selectedTeam = Value
    end    
})

Tab:AddButton({
    Name = "Switch teams",
    Callback = function()
        local args = {
            [1] = selectedTeam
        }
        game:GetService("ReplicatedStorage"):WaitForChild("TeamChangeRequestEvent"):FireServer(unpack(args))
    end    
})






Section = Tab:AddSection({
	Name = "Promo Codes"
})



promoCodes = {
    "Aim",
    "ELECTRICTRIC",
    "JEWELRY",
    "NIGHTCLUB",
    "SPIN",
    "WINTER",
}

Tab:AddToggle({
    Name = "Redeem all Promo Codes",
    Default = false,
    Callback = function(Value)
        if Value then
            for _, code in ipairs(promoCodes) do
                local args = {
    [1] = code
}

game:GetService("ReplicatedStorage"):WaitForChild("codeEvent"):FireServer(unpack(args))

                wait(0.5) 
            end
        end
    end    
})








Section = Tab:AddSection({
	Name = "Time of Day"
})



Tab:AddToggle({
	Name = "Always day",
	Default = false,
	Callback = function(Value)
        if Value then
		game.Lighting:SetMinutesAfterMidnight(720)
        end
	end    
})




Tab:AddToggle({
	Name = "Always Night",
	Default = false,
	Callback = function(Value)
        if Value then
		game.Lighting:SetMinutesAfterMidnight(0)
        end
	end    
})





Tab = Window:MakeTab({
	Name = "Vehicle",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})






Section = Tab:AddSection({
	Name = "Purchase Car"
})




local carNames = {
    ["Caprice"] = {name = "Civ car 1", price = 500},
    ["Tahoe"] = {name = "Civ car 11", price = 14000},
    ["Claren"] = {name = "Civ car 12", price = 1150000},
    ["Challenger Hellcat"] = {name = "Civ car 13", price = 60000},
    ["Military Humvee"] = {name = "Civ car 15", price = 3500000},
    ["ATV"] = {name = "Civ car 16", price = 87500},
    ["Express Van"] = {name = "Civ car 17", price = 45000},
    ["Chrysler"] = {name = "Civ car 18", price = 100000},
    ["Aventadors"] = {name = "Civ car 19", price = 2650000},
    ["Charger"] = {name = "Civ car 2", price = 40000},
    ["Cullina"] = {name = "Civ car 20", price = 1220000},
    ["Demonz 170"] = {name = "Civ car 21", price = 1360000},
    ["Urus"] = {name = "Civ car 22", price = 465000},
    ["Chiron"] = {name = "Civ car 23", price = 8000000},
    ["Competition"] = {name = "Civ car 24", price = 213000},
    ["Raptor"] = {name = "Civ car 4", price = 20000},
    ["Hellcat"] = {name = "Civ car 6", price = 80000},
    ["Camaro"] = {name = "Civ car 7", price = 40000},
    ["Trackhawk"] = {name = "Civ car 9", price = 100000},
}

local carDisplayNames = {}
for realName, data in pairs(carNames) do
    table.insert(carDisplayNames, realName .. " ($" .. data.price .. ")")
end

local selectedCar = carNames[carDisplayNames[1]:match("^(.-) %(")].name
local selectedPrice = carNames[carDisplayNames[1]:match("^(.-) %(")].price

Tab:AddDropdown({
    Name = "Select Car",
    Default = carDisplayNames[1],
    Options = carDisplayNames,
    Callback = function(Value)
        local realName = Value:match("^(.-) %(")
        selectedCar = carNames[realName].name
        selectedPrice = carNames[realName].price
    end    
})

Tab:AddButton({
    Name = "Buy Car",
    Callback = function()
        local args = {
            [1] = selectedCar,
            [2] = selectedPrice
        }

        game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("BuyCar"):FireServer(unpack(args))
    end    
})







Section = Tab:AddSection({
	Name = "Spawn Car"
})


local carNames = {
    ["Caprice"] = "Civ car 1",
    ["Tahoe"] = "Civ car 11",
    ["Claren"] = "Civ car 12",
    ["Challenger Hellcat"] = "Civ car 13",
    ["Military Humvee"] = "Civ car 15",
    ["ATV"] = "Civ car 16",
    ["Express Van"] = "Civ car 17",
    ["Chrysler"] = "Civ car 18",
    ["Aventadors"] = "Civ car 19",
    ["Charger"] = "Civ car 2",
    ["Cullina"] = "Civ car 20",
    ["Demonz 170"] = "Civ car 21",
    ["Urus"] = "Civ car 22",
    ["Chiron"] = "Civ car 23",
    ["Competition"] = "Civ car 24",
    ["Raptor"] = "Civ car 4",
    ["Hellcat"] = "Civ car 6",
    ["Camaro"] = "Civ car 7",
    ["Trackhawk"] = "Civ car 9"
}

local carDisplayNames = {}
for name in pairs(carNames) do
    table.insert(carDisplayNames, name)
end

local selectedCar = carNames[carDisplayNames[1]]
local selectedColor = Color3.fromRGB(255, 0, 0)

Tab:AddDropdown({
    Name = "Select Car",
    Default = carDisplayNames[1],
    Options = carDisplayNames,
    Callback = function(Value)
        selectedCar = carNames[Value]
    end    
})

Tab:AddColorpicker({
    Name = "Colorpicker",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(Value)
        selectedColor = Value
    end	  
})

Tab:AddButton({
    Name = "Spawn Car",
    Callback = function()
        local args = {
            [1] = selectedCar,
            [2] = 500,
            [3] = selectedColor
        }

        game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("BuyCar"):FireServer(unpack(args))
    end    
})







Tab = Window:MakeTab({
    Name = "Car Mods",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local function GetVehicleFromDescendant(Descendant)
    return Descendant:FindFirstAncestor(LocalPlayer.Name .. "\'s Car") or
           (Descendant:FindFirstAncestor("Body") and Descendant:FindFirstAncestor("Body").Parent) or
           (Descendant:FindFirstAncestor("Misc") and Descendant:FindFirstAncestor("Misc").Parent) or
           Descendant:FindFirstAncestorWhichIsA("Model")
end

local function TeleportVehicle(CoordinateFrame)
    local Parent = LocalPlayer.Character.Parent
    local Vehicle = GetVehicleFromDescendant(LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid").SeatPart)
    LocalPlayer.Character.Parent = Vehicle
    local success, response = pcall(function()
        return Vehicle:SetPrimaryPartCFrame(CoordinateFrame)
    end)
    if not success then
        return Vehicle:MoveTo(CoordinateFrame.Position)
    end
end






SpeedSection = Tab:AddSection({
    Name = "Acceleration"
})

local velocityEnabled = true

local velocityMult = 0.025

Tab:AddSlider({  
    Name = "Acceleration Speed",
    Min = 0,
    Max = 10,
    Default = velocityMult * 1000,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "Multiplier",
    Callback = function(v)
        velocityMult = v / 1000
    end
})

local velocityEnabledKeyCode = Enum.KeyCode.W

Tab:AddToggle({  
    Name = "Enable Accleration",
    KeyCode = velocityEnabledKeyCode,
    Callback = function()
        if not velocityEnabled then
            return
        end
        while UserInputService:IsKeyDown(velocityEnabledKeyCode) do
            task.wait(0)
            local Character = LocalPlayer.Character
            if Character and typeof(Character) == "Instance" then
                local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
                if Humanoid and typeof(Humanoid) == "Instance" then
                    local SeatPart = Humanoid.SeatPart
                    if SeatPart and typeof(SeatPart) == "Instance" and SeatPart:IsA("VehicleSeat") then
                        SeatPart.AssemblyLinearVelocity = SeatPart.AssemblyLinearVelocity * Vector3.new(1 + velocityMult, 1, 1 + velocityMult)
                    end
                end
            end
            if not velocityEnabled then
                break
            end
        end
    end,
    BindCallback = function(v)
        velocityEnabledKeyCode = v.KeyCode
    end
})

local qbEnabledKeyCode = Enum.KeyCode.S
local velocityMult2 = 150e-3


local qbEnabledKeyCode = Enum.KeyCode.S
local velocityMult2 = 150e-3











Section = Tab:AddSection({
    Name = "Springs"
})

Tab:AddToggle({
    Name = "Enable Springs",
    Default = false,
    Callback = function(v)
        local Character = LocalPlayer.Character
        if Character and typeof(Character) == "Instance" then
            local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
            if Humanoid and typeof(Humanoid) == "Instance" then
                local SeatPart = Humanoid.SeatPart
                if SeatPart and typeof(SeatPart) == "Instance" and SeatPart:IsA("VehicleSeat") then
                    local Vehicle = GetVehicleFromDescendant(SeatPart)
                    for _, SpringConstraint in pairs(Vehicle:GetDescendants()) do
                        if SpringConstraint:IsA("SpringConstraint") then
                            SpringConstraint.Visible = v
                        end
                    end
                end
            end
        end
    end
})







Tab = Window:MakeTab({
	Name = "Spy",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})





Section = Tab:AddSection({
	Name = "Select Player"
})



local Players = game:GetService("Players")
LocalPlayer = Players.LocalPlayer
local selectedPlayerName = "None"

local Dropdown
local function getPlayerNames()
    local playerNames = {"None"}
    for _, player in ipairs(Players:GetPlayers()) do
        table.insert(playerNames, player.Name)
    end
    return playerNames
end

local function updateDropdown()
    if Dropdown then
        Dropdown.Options = getPlayerNames()
    end
end


Tab:AddButton({
    Name = "Refresh Player List",
    Callback = function()
        updateDropdown()
    end    
})


Dropdown = Tab:AddDropdown({
    Name = "Select Player",
    Default = "None",
    Options = getPlayerNames(),
    Callback = function(Value)
        selectedPlayerName = Value
    end    
})


local function getPlayerInventory(player)
    if player and player:FindFirstChild("Backpack") then
        return player.Backpack:GetChildren()
    end
    return {}
end

local function getPlayerMoney(player)
    if player and player:FindFirstChild("stats") and player.stats:FindFirstChild("Money") then
        return player.stats.Money.Value
    end
    return 0
end

local function getPlayerBounty(player)
    if player and player:FindFirstChild("stats") and player.stats:FindFirstChild("Bounty") then
        return player.stats.Bounty.Value
    end
    return 0
end

local function getPlayerExperience(player)
    if player and player:FindFirstChild("PlayerData") and player.PlayerData:FindFirstChild("Experience") then
        return player.PlayerData.Experience.Value
    end
    return 0
end

local function getPlayerLevel(player)
    if player and player:FindFirstChild("PlayerData") and player.PlayerData:FindFirstChild("Level") then
        return player.PlayerData.Level.Value
    end
    return 0
end


Section = Tab:AddSection({
	Name = "Spys"
})

Tab:AddButton({
    Name = "Show Inventory",
    Callback = function()
        local selectedPlayer = Players:FindFirstChild(selectedPlayerName)
        if selectedPlayer and selectedPlayerName ~= "None" then
            local inventoryItems = getPlayerInventory(selectedPlayer)
            local itemList = {}
            for _, item in ipairs(inventoryItems) do
                if item.Name ~= "Tools" and item.Name ~= "LocalFootsteps" then
                    table.insert(itemList, item.Name)
                end
            end
            local itemsString = table.concat(itemList, ", ") or "No items in backpack."
            OrionLib:MakeNotification({
                Name = selectedPlayer.Name,
                Content = itemsString,
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        else
            OrionLib:MakeNotification({
                Name = "Error",
                Content = "No player selected or player not found.",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        end
    end    
})

Tab:AddButton({
    Name = "Show Money",
    Callback = function()
        local selectedPlayer = Players:FindFirstChild(selectedPlayerName)
        if selectedPlayer and selectedPlayerName ~= "None" then
            local moneyAmount = getPlayerMoney(selectedPlayer)
            OrionLib:MakeNotification({
                Name = selectedPlayer.Name,
                Content = "Money: " .. moneyAmount,
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        else
            OrionLib:MakeNotification({
                Name = "Error",
                Content = "No player selected or player not found.",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        end
    end    
})

Tab:AddButton({
    Name = "Show Bounty",
    Callback = function()
        local selectedPlayer = Players:FindFirstChild(selectedPlayerName)
        if selectedPlayer and selectedPlayerName ~= "None" then
            local bountyAmount = getPlayerBounty(selectedPlayer)
            OrionLib:MakeNotification({
                Name = selectedPlayer.Name,
                Content = "Bounty: " .. bountyAmount,
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        else
            OrionLib:MakeNotification({
                Name = "Error",
                Content = "No player selected or player not found.",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        end
    end    
})

Tab:AddButton({
    Name = "Show Experience",
    Callback = function()
        local selectedPlayer = Players:FindFirstChild(selectedPlayerName)
        if selectedPlayer and selectedPlayerName ~= "None" then
            local experienceAmount = getPlayerExperience(selectedPlayer)
            OrionLib:MakeNotification({
                Name = selectedPlayer.Name,
                Content = "Experience: " .. experienceAmount,
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        else
            OrionLib:MakeNotification({
                Name = "Error",
                Content = "No player selected or player not found.",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        end
    end    
})

Tab:AddButton({
    Name = "Show Level",
    Callback = function()
        local selectedPlayer = Players:FindFirstChild(selectedPlayerName)
        if selectedPlayer and selectedPlayerName ~= "None" then
            local levelAmount = getPlayerLevel(selectedPlayer)
            OrionLib:MakeNotification({
                Name = selectedPlayer.Name,
                Content = "Level: " .. levelAmount,
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        else
            OrionLib:MakeNotification({
                Name = "Error",
                Content = "No player selected or player not found.",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
        end
    end    
})

Players.PlayerAdded:Connect(function()
    updateDropdown()
end)

Players.PlayerRemoving:Connect(function()
    updateDropdown()
end)

updateDropdown()











Tab = Window:MakeTab({
	Name = "Other",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})




Section = Tab:AddSection({
	Name = "Btools"
})




Tab:AddButton({
	Name = "Get Btools",
	Callback = function()
		local player = game.Players.LocalPlayer

		local a = Instance.new("HopperBin") 
		a.BinType = 1 
		a.Parent = player.Backpack

		a = Instance.new("HopperBin") 
		a.BinType = 4 
		a.Parent = player.Backpack

		a = Instance.new("HopperBin") 
		a.BinType = 3 
		a.Parent = player.Backpack
	end    
})

Tab:AddButton({
	Name = "Destroy Btools",
	Callback = function()
		local player = game.Players.LocalPlayer

		for _, item in pairs(player.Backpack:GetChildren()) do
			if item:IsA("HopperBin") then
				item:Destroy()
			end
		end
	end    
})







Section = Tab:AddSection({
	Name = "Extra"
})

Tab:AddSlider({
	Name = "FOV",
	Min = 77,
	Max = 150,
	Default = 5,
	Color = Color3.fromRGB(255,255,255),
	Increment = 1,
	ValueName = "units",
	Callback = function(Value)
        if Value then
		game.Workspace.CurrentCamera.FieldOfView = Value
        end
	end    
})



        

Tab:AddButton({
	Name = "Inf Yield",
	Callback = function()
      		loadstring(game:HttpGet('https://[Log in to view URL]'))()
  	end    
})


Tab:AddButton({
	Name = "Copy Cframe",
	Callback = function()
      		local player = game.Players.LocalPlayer


local function copyToClipboard(text)
    setclipboard(text)
end


local function copyPosition()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local position = player.Character.HumanoidRootPart.Position
        local positionText = string.format("%f, %f, %f", position.X, position.Y, position.Z)
        copyToClipboard(positionText)
    end
end


copyPosition()
  	end    
})










Tab = Window:MakeTab({
	Name = "Player",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})








local Players = game.Players
local LocalPlayer = Players.LocalPlayer
local speedValue = 16
local isSpeedEnabled = false

local function setWalkSpeed()
    if isSpeedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = speedValue
    end
end

LocalPlayer.CharacterAdded:Connect(function(character)
    character:WaitForChild("Humanoid")
    setWalkSpeed()
end)

Tab:AddToggle({
    Name = "Enable Speed",
    Default = false,
    Callback = function(Value)
        isSpeedEnabled = Value
        if not Value then
            LocalPlayer.Character.Humanoid.WalkSpeed = 16
        else
            setWalkSpeed()
        end
    end    
})

Tab:AddSlider({
    Name = "Speed",
    Min = 16,
    Max = 300,
    Default = 16,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "unit",
    Callback = function(Value)
        speedValue = Value
        setWalkSpeed()
    end    
})

Tab:AddTextbox({
    Name = "Speed (Mobile)",
    Default = "16",
    TextDisappear = true,
    Callback = function(Value)
        local numValue = tonumber(Value)
        if numValue then
            speedValue = numValue
            setWalkSpeed()
        end
    end
})

local function onHumanoidAdded(humanoid)
    humanoid.Died:Connect(function()
        LocalPlayer.CharacterAdded:Wait()
        setWalkSpeed()
    end)
    setWalkSpeed()
end

if LocalPlayer.Character then
    local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        onHumanoidAdded(humanoid)
    end
end

LocalPlayer.CharacterAdded:Connect(function(character)
    character:WaitForChild("Humanoid")
    onHumanoidAdded(character:FindFirstChildOfClass("Humanoid"))
end)

Players.PlayerAdded:Connect(function()
    if LocalPlayer.Character then
        LocalPlayer.Character:WaitForChild("Humanoid").Changed:Connect(function()
            setWalkSpeed()
        end)
    end
end)

Section = Tab:AddSection({
    Name = "Inf Jump"
})

local Player = game:GetService('Players').LocalPlayer
local UIS = game:GetService('UserInputService')

_G.JumpHeight = 50
local jumpEnabled = false

Tab:AddToggle({
    Name = "Enable Inf Jump",
    Default = false,
    Callback = function(Value)
        jumpEnabled = Value
    end    
})

Tab:AddSlider({
    Name = "Jump Power",
    Min = 0,
    Max = 200,
    Default = 50,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "jump power",
    Callback = function(Value)
        _G.JumpHeight = Value
    end    
})

Tab:AddTextbox({
    Name = "Jump Power (Mobile)",
    Default = "50",
    TextDisappear = true,
    Callback = function(Value)
        local numValue = tonumber(Value)
        if numValue then
            _G.JumpHeight = numValue
        end
    end
})

function Action(Object, Function)
    if Object ~= nil then Function(Object) end
end

UIS.InputBegan:connect(function(UserInput)
    if jumpEnabled and UserInput.UserInputType == Enum.UserInputType.Keyboard and UserInput.KeyCode == Enum.KeyCode.Space then
        Action(Player.Character.Humanoid, function(self)
            if self:GetState() == Enum.HumanoidStateType.Jumping or self:GetState() == Enum.HumanoidStateType.Freefall then
                Action(self.Parent.HumanoidRootPart, function(rootPart)
                    rootPart.Velocity = Vector3.new(0, _G.JumpHeight, 0)
                end)
            end
        end)
    end
end)

Section = Tab:AddSection({
    Name = "Flight"
})
repeat wait() 
    until game.Players.LocalPlayer and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:findFirstChild("Head") and game.Players.LocalPlayer.Character:findFirstChild("Humanoid") 
local mouse = game.Players.LocalPlayer:GetMouse() 
repeat wait() until mouse
local plr = game.Players.LocalPlayer 
local torso = plr.Character.Head 
local flying = false
local deb = true 
local ctrl = {f = 0, b = 0, l = 0, r = 0} 
local lastctrl = {f = 0, b = 0, l = 0, r = 0} 
local maxspeed = 400 
local speed = 5000 

function Fly() 
    local bg = Instance.new("BodyGyro", torso) 
    bg.P = 9e4 
    bg.maxTorque = Vector3.new(9e9, 9e9, 9e9) 
    bg.cframe = torso.CFrame 
    local bv = Instance.new("BodyVelocity", torso) 
    bv.velocity = Vector3.new(0,0.1,0) 
    bv.maxForce = Vector3.new(9e9, 9e9, 9e9) 
    repeat wait() 
        plr.Character.Humanoid.PlatformStand = true 
        if ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0 then 
            speed = speed + 0.5 + (speed / maxspeed) 
            if speed > maxspeed then 
                speed = maxspeed 
            end 
        elseif not (ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0) and speed ~= 0 then 
            speed = speed - 1 
            if speed < 0 then 
                speed = 0 
            end 
        end 
        if (ctrl.l + ctrl.r) ~= 0 or (ctrl.f + ctrl.b) ~= 0 then 
            bv.velocity = ((game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (ctrl.f + ctrl.b)) + ((game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(ctrl.l + ctrl.r, (ctrl.f + ctrl.b) * 0.2, 0).p) - game.Workspace.CurrentCamera.CoordinateFrame.p)) * speed 
            lastctrl = {f = ctrl.f, b = ctrl.b, l = ctrl.l, r = ctrl.r} 
        elseif (ctrl.l + ctrl.r) == 0 and (ctrl.f + ctrl.b) == 0 and speed ~= 0 then 
            bv.velocity = ((game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (lastctrl.f + lastctrl.b)) + ((game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(lastctrl.l + lastctrl.r, (lastctrl.f + lastctrl.b) * 0.2, 0).p) - game.Workspace.CurrentCamera.CoordinateFrame.p)) * speed 
        else 
            bv.velocity = Vector3.new(0, 0.1, 0) 
        end 
        bg.cframe = game.Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((ctrl.f + ctrl.b) * 50 * speed / maxspeed), 0, 0) 
    until not flying 
    ctrl = {f = 0, b = 0, l = 0, r = 0} 
    lastctrl = {f = 0, b = 0, l = 0, r = 0} 
    speed = 0 
    bg:Destroy() 
    bv:Destroy() 
    plr.Character.Humanoid.PlatformStand = false 
end 

local ToggleFlight = false
local Speed = 5000

Tab:AddToggle({
    Name = "Enable Flight",
    Default = false,
    Callback = function(Value)
        ToggleFlight = Value
        if ToggleFlight then
            flying = true
            Fly()
        else
            flying = false
        end
    end    
})

Tab:AddSlider({
    Name = "Flight Speed",
    Min = 0,
    Max = 300,
    Default = 100,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "Speed",
    Callback = function(Value)
        Speed = Value
        if Speed > 300 then
            Speed = 300
        end
        maxspeed = Speed
    end    
})

Tab:AddTextbox({
    Name = "Flight Speed (Mobile)",
    Default = "100",
    TextDisappear = true,
    Callback = function(Value)
        Speed = tonumber(Value) or 100
        if Speed > 300 then
            Speed = 300
        end
        maxspeed = Speed
    end    
})

mouse.KeyDown:connect(function(key) 
    if ToggleFlight then
        if key:lower() == "g" then 
            if flying then 
                flying = false 
            else 
                flying = true 
                Fly() 
            end 
        elseif key:lower() == "w" then 
            ctrl.f = 1 
        elseif key:lower() == "s" then 
            ctrl.b = -1 
        elseif key:lower() == "a" then 
            ctrl.l = -1 
        elseif key:lower() == "d" then 
            ctrl.r = 1 
        end
    end
end)

mouse.KeyUp:connect(function(key) 
    if ToggleFlight then
        if key:lower() == "w" then 
            ctrl.f = 0 
        elseif key:lower() == "s" then 
            ctrl.b = 0 
        elseif key:lower() == "a" then 
            ctrl.l = 0 
        elseif key:lower() == "d" then 
            ctrl.r = 0 
        end 
    end
end)

Fly()


local Section = Tab:AddSection({
	Name = "No Clip"
})






-- Variables
local noClip = false -- No-clip toggle variable
local canNoClip = false -- Determines if no-clip can be activated based on the toggle
local player = game.Players.LocalPlayer -- Get the local player

-- Function to enable or disable no-clip based on the state
local function updateNoClip()
    local character = player.Character
    if character then
        for _, part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide ~= nil then
                part.CanCollide = not noClip -- Set CanCollide property based on no-clip state
            end
        end
    end
end

-- Function to toggle no-clip
local function toggleNoClip()
    if canNoClip then -- Check if toggle is on
        noClip = not noClip -- Toggle the no-clip state
        updateNoClip() -- Update character collision state
    end
end

-- Function to handle new character
local function onCharacterAdded(character)
    character:WaitForChild("HumanoidRootPart") -- Ensure the character has loaded
    updateNoClip() -- Apply the no-clip state to the new character
end

-- Add the toggle to the UI
Tab:AddToggle({
    Name = "No-Clip",
    Default = false,
    Callback = function(Value)
        canNoClip = Value -- Update canNoClip state based on toggle
        noClip = Value -- Directly set no-clip based on toggle state
        updateNoClip() -- Update character collision state
    end
})

-- Add the keybind to the UI
Tab:AddBind({
    Name = "No-Clip Keybind",
    Default = Enum.KeyCode.E, -- Default keybind is E
    Hold = false,
    Callback = function()
        toggleNoClip() -- Toggle no-clip when keybind is pressed, only if the toggle is enabled
    end    
})

-- Update no-clip state in real-time
game:GetService("RunService").Stepped:Connect(function()
    if noClip then
        -- If no-clip is enabled, disable collisions for all character parts
        local character = player.Character
        if character then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide ~= nil then
                    part.CanCollide = false
                end
            end
        end
    end
end)

-- Listen for character respawn and update no-clip state
player.CharacterAdded:Connect(onCharacterAdded)
if player.Character then
    onCharacterAdded(player.Character) -- Apply settings to the current character if it already exists
end












Tab = Window:MakeTab({
	Name = "Esp",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})




Section = Tab:AddSection({
	Name = "Name Esp"
})




        

local function API_Check()
    if Drawing == nil then
        return "No"
    else
        return "Yes"
    end
end

local Find_Required = API_Check()

if Find_Required == "No" then
    return
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera

local Typing = false

_G.ESPVisible = true
_G.TextColor = Color3.fromRGB(255, 255, 255) -- Default text color
_G.TextSize = 14
_G.Center = true
_G.Outline = false
_G.TextTransparency = 0.7
_G.TextFont = Drawing.Fonts.UI

local function CreateESP()
    local ESPs = {}

    local function UpdateESP(v, ESP)
        if workspace:FindFirstChild(v.Name) and workspace[v.Name]:FindFirstChild("HumanoidRootPart") then
            local Vector, OnScreen = Camera:WorldToViewportPoint(workspace[v.Name]:WaitForChild("Head").Position)
            ESP.Position = Vector2.new(Vector.X, Vector.Y - 25)
            ESP.Text = v.Name
            ESP.Visible = OnScreen and _G.ESPVisible
            ESP.Color = _G.TextColor -- Update color based on user selection
        else
            ESP.Visible = false
        end
    end

    for _, v in next, Players:GetPlayers() do
        if v.Name ~= Players.LocalPlayer.Name then
            local ESP = Drawing.new("Text")
            ESP.Size = _G.TextSize
            ESP.Center = _G.Center
            ESP.Color = _G.TextColor
            ESP.Transparency = _G.TextTransparency
            ESP.Font = _G.TextFont
            
            ESPs[v.UserId] = ESP
            
            RunService.RenderStepped:Connect(function()
                UpdateESP(v, ESP)
            end)

            Players.PlayerRemoving:Connect(function(removedPlayer)
                if removedPlayer == v then
                    ESP:Remove()
                    ESPs[v.UserId] = nil
                end
            end)
        end
    end

    Players.PlayerAdded:Connect(function(player)
        player.CharacterAdded:Connect(function()
            if player.Name ~= Players.LocalPlayer.Name then
                local ESP = Drawing.new("Text")
                ESP.Size = _G.TextSize
                ESP.Center = _G.Center
                ESP.Color = _G.TextColor
                ESP.Transparency = _G.TextTransparency
                ESP.Font = _G.TextFont
                
                ESPs[player.UserId] = ESP
                
                RunService.RenderStepped:Connect(function()
                    UpdateESP(player, ESP)
                end)

                Players.PlayerRemoving:Connect(function(removedPlayer)
                    if removedPlayer == player then
                        ESP:Remove()
                        ESPs[player.UserId] = nil
                    end
                end)
            end
        end)
    end)
end

-- Add the toggle to control ESP visibility
Tab:AddToggle({
    Name = "Name Esp",
    Default = false,
    Callback = function(Value)
        _G.ESPVisible = Value
    end    
})

-- Add the color picker for ESP color selection
Tab:AddColorpicker({
    Name = "Name Color Picker",
    Default = Color3.fromRGB(255, 255, 255), -- Default to white
    Callback = function(Value)
        _G.TextColor = Value -- Update the text color
    end	  
})

UserInputService.InputBegan:Connect(function(Input)
    if Input.KeyCode == Enum.KeyCode.Tab and not Typing then
        _G.ESPVisible = not _G.ESPVisible
    end
end)

local Success, Errored = pcall(CreateESP)

if Errored and not Success then
    warn(Errored)
end







Section = Tab:AddSection({
	Name = "Box Esp"
})




local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local espEnabled = false
local espColor = Color3.fromRGB(255, 255, 255)

local function createESP(player)
    local character = player.Character or player.CharacterAdded:Wait()
    local box = Instance.new("BoxHandleAdornment")
    box.Size = Vector3.new(2, 5, 1)
    box.Color3 = espColor
    box.Transparency = 0.5
    box.AlwaysOnTop = true
    box.ZIndex = 2
    box.Parent = character

    local function updateBox()
        if character and character:FindFirstChild("HumanoidRootPart") then
            box.Adornee = character.HumanoidRootPart
            box.Color3 = espColor
            box.Size = Vector3.new(2, 5, 1)
        else
            box:Destroy()
        end
    end

    character:GetPropertyChangedSignal("Parent"):Connect(updateBox)
    RunService.Heartbeat:Connect(updateBox)
end

local function removeESP(player)
    if player.Character then
        local box = player.Character:FindFirstChildOfClass("BoxHandleAdornment")
        if box then
            box:Destroy()
        end
    end
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        wait(1)
        if espEnabled and player ~= Players.LocalPlayer then
            createESP(player)
        end
    end)
end)

Players.PlayerRemoving:Connect(function(player)
    removeESP(player)
end)

-- Ensure ESP is added for all existing players except the local player
for _, player in ipairs(Players:GetPlayers()) do
    if player ~= Players.LocalPlayer and player.Character and espEnabled then
        createESP(player)
    end
end

Tab:AddToggle({
    Name = "Box Esp",
    Default = false,
    Callback = function(Value)
        espEnabled = Value
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= Players.LocalPlayer then
                if Value then
                    if player.Character then
                        createESP(player)
                    end
                else
                    removeESP(player)
                end
            end
        end
    end
})

Tab:AddColorpicker({
    Name = "Box Color Picker",
    Default = Color3.fromRGB(255, 255, 255),
    Callback = function(Value)
        espColor = Value
        for _, player in ipairs(Players:GetPlayers()) do
            if player.Character then
                local box = player.Character:FindFirstChildOfClass("BoxHandleAdornment")
                if box then
                    box.Color3 = espColor
                end
            end
        end
    end
})





Section = Tab:AddSection({
	Name = "Distance Esp"
})






-- Dependencies
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

-- Get the local player and the camera
local localPlayer = Players.LocalPlayer
local currentCamera = Workspace.CurrentCamera

-- Variable to keep track of Distance ESP toggle state
local distanceESPEnabled = false

-- Container for BillboardGui objects
local distanceDisplays = {}

-- Default text color
_G.DistanceTextColor = Color3.fromRGB(255, 255, 255)

-- Function to calculate distance from the camera to a part
local function getDistanceFromCamera(part)
    return (part.Position - currentCamera.CFrame.Position).Magnitude
end

-- Function to create and display the BillboardGui
local function createDistanceDisplay(player)
    local character = player.Character
    if not character then return end

    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return end

    -- Create the BillboardGui
    local billboardGui = Instance.new("BillboardGui")
    billboardGui.Name = player.Name .. "_DistanceDisplay"
    billboardGui.Parent = humanoidRootPart
    billboardGui.Size = UDim2.new(0, 60, 0, 50) -- Size of the BillboardGui
    billboardGui.Adornee = humanoidRootPart
    billboardGui.AlwaysOnTop = true
    billboardGui.StudsOffset = Vector3.new(3, 0, 0) -- Position to the right of the player
    billboardGui.ClipsDescendants = true

    -- Create the TextLabel
    local textLabel = Instance.new("TextLabel")
    textLabel.Parent = billboardGui
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.TextColor3 = _G.DistanceTextColor
    textLabel.TextStrokeTransparency = 0.5
    textLabel.TextScaled = true
    textLabel.Text = "Distance: 0 "

    -- Update the distance display
    local function updateDistance()
        local distance = math.floor(getDistanceFromCamera(humanoidRootPart))
        textLabel.Text = string.format("Distance: %d ", distance)
    end

    -- Connect to RenderStepped to update the distance
    local renderConnection
    renderConnection = RunService.RenderStepped:Connect(function()
        if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then
            billboardGui:Destroy()
            if renderConnection then
                renderConnection:Disconnect()
            end
        else
            updateDistance()
        end
    end)

    -- Store the billboardGui in the distanceDisplays table
    distanceDisplays[player] = billboardGui
end

-- Function to handle player addition
local function onPlayerAdded(player)
    if distanceESPEnabled and player.Character then
        createDistanceDisplay(player)
    end
    player.CharacterAdded:Connect(function()
        if distanceESPEnabled then
            createDistanceDisplay(player)
        end
    end)
end

-- Function to handle player removal
local function onPlayerRemoving(player)
    if distanceDisplays[player] then
        distanceDisplays[player]:Destroy()
        distanceDisplays[player] = nil
    end
end

-- Toggle functionality
local function toggleDistanceESP(shouldEnable)
    if shouldEnable == distanceESPEnabled then return end

    -- Turn off Distance ESP
    if not shouldEnable then
        for _, display in pairs(distanceDisplays) do
            display:Destroy()
        end
        distanceDisplays = {}
        distanceESPEnabled = false
    else
        -- Turn on Distance ESP
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= localPlayer then
                local character = player.Character
                if character then
                    createDistanceDisplay(player)
                end
            end
        end

        -- Start listening for new players
        Players.PlayerAdded:Connect(onPlayerAdded)
        Players.PlayerRemoving:Connect(onPlayerRemoving)

        distanceESPEnabled = true
    end
end

-- Add the toggle for Distance ESP
Toggle = Tab:AddToggle({
    Name = "Distance Esp",  -- Title of the toggle
    Default = false,  -- Default value (off)
    Callback = function(Value)
        toggleDistanceESP(Value)  -- Call the function with the toggle value
    end,
})

-- Add the color picker for distance text color selection
Tab:AddColorpicker({
    Name = "Distance Color Picker",
    Default = Color3.fromRGB(255, 255, 255), -- Default to white
    Callback = function(Value)
        _G.DistanceTextColor = Value -- Update the text color
        for _, display in pairs(distanceDisplays) do
            if display:FindFirstChild("TextLabel") then
                display.TextLabel.TextColor3 = _G.DistanceTextColor -- Update existing displays
            end
        end
    end
})





Section = Tab:AddSection({
	Name = "Chams Esp"
})







Players = game:GetService("Players")
RunService = game:GetService("RunService")
LocalPlayer = Players.LocalPlayer 

-- Define settings table to hold ESP settings
local settings_tbl = {
    ESP_Enabled = false,  -- Set to false by default to ensure it's not enabled initially
    ESP_TeamCheck = false,
    Chams = true,
    Chams_Color = Color3.fromRGB(255, 255, 255),
    Chams_Transparency = 0.1,
    Chams_Glow_Color = Color3.fromRGB(255, 255, 255)
}

-- Function to destroy chams for a character
local function destroy_chams(char)
    for _, part in next, char:GetChildren() do 
        if part:IsA("BasePart") and part.Transparency ~= 1 then
            if part:FindFirstChild("Glow") and part:FindFirstChild("Chams") then
                part.Glow:Destroy()
                part.Chams:Destroy() 
            end 
        end 
    end 
end

-- Function to apply chams for a character
local function apply_chams(char)
    for _, part in next, char:GetChildren() do 
        if part:IsA("BasePart") and part.Transparency ~= 1 then
            if settings_tbl.Chams then
                if not part:FindFirstChild("Glow") and not part:FindFirstChild("Chams") then
                    local chams_box = Instance.new("BoxHandleAdornment", part)
                    chams_box.Name = "Chams"
                    chams_box.AlwaysOnTop = true 
                    chams_box.ZIndex = 4 
                    chams_box.Adornee = part 
                    chams_box.Color3 = settings_tbl.Chams_Color  -- Use the updated chams color
                    chams_box.Transparency = settings_tbl.Chams_Transparency
                    chams_box.Size = part.Size + Vector3.new(0.02, 0.02, 0.02)

                    local glow_box = Instance.new("BoxHandleAdornment", part)
                    glow_box.Name = "Glow"
                    glow_box.AlwaysOnTop = false 
                    glow_box.ZIndex = 3 
                    glow_box.Adornee = part 
                    glow_box.Color3 = settings_tbl.Chams_Glow_Color  -- Use the updated glow color
                    glow_box.Size = chams_box.Size + Vector3.new(0.13, 0.13, 0.13)
                end
            end
        end
    end
end

-- Function to refresh chams for all players except LocalPlayer
local function refresh_chams()
    for _, player in next, Players:GetPlayers() do 
        if player ~= LocalPlayer and player.Character then
            destroy_chams(player.Character)
            apply_chams(player.Character)
        end
    end
end

Tab:AddToggle({
    Name = "Chams Esp",  -- Title of the toggle
    Default = false,  -- Default value (off)
    Callback = function(value)
        settings_tbl.ESP_Enabled = value  -- Update the setting based on the toggle
        if not value then
            for _, player in next, Players:GetPlayers() do 
                if player ~= LocalPlayer and player.Character then
                    destroy_chams(player.Character)  -- Destroy chams when disabled
                end
            end
        else
            refresh_chams()  -- Apply chams when enabled
        end
    end,
})

Tab:AddColorpicker({
    Name = "Chams Color Picker",  -- Title of the color picker
    Default = settings_tbl.Chams_Color,  -- Default color
    Callback = function(color)
        print("Color selected:", color)
        settings_tbl.Chams_Color = color  -- Update the chams color
        settings_tbl.Chams_Glow_Color = color  -- Update the glow color
        if settings_tbl.ESP_Enabled then
            refresh_chams()  -- Refresh chams with the new color if enabled
        end
    end,
})

-- Event connections for player state changes
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        character:WaitForChild("Humanoid")
        if settings_tbl.ESP_Enabled and player ~= LocalPlayer then
            apply_chams(character)
        end
    end)
end)

Players.PlayerRemoving:Connect(function(player)
    if player.Character then
        destroy_chams(player.Character)
    end
end)

-- RunService loop to apply chams to players if ESP is enabled
RunService.Heartbeat:Connect(function()
    if settings_tbl.ESP_Enabled then
        for _, player in next, Players:GetPlayers() do 
            if player ~= LocalPlayer then
                if player.Character and
                   player.Character:FindFirstChild("HumanoidRootPart") and 
                   player.Character:FindFirstChild("Humanoid") and 
                   player.Character.Humanoid.Health > 0 then
                    apply_chams(player.Character)
                end
            end
        end
    end 
end)









Tab = Window:MakeTab({
	Name = "Settings",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})




Section = Tab:AddSection({
	Name = "Server"
})






Tab:AddButton({
    Name = "Rejoin Same Server",
    Callback = function()
        local ts = game:GetService("TeleportService")
        local p = game:GetService("Players").LocalPlayer
        ts:Teleport(game.PlaceId, p) 
    end
})




Tab:AddButton({
    Name = "Hop servers",
    Callback = function()

local PlaceID = game.PlaceId
local AllIDs = {}
local foundAnything = ""
local actualHour = os.date("!*t").hour
local Deleted = false
local File = pcall(function()
    AllIDs = game:GetService('HttpService'):JSONDecode(readfile("NotSameServers.json"))
end)
if not File then
    table.insert(AllIDs, actualHour)
    writefile("NotSameServers.json", game:GetService('HttpService'):JSONEncode(AllIDs))
end

function TPReturner()
    local Site
    if foundAnything == "" then
        Site = game.HttpService:JSONDecode(game:HttpGet('https://[Log in to view URL]' .. PlaceID .. '/servers/Public?sortOrder=Asc&limit=100'))
    else
        Site = game.HttpService:JSONDecode(game:HttpGet('https://[Log in to view URL]' .. PlaceID .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. foundAnything))
    end
    local ID = ""
    if Site.nextPageCursor and Site.nextPageCursor ~= "null" and Site.nextPageCursor ~= nil then
        foundAnything = Site.nextPageCursor
    end
    local num = 0
    for i,v in pairs(Site.data) do
        local Possible = true
        ID = tostring(v.id)
        if tonumber(v.maxPlayers) > tonumber(v.playing) then
            for _,Existing in pairs(AllIDs) do
                if num ~= 0 then
                    if ID == tostring(Existing) then
                        Possible = false
                    end
                else
                    if tonumber(actualHour) ~= tonumber(Existing) then
                        local delFile = pcall(function()
                            delfile("NotSameServers.json")
                            AllIDs = {}
                            table.insert(AllIDs, actualHour)
                        end)
                    end
                end
                num = num + 1
            end
            if Possible == true then
                table.insert(AllIDs, ID)
                wait()
                pcall(function()
                    writefile("NotSameServers.json", game:GetService('HttpService'):JSONEncode(AllIDs))
                    wait()
                    game:GetService("TeleportService"):TeleportToPlaceInstance(PlaceID, ID, game.Players.LocalPlayer)
                end)
                wait(4)
            end
        end
    end
end

function Teleport()
    while wait() do
        pcall(function()
            TPReturner()
            if foundAnything ~= "" then
                TPReturner()
            end
        end)
    end
end

Teleport()
    end
})


Tab:AddButton({
    Name = "Join server with lowest players",
    Callback = function()
        local Http = game:GetService("HttpService")
        local TPS = game:GetService("TeleportService")
        local Api = "https://[Log in to view URL]"
        
        local _place = game.PlaceId
        local _servers = Api.._place.."/servers/Public?sortOrder=Asc&limit=100"
        function ListServers(cursor)
            local Raw = game:HttpGet(_servers .. ((cursor and "&cursor="..cursor) or ""))
            return Http:JSONDecode(Raw)
        end
        
        local Server, Next; repeat
            local Servers = ListServers(Next)
            Server = Servers.data[1]
            Next = Servers.nextPageCursor
        until Server
        
        TPS:TeleportToPlaceInstance(_place,Server.id,game.Players.LocalPlayer)
    end
})




Section = Tab:AddSection({
	Name = "Credits"
})


Tab:AddLabel("By They_fwdan")





Tab:AddButton({
    Name = "Join Discord!",
    Callback = function()
        setclipboard("https://[Log in to view URL]")

        OrionLib:MakeNotification({
            Name = "Copied!",
            Content = "The discord link has been copied to your clipboard!",
            Image = "rbxassetid://4483362458",
            Time = 6.5
        })
    end
}) 







