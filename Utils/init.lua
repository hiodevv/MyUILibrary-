--!strict

local Utils = {}

local TweenService = game:GetService("TweenService")

function Utils:Tween(instance: Instance, duration: number, properties: {[string]: any})
    local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    local tween = TweenService:Create(instance, tweenInfo, properties)
    tween:Play()
    return tween
end

function Utils:Rounded(instance: Instance, radius: number)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius)
    corner.Parent = instance
    return corner
end

function Utils:Padding(instance: Instance, padding: number)
    local uiPadding = Instance.new("UIPadding")
    uiPadding.PaddingLeft = UDim.new(0, padding)
    uiPadding.PaddingRight = UDim.new(0, padding)
    uiPadding.PaddingTop = UDim.new(0, padding)
    uiPadding.PaddingBottom = UDim.new(0, padding)
    uiPadding.Parent = instance
    return uiPadding
end

function Utils:Shadow(instance: Instance)
    local shadow = Instance.new("UIStroke")
    shadow.Color = Color3.fromRGB(0, 0, 0)
    shadow.Transparency = 0.8
    shadow.Thickness = 1
    shadow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    shadow.Parent = instance
    return shadow
end

return Utils
