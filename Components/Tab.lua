local Tab = {}

function Tab.new(properties)
    properties = properties or {}
    
    local tabContainer = Instance.new("Frame")
    tabContainer.Name = "TabContainer"
    tabContainer.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    tabContainer.BorderSizePixel = 0
    tabContainer.Size = properties.Size or UDim2.new(1, 0, 1, 0)
    tabContainer.Position = properties.Position or UDim2.new(0, 0, 0, 0)
    tabContainer.Parent = properties.Parent or nil
    
    local tabBar = Instance.new("Frame")
    tabBar.Name = "TabBar"
    tabBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    tabBar.BorderSizePixel = 0
    tabBar.Size = UDim2.new(1, 0, 0, 45)
    tabBar.Position = UDim2.new(0, 0, 0, 0)
    tabBar.Parent = tabContainer
    
    local tabBarLayout = Instance.new("UIListLayout")
    tabBarLayout.FillDirection = Enum.FillDirection.Horizontal
    tabBarLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tabBarLayout.Padding = UDim.new(0, 0)
    tabBarLayout.Parent = tabBar
    
    local tabContent = Instance.new("Frame")
    tabContent.Name = "TabContent"
    tabContent.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    tabContent.BorderSizePixel = 0
    tabContent.Size = UDim2.new(1, 0, 1, -45)
    tabContent.Position = UDim2.new(0, 0, 0, 45)
    tabContent.Parent = tabContainer
    
    local tabContentLayout = Instance.new("UIListLayout")
    tabContentLayout.FillDirection = Enum.FillDirection.Vertical
    tabContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tabContentLayout.Padding = UDim.new(0, 0)
    tabContentLayout.Parent = tabContent
    
    local tabObject = {
        Frame = tabContainer,
        TabBar = tabBar,
        TabContent = tabContent,
        Tabs = {},
        CurrentTab = nil
    }
    
    function tabObject:AddTab(name)
        local tabButton = Instance.new("TextButton")
        tabButton.Name = name .. "Button"
        tabButton.Text = name
        tabButton.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
        tabButton.TextColor3 = Color3.fromRGB(150, 150, 160)
        tabButton.BorderSizePixel = 0
        tabButton.Size = UDim2.new(0, 100, 1, 0)
        tabButton.Font = Enum.Font.GothamMedium
        tabButton.TextSize = 13
        tabButton.Parent = self.TabBar
        
        local tabPane = Instance.new("Frame")
        tabPane.Name = name .. "Pane"
        tabPane.BackgroundTransparency = 1
        tabPane.BorderSizePixel = 0
        tabPane.Size = UDim2.new(1, 0, 1, 0)
        tabPane.Position = UDim2.new(0, 0, 0, 0)
        tabPane.Visible = false
        tabPane.Parent = self.TabContent
        
        local tabPaneLayout = Instance.new("UIListLayout")
        tabPaneLayout.FillDirection = Enum.FillDirection.Vertical
        tabPaneLayout.SortOrder = Enum.SortOrder.LayoutOrder
        tabPaneLayout.Padding = UDim.new(0, 8)
        tabPaneLayout.Parent = tabPane
        
        local tabPadding = Instance.new("UIPadding")
        tabPadding.PaddingLeft = UDim.new(0, 12)
        tabPadding.PaddingRight = UDim.new(0, 12)
        tabPadding.PaddingTop = UDim.new(0, 12)
        tabPadding.PaddingBottom = UDim.new(0, 12)
        tabPadding.Parent = tabPane
        
        local tabEntry = {
            Name = name,
            Button = tabButton,
            Pane = tabPane,
            Active = false
        }
        
        table.insert(self.Tabs, tabEntry)
        
        tabButton.MouseButton1Click:Connect(function()
            self:SelectTab(name)
        end)
        
        if #self.Tabs == 1 then
            self:SelectTab(name)
        end
        
        return tabPane
    end
    
    function tabObject:SelectTab(name)
        for _, tab in ipairs(self.Tabs) do
            if tab.Name == name then
                tab.Pane.Visible = true
                tab.Button.BackgroundColor3 = Color3.fromRGB(50, 100, 200)
                tab.Button.TextColor3 = Color3.fromRGB(255, 255, 255)
                tab.Active = true
                self.CurrentTab = tab
            else
                tab.Pane.Visible = false
                tab.Button.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
                tab.Button.TextColor3 = Color3.fromRGB(150, 150, 160)
                tab.Active = false
            end
        end
    end
    
    function tabObject:GetTab(name)
        for _, tab in ipairs(self.Tabs) do
            if tab.Name == name then
                return tab.Pane
            end
        end
        return nil
    end
    
    function tabObject:Destroy()
        self.Frame:Destroy()
    end
    
    return tabObject
end

return Tab
