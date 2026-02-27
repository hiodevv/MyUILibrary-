# MyUILibrary - A Modern UI Library for Roblox Hubs and Scripts

## Introduction

MyUILibrary is a User Interface (UI) library for Roblox designed with a focus on **beauty**, **ease of use**, and **high customizability**, now specifically tailored for **general-purpose hubs and scripts**. Inspired by popular UI libraries like WindUI and Luna, and utilizing a robust icon system based on Geist and Lucide, this library aims to empower developers to create sophisticated, visually appealing, and highly functional user interfaces with minimal effort.

Our fundamental principles include:

*   **Modern Aesthetics**: Clean design, rounded corners, subtle shadows, and legible typography for a pleasant user experience, with a strong emphasis on dark themes and vibrant accent colors.
*   **Intuitive API**: A simple and consistent Application Programming Interface (API) that facilitates the creation and manipulation of components.
*   **Extensive Customization**: Support for themes and granular style options to adapt the UI to any project's visual identity.
*   **Modularity**: Independent components that can be used individually or in conjunction, allowing for flexible UI construction.
*   **Optimized Performance**: Developed with best practices to ensure efficiency in the Roblox environment.
*   **Integrated Icon System**: Easy access to a vast collection of high-quality icons for a polished look.
*   **Clean Codebase**: The library's internal code is designed to be free of `print` statements and inline comments, promoting a clean and efficient execution environment. All documentation and usage examples are provided externally.

## Installation

To use MyUILibrary in your Roblox project, follow these steps:

1.  Clone the repository or download the `MyUILibrary` folder.
2.  Place the `MyUILibrary` folder into `ReplicatedStorage` in your Roblox Studio project.
3.  In your main `LocalScript`, you can initialize the library as follows:

For a quick start, you can also use the provided `example.lua` script. Place it in `StarterPlayerScripts` or any other `LocalScript` location, and it will demonstrate various components of the library.

```lua
--!strict

local MyUILibrary = require(game:GetService("ReplicatedStorage").MyUILibrary)
MyUILibrary:Init()

-- Now you can start creating your UI components!
```

### Using with `loadstring` (for executors)

For environments that support `loadstring` and `game:HttpGet`, you can load the library directly from a hosted source. First, you need to host the `main.lua` file (located in the root of the `MyUILibrary` folder) on a platform that provides a raw URL (e.g., GitHub Gist, Raw GitHub, Pastebin). Once hosted, you can use the following snippet:

```lua
local MyUILibrary = loadstring(game:HttpGet("YOUR_RAW_GITHUB_OR_PASTEBIN_LINK_TO_MAIN.LUA"))()
MyUILibrary:Init()

-- Now you can start creating your UI components!
```

**Important**: Replace `"YOUR_RAW_GITHUB_OR_PASTEBIN_LINK_TO_MAIN.LUA"` with the actual raw URL of your hosted `main.lua` file.

## Basic Usage

### Creating a Window

The `Window` component is the foundation for most interfaces. It provides a draggable and resizable container for other UI elements.

```lua
--!strict

local MyUILibrary = require(game:GetService("ReplicatedStorage").MyUILibrary)
MyUILibrary:Init()

local myWindow = MyUILibrary.Components.Window.new({
    Title = "My Awesome Hub",
    Icon = "home", -- Lucide Icon (or Geist, see Icons section)
    Size = UDim2.fromOffset(600, 450)
})

-- The window is automatically added to PlayerGui or CoreGui.
```

## Components

MyUILibrary offers a variety of pre-built components to accelerate your UI development.

### Window

Creates a main window for your UI. Supports title, icon, initial size, and other configuration options.

**Creation Example:**

```lua
local myWindow = MyUILibrary.Components.Window.new({
    Title = "Game Settings",
    Icon = "settings",
    Size = UDim2.fromOffset(700, 500)
})
```

### Button

A clickable button that executes a function when activated.

**Creation Example:**

```lua
local myButton = MyUILibrary.Components.Button.new({
    Name = "Click Here",
    Parent = myWindow.Content, -- Adds to the window's content container
    Callback = function()
        -- Your action here
    end
})
```

### Toggle

A switch that alternates between two states (on/off).

**Creation Example:**

```lua
local myToggle = MyUILibrary.Components.Toggle.new({
    Name = "Enable Feature",
    Parent = myWindow.Content,
    Default = false,
    Callback = function(newValue)
        -- Handle toggle state change
    end
})
```

### Slider

A slider control to select a value within a range.

**Creation Example:**

```lua
local mySlider = MyUILibrary.Components.Slider.new({
    Name = "Volume",
    Parent = myWindow.Content,
    Min = 0,
    Max = 100,
    Default = 50,
    Callback = function(newValue)
        -- Handle slider value change
    end
})
```

### Dropdown

A dropdown menu to select an option from a list.

**Creation Example:**

```lua
local myDropdown = MyUILibrary.Components.Dropdown.new({
    Name = "Quality Option",
    Parent = myWindow.Content,
    Options = {"Low", "Medium", "High", "Ultra"},
    Default = "Medium",
    Callback = function(selectedOption)
        -- Handle selected option
    end
})
```

### Input

A text field for user input.

**Creation Example:**

```lua
local myInput = MyUILibrary.Components.Input.new({
    Name = "Username",
    Parent = myWindow.Content,
    Placeholder = "Enter your name",
    Callback = function(text)
        -- Handle input text
    end
})
```

### Label

A simple text component to display information.

**Creation Example:**

```lua
local myLabel = MyUILibrary.Components.Label.new({
    Text = "Welcome to MyUILibrary!",
    Parent = myWindow.Content
})
```

### Notification

Displays temporary messages to the user.

**Creation Example:**

```lua
MyUILibrary.Components.Notification.new({
    Title = "Success!",
    Content = "Your action was completed successfully.",
    Duration = 5 -- Notification will disappear after 5 seconds
})
```

## Theming System

MyUILibrary comes with predefined `Dark` and `Light` themes and allows for the creation of custom themes.

### Using Existing Themes

You can change the theme globally at any time:

```lua
MyUILibrary.Theme:SetTheme("Light") -- Changes to the light theme
-- Or:
MyUILibrary.Theme:SetTheme("Dark") -- Changes to the dark theme
```

### Creating Custom Themes

You can add your own themes by defining a table of colors and properties:

```lua
MyUILibrary.Theme:AddTheme("MyCustomTheme", {
    Background = Color3.fromRGB(50, 0, 50),
    SecondaryBackground = Color3.fromRGB(70, 0, 70),
    Accent = Color3.fromRGB(255, 100, 255),
    Text = Color3.fromRGB(255, 255, 255),
    SecondaryText = Color3.fromRGB(200, 150, 200),
    Border = Color3.fromRGB(100, 0, 100),
    Radius = 10,
})

MyUILibrary.Theme:SetTheme("MyCustomTheme")
```

## Icon System

The library integrates icons from the Lucide and Geist collections. You can specify which library to use or let the library try to find the icon.

### Using Icons

When creating components that accept an `Icon` parameter, you can pass the icon name:

```lua
-- Using a Lucide icon (default)
local windowWithHomeIcon = MyUILibrary.Components.Window.new({
    Title = "Home",
    Icon = "home"
})

-- Specifying the library (optional, but recommended for clarity)
local windowWithGeistCopyIcon = MyUILibrary.Components.Window.new({
    Title = "Copy",
    Icon = "geist/copy" -- Format: "library/icon-name"
})

-- The library will try to find the icon if the library is not specified
local windowWithBellIcon = MyUILibrary.Components.Window.new({
    Title = "Notifications",
    Icon = "bell" -- Will search in Lucide first, then Geist
})
```

**Note**: Icons are currently mapped to placeholder `rbxassetid`s. In a full implementation, you would need a process to convert SVGs to Roblox images and obtain their `rbxassetid`s, or use an `ImageLabel`-based icon solution with spritesheets.

## API Reference

*   `MyUILibrary:Init()`: Initializes the library.
*   `MyUILibrary.Theme:SetTheme(themeName: string)`: Sets the current theme.
*   `MyUILibrary.Theme:AddTheme(name: string, config: {[string]: any})`: Adds a new custom theme.
*   `MyUILibrary.Theme:Get(key: string)`: Gets a property from the current theme (e.g., `BackgroundColor`).
*   `MyUILibrary.Icons:GetIcon(name: string, library: string?)`: Returns the `rbxassetid` for the specified icon.
*   `MyUILibrary.Components.Window.new(...)`: Creates a new window.
*   `MyUILibrary.Components.Button.new(...)`: Creates a new button.
*   `MyUILibrary.Components.Toggle.new(...)`: Creates a new toggle.
*   `MyUILibrary.Components.Slider.new(...)`: Creates a new slider.
*   `MyUILibrary.Components.Dropdown.new(...)`: Creates a new dropdown.
*   `MyUILibrary.Components.Input.new(...)`: Creates a new text input field.
*   `MyUILibrary.Components.Label.new(...)`: Creates a new text label.
*   `MyUILibrary.Components.Notification.new(...)`: Creates a new notification.

## Contribution

If you are interested in contributing to MyUILibrary, please open an issue or pull request on the GitHub repository.

## License

This library is distributed under the MIT License. See the `LICENSE` file for more details.
