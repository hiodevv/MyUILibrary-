--!strict

local Icons = {
    Lucide = require(script.LucideIcons),
    Geist = require(script.GeistIcons)
}

function Icons:GetIcon(name: string, library: string?)
    if name:find("/") then
        local parts = name:split("/")
        library = parts[1]
        name = parts[2]
    end
    
    library = library or "Lucide"
    if self[library] and self[library][name] then
        return self[library][name]
    end
    
    for libName, libIcons in pairs(self) do
        if libIcons[name] then
            return libIcons[name]
        end
    end
    
    return "rbxassetid://0"
end

return Icons
