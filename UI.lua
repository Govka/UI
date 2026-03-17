-- EternalUI.lua
-- Eternal V36 UI Library (standalone)

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")

local ConfigFolder = "Eternal_Configs"
if not isfolder(ConfigFolder) then makefolder(ConfigFolder) end

local Theme = {
    Background = Color3.fromRGB(20, 20, 28),
    Sidebar = Color3.fromRGB(25, 25, 35),
    Element = Color3.fromRGB(32, 32, 42),
    Text = Color3.fromRGB(245, 245, 255),
    TextDim = Color3.fromRGB(160, 160, 180),
    Accent1 = Color3.fromRGB(140, 20, 255),
    Accent2 = Color3.fromRGB(255, 50, 180)
}

local ThemePresets
do
    ThemePresets = {
        ["Eternal (Default)"] = {
            Background = Color3.fromRGB(20, 20, 28), Sidebar = Color3.fromRGB(25, 25, 35), Element = Color3.fromRGB(32, 32, 42),
            Text = Color3.fromRGB(245, 245, 255), TextDim = Color3.fromRGB(160, 160, 180),
            Accent1 = Color3.fromRGB(140, 20, 255), Accent2 = Color3.fromRGB(255, 50, 180)
        },
        ["Ocean Breeze"] = {
            Background = Color3.fromRGB(10, 20, 30), Sidebar = Color3.fromRGB(15, 25, 40), Element = Color3.fromRGB(20, 35, 55),
            Text = Color3.fromRGB(240, 250, 255), TextDim = Color3.fromRGB(140, 160, 180),
            Accent1 = Color3.fromRGB(0, 190, 255), Accent2 = Color3.fromRGB(0, 100, 255)
        },
        ["Toxic Nature"] = {
            Background = Color3.fromRGB(20, 25, 20), Sidebar = Color3.fromRGB(25, 35, 25), Element = Color3.fromRGB(35, 45, 35),
            Text = Color3.fromRGB(240, 255, 240), TextDim = Color3.fromRGB(150, 180, 150),
            Accent1 = Color3.fromRGB(100, 255, 50), Accent2 = Color3.fromRGB(50, 180, 0)
        },
        ["Blood Moon"] = {
            Background = Color3.fromRGB(25, 10, 10), Sidebar = Color3.fromRGB(35, 15, 15), Element = Color3.fromRGB(45, 20, 20),
            Text = Color3.fromRGB(255, 240, 240), TextDim = Color3.fromRGB(180, 140, 140),
            Accent1 = Color3.fromRGB(255, 50, 50), Accent2 = Color3.fromRGB(180, 0, 0)
        },
        ["Midnight Sky"] = {
            Background = Color3.fromRGB(15, 15, 20), Sidebar = Color3.fromRGB(25, 25, 30), Element = Color3.fromRGB(35, 35, 45),
            Text = Color3.fromRGB(255, 255, 255), TextDim = Color3.fromRGB(160, 160, 170),
            Accent1 = Color3.fromRGB(100, 100, 255), Accent2 = Color3.fromRGB(180, 180, 255)
        },
        ["Cotton Candy"] = {
            Background = Color3.fromRGB(30, 20, 30), Sidebar = Color3.fromRGB(40, 25, 40), Element = Color3.fromRGB(50, 35, 50),
            Text = Color3.fromRGB(255, 245, 255), TextDim = Color3.fromRGB(200, 160, 200),
            Accent1 = Color3.fromRGB(255, 100, 200), Accent2 = Color3.fromRGB(100, 200, 255)
        },
        ["Sunset Dunes"] = {
            Background = Color3.fromRGB(30, 20, 15), Sidebar = Color3.fromRGB(40, 25, 20), Element = Color3.fromRGB(55, 35, 25),
            Text = Color3.fromRGB(255, 245, 235), TextDim = Color3.fromRGB(200, 170, 150),
            Accent1 = Color3.fromRGB(255, 150, 50), Accent2 = Color3.fromRGB(255, 100, 0)
        },
        ["Arctic Frost"] = {
            Background = Color3.fromRGB(20, 25, 30), Sidebar = Color3.fromRGB(25, 35, 40), Element = Color3.fromRGB(35, 45, 55),
            Text = Color3.fromRGB(240, 250, 255), TextDim = Color3.fromRGB(180, 200, 220),
            Accent1 = Color3.fromRGB(100, 220, 255), Accent2 = Color3.fromRGB(50, 150, 255)
        },
        ["Cyberpunk Neon"] = {
            Background = Color3.fromRGB(10, 5, 20), Sidebar = Color3.fromRGB(15, 10, 30), Element = Color3.fromRGB(25, 15, 40),
            Text = Color3.fromRGB(255, 255, 255), TextDim = Color3.fromRGB(180, 180, 220),
            Accent1 = Color3.fromRGB(255, 0, 255), Accent2 = Color3.fromRGB(0, 255, 255)
        },
        ["Forest Guardian"] = {
            Background = Color3.fromRGB(15, 25, 20), Sidebar = Color3.fromRGB(20, 35, 25), Element = Color3.fromRGB(30, 45, 35),
            Text = Color3.fromRGB(230, 255, 240), TextDim = Color3.fromRGB(160, 200, 170),
            Accent1 = Color3.fromRGB(80, 220, 120), Accent2 = Color3.fromRGB(40, 180, 100)
        },
        ["Royal Purple"] = {
            Background = Color3.fromRGB(25, 15, 35), Sidebar = Color3.fromRGB(35, 20, 50), Element = Color3.fromRGB(45, 30, 65),
            Text = Color3.fromRGB(255, 245, 255), TextDim = Color3.fromRGB(200, 180, 220),
            Accent1 = Color3.fromRGB(180, 80, 255), Accent2 = Color3.fromRGB(140, 40, 220)
        },
        ["Golden Hour"] = {
            Background = Color3.fromRGB(30, 25, 15), Sidebar = Color3.fromRGB(40, 30, 20), Element = Color3.fromRGB(55, 40, 25),
            Text = Color3.fromRGB(255, 250, 235), TextDim = Color3.fromRGB(220, 200, 160),
            Accent1 = Color3.fromRGB(255, 200, 50), Accent2 = Color3.fromRGB(220, 160, 30)
        },
        ["Abyssal Deep"] = {
            Background = Color3.fromRGB(5, 10, 20), Sidebar = Color3.fromRGB(10, 15, 30), Element = Color3.fromRGB(15, 25, 45),
            Text = Color3.fromRGB(230, 240, 255), TextDim = Color3.fromRGB(150, 170, 200),
            Accent1 = Color3.fromRGB(0, 150, 200), Accent2 = Color3.fromRGB(0, 100, 150)
        },
        ["Crimson Dawn"] = {
            Background = Color3.fromRGB(30, 10, 15), Sidebar = Color3.fromRGB(40, 15, 20), Element = Color3.fromRGB(55, 20, 25),
            Text = Color3.fromRGB(255, 235, 240), TextDim = Color3.fromRGB(220, 160, 170),
            Accent1 = Color3.fromRGB(255, 60, 80), Accent2 = Color3.fromRGB(200, 30, 50)
        },
        ["Matrix Green"] = {
            Background = Color3.fromRGB(5, 15, 10), Sidebar = Color3.fromRGB(10, 25, 15), Element = Color3.fromRGB(15, 35, 20),
            Text = Color3.fromRGB(220, 255, 220), TextDim = Color3.fromRGB(150, 220, 150),
            Accent1 = Color3.fromRGB(0, 255, 100), Accent2 = Color3.fromRGB(0, 180, 70)
        },
        ["Pastel Dream"] = {
            Background = Color3.fromRGB(240, 235, 245), Sidebar = Color3.fromRGB(245, 240, 250), Element = Color3.fromRGB(250, 245, 255),
            Text = Color3.fromRGB(40, 35, 50), TextDim = Color3.fromRGB(120, 110, 140),
            Accent1 = Color3.fromRGB(255, 150, 200), Accent2 = Color3.fromRGB(150, 200, 255)
        },
        ["Industrial Gray"] = {
            Background = Color3.fromRGB(35, 35, 40), Sidebar = Color3.fromRGB(45, 45, 50), Element = Color3.fromRGB(55, 55, 60),
            Text = Color3.fromRGB(240, 240, 245), TextDim = Color3.fromRGB(180, 180, 190),
            Accent1 = Color3.fromRGB(255, 100, 50), Accent2 = Color3.fromRGB(200, 150, 50)
        },
        ["Solar Flare"] = {
            Background = Color3.fromRGB(40, 25, 10), Sidebar = Color3.fromRGB(50, 30, 15), Element = Color3.fromRGB(65, 40, 20),
            Text = Color3.fromRGB(255, 250, 240), TextDim = Color3.fromRGB(220, 200, 170),
            Accent1 = Color3.fromRGB(255, 180, 50), Accent2 = Color3.fromRGB(255, 120, 30)
        },
        ["Twilight Zone"] = {
            Background = Color3.fromRGB(20, 15, 30), Sidebar = Color3.fromRGB(30, 20, 40), Element = Color3.fromRGB(40, 30, 55),
            Text = Color3.fromRGB(245, 240, 255), TextDim = Color3.fromRGB(180, 170, 200),
            Accent1 = Color3.fromRGB(180, 100, 255), Accent2 = Color3.fromRGB(100, 200, 255)
        },
        ["Mono Chrome"] = {
            Background = Color3.fromRGB(20, 20, 20), Sidebar = Color3.fromRGB(30, 30, 30), Element = Color3.fromRGB(40, 40, 40),
            Text = Color3.fromRGB(255, 255, 255), TextDim = Color3.fromRGB(180, 180, 180),
            Accent1 = Color3.fromRGB(255, 255, 255), Accent2 = Color3.fromRGB(200, 200, 200)
        },
    }
end

local ThemeRegistry = {Objects = {}, Gradients = {}, Customs = {}}

local function RegisterTheme(obj, prop, key)
    table.insert(ThemeRegistry.Objects, {Object=obj, Property=prop, Key=key})
    obj[prop] = Theme[key]
    return obj
end

local function RegisterGradient(gradient, key1, key2)
    table.insert(ThemeRegistry.Gradients, {Object=gradient, K1=key1, K2=key2})
    gradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Theme[key1]), ColorSequenceKeypoint.new(1, Theme[key2])}
    return gradient
end

local function UpdateTheme(themeName)
    local newTheme = ThemePresets[themeName] or ThemePresets["Eternal (Default)"]
    for k, v in pairs(newTheme) do Theme[k] = v end
    for i = #ThemeRegistry.Objects, 1, -1 do
        local data = ThemeRegistry.Objects[i]
        if data.Object and data.Object.Parent then
            pcall(function() TweenService:Create(data.Object, TweenInfo.new(0.5), {[data.Property]=Theme[data.Key]}):Play() end)
        else table.remove(ThemeRegistry.Objects, i) end
    end
    for i = #ThemeRegistry.Gradients, 1, -1 do
        local data = ThemeRegistry.Gradients[i]
        if data.Object and data.Object.Parent then
            pcall(function() data.Object.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Theme[data.K1]), ColorSequenceKeypoint.new(1, Theme[data.K2])} end)
        else table.remove(ThemeRegistry.Gradients, i) end
    end
end

local FontID = "rbxassetid://12187365364"
local FontMain = Font.new(FontID, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local FontBold = Font.new(FontID, Enum.FontWeight.Bold, Enum.FontStyle.Normal)

-- Icons in separate scope
local Icons
do
    Icons = {
        ["search"] = "rbxassetid://121018724060431",
        ["home"] = "rbxassetid://98755624629571",
        ["settings"] = "rbxassetid://80758916183665",
        ["combat"] = "rbxassetid://124448418211665",
        ["visuals"] = "rbxassetid://100033680381365",
        ["list"] = "rbxassetid://113179976918783",
        ["info"] = "rbxassetid://124560466474914",
        ["check"] = "rbxassetid://93898873302694",
        ["chevron"] = "rbxassetid://134243273101015",
        ["resize_custom"] = "rbxassetid://122360365318466",
        ["folder"] = "rbxassetid://109080612832751",
        ["paint-bucket"] = "rbxassetid://124275586663284",
        ["save"] = "rbxassetid://126116963775616",
        ["trash"] = "rbxassetid://106723740584310",
        ["activity"] = "rbxassetid://94212016861936",
        ["zap"] = "rbxassetid://130551565616516",
        ["shield"] = "rbxassetid://110987169760162",
        ["star"] = "rbxassetid://136141469398409",
        ["users"] = "rbxassetid://115398113982385",
        ["eye"] = "rbxassetid://100033680381365",
        ["cog"] = "rbxassetid://116544501716299",
    }
end

local function RGBtoHex(color)
    return string.format("#%02X%02X%02X", math.floor(color.R*255), math.floor(color.G*255), math.floor(color.B*255))
end

local function HexToRGB(hex)
    hex = hex:gsub("#","")
    local r = tonumber("0x"..hex:sub(1,2))
    local g = tonumber("0x"..hex:sub(3,4))
    local b = tonumber("0x"..hex:sub(5,6))
    if r and g and b then return Color3.fromRGB(r,g,b) end
    return nil
end

local function Tween(obj, props, time)
    TweenService:Create(obj, TweenInfo.new(time or 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props):Play()
end

local FloatLocked = false

local function MakeDraggable(object, dragObject)
    local dragging, dragInput, dragStart, startPos
    local function Update(input)
        local delta = input.Position - dragStart
        Tween(object, {Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)}, 0.05)
    end
    dragObject.InputBegan:Connect(function(input)
        if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and not FloatLocked then
            dragging = true; dragStart = input.Position; startPos = object.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    dragObject.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    RunService.RenderStepped:Connect(function() if dragging and dragInput then Update(dragInput) end end)
end

local function MakeResizable(frame, handle)
    local resizing, startSize, startPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            resizing = true; startSize = frame.AbsoluteSize; startPos = input.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then resizing = false end end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - startPos
            frame.Size = UDim2.new(0, math.max(500, startSize.X + delta.X), 0, math.max(350, startSize.Y + delta.Y))
        end
    end)
end

local Library = {Flags = {}, Elements = {}, Icons = Icons}
local ScreenGui, NotifyList

function Library:Notification(title, text, duration)
    if not NotifyList then return end
    local F = RegisterTheme(Instance.new("Frame"), "BackgroundColor3", "Element"); F.Size=UDim2.new(1,0,0,60); F.Parent=NotifyList
    Instance.new("UICorner", F).CornerRadius=UDim.new(0,6)
    local B = RegisterTheme(Instance.new("Frame"), "BackgroundColor3", "Text"); B.Size=UDim2.new(0,4,1,-16); B.Position=UDim2.new(0,6,0,8); F.ClipsDescendants=true; B.Parent=F
    Instance.new("UICorner", B).CornerRadius=UDim.new(0,2)
    local G = RegisterGradient(Instance.new("UIGradient"), "Accent1", "Accent2"); G.Rotation=90; G.Parent=B
    local T = RegisterTheme(Instance.new("TextLabel"), "TextColor3", "Text"); T.Text=title; T.Size=UDim2.new(1,-20,0,20); T.Position=UDim2.new(0,18,0,8); T.BackgroundTransparency=1; T.FontFace=FontBold; T.TextSize=15; T.TextXAlignment=Enum.TextXAlignment.Left; T.Parent=F
    local D = RegisterTheme(Instance.new("TextLabel"), "TextColor3", "TextDim"); D.Text=text; D.Size=UDim2.new(1,-20,0,20); D.Position=UDim2.new(0,18,0,28); D.BackgroundTransparency=1; D.FontFace=FontMain; D.TextSize=13; D.TextXAlignment=Enum.TextXAlignment.Left; D.TextWrapped=true; D.Parent=F
    Tween(F,{Position=UDim2.new(0,0,0,0)}); task.delay(duration or 3, function() Tween(F,{Position=UDim2.new(1.2,0,0,0)}); task.wait(0.4); F:Destroy() end)
end

function Library:GetConfigs()
    local files = listfiles(ConfigFolder)
    local names = {}
    for _, file in ipairs(files) do
        local name = file:gsub(ConfigFolder .. "\\", ""):gsub(ConfigFolder .. "/", ""):gsub(".json", "")
        table.insert(names, name)
    end
    return names
end

function Library:SaveConfig(name)
    if not name or name == "" then Library:Notification("Config", "Invalid Config Name", 3) return end
    local data = {}
    for flag, value in pairs(Library.Flags) do
        if typeof(value) == "Color3" then
            data[flag] = {Type = "Color3", R = value.R, G = value.G, B = value.B}
        elseif typeof(value) == "EnumItem" then
            data[flag] = {Type = "Enum", Name = tostring(value)}
        elseif type(value) == "table" and value.Color and value.Transparency then
            data[flag] = {Type = "CP", R = value.Color.R, G = value.Color.G, B = value.Color.B, A = value.Transparency}
        else
            data[flag] = value
        end
    end
    writefile(ConfigFolder .. "/" .. name .. ".json", HttpService:JSONEncode(data))
    Library:Notification("Config", "Saved: " .. name, 3)
end

function Library:LoadConfig(name)
    if not name or name == "" or not isfile(ConfigFolder .. "/" .. name .. ".json") then Library:Notification("Config", "Not found", 3) return end
    local success, data = pcall(HttpService.JSONDecode, HttpService, readfile(ConfigFolder .. "/" .. name .. ".json"))
    if not success then Library:Notification("Config", "Error", 3) return end
    for flag, value in pairs(data) do
        if Library.Elements[flag] then
            if type(value) == "table" and value.Type == "Color3" then
                Library.Elements[flag].Set(Color3.new(value.R, value.G, value.B))
            elseif type(value) == "table" and value.Type == "CP" then
                Library.Elements[flag].Set({Color = Color3.new(value.R, value.G, value.B), Transparency = value.A})
            else
                Library.Elements[flag].Set(value)
            end
        end
    end
    Library:Notification("Config", "Loaded: " .. name, 3)
end

function Library:DeleteConfig(name)
    if not name or name == "" or not isfile(ConfigFolder .. "/" .. name .. ".json") then return end
    delfile(ConfigFolder .. "/" .. name .. ".json")
    Library:Notification("Config", "Deleted: " .. name, 3)
end

-- ============================================================
-- WINDOW FUNCTION
-- ============================================================
function Library:Window(title, iconId, footerText, useTooltips)
    if CoreGui:FindFirstChild("EternalV36") then CoreGui.EternalV36:Destroy() end
    ScreenGui = Instance.new("ScreenGui"); ScreenGui.Name="EternalV36"
    ScreenGui.Parent = (typeof(gethui)=="function" and gethui()) or CoreGui

    NotifyList = Instance.new("Frame"); NotifyList.Size=UDim2.new(0,250,1,-40); NotifyList.Position=UDim2.new(1,-260,0,20); NotifyList.BackgroundTransparency=1; NotifyList.Parent=ScreenGui
    do local NIL = Instance.new("UIListLayout"); NIL.Padding=UDim.new(0,10); NIL.VerticalAlignment=Enum.VerticalAlignment.Bottom; NIL.HorizontalAlignment=Enum.HorizontalAlignment.Right; NIL.Parent=NotifyList end

    local Main = Instance.new("Frame"); Main.BackgroundColor3 = Color3.new(1,1,1); Main.Size=UDim2.new(0,480,0,360); Main.AnchorPoint=Vector2.new(0.5,0.5); Main.Position=UDim2.new(0.5,0,0.5,0); Main.Parent=ScreenGui
    local UIScale = Instance.new("UIScale"); UIScale.Scale=0; UIScale.Parent=Main; Tween(UIScale,{Scale=1},0.4)
    Instance.new("UICorner", Main).CornerRadius=UDim.new(0,8)

    -- Stroke
    do
        local MS = Instance.new("UIStroke"); MS.Thickness=2.5; MS.Parent=Main
        RegisterGradient(Instance.new("UIGradient"), "Accent1", "Accent2").Parent = MS
    end

    -- BG gradient animation
    do
        local BgG = Instance.new("UIGradient"); BgG.Parent = Main
        RunService.RenderStepped:Connect(function()
            if not Main.Parent then return end
            BgG.Rotation = 45 + math.sin(tick() * 0.5) * 15
            BgG.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Theme.Background), ColorSequenceKeypoint.new(1, Theme.Sidebar)}
        end)
    end

    MakeDraggable(Main, Main)

    -- Resize
    do
        local RH = Instance.new("ImageButton"); RH.Size=UDim2.new(0,20,0,20); RH.Position=UDim2.new(1,-2,1,-2); RH.AnchorPoint=Vector2.new(1,1); RH.BackgroundTransparency=1; RH.Image=Icons["resize_custom"] or ""
        RegisterTheme(RH, "ImageColor3", "TextDim"); RH.Parent=Main; MakeResizable(Main, RH)
    end

    -- Footer
    do
        local VL = RegisterTheme(Instance.new("TextLabel"), "TextColor3", "TextDim"); VL.Text=footerText or "Eternal V36"; VL.Size=UDim2.new(1,0,0,20); VL.AnchorPoint=Vector2.new(0.5,1); VL.Position=UDim2.new(0.5,0,1,-2); VL.BackgroundTransparency=1; VL.FontFace=FontMain; VL.TextSize=12; VL.ZIndex=10; VL.Parent=Main
    end

    -- Tooltip
    local TabTooltip, TooltipText
    if useTooltips then
        TabTooltip = Instance.new("Frame"); TabTooltip.Size=UDim2.new(0,0,0,24); TabTooltip.AutomaticSize=Enum.AutomaticSize.X; TabTooltip.BackgroundColor3=Theme.Background; TabTooltip.BorderColor3=Theme.Accent1; TabTooltip.BorderSizePixel=1; TabTooltip.ZIndex=100; TabTooltip.Visible=false; TabTooltip.Parent=ScreenGui
        TooltipText = Instance.new("TextLabel"); TooltipText.Size=UDim2.new(0,0,1,0); TooltipText.AutomaticSize=Enum.AutomaticSize.X; TooltipText.BackgroundTransparency=1; TooltipText.TextColor3=Theme.Text; TooltipText.FontFace=FontMain; TooltipText.TextSize=12; TooltipText.Text=""; TooltipText.Parent=TabTooltip
        local TP = Instance.new("UIPadding"); TP.PaddingLeft=UDim.new(0,5); TP.PaddingRight=UDim.new(0,5); TP.Parent=TabTooltip
        RunService.RenderStepped:Connect(function()
            if TabTooltip.Visible then local M=UserInputService:GetMouseLocation(); TabTooltip.Position=UDim2.new(0,M.X+15,0,M.Y+5) end
        end)
    else
        TabTooltip = {Visible=false}
        TooltipText = {Text=""}
    end

    -- Sidebar
    local SidebarWidth = 110
    local Sidebar = RegisterTheme(Instance.new("Frame"), "BackgroundColor3", "Sidebar"); Sidebar.Size=UDim2.new(0,SidebarWidth,1,0); Sidebar.Parent=Main
    Instance.new("UICorner", Sidebar).CornerRadius=UDim.new(0,8)
    do local SL = RegisterTheme(Instance.new("Frame"), "BackgroundColor3", "Element"); SL.Size=UDim2.new(0,1,1,0); SL.Position=UDim2.new(1,0,0,0); SL.BorderSizePixel=0; SL.Parent=Sidebar end

    -- Logo
    do
        local Logo = RegisterTheme(Instance.new("TextLabel"), "TextColor3", "Text"); Logo.Text="E"; Logo.Size=UDim2.new(1,0,0,60); Logo.BackgroundTransparency=1; Logo.FontFace=FontBold; Logo.TextSize=32; Logo.Parent=Sidebar
        if iconId and iconId ~= "" then
            Logo.TextTransparency=1
            local LI = Instance.new("ImageLabel"); LI.Size=UDim2.new(0,40,0,40); LI.Position=UDim2.new(0.5,-20,0,10); LI.BackgroundTransparency=1; LI.Image=Icons[iconId] or iconId; LI.Parent=Sidebar
            RegisterGradient(Instance.new("UIGradient"), "Accent1", "Accent2").Parent=LI
        else
            RegisterGradient(Instance.new("UIGradient"), "Accent1", "Accent2").Parent=Logo
        end
    end

    local TabScroll = Instance.new("ScrollingFrame"); TabScroll.Size=UDim2.new(1,0,1,-100); TabScroll.Position=UDim2.new(0,0,0,80); TabScroll.BackgroundTransparency=1; TabScroll.ScrollBarThickness=0; TabScroll.AutomaticCanvasSize=Enum.AutomaticSize.Y; TabScroll.CanvasSize=UDim2.new(0,0,0,0); TabScroll.Parent=Sidebar
    do local TL = Instance.new("UIListLayout"); TL.HorizontalAlignment=Enum.HorizontalAlignment.Center; TL.Padding=UDim.new(0,5); TL.SortOrder=Enum.SortOrder.LayoutOrder; TL.Parent=TabScroll end

    -- Content
    local Content = Instance.new("Frame"); Content.Size=UDim2.new(1,-SidebarWidth,1,0); Content.Position=UDim2.new(0,SidebarWidth,0,0); Content.BackgroundTransparency=1; Content.ClipsDescendants=true; Content.Parent=Main
    local MenuTitle = RegisterTheme(Instance.new("TextLabel"), "TextColor3", "Text"); MenuTitle.Text=title or "Eternal"; MenuTitle.Size=UDim2.new(1,-40,0,50); MenuTitle.Position=UDim2.new(0,25,0,0); MenuTitle.BackgroundTransparency=1; MenuTitle.FontFace=FontBold; MenuTitle.TextSize=22; MenuTitle.TextXAlignment=Enum.TextXAlignment.Left; MenuTitle.ZIndex=5; MenuTitle.Parent=Content
    RegisterGradient(Instance.new("UIGradient"), "Accent1", "Accent2").Parent=MenuTitle

    -- Keybind toggle
    UserInputService.InputBegan:Connect(function(input, gpe)
        if not gpe and input.KeyCode == Enum.KeyCode.RightControl then
            Main.Visible = not Main.Visible
            if Main.Visible then Tween(UIScale,{Scale=1}) else Tween(UIScale,{Scale=0}) end
        end
    end)

    -- Float frame
    do
        local FF = RegisterTheme(Instance.new("Frame"), "BackgroundColor3", "Sidebar"); FF.Size=UDim2.new(0,110,0,45); FF.Position=UDim2.new(0,20,1,-80); FF.Parent=ScreenGui
        Instance.new("UICorner",FF).CornerRadius=UDim.new(0,8)
        local FS = Instance.new("UIStroke"); FS.Thickness=2; FS.Parent=FF; RegisterGradient(Instance.new("UIGradient"),"Accent1","Accent2").Parent=FS
        local DH = Instance.new("TextButton"); DH.Size=UDim2.new(1,0,1,0); DH.BackgroundTransparency=1; DH.Text=""; DH.ZIndex=1; DH.Parent=FF
        local OB = RegisterTheme(Instance.new("TextButton"), "BackgroundColor3", "Element"); OB.Size=UDim2.new(0,65,1,-10); OB.Position=UDim2.new(0,5,0,5); OB.Text="Close"; RegisterTheme(OB,"TextColor3","Text"); OB.FontFace=FontBold; OB.TextSize=13; OB.ZIndex=2; OB.Parent=FF
        Instance.new("UICorner",OB).CornerRadius=UDim.new(0,6); RegisterGradient(Instance.new("UIGradient"),"Accent1","Accent2").Parent=OB
        local LB = RegisterTheme(Instance.new("TextButton"), "BackgroundColor3", "Background"); LB.Size=UDim2.new(0,30,1,-10); LB.Position=UDim2.new(1,-35,0,5); LB.Text="U"; RegisterTheme(LB,"TextColor3","TextDim"); LB.FontFace=FontMain; LB.TextSize=14; LB.ZIndex=2; LB.Parent=FF
        Instance.new("UICorner",LB).CornerRadius=UDim.new(0,6)
        MakeDraggable(FF, DH)
        local menuOpen = true
        OB.MouseButton1Click:Connect(function() menuOpen=not menuOpen; if menuOpen then Main.Visible=true; Tween(UIScale,{Scale=1}); OB.Text="Close" else Tween(UIScale,{Scale=0}); task.wait(0.2); Main.Visible=false; OB.Text="Open" end end)
        LB.MouseButton1Click:Connect(function() FloatLocked=not FloatLocked; LB.Text=FloatLocked and "L" or "U"; Tween(LB,{BackgroundColor3=FloatLocked and Theme.Accent1 or Theme.Background}) end)
    end

    local SidebarSortIndex = 0
    local FirstTab = true
    local WinObj = {}

    function WinObj:TabSection(text)
        SidebarSortIndex = SidebarSortIndex + 1
        local SL = RegisterTheme(Instance.new("TextLabel"), "TextColor3", "TextDim"); SL.Text=text; SL.Size=UDim2.new(1,-20,0,20); SL.BackgroundTransparency=1; SL.FontFace=FontBold; SL.TextSize=11; SL.TextXAlignment=Enum.TextXAlignment.Left; SL.TextTransparency=0.4; SL.LayoutOrder=SidebarSortIndex; SL.Parent=TabScroll
        Instance.new("UIPadding", SL).PaddingLeft=UDim.new(0,5)
    end

    function WinObj:Tab(name, icon, description)
        SidebarSortIndex = SidebarSortIndex + 1
        return self:_BuildTab(name, icon, description, SidebarSortIndex, TabScroll, Content, MenuTitle, TabTooltip, TooltipText, useTooltips)
    end

    -- Tab builder in separate function to save registers
    function WinObj:_BuildTab(name, icon, description, sortIdx, tabScroll, content, menuTitleRef, tabTooltipRef, tooltipTextRef, tooltipsEnabled)
        local TabBtn = Instance.new("TextButton"); TabBtn.Size=UDim2.new(1,-10,0,35); TabBtn.BackgroundTransparency=1; TabBtn.Text=""; TabBtn.LayoutOrder=sortIdx; TabBtn.Parent=tabScroll
        local hasText = (name and name ~= "")
        local TabIcon = RegisterTheme(Instance.new("ImageLabel"), "ImageColor3", "TextDim"); TabIcon.Size=UDim2.new(0,18,0,18); TabIcon.BackgroundTransparency=1; TabIcon.Parent=TabBtn
        local RealIcon = Library.Icons[icon] or icon or ""
        TabIcon.Image = "rbxassetid://" .. tostring(RealIcon):gsub("rbxassetid://","")
        local TabLabel = RegisterTheme(Instance.new("TextLabel"), "TextColor3", "TextDim"); TabLabel.Text=name or ""; TabLabel.Size=UDim2.new(1,-35,1,0); TabLabel.Position=UDim2.new(0,32,0,0); TabLabel.BackgroundTransparency=1; TabLabel.FontFace=FontMain; TabLabel.TextSize=13; TabLabel.TextXAlignment=Enum.TextXAlignment.Left; TabLabel.Parent=TabBtn
        if hasText then TabIcon.Position=UDim2.new(0,8,0.5,-9); TabLabel.Visible=true else TabIcon.Position=UDim2.new(0.5,-9,0.5,-9); TabLabel.Visible=false end
        if tooltipsEnabled and description then
            TabBtn.MouseEnter:Connect(function() tooltipTextRef.Text=description; tabTooltipRef.Visible=true end)
            TabBtn.MouseLeave:Connect(function() tabTooltipRef.Visible=false end)
        end

        local TabFrame = Instance.new("Frame"); TabFrame.Size=UDim2.new(1,0,1,-70); TabFrame.Position=UDim2.new(0,0,0,50); TabFrame.BackgroundTransparency=1; TabFrame.Visible=false; TabFrame.Parent=content
        local TopBar = Instance.new("Frame"); TopBar.Size=UDim2.new(1,0,0,50); TopBar.BackgroundTransparency=1; TopBar.Parent=TabFrame
        local BtnHold = Instance.new("ScrollingFrame"); BtnHold.Size=UDim2.new(1,0,1,0); BtnHold.BackgroundTransparency=1; BtnHold.Parent=TopBar; BtnHold.ScrollBarThickness=0; BtnHold.ScrollingDirection=Enum.ScrollingDirection.X; BtnHold.AutomaticCanvasSize=Enum.AutomaticSize.X; BtnHold.CanvasSize=UDim2.new(0,0,0,0); BtnHold.ClipsDescendants=true
        do local THL=Instance.new("UIListLayout"); THL.FillDirection=Enum.FillDirection.Horizontal; THL.HorizontalAlignment=Enum.HorizontalAlignment.Left; THL.VerticalAlignment=Enum.VerticalAlignment.Center; THL.Padding=UDim.new(0,10); THL.Parent=BtnHold end
        do local TP=Instance.new("UIPadding"); TP.PaddingLeft=UDim.new(0,10); TP.PaddingRight=UDim.new(0,10); TP.Parent=BtnHold end
        local ActiveLine = Instance.new("Frame"); ActiveLine.Size=UDim2.new(0,0,0,3); ActiveLine.BackgroundColor3=Color3.new(1,1,1); ActiveLine.BorderSizePixel=0; ActiveLine.Parent=TopBar
        RegisterGradient(Instance.new("UIGradient"), "Accent1", "Accent2").Parent=ActiveLine
        local PagesCont = Instance.new("Frame"); PagesCont.Size=UDim2.new(1,-40,1,-60); PagesCont.Position=UDim2.new(0,20,0,55); PagesCont.BackgroundTransparency=1; PagesCont.ClipsDescendants=true; PagesCont.Parent=TabFrame

        TabBtn.MouseButton1Click:Connect(function()
            for _,t in pairs(content:GetChildren()) do if t:IsA("Frame") and t ~= menuTitleRef then t.Visible=false end end
            for _,b in pairs(tabScroll:GetChildren()) do if b:IsA("TextButton") then
                local il = b:FindFirstChildOfClass("ImageLabel"); if il then Tween(il,{ImageColor3=Theme.TextDim}) end
                local tl = b:FindFirstChildOfClass("TextLabel"); if tl then Tween(tl,{TextColor3=Theme.TextDim}) end
            end end
            TabFrame.Visible=true; Tween(TabIcon,{ImageColor3=Theme.Accent2}); Tween(TabLabel,{TextColor3=Theme.Accent2})
        end)
        if FirstTab then FirstTab=false; TabFrame.Visible=true; TabIcon.ImageColor3=Theme.Accent2; TabLabel.TextColor3=Theme.Accent2 end

        local TabObj = {}
        local FirstPage = true

        function TabObj:Page(pageName, pageIcon)
            return self:_BuildPage(pageName, pageIcon, BtnHold, PagesCont, TopBar, ActiveLine)
        end

        function TabObj:_BuildPage(pgName, pgIcon, btnHold, pagesCont, topBar, activeLine)
            local PBtn = Instance.new("TextButton"); PBtn.Text=""; PBtn.AutomaticSize=Enum.AutomaticSize.X; PBtn.Size=UDim2.new(0,0,1,0); PBtn.BackgroundTransparency=1; PBtn.Parent=btnHold
            do local PBL=Instance.new("UIListLayout"); PBL.FillDirection=Enum.FillDirection.Horizontal; PBL.VerticalAlignment=Enum.VerticalAlignment.Center; PBL.Padding=UDim.new(0,5); PBL.Parent=PBtn end
            do local P=Instance.new("UIPadding"); P.PaddingLeft=UDim.new(0,10); P.PaddingRight=UDim.new(0,10); P.Parent=PBtn end
            if pgIcon and Icons[pgIcon] then
                local PI=RegisterTheme(Instance.new("ImageLabel"),"ImageColor3","TextDim"); PI.Size=UDim2.new(0,18,0,18); PI.BackgroundTransparency=1; PI.Image=Icons[pgIcon]; PI.Parent=PBtn
            end
            local PTxt=RegisterTheme(Instance.new("TextLabel"),"TextColor3","TextDim"); PTxt.Text=pgName; PTxt.FontFace=FontMain; PTxt.TextSize=16; PTxt.AutomaticSize=Enum.AutomaticSize.XY; PTxt.BackgroundTransparency=1; PTxt.Parent=PBtn

            local PCont = Instance.new("Frame"); PCont.Size=UDim2.new(1,0,1,0); PCont.BackgroundTransparency=1; PCont.Visible=false; PCont.Parent=pagesCont
            local Left = Instance.new("ScrollingFrame"); Left.Size=UDim2.new(0.49,0,1,0); Left.BackgroundTransparency=1; Left.ScrollBarThickness=0; Left.AutomaticCanvasSize=Enum.AutomaticSize.Y; Left.CanvasSize=UDim2.new(0,0,0,0); Left.Parent=PCont
            local Right = Instance.new("ScrollingFrame"); Right.Size=UDim2.new(0.49,0,1,0); Right.Position=UDim2.new(0.51,0,0,0); Right.BackgroundTransparency=1; Right.ScrollBarThickness=0; Right.AutomaticCanvasSize=Enum.AutomaticSize.Y; Right.CanvasSize=UDim2.new(0,0,0,0); Right.Parent=PCont
            Instance.new("UIListLayout", Left).Padding=UDim.new(0,10)
            Instance.new("UIListLayout", Right).Padding=UDim.new(0,10)

            local function Line(inst)
                if not PBtn.Parent then return end
                local w = PBtn.AbsoluteSize.X; local p = PBtn.AbsolutePosition.X - topBar.AbsolutePosition.X
                if p < 0 or p + w > topBar.AbsoluteSize.X then Tween(activeLine,{BackgroundTransparency=1},0.1) else Tween(activeLine,{BackgroundTransparency=0},0.1) end
                if inst then activeLine.Size=UDim2.new(0,w,0,3); activeLine.Position=UDim2.new(0,p,0,0) else Tween(activeLine,{Size=UDim2.new(0,w,0,3),Position=UDim2.new(0,p,0,0)}) end
            end

            btnHold:GetPropertyChangedSignal("CanvasPosition"):Connect(function() if PCont.Visible then Line(true) end end)
            PBtn.MouseButton1Click:Connect(function()
                for _,pg in pairs(pagesCont:GetChildren()) do pg.Visible=false end
                for _,b in pairs(btnHold:GetChildren()) do if b:IsA("TextButton") then for _,c in pairs(b:GetChildren()) do if c:IsA("TextLabel") then Tween(c,{TextColor3=Theme.TextDim}) end; if c:IsA("ImageLabel") then Tween(c,{ImageColor3=Theme.TextDim}) end end end end
                PCont.Visible=true
                for _,c in pairs(PBtn:GetChildren()) do if c:IsA("TextLabel") then Tween(c,{TextColor3=Theme.Text}) end; if c:IsA("ImageLabel") then Tween(c,{ImageColor3=Theme.Text}) end end
                Line(false)
            end)
            if FirstPage then FirstPage=false; PCont.Visible=true; for _,c in pairs(PBtn:GetChildren()) do if c:IsA("TextLabel") then c.TextColor3=Theme.Text end; if c:IsA("ImageLabel") then c.ImageColor3=Theme.Text end end; task.spawn(function() task.wait(0.1); Line(true) end) end

            local function col(s) return s=="Right" and Right or Left end

            -- Element helpers
            local function AddInfoIcon(parent, text)
                local I = RegisterTheme(Instance.new("ImageButton"),"ImageColor3","TextDim"); I.Size=UDim2.new(0,14,0,14); I.Position=UDim2.new(0,5,0,2); I.BackgroundTransparency=1; I.Image=Icons["info"] or ""; I.ZIndex=20; I.Parent=parent
                I.MouseEnter:Connect(function() Tween(I,{ImageColor3=Theme.Accent2}) end)
                I.MouseLeave:Connect(function() Tween(I,{ImageColor3=Theme.TextDim}) end)
                I.MouseButton1Click:Connect(function() Library:Notification("Info",text,4) end)
            end

            local function CreateBase(parent, bTitle, desc, baseH)
                local hasDesc = (desc and desc ~= "")
                local F = RegisterTheme(Instance.new("Frame"),"BackgroundColor3","Element"); F.Size=UDim2.new(1,0,0,baseH); F.Parent=parent; Instance.new("UICorner",F).CornerRadius=UDim.new(0,6)
                local off = hasDesc and 25 or 10
                local L = RegisterTheme(Instance.new("TextLabel"),"TextColor3","Text"); L.Text=bTitle; L.Size=UDim2.new(1,-off-10,0,20); L.Position=UDim2.new(0,off,0,(baseH>40) and 2 or 8); L.BackgroundTransparency=1; L.FontFace=FontMain; L.TextSize=14; L.TextXAlignment=Enum.TextXAlignment.Left; L.Parent=F
                if hasDesc then AddInfoIcon(F, desc) end
                return F
            end

            -- All element generators as methods of Elems
            local Elems = {}

            function Elems:Label(t, s) 
                local LC=Instance.new("Frame"); LC.Size=UDim2.new(1,0,0,25); LC.BackgroundTransparency=1; LC.Parent=col(s)
                local LT=RegisterTheme(Instance.new("TextLabel"),"TextColor3","TextDim"); LT.Text=t; LT.Size=UDim2.new(1,-10,1,0); LT.Position=UDim2.new(0,5,0,0); LT.BackgroundTransparency=1; LT.FontFace=FontBold; LT.TextSize=13; LT.TextXAlignment=Enum.TextXAlignment.Left; LT.TextYAlignment=Enum.TextYAlignment.Bottom; LT.Parent=LC
            end

            function Elems:Button(t, desc, s, cb)
                local B = CreateBase(col(s), t, desc, 35)
                local Btn = Instance.new("TextButton"); Btn.Size=UDim2.new(1,0,1,0); Btn.BackgroundTransparency=1; Btn.Text=""; Btn.Parent=B
                Btn.MouseEnter:Connect(function() Tween(B,{BackgroundColor3=Theme.Sidebar}) end)
                Btn.MouseLeave:Connect(function() Tween(B,{BackgroundColor3=Theme.Element}) end)
                Btn.MouseButton1Down:Connect(function() Tween(B,{Size=UDim2.new(0.98,0,0,33)}) end)
                Btn.MouseButton1Up:Connect(function() Tween(B,{Size=UDim2.new(1,0,0,35)}); pcall(cb) end)
            end

            function Elems:Toggle(t, f, d, desc, s, cb)
                local st=false; Library.Flags[f]=st
                local B = CreateBase(col(s), t, desc, 35)
                local SBg=RegisterTheme(Instance.new("Frame"),"BackgroundColor3","Background"); SBg.Size=UDim2.new(0,36,0,20); SBg.Position=UDim2.new(1,-46,0,8); SBg.Parent=B; Instance.new("UICorner",SBg).CornerRadius=UDim.new(1,0)
                do local SS=Instance.new("UIStroke"); SS.Thickness=2; SS.Transparency=1; SS.Parent=SBg; RegisterGradient(Instance.new("UIGradient"),"Accent1","Accent2").Parent=SS end
                local SG = RegisterGradient(Instance.new("UIGradient"),"Accent1","Accent2"); SG.Parent=SBg; SG.Enabled=false
                local Cir=RegisterTheme(Instance.new("Frame"),"BackgroundColor3","TextDim"); Cir.Size=UDim2.new(0,16,0,16); Cir.Position=UDim2.new(0,2,0.5,-8); Cir.Parent=SBg; Instance.new("UICorner",Cir).CornerRadius=UDim.new(1,0)
                local Click=Instance.new("TextButton"); Click.Size=UDim2.new(1,0,1,0); Click.BackgroundTransparency=1; Click.Text=""; Click.Parent=B
                local function Set(b) st=b; Library.Flags[f]=st; SG.Enabled=st; Tween(SBg:FindFirstChildOfClass("UIStroke"),{Transparency=st and 0.1 or 1}); Tween(Cir,{Position=UDim2.new(st and 1 or 0,st and -18 or 2,0.5,-8),BackgroundColor3=st and Theme.Text or Theme.TextDim}); Tween(SBg,{BackgroundColor3=st and Theme.Accent1 or Theme.Background}); pcall(cb,st) end
                Click.MouseButton1Click:Connect(function() Set(not st) end)
                if d then Set(true) end
                Library.Elements[f]={Set=Set}
            end

            function Elems:Slider(t, f, min, max, def, s, cb, desc)
                local v=def or min; Library.Flags[f]=v
                local F = CreateBase(col(s), t, desc, 50)
                local V=RegisterTheme(Instance.new("TextLabel"),"TextColor3","TextDim"); V.Text=tostring(v); V.Size=UDim2.new(0.3,-10,0,20); V.Position=UDim2.new(1,-10,0,5); V.AnchorPoint=Vector2.new(1,0); V.BackgroundTransparency=1; V.TextXAlignment=Enum.TextXAlignment.Right; V.Parent=F
                local SB=RegisterTheme(Instance.new("TextButton"),"BackgroundColor3","Sidebar"); SB.Size=UDim2.new(1,-20,0,6); SB.Position=UDim2.new(0,10,1,-15); SB.Text=""; SB.Parent=F; Instance.new("UICorner",SB).CornerRadius=UDim.new(1,0)
                local Fill=Instance.new("Frame"); Fill.Size=UDim2.new((v-min)/(max-min),0,1,0); Fill.BackgroundColor3=Color3.new(1,1,1); Fill.Parent=SB; Instance.new("UICorner",Fill).CornerRadius=UDim.new(1,0)
                RegisterGradient(Instance.new("UIGradient"),"Accent1","Accent2").Parent=Fill
                local isDrag=false
                local function UpdateSlider(input)
                    local pct=math.clamp((input.Position.X-SB.AbsolutePosition.X)/SB.AbsoluteSize.X,0,1)
                    local nv=math.floor(min+(max-min)*pct)
                    if nv~=v then v=nv; Library.Flags[f]=v; V.Text=tostring(v); Tween(Fill,{Size=UDim2.new(pct,0,1,0)},0.05); pcall(cb,v) end
                end
                SB.InputBegan:Connect(function(input)
                    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                        isDrag=true; UpdateSlider(input)
                        local con; con=RunService.RenderStepped:Connect(function() if not isDrag then con:Disconnect() return end; local ml=UserInputService:GetMouseLocation(); UpdateSlider({Position=Vector3.new(ml.X,ml.Y,0)}) end)
                    end
                end)
                UserInputService.InputEnded:Connect(function(input) if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then isDrag=false end end)
                Library.Elements[f]={Set=function(n) v=math.clamp(n,min,max); Library.Flags[f]=v; V.Text=tostring(v); Tween(Fill,{Size=UDim2.new((v-min)/(max-min),0,1,0)},0.1) end}
            end

            function Elems:Dropdown(t, f, items, s, cb, desc)
                local sel=items[1] or "None"; Library.Flags[f]=sel; local exp=false
                local Con = CreateBase(col(s), t, desc, 40); Con.ClipsDescendants=true
                local DB=Instance.new("TextButton"); DB.Size=UDim2.new(1,0,0,40); DB.BackgroundTransparency=1; DB.Text=""; DB.Parent=Con
                local DS=RegisterTheme(Instance.new("TextLabel"),"TextColor3","TextDim"); DS.Text=sel; DS.Size=UDim2.new(0.5,-40,0,20); DS.Position=UDim2.new(1,-30,0,10); DS.AnchorPoint=Vector2.new(1,0); DS.BackgroundTransparency=1; DS.FontFace=FontMain; DS.TextSize=14; DS.TextXAlignment=Enum.TextXAlignment.Right; DS.Parent=DB
                local DI=RegisterTheme(Instance.new("ImageLabel"),"ImageColor3","TextDim"); DI.Size=UDim2.new(0,16,0,16); DI.Position=UDim2.new(1,-26,0,12); DI.BackgroundTransparency=1; DI.Image=Icons["chevron"] or ""; DI.Parent=DB
                local DList=Instance.new("ScrollingFrame"); DList.Size=UDim2.new(1,-10,1,-45); DList.Position=UDim2.new(0,5,0,45); DList.BackgroundTransparency=1; DList.ScrollBarThickness=2; DList.AutomaticCanvasSize=Enum.AutomaticSize.Y; DList.CanvasSize=UDim2.new(0,0,0,0); DList.Parent=Con; DList.Visible=false; Instance.new("UIListLayout",DList).Padding=UDim.new(0,2)
                local function Upd()
                    for _,v2 in pairs(DList:GetChildren()) do if v2:IsA("TextButton") then v2:Destroy() end end
                    for _,v2 in pairs(items) do
                        local IB=RegisterTheme(Instance.new("TextButton"),"BackgroundColor3","Sidebar"); IB.Size=UDim2.new(1,0,0,30); IB.Text=" "..v2; RegisterTheme(IB,"TextColor3",sel==v2 and "Accent2" or "TextDim"); IB.FontFace=FontMain; IB.TextSize=14; IB.TextXAlignment=Enum.TextXAlignment.Left; IB.Parent=DList; Instance.new("UICorner",IB).CornerRadius=UDim.new(0,4)
                        IB.MouseButton1Click:Connect(function() sel=v2; DS.Text=v2; Library.Flags[f]=v2; exp=false; Tween(Con,{Size=UDim2.new(1,0,0,40)}); task.delay(0.2,function() if not exp then DList.Visible=false end end); Upd(); pcall(cb,v2) end)
                    end
                end
                DB.MouseButton1Click:Connect(function() exp=not exp; if exp then DList.Visible=true end; Tween(DI,{Rotation=exp and 180 or 0}); Tween(Con,{Size=UDim2.new(1,0,0,exp and math.min(220,#items*32+50) or 40)}); if not exp then task.delay(0.2,function() if not exp then DList.Visible=false end end) end end); Upd()
                Library.Elements[f]={Set=function(v2) sel=v2; DS.Text=v2; Library.Flags[f]=v2; Upd(); pcall(cb,v2) end, Refresh=function(n) items=n; Upd() end}
            end

            function Elems:MultiDropdown(t, f, items, s, cb, desc)
                local sel={}; Library.Flags[f]=sel; local exp=false
                local Con = CreateBase(col(s), t, desc, 40); Con.ClipsDescendants=true
                local DB=Instance.new("TextButton"); DB.Size=UDim2.new(1,0,0,40); DB.BackgroundTransparency=1; DB.Text=""; DB.Parent=Con
                local DS=RegisterTheme(Instance.new("TextLabel"),"TextColor3","TextDim"); DS.Text="None"; DS.Size=UDim2.new(0.5,-40,0,20); DS.Position=UDim2.new(1,-30,0,10); DS.AnchorPoint=Vector2.new(1,0); DS.BackgroundTransparency=1; DS.FontFace=FontMain; DS.TextSize=14; DS.TextXAlignment=Enum.TextXAlignment.Right; DS.Parent=DB
                local DI=RegisterTheme(Instance.new("ImageLabel"),"ImageColor3","TextDim"); DI.Size=UDim2.new(0,16,0,16); DI.Position=UDim2.new(1,-26,0,12); DI.BackgroundTransparency=1; DI.Image=Icons["chevron"] or ""; DI.Parent=DB
                local DList=Instance.new("ScrollingFrame"); DList.Size=UDim2.new(1,-10,1,-45); DList.Position=UDim2.new(0,5,0,45); DList.BackgroundTransparency=1; DList.ScrollBarThickness=2; DList.AutomaticCanvasSize=Enum.AutomaticSize.Y; DList.CanvasSize=UDim2.new(0,0,0,0); DList.Parent=Con; DList.Visible=false; Instance.new("UIListLayout",DList).Padding=UDim.new(0,2)
                local function UpdTxt() local c=0; local tx=""; for k,v2 in pairs(sel) do if v2 then c=c+1; tx=tx..k..", " end end; if c==0 then DS.Text="None" elseif c>2 then DS.Text=c.." Selected" else DS.Text=tx:sub(1,-3) end end
                local function Upd()
                    for _,v2 in pairs(DList:GetChildren()) do if v2:IsA("TextButton") then v2:Destroy() end end
                    for _,v2 in pairs(items) do
                        local IB=RegisterTheme(Instance.new("TextButton"),"BackgroundColor3","Sidebar"); IB.Size=UDim2.new(1,0,0,30); IB.Text=" "..v2; IB.TextColor3=sel[v2] and Theme.Accent2 or Theme.TextDim; IB.FontFace=FontMain; IB.TextSize=14; IB.TextXAlignment=Enum.TextXAlignment.Left; IB.Parent=DList; Instance.new("UICorner",IB).CornerRadius=UDim.new(0,4)
                        IB.MouseButton1Click:Connect(function() if sel[v2] then sel[v2]=nil else sel[v2]=true end; Library.Flags[f]=sel; IB.TextColor3=sel[v2] and Theme.Accent2 or Theme.TextDim; UpdTxt(); pcall(cb,sel) end)
                    end
                end
                DB.MouseButton1Click:Connect(function() exp=not exp; if exp then DList.Visible=true end; Tween(DI,{Rotation=exp and 180 or 0}); Tween(Con,{Size=UDim2.new(1,0,0,exp and math.min(150,#items*32+50) or 40)}); if not exp then task.delay(0.2,function() if not exp then DList.Visible=false end end) end end); Upd()
                Library.Elements[f]={Set=function(v2) sel=v2 or {}; Library.Flags[f]=sel; UpdTxt(); Upd() end, Refresh=function(n) items=n; Upd() end}
            end

            function Elems:TextBox(t, f, def, s, cb, desc)
                Library.Flags[f]=def or ""
                local C = CreateBase(col(s), t, desc, 45)
                local BG=RegisterTheme(Instance.new("Frame"),"BackgroundColor3","Background"); BG.Size=UDim2.new(0.4,0,0,26); BG.Position=UDim2.new(1,-10,0,5); BG.AnchorPoint=Vector2.new(1,0); BG.Parent=C; Instance.new("UICorner",BG).CornerRadius=UDim.new(0,4)
                local In=RegisterTheme(Instance.new("TextBox"),"TextColor3","Text"); In.Size=UDim2.new(1,-10,1,0); In.Position=UDim2.new(0,5,0,0); In.BackgroundTransparency=1; In.Text=def or ""; In.PlaceholderText="..."; In.TextXAlignment=Enum.TextXAlignment.Left; In.Parent=BG
                In.FocusLost:Connect(function() Library.Flags[f]=In.Text; pcall(cb,In.Text) end)
                Library.Elements[f]={Set=function(v2) In.Text=v2; Library.Flags[f]=v2 end}
            end

            function Elems:Paragraph(pTitle, text, s)
                local P=RegisterTheme(Instance.new("Frame"),"BackgroundColor3","Element"); P.Size=UDim2.new(1,0,0,0); P.Parent=col(s); P.AutomaticSize=Enum.AutomaticSize.Y; Instance.new("UICorner",P).CornerRadius=UDim.new(0,6)
                local T2=RegisterTheme(Instance.new("TextLabel"),"TextColor3","Text"); T2.Text=pTitle; T2.Size=UDim2.new(1,-20,0,20); T2.Position=UDim2.new(0,10,0,8); T2.BackgroundTransparency=1; T2.FontFace=FontBold; T2.TextSize=14; T2.TextXAlignment=Enum.TextXAlignment.Left; T2.Parent=P
                local C2=RegisterTheme(Instance.new("TextLabel"),"TextColor3","TextDim"); C2.Text=text; C2.Size=UDim2.new(1,-20,0,0); C2.Position=UDim2.new(0,10,0,32); C2.BackgroundTransparency=1; C2.FontFace=FontMain; C2.TextSize=13; C2.TextXAlignment=Enum.TextXAlignment.Left; C2.TextWrapped=true; C2.AutomaticSize=Enum.AutomaticSize.Y; C2.Parent=P
                Instance.new("UIPadding",P).PaddingBottom=UDim.new(0,12)
            end

            function Elems:Keybind(t, f, def, s, cb, desc)
                Library.Flags[f] = def or Enum.KeyCode.E
                local B = CreateBase(col(s), t, desc, 35)
                local BB=RegisterTheme(Instance.new("TextButton"),"BackgroundColor3","Background"); BB.Size=UDim2.new(0,80,0,20); BB.Position=UDim2.new(1,-90,0,8); BB.Text=""; BB.Parent=B; Instance.new("UICorner",BB).CornerRadius=UDim.new(0,4)
                local BT=RegisterTheme(Instance.new("TextLabel"),"TextColor3","TextDim"); BT.Text=tostring(def or "None"):gsub("Enum.KeyCode.",""); BT.Size=UDim2.new(1,0,1,0); BT.BackgroundTransparency=1; BT.FontFace=FontMain; BT.TextSize=12; BT.Parent=BB
                local binding=false
                BB.MouseButton1Click:Connect(function()
                    if binding then return end; binding=true; BT.Text="..."
                    local conn; conn=UserInputService.InputBegan:Connect(function(input)
                        if input.UserInputType==Enum.UserInputType.Keyboard or input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.MouseButton2 then
                            local key=(input.UserInputType==Enum.UserInputType.Keyboard) and input.KeyCode or input.UserInputType
                            if key.Name=="Unknown" then return end
                            if key==Enum.KeyCode.Escape then Library.Flags[f]=nil; BT.Text="None" else Library.Flags[f]=key; BT.Text=key.Name end
                            binding=false; conn:Disconnect(); pcall(cb,Library.Flags[f])
                        end
                    end)
                end)
                Library.Elements[f]={Set=function(v2) Library.Flags[f]=v2; BT.Text=v2 and v2.Name or "None" end}
            end

            function Elems:Checkbox(t, f, d, desc, s, cb)
                local st=false; Library.Flags[f]=st
                local B = CreateBase(col(s), t, desc, 35)
                local BO=RegisterTheme(Instance.new("Frame"),"BackgroundColor3","Background"); BO.Size=UDim2.new(0,20,0,20); BO.Position=UDim2.new(1,-30,0,8); BO.Parent=B; Instance.new("UICorner",BO).CornerRadius=UDim.new(0,4)
                local CI=RegisterTheme(Instance.new("ImageLabel"),"ImageColor3","Text"); CI.Size=UDim2.new(0,14,0,14); CI.Position=UDim2.new(0.5,-7,0.5,-7); CI.BackgroundTransparency=1; CI.Image=Icons["check"] or ""; CI.ImageTransparency=1; CI.Parent=BO
                local BG2=RegisterGradient(Instance.new("UIGradient"),"Accent1","Accent2"); BG2.Parent=BO; BG2.Enabled=false
                local Click=Instance.new("TextButton"); Click.Size=UDim2.new(1,0,1,0); Click.BackgroundTransparency=1; Click.Text=""; Click.Parent=B
                local function Set(b) st=b; Library.Flags[f]=st; Tween(CI,{ImageTransparency=st and 0 or 1}); BG2.Enabled=st; Tween(BO,{BackgroundColor3=st and Theme.Accent1 or Theme.Background}); pcall(cb,st) end
                Click.MouseButton1Click:Connect(function() Set(not st) end)
                if d then Set(true) end
                Library.Elements[f]={Set=Set}
            end

            function Elems:ColorPicker(t, f, def, alpha, s, cb, desc)
                -- Simplified color picker
                local curColor = def or Color3.fromRGB(255,255,255)
                local curAlpha = alpha or 1
                Library.Flags[f] = {Color=curColor, Transparency=curAlpha}
                local Main2 = CreateBase(col(s), t, desc, 40); Main2.ClipsDescendants=true
                local Trigger = Instance.new("TextButton"); Trigger.Size=UDim2.new(0,46,0,24); Trigger.Position=UDim2.new(1,-54,0.5,-12); Trigger.Text=""; Trigger.BackgroundColor3=curColor; Trigger.Parent=Main2; Instance.new("UICorner",Trigger).CornerRadius=UDim.new(0,5)
                local hexBox
                local expanded = false
                local Picker = Instance.new("Frame"); Picker.Size=UDim2.new(1,-16,0,60); Picker.Position=UDim2.new(0,8,0,46); Picker.BackgroundTransparency=1; Picker.Visible=false; Picker.Parent=Main2
                hexBox = RegisterTheme(Instance.new("TextBox"),"BackgroundColor3","Background"); hexBox.Size=UDim2.new(0,80,0,26); hexBox.Position=UDim2.new(0,0,0,0); RegisterTheme(hexBox,"TextColor3","Text"); hexBox.FontFace=FontMain; hexBox.TextSize=12; hexBox.Text=RGBtoHex(curColor); hexBox.Parent=Picker; Instance.new("UICorner",hexBox).CornerRadius=UDim.new(0,4)
                hexBox.FocusLost:Connect(function()
                    local nc=HexToRGB(hexBox.Text)
                    if nc then curColor=nc; Trigger.BackgroundColor3=nc; Library.Flags[f]={Color=curColor,Transparency=curAlpha}; pcall(cb,curColor,curAlpha) else hexBox.Text=RGBtoHex(curColor) end
                end)
                Trigger.MouseButton1Click:Connect(function()
                    expanded=not expanded
                    if expanded then Picker.Visible=true end
                    Tween(Main2,{Size=UDim2.new(1,0,0,expanded and 110 or 40)})
                    if not expanded then task.delay(0.22,function() if not expanded then Picker.Visible=false end end) end
                end)
                Library.Elements[f]={Set=function(t2) if type(t2)=="table" then curColor=t2.Color or curColor; curAlpha=t2.Transparency or curAlpha; Trigger.BackgroundColor3=curColor; hexBox.Text=RGBtoHex(curColor); Library.Flags[f]={Color=curColor,Transparency=curAlpha} end end}
            end

            function Elems:Section(text, side)
                local parent = col(side)
                local SF = RegisterTheme(Instance.new("Frame"),"BackgroundColor3","Element"); SF.Size=UDim2.new(1,0,0,36); SF.ClipsDescendants=true; SF.Parent=parent; Instance.new("UICorner",SF).CornerRadius=UDim.new(0,6)
                local HB=Instance.new("TextButton"); HB.Size=UDim2.new(1,0,0,36); HB.BackgroundTransparency=1; HB.Text=""; HB.Parent=SF
                local HT=RegisterTheme(Instance.new("TextLabel"),"TextColor3","Text"); HT.Text=text; HT.Size=UDim2.new(1,-30,0,36); HT.Position=UDim2.new(0,10,0,0); HT.BackgroundTransparency=1; HT.FontFace=FontBold; HT.TextSize=13; HT.TextXAlignment=Enum.TextXAlignment.Left; HT.Parent=HB
                local Chev=RegisterTheme(Instance.new("ImageLabel"),"ImageColor3","TextDim"); Chev.Size=UDim2.new(0,16,0,16); Chev.Position=UDim2.new(1,-26,0.5,-8); Chev.BackgroundTransparency=1; Chev.Image=Icons["chevron"] or ""; Chev.Parent=HB
                local CF=Instance.new("Frame"); CF.Size=UDim2.new(1,0,0,0); CF.Position=UDim2.new(0,0,0,36); CF.BackgroundTransparency=1; CF.AutomaticSize=Enum.AutomaticSize.Y; CF.Parent=SF
                do local P=Instance.new("UIPadding"); P.PaddingTop=UDim.new(0,5); P.PaddingBottom=UDim.new(0,10); P.PaddingLeft=UDim.new(0,5); P.PaddingRight=UDim.new(0,5); P.Parent=CF end
                Instance.new("UIListLayout",CF).Padding=UDim.new(0,5)
                local sExp=false
                HB.MouseButton1Click:Connect(function() sExp=not sExp; Tween(Chev,{Rotation=sExp and 180 or 0}); if sExp then SF.AutomaticSize=Enum.AutomaticSize.Y else SF.AutomaticSize=Enum.AutomaticSize.None; Tween(SF,{Size=UDim2.new(1,0,0,36)}) end end)
                -- Return sub-element builder using same generators but different parent
                local SE = {}
                function SE:Label(t2) Elems.Label({},t2,nil); end -- simplified
                -- For section elements, they need to use CF as parent instead of col()
                -- We create wrapper functions:
                function SE:Button(t2, d2, cb2) local B2=CreateBase(CF,t2,d2,35); local Btn=Instance.new("TextButton"); Btn.Size=UDim2.new(1,0,1,0); Btn.BackgroundTransparency=1; Btn.Text=""; Btn.Parent=B2; Btn.MouseButton1Up:Connect(function() pcall(cb2) end) end
                function SE:Toggle(t2,f2,d2,tip2,cb2) 
                    local st2=false; Library.Flags[f2]=st2
                    local B2=CreateBase(CF,t2,tip2,35)
                    local SBg2=RegisterTheme(Instance.new("Frame"),"BackgroundColor3","Background"); SBg2.Size=UDim2.new(0,36,0,20); SBg2.Position=UDim2.new(1,-46,0,8); SBg2.Parent=B2; Instance.new("UICorner",SBg2).CornerRadius=UDim.new(1,0)
                    local Cir2=RegisterTheme(Instance.new("Frame"),"BackgroundColor3","TextDim"); Cir2.Size=UDim2.new(0,16,0,16); Cir2.Position=UDim2.new(0,2,0.5,-8); Cir2.Parent=SBg2; Instance.new("UICorner",Cir2).CornerRadius=UDim.new(1,0)
                    local Click2=Instance.new("TextButton"); Click2.Size=UDim2.new(1,0,1,0); Click2.BackgroundTransparency=1; Click2.Text=""; Click2.Parent=B2
                    local function Set2(b) st2=b; Library.Flags[f2]=st2; Tween(Cir2,{Position=UDim2.new(st2 and 1 or 0,st2 and -18 or 2,0.5,-8),BackgroundColor3=st2 and Theme.Text or Theme.TextDim}); Tween(SBg2,{BackgroundColor3=st2 and Theme.Accent1 or Theme.Background}); pcall(cb2,st2) end
                    Click2.MouseButton1Click:Connect(function() Set2(not st2) end)
                    if d2 then Set2(true) end; Library.Elements[f2]={Set=Set2}
                end
                function SE:Slider(t2,f2,mn,mx,df,cb2,d2) Elems.Slider({},t2,f2,mn,mx,df,"Left",cb2,d2) end
                return SE
            end

            return Elems
        end

        return TabObj
    end

    return WinObj
end

function Library:ConfigSystem(Window)
    local S = Window:Tab("Settings", "settings")
    local Cfg = S:Page("Configs", "folder")
    local ThemePage = S:Page("Themes", "paint-bucket")
    local selConfig = ""
    local function RC2() local c=Library:GetConfigs(); if Library.Elements["ConfigList"] then Library.Elements["ConfigList"].Refresh(c) end end
    Cfg:Dropdown("Available Configs", "ConfigList", Library:GetConfigs(), "Left", function(v) selConfig=v end)
    Cfg:TextBox("Config Name", "ConfigName", "", "Left", function(v) selConfig=v end)
    Cfg:Button("Save", "Save config", "Left", function() Library:SaveConfig(selConfig); RC2() end)
    Cfg:Button("Load", "Load config", "Left", function() Library:LoadConfig(selConfig) end)
    Cfg:Button("Delete", "Delete config", "Right", function() Library:DeleteConfig(selConfig); RC2() end)
    Cfg:Button("Refresh", "Reload list", "Right", function() RC2() end)
    local presets={}; for k in pairs(ThemePresets) do table.insert(presets,k) end; table.sort(presets)
    ThemePage:Dropdown("Theme Presets", "ThemePreset", presets, "Left", function(v) UpdateTheme(v) end)
end

return Library
