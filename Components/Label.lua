--!strict

local Theme = require(script.Parent.Parent.Theme)
local Utils = require(script.Parent.Parent.Utils)
local Core = require(script.Parent.Parent.Core)

local Label = {}
Label.__index = Label

function Label.new(options: {Text: string, Parent: Instance})
    local self = setmetatable({}, Label)
    
    self.Text = options.Text or "Label"
    
    self.MainFrame = Core:Create("Frame", {
        Name = "Label_" .. self.Text,
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = options.Parent
    })
    
    self.TextLabel = Core:Create("TextLabel", {
        Name = "TextLabel",
        Size = UDim2.new(1, -20, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Text = self.Text,
        TextColor3 = Theme:Get("SecondaryText"),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSans,
        TextSize = 14,
        Parent = self.MainFrame
    })
    
    return self
end

return Label
