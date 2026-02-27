--!strict

local Theme = require(script.Parent.Parent.Theme)
local Utils = require(script.Parent.Parent.Utils)
local Core = require(script.Parent.Parent.Core)

local Input = {}
Input.__index = Input

function Input.new(options: {Name: string, Parent: Instance, Placeholder: string?, Callback: (string) -> ()})
    local self = setmetatable({}, Input)
    
    self.Name = options.Name or "Input"
    self.Placeholder = options.Placeholder or "Enter text..."
    self.Callback = options.Callback or function() end
    
    self.MainFrame = Core:Create("Frame", {
        Name = "Input_" .. self.Name,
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
    
    self.TextBox = Core:Create("TextBox", {
        Name = "TextBox",
        Size = UDim2.new(1, -20, 0, 25),
        Position = UDim2.fromOffset(10, 30),
        BackgroundColor3 = Theme:Get("Background"),
        BorderSizePixel = 0,
        Text = "",
        PlaceholderText = self.Placeholder,
        TextColor3 = Theme:Get("Text"),
        PlaceholderColor3 = Theme:Get("SecondaryText"),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSans,
        TextSize = 14,
        Parent = self.MainFrame
    })
    
    Utils:Rounded(self.TextBox, 4)
    Utils:Padding(self.TextBox, 5)
    
    self.TextBox.FocusLost:Connect(function(enterPressed)
        self.Callback(self.TextBox.Text)
    end)
    
    return self
end

return Input
