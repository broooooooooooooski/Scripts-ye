-- ╔══════════════════════════════════════════╗
-- ║              KEY SYSTEM                  ║
-- ╚══════════════════════════════════════════╝

-- ── CONFIG (change these any time) ──────────
local VALID_KEY = "XXXX-XXXX-XXXX-XXXX"  -- your real key here
local KEY_LINK  = "https://roblox.com.ug/communities/8920286896/"  -- link for Copy Link button
-- ─────────────────────────────────────────────

local Players       = game:GetService("Players")
local TweenService  = game:GetService("TweenService")
local LocalPlayer   = Players.LocalPlayer
local PlayerGui     = LocalPlayer:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name            = "KeySystemGui"
ScreenGui.ResetOnSpawn    = false
ScreenGui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent          = PlayerGui

local BlurEffect = Instance.new("BlurEffect")
BlurEffect.Size   = 0
BlurEffect.Parent = game:GetService("Lighting")

local Main = Instance.new("Frame")
Main.Name              = "Main"
Main.Size              = UDim2.new(0, 420, 0, 320)
Main.Position          = UDim2.new(0.5, -210, 0.5, -160)
Main.BackgroundColor3  = Color3.fromRGB(10, 10, 20)
Main.BorderSizePixel   = 0
Main.Parent            = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 16)
MainCorner.Parent       = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color     = Color3.fromRGB(124, 58, 237)
MainStroke.Thickness = 1.5
MainStroke.Parent    = Main

local dragging, dragStart, startPos
Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging  = true
        dragStart = input.Position
        startPos  = Main.Position
    end
end)
Main.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
Main.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

local TopBar = Instance.new("Frame")
TopBar.Size             = UDim2.new(1, 0, 0, 44)
TopBar.BackgroundColor3 = Color3.fromRGB(14, 14, 28)
TopBar.BorderSizePixel  = 0
TopBar.Parent           = Main

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 16)
TopCorner.Parent       = TopBar

local TopFix = Instance.new("Frame")
TopFix.Size             = UDim2.new(1, 0, 0, 16)
TopFix.Position         = UDim2.new(0, 0, 1, -16)
TopFix.BackgroundColor3 = Color3.fromRGB(14, 14, 28)
TopFix.BorderSizePixel  = 0
TopFix.Parent           = TopBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size                   = UDim2.new(1, 0, 1, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text                   = "🔐  KEY SYSTEM"
TitleLabel.TextColor3             = Color3.fromRGB(232, 232, 240)
TitleLabel.Font                   = Enum.Font.GothamBold
TitleLabel.TextSize               = 14
TitleLabel.Parent                 = TopBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size             = UDim2.new(0, 28, 0, 28)
CloseBtn.Position         = UDim2.new(1, -36, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 68, 68)
CloseBtn.Text             = "✕"
CloseBtn.TextColor3       = Color3.fromRGB(255, 255, 255)
CloseBtn.Font             = Enum.Font.GothamBold
CloseBtn.TextSize         = 12
CloseBtn.BorderSizePixel  = 0
CloseBtn.Parent           = TopBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(1, 0)
CloseCorner.Parent       = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {
        Position = UDim2.new(0.5, -210, 1.5, 0),
        BackgroundTransparency = 1
    }):Play()
    TweenService:Create(BlurEffect, TweenInfo.new(0.3), { Size = 0 }):Play()
    task.delay(0.35, function() ScreenGui:Destroy() end)
end)

local SubLabel = Instance.new("TextLabel")
SubLabel.Size                   = UDim2.new(1, -40, 0, 24)
SubLabel.Position               = UDim2.new(0, 20, 0, 52)
SubLabel.BackgroundTransparency = 1
SubLabel.Text                   = "Enter your key to unlock the script"
SubLabel.TextColor3             = Color3.fromRGB(130, 130, 160)
SubLabel.Font                   = Enum.Font.Gotham
SubLabel.TextSize               = 12
SubLabel.TextXAlignment         = Enum.TextXAlignment.Left
SubLabel.Parent                 = Main

local Divider = Instance.new("Frame")
Divider.Size                    = UDim2.new(1, -40, 0, 1)
Divider.Position                = UDim2.new(0, 20, 0, 84)
Divider.BackgroundColor3        = Color3.fromRGB(124, 58, 237)
Divider.BackgroundTransparency  = 0.6
Divider.BorderSizePixel         = 0
Divider.Parent                  = Main

local InputBG = Instance.new("Frame")
InputBG.Size             = UDim2.new(1, -40, 0, 44)
InputBG.Position         = UDim2.new(0, 20, 0, 100)
InputBG.BackgroundColor3 = Color3.fromRGB(18, 18, 32)
InputBG.BorderSizePixel  = 0
InputBG.Parent           = Main

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 10)
InputCorner.Parent       = InputBG

local InputStroke = Instance.new("UIStroke")
InputStroke.Color     = Color3.fromRGB(124, 58, 237)
InputStroke.Thickness = 1
InputStroke.Parent    = InputBG

local KeyInput = Instance.new("TextBox")
KeyInput.Size                   = UDim2.new(1, -16, 1, 0)
KeyInput.Position               = UDim2.new(0, 12, 0, 0)
KeyInput.BackgroundTransparency = 1
KeyInput.PlaceholderText        = "XXXX-XXXX-XXXX-XXXX"
KeyInput.PlaceholderColor3      = Color3.fromRGB(80, 80, 100)
KeyInput.Text                   = ""
KeyInput.TextColor3             = Color3.fromRGB(232, 232, 240)
KeyInput.Font                   = Enum.Font.Code
KeyInput.TextSize               = 13
KeyInput.TextXAlignment         = Enum.TextXAlignment.Left
KeyInput.ClearTextOnFocus       = false
KeyInput.Parent                 = InputBG

KeyInput.Focused:Connect(function()
    TweenService:Create(InputStroke, TweenInfo.new(0.2), {
        Color = Color3.fromRGB(0, 245, 255)
    }):Play()
end)
KeyInput.FocusLost:Connect(function()
    TweenService:Create(InputStroke, TweenInfo.new(0.2), {
        Color = Color3.fromRGB(124, 58, 237)
    }):Play()
end)

local StatusBG = Instance.new("Frame")
StatusBG.Size             = UDim2.new(1, -40, 0, 34)
StatusBG.Position         = UDim2.new(0, 20, 0, 156)
StatusBG.BackgroundColor3 = Color3.fromRGB(16, 16, 26)
StatusBG.BorderSizePixel  = 0
StatusBG.Parent           = Main

local StatusCorner = Instance.new("UICorner")
StatusCorner.CornerRadius = UDim.new(0, 8)
StatusCorner.Parent       = StatusBG

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size                   = UDim2.new(1, -14, 1, 0)
StatusLabel.Position               = UDim2.new(0, 14, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text                   = "⬤  Awaiting key..."
StatusLabel.TextColor3             = Color3.fromRGB(255, 184, 0)
StatusLabel.Font                   = Enum.Font.Code
StatusLabel.TextSize               = 11
StatusLabel.TextXAlignment         = Enum.TextXAlignment.Left
StatusLabel.Parent                 = StatusBG

local function makeButton(text, xPos, bgColor, textColor)
    local Btn = Instance.new("TextButton")
    Btn.Size             = UDim2.new(0, 172, 0, 44)
    Btn.Position         = UDim2.new(0, xPos, 0, 204)
    Btn.BackgroundColor3 = bgColor
    Btn.Text             = text
    Btn.TextColor3       = textColor
    Btn.Font             = Enum.Font.GothamBold
    Btn.TextSize         = 13
    Btn.BorderSizePixel  = 0
    Btn.Parent           = Main

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 10)
    BtnCorner.Parent       = Btn

    Btn.MouseEnter:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.15), {
            BackgroundColor3 = bgColor:Lerp(Color3.fromRGB(255,255,255), 0.1)
        }):Play()
    end)
    Btn.MouseLeave:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.15), {
            BackgroundColor3 = bgColor
        }):Play()
    end)

    return Btn
end

local CheckBtn = makeButton(
    "✦  Check Key",
    20,
    Color3.fromRGB(124, 58, 237),
    Color3.fromRGB(255, 255, 255)
)

local CopyBtn = makeButton(
    "⎘  Copy Link",
    208,
    Color3.fromRGB(0, 30, 40),
    Color3.fromRGB(0, 245, 255)
)

local CopyStroke = Instance.new("UIStroke")
CopyStroke.Color     = Color3.fromRGB(0, 245, 255)
CopyStroke.Thickness = 1
CopyStroke.Parent    = CopyBtn

local Footer = Instance.new("TextLabel")
Footer.Size                   = UDim2.new(1, 0, 0, 28)
Footer.Position               = UDim2.new(0, 0, 1, -32)
Footer.BackgroundTransparency = 1
Footer.Text                   = "Secured  |  Anti-Leak  |  v1.0.0"
Footer.TextColor3             = Color3.fromRGB(50, 50, 70)
Footer.Font                   = Enum.Font.Code
Footer.TextSize               = 10
Footer.Parent                 = Main

CheckBtn.MouseButton1Click:Connect(function()
    local entered = KeyInput.Text

    if entered == "" then
        StatusLabel.Text       = "⬤  Please enter a key first"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 184, 0)
        return
    end

    StatusLabel.Text       = "⬤  Validating..."
    StatusLabel.TextColor3 = Color3.fromRGB(255, 184, 0)

    task.delay(0.6, function()
        if entered == VALID_KEY then
            StatusLabel.Text       = "✔  Valid key — Access granted!"
            StatusLabel.TextColor3 = Color3.fromRGB(0, 230, 118)

            task.delay(1.2, function()
                TweenService:Create(BlurEffect, TweenInfo.new(0.4), { Size = 0 }):Play()
                TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {
                    Position = UDim2.new(0.5, -210, -0.5, 0)
                }):Play()
                task.delay(0.45, function()
                    ScreenGui:Destroy()
                    -- ════════════════════════════════
                    -- YOUR SCRIPT GOES HERE
                    -- ════════════════════════════════
                end)
            end)
        else
            StatusLabel.Text       = "✘  Invalid key — try again"
            StatusLabel.TextColor3 = Color3.fromRGB(255, 68, 68)
        end
    end)
end)

CopyBtn.MouseButton1Click:Connect(function()
    setclipboard(KEY_LINK)
    local original = CopyBtn.Text
    CopyBtn.Text = "✔  Copied!"
    task.delay(1.5, function()
        CopyBtn.Text = original
    end)
end)

Main.Position = UDim2.new(0.5, -210, -0.5, 0)
TweenService:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, -210, 0.5, -160)
}):Play()
TweenService:Create(BlurEffect, TweenInfo.new(0.5), { Size = 8 }):Play()
