-- [[ GOTI ULTIMATE SYSTEM - K22V8_8 ]] --

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.IgnoreGuiInset = true -- لجعل الترحيب يغطي الشاشة كاملة

-- [ 1. شاشة الترحيب المعدلة ] --
local IntroFrame = Instance.new("Frame", ScreenGui)
IntroFrame.Size = UDim2.new(1, 0, 1, 0)
IntroFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
IntroFrame.BorderSizePixel = 0
IntroFrame.ZIndex = 100 -- لضمان ظهورها فوق كل شيء

local IntroText = Instance.new("TextLabel", IntroFrame)
IntroText.Text = "أهلاً بك في سكربت تخريب قوطي"
IntroText.Size = UDim2.new(1, 0, 1, 0)
IntroText.TextColor3 = Color3.fromRGB(0, 255, 0)
IntroText.BackgroundTransparency = 1
IntroText.Font = Enum.Font.GothamBold
IntroText.TextSize = 50
IntroText.TextWrapped = true

-- وظيفة ظهور واختفاء الترحيب
task.spawn(function()
    wait(0.1) -- تأكيد التحميل
    IntroFrame.BackgroundTransparency = 0
    IntroText.TextTransparency = 0
    wait(3) -- مدة العرض
    for i = 0, 1, 0.05 do
        IntroFrame.BackgroundTransparency = i
        IntroText.TextTransparency = i
        task.wait(0.02)
    end
    IntroFrame:Destroy()
end)

-- [ 2. الواجهة الرئيسية الكلاسيكية ] --
local MainFrame = Instance.new("Frame", ScreenGui)
local UICorner_Main = Instance.new("UICorner", MainFrame)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -140) -- توسيط الواجهة
MainFrame.Size = UDim2.new(0, 450, 0, 280)
MainFrame.Active = true
MainFrame.Draggable = true
UICorner_Main.CornerRadius = UDim.new(0, 20)

local UIGradient = Instance.new("UIGradient", MainFrame)
UIGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 20, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 0))
}
UIGradient.Rotation = 45

local Title = Instance.new("TextLabel", MainFrame)
Title.Text = "✧ GOTI ELITE V2 ✧"
Title.Size = UDim2.new(1, 0, 0, 40)
Title.TextColor3 = Color3.fromRGB(0, 255, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20

-- زر الإغلاق والدائرة
local CloseBtn = Instance.new("TextButton", MainFrame)
CloseBtn.Text = "X"
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(0.9, 0, 0.05, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)

local MiniButton = Instance.new("ImageButton", ScreenGui)
MiniButton.Size = UDim2.new(0, 60, 0, 60)
MiniButton.Position = UDim2.new(0.1, 0, 0.1, 0)
MiniButton.Visible = false
MiniButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
Instance.new("UICorner", MiniButton).CornerRadius = UDim.new(1, 0)

local MiniText = Instance.new("TextLabel", MiniButton)
MiniText.Text = "K22V8"
MiniText.Size = UDim2.new(1,0,1,0)
MiniText.BackgroundTransparency = 1
MiniText.TextColor3 = Color3.fromRGB(0,0,0)
MiniText.Font = Enum.Font.GothamBold

-- [ 3. الأوامر والحقوق ] --
local TargetInput = Instance.new("TextBox", MainFrame)
TargetInput.PlaceholderText = "أول حرفين من الاسم"
TargetInput.Size = UDim2.new(0.5, 0, 0, 40)
TargetInput.Position = UDim2.new(0.05, 0, 0.35, 0)
TargetInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TargetInput.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", TargetInput)

local StartBtn = Instance.new("TextButton", MainFrame)
StartBtn.Text = "تشغيل هجوم البطن"
StartBtn.Size = UDim2.new(0.5, 0, 0, 45)
StartBtn.Position = UDim2.new(0.05, 0, 0.55, 0)
StartBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 0)
StartBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", StartBtn)

local Rights = Instance.new("TextLabel", MainFrame)
Rights.Text = "TIKTOK:\nk22v8_8\nقوطي"
Rights.Position = UDim2.new(0.6, 0, 0.3, 0)
Rights.Size = UDim2.new(0.35, 0, 0.5, 0)
Rights.TextColor3 = Color3.fromRGB(0, 255, 0)
Rights.Font = Enum.Font.GothamBold
Rights.TextSize = 18

-- [ 4. منطق الهجوم (تجمع في البطن وسرعة عالية) ] --
local active = false
local lplayer = game.Players.LocalPlayer

StartBtn.MouseButton1Click:Connect(function()
    active = not active
    StartBtn.Text = active and "إيقاف" or "تشغيل هجوم البطن"
    
    local input = TargetInput.Text:lower()
    local target = nil
    
    for _, p in pairs(game.Players:GetPlayers()) do
        if p.Name:lower():sub(1, #input) == input then
            target = p
            break
        end
    end
    
    if target and target.Character and target ~= lplayer then
        local hrp = target.Character:FindFirstChild("HumanoidRootPart")
        
        task.spawn(function()
            while active and target.Character and
