# Windows Productivity Toolkit 🚀

A comprehensive [AutoHotkey (AHK)](https://www.autohotkey.com/) script designed to supercharge your Windows workflow. This toolkit bundles a variety of custom shortcuts, context-aware tools, and UI enhancements into a single, easy-to-manage file.

---

## ✨ Features

This script is organized into several modules, each providing a unique set of powerful functionalities.

### 1. Quick-Insert Hotstrings
-   **Hotkey**: `fname`, `eml1`, `haddr`, etc. (customizable text triggers)
-   **Description**: Eliminate repetitive typing. Hotstrings are short, easy-to-remember abbreviations that automatically expand into longer snippets of text like names, email addresses, phone numbers, or code blocks. Just type the trigger word and press `Space` or `Enter`.

![Quick Insert Demo](demos/Quick-Insert%20Hotstrings.gif)

***

### 2. Context-Aware Text Tools

#### Popup Dictionary
-   **Hotkey**: `Alt` + `D`
-   **Description**: Instantly look up the definition of any word on your screen. Simply select a word in any application, press the hotkey, and a clean, non-intrusive popup will appear near your cursor with its definition, fetched from a free dictionary API. The popup disappears automatically when you click or move your mouse.

![Popup Dictionary Demo](demos/Popup_Dictionary_demo.gif)

#### Universal Text Case Converter
-   **Hotkey**: `Ctrl` + `Alt` + `U`
-   **Description**: Cycle through text cases without retyping. Select any block of text and repeatedly press the hotkey to toggle its format between `lowercase`, `Title Case`, and `UPPERCASE`. The script intelligently replaces the selected text and keeps it selected for further action.

![Case Conversion Demo](demos/Case_Conversion_demo.gif)

#### Character & Word Count Tool
-   **Hotkey**: `Ctrl` + `Alt` + `I`
-   **Description**: Get a quick analysis of your selected text. This tool displays a temporary tooltip showing the precise word count and character count. It's perfect for writers, developers, and anyone who needs to adhere to character limits.

![Text Counter Demo](demos/Text_Counter_demo.gif)

***

### 3. Developer & Power User Utilities

#### Command Palette
-   **Hotkey**: `Ctrl` + `Shift` + `P`
-   **Description**: Inspired by modern code editors, the Command Palette is your central hub for accessing all the script's features. Press the hotkey to open a searchable menu. From there, you can type to filter and run any command, from opening websites to toggling system modes.

![Command Palette Demo](demos/Pallette_demo.gif)

#### Open Terminal in Current Folder
-   **Hotkey**: `Ctrl` + `Alt` + `T`
-   **Description**: A must-have for developers. When you're browsing files in Windows File Explorer, use this hotkey to instantly open a new Command Prompt (or Terminal) window that is already navigated to your current directory path.

#### Temporary On-Screen Sticky Note
-   **Hotkey**: `Win` + `Alt` + `N`
-   **Description**: A simple, resizable, always-on-top scratchpad for your temporary thoughts. Use the hotkey to toggle its visibility. The content persists until the script is reloaded, making it perfect for jotting down a quick note during a call or while coding.

![Temp Note Demo](demos/Temp_Note_demo.gif)

#### Custom Project Launcher
-   **Hotkey**: `Win` + `Alt` + `1`
-   **Description**: Automate your project startup sequence. This customizable launcher is a template designed to run multiple commands with a single hotkey. Configure it to navigate to your project directory, start a local development server (`npm run dev`), and open the project's URL in your browser.

***

### 4. Custom Launchers & Menus

#### Personalized Quick-Launch Menu
-   **Hotkey**: `Win` + `Space`
-   **Description**: A clean, custom right-click menu that provides instant access to your most-used applications and folders. It's faster than searching the Start Menu and fully customizable within the script file.

![Quick Launcher Demo](demos/Quick_Launcher_demo.gif)

#### Website & App Shortcuts
-   **Hotkeys**: `Win`+`Alt`+`C` (ChatGPT), `Win`+`Alt`+`G` (Gemini), etc.
-   **Description**: A set of dedicated hotkeys to launch specific websites and applications. These are hardcoded for speed and efficiency, allowing you to open your daily tools without touching the mouse.

***

### 5. System State & UI Enhancements

#### "Focus Mode" Toggle
-   **Hotkey**: `Win` + `Alt` + `F`
-   **Description**: Minimize distractions with a single command. Focus Mode closes a predefined list of distracting applications (like chat or social media apps) and mutes all system sounds. Press the hotkey again to toggle it off and restore system audio.

#### Master "Suspend Hotkeys" Toggle
-   **Hotkey**: `Win` + `Esc`
-   **Description**: Instantly pause and resume all hotkeys in this script. This is useful for gaming, using applications with conflicting shortcuts, or when you need to temporarily disable the script's functionality.

#### Subtle UI & Feedback Enhancements
-   **Hotkeys**: `Ctrl`+`C`, `Ctrl`+`S`, `CapsLock`, `Volume Mute`
-   **Description**: The script provides small, non-intrusive tooltips to confirm common actions. Get visual feedback when you copy text, save a file, or toggle your Caps Lock or system mute, ensuring your commands are registered.

![UI Feedback Demo](demos/UI_Feedback_demo.gif)

---

## ⚙️ Getting Started

### Prerequisites
You need to have [AutoHotkey v1.1](https://www.autohotkey.com/) installed on your Windows machine.

### Installation
1.  **Download**: Clone this repository or download the `Windows-Productivity-Toolkit.ahk` file.
2.  **Run**: Double-click the `.ahk` file to run the script. You will see a new 'H' icon in your system tray, which means the script is active.
3.  **Run on Startup (Recommended)**:
    -   Press `Win`+`R` to open the Run dialog.
    -   Type `shell:startup` and press Enter. This will open your Startup folder.
    -   Create a shortcut to `Windows-Productivity-Toolkit.ahk` and place it in this folder. The script will now run automatically every time you log in.

---

## 🔧 Customization

This script is a template! To make it your own, open the `.ahk` file in a text editor and modify the following sections:

1.  **Change Any Hotkey**: Don't like a default shortcut? Change it! Find the line that defines the hotkey (e.g., `^!u::`) and replace it with your preferred combination. Use the legend below to create your own shortcuts and make the script truly yours.
    ```
    #  -->  Win Key
    !  -->  Alt Key
    ^  -->  Ctrl Key
    +  -->  Shift Key
    ```
    For example, to change the Case Converter from `Ctrl+Alt+U` to `Win+Shift+C`, you would change `^!u::` to `#+c::`.

2.  **Personal Information (Section 1)**: Replace all bracketed placeholders like `[Your Full Name]` and `[your-primary-email@example.com]` with your own information for the hotstrings.

3.  **App & Folder Paths (Sections 2 & 5)**: Update the file paths for VS Code, PowerToys, and your personal project folders to match their locations on your system. Remember to replace `[Your-Username]` with your actual Windows username.

4.  **Focus Mode Apps (Section 6)**: Add or remove application process names (e.g., `slack.exe`, `discord.exe`) from the list of apps to close when you enable Focus Mode.

## 🤝 Contributing

Feel free to fork this repository, make improvements, and submit a pull request. Suggestions and feature ideas are always welcome!
