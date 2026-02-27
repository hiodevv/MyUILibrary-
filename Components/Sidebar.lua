local Sidebar = {}

function Sidebar.new(properties)
    properties = properties or {}
    
    local sidebarContainer = Instance.new("Frame")
    sidebarContainer.Name = "SidebarContainer"
    sidebarContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    sidebarContainer.BorderSizePixel = 0
    sidebarContainer.Size = properties.Size or UDim2.new(0, 200, 1, 0)
    sidebarContainer.Position = properties.Position or UDim2.new(0, 0, 0, 0)
    sidebarContainer.Parent = properties.Parent or nil
    
    local sidebarLayout = Instance.new("UIListLayout")
    sidebarLayout.FillDirection = Enum.FillDirection.Vertical
    sidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
    sidebarLayout.Padding = UDim.new(0, 4)
    sidebarLayout.Parent = sidebarContainer
    
    local sidebarPadding = Instance.new("UIPadding")
    sidebarPadding.PaddingLeft = UDim.new(0, 8)
    sidebarPadding.PaddingRight = UDim.new(0, 8)
    sidebarPadding.PaddingTop = UDim.new(0, 8)
    sidebarPadding.PaddingBottom = UDim.new(0, 8)
    sidebarPadding.Parent = sidebarContainer
    
    local sidebarObject = {
        Frame = sidebarContainer,
        Items = {},
        CurrentItem = nil
    }
    
    function sidebarObject:AddItem(name, callback)
        local itemButton = Instance.new("TextButton")
        itemButton.Name = name .. "Button"
        itemButton.Text = name
        itemButton.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
        itemButton.TextColor3 = Color3.fromRGB(150, 150, 160)
        itemButton.BorderSizePixel = 0
        itemButton.Size = UDim2.new(1, 0, 0, 40)
        itemButton.Font = Enum.Font.GothamMedium
        itemButton.TextSize = 12
        itemButton.Parent = self.Frame
        
        local itemCorner = Instance.new("UICorner")
        itemCorner.CornerRadius = UDim.new(0, 6)
        itemCorner.Parent = itemButton
        
        local itemEntry = {
            Name = name,
            Button = itemButton,
            Callback = callback,
            Active = false
        }
        
        table.insert(self.Items, itemEntry)
        
        itemButton.MouseButton1Click:Connect(function()
            self:SelectItem(name)
            if callback then
                callback()
            end
        end)
        
        if #self.Items == 1 then
            self:SelectItem(name)
        end
        
        return itemButton
    end
    
    function sidebarObject:SelectItem(name)
        for _, item in ipairs(self.Items) do
            if item.Name == name then
                item.Button.BackgroundColor3 = Color3.fromRGB(50, 100, 200)
                item.Button.TextColor3 = Color3.fromRGB(255, 255, 255)
                item.Active = true
                self.CurrentItem = item
            else
                item.Button.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
                item.Button.TextColor3 = Color3.fromRGB(150, 150, 160)
                item.Active = false
            end
        end
    end
    
    function sidebarObject:RemoveItem(name)
        for i, item in ipairs(self.Items) do
            if item.Name == name then
                item.Button:Destroy()
                table.remove(self.Items, i)
                break
            end
        end
    end
    
    function sidebarObject:Destroy()
        self.Frame:Destroy()
    end
    
    return sidebarObject
end

return Sidebar
