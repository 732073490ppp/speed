-- 放置在StarterPlayerScripts中（本地脚本）
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- 配置
local MAX_WALKSPEED = 1000
local MAX_JUMPPOWER = 1000
local DEFAULT_WALKSPEED = 16
local DEFAULT_JUMPPOWER = 50

-- 创建自定义滑块函数
local function createSlider(parent, minValue, maxValue, defaultValue, callback)
    local sliderFrame = Instance.new("Frame")
    sliderFrame.Size = UDim2.new(1, 0, 0, 20)
    sliderFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    sliderFrame.BorderSizePixel = 0
    sliderFrame.Parent = parent
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((defaultValue - minValue) / (maxValue - minValue), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
    fill.BorderSizePixel = 0
    fill.Parent = sliderFrame
    
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 1, 0)
    button.BackgroundTransparency = 1
    button.Text = ""
    button.ZIndex = 2
    button.Parent = sliderFrame
    
    local isDragging = false
    local currentValue = defaultValue
    
    local function updateValue(mouseX)
        local absoluteSize = sliderFrame.AbsoluteSize.X
        local absolutePosition = sliderFrame.AbsolutePosition.X
        local ratio = math.clamp((mouseX - absolutePosition) / absoluteSize, 0, 1)
        currentValue = math.floor(minValue + ratio * (maxValue - minValue))
        
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        callback(currentValue)
    end
    
    button.MouseButton1Down:Connect(function()
        isDragging = true
        updateValue(UserInputService:GetMouseLocation().X)
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            updateValue(input.Position.X)
        end
    end)
    
    return {
        SetValue = function(value)
            currentValue = math.clamp(value, minValue, maxValue)
            local ratio = (currentValue - minValue) / (maxValue - minValue)
            fill.Size = UDim2.new(ratio, 0, 1, 0)
            callback(currentValue)
        end,
        GetValue = function() return currentValue end
    }
end

-- 创建GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpeedController"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 300, 0, 250)
mainFrame.Position = UDim2.new(0, 10, 0, 10)
mainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "超高速控制器 (MAX: 1000)"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- 移动速度控制
local speedSection = Instance.new("Frame")
speedSection.Size = UDim2.new(0.9, 0, 0, 80)
speedSection.Position = UDim2.new(0.05, 0, 0, 50)
speedSection.BackgroundTransparency = 1
speedSection.Parent = mainFrame

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, 0, 0, 25)
speedLabel.Text = "移动速度: 16"
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.TextSize = 14
speedLabel.BackgroundTransparency = 1
speedLabel.Parent = speedSection

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0, 60, 0, 25)
speedBox.Position = UDim2.new(1, -60, 0, 0)
speedBox.Text = "16"
speedBox.PlaceholderText = "速度值"
speedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
speedBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
speedBox.Parent = speedSection

-- 跳跃力控制
local jumpSection = Instance.new("Frame")
jumpSection.Size = UDim2.new(0.9, 0, 0, 80)
jumpSection.Position = UDim2.new(0.05, 0, 0, 140)
jumpSection.BackgroundTransparency = 1
jumpSection.Parent = mainFrame

local jumpLabel = Instance.new("TextLabel")
jumpLabel.Size = UDim2.new(1, 0, 0, 25)
jumpLabel.Text = "跳跃力: 50"
jumpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpLabel.TextSize = 14
jumpLabel.BackgroundTransparency = 1
jumpLabel.Parent = jumpSection

local jump box = instance . new(" TextBox ")
跳箱。Size = UDim2.new(0，60，0，25)
跳箱。Position = UDim2.new(1，-60，0，0)
"跳箱" "文字" " 50 "
跳箱。PlaceholderText = "跳跃值"
跳箱。TextColor3 = Color3.fromRGB(255，255，255)
JumpBox的。backgroundColor3 = Color3.fromRGB(60, 60, 60)
跳箱。父级=跳转部分

-- 创建自定义滑块
local speedSliderFrame = instance . new(" Frame ")
speedSliderFrame。Size = UDim2.new(1，0，0，20)
speedSliderFrame。Position = UDim2.new(0，0，0，30)
speedSliderFrame。BackgroundTransparency = 1
speedSliderFrame。Parent =速度部分

当地的 jumpSliderFrame = instance . new("框架")
jumpSliderFrame。Size = UDim2.new(1，0，0，20)
jumpSliderFrame。Position = UDim2.new(0，0，0，30)
jumpSliderFrame .BackgroundTransparency = 1
jumpSliderFrame .父级=跳转部分

-- 应用速度函数
当地的 功能 applySpeed(walkSpeed, jumpPower)
本地角色=玩家。性格；角色；字母
如果性格那么
当地的 Humanoid = character:findfirst child(“人形”)
如果是人形的
            humanoid.WalkSpeed = walkSpeed
            humanoid.JumpPower = jumpPower
结束
结束
结束

-- 创建滑块
当地的 speedSlider = createSlider(speedSliderFrame, 0, MAX_WALKSPEED, DEFAULT_WALKSPEED, function(value)
速度标签。Text = "移动速度: " ..价值
speedBox。Text = tostring(值)
applySpeed(value, tonumber(jumpBox)text) 或 DEFAULT_JUMPPOWER)
结束)

当地的 jump slider = create slider(jumpSliderFrame，0，MAX_JUMPPOWER，DEFAULT_JUMPPOWER，功能(value)
    jumpLabel.Text = "跳跃力: " .. value
跳箱。Text = tostring(值)
applySpeed(tonumber(speedBox。Text)或DEFAULT_WALKSPEED，value)
结束)

-- 文本框事件
speedBox.FocusLost:Connect(功能()
本地速度= tonumber(速度盒。正文)
如果速度那么
speed = math.clamp(speed，0，MAX_WALKSPEED)
速度滑块。设定值(速度)
其他
speedBox。Text = tostring(speedSlider。GetValue())
    结束
结束)

jumpBox.FocusLost:Connect(功能()
当地的 jump = tonumber(jumpBox。正文)
如果跳的话
jump = math.clamp(jump，0，MAX_JUMPPOWER)
跳跃滑块。设定值(跳转)
其他
        jumpBox.Text = tostring(jumpSlider.GetValue())
结束
结束)

-- 功能按钮
当地的 button Frame = instance . new("框架")
按钮框架。Size = UDim2.new(0.9，0，0，40)
按钮框架。Position = UDim2.new(0.05，0，0，200)
按钮框架。BackgroundTransparency = 1
buttonFrame.Parent = mainFrame

当地的 reset button = instance . new("文本按钮")
重置按钮。Size = UDim2.new(0.48，0，1，0)
重置按钮。Text = "重置默认"
重置按钮。TextColor3 = Color3.fromRGB(255，255，255)
res
