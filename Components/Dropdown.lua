--!strict

local Theme = require(script.Parent.Parent.Theme)
local Utils = require(script.Parent.Parent.Utils)
local Core = require(script.Parent.Parent.Core)

local Dropdown = {}
Dropdown.__index = Dropdown

function Dropdown.new(options: {Name: string, Parent: Instance, Options: {string}, Default: string?, Callback: (string) -> ()})
    local self = setmetatable({}, Dropdown)
    
    self.Name = options.Name or "Dropdown"
    self.Options = options.Options or {}
    self.Value = options.Default or (self.Options[1] or "")
    self.Callback = options.Callback or function() end
    self.Opened = false
    
    self.MainFrame = Core:Create("Frame", {
        Name = "Dropdown_" .. self.Name,
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Parent = options.Parent
    })
    
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    
    self.Label = Core:Create("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, -60, 1, 0),
        Position = UDim2.fromOffset(10, 0),
        BackgroundTransparency = 1,
        Text = self.Name .. ": " .. self.Value,
        TextColor3 = Theme:Get("Text"),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSans,
        TextSize = 14,
        Parent = self.MainFrame
    })
    
    self.Icon = Core:Create("TextLabel", {
        Name = "Icon",
        Size = UDim2.fromOffset(20, 20),
        Position = UDim2.new(1, -30, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundTransparency = 1,
        Text = "▼",
        TextColor3 = Theme:Get("SecondaryText"),
        TextSize = 12,
        Parent = self.MainFrame
    })
    
    self.ClickButton = Core:Create("TextButton", {
        Name = "ClickButton",
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
        Text = "",
        Parent = self.MainFrame
    })
    
    self.OptionsContainer = Core:Create("Frame", {
        Name = "OptionsContainer",
        Size = UDim2.new(1, 0, 0, #self.Options * 30),
        Position = UDim2.fromOffset(0, 40),
        BackgroundTransparency = 1,
        Parent = self.MainFrame
    })
    
    for i, option in ipairs(self.Options) do
        local optionBtn = Core:Create("TextButton", {
            Name = "Option_" .. option,
            Size = UDim2.new(1, 0, 0, 30),
            Position = UDim2.fromOffset(0, (i - 1) * 30),
            BackgroundColor3 = Theme:Get("Background"),
            BorderSizePixel = 0,
            Text = option,
            TextColor3 = Theme:Get("Text"),
            Font = Enum.Font.SourceSans,
            TextSize = 12,
            Parent = self.OptionsContainer
        })
        
        optionBtn.MouseButton1Click:Connect(function()
            self.Value = option
            self.Label.Text = self.Name .. ": " .. self.Value
            self:Toggle()
            self.Callback(self.Value)
        end)
    end
    
    self.ClickButton.MouseButton1Click:Connect(function()
        self:Toggle()
    end)
    
    return self
end

function Dropdown:Toggle()
    self.Opened = not self.Opened
    local targetSize = self.Opened and UDim2.new(1, 0, 0, 40 + (#self.Options * 30)) or UDim2.new(1, 0, 0, 40)
    Utils:Tween(self.MainFrame, 0.3, { Size = targetSize })
    Utils:Tween(self.Icon, 0.3, { Rotation = self.Opened and 180 or 0 })
end

return Dropdown
