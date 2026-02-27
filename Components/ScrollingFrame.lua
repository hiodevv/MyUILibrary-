local ScrollingFrame = {}

function ScrollingFrame.new(properties)
    properties = properties or {}
    
    local scrollContainer = Instance.new("Frame")
    scrollContainer.Name = "ScrollContainer"
    scrollContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    scrollContainer.BorderSizePixel = 0
    scrollContainer.Size = properties.Size or UDim2.new(1, 0, 1, 0)
    scrollContainer.Position = properties.Position or UDim2.new(0, 0, 0, 0)
    scrollContainer.Parent = properties.Parent or nil
    scrollContainer.ClipsDescendants = true
    
    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Name = "ScrollFrame"
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.BorderSizePixel = 0
    scrollFrame.Size = UDim2.new(1, 0, 1, 0)
    scrollFrame.Position = UDim2.new(0, 0, 0, 0)
    scrollFrame.CanvasSize = UDim2.new(1, 0, 2, 0)
    scrollFrame.ScrollBarThickness = 8
    scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 100)
    scrollFrame.Parent = scrollContainer
    
    local scrollLayout = Instance.new("UIListLayout")
    scrollLayout.FillDirection = Enum.FillDirection.Vertical
    scrollLayout.SortOrder = Enum.SortOrder.LayoutOrder
    scrollLayout.Padding = UDim.new(0, 8)
    scrollLayout.Parent = scrollFrame
    
    local scrollPadding = Instance.new("UIPadding")
    scrollPadding.PaddingLeft = UDim.new(0, 12)
    scrollPadding.PaddingRight = UDim.new(0, 12)
    scrollPadding.PaddingTop = UDim.new(0, 12)
    scrollPadding.PaddingBottom = UDim.new(0, 12)
    scrollPadding.Parent = scrollFrame
    
    local scrollObject = {
        Frame = scrollContainer,
        ScrollFrame = scrollFrame,
        Layout = scrollLayout
    }
    
    function scrollObject:AddElement(element)
        element.Parent = self.ScrollFrame
        self:UpdateCanvasSize()
    end
    
    function scrollObject:UpdateCanvasSize()
        local totalSize = 0
        for _, child in ipairs(self.ScrollFrame:GetChildren()) do
            if child:IsA("GuiObject") then
                totalSize = totalSize + child.AbsoluteSize.Y + 8
            end
        end
        self.ScrollFrame.CanvasSize = UDim2.new(1, 0, 0, totalSize + 24)
    end
    
    function scrollObject:Clear()
        for _, child in ipairs(self.ScrollFrame:GetChildren()) do
            if child:IsA("GuiObject") and child.Name ~= "UIListLayout" and child.Name ~= "UIPadding" then
                child:Destroy()
            end
        end
        self:UpdateCanvasSize()
    end
    
    function scrollObject:SetScrollPosition(position)
        self.ScrollFrame.CanvasPosition = Vector2.new(0, position)
    end
    
    function scrollObject:Destroy()
        self.Frame:Destroy()
    end
    
    return scrollObject
end

return ScrollingFrame
