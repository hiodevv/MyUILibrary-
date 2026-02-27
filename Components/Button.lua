--!strict

local Theme = require(script.Parent.Parent.Theme)
local Utils = require(script.Parent.Parent.Utils)
local Core = require(script.Parent.Parent.Core)

local Button = {}
Button.__index = Button

function Button.new(options: {Name: string, Parent: Instance, Callback: () -> ()})
    local self = setmetatable({}, Button)
    
    self.Name = options.Name or "Button"
    self.Callback = options.Callback or function() end
    
    self.MainFrame = Core:Create("Frame", {
        Name = "Button_" .. self.Name,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        Parent = options.Parent
    })
    
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    
    self.Label = Core:Create("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, -20, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Text = self.Name,
        TextColor3 = Theme:Get("Text"),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSans,
        TextSize = 14,
        Parent = self.MainFrame
    })
    
    self.ClickButton = Core:Create("TextButton", {
        Name = "ClickButton",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        Parent = self.MainFrame
    })
    
    self.ClickButton.MouseButton1Click:Connect(function()
        Utils:Tween(self.MainFrame, 0.1, { BackgroundColor3 = Theme:Get("Accent") })
        task.wait(0.1)
        Utils:Tween(self.MainFrame, 0.1, { BackgroundColor3 = Theme:Get("SecondaryBackground") })
        self.Callback()
    end)
    
    self.ClickButton.MouseEnter:Connect(function()
        Utils:Tween(self.MainFrame, 0.2, { BackgroundTransparency = 0.1 })
    end)
    
    self.ClickButton.MouseLeave:Connect(function()
        Utils:Tween(self.MainFrame, 0.2, { BackgroundTransparency = 0 })
    end)
    
    return self
end

return Button
