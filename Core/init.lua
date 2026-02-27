--!strict

local Core = {}

function Core:Init()
end

function Core:Create(className: string, properties: {[string]: any})
    local instance = Instance.new(className)
    for property, value in pairs(properties) do
        instance[property] = value
    end
    return instance
end

return Core
