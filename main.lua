--!strict

local MyUILibrary = {}

local Utils = {}
local TweenService = game:GetService("TweenService")

function Utils:Tween(instance, duration, properties)
    local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    local tween = TweenService:Create(instance, tweenInfo, properties)
    tween:Play()
    return tween
end

function Utils:Rounded(instance, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = instance
    return corner
end

function Utils:Padding(instance, padding)
    local uiPadding = Instance.new("UIPadding")
    uiPadding.PaddingLeft = UDim.new(0, padding)
    uiPadding.PaddingRight = UDim.new(0, padding)
    uiPadding.PaddingTop = UDim.new(0, padding)
    uiPadding.PaddingBottom = UDim.new(0, padding)
    uiPadding.Parent = instance
    return uiPadding
end

function Utils:Shadow(instance)
    local shadow = Instance.new("UIStroke")
    shadow.Color = Color3.fromRGB(0, 0, 0)
    shadow.Transparency = 0.8
    shadow.Thickness = 1
    shadow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    shadow.Parent = instance
    return shadow
end

local Core = {}

function Core:Init()
end

function Core:Create(className, properties)
    local instance = Instance.new(className)
    for property, value in pairs(properties) do
        instance[property] = value
    end
    return instance
end

local Theme = {
    Current = "Dark",
    Themes = {
        Dark = {
            Background = Color3.fromRGB(24, 24, 27),
            SecondaryBackground = Color3.fromRGB(39, 39, 42),
            Accent = Color3.fromRGB(59, 130, 246),
            Text = Color3.fromRGB(250, 250, 250),
            SecondaryText = Color3.fromRGB(161, 161, 170),
            Border = Color3.fromRGB(63, 63, 70),
            Radius = 8,
        },
        Light = {
            Background = Color3.fromRGB(255, 255, 255),
            SecondaryBackground = Color3.fromRGB(244, 244, 245),
            Accent = Color3.fromRGB(37, 99, 235),
            Text = Color3.fromRGB(9, 9, 11),
            SecondaryText = Color3.fromRGB(113, 113, 122),
            Border = Color3.fromRGB(228, 228, 231),
            Radius = 8,
        },
        Executor = {
            Background = Color3.fromRGB(10, 10, 10),
            SecondaryBackground = Color3.fromRGB(20, 20, 20),
            Accent = Color3.fromRGB(0, 255, 150),
            Text = Color3.fromRGB(240, 240, 240),
            SecondaryText = Color3.fromRGB(150, 150, 150),
            Border = Color3.fromRGB(40, 40, 40),
            Radius = 6,
        }
    }
}

function Theme:Init()
end

function Theme:Get(key)
    return self.Themes[self.Current][key]
end

local Signal = {}
Signal.__index = Signal
function Signal.new() return setmetatable({Handlers = {}}, Signal) end
function Signal:Connect(f) table.insert(self.Handlers, f) end
function Signal:Fire(...) for _, f in ipairs(self.Handlers) do f(...) end end

Theme.OnThemeChanged = Signal.new()

function Theme:SetTheme(themeName)
    if self.Themes[themeName] then
        self.Current = themeName
        self.OnThemeChanged:Fire(self.Themes[themeName])
    end
end

function Theme:AddTheme(name, config)
    self.Themes[name] = config
end

local Icons = {
    Lucide = {
        ["home"] = "rbxassetid://123456789",
        ["user"] = "rbxassetid://987654321",
        ["settings"] = "rbxassetid://456789123",
        ["bell"] = "rbxassetid://111222333",
        ["copy"] = "rbxassetid://444555666",
    },
    Geist = {
        ["copy"] = "rbxassetid://777888999",
        ["check"] = "rbxassetid://222333444",
        ["x"] = "rbxassetid://555666777",
    }
}

function Icons:GetIcon(name, library)
    if name:find("/") then
        local parts = name:split("/")
        library = parts[1]
        name = parts[2]
    end
    library = library or "Lucide"
    if self[library] and self[library][name] then
        return self[library][name]
    end
    return "rbxassetid://0"
end

local Components = {}

local Window = {}
Window.__index = Window
function Window.new(options)
    local self = setmetatable({}, Window)
    self.Size = options.Size or UDim2.fromOffset(580, 460)
    self.MainFrame = Core:Create("Frame", {
        Name = "MainFrame",
        Size = self.Size,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme:Get("Background"),
        BorderSizePixel = 0,
        Parent = game:GetService("CoreGui"):FindFirstChild("RobloxGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    })
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    Utils:Shadow(self.MainFrame)
    self.Content = Core:Create("Frame", {
        Name = "Content",
        Size = UDim2.new(1, 0, 1, -40),
        Position = UDim2.fromOffset(0, 40),
        BackgroundTransparency = 1,
        Parent = self.MainFrame
    })
    return self
end
Components.Window = Window

local Button = {}
Button.__index = Button
function Button.new(options)
    local self = setmetatable({}, Button)
    self.Callback = options.Callback or function() end
    self.MainFrame = Core:Create("Frame", {
        Name = "Button_" .. (options.Name or "Button"),
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        Parent = options.Parent
    })
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    local click = Core:Create("TextButton", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = options.Name or "Button",
        TextColor3 = Theme:Get("Text"),
        Parent = self.MainFrame
    })
    click.MouseButton1Click:Connect(self.Callback)
    return self
end
Components.Button = Button

local Toggle = {}
Toggle.__index = Toggle
function Toggle.new(options)
    local self = setmetatable({}, Toggle)
    self.Value = options.Default or false
    self.Callback = options.Callback or function() end
    self.MainFrame = Core:Create("Frame", {
        Name = "Toggle_" .. (options.Name or "Toggle"),
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
        Parent = options.Parent
    })
    return self
end
Components.Toggle = Toggle

local Slider = {}
Slider.__index = Slider
function Slider.new(options)
    local self = setmetatable({}, Slider)
    self.Value = options.Default or 50
    self.Min = options.Min or 0
    self.Max = options.Max or 100
    self.Callback = options.Callback or function() end
    self.MainFrame = Core:Create("Frame", {
        Name = "Slider_" .. (options.Name or "Slider"),
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
        Parent = options.Parent
    })
    return self
end
Components.Slider = Slider

local Dropdown = {}
Dropdown.__index = Dropdown
function Dropdown.new(options)
    local self = setmetatable({}, Dropdown)
    self.Options = options.Options or {}
    self.Selected = options.Default or self.Options[1]
    self.Callback = options.Callback or function() end
    self.MainFrame = Core:Create("Frame", {
        Name = "Dropdown_" .. (options.Name or "Dropdown"),
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
        Parent = options.Parent
    })
    return self
end
Components.Dropdown = Dropdown

local Input = {}
Input.__index = Input
function Input.new(options)
    local self = setmetatable({}, Input)
    self.Text = ""
    self.Callback = options.Callback or function() end
    self.MainFrame = Core:Create("Frame", {
        Name = "Input_" .. (options.Name or "Input"),
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundTransparency = 1,
        Parent = options.Parent
    })
    return self
end
Components.Input = Input

local Label = {}
Label.__index = Label
function Label.new(options)
    local self = setmetatable({}, Label)
    self.MainFrame = Core:Create("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundTransparency = 1,
        Text = options.Text or "Label",
        TextColor3 = Theme:Get("Text"),
        Parent = options.Parent
    })
    return self
end
Components.Label = Label

local Notification = {}
Notification.__index = Notification
function Notification.new(options)
    local self = setmetatable({}, Notification)
    self.MainFrame = Core:Create("Frame", {
        Size = UDim2.fromOffset(280, 80),
        Position = UDim2.new(1, -290, 1, -90),
        BackgroundColor3 = Theme:Get("Background"),
        Parent = game:GetService("CoreGui"):FindFirstChild("RobloxGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    })
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    task.delay(options.Duration or 5, function() self.MainFrame:Destroy() end)
    return self
end
Components.Notification = Notification

local Wallpaper = {}
Wallpaper.__index = Wallpaper
function Wallpaper.new(options)
    local self = setmetatable({}, Wallpaper)
    self.MainFrame = Core:Create("ImageLabel", {
        Name = "Wallpaper",
        Size = options.Size or UDim2.new(1, 0, 1, 0),
        Position = options.Position or UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        Image = "rbxassetid://" .. (options.ImageId or "0"),
        Parent = options.Parent
    })
    return self
end
Components.Wallpaper = Wallpaper

local Tab = {}
Tab.__index = Tab
function Tab.new(options)
    local self = setmetatable({}, Tab)
    self.Tabs = {}
    self.CurrentTab = nil
    self.MainFrame = Core:Create("Frame", {
        Name = "TabContainer",
        Size = options.Size or UDim2.new(1, 0, 1, 0),
        Position = options.Position or UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Theme:Get("Background"),
        BorderSizePixel = 0,
        Parent = options.Parent
    })
    self.TabBar = Core:Create("Frame", {
        Name = "TabBar",
        Size = UDim2.new(1, 0, 0, 45),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    self.TabContent = Core:Create("Frame", {
        Name = "TabContent",
        Size = UDim2.new(1, 0, 1, -45),
        Position = UDim2.new(0, 0, 0, 45),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    return self
end

function Tab:AddTab(name)
    local tabButton = Core:Create("TextButton", {
        Name = name .. "Button",
        Text = name,
        Size = UDim2.new(0, 100, 1, 0),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        TextColor3 = Theme:Get("SecondaryText"),
        BorderSizePixel = 0,
        Parent = self.TabBar
    })
    local tabPane = Core:Create("Frame", {
        Name = name .. "Pane",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        Parent = self.TabContent
    })
    table.insert(self.Tabs, {Name = name, Button = tabButton, Pane = tabPane})
    tabButton.MouseButton1Click:Connect(function() self:SelectTab(name) end)
    if #self.Tabs == 1 then self:SelectTab(name) end
    return tabPane
end

function Tab:SelectTab(name)
    for _, tab in ipairs(self.Tabs) do
        if tab.Name == name then
            tab.Pane.Visible = true
            tab.Button.BackgroundColor3 = Theme:Get("Accent")
            tab.Button.TextColor3 = Color3.fromRGB(255, 255, 255)
            self.CurrentTab = tab
        else
            tab.Pane.Visible = false
            tab.Button.BackgroundColor3 = Theme:Get("SecondaryBackground")
            tab.Button.TextColor3 = Theme:Get("SecondaryText")
        end
    end
end

Components.Tab = Tab

local ScrollingFrame = {}
ScrollingFrame.__index = ScrollingFrame
function ScrollingFrame.new(options)
    local self = setmetatable({}, ScrollingFrame)
    self.MainFrame = Core:Create("Frame", {
        Name = "ScrollContainer",
        Size = options.Size or UDim2.new(1, 0, 1, 0),
        Position = options.Position or UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Theme:Get("Background"),
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Parent = options.Parent
    })
    self.ScrollFrame = Core:Create("ScrollingFrame", {
        Name = "ScrollFrame",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 8,
        Parent = self.MainFrame
    })
    return self
end

function ScrollingFrame:AddElement(element)
    element.Parent = self.ScrollFrame
end

Components.ScrollingFrame = ScrollingFrame

local Sidebar = {}
Sidebar.__index = Sidebar
function Sidebar.new(options)
    local self = setmetatable({}, Sidebar)
    self.Items = {}
    self.MainFrame = Core:Create("Frame", {
        Name = "SidebarContainer",
        Size = options.Size or UDim2.new(0, 200, 1, 0),
        Position = options.Position or UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        Parent = options.Parent
    })
    return self
end

function Sidebar:AddItem(name, callback)
    local itemButton = Core:Create("TextButton", {
        Name = name .. "Button",
        Text = name,
        Size = UDim2.new(1, -16, 0, 40),
        BackgroundColor3 = Theme:Get("Background"),
        TextColor3 = Theme:Get("Text"),
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    Utils:Rounded(itemButton, Theme:Get("Radius"))
    table.insert(self.Items, {Name = name, Button = itemButton})
    itemButton.MouseButton1Click:Connect(function()
        self:SelectItem(name)
        if callback then callback() end
    end)
    if #self.Items == 1 then self:SelectItem(name) end
    return itemButton
end

function Sidebar:SelectItem(name)
    for _, item in ipairs(self.Items) do
        if item.Name == name then
            item.Button.BackgroundColor3 = Theme:Get("Accent")
            item.Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            item.Button.BackgroundColor3 = Theme:Get("Background")
            item.Button.TextColor3 = Theme:Get("Text")
        end
    end
end

Components.Sidebar = Sidebar

local Modal = {}
Modal.__index = Modal
function Modal.new(options)
    local self = setmetatable({}, Modal)
    self.Backdrop = Core:Create("Frame", {
        Name = "Backdrop",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        Parent = options.Parent or game:GetService("CoreGui"):FindFirstChild("RobloxGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"),
        ZIndex = 100
    })
    self.MainFrame = Core:Create("Frame", {
        Name = "ModalContainer",
        Size = options.Size or UDim2.fromOffset(400, 300),
        Position = UDim2.new(0.5, -200, 0.5, -150),
        BackgroundColor3 = Theme:Get("Background"),
        BorderSizePixel = 0,
        Parent = self.Backdrop,
        ZIndex = 101
    })
    Utils:Rounded(self.MainFrame, Theme:Get("Radius"))
    self.Header = Core:Create("Frame", {
        Name = "ModalHeader",
        Size = UDim2.new(1, 0, 0, 50),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    local titleLabel = Core:Create("TextLabel", {
        Name = "Title",
        Text = options.Title or "Modal",
        Size = UDim2.new(1, -50, 1, 0),
        Position = UDim2.new(0, 16, 0, 0),
        BackgroundTransparency = 1,
        TextColor3 = Theme:Get("Text"),
        Parent = self.Header
    })
    self.Content = Core:Create("Frame", {
        Name = "ModalContent",
        Size = UDim2.new(1, 0, 1, -100),
        Position = UDim2.new(0, 0, 0, 50),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    self.Footer = Core:Create("Frame", {
        Name = "ModalFooter",
        Size = UDim2.new(1, 0, 0, 50),
        Position = UDim2.new(0, 0, 1, -50),
        BackgroundColor3 = Theme:Get("SecondaryBackground"),
        BorderSizePixel = 0,
        Parent = self.MainFrame
    })
    return self
end

function Modal:AddButton(name, callback)
    local button = Core:Create("TextButton", {
        Name = name .. "Button",
        Text = name,
        Size = UDim2.new(0, 80, 1, -16),
        BackgroundColor3 = Theme:Get("Accent"),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        Parent = self.Footer
    })
    Utils:Rounded(button, Theme:Get("Radius"))
    button.MouseButton1Click:Connect(function() if callback then callback() end end)
    return button
end

function Modal:SetContent(text)
    local contentLabel = Core:Create("TextLabel", {
        Name = "Content",
        Text = text,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        TextColor3 = Theme:Get("Text"),
        TextWrapped = true,
        Parent = self.Content
    })
    return contentLabel
end

function Modal:Show()
    self.Backdrop.Visible = true
end

function Modal:Hide()
    self.Backdrop.Visible = false
end

Components.Modal = Modal

MyUILibrary.Core = Core
MyUILibrary.Theme = Theme
MyUILibrary.Utils = Utils
MyUILibrary.Icons = Icons
MyUILibrary.Components = Components

function MyUILibrary:Init()
    self.Core:Init()
    self.Theme:Init()
    self.Theme:SetTheme("Executor")
end

return MyUILibrary
