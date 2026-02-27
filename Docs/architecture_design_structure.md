# MyUILibrary - Architecture, Design System, and Structure for Roblox UI

## 1. Fundamental Principles

This Roblox UI library is developed based on the following principles, inspired by the WindUI and Luna libraries, and the Geist and Lucide icon systems, with a strict focus on a clean and production-ready codebase:

*   **Beauty and Modern Aesthetics**: Focus on a visually appealing design, with rounded corners, subtle shadows, clean typography, and a harmonious color palette. The intention is to create a sophisticated and pleasant user experience for general-purpose hubs and scripts.
*   **Ease of Use (Intuitive API)**: The API is designed to be simple, consistent, and easy to learn. Developers can create and manipulate UI components with minimal code, following clear and predictable conventions.
*   **High Customization**: A robust theming system allows users to easily change colors, fonts, sizes, spacing, and other visual attributes to match their project's visual identity. Customization is granular, allowing fine adjustments to each component.
*   **Modularity and Extensibility**: The library is organized into independent modules, allowing components to be used individually or together. This facilitates maintenance, the addition of new components, and integration with other systems.
*   **Optimized Performance for Roblox**: Specific optimization practices for the Roblox environment are applied, ensuring that the UI is responsive, efficient, and does not negatively impact game performance.
*   **Integrated Icon System**: Native support for icons inspired by Lucide and Geist, with an easy mechanism to load, display, and customize SVG icons, converted to `rbxassetid` or directly manipulated within Roblox.
*   **Clean Codebase**: The final code will contain **no `print` statements** and **no inline comments (`--`)**. All explanations and usage details are provided in external documentation.

## 2. Library Architecture

The library is structured into logical modules to promote organization, reusability, and maintainability:

*   **Core**: This module contains the essential and global functionalities of the library. It includes library initialization, global event management (such as screen resizing or theme changes), and fundamental utilities needed throughout the library.
*   **Theme**: Responsible for managing the visual themes of the UI. It allows the definition of predefined themes (e.g., `Dark`, `Light`) and the creation of custom themes. This module stores and provides style variables such as colors, fonts, text sizes, spacing, and border/shadow properties.
*   **Utils**: A set of various utility functions that assist in UI development. This includes functions for `UDim2` and `Vector2` manipulation, value interpolation, generic animations, input validations, and other common operations.
*   **Components**: The main folder that houses all UI components of the library. Each component is encapsulated in its own module, ensuring its independence and facilitating individual import and use. Examples include `Window`, `Button`, `Toggle`, `Slider`, `Dropdown`, `Input`, `Label`, and `Notification`.
*   **Icons**: Module dedicated to the icon system. It is responsible for loading and managing icons, converting them to a usable format in Roblox (likely `rbxassetid` for `ImageLabel`). It provides an API to access icons by name, with support for Lucide and Geist icons.

## 3. Design System

The library's design system defines the visual and interactive guidelines for all components, ensuring consistency and a cohesive user experience:

*   **Typography**: A default font is defined (e.g., `Source Sans Pro` or `Inter`, if available in Roblox, or a similar alternative) and a typographic scale for different elements, such as headings (`h1`, `h2`), subheadings, body text, labels, and button text. This ensures visual hierarchy and readability.
*   **Color Palette**: A comprehensive color palette is established for light and dark themes. It includes primary, secondary, text colors (light, dark, neutral), background colors (primary, secondary, tertiary), border colors, and feedback colors (success, error, warning, info). Colors are accessible through the `Theme` module.
*   **Spacing**: A spacing system based on a modular scale (e.g., multiples of 4px or 8px) is used to define margins, paddings, and spacing between elements. This promotes visual consistency and layout organization.
*   **Borders and Shadows**: Most components have standard rounded corners for a modern and friendly look. Subtle shadows are applied to add depth and highlight interactive elements, following UI design best practices.
*   **Animations and Transitions**: Smooth animations and elegant transitions are incorporated to enhance the user experience. This includes hover effects, visual feedback on click, transitions for toggle states, and open/close animations for windows and popups.

## 4. File Structure (Detailed Example)

```
/
├── MyUILibrary/
│   ├── init.lua
│   ├── Core/
│   │   └── init.lua
│   ├── Theme/
│   │   └── init.lua
│   ├── Utils/
│   │   └── init.lua
│   ├── Components/
│   │   ├── Window.lua
│   │   ├── Button.lua
│   │   ├── Toggle.lua
│   │   ├── Slider.lua
│   │   ├── Dropdown.lua
│   │   ├── Input.lua
│   │   ├── Label.lua
│   │   └── Notification.lua
│   ├── Icons/
│   │   ├── init.lua
│   │   ├── LucideIcons.lua
│   │   └── GeistIcons.lua
│   └── Docs/
│       ├── README.md
│       └── architecture_design_structure.md
├── example.lua
├── .gitignore
└── LICENSE
```

This structure provides a solid foundation for developing a robust, flexible, and aesthetically pleasing UI library for Roblox, adhering to the strict clean code requirements.
