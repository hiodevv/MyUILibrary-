local Wallpaper = {}

function Wallpaper.new(properties)
    properties = properties or {}
    
    local wallpaperFrame = Instance.new("Frame")
    wallpaperFrame.Name = "Wallpaper"
    wallpaperFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    wallpaperFrame.BorderSizePixel = 0
    wallpaperFrame.Size = properties.Size or UDim2.new(1, 0, 1, 0)
    wallpaperFrame.Position = properties.Position or UDim2.new(0, 0, 0, 0)
    wallpaperFrame.Parent = properties.Parent or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    
    local imageLabel = Instance.new("ImageLabel")
    imageLabel.Name = "BackgroundImage"
    imageLabel.BackgroundTransparency = 1
    imageLabel.BorderSizePixel = 0
    imageLabel.Size = UDim2.new(1, 0, 1, 0)
    imageLabel.Position = UDim2.new(0, 0, 0, 0)
    imageLabel.ScaleType = Enum.ScaleType.Crop
    imageLabel.Parent = wallpaperFrame
    
    if properties.ImageId then
        if tonumber(properties.ImageId) then
            imageLabel.Image = "rbxassetid://" .. properties.ImageId
        else
            imageLabel.Image = properties.ImageId
        end
    end
    
    local overlay = Instance.new("Frame")
    overlay.Name = "Overlay"
    overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    overlay.BackgroundTransparency = properties.Opacity or 0.3
    overlay.BorderSizePixel = 0
    overlay.Size = UDim2.new(1, 0, 1, 0)
    overlay.Position = UDim2.new(0, 0, 0, 0)
    overlay.Parent = wallpaperFrame
    
    local container = Instance.new("Frame")
    container.Name = "Container"
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.Size = UDim2.new(1, 0, 1, 0)
    container.Position = UDim2.new(0, 0, 0, 0)
    container.Parent = wallpaperFrame
    
    local wallpaperObject = {
        Frame = wallpaperFrame,
        ImageLabel = imageLabel,
        Overlay = overlay,
        Container = container
    }
    
    function wallpaperObject:SetImage(imageId)
        if tonumber(imageId) then
            self.ImageLabel.Image = "rbxassetid://" .. imageId
        else
            self.ImageLabel.Image = imageId
        end
    end
    
    function wallpaperObject:SetOpacity(opacity)
        self.Overlay.BackgroundTransparency = opacity
    end
    
    function wallpaperObject:Destroy()
        self.Frame:Destroy()
    end
    
    return wallpaperObject
end

return Wallpaper
