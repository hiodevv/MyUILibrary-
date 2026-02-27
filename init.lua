--!strict

local MyUILibrary = {}

MyUILibrary.Core = require(script.Core)
MyUILibrary.Theme = require(script.Theme)
MyUILibrary.Utils = require(script.Utils)
MyUILibrary.Components = require(script.Components)
MyUILibrary.Icons = require(script.Icons)

function MyUILibrary:Init()
    MyUILibrary.Core:Init()
    MyUILibrary.Theme:Init()
end

return MyUILibrary
