--!strict

local Theme = require(script.Parent.Parent.Theme)
local Utils = require(script.Parent.Parent.Utils)
local Core = require(script.Parent.Parent.Core)

local Notification = {}
Notification.__index = Notification

function Notification.new(options: {Title: string, Content: string, Duration: number?})
    local self = setmetatable({}, Notification)
    
    self.Title = options.Title or "Notification"
    self.Content = options.Content or ""
    self.Duration = options.Duration or 5
    
    self.MainFrame = Core:Create("Frame", {
        Name = "Notification_" .. self.Title,
        Size = UDim2.fromOffset(280, 80),
        Position = UDim2.new(1, -290, 1, -90),
        BackgroundColor3 = Theme:Get("Background"),
        BorderSizePixel = 0,
        Parent = game:GetService("CoreGui"):FindFirstChild("RobloxGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    })
    
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    Utils:Shadow(self.MainFrame)
    
    self.TitleLabel = Core:Create("TextLabel", {
        Name = "Title",
        Size = UDim2.new(1, -20, 0, 20),
        Position = UDim2.fromOffset(10, 5),
        BackgroundTransparency = 1,
        Text = self.Title,
        TextColor3 = Theme:Get("Text"),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.SourceSansBold,
        TextSize = 14,
        Parent = self.MainFrame
    })
    
    self.ContentLabel = Core:Create("TextLabel", {
        Name = "Content",
        Size = UDim2.new(1, -20, 0, 40),
        Position = UDim2.fromOffset(10, 30),
        BackgroundTransparency = 1,
        Text = self.Content,
        TextColor3 = Theme:Get("SecondaryText"),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Font = Enum.Font.SourceSans,
        TextSize = 12,
        TextWrapped = true,
        Parent = self.MainFrame
    })
    
    self.ProgressBar = Core:Create("Frame", {
        Name = "ProgressBar",
        Size = UDim2.new(1, 0, 0, 4),
        Position = UDim2.new(0, 0, 1, -4),
        BackgroundColor3 = Theme:Get("Accent"),
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    
    Utils:Rounded(self.ProgressBar, 2)
    
    Utils:Tween(self.ProgressBar, self.Duration, { Size = UDim2.new(0, 0, 0, 4) })
    
    task.delay(self.Duration, function()
        Utils:Tween(self.MainFrame, 0.5, { Position = UDim2.new(1, 10, 1, -90) })
        task.wait(0.5)
        self.MainFrame:Destroy()
    end)
    
    return self
end

return Notification
