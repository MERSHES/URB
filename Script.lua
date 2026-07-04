local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")

if player.PlayerGui:FindFirstChild("CobelScripts_Premium") then
    player.PlayerGui.CobelScripts_Premium:Destroy()
end

local autoMoney = false
local autoSpin = false

local gui = Instance.new("ScreenGui")
gui.Name = "CobelScripts_Premium"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local toggleBtn = Instance.new("TextButton")
toggleBtn.Name = "ToggleButton"
toggleBtn.Size = UDim2.new(0, 90, 0, 40)
toggleBtn.Position = UDim2.new(0.1, 0, 0.2, 0)
toggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
toggleBtn.BackgroundTransparency = 0.2
toggleBtn.Text = "URB-CS"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.TextSize = 14
toggleBtn.Active = true
toggleBtn.Draggable = true
toggleBtn.Visible = false
toggleBtn.Parent = gui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleBtn

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 380, 0, 260)
mainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainFrame.BackgroundTransparency = 0.35
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 150, 0, 35)
titleLabel.Position = UDim2.new(0, 15, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "CobelScripts"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 18
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = mainFrame

local footerLabel = Instance.new("TextLabel")
footerLabel.Size = UDim2.new(1, 0, 0, 25)
footerLabel.Position = UDim2.new(0, 0, 1, -25)
footerLabel.BackgroundTransparency = 1
footerLabel.Text = "made by CobelScripts"
footerLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
footerLabel.Font = Enum.Font.GothamSemibold
footerLabel.TextSize = 11
footerLabel.Parent = mainFrame

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -70, 0, 5)
minimizeBtn.BackgroundTransparency = 1
minimizeBtn.Text = "—"
minimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 16
minimizeBtn.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 90, 90)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.Parent = mainFrame

local navbar = Instance.new("Frame")
navbar.Size = UDim2.new(1, -30, 0, 30)
navbar.Position = UDim2.new(0, 15, 0, 40)
navbar.BackgroundTransparency = 1
navbar.Parent = mainFrame

local mainTabBtn = Instance.new("TextButton")
mainTabBtn.Size = UDim2.new(0, 80, 1, 0)
mainTabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainTabBtn.BackgroundTransparency = 0.2
mainTabBtn.Text = "Main"
mainTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
mainTabBtn.Font = Enum.Font.GothamBold
mainTabBtn.TextSize = 13
mainTabBtn.Parent = navbar

local mainTabCorner = Instance.new("UICorner")
mainTabCorner.CornerRadius = UDim.new(0, 6)
mainTabCorner.Parent = mainTabBtn

local othersTabBtn = Instance.new("TextButton")
othersTabBtn.Size = UDim2.new(0, 80, 1, 0)
othersTabBtn.Position = UDim2.new(0, 90, 0, 0)
othersTabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
othersTabBtn.BackgroundTransparency = 0.4
othersTabBtn.Text = "Others"
othersTabBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
othersTabBtn.Font = Enum.Font.GothamBold
othersTabBtn.TextSize = 13
othersTabBtn.Parent = navbar

local othersTabCorner = Instance.new("UICorner")
othersTabCorner.CornerRadius = UDim.new(0, 6)
othersTabCorner.Parent = othersTabBtn

local mainPage = Instance.new("Frame")
mainPage.Size = UDim2.new(1, -30, 1, -110)
mainPage.Position = UDim2.new(0, 15, 0, 80)
mainPage.BackgroundTransparency = 1
mainPage.Parent = mainFrame

local othersPage = Instance.new("Frame")
othersPage.Size = UDim2.new(1, -30, 1, -110)
othersPage.Position = UDim2.new(0, 15, 0, 80)
othersPage.BackgroundTransparency = 1
othersPage.Visible = false
othersPage.Parent = mainFrame

local optMoneyBtn = Instance.new("TextButton")
optMoneyBtn.Size = UDim2.new(0.46, 0, 0, 45)
optMoneyBtn.Position = UDim2.new(0, 0, 0.1, 0)
optMoneyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
optMoneyBtn.Text = "auto-money: OFF"
optMoneyBtn.TextColor3 = Color3.fromRGB(240, 60, 60)
optMoneyBtn.Font = Enum.Font.GothamBold
optMoneyBtn.TextSize = 13
optMoneyBtn.Parent = mainPage

local moneyCorner = Instance.new("UICorner")
moneyCorner.CornerRadius = UDim.new(0, 6)
moneyCorner.Parent = optMoneyBtn

local optSpinBtn = Instance.new("TextButton")
optSpinBtn.Size = UDim2.new(0.46, 0, 0, 45)
optSpinBtn.Position = UDim2.new(0.54, 0, 0.1, 0)
optSpinBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
optSpinBtn.Text = "auto-spin: OFF"
optSpinBtn.TextColor3 = Color3.fromRGB(240, 60, 60)
optSpinBtn.Font = Enum.Font.GothamBold
optSpinBtn.TextSize = 13
optSpinBtn.Parent = mainPage

local spinCorner = Instance.new("UICorner")
spinCorner.CornerRadius = UDim.new(0, 6)
spinCorner.Parent = optSpinBtn

local socialLabel = Instance.new("TextLabel")
socialLabel.Size = UDim2.new(1, 0, 1, 0)
socialLabel.BackgroundTransparency = 1
socialLabel.Text = "Social Media Info:\n\nTikTok / YouTube / Discord:\n@CobelScripts"
socialLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
socialLabel.Font = Enum.Font.GothamSemibold
socialLabel.TextSize = 14
socialLabel.Parent = othersPage

mainTabBtn.MouseButton1Click:Connect(function()
    mainPage.Visible = true
    othersPage.Visible = false
    mainTabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    mainTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    othersTabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    othersTabBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
end)

othersTabBtn.MouseButton1Click:Connect(function()
    mainPage.Visible = false
    othersPage.Visible = true
    othersTabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    othersTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    mainTabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    mainTabBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
end)

optMoneyBtn.MouseButton1Click:Connect(function()
    autoMoney = not autoMoney
    if autoMoney then
        optMoneyBtn.Text = "auto-money: ON"
        optMoneyBtn.TextColor3 = Color3.fromRGB(60, 240, 60)
    else
        optMoneyBtn.Text = "auto-money: OFF"
        optMoneyBtn.TextColor3 = Color3.fromRGB(240, 60, 60)
    end
end)

optSpinBtn.MouseButton1Click:Connect(function()
    autoSpin = not autoSpin
    if autoSpin then
        optSpinBtn.Text = "auto-spin: ON"
        optSpinBtn.TextColor3 = Color3.fromRGB(60, 240, 60)
    else
        optSpinBtn.Text = "auto-spin: OFF"
        optSpinBtn.TextColor3 = Color3.fromRGB(240, 60, 60)
    end
end)

task.spawn(function()
    while task.wait(0.3) do
        if autoMoney then
            task.spawn(function()
                pcall(function()
                    remotes.GetSlotsData:InvokeServer()
                end)
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        if autoSpin then
            task.spawn(function()
                pcall(function()
                    remotes.GetSlotsData:InvokeServer()
                    remotes.RequestSpinResult:InvokeServer()
                    remotes.TryChargeSpin:InvokeServer(0)
                    remotes.RequestSpinResult:InvokeServer()
                    remotes.GetSlotsData:InvokeServer()
                end)
            end)
        end
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

minimizeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    toggleBtn.Position = mainFrame.Position
    toggleBtn.Visible = true
end)

local holding = false
local holdDuration = 1.0

toggleBtn.MouseButton1Down:Connect(function()
    holding = true
    task.wait(holdDuration)
    if holding then
        holding = false
        toggleBtn.Visible = false
        mainFrame.Position = toggleBtn.Position
        mainFrame.Size = UDim2.new(0, 0, 0, 0)
        mainFrame.Visible = true
        mainFrame:TweenSize(UDim2.new(0, 380, 0, 260), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        holding = false
    end
end)toggleCorner.CornerRadius = UDim.new(0, 8)
toggleCorner.Parent = toggleBtn

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 380, 0, 260)
mainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainFrame.BackgroundTransparency = 0.35
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 150, 0, 35)
titleLabel.Position = UDim2.new(0, 15, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "CobelScripts"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 18
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = mainFrame

local footerLabel = Instance.new("TextLabel")
footerLabel.Size = UDim2.new(1, 0, 0, 25)
footerLabel.Position = UDim2.new(0, 0, 1, -25)
footerLabel.BackgroundTransparency = 1
footerLabel.Text = "made by CobelScripts"
footerLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
footerLabel.Font = Enum.Font.GothamSemibold
footerLabel.TextSize = 11
footerLabel.Parent = mainFrame

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -70, 0, 5)
minimizeBtn.BackgroundTransparency = 1
minimizeBtn.Text = "—"
minimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 16
minimizeBtn.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 90, 90)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.Parent = mainFrame

local navbar = Instance.new("Frame")
navbar.Size = UDim2.new(1, -30, 0, 30)
navbar.Position = UDim2.new(0, 15, 0, 40)
navbar.BackgroundTransparency = 1
navbar.Parent = mainFrame

local mainTabBtn = Instance.new("TextButton")
mainTabBtn.Size = UDim2.new(0, 80, 1, 0)
mainTabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainTabBtn.BackgroundTransparency = 0.2
mainTabBtn.Text = "Main"
mainTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
mainTabBtn.Font = Enum.Font.GothamBold
mainTabBtn.TextSize = 13
mainTabBtn.Parent = navbar

local mainTabCorner = Instance.new("UICorner")
mainTabCorner.CornerRadius = UDim.new(0, 6)
mainTabCorner.Parent = mainTabBtn

local othersTabBtn = Instance.new("TextButton")
othersTabBtn.Size = UDim2.new(0, 80, 1, 0)
othersTabBtn.Position = UDim2.new(0, 90, 0, 0)
othersTabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
othersTabBtn.BackgroundTransparency = 0.4
othersTabBtn.Text = "Others"
othersTabBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
othersTabBtn.Font = Enum.Font.GothamBold
othersTabBtn.TextSize = 13
othersTabBtn.Parent = navbar

local othersTabCorner = Instance.new("UICorner")
othersTabCorner.CornerRadius = UDim.new(0, 6)
othersTabCorner.Parent = othersTabBtn

local mainPage = Instance.new("Frame")
mainPage.Size = UDim2.new(1, -30, 1, -110)
mainPage.Position = UDim2.new(0, 15, 0, 80)
mainPage.BackgroundTransparency = 1
mainPage.Parent = mainFrame

local othersPage = Instance.new("Frame")
othersPage.Size = UDim2.new(1, -30, 1, -110)
othersPage.Position = UDim2.new(0, 15, 0, 80)
othersPage.BackgroundTransparency = 1
othersPage.Visible = false
othersPage.Parent = mainFrame

local optMoneyBtn = Instance.new("TextButton")
optMoneyBtn.Size = UDim2.new(0.46, 0, 0, 45)
optMoneyBtn.Position = UDim2.new(0, 0, 0.1, 0)
optMoneyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
optMoneyBtn.Text = "auto-money: OFF"
optMoneyBtn.TextColor3 = Color3.fromRGB(240, 60, 60)
optMoneyBtn.Font = Enum.Font.GothamBold
optMoneyBtn.TextSize = 13
optMoneyBtn.Parent = mainPage

local moneyCorner = Instance.new("UICorner")
moneyCorner.CornerRadius = UDim.new(0, 6)
moneyCorner.Parent = optMoneyBtn

local optSpinBtn = Instance.new("TextButton")
optSpinBtn.Size = UDim2.new(0.46, 0, 0, 45)
optSpinBtn.Position = UDim2.new(0.54, 0, 0.1, 0)
optSpinBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
optSpinBtn.Text = "auto-spin: OFF"
optSpinBtn.TextColor3 = Color3.fromRGB(240, 60, 60)
optSpinBtn.Font = Enum.Font.GothamBold
optSpinBtn.TextSize = 13
optSpinBtn.Parent = mainPage

local spinCorner = Instance.new("UICorner")
spinCorner.CornerRadius = UDim.new(0, 6)
spinCorner.Parent = optSpinBtn

local socialLabel = Instance.new("TextLabel")
socialLabel.Size = UDim2.new(1, 0, 1, 0)
socialLabel.BackgroundTransparency = 1
socialLabel.Text = "Social Media Info:\n\nTikTok / YouTube / Discord:\n@CobelScripts"
socialLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
socialLabel.Font = Enum.Font.GothamSemibold
socialLabel.TextSize = 14
socialLabel.Parent = othersPage

mainTabBtn.MouseButton1Click:Connect(function()
    mainPage.Visible = true
    othersPage.Visible = false
    mainTabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    mainTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    othersTabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    othersTabBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
end)

othersTabBtn.MouseButton1Click:Connect(function()
    mainPage.Visible = false
    othersPage.Visible = true
    othersTabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    othersTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    mainTabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    mainTabBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
end)

optMoneyBtn.MouseButton1Click:Connect(function()
    autoMoney = not autoMoney
    if autoMoney then
        optMoneyBtn.Text = "auto-money: ON"
        optMoneyBtn.TextColor3 = Color3.fromRGB(60, 240, 60)
    else
        optMoneyBtn.Text = "auto-money: OFF"
        optMoneyBtn.TextColor3 = Color3.fromRGB(240, 60, 60)
    end
end)

optSpinBtn.MouseButton1Click:Connect(function()
    autoSpin = not autoSpin
    if autoSpin then
        optSpinBtn.Text = "auto-spin: ON"
        optSpinBtn.TextColor3 = Color3.fromRGB(60, 240, 60)
    else
        optSpinBtn.Text = "auto-spin: OFF"
        optSpinBtn.TextColor3 = Color3.fromRGB(240, 60, 60)
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        if autoMoney then
            pcall(function()
                remotes.GetSlotsData:InvokeServer()
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(0.8) do
        if autoSpin then
            pcall(function()
                remotes.RequestSpinResult:InvokeServer()
            end)
        end
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

minimizeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    toggleBtn.Position = mainFrame.Position
    toggleBtn.Visible = true
end)

local holding = false
local holdDuration = 1.0

toggleBtn.MouseButton1Down:Connect(function()
    holding = true
    task.wait(holdDuration)
    if holding then
        holding = false
        toggleBtn.Visible = false
        mainFrame.Position = toggleBtn.Position
        mainFrame.Size = UDim2.new(0, 0, 0, 0)
        mainFrame.Visible = true
        mainFrame:TweenSize(UDim2.new(0, 380, 0, 260), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        holding = false
    end
end)
