--!strict

local Theme = require(script.Parent.Parent.Theme)
local Utils = require(script.Parent.Parent.Utils)
local Core = require(script.Parent.Parent.Core)

local Slider = {}
Slider.__index = Slider

function Slider.new(options: {Name: string, Parent: Instance, Min: number, Max: number, Default: number?, Callback: (number) -> ()})
    local self = setmetatable({}, Slider)
    
    self.Name = options.Name or "Slider"
    self.Min = options.Min or 0
    self.Max = options.Max or 100
    self.Value = options.Default or self.Min
    self.Callback = options.Callback or function() end
    
    self.MainFrame = Core:Create("Frame", {
        Name = "Slider_" .. self.Name,
        Size = UDim2.new(1, 0, 0, 60),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        Parent = options.Parent
    })
    
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    
    self.Label = Core:Create("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, -20, 0, 20),
        Position = UDim2.fromOffset(10, 5),
        BackgroundTransparency = 1,
        Text = self.Name,
        TextColor3 = Theme:Get("Text"),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSans,
        TextSize = 14,
        Parent = self.MainFrame
    })
    
    self.ValueLabel = Core:Create("TextLabel", {
        Name = "ValueLabel",
        Size = UDim2.new(1, -20, 0, 20),
        Position = UDim2.fromOffset(10, 5),
        BackgroundTransparency = 1,
        Text = tostring(self.Value),
        TextColor3 = Theme:Get("SecondaryText"),
        TextXAlignment = Enum.TextXAlignment.Right,
        Font = Enum.Font.SourceSans,
        TextSize = 12,
        Parent = self.MainFrame
    })
    
    self.BarBg = Core:Create("Frame", {
        Name = "BarBg",
        Size = UDim2.new(1, -20, 0, 6),
        Position = UDim2.fromOffset(10, 40),
        BackgroundColor3 = Theme:Get("Background"),
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    
    Utils:Rounded(self.BarBg, 3)
    
    self.BarProgress = Core:Create("Frame", {
        Name = "BarProgress",
        Size = UDim2.fromScale((self.Value - self.Min) / (self.Max - self.Min), 1),
        BackgroundColor3 = Theme:Get("Accent"),
        BorderSizePixel = 0,
        Parent = self.BarBg
    })
    
    Utils:Rounded(self.BarProgress, 3)
    
    self.Knob = Core:Create("Frame", {
        Name = "Knob",
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.new((self.Value - self.Min) / (self.Max - self.Min), 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme:Get("Text"),
        BorderSizePixel = 0,
        Parent = self.BarBg
    })
    
    Utils:Rounded(self.Knob, 8)
    
    self.ClickButton = Core:Create("TextButton", {
        Name = "ClickButton",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        Parent = self.MainFrame
    })
    
    local UserInputService = game:GetService("UserInputService")
    local dragging = false
    
    local function update(input)
        local pos = math.clamp((input.Position.X - self.BarBg.AbsolutePosition.X) / self.BarBg.AbsoluteSize.X, 0, 1)
        self.Value = math.floor(self.Min + (self.Max - self.Min) * pos)
        
        self.ValueLabel.Text = tostring(self.Value)
        self.BarProgress.Size = UDim2.fromScale(pos, 1)
        self.Knob.Position = UDim2.new(pos, 0, 0.5, 0)
        
        self.Callback(self.Value)
    end
    
    self.ClickButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            update(input)
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            update(input)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    return self
end

return Slider
