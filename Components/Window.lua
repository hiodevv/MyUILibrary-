--!strict

local Theme = require(script.Parent.Parent.Theme)
local Utils = require(script.Parent.Parent.Utils)
local Core = require(script.Parent.Parent.Core)

local Window = {}
Window.__index = Window

function Window.new(options: {Title: string, Icon: string?, Size: UDim2?})
    local self = setmetatable({}, Window)
    
    self.Options = options or {}
    self.Size = options.Size or UDim2.fromOffset(580, 460)
    
    self.MainFrame = Core:Create("Frame", {
        Name = "MainFrame",
        Size = self.Size,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme:Get("Background"),
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Parent = game:GetService("CoreGui"):FindFirstChild("RobloxGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    })
    
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    Utils:Shadow(self.MainFrame)
    
    self.Topbar = Core:Create("Frame", {
        Name = "Topbar",
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    
    self.TitleLabel = Core:Create("TextLabel", {
        Name = "Title",
        Size = UDim2.new(1, -80, 1, 0),
        Position = UDim2.fromOffset(15, 0),
        BackgroundTransparency = 1,
        Text = options.Title or "My UI Library",
        TextColor3 = Theme:Get("Text"),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSansBold,
        TextSize = 16,
        Parent = self.Topbar
    })
    
    self.Content = Core:Create("Frame", {
        Name = "Content",
        Size = UDim2.new(1, 0, 1, -40),
        Position = UDim2.fromOffset(0, 40),
        BackgroundTransparency = 1,
        Parent = self.MainFrame
    })
    
    return self
end

function Window:CreateTab(name: string, icon: string?)
    return {}
end

return Window
