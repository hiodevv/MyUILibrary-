local Modal = {}

function Modal.new(properties)
    properties = properties or {}
    
    local backdrop = Instance.new("Frame")
    backdrop.Name = "Backdrop"
    backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    backdrop.BackgroundTransparency = 0.5
    backdrop.BorderSizePixel = 0
    backdrop.Size = UDim2.new(1, 0, 1, 0)
    backdrop.Position = UDim2.new(0, 0, 0, 0)
    backdrop.Parent = properties.Parent or nil
    backdrop.ZIndex = 100
    
    local modalContainer = Instance.new("Frame")
    modalContainer.Name = "ModalContainer"
    modalContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    modalContainer.BorderSizePixel = 0
    modalContainer.Size = properties.Size or UDim2.fromOffset(400, 300)
    modalContainer.Position = UDim2.new(0.5, -200, 0.5, -150)
    modalContainer.Parent = backdrop
    modalContainer.ZIndex = 101
    
    local modalCorner = Instance.new("UICorner")
    modalCorner.CornerRadius = UDim.new(0, 12)
    modalCorner.Parent = modalContainer
    
    local modalHeader = Instance.new("Frame")
    modalHeader.Name = "ModalHeader"
    modalHeader.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    modalHeader.BorderSizePixel = 0
    modalHeader.Size = UDim2.new(1, 0, 0, 50)
    modalHeader.Position = UDim2.new(0, 0, 0, 0)
    modalHeader.Parent = modalContainer
    
    local headerCorner = Instance.new("UICorner")
    headerCorner.CornerRadius = UDim.new(0, 12)
    headerCorner.Parent = modalHeader
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "Title"
    titleLabel.Text = properties.Title or "Modal"
    titleLabel.BackgroundTransparency = 1
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 16
    titleLabel.Size = UDim2.new(1, -50, 1, 0)
    titleLabel.Position = UDim2.new(0, 16, 0, 0)
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = modalHeader
    
    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Text = "×"
    closeButton.BackgroundTransparency = 1
    closeButton.TextColor3 = Color3.fromRGB(200, 200, 200)
    closeButton.Font = Enum.Font.GothamBold
    closeButton.TextSize = 24
    closeButton.Size = UDim2.new(0, 40, 1, 0)
    closeButton.Position = UDim2.new(1, -40, 0, 0)
    closeButton.Parent = modalHeader
    
    local modalContent = Instance.new("Frame")
    modalContent.Name = "ModalContent"
    modalContent.BackgroundTransparency = 1
    modalContent.BorderSizePixel = 0
    modalContent.Size = UDim2.new(1, 0, 1, -100)
    modalContent.Position = UDim2.new(0, 0, 0, 50)
    modalContent.Parent = modalContainer
    
    local contentLayout = Instance.new("UIListLayout")
    contentLayout.FillDirection = Enum.FillDirection.Vertical
    contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    contentLayout.Padding = UDim.new(0, 8)
    contentLayout.Parent = modalContent
    
    local contentPadding = Instance.new("UIPadding")
    contentPadding.PaddingLeft = UDim.new(0, 16)
    contentPadding.PaddingRight = UDim.new(0, 16)
    contentPadding.PaddingTop = UDim.new(0, 12)
    contentPadding.PaddingBottom = UDim.new(0, 12)
    contentPadding.Parent = modalContent
    
    local modalFooter = Instance.new("Frame")
    modalFooter.Name = "ModalFooter"
    modalFooter.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    modalFooter.BorderSizePixel = 0
    modalFooter.Size = UDim2.new(1, 0, 0, 50)
    modalFooter.Position = UDim2.new(0, 0, 1, -50)
    modalFooter.Parent = modalContainer
    
    local footerLayout = Instance.new("UIListLayout")
    footerLayout.FillDirection = Enum.FillDirection.Horizontal
    footerLayout.SortOrder = Enum.SortOrder.LayoutOrder
    footerLayout.Padding = UDim.new(0, 8)
    footerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    footerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    footerLayout.Parent = modalFooter
    
    local footerPadding = Instance.new("UIPadding")
    footerPadding.PaddingLeft = UDim.new(0, 12)
    footerPadding.PaddingRight = UDim.new(0, 12)
    footerPadding.PaddingTop = UDim.new(0, 8)
    footerPadding.PaddingBottom = UDim.new(0, 8)
    footerPadding.Parent = modalFooter
    
    local modalObject = {
        Backdrop = backdrop,
        Frame = modalContainer,
        Content = modalContent,
        Footer = modalFooter,
        Visible = true,
        OnClose = nil
    }
    
    function modalObject:Show()
        self.Backdrop.Visible = true
        self.Visible = true
    end
    
    function modalObject:Hide()
        self.Backdrop.Visible = false
        self.Visible = false
    end
    
    function modalObject:AddButton(name, callback)
        local button = Instance.new("TextButton")
        button.Name = name .. "Button"
        button.Text = name
        button.BackgroundColor3 = Color3.fromRGB(50, 100, 200)
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.BorderSizePixel = 0
        button.Size = UDim2.new(0, 80, 1, 0)
        button.Font = Enum.Font.GothamMedium
        button.TextSize = 12
        button.Parent = self.Footer
        
        local buttonCorner = Instance.new("UICorner")
        buttonCorner.CornerRadius = UDim.new(0, 6)
        buttonCorner.Parent = button
        
        button.MouseButton1Click:Connect(function()
            if callback then
                callback()
            end
        end)
        
        return button
    end
    
    function modalObject:SetContent(text)
        local contentLabel = Instance.new("TextLabel")
        contentLabel.Name = "Content"
        contentLabel.Text = text
        contentLabel.BackgroundTransparency = 1
        contentLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
        contentLabel.Font = Enum.Font.Gotham
        contentLabel.TextSize = 13
        contentLabel.Size = UDim2.new(1, 0, 0, 50)
        contentLabel.TextWrapped = true
        contentLabel.TextXAlignment = Enum.TextXAlignment.Left
        contentLabel.TextYAlignment = Enum.TextYAlignment.Top
        contentLabel.Parent = self.Content
        
        return contentLabel
    end
    
    function modalObject:Destroy()
        self.Backdrop:Destroy()
    end
    
    closeButton.MouseButton1Click:Connect(function()
        modalObject:Hide()
        if modalObject.OnClose then
            modalObject.OnClose()
        end
    end)
    
    return modalObject
end

return Modal
