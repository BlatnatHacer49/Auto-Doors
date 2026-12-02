local function buildGUI(config)
    config = type(config) == "table" and config or {}
    local entityDefinitions = config.EntityDefinitions
    local enabledEntities = config.EnabledEntities
    local initialEntityHighlightsEnabled = config.EntityHighlightsEnabled ~= false
    local initialNameTagMode = config.NameTagMode
    local initialFullbrightEnabled = config.FullbrightEnabled
    local itemDefinitions = config.ItemDefinitions
    local enabledItems = config.EnabledItems
    local initialItemHighlightsEnabled = config.ItemHighlightsEnabled
    local initialAntiAFKEnabled = config.AntiAFKEnabled
    local objectiveDefinitions = config.ObjectiveDefinitions
    local enabledObjectives = config.EnabledObjectives
    local initialObjectiveHighlightsEnabled = config.ObjectiveHighlightsEnabled
    local standaloneEntities = {
        {name = "Test1", display = "Test 1"},
        {name = "Test2", display = "Test 2"},
        {name = "Test3", display = "Test 3"},
        {name = "Test4", display = "Test 4"},
        {name = "Test5", display = "Test 5"},
        {name = "Test6", display = "Test 6"},
        {name = "Test7", display = "Test 7"},
        {name = "Test8", display = "Test 8"},
        {name = "Test9", display = "Test 9"},
        {name = "Test10", display = "Test 10"},
    }
    entityDefinitions = type(entityDefinitions) == "table" and entityDefinitions or standaloneEntities
    local standaloneItems = {
        {name = "Test1", display = "Test 1"},
        {name = "Test2", display = "Test 2"},
        {name = "Test3", display = "Test 3"},
        {name = "Test4", display = "Test 4"},
        {name = "Test5", display = "Test 5"},
        {name = "Test6", display = "Test 6"},
        {name = "Test7", display = "Test 7"},
        {name = "Test8", display = "Test 8"},
        {name = "Test9", display = "Test 9"},
        {name = "Test10", display = "Test 10"},
    }
    itemDefinitions = type(itemDefinitions) == "table" and itemDefinitions or standaloneItems
    enabledItems = type(enabledItems) == "table" and enabledItems or {}
    local standaloneObjectives = {
        {name = "Test1", display = "Test 1"},
        {name = "Test2", display = "Test 2"},
        {name = "Test3", display = "Test 3"},
        {name = "Test4", display = "Test 4"},
        {name = "Test5", display = "Test 5"},
        {name = "Test6", display = "Test 6"},
        {name = "Test7", display = "Test 7"},
        {name = "Test8", display = "Test 8"},
        {name = "Test9", display = "Test 9"},
        {name = "Test10", display = "Test 10"},
    }
    objectiveDefinitions = type(objectiveDefinitions) == "table" and objectiveDefinitions or standaloneObjectives
    enabledObjectives = type(enabledObjectives) == "table" and enabledObjectives or {}

    local AutoDoors = Instance.new("ScreenGui")
    if type(config.ClaimScreenGui) == "function" then
        config.ClaimScreenGui(AutoDoors)
    end
    local MainWindow = Instance.new("Frame")
    local Header = Instance.new("Frame")
    local TitleLine = Instance.new("Frame")
    local Title = Instance.new("TextLabel")
    local Description = Instance.new("TextLabel")
    local Resize = Instance.new("TextButton")
    local Minimize = Instance.new("TextButton")
    local Close = Instance.new("TextButton")
    local SelectedTab = Instance.new("Frame")
    local DetectionPage = Instance.new("ScrollingFrame")
    local EntityHighlightsModule = Instance.new("Frame")
    local EntityHighlightsText = Instance.new("TextLabel")
    local EntityHighlightsCheckbox = Instance.new("TextButton")
    local SectionEntityDetection = Instance.new("TextLabel")
    local EntityListModule = Instance.new("TextButton")
    local EntityArrow = Instance.new("TextLabel")
    local EntityDropdown = Instance.new("ScrollingFrame")
    local NameTagModule = Instance.new("TextButton")
    local NameTagArrow = Instance.new("TextLabel")
    local NameTagDropdown = Instance.new("ScrollingFrame")
    local AutomationPage = Instance.new("ScrollingFrame")
    local SectionAutomation = Instance.new("TextLabel")
    local Tabs = Instance.new("Frame")
    local Detection = Instance.new("TextButton")
    local Automation = Instance.new("TextButton")
    local Notifications = Instance.new("Frame")
    local UIListLayout = Instance.new("UIListLayout")
    local CloseConfirmation = Instance.new("Frame")
    local ConfirmationText = Instance.new("TextLabel")
    local ConfirmationExplanation = Instance.new("TextLabel")
    local Cancel = Instance.new("TextButton")
    local CloseScript = Instance.new("TextButton")

    local ExtraControls = {
        MiscellaneousPage = Instance.new("ScrollingFrame"),
        SectionMiscellaneous = Instance.new("TextLabel"),
        FullbrightModule = Instance.new("Frame"),
        FullbrightText = Instance.new("TextLabel"),
        FullbrightCheckbox = Instance.new("TextButton"),
        SectionItemDetection = Instance.new("TextLabel"),
        ItemListModule = Instance.new("TextButton"),
        ItemArrow = Instance.new("TextLabel"),
        ItemDropdown = Instance.new("ScrollingFrame"),
        ItemHighlightsModule = Instance.new("Frame"),
        ItemHighlightsText = Instance.new("TextLabel"),
        ItemHighlightsCheckbox = Instance.new("TextButton"),
        ItemHighlightsChanged = Instance.new("BindableEvent"),
        ItemHighlightsEnabled = initialItemHighlightsEnabled ~= false,
        ItemHighlightsHovering = false,
        ItemEnabledChanged = Instance.new("BindableEvent"),
        SectionObjectives = Instance.new("TextLabel"),
        ObjectiveListModule = Instance.new("TextButton"),
        ObjectiveArrow = Instance.new("TextLabel"),
        ObjectiveDropdown = Instance.new("ScrollingFrame"),
        ObjectiveDropdownClip = Instance.new("Frame"),
        ObjectiveHighlightsModule = Instance.new("Frame"),
        ObjectiveHighlightsText = Instance.new("TextLabel"),
        ObjectiveHighlightsCheckbox = Instance.new("TextButton"),
        ObjectiveHighlightsChanged = Instance.new("BindableEvent"),
        ObjectiveHighlightsEnabled = initialObjectiveHighlightsEnabled ~= false,
        ObjectiveHighlightsHovering = false,
        ObjectiveEnabledChanged = Instance.new("BindableEvent"),
        FullbrightChanged = Instance.new("BindableEvent"),
        FullbrightEnabled = initialFullbrightEnabled == true,
        FullbrightHovering = false,
        AntiAFKModule = Instance.new("Frame"),
        AntiAFKText = Instance.new("TextLabel"),
        AntiAFKCheckbox = Instance.new("TextButton"),
        AntiAFKChanged = Instance.new("BindableEvent"),
        AntiAFKEnabled = initialAntiAFKEnabled == true,
        AntiAFKHovering = false,
    }

    local C = {
        Background = Color3.fromRGB(17, 19, 27),
        Panel = Color3.fromRGB(22, 24, 33),
        Surface = Color3.fromRGB(29, 32, 43),
        SurfaceHover = Color3.fromRGB(39, 42, 55),
        Red = Color3.fromRGB(255, 73, 84),
        RedHover = Color3.fromRGB(255, 102, 111),
        White = Color3.fromRGB(255, 255, 255),
        UIStroke1 = Color3.fromRGB(67, 73, 91),
        SecondaryText = Color3.fromRGB(157, 163, 180),
        Black = Color3.fromRGB(0, 0, 0),
    }

    local CoreGui = game:GetService("CoreGui")
    local ContentProvider = game:GetService("ContentProvider")
    local TextService = game:GetService("TextService")
    local RunService = game:GetService("RunService")
    local fontsReady = false
    local fontLoadSucceeded = false
    local fontsReadyEvent = Instance.new("BindableEvent")
    local LocalPlayer = game:GetService("Players").LocalPlayer
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local guiParent = RunService:IsStudio() and PlayerGui or CoreGui
    if type(config.IsRuntimeActive) == "function" and not config.IsRuntimeActive() then
        AutoDoors:Destroy()
        error("Runtime stopped during GUI setup")
    end

    for _, root in ipairs({CoreGui, PlayerGui}) do
        local previousGui = root:FindFirstChild("AutoDoors")
        if previousGui then previousGui:Destroy() end
    end

    local UI = {}

    UI.addCorner = function(parent, radius, bottomOnly)
        local corner = Instance.new("UICorner")
        if bottomOnly then
            corner.TopLeftRadius = UDim.new(0, 0)
            corner.TopRightRadius = UDim.new(0, 0)
            corner.BottomLeftRadius = UDim.new(0, radius)
            corner.BottomRightRadius = UDim.new(0, radius)
        elseif radius ~= nil then
            corner.CornerRadius = UDim.new(0, radius)
        end
        corner.Parent = parent
        return corner
    end

    UI.addStroke = function(parent, color, thickness)
        local stroke = Instance.new("UIStroke")
        stroke.Color = color or C.UIStroke1
        stroke.Thickness = thickness or 1
        stroke.Parent = parent
        return stroke
    end

    AutoDoors.Name = "AutoDoors"
    AutoDoors.Enabled = false
    AutoDoors.Parent = guiParent
    AutoDoors.ZIndexBehavior = Enum.ZIndexBehavior.Global
    AutoDoors.DisplayOrder = 9999
    AutoDoors.ResetOnSpawn = false

    MainWindow.Name = "MainWindow"
    MainWindow.Parent = AutoDoors
    MainWindow.BackgroundColor3 = C.Background
    MainWindow.BorderSizePixel = 0
    MainWindow.ClipsDescendants = true
    MainWindow.Position = UDim2.new(0, 350, 0, 1)
    MainWindow.Size = UDim2.new(0, 430, 0, 600)
    MainWindow.ZIndex = 0
    UI.addCorner(MainWindow, 10)
    UI.addStroke(MainWindow, C.UIStroke1, 1)

    Header.Name = "Header"
    Header.Parent = MainWindow
    Header.BackgroundColor3 = C.Panel
    Header.BorderSizePixel = 0
    Header.Size = UDim2.new(0, 430, 0, 60)
    Header.ZIndex = 1
    UI.addCorner(Header)

    TitleLine.Name = "TitleLine"
    TitleLine.Parent = Header
    TitleLine.BackgroundColor3 = C.RedHover
    TitleLine.BorderColor3 = C.RedHover
    TitleLine.BorderSizePixel = 0
    TitleLine.Position = UDim2.new(0, 0, 0, 8)
    TitleLine.Size = UDim2.new(0, 4, 0, 48)
    TitleLine.ZIndex = 2
    UI.addCorner(TitleLine, 0)

    Title.Name = "Title"
    Title.Parent = Header
    Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0, 15, 0, 13)
    Title.Size = UDim2.new(0, 280, 0, 20)
    Title.ZIndex = 2
    Title.Font = Enum.Font.GothamBold
    Title.Text = "AUTO DOORS"
    Title.TextColor3 = C.White
    Title.TextSize = 19
    Title.TextXAlignment = Enum.TextXAlignment.Left

    Description.Name = "Description"
    Description.Parent = Header
    Description.BackgroundTransparency = 1
    Description.Position = UDim2.new(0, 15, 0, 37)
    Description.Size = UDim2.new(0, 280, 0, 10)
    Description.ZIndex = 2
    Description.Font = Enum.Font.GothamMedium
    Description.Text = "DETECTION / AUTOMATION"
    Description.TextColor3 = C.SecondaryText
    Description.TextSize = 9
    Description.TextXAlignment = Enum.TextXAlignment.Left

    Resize.Name = "Resize"
    Resize.Parent = Header
    Resize.BackgroundColor3 = C.Surface
    Resize.BorderSizePixel = 0
    Resize.Position = UDim2.new(0, 355, 0, 15)
    Resize.ZIndex = 2
    Resize.Size = UDim2.new(0, 30, 0, 30)
    Resize.AutoButtonColor = false
    Resize.Font = Enum.Font.GothamBold
    Resize.Text = "▢"
    Resize.TextColor3 = C.White
    Resize.TextSize = 15
    UI.addCorner(Resize)

    Minimize.Name = "Minimize"
    Minimize.Parent = Header
    Minimize.BackgroundColor3 = C.Surface
    Minimize.BorderSizePixel = 0
    Minimize.Position = UDim2.new(0, 320, 0, 15)
    Minimize.ZIndex = 2
    Minimize.Size = UDim2.new(0, 30, 0, 30)
    Minimize.AutoButtonColor = false
    Minimize.Font = Enum.Font.GothamMedium
    Minimize.Text = "—"
    Minimize.TextColor3 = C.White
    Minimize.TextSize = 15
    UI.addCorner(Minimize)

    Close.Name = "Close"
    Close.Parent = Header
    Close.BackgroundColor3 = C.Red
    Close.BorderSizePixel = 0
    Close.Position = UDim2.new(0, 390, 0, 15)
    Close.ZIndex = 2
    Close.Size = UDim2.new(0, 30, 0, 30)
    Close.AutoButtonColor = false
    Close.Font = Enum.Font.Gotham
    Close.Text = "×"
    Close.TextColor3 = C.White
    Close.TextSize = 40
    UI.addCorner(Close)

    SelectedTab.Name = "SelectedTab"
    SelectedTab.Parent = MainWindow
    SelectedTab.BackgroundTransparency = 1
    SelectedTab.Position = UDim2.new(0, 15, 0, 120)
    SelectedTab.Size = UDim2.new(0, 400, 0, 465)
    SelectedTab.ZIndex = 3

    DetectionPage.Name = "DetectionPage"
    DetectionPage.Parent = SelectedTab
    DetectionPage.BackgroundTransparency = 1
    DetectionPage.BorderSizePixel = 0
    DetectionPage.Size = UDim2.new(1, 0, 1, 0)
    DetectionPage.Visible = false
    DetectionPage.CanvasSize = UDim2.new(0, 0, 0, 440)
    DetectionPage.ZIndex = 4
    DetectionPage.ScrollBarThickness = 4
    DetectionPage.Active = true
    DetectionPage.ScrollingEnabled = true

    EntityHighlightsModule.Name = "EntityHighlightsModule"
    EntityHighlightsModule.Parent = DetectionPage
    EntityHighlightsModule.BackgroundColor3 = C.Panel
    EntityHighlightsModule.BorderSizePixel = 0
    EntityHighlightsModule.Position = UDim2.new(0, 1, 0, 130)
    EntityHighlightsModule.ZIndex = 5
    EntityHighlightsModule.Size = UDim2.new(0, 398, 0, 50)

    EntityHighlightsText.Name = "EntityHighlightsText"
    EntityHighlightsText.Parent = EntityHighlightsModule
    EntityHighlightsText.BackgroundTransparency = 1
    EntityHighlightsText.Position = UDim2.new(0, 12, 0, 0)
    EntityHighlightsText.ZIndex = 6
    EntityHighlightsText.Size = UDim2.new(1, -70, 1, 0)
    EntityHighlightsText.Font = Enum.Font.GothamMedium
    EntityHighlightsText.Text = "Entity Highlights"
    EntityHighlightsText.TextColor3 = C.White
    EntityHighlightsText.TextSize = 15
    EntityHighlightsText.TextXAlignment = Enum.TextXAlignment.Left

    EntityHighlightsCheckbox.Name = "EntityHighlightsCheckbox"
    EntityHighlightsCheckbox.Parent = EntityHighlightsModule
    EntityHighlightsCheckbox.BackgroundColor3 = initialEntityHighlightsEnabled and C.Red or C.Background
    EntityHighlightsCheckbox.BorderSizePixel = 0
    EntityHighlightsCheckbox.Position = UDim2.new(1, -38, 0.5, -13)
    EntityHighlightsCheckbox.ZIndex = 6
    EntityHighlightsCheckbox.Size = UDim2.new(0, 26, 0, 26)
    EntityHighlightsCheckbox.AutoButtonColor = false
    EntityHighlightsCheckbox.Font = Enum.Font.GothamMedium
    EntityHighlightsCheckbox.Text = initialEntityHighlightsEnabled and "✓" or ""
    EntityHighlightsCheckbox.TextColor3 = C.White
    EntityHighlightsCheckbox.TextSize = 15
    UI.addCorner(EntityHighlightsCheckbox)
    UI.addCorner(EntityHighlightsModule)
    UI.addStroke(EntityHighlightsModule, C.UIStroke1, 1)

    SectionEntityDetection.Name = "SectionEntity"
    SectionEntityDetection.Parent = DetectionPage
    SectionEntityDetection.BackgroundTransparency = 1
    SectionEntityDetection.Position = UDim2.new(0, 0, 0, -1)
    SectionEntityDetection.Size = UDim2.new(0, 400, 0, 15)
    SectionEntityDetection.ZIndex = 4
    SectionEntityDetection.Font = Enum.Font.GothamBold
    SectionEntityDetection.Text = "Entities:"
    SectionEntityDetection.TextColor3 = C.RedHover
    SectionEntityDetection.TextSize = 14
    SectionEntityDetection.TextXAlignment = Enum.TextXAlignment.Left

    EntityListModule.Name = "EntityListModule"
    EntityListModule.Parent = DetectionPage
    EntityListModule.BackgroundColor3 = C.Surface
    EntityListModule.BorderSizePixel = 0
    EntityListModule.Position = UDim2.new(0, 0, 0, 23)
    EntityListModule.Size = UDim2.new(0, 400, 0, 45)
    EntityListModule.ZIndex = 5
    EntityListModule.AutoButtonColor = false
    EntityListModule.Font = Enum.Font.GothamMedium
    EntityListModule.Text = "  Entities Detected:"
    EntityListModule.TextColor3 = C.White
    EntityListModule.TextSize = 15
    EntityListModule.TextXAlignment = Enum.TextXAlignment.Left
    UI.addCorner(EntityListModule)

    EntityArrow.Name = "Arrow"
    EntityArrow.Parent = EntityListModule
    EntityArrow.AnchorPoint = Vector2.new(1, 0.5)
    EntityArrow.BackgroundTransparency = 1
    EntityArrow.Position = UDim2.new(1, -3, 0.75, 0)
    EntityArrow.ZIndex = 6
    EntityArrow.Size = UDim2.new(0, 25, 0, 30)
    EntityArrow.Font = Enum.Font.GothamBold
    EntityArrow.Text = "ꜜ"
    EntityArrow.TextColor3 = C.White
    EntityArrow.TextSize = 30
    EntityArrow.TextXAlignment = Enum.TextXAlignment.Left

    EntityDropdown.Name = "Dropdown"
    local EntityDropdownClip = Instance.new("Frame")
    EntityDropdownClip.Name = "DropdownClip"
    EntityDropdownClip.Parent = EntityListModule
    EntityDropdownClip.BackgroundColor3 = C.Surface
    EntityDropdownClip.BackgroundTransparency = 0
    EntityDropdownClip.BorderSizePixel = 0
    EntityDropdownClip.ClipsDescendants = true
    EntityDropdownClip.Position = UDim2.new(0, 0, 0, 45)
    EntityDropdownClip.Size = UDim2.new(0, 400, 0, 0)
    EntityDropdownClip.Visible = false
    EntityDropdownClip.ZIndex = 7
    UI.addCorner(EntityDropdownClip, 8, true)
    EntityDropdown.Parent = EntityDropdownClip
    EntityDropdown.Active = true
    EntityDropdown.BackgroundColor3 = C.Surface
    EntityDropdown.BackgroundTransparency = 1
    EntityDropdown.BorderColor3 = C.Black
    EntityDropdown.BorderSizePixel = 0
    EntityDropdown.Position = UDim2.new(0, 0, 0, 0)
    EntityDropdown.Size = UDim2.new(0, 400, 0, 0)
    EntityDropdown.ZIndex = 7
    EntityDropdown.Visible = true

    NameTagModule.Name = "NameTagModule"
    NameTagModule.Parent = DetectionPage
    NameTagModule.BackgroundColor3 = C.Surface
    NameTagModule.BorderSizePixel = 0
    NameTagModule.Position = UDim2.new(0, 0, 0, 76)
    NameTagModule.Size = UDim2.new(0, 400, 0, 45)
    NameTagModule.ZIndex = 5
    NameTagModule.AutoButtonColor = false
    NameTagModule.Font = Enum.Font.GothamMedium
    NameTagModule.Text = "  Name Tags: Recommended"
    NameTagModule.TextColor3 = C.White
    NameTagModule.TextSize = 15
    NameTagModule.TextXAlignment = Enum.TextXAlignment.Left
    UI.addCorner(NameTagModule)

    NameTagArrow.Name = "Arrow"
    NameTagArrow.Parent = NameTagModule
    NameTagArrow.AnchorPoint = Vector2.new(1, 0.5)
    NameTagArrow.BackgroundTransparency = 1
    NameTagArrow.Position = UDim2.new(1, -3, 0.75, 0)
    NameTagArrow.ZIndex = 6
    NameTagArrow.Size = UDim2.new(0, 25, 0, 30)
    NameTagArrow.Font = Enum.Font.GothamBold
    NameTagArrow.Text = "ꜜ"
    NameTagArrow.TextColor3 = C.White
    NameTagArrow.TextSize = 30
    NameTagArrow.TextXAlignment = Enum.TextXAlignment.Left

    NameTagDropdown.Name = "Dropdown"
    local NameTagDropdownClip = Instance.new("Frame")
    NameTagDropdownClip.Name = "DropdownClip"
    NameTagDropdownClip.Parent = NameTagModule
    NameTagDropdownClip.BackgroundColor3 = C.Surface
    NameTagDropdownClip.BackgroundTransparency = 0
    NameTagDropdownClip.BorderSizePixel = 0
    NameTagDropdownClip.ClipsDescendants = true
    NameTagDropdownClip.Position = UDim2.new(0, 0, 0, 45)
    NameTagDropdownClip.Size = UDim2.new(0, 400, 0, 0)
    NameTagDropdownClip.Visible = false
    NameTagDropdownClip.ZIndex = 7
    UI.addCorner(NameTagDropdownClip, 8, true)
    NameTagDropdown.Parent = NameTagDropdownClip
    NameTagDropdown.Active = true
    NameTagDropdown.BackgroundColor3 = C.Surface
    NameTagDropdown.BackgroundTransparency = 1
    NameTagDropdown.BorderColor3 = C.Black
    NameTagDropdown.BorderSizePixel = 0
    NameTagDropdown.Position = UDim2.new(0, 0, 0, 0)
    NameTagDropdown.Size = UDim2.new(0, 400, 0, 0)
    NameTagDropdown.Visible = true

    ExtraControls.SectionItemDetection.Name = "SectionItem"
    ExtraControls.SectionItemDetection.Parent = DetectionPage
    ExtraControls.SectionItemDetection.BackgroundTransparency = 1
    ExtraControls.SectionItemDetection.Position = UDim2.new(0, 0, 0, 190)
    ExtraControls.SectionItemDetection.Size = UDim2.new(0, 400, 0, 15)
    ExtraControls.SectionItemDetection.ZIndex = 4
    ExtraControls.SectionItemDetection.Font = Enum.Font.GothamBold
    ExtraControls.SectionItemDetection.Text = "Items:"
    ExtraControls.SectionItemDetection.TextColor3 = C.RedHover
    ExtraControls.SectionItemDetection.TextSize = 14
    ExtraControls.SectionItemDetection.TextXAlignment = Enum.TextXAlignment.Left

    ExtraControls.ItemListModule.Name = "ItemListModule"
    ExtraControls.ItemListModule.Parent = DetectionPage
    ExtraControls.ItemListModule.BackgroundColor3 = C.Surface
    ExtraControls.ItemListModule.BorderSizePixel = 0
    ExtraControls.ItemListModule.Position = UDim2.new(0, 0, 0, 214)
    ExtraControls.ItemListModule.Size = UDim2.new(0, 400, 0, 45)
    ExtraControls.ItemListModule.ZIndex = 5
    ExtraControls.ItemListModule.AutoButtonColor = false
    ExtraControls.ItemListModule.Font = Enum.Font.GothamMedium
    ExtraControls.ItemListModule.Text = "  Items Detected:"
    ExtraControls.ItemListModule.TextColor3 = C.White
    ExtraControls.ItemListModule.TextSize = 15
    ExtraControls.ItemListModule.TextXAlignment = Enum.TextXAlignment.Left
    UI.addCorner(ExtraControls.ItemListModule)

    ExtraControls.ItemArrow.Name = "Arrow"
    ExtraControls.ItemArrow.Parent = ExtraControls.ItemListModule
    ExtraControls.ItemArrow.AnchorPoint = Vector2.new(1, 0.5)
    ExtraControls.ItemArrow.BackgroundTransparency = 1
    ExtraControls.ItemArrow.Position = UDim2.new(1, -3, 0.75, 0)
    ExtraControls.ItemArrow.ZIndex = 6
    ExtraControls.ItemArrow.Size = UDim2.new(0, 25, 0, 30)
    ExtraControls.ItemArrow.Font = Enum.Font.GothamBold
    ExtraControls.ItemArrow.Text = "ꜜ"
    ExtraControls.ItemArrow.TextColor3 = C.White
    ExtraControls.ItemArrow.TextSize = 30
    ExtraControls.ItemArrow.TextXAlignment = Enum.TextXAlignment.Left

    ExtraControls.ItemDropdown.Name = "Dropdown"
    ExtraControls.ItemDropdownClip = Instance.new("Frame")
    ExtraControls.ItemDropdownClip.Name = "DropdownClip"
    ExtraControls.ItemDropdownClip.Parent = ExtraControls.ItemListModule
    ExtraControls.ItemDropdownClip.BackgroundColor3 = C.Surface
    ExtraControls.ItemDropdownClip.BackgroundTransparency = 0
    ExtraControls.ItemDropdownClip.BorderSizePixel = 0
    ExtraControls.ItemDropdownClip.ClipsDescendants = true
    ExtraControls.ItemDropdownClip.Position = UDim2.new(0, 0, 0, 45)
    ExtraControls.ItemDropdownClip.Size = UDim2.new(0, 400, 0, 0)
    ExtraControls.ItemDropdownClip.Visible = false
    ExtraControls.ItemDropdownClip.ZIndex = 7
    UI.addCorner(ExtraControls.ItemDropdownClip, 8, true)
    ExtraControls.ItemDropdown.Parent = ExtraControls.ItemDropdownClip
    ExtraControls.ItemDropdown.Active = true
    ExtraControls.ItemDropdown.BackgroundColor3 = C.Surface
    ExtraControls.ItemDropdown.BackgroundTransparency = 1
    ExtraControls.ItemDropdown.BorderColor3 = C.Black
    ExtraControls.ItemDropdown.BorderSizePixel = 0
    ExtraControls.ItemDropdown.Position = UDim2.new(0, 0, 0, 0)
    ExtraControls.ItemDropdown.Size = UDim2.new(0, 400, 0, 0)
    ExtraControls.ItemDropdown.ZIndex = 7
    ExtraControls.ItemDropdown.Visible = true

    ExtraControls.ItemHighlightsModule.Name = "ItemHighlightsModule"
    ExtraControls.ItemHighlightsModule.Parent = DetectionPage
    ExtraControls.ItemHighlightsModule.BackgroundColor3 = C.Panel
    ExtraControls.ItemHighlightsModule.BorderSizePixel = 0
    ExtraControls.ItemHighlightsModule.Position = UDim2.new(0, 1, 0, 268)
    ExtraControls.ItemHighlightsModule.ZIndex = 5
    ExtraControls.ItemHighlightsModule.Size = UDim2.new(0, 398, 0, 50)

    ExtraControls.ItemHighlightsText.Name = "ItemHighlightsText"
    ExtraControls.ItemHighlightsText.Parent = ExtraControls.ItemHighlightsModule
    ExtraControls.ItemHighlightsText.BackgroundTransparency = 1
    ExtraControls.ItemHighlightsText.Position = UDim2.new(0, 12, 0, 0)
    ExtraControls.ItemHighlightsText.ZIndex = 6
    ExtraControls.ItemHighlightsText.Size = UDim2.new(1, -70, 1, 0)
    ExtraControls.ItemHighlightsText.Font = Enum.Font.GothamMedium
    ExtraControls.ItemHighlightsText.Text = "Item Highlights"
    ExtraControls.ItemHighlightsText.TextColor3 = C.White
    ExtraControls.ItemHighlightsText.TextSize = 15
    ExtraControls.ItemHighlightsText.TextXAlignment = Enum.TextXAlignment.Left

    ExtraControls.ItemHighlightsCheckbox.Name = "ItemHighlightsCheckbox"
    ExtraControls.ItemHighlightsCheckbox.Parent = ExtraControls.ItemHighlightsModule
    ExtraControls.ItemHighlightsCheckbox.BackgroundColor3 = C.Red
    ExtraControls.ItemHighlightsCheckbox.BorderSizePixel = 0
    ExtraControls.ItemHighlightsCheckbox.Position = UDim2.new(1, -38, 0.5, -13)
    ExtraControls.ItemHighlightsCheckbox.ZIndex = 6
    ExtraControls.ItemHighlightsCheckbox.Size = UDim2.new(0, 26, 0, 26)
    ExtraControls.ItemHighlightsCheckbox.AutoButtonColor = false
    ExtraControls.ItemHighlightsCheckbox.Font = Enum.Font.GothamMedium
    ExtraControls.ItemHighlightsCheckbox.Text = "✓"
    ExtraControls.ItemHighlightsCheckbox.TextColor3 = C.White
    ExtraControls.ItemHighlightsCheckbox.TextSize = 15
    UI.addCorner(ExtraControls.ItemHighlightsCheckbox)
    UI.addCorner(ExtraControls.ItemHighlightsModule)
    UI.addStroke(ExtraControls.ItemHighlightsModule, C.UIStroke1, 1)

    ExtraControls.SectionObjectives.Name = "SectionObjectives"
    ExtraControls.SectionObjectives.Parent = DetectionPage
    ExtraControls.SectionObjectives.BackgroundTransparency = 1
    ExtraControls.SectionObjectives.Position = UDim2.new(0, 0, 0, 328)
    ExtraControls.SectionObjectives.Size = UDim2.new(0, 400, 0, 15)
    ExtraControls.SectionObjectives.ZIndex = 4
    ExtraControls.SectionObjectives.Font = Enum.Font.GothamBold
    ExtraControls.SectionObjectives.Text = "Objectives:"
    ExtraControls.SectionObjectives.TextColor3 = C.RedHover
    ExtraControls.SectionObjectives.TextSize = 14
    ExtraControls.SectionObjectives.TextXAlignment = Enum.TextXAlignment.Left

    ExtraControls.ObjectiveListModule.Name = "ObjectiveListModule"
    ExtraControls.ObjectiveListModule.Parent = DetectionPage
    ExtraControls.ObjectiveListModule.BackgroundColor3 = C.Surface
    ExtraControls.ObjectiveListModule.BorderSizePixel = 0
    ExtraControls.ObjectiveListModule.Position = UDim2.new(0, 0, 0, 352)
    ExtraControls.ObjectiveListModule.Size = UDim2.new(0, 400, 0, 45)
    ExtraControls.ObjectiveListModule.ZIndex = 5
    ExtraControls.ObjectiveListModule.AutoButtonColor = false
    ExtraControls.ObjectiveListModule.Font = Enum.Font.GothamMedium
    ExtraControls.ObjectiveListModule.Text = "  Objectives Detected:"
    ExtraControls.ObjectiveListModule.TextColor3 = C.White
    ExtraControls.ObjectiveListModule.TextSize = 15
    ExtraControls.ObjectiveListModule.TextXAlignment = Enum.TextXAlignment.Left
    UI.addCorner(ExtraControls.ObjectiveListModule)

    ExtraControls.ObjectiveArrow.Name = "Arrow"
    ExtraControls.ObjectiveArrow.Parent = ExtraControls.ObjectiveListModule
    ExtraControls.ObjectiveArrow.AnchorPoint = Vector2.new(1, 0.5)
    ExtraControls.ObjectiveArrow.BackgroundTransparency = 1
    ExtraControls.ObjectiveArrow.Position = UDim2.new(1, -3, 0.75, 0)
    ExtraControls.ObjectiveArrow.Size = UDim2.new(0, 25, 0, 30)
    ExtraControls.ObjectiveArrow.ZIndex = 6
    ExtraControls.ObjectiveArrow.Font = Enum.Font.GothamBold
    ExtraControls.ObjectiveArrow.Text = "ꜜ"
    ExtraControls.ObjectiveArrow.TextColor3 = C.White
    ExtraControls.ObjectiveArrow.TextSize = 30
    ExtraControls.ObjectiveArrow.TextXAlignment = Enum.TextXAlignment.Left

    ExtraControls.ObjectiveDropdown.Name = "Dropdown"
    ExtraControls.ObjectiveDropdownClip.Name = "DropdownClip"
    ExtraControls.ObjectiveDropdownClip.Parent = ExtraControls.ObjectiveListModule
    ExtraControls.ObjectiveDropdownClip.BackgroundColor3 = C.Surface
    ExtraControls.ObjectiveDropdownClip.BackgroundTransparency = 0
    ExtraControls.ObjectiveDropdownClip.BorderSizePixel = 0
    ExtraControls.ObjectiveDropdownClip.ClipsDescendants = true
    ExtraControls.ObjectiveDropdownClip.Position = UDim2.new(0, 0, 0, 45)
    ExtraControls.ObjectiveDropdownClip.Size = UDim2.new(0, 400, 0, 0)
    ExtraControls.ObjectiveDropdownClip.Visible = false
    ExtraControls.ObjectiveDropdownClip.ZIndex = 7
    UI.addCorner(ExtraControls.ObjectiveDropdownClip, 8, true)
    ExtraControls.ObjectiveDropdown.Parent = ExtraControls.ObjectiveDropdownClip
    ExtraControls.ObjectiveDropdown.Active = true
    ExtraControls.ObjectiveDropdown.BackgroundColor3 = C.Surface
    ExtraControls.ObjectiveDropdown.BackgroundTransparency = 1
    ExtraControls.ObjectiveDropdown.BorderColor3 = C.Black
    ExtraControls.ObjectiveDropdown.BorderSizePixel = 0
    ExtraControls.ObjectiveDropdown.Position = UDim2.new(0, 0, 0, 0)
    ExtraControls.ObjectiveDropdown.Size = UDim2.new(0, 400, 0, 0)
    ExtraControls.ObjectiveDropdown.ZIndex = 7
    ExtraControls.ObjectiveDropdown.Visible = true

    ExtraControls.ObjectiveHighlightsModule.Name = "ObjectiveHighlightsModule"
    ExtraControls.ObjectiveHighlightsModule.Parent = DetectionPage
    ExtraControls.ObjectiveHighlightsModule.BackgroundColor3 = C.Panel
    ExtraControls.ObjectiveHighlightsModule.BorderSizePixel = 0
    ExtraControls.ObjectiveHighlightsModule.Position = UDim2.new(0, 1, 0, 406)
    ExtraControls.ObjectiveHighlightsModule.ZIndex = 5
    ExtraControls.ObjectiveHighlightsModule.Size = UDim2.new(0, 398, 0, 50)

    ExtraControls.ObjectiveHighlightsText.Name = "ObjectiveHighlightsText"
    ExtraControls.ObjectiveHighlightsText.Parent = ExtraControls.ObjectiveHighlightsModule
    ExtraControls.ObjectiveHighlightsText.BackgroundTransparency = 1
    ExtraControls.ObjectiveHighlightsText.Position = UDim2.new(0, 12, 0, 0)
    ExtraControls.ObjectiveHighlightsText.ZIndex = 6
    ExtraControls.ObjectiveHighlightsText.Size = UDim2.new(1, -70, 1, 0)
    ExtraControls.ObjectiveHighlightsText.Font = Enum.Font.GothamMedium
    ExtraControls.ObjectiveHighlightsText.Text = "Objective Highlights"
    ExtraControls.ObjectiveHighlightsText.TextColor3 = C.White
    ExtraControls.ObjectiveHighlightsText.TextSize = 15
    ExtraControls.ObjectiveHighlightsText.TextXAlignment = Enum.TextXAlignment.Left

    ExtraControls.ObjectiveHighlightsCheckbox.Name = "ObjectiveHighlightsCheckbox"
    ExtraControls.ObjectiveHighlightsCheckbox.Parent = ExtraControls.ObjectiveHighlightsModule
    ExtraControls.ObjectiveHighlightsCheckbox.BackgroundColor3 = C.Red
    ExtraControls.ObjectiveHighlightsCheckbox.BorderSizePixel = 0
    ExtraControls.ObjectiveHighlightsCheckbox.Position = UDim2.new(1, -38, 0.5, -13)
    ExtraControls.ObjectiveHighlightsCheckbox.ZIndex = 6
    ExtraControls.ObjectiveHighlightsCheckbox.Size = UDim2.new(0, 26, 0, 26)
    ExtraControls.ObjectiveHighlightsCheckbox.AutoButtonColor = false
    ExtraControls.ObjectiveHighlightsCheckbox.Font = Enum.Font.GothamMedium
    ExtraControls.ObjectiveHighlightsCheckbox.Text = "✓"
    ExtraControls.ObjectiveHighlightsCheckbox.TextColor3 = C.White
    ExtraControls.ObjectiveHighlightsCheckbox.TextSize = 15
    UI.addCorner(ExtraControls.ObjectiveHighlightsCheckbox)
    UI.addCorner(ExtraControls.ObjectiveHighlightsModule)
    UI.addStroke(ExtraControls.ObjectiveHighlightsModule, C.UIStroke1, 1)

    AutomationPage.Name = "AutomationPage"
    AutomationPage.Parent = SelectedTab
    AutomationPage.BackgroundTransparency = 1
    AutomationPage.BorderSizePixel = 0
    AutomationPage.Size = UDim2.new(1, 0, 1, 0)
    AutomationPage.ZIndex = 4
    AutomationPage.CanvasSize = UDim2.new(0, 0, 0, 0)
    AutomationPage.ScrollBarThickness = 4

    SectionAutomation.Name = "SectionAutomation"
    SectionAutomation.Parent = AutomationPage
    SectionAutomation.BackgroundTransparency = 1
    SectionAutomation.Size = UDim2.new(0, 400, 0, 15)
    SectionAutomation.ZIndex = 4
    SectionAutomation.Font = Enum.Font.GothamBold
    SectionAutomation.Text = "Automation:"
    SectionAutomation.TextColor3 = C.RedHover
    SectionAutomation.TextSize = 14
    SectionAutomation.TextXAlignment = Enum.TextXAlignment.Left

    ExtraControls.MiscellaneousPage.Name = "MiscellaneousPage"
    ExtraControls.MiscellaneousPage.Parent = SelectedTab
    ExtraControls.MiscellaneousPage.BackgroundTransparency = 1
    ExtraControls.MiscellaneousPage.BorderSizePixel = 0
    ExtraControls.MiscellaneousPage.Size = UDim2.new(1, 0, 1, 0)
    ExtraControls.MiscellaneousPage.CanvasSize = UDim2.new(0, 0, 0, 142)
    ExtraControls.MiscellaneousPage.Visible = false
    ExtraControls.MiscellaneousPage.ZIndex = 4
    ExtraControls.MiscellaneousPage.ScrollBarThickness = 4
    ExtraControls.MiscellaneousPage.Active = true
    ExtraControls.MiscellaneousPage.ScrollingEnabled = true

    ExtraControls.FullbrightModule.Name = "FullbrightModule"
    ExtraControls.FullbrightModule.Parent = ExtraControls.MiscellaneousPage
    ExtraControls.FullbrightModule.BackgroundColor3 = C.Panel
    ExtraControls.FullbrightModule.BorderSizePixel = 0
    ExtraControls.FullbrightModule.Position = UDim2.new(0, 1, 0, 88)
    ExtraControls.FullbrightModule.ZIndex = 5
    ExtraControls.FullbrightModule.Size = UDim2.new(0, 398, 0, 50)
    ExtraControls.FullbrightText.Name = "FullbrightText"
    ExtraControls.FullbrightText.Parent = ExtraControls.FullbrightModule
    ExtraControls.FullbrightText.BackgroundTransparency = 1
    ExtraControls.FullbrightText.Position = UDim2.new(0, 12, 0, 0)
    ExtraControls.FullbrightText.ZIndex = 6
    ExtraControls.FullbrightText.Size = UDim2.new(1, -70, 1, 0)
    ExtraControls.FullbrightText.Font = Enum.Font.GothamMedium
    ExtraControls.FullbrightText.Text = "Fullbright"
    ExtraControls.FullbrightText.TextColor3 = C.White
    ExtraControls.FullbrightText.TextSize = 15
    ExtraControls.FullbrightText.TextXAlignment = Enum.TextXAlignment.Left
    ExtraControls.FullbrightCheckbox.Name = "FullbrightCheckbox"
    ExtraControls.FullbrightCheckbox.Parent = ExtraControls.FullbrightModule
    ExtraControls.FullbrightCheckbox.BackgroundColor3 = C.Red
    ExtraControls.FullbrightCheckbox.BorderSizePixel = 0
    ExtraControls.FullbrightCheckbox.Position = UDim2.new(1, -38, 0.5, -13)
    ExtraControls.FullbrightCheckbox.ZIndex = 6
    ExtraControls.FullbrightCheckbox.Size = UDim2.new(0, 26, 0, 26)
    ExtraControls.FullbrightCheckbox.AutoButtonColor = false
    ExtraControls.FullbrightCheckbox.Font = Enum.Font.GothamMedium
    ExtraControls.FullbrightCheckbox.Text = "✓"
    ExtraControls.FullbrightCheckbox.TextColor3 = C.White
    ExtraControls.FullbrightCheckbox.TextSize = 15
    UI.addCorner(ExtraControls.FullbrightCheckbox)
    UI.addCorner(ExtraControls.FullbrightModule)
    UI.addStroke(ExtraControls.FullbrightModule, C.UIStroke1, 1)

    ExtraControls.AntiAFKModule.Name = "AntiAFKModule"
    ExtraControls.AntiAFKModule.Parent = ExtraControls.MiscellaneousPage
    ExtraControls.AntiAFKModule.BackgroundColor3 = C.Panel
    ExtraControls.AntiAFKModule.BorderSizePixel = 0
    ExtraControls.AntiAFKModule.Position = UDim2.new(0, 1, 0, 26)
    ExtraControls.AntiAFKModule.ZIndex = 5
    ExtraControls.AntiAFKModule.Size = UDim2.new(0, 398, 0, 50)
    ExtraControls.AntiAFKText.Name = "AntiAFKText"
    ExtraControls.AntiAFKText.Parent = ExtraControls.AntiAFKModule
    ExtraControls.AntiAFKText.BackgroundTransparency = 1
    ExtraControls.AntiAFKText.Position = UDim2.new(0, 12, 0, 0)
    ExtraControls.AntiAFKText.ZIndex = 6
    ExtraControls.AntiAFKText.Size = UDim2.new(1, -70, 1, 0)
    ExtraControls.AntiAFKText.Font = Enum.Font.GothamMedium
    ExtraControls.AntiAFKText.Text = "Anti-AFK"
    ExtraControls.AntiAFKText.TextColor3 = C.White
    ExtraControls.AntiAFKText.TextSize = 15
    ExtraControls.AntiAFKText.TextXAlignment = Enum.TextXAlignment.Left
    ExtraControls.AntiAFKCheckbox.Name = "AntiAFKCheckbox"
    ExtraControls.AntiAFKCheckbox.Parent = ExtraControls.AntiAFKModule
    ExtraControls.AntiAFKCheckbox.BackgroundColor3 = C.Red
    ExtraControls.AntiAFKCheckbox.BorderSizePixel = 0
    ExtraControls.AntiAFKCheckbox.Position = UDim2.new(1, -38, 0.5, -13)
    ExtraControls.AntiAFKCheckbox.ZIndex = 6
    ExtraControls.AntiAFKCheckbox.Size = UDim2.new(0, 26, 0, 26)
    ExtraControls.AntiAFKCheckbox.AutoButtonColor = false
    ExtraControls.AntiAFKCheckbox.Font = Enum.Font.GothamMedium
    ExtraControls.AntiAFKCheckbox.Text = "✓"
    ExtraControls.AntiAFKCheckbox.TextColor3 = C.White
    ExtraControls.AntiAFKCheckbox.TextSize = 15
    UI.addCorner(ExtraControls.AntiAFKCheckbox)
    UI.addCorner(ExtraControls.AntiAFKModule)
    UI.addStroke(ExtraControls.AntiAFKModule, C.UIStroke1, 1)

    ExtraControls.SectionMiscellaneous.Name = "SectionMiscellaneous"
    ExtraControls.SectionMiscellaneous.Parent = ExtraControls.MiscellaneousPage
    ExtraControls.SectionMiscellaneous.BackgroundTransparency = 1
    ExtraControls.SectionMiscellaneous.Size = UDim2.new(0, 400, 0, 15)
    ExtraControls.SectionMiscellaneous.ZIndex = 4
    ExtraControls.SectionMiscellaneous.Font = Enum.Font.GothamBold
    ExtraControls.SectionMiscellaneous.Text = "Miscellaneous:"
    ExtraControls.SectionMiscellaneous.TextColor3 = C.RedHover
    ExtraControls.SectionMiscellaneous.TextSize = 14
    ExtraControls.SectionMiscellaneous.TextXAlignment = Enum.TextXAlignment.Left

    Tabs.Name = "Tabs"
    Tabs.Parent = MainWindow
    Tabs.BackgroundTransparency = 1
    Tabs.Position = UDim2.new(0, 15, 0, 70)
    Tabs.Size = UDim2.new(0, 400, 0, 40)
    Tabs.ZIndex = 3

    Detection.Name = "Detection"
    Detection.Parent = Tabs
    Detection.BackgroundColor3 = C.Surface
    Detection.BorderColor3 = C.Surface
    Detection.BorderSizePixel = 0
    Detection.Position = UDim2.new(0, 135, 0, 0)
    Detection.Size = UDim2.new(0, 130, 1, 0)
    Detection.ZIndex = 4
    Detection.AutoButtonColor = false
    Detection.Font = Enum.Font.GothamMedium
    Detection.Text = "Detection"
    Detection.TextColor3 = C.White
    Detection.TextSize = 15
    UI.addCorner(Detection)

    Automation.Name = "Automation"
    Automation.Parent = Tabs
    Automation.BackgroundColor3 = C.Surface
    Automation.BorderColor3 = C.Surface
    Automation.BorderSizePixel = 0
    Automation.Position = UDim2.new(0, 0, 0, 0)
    Automation.Size = UDim2.new(0, 130, 1, 0)
    Automation.ZIndex = 4
    Automation.AutoButtonColor = false
    Automation.Font = Enum.Font.GothamMedium
    Automation.Text = "Automation"
    Automation.TextColor3 = C.White
    Automation.TextSize = 15
    UI.addCorner(Automation)

    ExtraControls.MiscellaneousTab = Instance.new("TextButton")
    ExtraControls.MiscellaneousTab.Name = "Miscellaneous"
    ExtraControls.MiscellaneousTab.Parent = Tabs
    ExtraControls.MiscellaneousTab.BackgroundColor3 = C.Surface
    ExtraControls.MiscellaneousTab.BorderColor3 = C.Surface
    ExtraControls.MiscellaneousTab.BorderSizePixel = 0
    ExtraControls.MiscellaneousTab.Position = UDim2.new(0, 270, 0, 0)
    ExtraControls.MiscellaneousTab.Size = UDim2.new(0, 130, 1, 0)
    ExtraControls.MiscellaneousTab.ZIndex = 4
    ExtraControls.MiscellaneousTab.AutoButtonColor = false
    ExtraControls.MiscellaneousTab.Font = Enum.Font.GothamMedium
    ExtraControls.MiscellaneousTab.Text = "Miscellaneous"
    ExtraControls.MiscellaneousTab.TextColor3 = C.White
    ExtraControls.MiscellaneousTab.TextSize = 15
    UI.addCorner(ExtraControls.MiscellaneousTab)

    Notifications.Name = "Notifications"
    Notifications.Parent = AutoDoors
    Notifications.AnchorPoint = Vector2.new(1, 0)
    Notifications.BackgroundTransparency = 1
    Notifications.Position = UDim2.new(1, -22, 0, 22)
    Notifications.Size = UDim2.new(0, 320, 0, 390)
    Notifications.ZIndex = 20
    UIListLayout.Parent = Notifications
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    UIListLayout.Padding = UDim.new(0, 9)

    CloseConfirmation.Name = "CloseConfirmation"
    CloseConfirmation.Parent = AutoDoors
    CloseConfirmation.AnchorPoint = Vector2.new(0.5, 0.5)
    CloseConfirmation.BackgroundColor3 = C.Panel
    CloseConfirmation.BorderSizePixel = 0
    CloseConfirmation.Position = UDim2.new(0.5, 0, 0.5, 0)
    CloseConfirmation.Size = UDim2.new(0, 310, 0, 145)
    CloseConfirmation.Visible = false
    CloseConfirmation.ZIndex = 20
    UI.addStroke(CloseConfirmation, C.RedHover, 1)
    UI.addCorner(CloseConfirmation, 10)

    ConfirmationText.Name = "ConfirmationText"
    ConfirmationText.Parent = CloseConfirmation
    ConfirmationText.BackgroundTransparency = 1
    ConfirmationText.Position = UDim2.new(0, 14, 0, 12)
    ConfirmationText.Size = UDim2.new(1, -28, 0, 25)
    ConfirmationText.ZIndex = 21
    ConfirmationText.Font = Enum.Font.GothamBold
    ConfirmationText.Text = "Close Auto Doors?"
    ConfirmationText.TextColor3 = C.White
    ConfirmationText.TextSize = 15
    ConfirmationText.TextXAlignment = Enum.TextXAlignment.Left

    ConfirmationExplanation.Name = "ConfirmationExplanation"
    ConfirmationExplanation.Parent = CloseConfirmation
    ConfirmationExplanation.BackgroundTransparency = 1
    ConfirmationExplanation.Position = UDim2.new(0, 14, 0, 40)
    ConfirmationExplanation.Size = UDim2.new(1, -28, 0, 32)
    ConfirmationExplanation.ZIndex = 21
    ConfirmationExplanation.Font = Enum.Font.Gotham
    ConfirmationExplanation.Text = "This will stop detection and remove all script visuals."
    ConfirmationExplanation.TextColor3 = C.SecondaryText
    ConfirmationExplanation.TextSize = 11
    ConfirmationExplanation.TextWrapped = true
    ConfirmationExplanation.TextXAlignment = Enum.TextXAlignment.Left

    Cancel.Name = "Cancel"
    Cancel.Parent = CloseConfirmation
    Cancel.BackgroundColor3 = C.Surface
    Cancel.BorderSizePixel = 0
    Cancel.Position = UDim2.new(0, 14, 1, -45)
    Cancel.Size = UDim2.new(0.5, -21, 0, 32)
    Cancel.ZIndex = 21
    Cancel.AutoButtonColor = false
    Cancel.Font = Enum.Font.GothamMedium
    Cancel.Text = "Cancel"
    Cancel.TextColor3 = C.White
    Cancel.TextSize = 15
    UI.addCorner(Cancel)

    CloseScript.Name = "CloseScript"
    CloseScript.Parent = CloseConfirmation
    CloseScript.BackgroundColor3 = C.Red
    CloseScript.BorderSizePixel = 0
    CloseScript.Position = UDim2.new(0.5, 7, 1, -45)
    CloseScript.Size = UDim2.new(0.5, -21, 0, 32)
    CloseScript.ZIndex = 21
    CloseScript.AutoButtonColor = false
    CloseScript.Font = Enum.Font.GothamMedium
    CloseScript.Text = "Close Script"
    CloseScript.TextColor3 = C.White
    CloseScript.TextSize = 15
    UI.addCorner(CloseScript)

    local initializeGUIBehavior

    if RunService:IsStudio() then
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local Workspace = game:GetService("Workspace")
        local logicModule = ReplicatedStorage:FindFirstChild("Auto Doors GUI Logic")

        if not (logicModule and logicModule:IsA("ModuleScript")) then
            logicModule = Workspace:FindFirstChild("Auto Doors GUI Logic")
        end

        assert(logicModule and logicModule:IsA("ModuleScript"), "Auto Doors GUI Logic ModuleScript was not found. Add a ModuleScript named 'Auto Doors GUI Logic' to ReplicatedStorage or Workspace.")

        local moduleLoaded, moduleResult = pcall(require, logicModule)
        assert(moduleLoaded, "Failed to load Auto Doors GUI Logic ModuleScript: " .. tostring(moduleResult))
        initializeGUIBehavior = moduleResult
    else
        local GUI_LOGIC_URL = "https://raw.githubusercontent.com/BlatnatHacer49/Auto-Doors/refs/heads/main/Auto%20Doors%20GUI%20Logic.lua"
        local logicSource = assert(game:HttpGet(GUI_LOGIC_URL), "Failed to download Auto Doors GUI Logic source")
        local logicChunk = assert(loadstring(logicSource), "Failed to compile Auto Doors GUI Logic source")
        initializeGUIBehavior = logicChunk()
    end

    if type(config.IsRuntimeActive) == "function" and not config.IsRuntimeActive() then
        AutoDoors:Destroy()
        error("Runtime stopped during GUI Logic download")
    end

    assert(type(initializeGUIBehavior) == "function", "Auto Doors GUI Logic source must return an initializer function")

    return initializeGUIBehavior({
        C = C,
        AutoDoors = AutoDoors,
        MainWindow = MainWindow,
        Header = Header,
        Resize = Resize,
        Minimize = Minimize,
        Close = Close,
        SelectedTab = SelectedTab,
        DetectionPage = DetectionPage,
        EntityHighlightsText = EntityHighlightsText,
        EntityHighlightsCheckbox = EntityHighlightsCheckbox,
        SectionEntityDetection = SectionEntityDetection,
        EntityListModule = EntityListModule,
        EntityArrow = EntityArrow,
        EntityDropdown = EntityDropdown,
        EntityDropdownClip = EntityDropdownClip,
        NameTagModule = NameTagModule,
        NameTagArrow = NameTagArrow,
        NameTagDropdown = NameTagDropdown,
        NameTagDropdownClip = NameTagDropdownClip,
        AutomationPage = AutomationPage,
        SectionAutomation = SectionAutomation,
        Tabs = Tabs,
        Detection = Detection,
        Automation = Automation,
        Notifications = Notifications,
        CloseConfirmation = CloseConfirmation,
        ConfirmationText = ConfirmationText,
        ConfirmationExplanation = ConfirmationExplanation,
        Cancel = Cancel,
        CloseScript = CloseScript,
        ExtraControls = ExtraControls,
        UI = UI,
        entityDefinitions = entityDefinitions,
        enabledEntities = enabledEntities,
        initialNameTagMode = initialNameTagMode,
        initialEntityHighlightsEnabled = initialEntityHighlightsEnabled,
        itemDefinitions = itemDefinitions,
        enabledItems = enabledItems,
        objectiveDefinitions = objectiveDefinitions,
        enabledObjectives = enabledObjectives,
        ContentProvider = ContentProvider,
        TextService = TextService,
        RunService = RunService,
        fontsReady = fontsReady,
        fontLoadSucceeded = fontLoadSucceeded,
        fontsReadyEvent = fontsReadyEvent,
        ClaimCleanup = config.ClaimCleanup,
    })
end

local config = ...
return buildGUI(config)
