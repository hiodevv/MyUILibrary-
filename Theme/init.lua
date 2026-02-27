--!strict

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
            CodeKeyword = Color3.fromRGB(255, 100, 200),
            CodeString = Color3.fromRGB(255, 255, 100),
            CodeComment = Color3.fromRGB(100, 100, 100),
            CodeNumber = Color3.fromRGB(150, 100, 255),
        }
    }
}

function Theme:Init()
end

function Theme:Get(key: string)
    return self.Themes[self.Current][key]
end

local Signal = {}
Signal.__index = Signal
function Signal.new() return setmetatable({Handlers = {}}, Signal) end
function Signal:Connect(f) table.insert(self.Handlers, f) end
function Signal:Fire(...) for _, f in ipairs(self.Handlers) do f(...) end end

Theme.OnThemeChanged = Signal.new()

function Theme:SetTheme(themeName: string)
    if self.Themes[themeName] then
        self.Current = themeName
        self.OnThemeChanged:Fire(self.Themes[themeName])
    end
end

function Theme:AddTheme(name: string, config: {[string]: any})
    self.Themes[name] = config
end

return Theme
