--!strict

local Theme = require(script.Parent.Parent.Theme)
local Utils = require(script.Parent.Parent.Utils)
local Core = require(script.Parent.Parent.Core)

local Toggle = {}
Toggle.__index = Toggle

function Toggle.new(options: {Name: string, Parent: Instance, Default: boolean?, Callback: (boolean) -> ()})
    local self = setmetatable({}, Toggle)
    
    self.Name = options.Name or "Toggle"
    self.Value = options.Default or false
    self.Callback = options.Callback or function() end
    
    self.MainFrame = Core:Create("Frame", {
        Name = "Toggle_" .. self.Name,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        Parent = options.Parent
    })
    
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    
    self.Label = Core:Create("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, -60, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Text = self.Name,
        TextColor3 = Theme:Get("Text"),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSans,
        TextSize = 14,
        Parent = self.MainFrame
    })
    
    self.Switch = Core:Create("Frame", {
        Name = "Switch",
        Size = UDim2.fromOffset(40, 20),
        Position = UDim2.new(1, -50, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = self.Value and Theme:Get("Accent") or Theme:Get("Background"),
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    
    Utils:Rounded(self.Switch, 10)
    
    self.Dot = Core:Create("Frame", {
        Name = "Dot",
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.fromScale(self.Value and 0.55 or 0.05, 0.1),
        BackgroundColor3 = Theme:Get("Text"),
        BorderSizePixel = 0,
        Parent = self.Switch
    })
    
    Utils:Rounded(self.Dot, 8)
    
    self.ClickButton = Core:Create("TextButton", {
        Name = "ClickButton",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        Parent = self.MainFrame
    })
    
    self.ClickButton.MouseButton1Click:Connect(function()
        self.Value = not self.Value
        
        Utils:Tween(self.Switch, 0.2, { BackgroundColor3 = self.Value and Theme:Get("Accent") or Theme:Get("Background") })
        Utils:Tween(self.Dot, 0.2, { Position = UDim2.fromScale(self.Value and 0.55 or 0.05, 0.1) })
        
        self.Callback(self.Value)
    end)
    
    return self
end

return Toggle
