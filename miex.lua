--SEBUNG COPYRRIGHT
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MiEx Simple"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = game.CoreGui

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 280, 0, 190)
mainFrame.Position = UDim2.new(0, 20, 0.5, -95)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Top Bar
local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 24)
topBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -70, 1, 0)
titleLabel.Position = UDim2.new(0, 6, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 14
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Text = "MiEx Executor"
titleLabel.Parent = topBar

-- Minimize button
local minimizeButton = Instance.new("TextButton")
minimizeButton.Size = UDim2.new(0, 22, 0, 22)
minimizeButton.Position = UDim2.new(1, -46, 0, 1)
minimizeButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
minimizeButton.BorderSizePixel = 0
minimizeButton.Font = Enum.Font.SourceSansBold
minimizeButton.TextSize = 16
minimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeButton.Text = "-"
minimizeButton.Parent = topBar

-- Close button
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 22, 0, 22)
closeButton.Position = UDim2.new(1, -23, 0, 1)
closeButton.BackgroundColor3 = Color3.fromRGB(120, 40, 40)
closeButton.BorderSizePixel = 0
closeButton.Font = Enum.Font.SourceSansBold
closeButton.TextSize = 16
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Text = "X"
closeButton.Parent = topBar

-- Script input box
local scriptBox = Instance.new("TextBox")
scriptBox.Name = "ScriptBox"
scriptBox.Size = UDim2.new(1, -10, 0, 90)
scriptBox.Position = UDim2.new(0, 5, 0, 30)
scriptBox.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
scriptBox.BorderSizePixel = 0
scriptBox.ClearTextOnFocus = false
scriptBox.Font = Enum.Font.Code
scriptBox.TextSize = 14
scriptBox.TextColor3 = Color3.fromRGB(255, 255, 255)
scriptBox.TextXAlignment = Enum.TextXAlignment.Left
scriptBox.TextYAlignment = Enum.TextYAlignment.Top
scriptBox.TextWrapped = false
scriptBox.MultiLine = true
scriptBox.Text = "-- ketik script kamu di sini"
scriptBox.Parent = mainFrame

-- Scroll support (opsional simple)
local sb = Instance.new("ScrollingFrame")
sb.Name = "Scroll"
sb.Size = scriptBox.Size
sb.Position = scriptBox.Position
sb.BackgroundTransparency = 1
sb.BorderSizePixel = 0
sb.ScrollBarThickness = 4
sb.CanvasSize = UDim2.new(0, 0, 0, 90)
sb.Parent = mainFrame

scriptBox.Parent = sb

-- Loop delay label + input
local delayLabel = Instance.new("TextLabel")
delayLabel.Size = UDim2.new(0, 80, 0, 20)
delayLabel.Position = UDim2.new(0, 5, 0, 125)
delayLabel.BackgroundTransparency = 1
delayLabel.Font = Enum.Font.SourceSans
delayLabel.TextSize = 14
delayLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
delayLabel.TextXAlignment = Enum.TextXAlignment.Left
delayLabel.Text = "Loop delay:"
delayLabel.Parent = mainFrame

local delayBox = Instance.new("TextBox")
delayBox.Size = UDim2.new(0, 50, 0, 20)
delayBox.Position = UDim2.new(0, 80, 0, 125)
delayBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
delayBox.BorderSizePixel = 0
delayBox.Font = Enum.Font.SourceSans
delayBox.TextSize = 14
delayBox.TextColor3 = Color3.fromRGB(255, 255, 255)
delayBox.Text = "1"
delayBox.Parent = mainFrame

-- Buttons: Execute, Clear, Loop Start, Loop Stop
local executeButton = Instance.new("TextButton")
executeButton.Size = UDim2.new(0, 70, 0, 26)
executeButton.Position = UDim2.new(0, 5, 0, 155)
executeButton.BackgroundColor3 = Color3.fromRGB(40, 120, 40)
executeButton.BorderSizePixel = 0
executeButton.Font = Enum.Font.SourceSansBold
executeButton.TextSize = 14
executeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
executeButton.Text = "Execute"
executeButton.Parent = mainFrame

local clearButton = Instance.new("TextButton")
clearButton.Size = UDim2.new(0, 60, 0, 26)
clearButton.Position = UDim2.new(0, 80, 0, 155)
clearButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
clearButton.BorderSizePixel = 0
clearButton.Font = Enum.Font.SourceSansBold
clearButton.TextSize = 14
clearButton.TextColor3 = Color3.fromRGB(255, 255, 255)
clearButton.Text = "Clear"
clearButton.Parent = mainFrame

local loopStartButton = Instance.new("TextButton")
loopStartButton.Size = UDim2.new(0, 60, 0, 26)
loopStartButton.Position = UDim2.new(0, 145, 0, 155)
loopStartButton.BackgroundColor3 = Color3.fromRGB(40, 80, 140)
loopStartButton.BorderSizePixel = 0
loopStartButton.Font = Enum.Font.SourceSansBold
loopStartButton.TextSize = 13
loopStartButton.TextColor3 = Color3.fromRGB(255, 255, 255)
loopStartButton.Text = "Loop On"
loopStartButton.Parent = mainFrame

local loopStopButton = Instance.new("TextButton")
loopStopButton.Size = UDim2.new(0, 60, 0, 26)
loopStopButton.Position = UDim2.new(0, 210, 0, 155)
loopStopButton.BackgroundColor3 = Color3.fromRGB(140, 60, 60)
loopStopButton.BorderSizePixel = 0
loopStopButton.Font = Enum.Font.SourceSansBold
loopStopButton.TextSize = 13
loopStopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
loopStopButton.Text = "Loop Off"
loopStopButton.Parent = mainFrame

-- Logic
local minimized = false
local originalSize = mainFrame.Size
local originalHeight = mainFrame.Size.Y.Offset

local looping = false
local loopThread

-- Minimize / restore
minimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        mainFrame.Size = UDim2.new(originalSize.X.Scale, originalSize.X.Offset, 0, 24)
        for _, v in ipairs(mainFrame:GetChildren()) do
            if v ~= topBar then
                v.Visible = false
            end
        end
        minimizeButton.Text = "+"
    else
        mainFrame.Size = UDim2.new(originalSize.X.Scale, originalSize.X.Offset, 0, originalHeight)
        for _, v in ipairs(mainFrame:GetChildren()) do
            if v ~= topBar then
                v.Visible = true
            end
        end
        minimizeButton.Text = "-"
    end
end)

-- Close
closeButton.MouseButton1Click:Connect(function()
    looping = false
    if loopThread then
        loopThread = nil
    end
    screenGui:Destroy()
end)

-- Execute once
executeButton.MouseButton1Click:Connect(function()
    local src = scriptBox.Text
    if src and src ~= "" then
        local func, err = loadstring(src)
        if func then
            task.spawn(function()
                func()
            end)
        else
            warn("[MiniExecutor] Error loadstring: " .. tostring(err))
        end
    end
end)

-- Clear
clearButton.MouseButton1Click:Connect(function()
    scriptBox.Text = ""
end)

-- Start loop (thread)
loopStartButton.MouseButton1Click:Connect(function()
    if looping then return end
    local delayTime = tonumber(delayBox.Text) or 1
    if delayTime <= 0 then
        delayTime = 0.1
    end

    local src = scriptBox.Text
    if not src or src == "" then
        return
    end

    local func, err = loadstring(src)
    if not func then
        warn("[MiniExecutor] Error loadstring (loop): " .. tostring(err))
        return
    end

    looping = true
    loopThread = task.spawn(function()
        while looping do
            local ok, e = pcall(function()
                func()
            end)
            if not ok then
                warn("[MiniExecutor] Loop error: " .. tostring(e))
            end
            task.wait(delayTime)
        end
    end)
end)

-- Stop loop
loopStopButton.MouseButton1Click:Connect(function()
    looping = false
    loopThread = nil
end)
