--[[

    Milenium Library
    -> Made by @antiiua
    -> Liquid Glass controls, travelling tab lenses and rounded section cards
    -> Matched glass contours, compact switches and titled settings popovers
    -> Fade popover edges, reflections, shadows and blur with their content
    -> Match sidebar avatar insets and keep the glass tint on secondary CoreGui roots
    -> Maximize within the Roblox safe area without reserving the top bar twice
    -> Place notifications 8px below the top bar and keep window controls clear
    -> Glass menus, date and time wheels, action buttons and stacked notifications
    -> Compact window controls, adaptive navigation and Lucide icons across themes
    -> Keep the window visible while applying defaults and loading saved settings
]]

--[[
    Motion and control geometry adapted from Liquid Glass UI
    https://github.com/bilalgursen/liquid-glass (MIT)
    Copyright (c) 2026 Bilal Abdullah Gürşen
    Wave timing and palette from Distortion Waves (libraries.dev/waves)
    Copyright (c) 2026 Jakub Antalik

    Permission is hereby granted, free of charge, to any person obtaining a copy
    of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction, including without limitation the rights
    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    copies of the Software, and to permit persons to whom the Software is
    furnished to do so, subject to the following conditions:

    The above copyright notice and this permission notice shall be included in all
    copies or substantial portions of the Software.

    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
    SOFTWARE.
]]

-- Variables 
local cloneref = cloneref or function(ref)
    if not getreg then return ref end
    local InstanceList
    local a = Instance.new("Part")
    for _, c in pairs(getreg()) do
        if type(c) == "table" and #c then
            if rawget(c, "__mode") == "kvs" then
                for d, e in pairs(c) do
                    if e == a then
                        InstanceList = c
                        break
                    end
                end
            end
        end
    end
    local f = {}
    function f.invalidate(g)
        if not InstanceList then
            return
        end
        for b, c in pairs(InstanceList) do
            if c == g then
                InstanceList[b] = nil
                return g
            end
        end
    end
    return f.invalidate
end
local uis = game:GetService("UserInputService") 
local players = cloneref(game:GetService("Players")) 
local ws = cloneref(game:GetService("Workspace"))
local rs = cloneref(game:GetService("ReplicatedStorage"))
local http_service = game:GetService("HttpService")
local gui_service = game:GetService("GuiService")
local lighting = game:GetService("Lighting")
local run = game:GetService("RunService")
local stats = game:GetService("Stats")
local debris = game:GetService("Debris")
local tween_service = game:GetService("TweenService")
local sound_service = game:GetService("SoundService")

local vec2 = Vector2.new
local vec3 = Vector3.new
local dim2 = UDim2.new
local dim = UDim.new 
local rect = Rect.new
local cfr = CFrame.new
local empty_cfr = cfr()
local point_object_space = empty_cfr.PointToObjectSpace
local angle = CFrame.Angles
local dim_offset = UDim2.fromOffset

local color = Color3.new
local rgb = Color3.fromRGB
local hex = Color3.fromHex
local hsv = Color3.fromHSV
local rgbseq = ColorSequence.new
local rgbkey = ColorSequenceKeypoint.new
local numseq = NumberSequence.new
local numkey = NumberSequenceKeypoint.new

local camera = ws.CurrentCamera
local lp = players.LocalPlayer 
local gui_offset = gui_service:GetGuiInset().Y

local max = math.max 
local floor = math.floor 
local min = math.min 
local abs = math.abs 
local noise = math.noise
local rad = math.rad 
local random = math.random 
local pow = math.pow 
local sin = math.sin 
local pi = math.pi 
local tan = math.tan 
local atan2 = math.atan2 
local clamp = math.clamp 

local insert = table.insert 
local find = table.find 
local remove = table.remove
local concat = table.concat
-- 

-- Library init
getgenv().library = {
    directory = "milenium",
    game_id = tostring(game.PlaceId),
    folders = {
        "/fonts",
        "/configs",
        "/configs/" .. tostring(game.PlaceId),
    },
    flags = {},
    config_flags = {},
    connections = {},   
    notifications = {notifs = {}},
    current_open = nil,
    open_popups = {},
    auto_load = true,
}

local theme_colors = {
    ["Raycast Dark"] = {
        window = hex("101010"),
        sidebar = hex("151515"),
        window_border = hex("2D2D2D"),
        card = hex("181818"),
        surface = hex("1F1F1F"),
        raised = hex("232323"),
        border = hex("353535"),
        line = hex("2C2C2C"),
        selected_tab = hex("272727"),
        text = hex("FEFEFE"),
        heading_text = hex("FEFEFE"),
        brand_text = hex("FEFEFE"),
        profile_text = hex("FEFEFE"),
        profile_handle = hex("A3A3A3"),
        nav_text = hex("A3A3A3"),
        selected_nav_text = hex("FEFEFE"),
        muted = hex("A3A3A3"),
        description = hex("A3A3A3"),
        search_placeholder = hex("929292"),
        search_icon = hex("B9B9B9"),
        switch_on = hex("FF6363"),
        switch_off = hex("656565"),
        knob_off = hex("DCDCDC"),
        checkbox_off = hex("686868"),
        slider_track = hex("464646"),
        slider_fill = hex("FF6363"),
        slider_thumb = hex("FEFEFE"),
        slider_value = hex("B9B9B9"),
        accent = hex("FF6363"),
        on_accent = hex("101010"),
        shadow = hex("000000"),
        control_divider = hex("1F222C"),
        list_hover = hex("C8C8C8"),
        confirm_text = hex("FF3C3C"),
        logo_material = Enum.Material.Neon,
    },
    ["ChatGPT Dark"] = {
        window = hex("212121"),
        sidebar = hex("171717"),
        window_border = hex("454545"),
        card = hex("2A2A2A"),
        surface = hex("303030"),
        raised = hex("383838"),
        border = hex("505050"),
        line = hex("404040"),
        selected_tab = hex("414141"),
        text = hex("F1F1F1"),
        heading_text = hex("FFFFFF"),
        brand_text = hex("F5F5F5"),
        profile_text = hex("F1F1F1"),
        profile_handle = hex("BABABA"),
        nav_text = hex("BDBDBD"),
        selected_nav_text = hex("FFFFFF"),
        muted = hex("BABABA"),
        description = hex("B8B8B8"),
        search_placeholder = hex("ABABAB"),
        search_icon = hex("C9C9C9"),
        switch_on = hex("ECECEC"),
        switch_off = hex("707070"),
        knob_off = hex("E8E8E8"),
        checkbox_off = hex("777777"),
        slider_track = hex("797979"),
        slider_fill = hex("E2E2E2"),
        slider_thumb = hex("FFFFFF"),
        slider_value = hex("D1D1D1"),
        accent = hex("ECECEC"),
        on_accent = hex("171717"),
        shadow = hex("000000"),
        control_divider = hex("565656"),
        list_hover = hex("DDDDDD"),
        confirm_text = hex("FFB2AB"),
        logo_material = Enum.Material.Neon,
    },
    ["ChatGPT Light"] = {
        window = hex("FFFFFF"),
        sidebar = hex("F7F7F7"),
        window_border = hex("DADADA"),
        card = hex("F3F3F3"),
        surface = hex("FDFDFD"),
        raised = hex("E6E6E6"),
        border = hex("D1D1D1"),
        line = hex("DADADA"),
        selected_tab = hex("DEDEDE"),
        text = hex("222222"),
        heading_text = hex("141414"),
        brand_text = hex("161616"),
        profile_text = hex("222222"),
        profile_handle = hex("5D5D5D"),
        nav_text = hex("555555"),
        selected_nav_text = hex("141414"),
        muted = hex("585858"),
        description = hex("616161"),
        search_placeholder = hex("626262"),
        search_icon = hex("525252"),
        switch_on = hex("202020"),
        switch_off = hex("8B8B8B"),
        knob_off = hex("202020"),
        checkbox_off = hex("919191"),
        slider_track = hex("8B8B8B"),
        slider_fill = hex("262626"),
        slider_thumb = hex("101010"),
        slider_value = hex("444444"),
        accent = hex("202020"),
        on_accent = hex("FFFFFF"),
        shadow = hex("777777"),
        control_divider = hex("C1C1C1"),
        list_hover = hex("333333"),
        confirm_text = hex("A91C25"),
        logo_material = Enum.Material.SmoothPlastic,
    },
    ["VS Code Dark"] = {
        window = hex("1F1F1F"),
        sidebar = hex("181818"),
        window_border = hex("3B3C40"),
        card = hex("26272A"),
        surface = hex("2C2E32"),
        raised = hex("35373C"),
        border = hex("494D53"),
        line = hex("3B3E43"),
        selected_tab = hex("233F58"),
        text = hex("E3E5E8"),
        heading_text = hex("FFFFFF"),
        brand_text = hex("F0F1F3"),
        profile_text = hex("E3E5E8"),
        profile_handle = hex("AEB4BD"),
        nav_text = hex("B5BBC4"),
        selected_nav_text = hex("E3F2FF"),
        muted = hex("B4BAC3"),
        description = hex("AFB5BF"),
        search_placeholder = hex("A8AFBA"),
        search_icon = hex("CDD2DB"),
        switch_on = hex("158BE0"),
        switch_off = hex("687480"),
        knob_off = hex("F5F7FA"),
        checkbox_off = hex("687480"),
        slider_track = hex("4E5A67"),
        slider_fill = hex("55B6FF"),
        slider_thumb = hex("FFFFFF"),
        slider_value = hex("C6E5FF"),
        accent = hex("106EBA"),
        accent_ink = hex("55B6FF"),
        on_accent = hex("FFFFFF"),
        shadow = hex("000000"),
        control_divider = hex("50555C"),
        list_hover = hex("ADD9FF"),
        confirm_text = hex("FFB3AB"),
        logo_material = Enum.Material.Neon,
    },
    ["VS Code Light"] = {
        window = hex("FFFFFF"),
        sidebar = hex("F6F7F9"),
        window_border = hex("CAD0D7"),
        card = hex("F0F3F6"),
        surface = hex("FCFDFF"),
        raised = hex("E1E7EE"),
        border = hex("C5CFDA"),
        line = hex("D4DAE2"),
        selected_tab = hex("D4E7FA"),
        text = hex("303640"),
        heading_text = hex("1D232B"),
        brand_text = hex("1D232B"),
        profile_text = hex("303640"),
        profile_handle = hex("58616C"),
        nav_text = hex("525C68"),
        selected_nav_text = hex("004F9E"),
        muted = hex("505D6B"),
        description = hex("576372"),
        search_placeholder = hex("56626F"),
        search_icon = hex("4C5969"),
        switch_on = hex("005FB8"),
        switch_off = hex("838FA1"),
        knob_off = hex("FFFFFF"),
        checkbox_off = hex("8490A1"),
        slider_track = hex("ACB7C3"),
        slider_fill = hex("0056A8"),
        slider_thumb = hex("004B92"),
        slider_value = hex("224A70"),
        accent = hex("005FB8"),
        on_accent = hex("FFFFFF"),
        shadow = hex("687584"),
        control_divider = hex("B8C1CE"),
        list_hover = hex("004F9E"),
        confirm_text = hex("9E1E25"),
        logo_material = Enum.Material.SmoothPlastic,
    },
    ["IpadOS"] = {
        window = hex("E6E9F0"),
        sidebar = hex("E8ECF3"),
        window_border = hex("FDFEFF"),
        card = hex("FFFFFF"),
        surface = hex("F9FAFC"),
        raised = hex("E2E5EB"),
        border = hex("DBE2EC"),
        line = hex("E3E9F0"),
        selected_tab = hex("F9FAFC"),
        text = hex("1D1D1F"),
        heading_text = hex("20232A"),
        brand_text = hex("191F28"),
        profile_text = hex("253144"),
        profile_handle = hex("55647B"),
        nav_text = hex("3D4A5B"),
        selected_nav_text = hex("1458BB"),
        muted = hex("596878"),
        description = hex("5F6D7E"),
        search_placeholder = hex("596980"),
        search_icon = hex("5A6B82"),
        switch_on = hex("2486F4"),
        switch_off = hex("B4B9C2"),
        knob_off = hex("FFFFFF"),
        checkbox_off = hex("A5ADBA"),
        slider_track = hex("C6C5C9"),
        slider_fill = hex("3291FF"),
        slider_thumb = hex("FFFFFF"),
        slider_value = hex("1857BE"),
        accent = hex("1C70D9"),
        accent_ink = hex("175FC2"),
        on_accent = hex("FFFFFF"),
        shadow = hex("465C7C"),
        control_divider = hex("E3E9F0"),
        list_hover = hex("174FB3"),
        confirm_text = hex("BC303D"),
        logo_material = Enum.Material.SmoothPlastic,
    },
}

-- Small foreground marks may need more contrast than a filled action with white text.
for name, theme in pairs(theme_colors) do
    theme.accent_ink = theme.accent_ink or theme.accent
    theme.settings_surface = name == "ChatGPT Dark" and theme.window or theme.surface
end

local theme_names = {"Raycast Dark", "ChatGPT Dark", "ChatGPT Light", "VS Code Dark", "VS Code Light", "IpadOS"}
local active_theme = "IpadOS"
local ipad = {styles = {}}
local liquid = {material = "Hybrid", surfaces = {}, panelFades = {}, active = {}, grabs = {}}
liquid.searchNames = setmetatable({}, {__mode = "k"})
liquid.gears = setmetatable({}, {__mode = "k"})
function ipad.bind(object, render)
    ipad.styles[object] = render
    object.Destroying:Once(function() ipad.styles[object] = nil end)
    if active_theme == "IpadOS" then render(true) end
end
local colors = theme_colors[active_theme]
local palette, accent_palette = {}, {}
-- Roblox can collect an Instance's Luau handle while its UI is still parented.
local tracked_colors = {}
for role in pairs(colors) do
    palette[role] = {role = role}
    accent_palette[role] = {role = role, custom_accent = true}
end

local themes = {
    preset = {accent = colors.accent},
    utility = {
        accent = {BackgroundColor3 = {}, TextColor3 = {}, ImageColor3 = {}, ScrollBarImageColor3 = {}},
    },
}

local function is_palette_color(value)
    return type(value) == "table" and (palette[value.role] == value or accent_palette[value.role] == value)
end

local function palette_color(token)
    if token.custom_accent and themes.preset.accent ~= colors.accent then
        return themes.preset.accent
    end
    return colors[token.role]
end

local function accent_color(default)
    return accent_palette[default and default.role or "accent"]
end

local function resolve_ui_property(object, property, value)
    local record = tracked_colors[object]
    local roles = record and record.properties
    local previous = roles and roles[property]
    if previous and previous.tween then previous.tween:Cancel() end
    if is_palette_color(value) then
        if not roles then
            roles = {}
            tracked_colors[object] = {
                properties = roles,
                destroy_connection = object.Destroying:Once(function()
                    tracked_colors[object] = nil
                end),
            }
        end
        local entry = {token = value}
        roles[property] = entry
        return palette_color(value), entry
    end
    if roles then roles[property] = nil end
    return value
end

local function set_ui_property(object, property, value)
    object[property] = resolve_ui_property(object, property, value)
end

local function refresh_palette(accent_only)
    for object, record in pairs(tracked_colors) do
        for property, entry in pairs(record.properties) do
            if not accent_only or entry.token.custom_accent then
                if entry.tween then
                    entry.tween:Cancel()
                    entry.tween = nil
                end
                object[property] = palette_color(entry.token)
            end
        end
    end
end

local function select_theme(name)
    local next_colors = theme_colors[name]
    if not next_colors or active_theme == name then return end
    if liquid.stop_sweep then liquid.stop_sweep() end
    local was_ipad = active_theme == "IpadOS"
    active_theme, colors = name, next_colors
    library:update_theme("accent", colors.accent)
    refresh_palette()
    if was_ipad or name == "IpadOS" then
        for _, render in pairs(ipad.styles) do
            render(name == "IpadOS")
        end
    end
    liquid.refresh()
end

local keys = {
    [Enum.KeyCode.LeftShift] = "LS",
    [Enum.KeyCode.RightShift] = "RS",
    [Enum.KeyCode.LeftControl] = "LC",
    [Enum.KeyCode.RightControl] = "RC",
    [Enum.KeyCode.Insert] = "INS",
    [Enum.KeyCode.Backspace] = "BS",
    [Enum.KeyCode.Return] = "Ent",
    [Enum.KeyCode.LeftAlt] = "LA",
    [Enum.KeyCode.RightAlt] = "RA",
    [Enum.KeyCode.CapsLock] = "CAPS",
    [Enum.KeyCode.One] = "1",
    [Enum.KeyCode.Two] = "2",
    [Enum.KeyCode.Three] = "3",
    [Enum.KeyCode.Four] = "4",
    [Enum.KeyCode.Five] = "5",
    [Enum.KeyCode.Six] = "6",
    [Enum.KeyCode.Seven] = "7",
    [Enum.KeyCode.Eight] = "8",
    [Enum.KeyCode.Nine] = "9",
    [Enum.KeyCode.Zero] = "0",
    [Enum.KeyCode.KeypadOne] = "Num1",
    [Enum.KeyCode.KeypadTwo] = "Num2",
    [Enum.KeyCode.KeypadThree] = "Num3",
    [Enum.KeyCode.KeypadFour] = "Num4",
    [Enum.KeyCode.KeypadFive] = "Num5",
    [Enum.KeyCode.KeypadSix] = "Num6",
    [Enum.KeyCode.KeypadSeven] = "Num7",
    [Enum.KeyCode.KeypadEight] = "Num8",
    [Enum.KeyCode.KeypadNine] = "Num9",
    [Enum.KeyCode.KeypadZero] = "Num0",
    [Enum.KeyCode.Minus] = "-",
    [Enum.KeyCode.Equals] = "=",
    [Enum.KeyCode.Tilde] = "~",
    [Enum.KeyCode.LeftBracket] = "[",
    [Enum.KeyCode.RightBracket] = "]",
    [Enum.KeyCode.RightParenthesis] = ")",
    [Enum.KeyCode.LeftParenthesis] = "(",
    [Enum.KeyCode.Semicolon] = ",",
    [Enum.KeyCode.Quote] = "'",
    [Enum.KeyCode.BackSlash] = "\\",
    [Enum.KeyCode.Comma] = ",",
    [Enum.KeyCode.Period] = ".",
    [Enum.KeyCode.Slash] = "/",
    [Enum.KeyCode.Asterisk] = "*",
    [Enum.KeyCode.Plus] = "+",
    [Enum.KeyCode.Period] = ".",
    [Enum.KeyCode.Backquote] = "`",
    [Enum.UserInputType.MouseButton1] = "MB1",
    [Enum.UserInputType.MouseButton2] = "MB2",
    [Enum.UserInputType.MouseButton3] = "MB3",
    [Enum.KeyCode.Escape] = "ESC",
    [Enum.KeyCode.Space] = "SPC",
}
    
library.__index = library

for _, path in next, library.folders do 
    if makefolder then pcall(makefolder, library.directory .. path) end
end

local flags = library.flags 
local config_flags = library.config_flags
local notifications = library.notifications
local notification_controls
local toggle_preferences = {}
local section_scopes = setmetatable({}, {__mode = "k"})
local control_order = setmetatable({}, {__mode = "k"})
local menu_screens = setmetatable({}, {__mode = "k"})
local window_inputs = setmetatable({}, {__mode = "k"})
local paused_layouts = setmetatable({}, {__mode = "k"})
-- Shared dimensions are in logical pixels. A touch target can outgrow its artwork.
local ui = {
    -- Use even TextSize steps for Inter, including compact controls and CJK labels.
    type = {
        title = 20, heading = 18, tab = 16, body = 16, detail = 14, caption = 12,
    },
    space = {xs = 4, sm = 8, md = 12, lg = 16, xl = 24, gutter = 12},
    radius = {window = 22, card = 18, popover = 18, field = 12, selection = 10, key = 10, check = 6},
    -- Joined controls use a semicircular end at every height.
    pill = dim(0.5, 0),
    fieldInset = 14,
    row = uis.TouchEnabled and 48 or 36,
    field = uis.TouchEnabled and 46 or 36,
    settings = {minWidth = 264, maxWidth = 400, inset = uis.TouchEnabled and 16 or 14},
    search = {height = uis.TouchEnabled and 44 or 36, inset = 38},
    menu = {minWidth = 182, maxShare = 0.66, row = uis.TouchEnabled and 44 or 36, inset = 43, edge = 8, line = 1.275},
    tab = {height = uis.TouchEnabled and 48 or 42, padding = 13, indicator = 30, overflow = uis.TouchEnabled and 38 or 30},
    navigation = {inset = 12, icon = 16, leading = 44, row = uis.TouchEnabled and 46 or 36, hit = 44, pill = 32},
    hit = uis.TouchEnabled and 44 or 34,
    switch = {width = 44, height = 22, touchWidth = 52, knobWidth = 24, inset = 2},
    rail = 8,
    thumb = 32,
    windowButtons = {
        pitch = uis.TouchEnabled and 44 or 32, compactPitch = 30, height = uis.TouchEnabled and 44 or 36,
        inset = uis.TouchEnabled and 10 or 16, surfacePad = uis.TouchEnabled and 6 or 0,
        compactEdge = 20,
    },
    compactAt = 676,
    pairAt = uis.TouchEnabled and 564 or 528,
    reduce = false,
}
-- Pixel-paired dimensions keep a centred control on the same raster as
-- its even-height rail, including on odd-width resizable windows.
function ui.even(pixels)
    return max(2, 2 * math.round(pixels * 0.5))
end
pcall(function()
    ui.reduce = gui_service.ReducedMotionEnabled
end)
    -- Popovers may project halfway into the gutter without touching the next card.
    ui.settings.edge = ui.settings.inset + floor(ui.space.gutter / 2)
local menu_corner_radius = ui.radius.window

local function defer_window_layout(screen, refresh)
    local pending = paused_layouts[screen]
    if not pending then return false end
    pending[refresh] = true
    return true
end
local section_keybinds = {}
local section_key_capture
local section_key_connection
local menu_shortcut

local function finish_section_key_capture()
    local binding = section_key_capture
    if binding then
        section_key_capture = nil
        binding.refresh()
    end
end

local function find_section(object)
    while object do
        local scope = section_scopes[object]
        if scope then return scope end
        object = object.Parent
    end
end

local text_service = game:GetService("TextService")
local function measure_text(text, font, size, width)
    local params = Instance.new("GetTextBoundsParams")
    params.Text = text
    params.Font = font
    params.Size = size
    params.Width = width
    local ok, bounds = pcall(text_service.GetTextBoundsAsync, text_service, params)
    params:Destroy()
    if ok then return bounds end
end

local fonts = {
    small = Font.fromEnum(Enum.Font.GothamMedium),
    font = Font.fromEnum(Enum.Font.GothamBold),
}; do
    function Register_Font(Name, Weight, Style, Asset)
        if not isfile(Asset.Id) then
            writefile(Asset.Id, Asset.Font)
        end

        if isfile(Name .. ".font") then
            delfile(Name .. ".font")
        end

        local Data = {
            name = Name,
            faces = {
                {
                    name = "Normal",
                    weight = Weight,
                    style = Style,
                    assetId = getcustomasset(Asset.Id),
                },
            },
        }

        writefile(Name .. ".font", http_service:JSONEncode(Data))

        return getcustomasset(Name .. ".font");
    end
    
    local inter_id = 12187365364
    local medium = Font.fromId(inter_id, Enum.FontWeight.Medium)
    local semibold = Font.fromId(inter_id, Enum.FontWeight.SemiBold)
    local medium_bounds = measure_text("Inter", medium, 14, 200)
    local semibold_bounds = medium_bounds and measure_text("Inter", semibold, 14, 200)
    if medium_bounds and medium_bounds.X > 0 and semibold_bounds and semibold_bounds.X > 0 then
        fonts.small, fonts.font = medium, semibold
        local bold = Font.fromId(inter_id, Enum.FontWeight.Bold)
        local normal = Font.fromId(inter_id, Enum.FontWeight.Regular)
        if measure_text("Inter", bold, ui.type.title, 200) then fonts.bold = bold end
        if measure_text("Inter", normal, ui.type.body, 200) then fonts.regular = normal end
    end
end
fonts.bold = fonts.bold or fonts.font
fonts.regular = fonts.regular or Font.fromEnum(Enum.Font.Gotham)

-- TextService already includes Roblox's preferred text size. Re-measure rather than
-- multiplying TextSize again. A single listener handles both active and cached pages.
ui.measurements = {}
function ui.on_text_change(owner, callback)
    ui.measurements[owner] = callback
    owner.Destroying:Once(function() ui.measurements[owner] = nil end)
end

function ui.width(text, font, size)
    local bounds = measure_text(text, font, size, 100000)
        or text_service:GetTextSize(text, size, Enum.Font.GothamBold, vec2(100000, 10000))
    return math.ceil(bounds.X)
end

-- Roblox may report a single automatic line just after a lane changes width.
-- Measure again only when a label changes or has to break onto multiple lines.
function ui.text_size(text, size)
    return text:find("[\234-\237][\128-\191][\128-\191]") and size + 2 or size
end

function ui.wrap(label, size)
    local screen = library.items
    local last_text, last_width, natural, revision
    label.TextWrapped, label.AutomaticSize = true, Enum.AutomaticSize.None
    local function fit()
        if not label.Parent or defer_window_layout(screen, fit) then return end
        local width, text = floor(label.AbsoluteSize.X), label.Text
        if width < 8 or (width == last_width and text == last_text) then return end
        if text ~= last_text then natural = nil end
        last_width, last_text = width, text
        local token = {}
        revision = token
        local font_size = ui.text_size(text, size)
        label.TextSize = font_size
        local function bounds(w)
            return measure_text(text, label.FontFace, font_size, w)
                or text_service:GetTextSize(text, font_size, Enum.Font.GothamMedium, vec2(w, 10000))
        end
        local intrinsic = natural or bounds(100000)
        if revision ~= token then return end
        natural = intrinsic
        local measured = intrinsic.X <= width and intrinsic or bounds(max(1, width - 1))
        if revision ~= token or not label.Parent then return end
        local x = label.Size.X
        label.Size = dim2(x.Scale, x.Offset, 0, math.ceil(measured.Y))
    end
    label:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
    label:GetPropertyChangedSignal("Text"):Connect(fit)
    ui.on_text_change(label, function()
        last_text, natural = nil, nil
        fit()
    end)
    task.defer(fit)
end
local function print_table(tbl, indent)
    indent = indent or 0
    local prefix = string.rep("  ", indent)
    for key, value in pairs(tbl) do
        local key_str = tostring(key)
        if type(value) == "table" then
            print(prefix .. key_str .. ":")
            print_table(value, indent + 1)
        else
            print(prefix .. key_str .. " = " .. tostring(value))
        end
    end
end
--

-- Library functions 
-- Misc functions
    local function tween_properties(obj, properties, info)
        if ui.reduce then
            for property, value in pairs(properties) do set_ui_property(obj, property, value) end
            return
        end
        local other = {}
        for property, value in pairs(properties) do
            local resolved, entry = resolve_ui_property(obj, property, value)
            if entry then
                entry.tween = tween_service:Create(obj, info, {[property] = resolved})
                entry.tween:Play()
            else
                other[property] = resolved
            end
        end
        if next(other) then tween_service:Create(obj, info, other):Play() end
    end

    function library:tween(obj, properties, easing_style, time)
        tween_properties(obj, properties, TweenInfo.new(time or 0.25, easing_style or Enum.EasingStyle.Quint, Enum.EasingDirection.InOut))
    end

    local function motion(obj, properties, duration)
        tween_properties(obj, properties, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
    end

    -- One frame listener for moving glass only. Retargeting keeps velocity, including
    -- when a second press interrupts a release. No hidden permanent per-control loops.
    function liquid.step(s, target, omega, damping, dt)
        local offset = s.x - target
        local decay = math.exp(-omega * min(1, damping) * dt)
        if damping >= 0.9995 then
            local slope = s.v + offset * omega
            s.x = target + (offset + dt * slope) * decay
            s.v = (s.v - omega * dt * slope) * decay
        else
            local freq = omega * math.sqrt(1 - damping * damping)
            local slope = (s.v + omega * damping * offset) / freq
            local co, si = math.cos(freq * dt), sin(freq * dt)
            local dx = decay * (offset * co + slope * si)
            s.x = target + dx
            s.v = freq * decay * (slope * co - offset * si) - omega * damping * dx
        end
        if abs(s.x - target) < 0.0005 * max(1, abs(target)) and abs(s.v) < 0.005 then
            s.x, s.v = target, 0
            return false
        end
        return true
    end

    function liquid.stop()
        if liquid.stop_sweep then liquid.stop_sweep() end
        for _, cancel in pairs(liquid.grabs) do cancel() end
        if liquid.frame then liquid.frame:Disconnect() liquid.frame = nil end
        table.clear(liquid.active)
        liquid.last_card = nil
        table.clear(liquid.surfaces)
        table.clear(liquid.panelFades)
        if liquid.images then
            for _, image in pairs(liquid.images) do image:Destroy() end
            liquid.images = nil
        end
    end

    function liquid.run(owner, key, step)
        local tasks = liquid.active[owner]
        if not tasks then
            tasks = {}
            liquid.active[owner] = tasks
        end
        tasks[key] = step
        if liquid.frame then return end
        liquid.frame = run.RenderStepped:Connect(function(dt)
            for object, list in pairs(liquid.active) do
                if object.Parent then
                    for slot, fn in pairs(list) do
                        local ok, again = pcall(fn, min(dt, 0.075), ui.reduce)
                        if not ok then warn("Millenium motion", slot, again) end
                        if (not ok or not again) and list[slot] == fn then list[slot] = nil end
                    end
                else
                    table.clear(list)
                end
                if not next(list) then liquid.active[object] = nil end
            end
            if not next(liquid.active) and liquid.frame then
                liquid.frame:Disconnect()
                liquid.frame = nil
            end
        end)
    end

    function liquid.spring(owner, key, start, paint)
        local s = {x = start, v = 0}
        return function(target, speed, damping, immediate, complete)
            if immediate or ui.reduce then
                local tasks = liquid.active[owner]
                if tasks then tasks[key] = nil end
                s.x, s.v = target, 0
                paint(target, 0)
                if complete then complete() end
                return
            end
            liquid.run(owner, key, function(dt, reduce)
                local moving = not reduce and liquid.step(s, target, speed, damping, dt)
                if reduce then s.x, s.v = target, 0 end
                paint(s.x, s.v)
                if not moving and complete then complete() end
                return moving
            end)
        end
    end

    -- Only listen globally for the duration of a pointer capture. The input that
    -- started a gesture owns it, including touch cancellation and focus loss.
    function liquid.capture(owner, input, move, finish)
        local mouse = input.UserInputType == Enum.UserInputType.MouseButton1
        if not mouse and input.UserInputType ~= Enum.UserInputType.Touch then return false end
        if liquid.grabs[owner] then return false end
        local wires = {}
        local function end_drag(cancelled, last)
            if not liquid.grabs[owner] then return end
            liquid.grabs[owner] = nil
            for _, conn in ipairs(wires) do conn:Disconnect() end
            if owner.Parent then finish(cancelled, last or input) end
        end
        local function cancel() end_drag(true) end
        liquid.grabs[owner] = cancel
        wires[1] = uis.InputChanged:Connect(function(next_input)
            if next_input == input or (mouse and next_input.UserInputType == Enum.UserInputType.MouseMovement) then
                move(next_input)
            end
        end)
        wires[2] = uis.InputEnded:Connect(function(last)
            if last == input or (mouse and last.UserInputType == input.UserInputType) then
                end_drag(last.UserInputState ~= Enum.UserInputState.End, last)
            end
        end)
        wires[3] = uis.WindowFocusReleased:Connect(cancel)
        wires[4] = owner.Destroying:Once(cancel)
        return true
    end

    function library:apply_acrylic(frame, transparency)
        return
    end

    function library:resizify(frame) 
        local screen = menu_screens[frame]
        local input_state = window_inputs[frame]
        local target = uis.TouchEnabled and 34 or 23
        local handle_inset, visual_inset = 2, 4
    local icon_size = menu_corner_radius - handle_inset - visual_inset
        local handle = library:create("TextButton", {
            Parent = frame, Name = "ResizeHandle", Text = "", AutoButtonColor = false,
            AnchorPoint = vec2(1, 1), Position = dim2(1, -handle_inset, 1, -handle_inset),
            Size = dim_offset(target, target), BackgroundTransparency = 1, ZIndex = 3,
        })
        local arc = library:create("Frame", {
            Parent = handle, Name = "Curve", BackgroundTransparency = 1,
            AnchorPoint = vec2(1, 1), Position = dim2(1, -visual_inset, 1, -visual_inset),
            Size = dim_offset(icon_size, icon_size),
        })
        local path = library:create("Path2D", {
            Parent = arc, Name = "Stroke", Color3 = palette.muted, Thickness = 4,
        })
    local center = 0
    local radius = icon_size
        -- Use a concentric quarter-circle with round caps matching its stroke.
        local tangent = math.round(radius * 4 / 3 * (math.sqrt(2) - 1))
        local start_point, end_point = dim_offset(center, center + radius), dim_offset(center + radius, center)
        path:SetControlPoints({
            Path2DControlPoint.new(start_point, dim2(), dim_offset(tangent, 0)),
            Path2DControlPoint.new(end_point, dim_offset(0, tangent), dim2()),
        })
        for _, point in ipairs({start_point, end_point}) do
            local cap = library:create("Frame", {
                Parent = arc, Name = "RoundEnd", AnchorPoint = vec2(0.5, 0.5),
                Position = point, Size = dim_offset(path.Thickness, path.Thickness),
                BackgroundColor3 = palette.muted, BorderSizePixel = 0,
            })
            library:create("UICorner", {Parent = cap, CornerRadius = ui.pill})
        end

        local pointer, start_size, start, resize_tween
        local original_size = frame.Size
        if input_state then
            input_state.resize_handle = handle
            input_state.stop_resize = function()
                pointer = nil
                if resize_tween then resize_tween:Cancel() end
            end
        end

        handle.InputBegan:Connect(function(input)
            if pointer or (input_state and not input_state.can_move()) then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                pointer = input
                start = input.Position
                start_size = frame.Size
            end
        end)

        library:connection(uis.InputEnded, function(input)
            if pointer and (input == pointer or (input.UserInputType == Enum.UserInputType.MouseButton1
                and pointer.UserInputType == input.UserInputType)) then
                pointer = nil
            end
        end)

        library:connection(uis.InputChanged, function(input)
            if pointer and ((input.UserInputType == Enum.UserInputType.MouseMovement and pointer.UserInputType == Enum.UserInputType.MouseButton1)
                or (input.UserInputType == Enum.UserInputType.Touch and input == pointer)) then
                local bounds = screen and screen.AbsoluteSize or camera.ViewportSize
                local viewport_x, viewport_y = bounds.X, bounds.Y
                if screen then
                    local center = frame.AbsolutePosition - screen.AbsolutePosition + frame.AbsoluteSize * 0.5
                    viewport_x = 2 * min(center.X, bounds.X - center.X)
                    viewport_y = 2 * min(center.Y, bounds.Y - center.Y)
                    viewport_x = max(frame.AbsoluteSize.X, viewport_x)
                    viewport_y = max(frame.AbsoluteSize.Y, viewport_y)
                end

                local compact_resize = uis.TouchEnabled or screen ~= nil
                local min_width = compact_resize and min(original_size.X.Offset, 340) or original_size.X.Offset
                local min_height = compact_resize and min(original_size.Y.Offset, 320) or original_size.Y.Offset
                local current_size = dim2(
                    start_size.X.Scale,
                    math.clamp(
                        start_size.X.Offset + (input.Position.X - start.X),
                        min(min_width, viewport_x),
                        viewport_x
                    ),
                    start_size.Y.Scale,
                    math.clamp(
                        start_size.Y.Offset + (input.Position.Y - start.Y),
                        min(min_height, viewport_y),
                        viewport_y
                    )
                )

                if resize_tween then resize_tween:Cancel() end
                resize_tween = tween_service:Create(frame, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {Size = current_size})
                resize_tween:Play()
            end
        end)
        return handle
    end

    function fag(tbl)
        local Size = 0
        
        for _ in tbl do
            Size = Size + 1
        end
    
        return Size
    end
    
    function library:next_flag()
        local index = fag(library.flags) + 1
        for _, name in ipairs({"config_name_list", "config_name_text", "menu_theme", "menu_toggle_key", "menu_toggle_enabled"}) do
            if library.flags[name] ~= nil then index -= 1 end
        end
        local str = string.format("flagnumber%s", index)
        
        return str;
    end 

    function library:mouse_in_frame(uiobject)
        local mouse = uis:GetMouseLocation()
        local y_cond = uiobject.AbsolutePosition.Y <= mouse.Y and mouse.Y <= uiobject.AbsolutePosition.Y + uiobject.AbsoluteSize.Y
        local x_cond = uiobject.AbsolutePosition.X <= mouse.X and mouse.X <= uiobject.AbsolutePosition.X + uiobject.AbsoluteSize.X

        return (y_cond and x_cond)
    end

    function library:draggify(frame)
        local screen = menu_screens[frame]
        local input_state = window_inputs[frame]
        local dragging = false
        local drag_start = nil
        local frame_start = nil
        local input_object = nil
        local position, target, pending_input
        local following

        local function stop_following()
            if following then following:Disconnect() end
            following = nil
        end

        frame.Destroying:Once(stop_following)
        if input_state then
            input_state.stop_drag = function()
                dragging, target, input_object, pending_input = false, nil, nil, nil
                stop_following()
            end
        end
        if screen then
            library:connection(screen:GetPropertyChangedSignal("AbsoluteSize"), function()
                dragging, target, input_object, pending_input = false, nil, nil, nil
                stop_following()
            end)
        end

        frame.InputBegan:Connect(function(input)
            if dragging or (input_state and not input_state.can_drag(input.Position)) then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                drag_start = vec2(input.Position.X, input.Position.Y)
                local origin = screen and screen.AbsolutePosition or vec2(0, -gui_offset)
                frame_start = frame.AbsolutePosition - origin
                    + vec2(frame.AbsoluteSize.X * frame.AnchorPoint.X, frame.AbsoluteSize.Y * frame.AnchorPoint.Y)
                stop_following()
                position, target, pending_input = frame_start, nil, nil
                input_object = input
            end
        end)

        library:connection(uis.InputEnded, function(input)
            if input_object and (input == input_object
                or (input.UserInputType == Enum.UserInputType.MouseButton1 and input_object.UserInputType == input.UserInputType)) then
                dragging = false
                input_object = nil
            end
        end)

        local function follow_cursor(dt)
            if pending_input then
                local viewport = screen and screen.AbsoluteSize or camera.ViewportSize
                local size, anchor = frame.AbsoluteSize, frame.AnchorPoint
                local half_width, half_height = size.X * anchor.X, size.Y * anchor.Y
                local x = frame_start.X + pending_input.X - drag_start.X
                local y = frame_start.Y + pending_input.Y - drag_start.Y
                pending_input = nil
                target = vec2(
                    clamp(x, half_width, max(half_width, viewport.X - (size.X - half_width))),
                    clamp(y, half_height, max(half_height, viewport.Y - (size.Y - half_height)))
                )
            end
            position = ui.reduce and target or position:Lerp(target, 1 - math.exp(-dt * 18))
            if (target - position).Magnitude < 0.5 then
                position = target
                stop_following()
            end
            local next_position = dim_offset(position.X, position.Y)
            if frame.Position ~= next_position then frame.Position = next_position end
        end

        library:connection(uis.InputChanged, function(input)
            if not dragging then return end
            if (input.UserInputType == Enum.UserInputType.MouseMovement and input_object.UserInputType == Enum.UserInputType.MouseButton1)
                or (input.UserInputType == Enum.UserInputType.Touch and input == input_object) then
                if not target and not pending_input then library:close_element() end
                pending_input = input.Position
                if not following then following = run.RenderStepped:Connect(follow_cursor) end
            end
        end)
    end

    function library:convert(str)
        local values = {}

        for value in string.gmatch(str, "[^,]+") do
            insert(values, tonumber(value))
        end
        
        if #values == 4 then              
            return unpack(values)
        else 
            return
        end
    end
    
    function library:convert_enum(enum)
        local enum_parts = {}
    
        for part in string.gmatch(enum, "[%w_]+") do
            insert(enum_parts, part)
        end
    
        local enum_table = Enum
        for i = 2, #enum_parts do
            local enum_item = enum_table[enum_parts[i]]
    
            enum_table = enum_item
        end
    
        return enum_table
    end

    local config_holder;
    local config_windows = setmetatable({}, {__mode = "k"})
    function library:update_config_list() 
        if not config_holder then 
            return 
        end
        
        local game_config_path = library.directory .. "/configs/" .. library.game_id
        local ok, list = pcall(function()
            if not isfolder(game_config_path) then makefolder(game_config_path) end
            local names = {}
            for _, file in listfiles(game_config_path) do
                local name = file:match("([^/\\]+)%.cfg$")
                if name and name ~= "" then insert(names, name) end
            end
            table.sort(names, function(a, b) return a:lower() < b:lower() end)
            return names
        end)
        local items = config_holder.items
        config_holder.read_error = not ok
        if not ok then
            config_holder.set_visible(false)
            config_holder.refresh_options({})
            items.sub_text.Text = "Couldn’t read configs"
            return
        end
        config_holder.refresh_options(list)
        config_holder.set(flags.config_name_text)
        if #list == 0 then
            config_holder.set_visible(false)
            items.sub_text.Text = "No saved configs"
        end
    end

    function library:get_config()
        local Config = {}

        for flag, value in next, flags do
            local preference = toggle_preferences[flag]
            if preference and not preference.scope.enabled and config_flags[flag] == preference.control.set then
                Config[flag] = preference.control.enabled
            elseif type(value) == "table" and value.key then
                Config[flag] = {active = value.active, mode = value.mode, key = tostring(value.key)}
            elseif type(value) == "table" and value.Transparency and value.Color then
                -- Color pickers are omitted from saved configs.
            else
                Config[flag] = value
            end
        end

        return http_service:JSONEncode(Config)
    end

    -- Some callbacks toggle the window on every call, including initial setup.
    -- Keep callbacks working without blocking user input if a setter yields.
    local applying_settings = setmetatable({}, {__mode = "k"})
    local function apply_setting(setter, ...)
        local thread = coroutine.running()
        if applying_settings[thread] then return setter(...) end
        applying_settings[thread] = true
        local ok, err = pcall(setter, ...)
        applying_settings[thread] = nil
        if not ok then error(err, 0) end
    end

    local function apply_config(config_json)
        local success, config = pcall(function() return http_service:JSONDecode(config_json) end)
        if not success or type(config) ~= "table" then
            warn("The config file format is incorrect.")
            return false
        end
        
        for flag, v in pairs(config) do 
            if flag == "config_name_list" then continue end
            if flag == "menu_theme" then
                if not theme_colors[v] then continue end
                if not library.config_flags[flag] then
                    select_theme(v)
                    continue
                end
            end

            local function_set = library.config_flags[flag]
            
            if function_set then 
                if type(v) == "table" and v["Color"] and v["Transparency"] ~= nil then
                    local color_obj = hex(v["Color"])
                    apply_setting(function_set, color_obj, v["Transparency"])
                else
                    apply_setting(function_set, v)
                end
            end 
        end 
        return true
    end

    function library:load_config(config_json)
        apply_config(config_json)
    end

    function library:get_auto_load_config()
        local auto_load_path = library.directory .. "/configs/" .. library.game_id .. "/autoload.txt"
        
        if isfile(auto_load_path) then
            return readfile(auto_load_path)
        end
        
        return nil
    end

    function library:set_auto_load_config(config_name)
        local auto_load_path = library.directory .. "/configs/" .. library.game_id .. "/autoload.txt"
        
        if config_name and config_name ~= "" then
            writefile(auto_load_path, config_name)
        elseif isfile(auto_load_path) then
            delfile(auto_load_path)
        end
    end

    function library:auto_load_config()
        local ok, name = pcall(library.get_auto_load_config, library)
        if ok and not name then return end
        local applied = false
        if ok then
            local path = library.directory .. "/configs/" .. library.game_id .. "/" .. name .. ".cfg"
            ok, applied = pcall(function()
                if not isfile(path) then return false end
                task.wait(1)
                if not library then return false end
                return apply_config(readfile(path))
            end)
        end
        if not library then return end
        notifications:create_notification({
            name = ok and applied and "Config loaded" or "Couldn’t auto-load",
            info = ok and name or "Check the config file and try again.",
        })
    end
    
    function library:round(number, float)
        number = tonumber(number) or 0
        local multiplier = 1 / (float or 1)

        return floor(number * multiplier + 0.5) / multiplier
    end

    function library:apply_theme(instance, theme, property) 
        insert(themes.utility[theme][property], instance)
    end

    function library:update_theme(theme, color)
        local previous = themes.preset[theme]
        for property, objects in themes.utility[theme] do
            for _, object in objects do
                local record = tracked_colors[object]
                local roles = record and record.properties
                if not (roles and roles[property]) and object[property] == previous then
                    object[property] = color
                end
            end
        end
        themes.preset[theme] = color
        refresh_palette(true)
    end

    function library:connection(signal, callback)
        local connection = signal:Connect(callback)
        
        insert(library.connections, connection)

        return connection 
    end

    pcall(function()
        library:connection(gui_service:GetPropertyChangedSignal("ReducedMotionEnabled"), function()
            ui.reduce = gui_service.ReducedMotionEnabled
        end)
        library:connection(gui_service:GetPropertyChangedSignal("PreferredTextSize"), function()
            for owner, refresh in pairs(ui.measurements) do
                if owner.Parent then task.defer(refresh) end
            end
        end)
    end)

    local active_dropdown
    function library:close_element(new_path)
        if ui.cancel_config_action then ui.cancel_config_action() end
        if active_dropdown then active_dropdown.set_visible(false) end
        local open_element = library.current_open
        library.current_open = new_path or nil

        if open_element and new_path ~= open_element then
            if open_element.set_visible then
                open_element.set_visible(false)
            end
            open_element.open = false
        end 

        if not new_path then
            finish_section_key_capture()
            local popups = library.open_popups
            library.open_popups = {}
            for _, popup in ipairs(popups) do
                if popup and popup.set_visible then
                    popup.set_visible(false)
                    popup.open = false
                end
            end
        end
    end

    function library:create(instance, options)
        local ok, ins = pcall(Instance.new, instance)
        if not ok then
            warn("Instance.new 실패:", instance)
            return nil
        end

        if not options.FontFace and not options.Font and
            (ins:IsA("TextLabel") or ins:IsA("TextButton") or ins:IsA("TextBox")) then
            ins.FontFace = fonts.small
        end
        
        local parent = options.Parent
        if parent and control_order[parent] and ins:IsA("GuiObject") then
            control_order[parent] += 1
            ins.LayoutOrder = control_order[parent]
        end

        for prop, value in options do
            pcall(set_ui_property, ins, prop, value)
        end
        
        return ins 
    end

    function library:unload_menu()
        for flag, data in pairs(library.flags) do
            local set_fn = library.config_flags[flag]
            if set_fn and type(data) == "boolean" and data == true then
                set_fn(false)
            elseif set_fn and type(data) == "table" and data.active == true then
                data.active = false
                set_fn(data)
            end
        end

        liquid.stop()
        if library[ "items" ] then 
            library[ "items" ]:Destroy()
        end

        if library[ "other" ] then 
            library[ "other" ]:Destroy()
        end 

        if library[ "notifications_gui" ] then 
            library[ "notifications_gui" ]:Destroy()
        end
        if library.restore_gui then library.restore_gui:Destroy() end
        
        for index, connection in library.connections do 
            connection:Disconnect() 
            connection = nil 
        end

        for _, record in pairs(tracked_colors) do
            record.destroy_connection:Disconnect()
        end
        table.clear(tracked_colors)
        table.clear(ipad.styles)
        library = nil 
    end
--

-- Library element functions
    local sidebar_width = 192
    local header_height = uis.TouchEnabled and 60 or 52
    local page_search = setmetatable({}, {__mode = "k"})
    local window_layouts = setmetatable({}, {__mode = "k"})
    local page_windows = setmetatable({}, {__mode = "k"})
    local page_entrances = setmetatable({}, {__mode = "k"})

    local function add_page_entrance(root, play)
        local parent = root.Parent
        while parent do
            local entrances = page_entrances[parent]
            if entrances then
                entrances[root] = play
                return
            end
            parent = parent.Parent
        end
    end

    local function visible_in(root, ancestor)
        local object = root
        while object and object ~= ancestor and object:IsA("GuiObject") and object.Visible do
            object = object.Parent
        end
        return object == ancestor
    end

    local function play_page_entrance(holder, page)
        if ui.reduce then
            holder.GroupTransparency, page.Position = 0, dim2()
            return
        end
        local entrances = page_entrances[page]
        holder.GroupTransparency = 0.38
        page.Position = dim_offset(0, 9)
        motion(holder, {GroupTransparency = 0}, 0.24)
        motion(page, {Position = dim2()}, 0.24)
        for root, play in pairs(entrances) do
            if visible_in(root, page) then play() end
        end
    end

    local reveal_open = TweenInfo.new(0.32, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
    local reveal_close = TweenInfo.new(0.26, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)

    local function reveal(viewport, content, rest, update_height, close_info)
        local progress = Instance.new("NumberValue")
        progress.Parent = viewport
        local open, target_height, transition = nil, 0, nil

        local function render()
            local alpha = progress.Value
            content.Position = rest + dim_offset(0, -8 * (1 - alpha))
            update_height(math.ceil(target_height * alpha))
        end
        progress.Changed:Connect(render)

        local function set_open(value, animate)
            if open == value then return end
            open = value
            if transition then transition:Cancel() end
            viewport.Interactable = value
            if value then viewport.Visible = true end
            viewport.ClipsDescendants = true
            local target = value and 1 or 0
            if not animate or ui.reduce then
                progress.Value = target
                render()
                viewport.Visible = value
                viewport.ClipsDescendants = not value
                return
            end
            transition = tween_service:Create(progress, value and reveal_open or (close_info or reveal_close), {Value = target})
            transition.Completed:Once(function(state)
                if state == Enum.PlaybackState.Completed and open == value then
                    viewport.Visible = value
                    viewport.ClipsDescendants = not value
                end
            end)
            transition:Play()
        end

        return set_open, function(height)
            if target_height == height then return end
            target_height = height
            render()
        end
    end

    local function parent_menu(gui)
        local function try_parent(resolve)
            local ok, parent = pcall(resolve)
            if not ok or typeof(parent) ~= "Instance" then return false end
            return pcall(function() gui.Parent = parent end)
        end

        if type(gethui) == "function" and try_parent(gethui) then return end
        if try_parent(function()
            local service = game:GetService("CoreGui")
            return cloneref(service) or service
        end) then return end
        gui.Parent = lp:WaitForChild("PlayerGui")
    end

    -- Keep the contour inside the measured box. Older clients can still
    -- draw the same stroke using their default border placement.
    local function inset_stroke(stroke)
        pcall(function() stroke.BorderStrokePosition = Enum.BorderStrokePosition.Inner end)
        return stroke
    end
    local function round_panel(parent, radius, stroke, stroke_transparency)
        local corner = parent:FindFirstChildOfClass("UICorner") or library:create("UICorner", {Parent = parent})
        corner.CornerRadius = type(radius) == "number" and dim(0, radius) or radius
        if stroke then
            inset_stroke(library:create("UIStroke", {
                Parent = parent, Color = stroke, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Transparency = stroke_transparency or 0,
            }))
        end
        return corner
    end

    -- Create optional UI effects only when supported by the client.
    function ipad.effect(parent, kind, props)
        local effect
        local ok = pcall(function()
            effect = Instance.new(kind)
            for key, value in pairs(props) do effect[key] = value end
            effect.Parent = parent
        end)
        if ok then return effect end
        if effect then effect:Destroy() end
    end

    function ipad.blur(parent, strength)
        local ok, level = pcall(function() return Enum.UIBlurStrength[strength] end)
        if not ok then return end
        return ipad.effect(parent, "UIBlur", {
            Name = "Backdrop", Strength = level, Color = hex("F7FAFF"), Transparency = 0.74,
        })
    end

    function ipad.shadow(parent, size, y, opacity, tint)
        return ipad.effect(parent, "UIShadow", {
            Name = "SoftShadow", BlurRadius = dim(0, size), Offset = dim_offset(0, y),
            Transparency = 1 - opacity, Color = tint or hex("243654"),
        })
    end

    -- Every moving glass edge follows the same native corner as the fill.
    -- A single graded stroke catches light along the top and shades the foot.
    -- The weight is an opacity. Panels need a firmer boundary than an inset field.
    liquid.edgeWeights = {
        window = 0.64, sidebar = 0, card = 0.42, field = 0.32, lens = 0.48,
        knob = 0.35, panel = 0.58, tint = 0.22, group = 0.42, track = 0.34, badge = 0.30,
    }

    -- Alpha is transmission, not opacity. The same material roles work with
    -- every palette, including colors supplied at runtime by update_theme.
    liquid.roles = {
        window = {0.40, 0.20}, sidebar = {0.54, 0.26},
        card = {0.31, 0.20, 8, 3, 0.070}, field = {0.32, 0.20, 3, 1, 0.055},
        lens = {0.06, 0.11, 5, 2, 0.15}, knob = {0, 0, 4, 1, 0.18},
        panel = {0.17, 0.12, 18, 6, 0.15}, tint = {0, 0, 3, 1, 0.075},
        group = {0.37, 0.26, 5, 2, 0.07}, track = {0.24, 0.16},
        badge = {0.32, 0.16, 3, 1, 0.05},
    }
    function liquid.refresh()
        for _, recolor in pairs(liquid.surfaces) do recolor() end
    end

    function liquid.face(object, role, radius, options)
        options = options or {}
        local style = liquid.roles[role]
        -- Sidebar corner radii are selected individually by the window layout.
        if role ~= "sidebar" then round_panel(object, radius) end
        local shadow
        if style[3] and not options.noShadow then
            shadow = ipad.shadow(object, style[3], style[4], style[5])
            if shadow then
                pcall(function() shadow.ShowBehindParent = false end)
                set_ui_property(shadow, "Color", palette.shadow)
            end
        end
        local blur = options.blur and ipad.blur(object, options.blur)
        local inset = role ~= "sidebar" and ipad.effect(object, "UIShadow", {
            Name = "InnerReflection", Inset = true, ShowBehindParent = false,
            BlurRadius = dim(0, role == "knob" and 2 or 4), Offset = dim_offset(0, 1),
            Transparency = 0.85, ZIndex = 2,
        })
        local rim = object:FindFirstChildOfClass("UIStroke")
        if not rim or rim.Name == "FocusRing" then
            rim = library:create("UIStroke", {
                Name = "GlassEdge", Parent = object, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Thickness = 1, Color = color(1, 1, 1),
            })
        else
            set_ui_property(rim, "Color", color(1, 1, 1))
        end
        inset_stroke(rim)
        rim.Name = "GlassEdge"
        rim.Enabled = role ~= "sidebar"
        local light = library:create("UIGradient", {
            Parent = rim, Rotation = 90,
            Transparency = numseq({numkey(0, 0), numkey(0.4, 0.62), numkey(1, 0.52)}),
        })
        local function recolor()
            local dark = colors.window.R < 0.5
            local frosted, clear = liquid.material == "Frosted", liquid.material == "Liquid"
            local alpha = style[dark and 2 or 1]
            if alpha > 0 then alpha *= frosted and 0.55 or (clear and 1.34 or 1) end
            if role == "window" and active_theme == "IpadOS" and not object:FindFirstChild("Backdrop")
                and not object:FindFirstChild("WindowFrost") then alpha = min(alpha, 0.12) end
            if not options.dynamic then object.BackgroundTransparency = min(alpha, 0.78) end
            if blur then
                blur.Color = dark and hex("DEE4F2") or hex("F8FAFF")
                blur.Transparency = frosted and 0 or clear and 0.66 or 0.24
            end
            if inset then
                inset.Color = dark and hex("E5EBFC") or hex("5C7292")
                inset.Transparency = dark and 0.965 or (role == "knob" and 0.87 or 0.945)
            end
            local weight = liquid.edgeWeights[role]
            rim.Transparency = 1 - weight * (dark and 0.36 or 1) * (frosted and 0.84 or clear and 1.08 or 1)
            light.Color = dark and rgbseq(hex("FFFFFF"), hex("A6BED9")) or rgbseq(hex("FFFFFF"), hex("6C819C"))
            if not shadow and (role == "knob" or (role == "panel" and not object:FindFirstChild("SoftShadow"))) then
                local stroke = dark and hex("C8D2DF") or hex("7185A0")
                light.Color, rim.Transparency = rgbseq(stroke,stroke), role == "knob" and 0.36 or 0.58
                light.Transparency = numseq(0)
            end
        end
        -- Effects attached directly to a CanvasGroup can outlive its contents.
        -- Keep the unfaded theme values and paint all of them in the same frame.
        if role == "panel" and object:IsA("CanvasGroup") then
            local edgeAlpha, insetAlpha, backdrop
            local drop = object:FindFirstChild("SoftShadow")
            local dropAlpha = drop and 1 - drop.Transparency
            local function sync()
                local opacity = 1 - object.GroupTransparency
                rim.Transparency = 1 - edgeAlpha * opacity
                if inset then inset.Transparency = 1 - insetAlpha * opacity end
                if drop then drop.Transparency = 1 - dropAlpha * opacity end
                if backdrop then backdrop.Transparency = 1 - opacity end
            end
            local apply = recolor
            recolor = function()
                apply()
                edgeAlpha = 1 - rim.Transparency
                insetAlpha = inset and 1 - inset.Transparency
                backdrop = not options.dynamic and object:FindFirstChild("Backdrop")
                sync()
            end
            if options.dynamic then
                object:GetPropertyChangedSignal("GroupTransparency"):Connect(sync)
            else
                liquid.panelFades[object] = sync
                object.Destroying:Once(function() liquid.panelFades[object] = nil end)
            end
        end
        liquid.surfaces[object] = recolor
        object.Destroying:Once(function() liquid.surfaces[object] = nil end)
        recolor()
        return light, shadow
    end

    function liquid.press(button, body, strength)
        body = body or button
        local scale = body:FindFirstChildOfClass("UIScale") or library:create("UIScale", {Parent = body})
        local spring = liquid.spring(body, "press", 1, function(s) scale.Scale = s end)
        local function update()
            local held = button.GuiState == Enum.GuiState.Press
            local hover = button.GuiState == Enum.GuiState.Hover and not uis.TouchEnabled
            local amount = strength or 0.026
            spring(held and 1 + 1.7 * amount or (hover and 1 + amount or 1), held and 16 or 17, held and 0.6 or 0.42, ui.reduce)
        end
        button:GetPropertyChangedSignal("GuiState"):Connect(update)
    end

    -- Keep the layout slot fixed while the button follows a held pointer.
    function liquid.pull(button)
        local x, y = {x = 0, v = 0}, {x = 0, v = 0}
        button.InputBegan:Connect(function(input)
            if ui.reduce or not button.Interactable then return end
            local origin, length = input.Position, button.AbsoluteSize.X
            local limit = min(10, 3 + length * 0.04)
            local tx, ty, held = 0, 0, true
            local function resist(d)
                return math.sign(d) * limit * (1 - 1 / (1 + abs(d) * 0.55 / limit))
            end
            local function follow(dt, reduce)
                local speed = 2 * math.pi / (held and 0.18 + length * 0.0005 or 0.5)
                local a = liquid.step(x, tx, speed, held and 1 or 0.58, dt)
                local b = liquid.step(y, ty, speed, held and 1 or 0.58, dt)
                if reduce then x.x, x.v, y.x, y.v = 0, 0, 0, 0 end
                button.Position = dim2(0.5, x.x, 0.5, (ui.row - ui.field - ui.space.xs) / 2 + y.x)
                return not reduce and (a or b)
            end
            liquid.capture(button, input, function(next_input)
                local d = next_input.Position - origin
                tx, ty = resist(d.X), resist(d.Y)
                liquid.run(button, "pull", follow)
            end, function()
                held, tx, ty = false, 0, 0
                if button.Parent then liquid.run(button, "pull", follow) end
            end)
        end)
    end

    local function modal_shadow(panel)
        local shadow = ipad.shadow(panel, 8, 3, 0.20)
        if shadow then set_ui_property(shadow, "Color", palette.shadow) end
    end

    -- Only blend controls behind this overlay in our own ScreenGui. A dropdown
    -- can sit over an open settings panel, which must not sample it in return.
    local function modal_tint(screen, modal, x, y)
        local behind = false
        for _, item in ipairs(screen:GetGuiObjectsAtPosition(x, y)) do
            if item == modal then
                behind = true
            elseif behind then
                if menu_screens[item] then break end
                if item.BackgroundTransparency < 0.8 then return item.BackgroundColor3 end
                if item:IsA("TextLabel") and item.Text ~= "" and item.TextTransparency < 0.5 then
                    return colors.card:Lerp(item.TextColor3, 0.22)
                end
            end
        end
    end

    -- UIBlur may exist even on renderers that skip the blur pass. Keep a soft,
    -- low-frequency color field underneath the content in either environment.
    local function surface_frost(frame, modal)
        local screen = modal and modal.Parent or menu_screens[frame]
        local size = modal and vec2(9, 7) or (uis.TouchEnabled and vec2(14, 10) or vec2(20, 14))
        local image, gradient
        local layer = Instance.new("ImageLabel")
        local ok = pcall(function()
            -- A secondary CoreGui can accept an EditableImage without drawing it.
            -- Keep the same GUI parent and use the sampled tint on that surface.
            local core = frame:FindFirstAncestorOfClass("CoreGui")
            if core and core ~= game:GetService("CoreGui") then return end
            image = game:GetService("AssetService"):CreateEditableImage({Size = size})
            assert(image)
            layer.ImageContent = Content.fromObject(image)
        end)
        if not ok or not image then
            if image then image:Destroy() image = nil end
            -- Some clients only expose ordinary GuiObjects. Average both axes
            -- of the sampled field and retain the one carrying more contrast.
            size = vec2(7, 7)
            gradient = Instance.new("UIGradient")
            gradient.Name, gradient.Parent = "BackdropTint", layer
        end

        layer.Active, layer.Selectable = false, false
        layer.Name = modal and "ModalFrost" or "WindowFrost"
        layer.Size = dim2(1, 0, 1, 0)
        layer.ZIndex = 0
        layer.BackgroundTransparency = gradient and 0.055 or 1
        layer.BackgroundColor3 = color(1,1,1)
        layer.ImageTransparency = modal and 0.045 or 0.06
        layer.Visible = false
        round_panel(layer, frame:FindFirstChildOfClass("UICorner").CornerRadius)
        if image then layer.Destroying:Once(function() image:Destroy() end) end
        layer.Parent = frame

        local pixels = buffer.create(size.X * size.Y * 4)
        buffer.fill(pixels, 0, 255)
        local samples = table.create(size.X * size.Y)
        local function project()
            local function average(stride, across)
                local keys, variance = table.create(7), 0
                for axis = 0, 6 do
                    local r, g, b = 0, 0, 0
                    for j = 0, 6 do
                        local index = (axis * stride + j * across) * 4
                        r += buffer.readu8(pixels,index)
                        g += buffer.readu8(pixels,index+1)
                        b += buffer.readu8(pixels,index+2)
                    end
                    local tint = rgb(r / 7, g / 7, b / 7)
                    if axis > 0 then
                        local prev = keys[axis].Value
                        variance += (prev.R-tint.R)^2 + (prev.G-tint.G)^2 + (prev.B-tint.B)^2
                    end
                    keys[axis + 1] = rgbkey(axis / 6, tint)
                end
                return variance, keys
            end
            local dx, rows = average(1,7)
            local dy, cols = average(7,1)
            gradient.Rotation = dx > dy and 0 or 90
            gradient.Color = rgbseq(dx > dy and rows or cols)
        end
        local sky = hex("98C6F0")
        -- The near plane is affine. Three screen rays give the whole grid,
        -- including the inset and the camera's current projection.
        local function plane(ray, normal)
            return ray.Direction / ray.Direction:Dot(normal)
        end
        local function offsets(count, bend)
            local result = table.create(count)
            for i = 1, count do
                local t = (i - 0.5) / count
                local side = t - 0.5
                result[i] = t - math.sign(side) * max(0, abs(side) * 4 - 1)^1.6 * bend / count
            end
            return result
        end
        local lastBend, columns, rows
        local window, covered, relative, extent, themeColor, refreshAt
        if modal then
            for root, owner in pairs(menu_screens) do
                if owner == screen then window = root break end
            end
            local queryable = pcall(function() return screen:GetGuiObjectsAtPosition(0, 0) end)
            if queryable then covered = table.create(size.X * size.Y) end
        end
        local function paint(cam, position, bounds)
            local bend = liquid.material == "Liquid" and 0.38 or 0.2
            if lastBend ~= bend then
                columns, rows = offsets(size.X, bend), offsets(size.Y, bend)
                lastBend = bend
            end
            local normal = cam:GetRenderCFrame().LookVector
            local a = cam:ScreenPointToRay(position.X, position.Y)
            local b = cam:ScreenPointToRay(position.X + bounds.X, position.Y)
            local c = cam:ScreenPointToRay(position.X, position.Y + bounds.Y)
            local baseRay = plane(a, normal)
            local dx, dy = plane(b, normal) - baseRay, plane(c, normal) - baseRay
            local ox, oy = b.Origin - a.Origin, c.Origin - a.Origin
            -- While a popup moves with the window, its underlying controls
            -- stay put. Only refresh their colors on relative motion or expiry.
            local behind
            if covered then
                local offset = window and position - window.AbsolutePosition or position
                if not relative or (offset - relative).Magnitude > 2 or extent ~= bounds
                    or themeColor ~= colors.window or os.clock() >= refreshAt then
                    relative, extent, themeColor, refreshAt = offset, bounds, colors.window, os.clock() + 0.22
                    behind = position + gui_service:GetGuiInset()
                end
            end
            local index = 0
            local previous, lastTint
            for _, v in ipairs(rows) do
                local origin, direction = a.Origin + oy * v, baseRay + dy * v
                for _, u in ipairs(columns) do
                    index += 1
                    if behind then
                        covered[index] = modal_tint(screen, modal, behind.X + bounds.X * u, behind.Y + bounds.Y * v)
                    end
                    if covered and covered[index] then
                        samples[index] = covered[index]
                        continue
                    end
                    local hit = ws:Raycast(origin + ox * u, (direction + dx * u).Unit * 512)
                    local part = hit and hit.Instance
                    local tint = sky
                    if part and part:IsA("Terrain") then
                        tint = part:GetMaterialColor(hit.Material)
                    elseif part and part == previous then
                        tint = lastTint
                    elseif part and part:IsA("BasePart") then
                        tint = part.Color:Lerp(sky, part.Transparency)
                        previous, lastTint = part, tint
                    end
                    samples[index] = tint
                end
            end
            local base = liquid.wave and not modal and colors.window or frame.BackgroundColor3
            local dark = base.R < 0.5
            local wave = not modal and liquid.wave
            local transmission = modal and 0.14 or 0.37
            if dark then transmission *= 0.45 end
            transmission *= liquid.material == "Frosted" and 0.54 or (liquid.material == "Liquid" and 1.32 or 1)
            local changed = not layer.Visible
            for i, tint in ipairs(samples) do
                local x = (i - 1) % size.X
                local left = x > 0 and samples[i - 1] or tint
                local right = x < size.X - 1 and samples[i + 1] or tint
                local vertical = (samples[i - size.X] or tint):Lerp(samples[i + size.X] or tint, 0.5)
                local average = left:Lerp(right, 0.5):Lerp(vertical, 0.5)
                local field = base
                if wave and wave.oldWindow then
                    local y = (floor((i - 1) / size.X) + 0.5) / size.Y
                    local offset = ((x + 0.5) / size.X - 0.5)^2 * 0.11
                    local mix = clamp(0.5 + (wave.front - y - offset) * 6, 0, 1)
                    field = wave.oldWindow:Lerp(base, mix)
                end
                local c = field:Lerp(tint:Lerp(average, 0.74), transmission)
                local offset = (i - 1) * 4
                local rgba = 0xFF000000 + math.round(c.R * 255) + math.round(c.G * 255) * 256
                    + math.round(c.B * 255) * 65536
                if buffer.readu32(pixels, offset) ~= rgba then
                    changed = true
                    buffer.writeu32(pixels, offset, rgba)
                end
            end
            if not changed then return end
            if image then
                image:WritePixelsBuffer(Vector2.zero, size, pixels)
                if modal then
                    -- An EditableImage upload alone can leave the old CanvasGroup
                    -- composite on screen. Invalidate it after the texture arrives.
                    run.RenderStepped:Once(function()
                        if layer.Parent and layer.Visible then
                            layer.Visible = false
                            layer.Visible = true
                        end
                    end)
                end
            else
                project()
            end
            layer.Visible = true
        end

        -- Bound ray work during a drag and avoid sampling idle scenes every frame.
        local period = modal and 1 / 18 or 1 / 28
        local lastCamera, lastPosition, lastSize, lastFov, lastViewport, lastBase, lastMaterial, nextRefresh
        if modal then
            local colorChanged = frame:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                layer.Visible, nextRefresh = false, nil
            end)
            layer.Destroying:Once(function() colorChanged:Disconnect() end)
        end
        local function update()
            if not layer.Parent or not frame.Parent or not screen.Parent then return end
            local cam = ws.CurrentCamera
            if cam and screen.Enabled and frame.Visible and frame.Interactable and not paused_layouts[screen] then
                local position, bounds = frame.AbsolutePosition, frame.AbsoluteSize
                if (liquid.wave and not modal) or not nextRefresh or frame.BackgroundColor3 ~= lastBase or liquid.material ~= lastMaterial
                    or cam.CFrame ~= lastCamera or position ~= lastPosition or bounds ~= lastSize
                    or cam.FieldOfView ~= lastFov or cam.ViewportSize ~= lastViewport or os.clock() >= nextRefresh then
                    if not pcall(paint, cam, position, bounds) then
                        layer:Destroy()
                        frame.BackgroundTransparency = 0.06
                        return
                    end
                    lastCamera, lastPosition, lastSize = cam.CFrame, position, bounds
                    lastBase, lastMaterial = frame.BackgroundColor3, liquid.material
                    lastFov, lastViewport, nextRefresh = cam.FieldOfView, cam.ViewportSize, os.clock() + (modal and 0.24 or 0.1)
                end
            end
            task.delay(screen.Enabled and frame.Interactable and period or 0.1, update)
        end
        task.defer(update)
        return layer
    end

    -- Create decorations only on first use, including for controls added after a theme change.
    function ipad.surface(object, style)
        local corner = object:FindFirstChildOfClass("UICorner")
        local radius = corner and corner.CornerRadius
        local alpha = object.BackgroundTransparency
        local created, blur, shadow, stroke, frost = false
        local function refresh(enabled)
            enabled = enabled or style.shared
            if style.modal then enabled = enabled and style.modal.Visible and object.Visible end
            if enabled and not created then
                created = true
                if style.blur then blur = ipad.blur(style.backdrop or object, style.blur) end
                if style.frost and blur then blur.Transparency = 0 end
                if blur and style.fade then
                    local function sync_fade()
                        blur.Transparency = style.fade.GroupTransparency
                    end
                    style.fade:GetPropertyChangedSignal("GroupTransparency"):Connect(sync_fade)
                    sync_fade()
                end
                if style.shadow then
                    shadow = ipad.shadow(object, unpack(style.shadow))
                    if shadow then pcall(function() shadow.ShowBehindParent = false end) end
                end
                if style.thumb then
                    stroke = library:create("UIStroke", {
                        Parent = object, Color = hex("71849F"), Transparency = shadow and 0.5 or 0.16,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    })
                end
            end
            if blur then blur.Enabled = enabled end
            if shadow then shadow.Enabled = enabled end
            if stroke then stroke.Enabled = enabled end
            if corner and style.radius then
                corner.CornerRadius = enabled and dim(0, style.radius) or radius
            end
            if style.alpha then
                object.BackgroundTransparency = enabled and (blur and style.alpha or min(style.alpha, 0.06)) or alpha
            end
            if style.frost then
                if enabled and not frost then
                    frost = surface_frost(object, style.modal)
                    if not frost then object.BackgroundTransparency = 0.06 end
                elseif not enabled and frost then
                    frost:Destroy()
                    frost = nil
                end
            end
            if liquid.surfaces[object] then liquid.surfaces[object]() end
        end
        ipad.bind(object, refresh)
        if style.modal then
            -- The View / Window bar can be hidden independently of its menu.
            local function sync_visibility()
                refresh(active_theme == "IpadOS")
            end
            style.modal:GetPropertyChangedSignal("Visible"):Connect(sync_visibility)
            object:GetPropertyChangedSignal("Visible"):Connect(sync_visibility)
        end
    end

    -- Lucide image IDs from github.com/dawid-scripts/Fluent/blob/master/src/Icons.lua.
    -- Keep these local so opening the window never needs a remote icon script.
    ui.icons = {
        chevron = "rbxassetid://10709790948",
        chevronUp = "rbxassetid://10709791523",
        chevronLeft = "rbxassetid://10709791281",
        chevronRight = "rbxassetid://10709791437",
        check = "rbxassetid://10709790644",
        search = "rbxassetid://10734943674",
        refresh = "rbxassetid://10734933222",
        clear = "rbxassetid://10747383819",
        minus = "rbxassetid://10734896206",
        square = "rbxassetid://10734965702",
        restore = "rbxassetid://10709812159",
        close = "rbxassetid://10747384394",
        bell = "rbxassetid://10709775704",
        more = "rbxassetid://10734897250",
        settings = "rbxassetid://10734950309",
        sidebar = "rbxassetid://10734954301",
        overview = "rbxassetid://10723424838",
        appearance = "rbxassetid://10734963191",
        profile = "rbxassetid://10747373176",
        home = "rbxassetid://10723407389",
        audio = "rbxassetid://10747375679",
        music = "rbxassetid://10734905958",
        interface = "rbxassetid://10734896881",
        themes = "rbxassetid://10734910430",
        shortcuts = "rbxassetid://10723416765",
        players = "rbxassetid://10747373426",
        visuals = "rbxassetid://10723346959",
        configs = "rbxassetid://10723387563",
        about = "rbxassetid://10723415903",
        tools = "rbxassetid://10747383470",
        help = "rbxassetid://10723406988",
        favorites = "rbxassetid://10734966248",
    }

    function ui.icon(parent, name, image, size, tint, position)
        return library:create("ImageLabel", {
            Parent = parent, Name = name, BackgroundTransparency = 1, BorderSizePixel = 0,
            AnchorPoint = vec2(0.5, 0.5), Position = position or dim2(0.5, 0, 0.5, 0),
            Size = dim_offset(size, size), Image = image, ImageColor3 = tint,
        })
    end

    local function create_search_icon(parent)
        return ui.icon(parent, "SearchIcon", ui.icons.search, 18, palette.search_icon, dim2(0, 20, 0.5, 0))
    end
    function ui.focus_ring(surface, input)
        local ring = library:create("UIStroke", {
            Name = "FocusRing", Parent = surface, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = accent_color(palette.accent_ink), Thickness = 1, Transparency = 1,
        })
        inset_stroke(ring)
        input.Focused:Connect(function() motion(ring, {Transparency = 0.12}, 0.12) end)
        input.FocusLost:Connect(function() motion(ring, {Transparency = 1}, 0.14) end)
    end

    function ui.search_field(surface, input, inset, trailing)
        ui.focus_ring(surface, input)
        trailing = trailing or 0
        local clear = library:create("TextButton", {
            Parent = surface, Name = "ClearSearch", BackgroundTransparency = 1, Text = "",
            AnchorPoint = vec2(1, 0), Position = dim2(1, -trailing, 0, 0),
            Size = dim2(0, ui.hit, 1, 0), Visible = false, AutoButtonColor = false,
        })
        local bead = library:create("Frame", {
            Name = "ClearGlass", Parent = clear, AnchorPoint = vec2(0.5, 0.5),
            Position = dim2(0.5, 0, 0.5, 0), Size = dim_offset(22, 22), BorderSizePixel = 0,
            BackgroundColor3 = palette.selected_tab,
        })
        liquid.face(bead, "badge", ui.pill, {noShadow = true})
        local glyph = ui.icon(bead, "Clear", ui.icons.close, 14, palette.muted)
        local pop = liquid.spring(bead, "clear", 0, function(p)
            local side = math.round(22 * clamp(p, 0.08, 1.25))
            bead.Size = dim_offset(side, side)
            glyph.ImageTransparency = 1 - clamp(p, 0, 1)
        end)
        local filled
        local function fit()
            local present = input.Text ~= ""
            if present == filled then return end
            local initial = filled == nil
            filled = present
            input.Size = dim2(1, -inset - trailing - (present and ui.hit or 10), 1, 0)
            clear.Interactable = present
            if present then clear.Visible = true end
            pop(present and 1 or 0, 24, 0.72, initial, function() clear.Visible = filled end)
        end
        clear:GetPropertyChangedSignal("GuiState"):Connect(function()
            if filled then pop(clear.GuiState == Enum.GuiState.Press and 0.88 or 1, 24, 0.7) end
        end)
        input:GetPropertyChangedSignal("Text"):Connect(fit)
        clear.Activated:Connect(function()
            input.Text = ""
            if surface:GetAttribute("CompactSearch") then
                input:ReleaseFocus()
            elseif not uis.TouchEnabled then
                input:CaptureFocus()
            end
        end)
        fit()
        return clear
    end

    function ui.chevron(parent)
        return ui.icon(parent, "Chevron", ui.icons.chevron, 16, palette.muted)
    end

    -- Each resting state uses an unrotated texture. Carry over the current angle on reversal.
    function ui.face_chevron(icon, open, animate)
        local image = open and ui.icons.chevronUp or ui.icons.chevron
        local angle = icon.Rotation
        if icon.Image ~= image then
            angle += open and -180 or 180
            icon.Image = image
        end
        if animate and not ui.reduce then
            icon.Rotation = angle
            motion(icon, {Rotation = 0}, 0.18)
        else
            icon.Rotation = 0
        end
    end

    -- RangeSlider and Switch share the same frost-to-clear lens. The nested
    -- track is real UI geometry, so it can be magnified without a screen capture.
    function liquid.thumb(thumb)
        local rim, shadow = liquid.face(thumb, "knob", ui.pill, {dynamic = true})
        local lens = library:create("Frame", {
            Parent = thumb, Name = "Refraction", BackgroundColor3 = palette.slider_track,
            BorderSizePixel = 0, AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0),
            BackgroundTransparency = 1, Visible = false, ZIndex = 1,
        })
        round_panel(lens, ui.pill)
        local split = library:create("UIGradient", {Parent = lens, Enabled = false})
        return function(p, width, height, fraction)
            local clear = clamp(p, 0, 1)
            thumb.Size = dim_offset(ui.even(width), ui.even(height))
            thumb.BackgroundTransparency = 0.76 * clear
            rim.Rotation = 90 + clear * 28
            if shadow then
                shadow.Transparency = 0.85 - 0.06 * clear
                shadow.BlurRadius = dim(0, 4 + clear * 5)
                shadow.Offset = dim_offset(0, 1 + 3 * clear)
            end
            lens.Visible = fraction ~= nil and clear > 0.01
            if lens.Visible then
                lens.Size = dim2(1, -8, 0, ui.even(ui.rail * (1 + 0.58 * clear)))
                lens.BackgroundTransparency = 1 - clear * 0.82
                lens.BackgroundColor3 = color(1, 1, 1)
                local mid = clamp(fraction, 0.035, 0.965)
                local fill = palette_color(accent_color(palette.slider_fill))
                split.Color = rgbseq({rgbkey(0, fill), rgbkey(mid - 0.03, fill),
                    rgbkey(mid + 0.03, colors.slider_track), rgbkey(1, colors.slider_track)})
                split.Enabled = true
            end
        end
    end

    local switches = setmetatable({}, {__mode = "k"})
    function ui.switch_target(button, activate)
        local driver = switches[button]
        local function wire(hit)
            hit.InputBegan:Connect(function(input)
                if not driver or liquid.grabs[button] then return end
                local startX, startY, start = input.Position.X, input.Position.Y, driver.on and 1 or 0
                local lastX, stamp, speed = startX, os.clock(), 0
                local moved, stopped = false, false
                local function drag(nextInput)
                    local x, now = nextInput.Position.X, os.clock()
                    local dx, dy = x - startX, nextInput.Position.Y - startY
                    if not moved and abs(dy) > max(6, abs(dx)) then stopped = true end
                    if stopped or (not moved and abs(dx) < 3) then return end
                    moved = true
                    if now > stamp then speed = (x - lastX) / ((now - stamp) * 1000) end
                    lastX, stamp = x, now
                    driver.drag = clamp(start + dx / driver.travel, 0, 1)
                    driver.wake()
                end
                if liquid.capture(button, input, drag, function(cancelled)
                    local newValue = driver.drag
                    driver.drag, driver.held = nil, false
                    driver.skip = moved or stopped or cancelled
                    if moved and not stopped and not cancelled then
                        if os.clock() - stamp < 0.08 and abs(speed) >= 0.11 then newValue = speed > 0 and 1 or 0 end
                        if (newValue >= 0.5) ~= driver.on then activate() end
                    end
                    driver.wake()
                end) then
                    driver.skip, driver.held = false, true
                    driver.wake()
                end
            end)
            hit.Activated:Connect(function(input)
                if driver and (driver.drag ~= nil or driver.skip) and input and
                    (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then return end
                activate()
            end)
        end
        wire(button)
        if not uis.TouchEnabled or button.Size.Y.Offset >= ui.hit then return end
        local target = library:create("TextButton", {
            Parent = button, Name = "TouchArea", Text = "", AutoButtonColor = false, Selectable = false,
            AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0),
            Size = dim_offset(driver and ui.switch.touchWidth or ui.hit, ui.hit),
            BackgroundTransparency = 1, ZIndex = 4,
        })
        wire(target)
    end

    function ui.switch_art(button)
        local size = ui.switch
        button.Size = dim_offset(size.width, size.height)
        round_panel(button, ui.pill)
        local inner = library:create("Frame", {
            Parent = button, Name = "Track", Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1,
        })
        local width, height = size.knobWidth, size.height - 2 * size.inset
        local knob = library:create("Frame", {
            Parent = inner, Name = "Thumb", BorderSizePixel = 0, AnchorPoint = vec2(0.5, 0.5),
            Size = dim_offset(width, height), ZIndex = 2,
        })
        local draw = liquid.thumb(knob)
        local position, press = {x = 0, v = 0}, {x = 0, v = 0}
        local driver = {on = false, travel = size.width - width - 2 * size.inset}
        switches[button] = driver
        button.Destroying:Once(function() switches[button] = nil end)
        local function frame(dt, snap)
            local target = driver.drag or (driver.on and 1 or 0)
            local held = driver.held or (driver.drag == nil and abs(position.x - target) > 0.08)
            local a, b
            if snap then
                position.x, position.v, press.x, press.v = target, 0, 0, 0
            else
                a = liquid.step(position, target, driver.drag and 40 or 15, driver.drag and 1 or 0.7, dt)
                b = liquid.step(press, held and 1 or 0, 16, 0.6, dt)
            end
            local p = clamp(press.x, -0.12, 1.15)
            local grow = 1 + p * 0.55
            local x = size.width / 2 + (position.x - 0.5) * driver.travel
            knob.Position = dim2(0, math.round(x), 0.5, 0)
            draw(p, width * grow, height * grow)
            if driver.drag then
                button.BackgroundColor3 = colors.switch_off:Lerp(palette_color(accent_color(palette.switch_on)), position.x)
            elseif not a then
                set_ui_property(button, "BackgroundColor3", driver.on and accent_color(palette.switch_on) or palette.switch_off)
            end
            return a or b
        end
        function driver.wake()
            if ui.reduce then frame(0, true) else liquid.run(button, "switch", frame) end
        end
        local function render(on, duration)
            driver.on = not not on
            local track = on and accent_color(palette.switch_on) or palette.switch_off
            local tint = on and palette.on_accent or palette.knob_off
            if duration and not ui.reduce then
                motion(button, {BackgroundColor3 = track}, duration)
                motion(knob, {BackgroundColor3 = tint}, duration)
                driver.wake()
            else
                set_ui_property(button, "BackgroundColor3", track)
                set_ui_property(knob, "BackgroundColor3", tint)
                frame(0, true)
            end
        end
        return inner, knob, render
    end

    function ui.hover(button, is_selected, highlight)
        local function render(inside)
            if is_selected and is_selected() then return end
            motion(highlight or button, {BackgroundTransparency = inside and 0.45 or 1}, 0.12)
        end
        button.MouseEnter:Connect(function() render(true) end)
        button.MouseLeave:Connect(function() render(false) end)
        button.SelectionGained:Connect(function() render(true) end)
        button.SelectionLost:Connect(function() render(false) end)
    end
    local function create_bell(parent, position, tint)
        local bell = ui.icon(parent, "Bell", ui.icons.bell, 18, tint, position)
        bell.ZIndex = parent.ZIndex + 1
        return bell
    end

    local function refresh_search(window)
        local holder = window.selected_tab and window.selected_tab[4]
        local page = holder and holder:FindFirstChildOfClass("ScrollingFrame")
        if page and page_search[page] then
            page_search[page](string.lower(window.items.search.Text):match("^%s*(.-)%s*$"))
        end
    end

    local function place_popup(popup, anchor, width, height, align_right)
        local screen = library.items
        local origin = anchor.AbsolutePosition - screen.AbsolutePosition
        local bounds = screen.AbsoluteSize
        local below = origin.Y + anchor.AbsoluteSize.Y + 6
        local y = below + height <= bounds.Y and below or origin.Y - height - 6
        popup.Position = dim_offset(
            clamp(origin.X + (align_right and anchor.AbsoluteSize.X - width or 0), 8, max(8, bounds.X - width - 8)),
            clamp(y, 8, max(8, bounds.Y - height - 8))
        )
    end

    function liquid.fade_panel(group, transparency)
        group.GroupTransparency = transparency
        local sync = liquid.panelFades[group]
        if sync then sync() end
    end

    -- Grow the surface independently of its final, fully measured text layout.
    -- The select holds onto its trigger briefly, while a popover starts at the
    -- gear itself. Reversals use the current spring position and velocity.
    function liquid.popup(layer, anchor, panel, mode, group)
        group = group or panel
        local shell, edge, neck
        local function create_shell()
            shell = library:create("Frame", {
                Parent = layer, Name = "ExpandingGlass", BorderSizePixel = 0, ZIndex = 1,
                BackgroundColor3 = palette.surface, AnchorPoint = vec2(0.5, 0.5),
                Interactable = false, Visible = false,
            })
            round_panel(shell, ui.radius.popover, palette.border)
            edge = shell:FindFirstChildOfClass("UIStroke")
            if mode == "stretch" then
                neck = library:create("Frame", {
                    Parent = layer, Name = "GlassBridge", Position = dim2(), ZIndex = 1,
                    BorderSizePixel = 0, AnchorPoint = vec2(0.5, 0.5),
                    BackgroundColor3 = palette.surface, Interactable = false, Visible = false,
                })
                round_panel(neck, ui.pill)
            end
        end
        local shown = false
        local spring = liquid.spring(layer, "popup", 0, function(p)
            p = clamp(p, 0, 1)
            local fade = clamp((p - 0.42) / 0.55, 0, 1)
            liquid.fade_panel(group, 1 - fade * fade * (3 - 2 * fade))
            if p >= 0.97 or p <= 0.01 or not anchor.Parent then
                if shell then shell.Visible = false end
                if neck then neck.Visible = false end
                if p <= 0.01 and not shown then layer.Visible = false end
                return
            end
            if not shell then create_shell() end
            local a, b = anchor.AbsoluteSize, panel.AbsoluteSize
            local from = anchor.AbsolutePosition - layer.AbsolutePosition + a / 2
            local to = panel.AbsolutePosition - layer.AbsolutePosition + b / 2
            local direction = from.Y < to.Y and 1 or -1
            local swell = 4 * p * (1 - p)
            if mode == "grow" then
                from = to - vec2(0, direction * b.Y * 0.32)
                a = b * 0.6
            end
            local pos = from:Lerp(to, p) + vec2(0, direction * (mode == "morph" and 12 or 4) * swell)
            local size = a:Lerp(b, p)
            local alpha = min(p * 4, 1) * group.GroupTransparency
            shell.Visible = true
            shell.Position = dim_offset(math.round(pos.X), math.round(pos.Y))
            shell.Size = dim_offset(math.round(size.X), math.round(size.Y * (1 + 0.06 * swell)))
            shell.BackgroundTransparency = 1 - 0.91 * alpha
            edge.Transparency = 1 - 0.45 * alpha
            if neck then
                local tether = clamp(1 - p / 0.79, 0, 1)
                local distance = abs(pos.Y - from.Y) - size.Y * 0.5
                local span = min(a.X, b.X) * 0.68 * tether * tether
                neck.Visible = span > 2 and distance > 0
                neck.BackgroundTransparency = 1 - alpha * 0.84
                neck.Position = dim_offset(from.X, from.Y + direction * distance / 2)
                neck.Size = dim_offset(span, max(2, distance + 9))
            end
        end)
        return function(open)
            if open == shown then return end
            shown = open
            if open then
                if not layer.Visible then liquid.fade_panel(group, 1) end
                layer.Visible = true
            end
            layer.Interactable = open
            spring(open and 1 or 0, open and 28 or 19, 1, not layer.Visible, function()
                if not shown then layer.Visible = false end
            end)
        end
    end

    function liquid.menu_surface(layer, panel)
        modal_shadow(panel)
        ipad.surface(panel, {blur = "Heavy", shared = true, frost = true, modal = layer})
        liquid.face(panel, "panel", ui.radius.popover, {noShadow = true})
    end

    local function load_logo(viewport, screen)
        local ok, objects = pcall(function() return game:GetObjects("rbxassetid://82139490777282") end)
        if not ok or not objects or not objects[1] then return end
        local model = objects[1]
        if not viewport.Parent or not (model:IsA("BasePart") or model:IsA("Model")) then
            model:Destroy()
            return
        end

        local parts = model:IsA("BasePart") and {model} or model:GetDescendants()
        for _, part in ipairs(parts) do
            if part:IsA("BasePart") then
                set_ui_property(part, "Material", palette.logo_material)
                set_ui_property(part, "Color", palette.brand_text)
                if part:IsA("UnionOperation") then part.UsePartColor = true end
                part.CastShadow = false
                part.Anchored = true
            end
        end
        for _, descendant in ipairs(model:GetDescendants()) do
            if descendant:IsA("LuaSourceContainer") then descendant:Destroy() end
        end

        local world = library:create("WorldModel", {Parent = viewport})
        model.Parent = world
        local logo_camera = library:create("Camera", {Parent = viewport})
        viewport.CurrentCamera = logo_camera
        local center = model:IsA("BasePart") and model.Position or model:GetPivot().Position
        local orbit_radius = 4.5
        -- The logo faces along Z. Keep the readable face still between short turns.
        local phase = math.pi / 2
        local elapsed = 0
        local function update()
            logo_camera.CFrame = CFrame.lookAt(center + vec3(math.cos(phase) * orbit_radius, 0, math.sin(phase) * orbit_radius), center)
        end
        update()
        library:connection(run.RenderStepped, function(dt)
            if screen.Enabled and viewport.Visible and not ui.reduce then
                elapsed = (elapsed + dt) % 7
                local t = clamp((elapsed - 4.8) / 2, 0, 1)
                local angle = math.pi / 2 + 2 * math.pi * (t * t * (3 - 2 * t))
                if phase ~= angle then
                    phase = angle
                    update()
                end
            end
        end)
    end

    local function pointer_inside(object, point)
        local top = object.AbsolutePosition
        local size = object.AbsoluteSize
        return point.X >= top.X and point.X <= top.X + size.X
            and point.Y >= top.Y and point.Y <= top.Y + size.Y
    end

    -- The three adjacent hit regions share a single, always-visible surface.
    local function create_window_controls(parent)
        local spec = ui.windowButtons
        local group = library:create("Frame", {
            Parent = parent, Name = "WindowControls", BorderSizePixel = 0, ZIndex = 4,
            BackgroundTransparency = 1, AnchorPoint = vec2(1, 0.5),
            Position = dim2(1, -spec.inset, 0, header_height / 2),
        })
        -- Leave the full touch targets active beyond the top and bottom of the bar.
        local surface = library:create("Frame", {
            Parent = group, Name = "Surface", BorderSizePixel = 0, BackgroundColor3 = palette.raised,
            AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0),
            Size = dim2(1, -2 * spec.surfacePad, 0, spec.height),
        })
        liquid.face(surface, "group", ui.pill)
        local surface_height = spec.height
        local swell = liquid.spring(surface, "group", 0, function(p)
            surface.Size = dim2(1, -2 * spec.surfacePad + 6 * p, 0, surface_height + 2 * p)
        end)
        group.MouseEnter:Connect(function() if not uis.TouchEnabled then swell(1, 17, 0.42) end end)
        group.MouseLeave:Connect(function() swell(0, 17, 0.6) end)
        local actions = {
            {name = "Minimize", icon = ui.icons.minus, size = 18},
            {name = "Maximize", icon = ui.icons.square, size = 14},
            {name = "Close", icon = ui.icons.close, size = 16},
        }
        local held, consumed, hover_id
        local function cancel_hover()
            hover_id = nil
        end
        for _, action in ipairs(actions) do
            local arrange = action.name == "Maximize"
            local button = library:create("TextButton", {
                Parent = group, Name = action.name, Text = "", AutoButtonColor = false,
                BorderSizePixel = 0, BackgroundTransparency = 1,
            })
            local highlight = library:create("Frame", {
                Parent = button, Name = "Highlight", BorderSizePixel = 0, BackgroundTransparency = 1,
                BackgroundColor3 = action.name == "Close" and palette.confirm_text or palette.heading_text,
                AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0),
            })
            round_panel(highlight, ui.pill)
            local icon = ui.icon(button, "Symbol", action.icon, action.size, palette.heading_text)
            icon.ZIndex = 2
            liquid.press(button, icon, 0.06)
            local function update_highlight()
                local pressed = button.GuiState == Enum.GuiState.Press
                local hover = button.GuiState == Enum.GuiState.Hover and uis:GetLastInputType() ~= Enum.UserInputType.Touch
                local active = hover or gui_service.SelectedObject == button
                local duration = pressed and 0.06 or 0.13
                swell(pressed and 1.55 or hover and 1 or 0, 17, hover and 0.42 or 0.6)
                motion(highlight, {BackgroundTransparency = pressed and 0.80 or active and 0.89 or 1}, duration)
                if action.name == "Close" then
                    motion(icon, {ImageColor3 = (active or pressed) and palette.confirm_text or palette.heading_text}, duration)
                end
            end
            button:GetPropertyChangedSignal("GuiState"):Connect(update_highlight)
            button.SelectionGained:Connect(update_highlight)
            button.SelectionLost:Connect(update_highlight)
            button.MouseEnter:Connect(function()
                if not arrange or active_theme ~= "IpadOS" or uis:GetLastInputType() == Enum.UserInputType.Touch then return end
                local ticket = {}
                hover_id = ticket
                task.delay(0.62, function()
                    if hover_id == ticket and group.Parent and parent.Interactable and not held
                        and not library.current_open and not active_dropdown and not actions.menu_open then
                        actions.show_menu()
                    end
                end)
            end)
            if arrange then button.MouseLeave:Connect(cancel_hover) end
            button.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
                hover_id, held, consumed = nil, input, nil
                if not arrange or active_theme ~= "IpadOS" then return end
                local start = input.Position
                task.delay(0.48, function()
                    if held ~= input or not group.Parent or not parent.Interactable or (input.Position - start).Magnitude > 12 then return end
                    consumed = input
                    actions.show_menu()
                end)
            end)
            button.Activated:Connect(function(input)
                if actions.menu_open or (consumed and consumed == input) then return end
                cancel_hover()
                local activate = actions[action.name]
                if activate then activate() end
            end)
        end
        local current_pitch
        function actions.fit(narrow)
            local pitch = narrow and spec.compactPitch or spec.pitch
            if current_pitch == pitch then return end
            current_pitch = pitch
            surface_height = narrow and 36 or spec.height
            surface.Size = dim2(1, -2 * spec.surfacePad, 0, surface_height)
            local padding = 2 + (narrow and spec.surfacePad or 0)
            group.Size = dim_offset(pitch * #actions + 2 * padding, spec.height)
            for index, action in ipairs(actions) do
                local button = group[action.name]
                button.Position = dim_offset(padding + (index - 1) * pitch, 0)
                button.Size = dim_offset(pitch, spec.height)
                button.Highlight.Size = dim_offset(min(30, pitch - 2), 28)
            end
        end
        actions.fit(parent.AbsoluteSize.X < ui.compactAt)
        group.MouseLeave:Connect(cancel_hover)
        library:connection(uis.InputEnded, function(input)
            if held == input then held = nil end
        end)
        library:connection(uis.WindowFocusReleased, function()
            held = nil
            cancel_hover()
            if actions.menu_open then library:close_element() end
        end)
        return group, actions, cancel_hover
    end

    -- Only arrange this window. Keep the same targets on small screens, dimming
    -- layouts that cannot fit a usable set of controls.
    function ipad.layout_menu(screen, controls, actions, views)
        local menu = {open = false}
        local layer = library:create("Frame", {
            Parent = screen, Name = "WindowLayouts", ZIndex = 30, Size = dim2(1, 0, 1, 0),
            BackgroundTransparency = 1, Visible = false,
        })
        local outside = library:create("TextButton", {
            Parent = layer, Name = "Dismiss", Size = dim2(1, 0, 1, 0), Text = "",
            BackgroundTransparency = 1, AutoButtonColor = false, Modal = true,
        })
        local width, height = 216, 208
        local panel = library:create("Frame", {
            Parent = layer, Name = "Arrange", Size = dim_offset(width, height), ZIndex = 2,
            AnchorPoint = vec2(1, 0), BorderSizePixel = 0, Active = true,
            BackgroundColor3 = hex("FAFCFF"), BackgroundTransparency = 0.04,
        })
        round_panel(panel, ui.radius.popover, hex("FFFFFF"), 0.18)
        ipad.surface(panel, {blur = "Heavy", alpha = 0.42, frost = true, modal = layer})
        modal_shadow(panel)
        liquid.face(panel, "panel", ui.radius.popover, {noShadow = true})
        local scale = library:create("UIScale", {Parent = panel})
        local tiles, labels = {}, {}
        local function label(text, y)
            labels[#labels+1] = library:create("TextLabel", {
                Parent = panel, BackgroundTransparency = 1, Text = text, FontFace = fonts.font,
                Position = dim_offset(14, y), Size = dim_offset(width - 28, 16), TextSize = ui.type.caption,
                TextColor3 = hex("545E70"), TextXAlignment = Enum.TextXAlignment.Left,
            })
            labels[#labels+1] = library:create("Frame", {
                Parent = panel, BackgroundColor3 = hex("5E6471"), BackgroundTransparency = 0.82,
                Position = dim_offset(14, y + 63), Size = dim_offset(width - 28, 1), BorderSizePixel = 0,
            })
        end
        label("Move & Resize", 10)
        label("Fill & Arrange", 83)
        local function tile(name, x, y, wide, sx, sy, ax, ay)
            local button = library:create("TextButton", {
                Parent = panel, Name = name, Text = "", TextSize = ui.type.body, TextColor3 = palette.heading_text,
                Position = dim_offset(x, y), Size = dim_offset(wide and 192 or 48, 42),
                BackgroundTransparency = 1, BackgroundColor3 = hex("7891AD"), AutoButtonColor = false,
                BorderSizePixel = 0, FontFace = fonts.small,
            })
            round_panel(button, ui.radius.selection)
            if wide then
                button.TextXAlignment = Enum.TextXAlignment.Left
                library:create("UIPadding", {Parent = button, PaddingLeft = dim(0, 31)})
                ui.icon(button, "Layout", ui.icons.sidebar, 18, palette.heading_text, dim2(0, -18, 0.5, 0))
            else
                local icon = library:create("Frame", {
                    Parent = button, Name = "Layout", BackgroundTransparency = 1,
                    Position = dim_offset(12, 12), Size = dim_offset(24, 18), BorderSizePixel = 0,
                })
                round_panel(icon, 4, hex("20242B"))
                local fill = library:create("Frame", {
                    Parent = icon, Name = "Fill", Size = dim_offset(math.round(20 * sx), math.round(14 * sy)),
                    Position = dim2(ax, 2 - ax * 4, ay, 2 - ay * 4), AnchorPoint = vec2(ax, ay),
                    BackgroundColor3 = hex("20242B"), BorderSizePixel = 0,
                })
                round_panel(fill, 2)
            end
            tiles[name] = button
            button:GetPropertyChangedSignal("GuiState"):Connect(function()
                local state = button.GuiState
                motion(button, {BackgroundTransparency = state == Enum.GuiState.Press and 0.65
                    or (state == Enum.GuiState.Hover and 0.81 or 1)}, 0.12)
            end)
            button.Activated:Connect(function()
                if not menu.open or not button.Interactable then return end
                library:close_element()
                actions.arrange(name)
            end)
        end
        tile("Left", 12, 28, false, 0.5, 1, 0, 0)
        tile("Right", 60, 28, false, 0.5, 1, 1, 0)
        tile("Top", 108, 28, false, 1, 0.5, 0, 0)
        tile("Bottom", 156, 28, false, 1, 0.5, 0, 1)
        tile("Fill", 12, 101, false, 1, 1, 0, 0)
        tile("Center", 60, 101, false, 0.63, 0.66, 0.5, 0.5)
        tile("WideLeft", 108, 101, false, 0.67, 1, 0, 0)
        tile("WideRight", 156, 101, false, 0.67, 1, 1, 0)
        tile("Navigation", 12, 155, true, 0.3, 1, 0, 0)

        local bar = library:create("Frame", {
            Parent = panel, Name = "MenuBar", BorderSizePixel = 0, Position = dim_offset(0, -46),
            Size = dim_offset(width, 40), BackgroundColor3 = hex("F9FBFF"), BackgroundTransparency = 0.08,
        })
        round_panel(bar, ui.pill, hex("FFFFFF"), 0.12)
        ipad.surface(bar, {blur = "Heavy", alpha = 0.42, frost = true, modal = layer})
        ipad.shadow(bar, 8, 2, 0.18)
        liquid.face(bar, "group", ui.pill, {noShadow = true})
        local indicator = library:create("Frame", {
            Parent = bar, Name = "Highlight", BackgroundColor3 = palette.selected_tab, BorderSizePixel = 0,
            Position = dim_offset(4, 4), Size = dim_offset(104, 32),
        })
        liquid.face(indicator, "lens", ui.pill)
        local list = library:create("ScrollingFrame", {
            Parent = panel, Name = "Views", BackgroundTransparency = 1, BorderSizePixel = 0,
            Position = dim_offset(8, 8), ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarImageColor3 = palette.muted, ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            CanvasSize = dim2(), VerticalScrollBarInset = Enum.ScrollBarInset.None,
        })
        local divider = library:create("Frame", {
            Parent = panel, Name = "ViewDivider", BackgroundColor3 = palette.border, BorderSizePixel = 0,
            Position = dim2(0, 14, 1, -58), Size = dim2(1, -28, 0, 1),
        })
        -- Measure each destination. Only a menu that actually overflows needs a scroll bar.
        local view_height, scroll = height, 0
        local function prepare_views(room)
            list:ClearAllChildren()
            local chrome = 72
            local limit = math.max(ui.menu.row, room - chrome)
            local y, focus, offsets = 0, 1, {0}
            for _, tab in ipairs(views) do
                local source = tab.items.button
                if not source.Parent or not source.Visible then continue end
                local selected = tab.items.tab_holder.Visible
                local row = ui.option(list, tab.items.name.Text, ui.type.body)
                local h = ui.option_height(row, width - 66)
                row.Name = "Tab"
                row.Size = dim2(1, 0, 0, h)
                row.Position = dim_offset(0, y)
                ui.paint_option(row, selected)
                if selected then focus = #offsets end
                row.Activated:Connect(function()
                    library:close_element()
                    tab.open_tab()
                end)
                y += h
                offsets[#offsets + 1] = y
            end
            -- Start on complete rows around the selected item, including wrapped labels.
            local count = #offsets - 1
            local span = min(count, 6)
            local first = clamp(focus - floor(span / 2), 1, count - span + 1)
            local last = first + span - 1
            while last > first and offsets[last + 1] - offsets[first] > limit do
                if focus - first > last - focus then first += 1 else last -= 1 end
            end
            scroll = offsets[first]
            local visible = min(limit, offsets[last + 1] - scroll)
            list.Size = dim_offset(width - 16, visible)
            list.CanvasSize = dim_offset(0, y)
            list.ScrollBarThickness = y > visible and 2 or 0
            view_height = visible + chrome
        end
        local function select_page(view)
            local h = view and view_height or height
            panel.Size = dim_offset(width, h)
            tiles.Navigation.Position = dim_offset(12, h - 53)
            list.Visible, divider.Visible = view, view
            if view then list.CanvasPosition = vec2(0, math.round(scroll * scale.Scale)) end
            for _, item in ipairs(labels) do item.Visible = not view end
            for name, item in pairs(tiles) do item.Visible = not view or name == "Navigation" end
            motion(indicator, {Position = dim_offset(view and 4 or 108, 4)}, 0.16)
        end
        for i, name in ipairs({"View", "Window"}) do
            local command = library:create("TextButton", {
                Parent = bar, Name = name, Text = name, FontFace = fonts.font, TextSize = ui.type.body,
                TextColor3 = hex("17181B"), BackgroundTransparency = 1, ZIndex = 2,
                Position = dim_offset(4 + (i-1) * 104, 0), Size = dim_offset(104, 40),
            })
            command.Activated:Connect(function() select_page(i == 1) end)
        end
        outside.Activated:Connect(function(input)
            if not menu.open then return end
            library:close_element()
            if not input then return end
            for _, action in ipairs(actions) do
                if pointer_inside(controls[action.name], input.Position) then
                    actions[action.name]()
                    return
                end
            end
        end)
        function menu.set_visible(show, from_edge)
            if show == menu.open then return end
            if show then library:close_element(menu) end
            menu.open, actions.menu_open = show, show
            bar.Visible = show and from_edge == true
            layer.Visible = show
            if not show then return end
            local bounds = screen.AbsoluteSize
            local pos = controls.AbsolutePosition - screen.AbsolutePosition
            local extra = bar.Visible and 46 or 0
            if bar.Visible then prepare_views(bounds.Y - extra - 16) end
            local maximum = bar.Visible and max(height, view_height) + extra or height
            local factor = min(1, max(0.1, (bounds.X - 16) / width), max(0.1, (bounds.Y - 16) / maximum))
            scale.Scale = factor
            select_page(bar.Visible)
            local main = controls.Parent
            local anchor = main.AbsolutePosition - screen.AbsolutePosition
            local x = bar.Visible and anchor.X + (main.AbsoluteSize.X + width * factor)/2 or pos.X + controls.AbsoluteSize.X
            local y = bar.Visible and anchor.Y + 8 or pos.Y + controls.AbsoluteSize.Y + ui.space.sm
            local right = clamp(x, width * factor + 8, max(width * factor + 8, bounds.X - 8))
            local top = clamp(y, 8, max(8, bounds.Y - maximum * factor - 8)) + extra * factor
            panel.Position = dim_offset(right, top - 7)
            for name, button in pairs(tiles) do
                local available, title = actions.can_arrange(name)
                button.Interactable = available
                if name == "Navigation" then
                    button.Text = title
                    button.TextTransparency = available and 0 or 0.55
                    button.Layout.ImageTransparency = button.TextTransparency
                    button.Layout.Rotation = title == "Use Tab Bar" and 90 or 0
                else
                    button.Layout.UIStroke.Transparency = available and 0 or 0.72
                    button.Layout.Fill.BackgroundTransparency = available and 0 or 0.72
                end
            end
            -- Animate the origin so a scale change never clamps the selected row out of view.
            motion(panel, {Position = dim_offset(right, top)}, 0.2)
        end
        return menu
    end

    local function create_restore_control(screen, restore)
        local gui = library:create("ScreenGui", {
            Parent = screen.Parent, Name = "WindowRestore", Enabled = false, ResetOnSpawn = false,
            ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets, SafeAreaCompatibility = Enum.SafeAreaCompatibility.None,
            DisplayOrder = screen.DisplayOrder + 1,
        })
        library.restore_gui = gui
        local target = library:create("TextButton", {
            Parent = gui, Name = "RestoreGesture", Text = "", AutoButtonColor = false,
            AnchorPoint = vec2(0.5, 1), Position = dim2(0.5, 0, 1, -1), Size = dim_offset(176, 32),
            BackgroundTransparency = 1,
        })
        local bar = library:create("Frame", {
            Parent = target, Name = "Bar", AnchorPoint = vec2(0.5, 0.5),
            Position = dim2(0.5, 0, 1, -7), Size = dim_offset(136, 4),
            BorderSizePixel = 0, BackgroundColor3 = rgb(255, 255, 255),
        })
        round_panel(bar, ui.pill)
        local pointer, start_y
        local function reset_pointer()
            pointer = nil
            if gui.Enabled and target.Interactable then
                motion(bar, {Position = dim2(0.5, 0, 1, -7)}, 0.12)
            end
        end
        local function activate()
            if not gui.Enabled or not target.Interactable then return end
            pointer = nil
            restore()
        end
        gui:GetPropertyChangedSignal("Enabled"):Connect(function() pointer = nil end)
        target.InputBegan:Connect(function(input)
            if pointer or not gui.Enabled or not target.Interactable then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                pointer, start_y = input, input.Position.Y
            end
        end)
        library:connection(uis.InputChanged, function(input)
            if not pointer or not gui.Enabled or not target.Interactable then return end
            if (input == pointer and input.UserInputType == Enum.UserInputType.Touch)
                or (input.UserInputType == Enum.UserInputType.MouseMovement and pointer.UserInputType == Enum.UserInputType.MouseButton1) then
                local drag = clamp(start_y - input.Position.Y, 0, 17)
                bar.Position = dim2(0.5, 0, 1, -7 - drag)
                if drag >= 17 then activate() end
            end
        end)
        library:connection(uis.InputEnded, function(input)
            if not pointer then return end
            if input == pointer or (input.UserInputType == Enum.UserInputType.MouseButton1
                and pointer.UserInputType == Enum.UserInputType.MouseButton1) then
                if start_y - input.Position.Y >= 17 then activate() else reset_pointer() end
            end
        end)
        library:connection(uis.WindowFocusReleased, function()
            if pointer then reset_pointer() end
        end)
        target.Activated:Connect(activate)
        return gui, target, bar
    end

    function library:window(properties)
        local cfg = {
            suffix = properties.suffix or properties.Suffix or "tech";
            name = properties.name or properties.Name or "nebula";
            game_name = properties.gameInfo or properties.game_info or properties.GameInfo or "Milenium for Counter-Strike: Global Offensive";
            size = dim_offset(776, 558);
            selected_tab;
            items = {};
            tween;
        }

        library.items = library:create("ScreenGui", {
            Name = "\0", Enabled = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
            SafeAreaCompatibility = Enum.SafeAreaCompatibility.None, ResetOnSpawn = false,
        })
        parent_menu(library.items)
        local screen = library.items
        local state = {single_column = false, pages = {}, views = {}, touch = uis.TouchEnabled}
        window_layouts[cfg] = state

        library.other = library:create("ScreenGui", {
            Parent = library.items.Parent, Name = "\0", Enabled = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, ResetOnSpawn = false,
        })
        library.notifications_gui = library:create("ScreenGui", {
            Parent = library.items.Parent, Name = "\0", Enabled = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, ResetOnSpawn = false,
        })

        local items = cfg.items
        items.main = library:create("Frame", {
            Parent = screen, Size = cfg.size, Name = "Millenium",
            Position = dim2(0.5, 0, 0.5, 0), AnchorPoint = vec2(0.5, 0.5),
            BorderSizePixel = 0, BackgroundColor3 = palette.window,
        })
        menu_screens[items.main] = screen
        round_panel(items.main, menu_corner_radius, palette.window_border)
        ipad.surface(items.main, {blur = "Heavy", alpha = 0.34, shared = true, frost = true, shadow = {20, 6, 0.18}})
        liquid.face(items.main, "window", menu_corner_radius)
        library:apply_acrylic(items.main)
        local visual_scale = library:create("UIScale", {Parent = items.main, Scale = 1})
        local controls, actions, cancel_hover = create_window_controls(items.main)
        items.window_controls = controls
        notification_controls = controls
        -- Recheck an active stack after moving the window, without tweening every frame.
        local reposition_pending = false
        controls:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
            if reposition_pending or not notifications.notifs[1] then return end
            reposition_pending = true
            task.delay(0.15, function()
                reposition_pending = false
                if controls.Parent and items.main.Interactable then notifications:refresh_notifs() end
            end)
        end)
        local center = dim2(0.5, 0, 0.5, 0)
        local home_position = center
        local shown, moving, maximized = true, false, false
        local normal_size, normal_position, geometry_tween, geometry_target
        local input_state = {}
        window_inputs[items.main] = input_state
        function input_state.can_move()
            return shown and not moving and not maximized and not geometry_tween
        end
        function input_state.can_drag(point)
            if point.Y > items.main.AbsolutePosition.Y + (state.compact and 44 or header_height) then return false end
            if pointer_inside(items.multi_holder, point) or pointer_inside(items.search.Parent, point) then return false end
            if active_theme == "IpadOS" and pointer_inside(items.menu_edge, point) then return false end
            local resize = input_state.resize_handle
            return input_state.can_move() and not pointer_inside(controls, point)
                and not (state.compact and pointer_inside(items.profile, point))
                and not (resize and resize.Visible and pointer_inside(resize, point))
        end
        local function stop_window_input()
            if input_state.stop_drag then input_state.stop_drag() end
            if input_state.stop_resize then input_state.stop_resize() end
        end

        items.side_frame = library:create("Frame", {
            Parent = items.main, Name = "Sidebar", Size = dim2(0, sidebar_width, 1, 0),
            BorderSizePixel = 0, BackgroundColor3 = palette.sidebar,
        })
        local outer_radius, square = dim(0, menu_corner_radius), dim(0, 0)
        local sidebar_corner = library:create("UICorner", {
            Parent = items.side_frame, TopLeftRadius = outer_radius, BottomRightRadius = square,
        })
        ipad.surface(items.side_frame, {blur = "Medium", alpha = 0.44, shared = true})
        liquid.face(items.side_frame, "sidebar", menu_corner_radius)
        local sidebar_divider = library:create("Frame", {
            Parent = items.side_frame, Position = dim2(1, -1, 0, 0),
            Size = dim2(0, 1, 1, 0), BackgroundColor3 = palette.line, BorderSizePixel = 0, BackgroundTransparency = 0.5,
        })

        items.title = library:create("ViewportFrame", {
            Parent = items.side_frame, Name = "Logo",
            BackgroundTransparency = 1, Ambient = rgb(180, 180, 180), LightDirection = vec3(-1, -2, -1),
        })
        items.title_label = library:create("TextLabel", {
            Parent = items.side_frame, Name = "Title", FontFace = fonts.bold,
            Text = "AntiLua", TextColor3 = palette.brand_text,
            TextSize = 20, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, BackgroundTransparency = 1,
        })
        local brand_label = items.title_label
        -- Measure at native even font sizes, never scale the letters during a resize.
        -- The viewport has transparent sides around the resting 3D logo.
        local function measure_brand()
            local function variant(text_size, logo, inset, gap)
                local text = ui.width(brand_label.Text, brand_label.FontFace, text_size)
                return {
                    text_size = text_size, logo = logo, inset = inset, gap = gap,
                    text = text, width = logo - inset + gap + text,
                }
            end
            return {
                variant(ui.type.title, 38, 8, 2),
                variant(ui.type.heading, 32, 7, 0),
                variant(ui.type.body, 24, 5, 0),
            }
        end
        local brand_sizes = measure_brand()
        local function profile_text_width()
            return min(216, 44 + max(ui.width(lp.DisplayName, fonts.font, 16), ui.width("@" .. lp.Name, fonts.regular, 12)))
        end
        local compact_profile_width = profile_text_width()
        local function extra_text()
            local box = measure_text("Mg", fonts.small, ui.type.body, 200)
            return max(0, (box and box.Y or ui.type.body) - ui.type.body)
        end
        local extra = extra_text()

        items.button_holder = library:create("ScrollingFrame", {
            Parent = items.side_frame, Name = "Tabs", BackgroundTransparency = 1,
            Position = dim2(0, 0, 0, header_height + 5), Size = dim2(1, 0, 1, -145),
            BorderSizePixel = 0, CanvasSize = dim2(), ScrollBarThickness = 2,
            ScrollBarImageColor3 = palette.line, AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
        })
        cfg.button_holder = items.button_holder
        local nav_layout = library:create("UIListLayout", {
            Parent = items.button_holder, Padding = dim(0, 5), SortOrder = Enum.SortOrder.LayoutOrder,
        })
        library:create("UIPadding", {
            Parent = items.button_holder, PaddingLeft = dim(0, 10), PaddingRight = dim(0, 10),
        })
        state.tabs = {}
        state.sections = {}
        nav_layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            if state.destination and not paused_layouts[screen] then
                liquid.navigation(state, cfg, state.destination, false)
            end
        end)
        local function layout_navigation()
            local compact, width = state.compact, state.nav_width
            local count = #state.tabs
            local gap = compact and 4 or (state.shallow and 2 or 4)
            local space = max(0, width - 20 - gap * max(0, count - 1))
            local wide, small = 0, 0
            for _, tab in ipairs(state.tabs) do
                wide += tab.width
                small += tab.dense_width
            end
            -- Use spare horizontal padding before dropping the default icons.
            local sides = max(1, 2 * count)
            local trim = compact and max(0, math.ceil((wide - space) / sides)) or 0
            local dense = compact and (width < 480 or trim > 6)
            local pad = dense and clamp(floor((space - small) / sides), 6, 12) or -trim
            local length = (dense and small or wide) + 2 * pad * count
            length += 20 + gap * max(0, count - 1)
            local horizontal = compact and min(width, length) or width
            nav_layout.Padding = dim(0, gap)
            local nav_top = compact and 50 or (state.shallow and 54 or header_height + ui.space.sm)
            items.button_holder.Position = dim_offset(floor((width - horizontal) / 2), nav_top)
            items.button_holder.Size = compact and dim_offset(horizontal, ui.navigation.hit) or dim2(1, 0, 1, -nav_top - (state.shallow and 56 or 72))
            for _, heading in ipairs(state.sections) do heading.Visible = not compact end
            for _, tab in ipairs(state.tabs) do tab.update(dense, pad) end
            task.defer(function()
                if state.destination and items.button_holder.Parent then
                    liquid.navigation(state, cfg, state.destination, false)
                end
            end)
            if cfg.selected_tab then
                task.defer(ui.reveal_tab, items.button_holder, cfg.selected_tab[1])
            end
        end
        state.fit_tabs = layout_navigation
        local nav_edges = ui.strip_edges(items.side_frame, palette.sidebar)
        nav_edges(items.button_holder)

        items.profile = library:create("TextButton", {
            Text = "", AutoButtonColor = false,
            Parent = items.side_frame, Name = "Profile", AnchorPoint = vec2(0, 1),
            Position = dim2(0, 10, 1, -ui.space.xs), Size = dim2(1, -20, 0, 56),
            BorderSizePixel = 0, BackgroundTransparency = 1,
        })
        local profile_rule = library:create("Frame", {
            Parent = items.profile, Name = "Divider", BackgroundColor3 = palette.line,
            Position = dim_offset(8, -4), Size = dim2(1, -16, 0, 1), BorderSizePixel = 0,
        })
        items.ProfileImage = library:create("ImageLabel", {
            Parent = items.profile, Name = "Avatar", Position = dim2(0, 9, 0, 10),
            Size = dim2(0, 35, 0, 35), BorderSizePixel = 0, BackgroundColor3 = palette.line,
            Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(lp.UserId),
        })
        round_panel(items.ProfileImage, ui.pill)
        for index, value in ipairs({lp.DisplayName, "@" .. lp.Name}) do
            library:create("TextLabel", {
                Name = index == 1 and "DisplayName" or "Username",
                Parent = items.profile, BackgroundTransparency = 1, FontFace = index == 1 and fonts.font or fonts.regular,
                Text = value, TextSize = index == 1 and 16 or 12, TextColor3 = index == 1 and palette.profile_text or palette.profile_handle,
                Position = dim2(0, 53, 0, 7 + (index - 1) * 19), Size = dim2(1, -55, 0, 21),
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            })
        end
        -- Full account details are available when a narrow layout hides part of the name.
        local account
        local function set_profile_action()
            local profile = items.profile
            local needs_detail = not profile.Username.Visible or not profile.Username.TextFits or not profile.DisplayName.TextFits
            profile.Interactable, profile.Selectable = needs_detail, needs_detail
            if not needs_detail and account and account.open then account.set_visible(false) end
        end
        for _, label in ipairs({items.profile.Username, items.profile.DisplayName}) do
            label:GetPropertyChangedSignal("TextFits"):Connect(set_profile_action)
            label:GetPropertyChangedSignal("Visible"):Connect(set_profile_action)
        end
        set_profile_action()
        items.profile.Activated:Connect(function()
            if not account then
                account = {}
                local detail = library:create("CanvasGroup", {
                    Name = "AccountDetails", BackgroundColor3 = palette.surface, BorderSizePixel = 0,
                })
                round_panel(detail, ui.radius.popover, palette.border, 0.3)
                local name = library:create("TextLabel", {
                    Parent = detail, BackgroundTransparency = 1, Text = lp.DisplayName,
                    TextSize = ui.type.body, FontFace = fonts.font, TextColor3 = palette.text,
                    Position = dim_offset(16, 11), Size = dim2(1, -32, 0, 24),
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                })
                library:create("TextLabel", {
                    Parent = detail, BackgroundTransparency = 1, Text = "@" .. lp.Name,
                    TextSize = ui.type.detail, FontFace = fonts.regular, TextColor3 = palette.muted,
                    Position = dim_offset(16, 36), Size = dim2(1, -32, 0, 22),
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                })
                local width = max(206, ui.width(name.Text, fonts.font, ui.type.body) + 32,
                    ui.width("@" .. lp.Name, fonts.regular, ui.type.detail) + 32)
                account.set_visible = ui.popup(cfg, account, items.profile, detail, width, 72)
            end
            account.set_visible(not account.open)
        end)
        items.multi_holder = library:create("Frame", {
            Parent = items.main, Name = "SubTabs", BackgroundTransparency = 1,
            Position = dim2(0, sidebar_width + 13, 0, 0),
            Size = dim2(0.57, -(sidebar_width + 26) * 0.57, 0, header_height),
        })
        cfg.multi_holder = items.multi_holder
        state.page_edges = ui.strip_edges(items.multi_holder, palette.window)

        local search_box = library:create("Frame", {
            Parent = items.main, Name = "SearchBox", BackgroundColor3 = palette.raised,
            BorderSizePixel = 0, AnchorPoint = vec2(1, 0), Position = dim2(1, -15, 0, 12),
            Size = dim2(0.43, -(sidebar_width + 26) * 0.43, 0, 35),
        })
        liquid.face(search_box, "group", ui.pill)
        create_search_icon(search_box)
        items.search = library:create("TextBox", {
            Parent = search_box, Name = "Search", FontFace = fonts.regular,
            BackgroundTransparency = 1, Text = "", PlaceholderText = "Search",
            PlaceholderColor3 = palette.search_placeholder, TextColor3 = palette.text, ClearTextOnFocus = false,
            TextSize = ui.type.body, TextXAlignment = Enum.TextXAlignment.Left,
            Position = dim2(0, ui.search.inset, 0, 0), Size = dim2(1, -52, 1, 0),
        })
        items.clear_search = ui.search_field(search_box, items.search, ui.search.inset)
        local search_target = library:create("TextButton", {
            Parent = search_box, Name = "OpenSearch", Text = "", Size = dim2(1, 0, 1, 0),
            BackgroundTransparency = 1, Visible = false, AutoButtonColor = false,
        })
        items.global_fade = library:create("Frame", {
            Parent = items.main, Visible = false, BackgroundTransparency = 1,
            Position = dim2(0, sidebar_width, 0, header_height),
            Size = dim2(1, -sidebar_width, 1, -header_height), ZIndex = 2,
        })

        local game_info = properties.gameInfo or properties.game_info or properties.GameInfo
        if game_info and game_info ~= "" then
            items.info = library:create("Frame", {
                Parent = items.main, BackgroundTransparency = 1, AnchorPoint = vec2(0, 1),
                Position = dim2(0, sidebar_width + 15, 1, -3), Size = dim2(1, -sidebar_width - 30, 0, 20),
            })
            items.game = library:create("TextLabel", {
                Parent = items.info, FontFace = fonts.small, BackgroundTransparency = 1,
                Text = game_info, TextColor3 = palette.muted, TextSize = ui.type.caption, Size = dim2(1, 0, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
            })
        end

        items.content = library:create("Frame", {
            Parent = items.main, Name = "Content", BackgroundTransparency = 1, BorderSizePixel = 0,
        })

        -- An odd window on an even viewport otherwise lands at half a pixel.
        -- Keep the logical centre for docking and drag bounds, snap just its edge.
        local function align_origin()
            if moving or visual_scale.Scale ~= 1 then return end
            local pos, size, bounds = items.main.Position, items.main.Size, screen.AbsoluteSize
            local function axis(origin, span, viewport)
                local center = viewport * origin.Scale + origin.Offset
                local width = viewport * span.Scale + span.Offset
                if width < 1 then return 0.5 end
                return (center - math.round(center - width / 2)) / width
            end
            items.main.AnchorPoint = vec2(axis(pos.X, size.X, bounds.X), axis(pos.Y, size.Y, bounds.Y))
        end
        items.main:GetPropertyChangedSignal("Position"):Connect(align_origin)

        local function layout()
            align_origin()
            local bounds, size_spec = screen.AbsoluteSize, items.main.Size
            local size = vec2(bounds.X * size_spec.X.Scale + size_spec.X.Offset, bounds.Y * size_spec.Y.Scale + size_spec.Y.Offset)
            local glass = active_theme == "IpadOS"
            local narrow = size.X < ui.compactAt
            local compact = narrow or (glass and state.tab_bar == true)
            local shallow = not compact and size.Y < 366
            local density_changed = state.shallow ~= shallow
            state.shallow = shallow
            actions.fit(narrow)
            local navigation_width = compact and 0 or clamp(floor(size.X * 0.2), (shallow and 164 or sidebar_width) + min(60, extra * 5), 248)
            local navigation_height = compact and 96 or 0
            local top = navigation_height + header_height
            local footer = items.info and 25 or 10
            local margin = max(compact and 14 or 16,
                floor((size.X - navigation_width - 1064) / 2))

            items.side_frame.Size = compact and dim2(1, 0, 0, navigation_height) or dim2(0, navigation_width, 1, 0)
            -- Only round corners on the window perimeter, including in top tab bar mode.
            if state.compact ~= compact then
                sidebar_corner.TopRightRadius = compact and outer_radius or square
                sidebar_corner.BottomLeftRadius = compact and square or outer_radius
            end
            sidebar_divider.Position = compact and dim2(0, 0, 1, -1) or dim2(1, -1, 0, 0)
            sidebar_divider.Size = compact and dim2(1, 0, 0, 1) or dim2(0, 1, 1, 0)
            -- Match the outer edges of the avatar and the 10px cross, including their
            -- transparent padding. Touch and mouse hit regions have different widths.
            local spec = ui.windowButtons
            local control_width = controls.Size.X.Offset
            local inset, profile_inset = spec.inset, spec.inset
            if narrow then
                local close = controls.Close
                local cross_right = close.Position.X.Offset + close.Size.X.Offset / 2 + 5
                inset = spec.compactEdge - (control_width - cross_right)
                profile_inset = spec.compactEdge - 3
            end
            local mid = compact and 26 or floor(header_height / 2)
            controls.Position = dim2(1, -inset, 0, mid)
            local strip = compact and size.X or navigation_width
            local brand = brand_sizes[1]
            local profile_room = floor((strip - brand.width) / 2) - profile_inset - ui.space.sm
            local avatar_only = compact and (size.X < 470 or profile_room < 110)
            local profile_width = avatar_only and 36 or min(compact_profile_width, profile_room)
            local left = compact and profile_inset + profile_width + ui.space.sm or ui.space.sm
            local right = strip - ui.space.sm - (compact and inset + control_width - spec.surfacePad or 0)
            if avatar_only then
                for index = 2, #brand_sizes do
                    if floor((strip + brand.width) / 2) <= right then break end
                    brand = brand_sizes[index]
                end
                if brand == brand_sizes[#brand_sizes] then right += ui.space.sm - ui.space.xs end
            end
            local mark_width = brand.width - brand.text
            local label_width = min(brand.text, max(0, right - left - mark_width))
            if compact and label_width < brand.text then label_width = 0 end
            local visual_width = mark_width + label_width
            -- Center the visible logo and wordmark on the full header. The controls
            -- only constrain the edges when the centered title would overlap them.
            local centered = floor((strip - visual_width) / 2)
            local brand_left = clamp(centered, left, max(left, right - visual_width)) - brand.inset
            local label_left = brand_left + brand.logo + brand.gap
            local brand_top = mid - brand.logo / 2
            items.title.Visible = right - left >= mark_width
            brand_label.Visible = label_width > 0
            items.title.Position = dim_offset(brand_left, brand_top)
            items.title.Size = dim_offset(brand.logo, brand.logo)
            brand_label.TextSize = brand.text_size
            brand_label.Position = dim_offset(label_left, brand_top)
            brand_label.Size = dim_offset(label_width, brand.logo)

            local nav_width = compact and floor(size.X) or navigation_width
            items.button_holder.ScrollingDirection = compact and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
            items.button_holder.AutomaticCanvasSize = compact and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
            nav_layout.FillDirection = compact and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
            items.button_holder.ScrollBarThickness = compact and 0 or 2

            profile_rule.Visible = not compact
            items.profile.AnchorPoint = compact and vec2(0, 0) or vec2(0, 1)
            items.profile.Position = compact and dim_offset(profile_inset, mid - 18) or dim2(0, 10, 1, -ui.space.xs)
            items.profile.Size = compact and dim_offset(profile_width, 36) or dim2(1, -20, 0, shallow and 44 or 56)
            items.ProfileImage.Position = compact and dim_offset(3, 3) or dim_offset(6, shallow and 6 or 12)
            items.ProfileImage.Size = compact and dim_offset(30, 30) or dim_offset(32, 32)
            for _, label in ipairs(items.profile:GetChildren()) do
                if label:IsA("TextLabel") then
                    label.Visible = not avatar_only
                    local handle = label.Name == "Username"
                    label.Position = dim_offset(compact and 40 or ui.navigation.leading, compact and (handle and 17 or 2) or (shallow and (handle and 21 or 2) or (handle and 26 or 8)))
                    label.Size = avatar_only and dim2() or dim2(1, compact and -42 or -46, 0, compact and 18 or 22)
                end
            end

            local body_width = size.X - navigation_width
            local search_right = compact and margin or max(margin, inset + control_width + ui.space.md)
            local search_width = compact and clamp(floor(size.X * 0.33), 102, 244)
                or clamp(floor((body_width - search_right + margin) * 0.39), 132, 288)
            local full_search = compact and state.same_title
            local gap = compact and ui.space.sm or ui.space.lg
            local available = body_width - margin - search_right - gap
            -- A few pixels of search padding should not force a tab into overflow.
            if not compact then
                search_width = min(search_width, max(108 + extra * 4, available - (state.tab_width or 0)))
            end
            local tiny = not full_search and ((compact and size.X < 388 + extra * 12)
                or available - search_width < (state.tab_minimum or 0))
            local expanded = tiny and (state.searching or items.search.Text ~= "")
            search_box:SetAttribute("CompactSearch", tiny)
            if full_search then search_width = body_width - 2 * margin end
            if tiny then search_width = expanded and body_width - margin - search_right or ui.search.height end
            search_target.Visible = tiny and not expanded
            items.search.Visible = not search_target.Visible
            items.multi_holder.Visible = not expanded and not full_search
            search_box.SearchIcon.Position = dim2(0, search_target.Visible and ui.search.height / 2 or 20, 0.5, 0)
            local tab_width = max(1, available - search_width)
            local center_y = navigation_height + floor(header_height / 2)
            items.multi_holder.Position = dim_offset(navigation_width + margin, center_y - floor(ui.tab.height / 2))
            items.multi_holder.Size = dim_offset(tab_width, ui.tab.height)
            search_box.Position = dim2(1, -search_right, 0, center_y - ui.search.height / 2)
            search_box.Size = dim_offset(search_width, ui.search.height)
            -- Page padding leaves 8px around the scroll clip and 3px for the scrollbar.
            items.content.Position = dim_offset(navigation_width + margin - 8, top)
            items.content.Size = dim2(1, -navigation_width - margin * 2 + 19, 1, -top - footer)
            if items.info then
                items.info.Position = dim2(0, navigation_width + margin, 1, -4)
                items.info.Size = dim2(1, -navigation_width - margin - (state.touch and 46 or 34), 0, 20)
            end

            local single_column = body_width - margin * 2 < (shallow and 506 or ui.pairAt) + extra * 16
            local nav_changed = density_changed or state.compact ~= compact or state.nav_width ~= nav_width
            if state.compact ~= compact then items.button_holder.CanvasPosition = vec2() end
            if state.compact ~= compact or state.single_column ~= single_column then
                state.compact, state.single_column = compact, single_column
                for _, refresh in ipairs(state.pages) do refresh() end
            end
            if nav_changed then
                state.nav_width = nav_width
                layout_navigation()
            end
        end
        state.layout = layout
        -- Tiled desktop layouts reserve additional space for the status overlay.
        local function desktop_inset(bounds)
            if state.touch or bounds.X < 960 then return 0 end
            return clamp(floor((bounds.Y - 640) / 2), 0, 56)
        end
        local function maximized_frame()
            -- CoreUISafeInsets already excludes the Roblox top bar.
            local bounds = screen.AbsoluteSize
            local padding = 2 * ui.space.sm
            return dim_offset(max(1, bounds.X - padding), max(1, bounds.Y - padding)), center
        end

        local function stop_geometry(finish)
            if not geometry_tween then return end
            local active = geometry_tween
            geometry_tween = nil
            active:Cancel()
            if finish then
                items.main.Position = geometry_target.Position
                items.main.Size = geometry_target.Size
            end
        end

        local function fit_window()
            local bounds = screen.AbsoluteSize
            if bounds.X <= 1 or bounds.Y <= 1 then return end
            stop_window_input()
            stop_geometry(false)
            local width = max(1, bounds.X - (bounds.X < 600 and 16 or 24))
            local height = max(1, bounds.Y - (bounds.Y < 400 and 12 or 24))
            local desired_width = bounds.X * cfg.size.X.Scale + cfg.size.X.Offset
            local desired_height = bounds.Y * cfg.size.Y.Scale + cfg.size.Y.Offset
            if state.touch then
                desired_width = max(desired_width, min(820, width))
                desired_height = max(desired_height, min(650, height))
            end
            normal_size = dim_offset(clamp(desired_width, 1, width), clamp(desired_height, 1, height))
            normal_position, home_position = center, center
            local next_size = normal_size
            if maximized then next_size, home_position = maximized_frame() end
            items.main.Size = next_size
            if shown and not moving then items.main.Position = home_position end
            layout()
            library:close_element()
        end

        library:connection(screen:GetPropertyChangedSignal("AbsoluteSize"), fit_window)
        library:connection(items.main:GetPropertyChangedSignal("Size"), layout)
        fit_window()
        ipad.bind(sidebar_corner, function()
            if actions.menu_open then library:close_element() end
            layout()
        end)
        ui.on_text_change(brand_label, function()
            brand_sizes = measure_brand()
            extra = extra_text()
            compact_profile_width = profile_text_width()
            if brand_label.Parent then layout() end
        end)
        task.spawn(load_logo, items.title, screen)
        search_target.Activated:Connect(function()
            state.searching = true
            layout()
            items.search:CaptureFocus()
        end)
        items.search.FocusLost:Connect(function()
            state.searching = false
            if search_box:GetAttribute("CompactSearch") then layout() end
        end)
        library:connection(uis.InputBegan, function(input)
            if input.KeyCode ~= Enum.KeyCode.Escape or section_key_capture or not screen.Enabled then return end
            if active_dropdown then
                active_dropdown.set_visible(false)
            elseif #library.open_popups > 0 then
                library.open_popups[#library.open_popups].set_visible(false)
            elseif library.current_open then
                library:close_element()
            elseif items.search:IsFocused() then
                items.search.Text = ""
                items.search:ReleaseFocus()
            elseif not uis:GetFocusedTextBox() and liquid.last_card and visible_in(liquid.last_card.items.outline, screen) then
                liquid.last_card.reveal(false)
            end
        end)
        library:connection(items.search:GetPropertyChangedSignal("Text"), function()
            library:close_element()
            if search_box:GetAttribute("CompactSearch") and not items.search:IsFocused() then layout() end
            refresh_search(cfg)
        end)
        liquid.search(cfg, state, search_box, layout)
        library:draggify(items.main)
        items.resize_handle = library:resizify(items.main)

        local restore_gui, restore_target, restore_bar = create_restore_control(screen, function() cfg.toggle_menu(true) end)
        items.restore_bar = restore_target
        local progress = library:create("NumberValue", {Parent = screen, Name = "MinimizeProgress"})
        local window_tween, draw_frame
        progress.Changed:Connect(function()
            if draw_frame then draw_frame(progress.Value) end
        end)
        local function cancel_window_motion()
            local active = window_tween
            window_tween, draw_frame = nil, nil
            if active then active:Cancel() end
        end
        screen.Destroying:Once(function()
            paused_layouts[screen] = nil
            cancel_window_motion()
            stop_geometry(false)
        end)

        local function animate_window(destination, restoring, finished)
            if ui.reduce then
                items.main.Position = destination
                visual_scale.Scale = restoring and 1 or 0.08
                finished()
                return
            end
            local bounds = screen.AbsoluteSize
            local width, height = max(1, bounds.X), max(1, bounds.Y)
            local origin = items.main.Position
            local start_x, start_y = origin.X.Scale * width + origin.X.Offset, origin.Y.Scale * height + origin.Y.Offset
            local delta_x = destination.X.Scale * width + destination.X.Offset - start_x
            local delta_y = destination.Y.Scale * height + destination.Y.Offset - start_y
            -- The same arc lifts off on minimize and settles just above home on restore.
            local distance = max(0, restoring and -delta_y or delta_y)
            local lift = min(12, distance * 0.04)
            local rise = math.sqrt(distance + lift) + math.sqrt(lift)
            local vertical_curve = rise * rise
            local side_curve = abs(delta_x) < 24 and (delta_x <= 0 and 44 or -44) or 0
            if restoring then side_curve *= min(1, distance / 100) end
            local initial_scale = visual_scale.Scale
            local final_scale = restoring and 1 or 0.08

            progress.Value = 0
            draw_frame = function(t)
                local bend = t * (1 - t)
                local x = start_x + delta_x * t + side_curve * bend
                local y = start_y + delta_y * t - vertical_curve * bend
                local zoom = restoring and t + 1.45 * t * bend or t * t * (3 - 2 * t)
                items.main.Position = dim2(x / width, 0, y / height, 0)
                visual_scale.Scale = initial_scale + (final_scale - initial_scale) * zoom
            end
            local travel = tween_service:Create(progress,
                TweenInfo.new(restoring and 0.52 or 0.42, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Value = 1})
            window_tween = travel
            travel.Completed:Once(function(result)
                if result == Enum.PlaybackState.Completed and window_tween == travel then
                    window_tween, draw_frame = nil, nil
                    items.main.Position = destination
                    visual_scale.Scale = final_scale
                    finished()
                end
            end)
            travel:Play()
        end

        function cfg.is_minimized()
            return not shown or not screen.Enabled
        end

        function cfg.toggle_menu(bool)
            if applying_settings[coroutine.running()] then return end
            bool = not not bool
            if shown == bool and screen.Enabled == bool then return end
            if shown == bool and moving then return end
            local was_moving = moving
            shown, moving = bool, true
            paused_layouts[screen] = paused_layouts[screen] or {}
            stop_window_input()
            stop_geometry(true)
            cancel_window_motion()
            cancel_hover()
            items.main.Interactable = false
            local dock = dim2(0.5, 0, 1, max(38, screen.AbsoluteSize.Y * 0.08))
            if bool then
                restore_target.Interactable = false
                if restore_gui.Enabled then
                    motion(restore_bar, {
                        Position = dim2(0.5, 0, 1, -7 - min(107, screen.AbsoluteSize.Y * 0.1)),
                        BackgroundTransparency = 1,
                    }, 0.22)
                end
                if not screen.Enabled then
                    items.main.Position = dock
                    visual_scale.Scale = 0.08
                    screen.Enabled = true
                end
                animate_window(home_position, true, function()
                    moving = false
                    restore_gui.Enabled = false
                    items.main.Position = home_position
                    align_origin()
                    local pending = paused_layouts[screen]
                    paused_layouts[screen] = nil
                    for refresh in pairs(pending) do task.defer(refresh) end
                    items.main.Interactable = true
                end)
            else
                library:close_element()
                items.search:ReleaseFocus()
                if not was_moving then home_position = items.main.Position end
                restore_gui.Enabled = false
                animate_window(dock, false, function()
                    moving = false
                    screen.Enabled = false
                    restore_bar.Position = dim2(0.5, 0, 1, -7)
                    restore_bar.BackgroundTransparency = 1
                    restore_target.Interactable = true
                    restore_gui.Enabled = true
                    motion(restore_bar, {BackgroundTransparency = 0}, 0.17)
                end)
            end
        end

        function actions.Close() library:unload_menu() end
        function actions.Minimize() cfg.toggle_menu(false) end
        local function animate_geometry(size, position)
            items.resize_handle.Visible = not maximized
            local symbol = controls.Maximize.Symbol
            symbol.Image = maximized and ui.icons.restore or ui.icons.square
            geometry_target = {Size = size, Position = position}
            if ui.reduce then
                items.main.Size, items.main.Position = size, position
                return
            end
            local animation = tween_service:Create(items.main, TweenInfo.new(0.29, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), geometry_target)
            geometry_tween = animation
            animation.Completed:Once(function()
                if geometry_tween == animation then geometry_tween = nil end
            end)
            animation:Play()
        end
        function actions.Maximize()
            if moving then return end
            stop_window_input()
            stop_geometry(true)
            library:close_element()
            if not maximized then
                normal_size, normal_position = items.main.Size, items.main.Position
            end
            maximized = not maximized
            if maximized then
                animate_geometry(maximized_frame())
            else
                animate_geometry(normal_size, normal_position)
            end
        end

        local layouts = {
            Left = {0.5, 1, 0, 0}, Right = {0.5, 1, 1, 0},
            Top = {1, 0.5, 0, 0}, Bottom = {1, 0.5, 0, 1},
            WideLeft = {2/3, 1, 0, 0}, WideRight = {2/3, 1, 1, 0},
        }
        local function tile_bounds(mode)
            local bounds, spec = screen.AbsoluteSize, layouts[mode]
            local inset = desktop_inset(bounds)
            local w = floor((bounds.X - 8) * spec[1]) - 8
            local h = floor((bounds.Y - inset - 8) * spec[2]) - 8
            local x = 8 + w/2 + spec[3] * (bounds.X - 16 - w)
            local y = inset + 8 + h/2 + spec[4] * (bounds.Y - inset - 16 - h)
            return w, h, x, y
        end
        function actions.can_arrange(mode)
            if mode == "Navigation" then
                local forced = items.main.AbsoluteSize.X < ui.compactAt
                return not forced, state.compact and "Use Sidebar" or "Use Tab Bar"
            elseif mode == "Fill" then
                return not maximized
            elseif mode == "Center" then
                return true
            end
            local w, h = tile_bounds(mode)
            return w >= 340 and h >= 320
        end
        function actions.arrange(mode)
            if moving or active_theme ~= "IpadOS" or not actions.can_arrange(mode) then return end
            stop_window_input()
            stop_geometry(true)
            if mode == "Navigation" then
                state.tab_bar = not state.tab_bar
                layout()
            elseif mode == "Fill" then
                actions.Maximize()
            elseif mode == "Center" then
                maximized = false
                local bounds = screen.AbsoluteSize
                animate_geometry(dim_offset(max(1, min(cfg.size.X.Offset, bounds.X - 24)),
                    max(1, min(cfg.size.Y.Offset, bounds.Y - 24))), center)
            else
                maximized = false
                local w, h, x, y = tile_bounds(mode)
                animate_geometry(dim_offset(w, h), dim_offset(x, y))
            end
        end
        local layout_menu
        function actions.show_menu(from_edge)
            if moving or not shown or active_theme ~= "IpadOS" then return end
            stop_window_input()
            stop_geometry(true)
            if not layout_menu then layout_menu = ipad.layout_menu(screen, controls, actions, state.views) end
            layout_menu.set_visible(true, from_edge)
        end

        -- The edge gesture belongs to the window, never to the game screen.
        local edge = library:create("Frame", {
            Parent = items.main, Name = "MenuEdge", BackgroundTransparency = 1,
            Size = dim2(0.6, 0, 0, 8), Position = dim2(0.2, 0, 0, 0), ZIndex = 3, Visible = false,
        })
        items.menu_edge = edge
        local edge_version = 0
        ipad.bind(edge, function(enabled)
            edge_version += 1
            edge.Visible = enabled
        end)
        edge.MouseEnter:Connect(function()
            if not edge.Visible or uis:GetLastInputType() ~= Enum.UserInputType.MouseMovement then return end
            edge_version += 1
            local version = edge_version
            task.delay(0.32, function()
                if edge.Parent and edge.Visible and edge_version == version and not library.current_open
                    and not active_dropdown and not uis:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                    actions.show_menu(true)
                end
            end)
        end)
        edge.MouseLeave:Connect(function() edge_version += 1 end)
        edge.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.Touch then return end
            local start = input.Position
            local follow
            follow = input.Changed:Connect(function()
                local delta = input.Position - start
                if input.UserInputState == Enum.UserInputState.End or input.UserInputState == Enum.UserInputState.Cancel
                    or not edge.Parent or not edge.Visible or abs(delta.X) > 28 then
                    follow:Disconnect()
                elseif delta.Y >= 16 then
                    follow:Disconnect()
                    actions.show_menu(true)
                end
            end)
        end)

        local owner = library
        setmetatable(cfg, owner)
        task.defer(function()
            if library == owner and owner.items == screen and screen.Parent then
                owner:init_config(cfg)
            end
        end)
        return cfg
    end
    -- Resizing or turning the device invalidates a tab animation's old destination.
    local tab_motion = setmetatable({}, {__mode = "k"})
    function ui.move_tabs(target, properties, seconds)
        local previous = tab_motion[target]
        if previous then
            tab_motion[target] = nil
            previous:Cancel()
        end
        if not properties then return end
        if not seconds or ui.reduce then
            for key, value in pairs(properties) do target[key] = value end
            return
        end
        local tween = tween_service:Create(target, TweenInfo.new(seconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), properties)
        tab_motion[target] = tween
        tween.Completed:Once(function()
            if tab_motion[target] == tween then tab_motion[target] = nil end
        end)
        tween:Play()
    end

    -- Keep the current destination visible when a strip fills up or changes direction.
    function ui.reveal_tab(strip, button, animate)
        if not button or not strip.Visible or not button.Visible then return end
        ui.move_tabs(strip)
        local is_x = strip.ScrollingDirection == Enum.ScrollingDirection.X
        local start = button.AbsolutePosition - strip.AbsolutePosition
        local origin = is_x and start.X or start.Y
        local length = is_x and button.AbsoluteSize.X or button.AbsoluteSize.Y
        local extent = is_x and strip.AbsoluteWindowSize.X or strip.AbsoluteWindowSize.Y
        if extent < 1 then return end
        local gutter = is_x and min(ui.tab.overflow, max(0, floor((extent - length) / 2))) or 0
        local delta = origin < gutter and origin - gutter or max(0, origin + length - extent + gutter)
        if delta ~= 0 then
            local pos = strip.CanvasPosition
            local length_max = max(0, (is_x and strip.AbsoluteCanvasSize.X or strip.AbsoluteCanvasSize.Y) - extent)
            local value = clamp((is_x and pos.X or pos.Y) + delta, 0, length_max)
            local target = is_x and vec2(value, 0) or vec2(0, value)
            ui.move_tabs(strip, {CanvasPosition = target}, animate and 0.18)
        end
    end

    -- Keep the two edge hints fixed while their tab strip scrolls beneath them.
    -- One pair is shared by every page in a window.
    function ui.strip_edges(host, color)
        local active, links = nil, {}
        local edge = ui.tab.overflow
        local function arrow(back)
            local button = library:create("TextButton", {
                Parent = host, Name = back and "PreviousTabs" or "NextTabs", Text = "",
                AutoButtonColor = false, BackgroundColor3 = color, Visible = false, ZIndex = 3,
                BorderSizePixel = 0, AnchorPoint = vec2(back and 0 or 1, 0),
            })
            library:create("UIGradient", {
                Parent = button, Rotation = back and 0 or 180,
                Transparency = numseq({numkey(0, 0), numkey(0.74, 0), numkey(1, 1)}),
            })
            local image = back and ui.icons.chevronLeft or ui.icons.chevronRight
            local icon = ui.icon(button, "Chevron", image, 16, palette.muted)
            local inset = floor(edge / 3)
            icon.Position = dim2(back and 0 or 1, back and inset or -inset, 0.5, 0)
            button.Activated:Connect(function()
                if not active then return end
                local width, start = active.AbsoluteWindowSize.X, active.AbsolutePosition.X
                local nearest, distance = nil, math.huge
                for _, tab in ipairs(active:GetChildren()) do
                    if tab:IsA("TextButton") and tab.Visible then
                        local x = tab.AbsolutePosition.X - start
                        local gap = back and edge - x or x + tab.AbsoluteSize.X - (width - edge)
                        if gap > 0 and gap < distance then nearest, distance = tab, gap end
                    end
                end
                if nearest and nearest.AbsoluteSize.X <= width - 2 * edge then
                    ui.reveal_tab(active, nearest, true)
                else
                    local step = max(1, width - 2 * edge)
                    local x = clamp(active.CanvasPosition.X + (back and -step or step), 0, max(0, active.AbsoluteCanvasSize.X - width))
                    ui.move_tabs(active, {CanvasPosition = vec2(x, 0)}, 0.18)
                end
            end)
            return button
        end
        local left, right = arrow(true), arrow(false)
        local function update()
            local scrollable = active.ScrollingDirection == Enum.ScrollingDirection.X and active.Visible
            local x, width = active.CanvasPosition.X, active.AbsoluteWindowSize.X
            left.Visible = scrollable and x > 1
            right.Visible = scrollable and x + width < active.AbsoluteCanvasSize.X - 1
            if not left.Visible and not right.Visible then return end
            local position = active.Position
            left.Position = position
            right.Position = position + dim2(active.Size.X.Scale, active.Size.X.Offset, 0, 0)
            -- Cover orphaned glyphs when only a sliver of an adjacent tab remains.
            local before, after = edge, edge
            local origin = active.AbsolutePosition.X
            for _, tab in ipairs(active:GetChildren()) do
                if not tab:IsA("TextButton") or not tab.Visible then continue end
                local first = tab.AbsolutePosition.X - origin
                local last = first + tab.AbsoluteSize.X
                if left.Visible and first < edge and last > edge and last < edge + 30 then before = last end
                if right.Visible and last > width - edge and first < width - edge and first > width - edge - 30 then
                    after = width - first
                end
            end
            left.Size = dim2(0, before + 5, active.Size.Y.Scale, active.Size.Y.Offset)
            right.Size = dim2(0, after + 5, active.Size.Y.Scale, active.Size.Y.Offset)
        end
        return function(strip)
            for _, link in ipairs(links) do link:Disconnect() end
            table.clear(links)
            active = strip
            for _, key in ipairs({"CanvasPosition", "AbsoluteWindowSize", "AbsoluteCanvasSize", "Position", "ScrollingDirection"}) do
                insert(links, strip:GetPropertyChangedSignal(key):Connect(update))
            end
            update()
        end
    end

    -- Only supply defaults for recognised destinations. Caller-supplied assets take priority.
    ui.destinations = {
        overview = ui.icons.overview, home = ui.icons.home, dashboard = ui.icons.overview,
        settings = ui.icons.settings, profile = ui.icons.profile, account = ui.icons.profile,
        appearance = ui.icons.appearance, general = ui.icons.appearance, interface = ui.icons.interface,
        themes = ui.icons.themes, notifications = ui.icons.bell, shortcuts = ui.icons.shortcuts,
        players = ui.icons.players, visuals = ui.icons.visuals, audio = ui.icons.audio,
        music = ui.icons.music, configs = ui.icons.configs, configurations = ui.icons.configs,
        tools = ui.icons.tools, favorites = ui.icons.favorites, help = ui.icons.help, about = ui.icons.about,
    }
    -- Track and lens live below the text. Animating only the glass keeps glyphs
    -- at their native pixel size while a selection is moving or being dragged.
    function liquid.travel(lens, bar)
        local x, y, width, height = {x = 0,v = 0}, {x = 0,v = 0}, {x = 0,v = 0}, {x = 0,v = 0}
        local settled, tx, ty, tw, th, drag
        local function draw(dt, snap)
            local a, b, c, d
            if snap then
                x.x, y.x, width.x, height.x = tx, ty, tw, th
                x.v, y.v, width.v, height.v = 0, 0, 0, 0
            else
                local speed, damping = bar and (2 * pi / (drag and 0.2 or 0.4)) or (drag and 40 or 14),
                    bar and 0.85 or (drag and 1 or 0.75)
                a = liquid.step(x, tx, speed, damping, dt)
                b = liquid.step(y, ty, speed, damping, dt)
                c = liquid.step(width, tw, 2 * pi / 0.25, 1, dt)
                d = liquid.step(height, th, 2 * pi / 0.25, 1, dt)
            end
            local sx = min(0.15, abs(x.v) * 0.00017)
            local sy = min(0.15, abs(y.v) * 0.00017)
            local w = math.round(width.x * (1 + sx - sy * 0.25))
            local h = math.round(height.x * (1 + sy - sx * 0.25))
            -- Snap the leading edge, not the centre of an odd-width lens.
            lens.Position = dim_offset(math.round(x.x - w / 2), math.round(y.x - h / 2))
            lens.Size = dim_offset(w, h)
            return a or b or c or d
        end
        return function(cx, cy, w, h, animate, dragging)
            tx, ty, tw, th, drag = cx, cy, w, h, dragging
            if animate and settled and not ui.reduce then
                liquid.run(lens, "travel", draw)
            else
                draw(0, true)
            end
            settled = true
        end
    end

    function liquid.scrub(strip, button, entries, move, choose)
        local sliding = false
        button.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            local horizontal = strip.ScrollingDirection == Enum.ScrollingDirection.X
            if input.UserInputType == Enum.UserInputType.Touch and
                (horizontal and strip.AbsoluteCanvasSize.X > strip.AbsoluteWindowSize.X + 1
                or not horizontal and strip.AbsoluteCanvasSize.Y > strip.AbsoluteWindowSize.Y + 1) then return end
            local start = input.Position
            local candidate
            sliding = false
            liquid.capture(strip, input, function(event)
                local point = event.Position
                if not sliding and abs(horizontal and point.X - start.X or point.Y - start.Y) < 5 then return end
                sliding = true
                local best = math.huge
                for _, entry in ipairs(entries) do
                    local tab = entry.button or entry.items.button
                    local center = tab.AbsolutePosition + tab.AbsoluteSize * 0.5
                    local distance = abs(horizontal and center.X - point.X or center.Y - point.Y)
                    if distance < best then candidate, best = entry, distance end
                end
                if candidate then move(candidate) end
            end, function(cancelled)
                if not sliding then return end
                choose(not cancelled and candidate or nil)
                task.defer(function() sliding = false end)
            end)
        end)
        return function() return sliding end
    end

    function liquid.navigation(state, owner, destination, animate, dragging)
        local button = destination.items.button
        local lens = state.lens
        if not lens then
            lens = library:create("Frame", {
                Name = "ActiveTab", Parent = button, ZIndex = 0, AnchorPoint = vec2(),
                BackgroundColor3 = palette.selected_tab, BorderSizePixel = 0,
            })
            liquid.face(lens, "lens", ui.pill)
            state.lens, state.glide = lens, liquid.travel(lens, true)
        end
        local w, h = button.AbsoluteSize.X, button.AbsoluteSize.Y
        if w < 1 or h < 1 then return end
        local cover = state.compact and ui.navigation.pill or h
        local x, y = w * 0.5, h * 0.5
        if button ~= lens.Parent then
            local from = lens.AbsolutePosition + lens.AbsoluteSize / 2 - button.AbsolutePosition
            local size = lens.AbsoluteSize
            lens.Parent = button
            if animate then state.glide(from.X, from.Y, size.X, size.Y, false) end
        end
        local extra = dragging and 4 or 0
        state.glide(x, y, w + extra, cover + extra, animate, dragging)
        if not dragging then state.destination = destination end
    end

    function library:tab(properties)
        local name = properties.name or properties.Name
        local cfg = {
            name = name or "visuals",
            icon = properties.icon or properties.Icon or ui.destinations[string.lower(name or "")] or "rbxassetid://101391159909398",
            tabs = properties.tabs or properties.Tabs or {"Main", "Misc.", "Settings"},
            pages = {},
            items = {},
        }
        local items = cfg.items
        local state = window_layouts[self]
        items.tab_holder = library:create("CanvasGroup", {
            Name = "TabContent", BackgroundTransparency = 1, Visible = false, Size = dim2(1, 0, 1, 0),
        })

        items.button = library:create("TextButton", {
            Parent = self.items.button_holder, Name = cfg.name, Text = "",
            AutoButtonColor = false, BackgroundTransparency = 1,
            BorderSizePixel = 0, Size = dim2(1, 0, 0, 39),
        })
        -- Keep the tap target full-height while the selected background stays optically centered.
        items.highlight = library:create("Frame", {
            Parent = items.button, Name = "SelectionFill", BackgroundColor3 = palette.selected_tab,
            AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0),
            Size = dim2(1, 0, 1, 0), BorderSizePixel = 0, BackgroundTransparency = 1,
        })
        local highlight_corner = library:create("UICorner", {Parent = items.highlight})
        ui.hover(items.button, function() return self.selected_tab and self.selected_tab[1] == items.button end, items.highlight)

        items.icon = library:create("ImageLabel", {
            Parent = items.button, ImageColor3 = palette.muted, Image = cfg.icon,
            Position = dim2(0, 14, 0.5, -ui.navigation.icon / 2), Size = dim_offset(ui.navigation.icon, ui.navigation.icon), BackgroundTransparency = 1,
        })
        library:apply_theme(items.icon, "accent", "ImageColor3")

        items.name = library:create("TextLabel", {
            Parent = items.button, Text = cfg.name, FontFace = fonts.small, TextColor3 = palette.nav_text,
            Position = dim2(0, 42, 0, 0), Size = dim2(1, -50, 1, 0), BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, TextSize = ui.type.body,
        })
        local normal_size = ui.text_size(cfg.name, ui.type.body)
        local custom_icon = properties.icon ~= nil or properties.Icon ~= nil
        local inset = ui.navigation.leading + ui.navigation.inset
        local tab = {}
        local function measure()
            tab.natural = ui.width(cfg.name, fonts.font, normal_size)
            tab.width = clamp(tab.natural + inset + 1, 64, 324)
            tab.label_width = nil
            tab.dense_width = clamp(tab.natural + (custom_icon and 32 or 0) + 1, 34, 228)
        end
        measure()
        function tab.update(dense, pad)
            items.icon.Visible = not dense or custom_icon
            items.name.TextXAlignment = state.compact and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
            items.highlight.Size = state.compact and dim2(1, 0, 0, ui.navigation.pill) or dim2(1, 0, 1, 0)
            highlight_corner.CornerRadius = ui.pill
            items.icon.Position = dim2(0, (dense and 4 or 14) + pad, 0.5, -ui.navigation.icon / 2)
            local left = (dense and (custom_icon and 32 or 0) or ui.navigation.leading) + pad
            local right = dense and pad or ui.navigation.inset + pad
            items.name.Position = dim_offset(left, 0)
            items.name.Size = dim2(1, -left - right, 1, 0)
            local width = (dense and tab.dense_width or tab.width) + 2 * pad
            items.name.TextWrapped = true
            if state.compact then
                items.button.Size = dim_offset(width, ui.navigation.hit)
                return
            end
            -- A long destination can occupy several lines in the sidebar.
            local usable = max(1, state.nav_width - 20 - left - right)
            if tab.label_width ~= usable then
                tab.label_width = usable
                local bounds = tab.natural > usable and measure_text(cfg.name, fonts.font, normal_size, usable - 1)
                tab.height = max(ui.navigation.row, bounds and math.ceil(bounds.Y) + 14 or 0)
            end
            items.button.Size = dim2(1, 0, 0, tab.height)
        end
        insert(state.tabs, tab)
        state.fit_tabs()

        -- Page changes use the fluid tab pattern. A single page is a heading.
        local single = #cfg.tabs == 1
        -- The tab content already renders as a group. Fade only clipped content, never the header.
        local tab_screen = library.items
        local mask = library:create("UIGradient", {Parent = items.tab_holder, Rotation = 90, Enabled = false})
        local last_top, last_bottom, last_height
        local function update_mask(page)
            if not page.Visible or paused_layouts[tab_screen] then return end
            local height, y = page.AbsoluteWindowSize.Y, page.CanvasPosition.Y
            local top = y > 1
            local bottom = y + height < page.AbsoluteCanvasSize.Y - 1
            if last_height == height and last_top == top and last_bottom == bottom then return end
            last_height, last_top, last_bottom = height, top, bottom
            mask.Enabled = height > 2 and (top or bottom)
            if not mask.Enabled then return end
            local edge = min(0.25, 16 / height)
            mask.Transparency = numseq({
                numkey(0, top and 1 or 0), numkey(edge, 0),
                numkey(1 - edge, 0), numkey(1, bottom and 1 or 0),
            })
        end
        local spec = ui.tab
        local pad = single and 0 or spec.padding
        local strip = library:create("ScrollingFrame", {
            Name = "SubTabButtons", Visible = false, BackgroundTransparency = 1, BorderSizePixel = 0,
            Position = dim2(), Size = dim2(1, 0, 0, spec.height),
            CanvasSize = dim2(), ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X,
            ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
        })
        items.multi_section_button_holder = strip
        local indicator, track, glide
        local rail = ui.search.height
        if not single then
            track = library:create("Frame", {
                Parent = strip, Name = "PageTrack", BorderSizePixel = 0, ZIndex = 0,
                BackgroundColor3 = palette.raised, Position = dim_offset(0, (spec.height - rail) / 2),
                Size = dim_offset(0, rail),
            })
            liquid.face(track, "track", ui.pill)
            indicator = library:create("Frame", {
                Parent = strip, Name = "ActivePage", BorderSizePixel = 0, ZIndex = 1,
                AnchorPoint = vec2(), BackgroundColor3 = palette.selected_tab,
            })
            liquid.face(indicator, "lens", ui.pill)
            glide = liquid.travel(indicator, false)
        end
        local mark_x, mark_width
        local function select_mark(button, animate, dragging)
            if not indicator then return end
            local width, x = button.Size.X.Offset, button.Position.X.Offset
            if animate and not dragging then ui.reveal_tab(strip, button, true) end
            if not dragging and mark_x == x and mark_width == width then return end
            mark_x, mark_width = not dragging and x or nil, width
            local grow = dragging and 4 or 0
            glide(x + width * 0.5, spec.height / 2, max(1, width - 6 + grow), rail - 6 + grow, animate, dragging)
        end
        local function text_width(label, size)
            local active = ui.width(label, single and fonts.bold or fonts.font, size)
            local width = max(active, ui.width(label, fonts.small, size)) + pad * 2
            return width + width % 2
        end
        local widths = {}
        local x, widest = 0, 0

        for _, name in cfg.tabs do
            local data = setmetatable({items = {}}, library)
            local multi_items = data.items
            local label = single and name == "Main" and cfg.name or name
            local font_size = ui.text_size(label, single and ui.type.title or ui.type.tab)
            local width = text_width(label, font_size)
            insert(widths, width)
            widest = max(widest, width)
            data.button = library:create("TextButton", {
                Parent = strip, Name = name, Text = label, AutoButtonColor = false,
                FontFace = fonts.small, TextSize = font_size, TextColor3 = palette.muted,
                BorderSizePixel = 0, BackgroundTransparency = 1, Active = not single, Selectable = not single,
                Position = dim_offset(x, 0), Size = dim_offset(width, spec.height), ZIndex = 2,
            })
            x += width
            strip.CanvasSize = dim_offset(x, 0)
            if not single then
                track.Size = dim_offset(x, rail)
                local function hover(inside)
                    if cfg.current_multi ~= data then
                        motion(data.button, {TextColor3 = inside and palette.heading_text or palette.muted}, 0.12)
                    end
                end
                data.button.MouseEnter:Connect(function() hover(true) end)
                data.button.MouseLeave:Connect(function() hover(false) end)
            end
            data.page = library:create("ScrollingFrame", {
                Name = "Page", Active = true, ClipsDescendants = true, Visible = false,
                Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
                CanvasSize = dim2(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 3,
                ScrollBarImageColor3 = palette.border, VerticalScrollBarInset = Enum.ScrollBarInset.Always,
                ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            })
            library:create("UIListLayout", {
                Parent = data.page, Padding = dim(0, 11), SortOrder = Enum.SortOrder.LayoutOrder,
            })
            library:create("UIPadding", {
                Parent = data.page, PaddingTop = dim(0, ui.space.sm), PaddingBottom = dim(0, 12),
                PaddingLeft = dim(0, 8), PaddingRight = dim(0, 8),
            })

            local function scroll_changed()
                update_mask(data.page)
            end
            for _, key in ipairs({"CanvasPosition", "AbsoluteWindowSize", "AbsoluteCanvasSize"}) do
                data.page:GetPropertyChangedSignal(key):Connect(scroll_changed)
            end
            data.text = data.button
            multi_items.button, multi_items.name, multi_items.tab = data.button, data.text, data.page
            page_windows[data.page] = state
            page_entrances[data.page] = {}
            data.parent = data:sub_tab({}).items.tab_parent

            function data.open_page()
                local previous = cfg.current_multi
                if previous == data then return end
                if previous then
                    motion(previous.text, {TextColor3 = palette.muted}, 0.14)
                    previous.button.FontFace = fonts.small
                    previous.page.Visible = false
                    previous.page.Parent = library.cache
                end
                motion(data.text, {TextColor3 = palette.heading_text}, 0.14)
                data.button.FontFace = single and fonts.bold or fonts.font
                select_mark(data.button, previous and strip.Visible)
                data.page.Parent = items.tab_holder
                data.page.Visible = true
                cfg.current_multi = data
                update_mask(data.page)
                library:close_element()
                if items.tab_holder.Visible then
                    refresh_search(self)
                    play_page_entrance(items.tab_holder, data.page)
                end
            end
            local sliding = not single and liquid.scrub(strip, data.button, cfg.pages, function(entry)
                select_mark(entry.button, true, true)
            end, function(entry)
                if entry then entry.open_page() end
                if cfg.current_multi then select_mark(cfg.current_multi.button, true) end
            end)
            data.button.Activated:Connect(function()
                if not sliding or not sliding() then data.open_page() end
            end)
            insert(cfg.pages, data)
        end

        if cfg.pages[1] then cfg.pages[1].open_page() end
        local function reveal_selection()
            if not strip.Visible or not cfg.current_multi then return end
            ui.reveal_tab(strip, cfg.current_multi.button)
            ui.reveal_tab(self.items.button_holder, items.button)
        end
        -- Keep a selected caption clear of both scroll arrows. Wrap only as a last resort.
        local function fit_pages()
            if not strip.Visible or defer_window_layout(tab_screen, fit_pages) then return end
            local extent = floor(strip.AbsoluteWindowSize.X)
            if extent < 2 then return end
            local limit = not single and x > extent and max(1, extent - 2 * spec.overflow) or extent
            local offset = 0
            for i, page in ipairs(cfg.pages) do
                local button = page.button
                local width = min(limit, widths[i])
                local wrap = width < widths[i]
                button.TextWrapped = wrap
                button.TextTruncate = wrap and Enum.TextTruncate.AtEnd or Enum.TextTruncate.None
                button.Position = dim_offset(offset, 0)
                button.Size = dim_offset(width, button.Size.Y.Offset)
                offset += width
            end
            strip.CanvasSize = dim_offset(offset, 0)
            if track then track.Size = dim_offset(offset, rail) end
            if cfg.current_multi then
                select_mark(cfg.current_multi.button, false)
                update_mask(cfg.current_multi.page)
            end
            reveal_selection()
        end
        local function fit_header()
            local same = single and (cfg.tabs[1] == "Main" or cfg.tabs[1] == cfg.name)
            local needed = min(x, widest + 2 * spec.overflow)
            if state.same_title ~= same or state.tab_minimum ~= needed or state.tab_width ~= x then
                state.same_title, state.tab_minimum, state.tab_width = same, needed, x
                state.layout()
            end
            fit_pages()
        end
        strip:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(fit_pages)
        ui.on_text_change(items.name, function()
            measure()
            x, widest = 0, 0
            for i, page in ipairs(cfg.pages) do
                local button = page.button
                local width = text_width(button.Text, button.TextSize)
                widths[i] = width
                x += width
                widest = max(widest, width)
            end
            state.fit_tabs()
            if strip.Visible then fit_header() end
        end)

        function cfg.open_tab()
            local previous = self.selected_tab
            if previous and previous[1] == items.button then return end
            if previous then
                motion(previous[1].SelectionFill, {BackgroundTransparency = 1}, 0.14)
                previous[3].FontFace = fonts.small
                set_ui_property(previous[2], "ImageColor3", palette.muted)
                set_ui_property(previous[3], "TextColor3", palette.nav_text)
                previous[4].Visible = false
                previous[4].Parent = library.cache
                previous[5].Visible = false
                previous[5].Parent = library.cache
            end
            items.highlight.BackgroundTransparency = 1
            liquid.navigation(state, self, cfg, previous ~= nil)
            items.name.FontFace = fonts.font
            set_ui_property(items.icon, "ImageColor3", accent_color(palette.accent_ink))
            set_ui_property(items.name, "TextColor3", palette.selected_nav_text)
            items.tab_holder.Parent = self.items.content
            items.tab_holder.Visible = true
            items.multi_section_button_holder.Parent = self.items.multi_holder
            items.multi_section_button_holder.Visible = true
            state.page_edges(strip)
            self.selected_tab = {
                items.button, items.icon, items.name, items.tab_holder, items.multi_section_button_holder,
            }
            fit_header()
            if not state.destination then task.defer(liquid.navigation, state, self, cfg, false) end
            task.defer(reveal_selection)
            library:close_element()
            refresh_search(self)
            if previous and cfg.current_multi then
                play_page_entrance(items.tab_holder, cfg.current_multi.page)
            end
        end
        local sliding = liquid.scrub(self.items.button_holder, items.button, state.views, function(entry)
            liquid.navigation(state, self, entry, true, true)
        end, function(entry)
            if entry then entry.open_tab() end
            if state.destination then liquid.navigation(state, self, state.destination, true) end
        end)
        items.button.Activated:Connect(function() if not sliding() then cfg.open_tab() end end)
        insert(state.views, cfg)
        if not self.selected_tab then cfg.open_tab() end
        return unpack(cfg.pages)
    end

    function library:seperator(properties)
        local cfg = {items = {}, name = properties.Name or properties.name or "General"}
        if cfg.name == 'Home' then return setmetatable(cfg, library) end
        local state = window_layouts[self]
        cfg.items.name = library:create("TextLabel", {
            Parent = self.items.button_holder, Name = "Group", BackgroundTransparency = 1,
            FontFace = fonts.font, TextSize = ui.type.detail, TextColor3 = palette.muted,
            Text = cfg.name, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            Size = dim2(1, 0, 0, 32), Visible = not (state and state.compact),
        })
        library:create("UIPadding", {
            Parent = cfg.items.name, PaddingLeft = dim(0, ui.navigation.inset), PaddingTop = dim(0, ui.space.sm),
        })
        if state then insert(state.sections, cfg.items.name) end

        return setmetatable(cfg, library)
    end

    function library:separator()
        local cfg = {items = {}}
        cfg.items.row = library:create("Frame", {
            Parent = self.items.elements or self.parent, Name = "Separator",
            BackgroundTransparency = 1, Size = dim2(1, 0, 0, 9),
        })
        cfg.items.line = library:create("Frame", {
            Parent = cfg.items.row, Name = "Divider", BorderSizePixel = 0, BackgroundColor3 = palette.line,
            AnchorPoint = vec2(0, 0.5), Position = dim2(0, 0, 0.5, 0), Size = dim2(1, 0, 0, 1),
        })
        return setmetatable(cfg, library)
    end

    local page_rows = setmetatable({}, {__mode = "k"})
    local column_rows = setmetatable({}, {__mode = "k"})
    local layouts_by_page = setmetatable({}, {__mode = "k"})

    local function on_section_key_input(input, processed)
        local key = input.KeyCode
        if key == Enum.KeyCode.Unknown or uis:GetFocusedTextBox() then return end

        local capture = section_key_capture
        if capture then
            if capture == menu_shortcut and input.UserInputType ~= Enum.UserInputType.Keyboard then return end
            if key ~= Enum.KeyCode.Escape then
                local assigned = key
                if key == Enum.KeyCode.Backspace or key == Enum.KeyCode.Delete then assigned = nil end
                if capture.set_key then
                    capture.set_key(assigned)
                else
                    section_keybinds[capture] = assigned
                end
            end
            finish_section_key_capture()
            return
        end

        if processed then return end
        if menu_shortcut and flags.menu_toggle_enabled and input.UserInputType == Enum.UserInputType.Keyboard and menu_shortcut.key == key then
            menu_shortcut.toggle()
            return
        end
        for binding, assigned in pairs(section_keybinds) do
            if not binding.root.Parent then
                section_keybinds[binding] = nil
            elseif key == assigned then
                binding.toggle()
            end
        end
    end

    local function start_key_capture(binding)
        if section_key_capture == binding then
            finish_section_key_capture()
            return
        end
        if not binding.menu or binding.menu ~= library.current_open then library:close_element() end
        section_key_capture = binding
        section_key_connection = section_key_connection or library:connection(uis.InputBegan, on_section_key_input)
        binding.refresh()
    end

    local function contains_text(value, query)
        return string.find(string.lower(value), query, 1, true) ~= nil
    end

    local function place_card(row, outline, order, visible)
        local lane = row.page.single_column and 1 or (visible - 1) % 2 + 1
        outline.LayoutOrder = order
        outline.Parent = row.lanes[lane]
    end

    local function size_lanes(row, visible)
        local paired = not row.page.single_column and visible > 1
        row.paired = paired
        if not row.width or not paused_layouts[library.items] then
            row.width = math.round(row.frame.AbsoluteSize.X)
        end
        local usable = max(0, row.width - ui.space.gutter)
        local left = floor(usable / 2)
        row.lanes[1].Size = paired and dim_offset(left, 0) or dim2(1, 0, 0, 0)
        row.lanes[2].Size = dim_offset(usable - left, 0)
        row.lanes[2].Visible = paired
        for _, lane_layout in ipairs(row.lane_layouts) do
            lane_layout.Padding = dim(0, ui.space.gutter)
        end
    end

    local function refresh_row(row)
        local query = row.page.query
        local visible = 0
        for order, card in ipairs(row.cards) do
            local items = card.items
            local header_match = contains_text(items.section_title.Text, query)
                or (items.description and contains_text(items.description.Text, query))
            local detail_match = false
            if query ~= "" and not header_match then
                for _, child in ipairs(items.elements:GetDescendants()) do
                    if child:IsA("TextLabel") and contains_text(child.Text, query) then
                        detail_match = true
                        break
                    end
                end
                if not detail_match then
                    for _, controls in ipairs(card.settings) do
                        for _, child in ipairs(controls:GetDescendants()) do
                            if child:IsA("TextLabel") and contains_text(child.Text, query) then
                                detail_match = true
                                break
                            end
                        end
                        if detail_match then break end
                    end
                end
            end

            local matches = header_match or detail_match
            items.outline.Visible = matches == true
            card.show_details(detail_match or card.expanded)
            if matches then
                visible += 1
                place_card(row, items.outline, order, visible)
            end
        end
        row.frame.Visible = visible > 0
        size_lanes(row, visible)
        return visible
    end

    local function refresh_page(layout)
        local count = 0
        for _, row in ipairs(layout.rows) do
            count += refresh_row(row)
        end
        layout.empty.Visible = count == 0
        layout.empty.Text = layout.query == "" and "No controls on this page" or "No results on this page\nTry a shorter search."
    end

    -- Index actual controls, not every TextLabel (numeric values and user-entered
    -- config names are not destinations). The original in-page filter stays live.
    function liquid.matches(state, query, filter)
        local matches, counts, order = {}, {0,0,0}, 0
        local function consider(layer, text, detail, view, page, card, root, gear)
            if text == "" then return end
            local lower = string.lower(text)
            local where = lower:find(query, 1, true)
            if not where and not contains_text(detail, query) then return end
            counts[layer] += 1
            if filter and filter ~= layer then return end
            local score = lower == query and 0 or where == 1 and 1 or where and 2 or 3
            order += 1
            insert(matches, {
                text = text, layer = layer, detail = detail, score = score, order = order,
                view = view, page = page, card = card, root = root, gear = gear,
            })
        end
        for _, view in ipairs(state.views) do
            consider(1, view.name, "", view, view.current_multi)
            for _, page in ipairs(view.pages) do
                local title = view.name
                if #view.pages > 1 then
                    consider(1, page.button.Text, view.name, view, page)
                    title ..= "  ›  " .. page.button.Text
                end
                local layout = layouts_by_page[page.page]
                if not layout then continue end
                for _, row in ipairs(layout.rows) do
                    for _, card in ipairs(row.cards) do
                        local items = card.items
                        local section = items.section_title.Text
                        consider(2, section, title, view, page, card)
                        local function scan(parent)
                            local gear = liquid.gears[parent]
                            for _, root in ipairs(parent:GetChildren()) do
                                local name = liquid.searchNames[root]
                                if name and root.Visible and name.Parent then
                                    consider(3, name.Text, view.name .. "  ›  " .. section, view, page, card, root, gear)
                                end
                            end
                        end
                        scan(items.elements)
                        for _, parent in ipairs(card.settings) do scan(parent) end
                    end
                end
            end
        end
        table.sort(matches, function(a,b)
            return a.score < b.score or (a.score == b.score and a.order < b.order)
        end)
        return matches, counts
    end

    function liquid.search(window, state, field, layout)
        local screen, input = library.items, window.items.search
        local layers = {"Tabs", "Sections", "Controls"}
        local icons = {ui.icons.sidebar, ui.icons.overview, ui.icons.appearance}
        local layer = library:create("Frame", {
            Parent = screen, Name = "GlassSearch", BackgroundTransparency = 1,
            Size = dim2(1,0,1,0), ZIndex = 23, Visible = false,
        })
        local panel = library:create("CanvasGroup", {
            Parent = layer, Name = "Results", BackgroundColor3 = palette.surface,
            GroupTransparency = 1, Active = true, BorderSizePixel = 0, ZIndex = 2,
        })
        round_panel(panel, ui.radius.popover)
        liquid.menu_surface(layer, panel)
        local show = liquid.popup(layer, field, panel, "stretch")
        local scroller = library:create("ScrollingFrame", {
            Parent = panel, Name = "Matches", BackgroundTransparency = 1, BorderSizePixel = 0,
            Position = dim_offset(8, ui.hit + 10), Size = dim2(1,-16,1,-ui.hit - 18),
            ScrollingDirection = Enum.ScrollingDirection.Y, CanvasSize = dim2(), ScrollBarThickness = 3,
            ScrollBarImageColor3 = palette.muted,
        })
        local empty = library:create("TextLabel", {
            Parent = scroller, Name = "Empty", Text = "No matches", BackgroundTransparency = 1,
            TextSize = ui.type.detail, TextColor3 = palette.muted, Size = dim2(1,0,1,0),
        })
        local ghost = library:create("TextLabel", {
            Parent = field, Name = "Completion", BackgroundTransparency = 1, Text = "",
            TextColor3 = palette.muted, TextTransparency = 0.38, FontFace = input.FontFace,
            TextSize = input.TextSize, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, Visible = false,
        })
        local rows, chips, drops = {}, {}, {}
        local candidates, selected, filter, opened, inside = {}, 1, nil, false, false
        local rowHeight = uis.TouchEnabled and 56 or 50
        local function close()
            opened, filter = false, nil
            show(false)
            input.PlaceholderText, ghost.Visible = "Search", false
            for _, drop in ipairs(drops) do drop.Visible = false end
        end
        local function navigate(result)
            if not result then return end
            close()
            input.Text = ""
            input:ReleaseFocus()
            result.view.open_tab()
            local page, card = result.page, result.card
            if page then page.open_page() end
            if not card then return end
            card.reveal(true)
            local source = result.gear and result.gear.items.tick or result.root or card.items.outline
            local scroll = page.page
            task.delay(ui.reduce and 0 or 0.32, function()
                if not library or not source.Parent or not visible_in(scroll, screen) or not screen.Enabled then return end
                local y = scroll.CanvasPosition.Y + source.AbsolutePosition.Y - scroll.AbsolutePosition.Y
                local last = max(0, scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y)
                scroll.CanvasPosition = vec2(0, clamp(y - 14, 0, last))
                if result.gear then result.gear.set_visible(true) end
                local spot = result.root or card.items.outline
                if ui.reduce or not spot.Parent then return end
                if not spot:FindFirstChildOfClass("UICorner") then round_panel(spot, ui.radius.selection) end
                local mark = inset_stroke(library:create("UIStroke", {
                    Name = "Destination", Parent = spot, Color = accent_color(), Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.2,
                }))
                motion(mark, {Transparency = 1}, 0.84)
                task.delay(0.87, function() mark:Destroy() end)
            end)
        end
        local function fit()
            if not opened then return end
            local pos, size = field.AbsolutePosition - screen.AbsolutePosition, field.AbsoluteSize
            local low = window.items.main.AbsolutePosition.X - screen.AbsolutePosition.X + 8
            local limit = min(screen.AbsoluteSize.X, window.items.main.AbsoluteSize.X)
            local w = max(1, min(limit - 16, max(320, size.X)))
            local y = pos.Y + size.Y + 6
            local room = screen.AbsoluteSize.Y - y - 8
            local above = room < ui.hit + 100 and pos.Y - 14 > room
            local top = #candidates == 0 and not filter and 8 or ui.hit + 10
            local h = min(top + 8 + rowHeight * clamp(#candidates,1,5), max(1, above and pos.Y - 14 or room))
            scroller.Position, scroller.Size = dim_offset(8, top), dim2(1, -16, 1, -top - 8)
            local x = clamp(pos.X + size.X - w, max(8, low), max(8, low, screen.AbsoluteSize.X - w - 8))
            panel.Position = dim_offset(x, above and pos.Y - h - 6 or y)
            panel.Size = dim_offset(w, h)
        end
        local function select_result(index)
            selected = clamp(index, 1, max(1, #candidates))
            for i, row in ipairs(rows) do
                local slot = row.index
                row.button.BackgroundTransparency = slot == selected and 0.22 or 1
                set_ui_property(row.label, "TextColor3", slot == selected and accent_color(palette.accent_ink) or palette.text)
            end
            local y, top = (selected - 1) * rowHeight, scroller.CanvasPosition.Y
            local bottom = top + scroller.AbsoluteWindowSize.Y
            if y < top then scroller.CanvasPosition = vec2(0,y)
            elseif y + rowHeight > bottom then scroller.CanvasPosition = vec2(0, max(0, y + rowHeight - scroller.AbsoluteWindowSize.Y)) end
            local best = candidates[selected]
            local n = #input.Text
            ghost.Visible = false
            if n > 0 and best and #best.text > n and best.text:sub(1,n):lower() == input.Text:lower() then
                ghost.Text = best.text:sub(n + 1)
                ghost.Visible = true
            end
        end
        local function complete()
            local pad = math.ceil(input.TextBounds.X) + 1
            ghost.Position = dim_offset(ui.search.inset + pad, 0)
            ghost.Size = dim_offset(max(0, input.AbsoluteSize.X - pad), input.AbsoluteSize.Y)
        end
        input:GetPropertyChangedSignal("TextBounds"):Connect(complete)
        input:GetPropertyChangedSignal("AbsoluteSize"):Connect(complete)
        local function create_row(i)
            local row = library:create("TextButton", {
                Parent = scroller, Name = "Match", Text = "", AutoButtonColor = false, BorderSizePixel = 0,
                Size = dim2(1, -4, 0, rowHeight), Position = dim_offset(0,(i - 1) * rowHeight),
                BackgroundColor3 = palette.selected_tab, BackgroundTransparency = 1,
            })
            round_panel(row, ui.radius.selection)
            local icon = ui.icon(row, "Kind", "", 18, palette.muted, dim2(0,22,0.5,0))
            local function text(y, size, font)
                return library:create("TextLabel", {
                    Parent = row, BackgroundTransparency = 1, TextSize = size, FontFace = font, Text = "",
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    Position = dim2(0,42,0.5,y), Size = dim2(1,-52,0,20), TextColor3 = palette.muted,
                })
            end
            local title, detail = text(-18, ui.type.body, fonts.font), text(0, ui.type.caption, fonts.regular)
            row.MouseEnter:Connect(function() if opened and not uis.TouchEnabled then select_result(rows[i].index) end end)
            row.Activated:Connect(function() navigate(candidates[rows[i].index]) end)
            rows[i] = {button = row, label = title, detail = detail, icon = icon}
            return rows[i]
        end
        local function render_rows()
            local first = max(0, floor(scroller.CanvasPosition.Y / rowHeight) - 1)
            for i = 1, 8 do
                local index = first + i
                local result = candidates[index]
                local row = rows[i] or (result and create_row(i))
                if row then row.button.Visible = result ~= nil end
                if result then
                    row.index = index
                    row.button.Position = dim_offset(0, (index - 1) * rowHeight)
                    row.button.BackgroundTransparency = index == selected and 0.22 or 1
                    set_ui_property(row.label, "TextColor3", index == selected and accent_color(palette.accent_ink) or palette.text)
                    row.label.Text = result.text
                    row.label.Position = dim2(0,42,0.5,result.detail == "" and -10 or -18)
                    row.detail.Text, row.icon.Image = result.detail, icons[result.layer]
                end
            end
        end
        scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(render_rows)
        local function update()
            if not input:IsFocused() then return end
            local query = input.Text:lower():match("^%s*(.-)%s*$")
            for _, drop in ipairs(drops) do drop.Visible = false end
            if query == "" and not filter then close() return end
            local counts
            candidates, counts = liquid.matches(state, query, filter)
            opened, selected, empty.Visible = true, 1, #candidates == 0
            local visible = 0
            for i, chip in ipairs(chips) do
                chip.Visible = filter == i or counts[i] > 0
                if chip.Visible then visible += 1 end
            end
            local index = 0
            for i, chip in ipairs(chips) do
                if not chip.Visible then continue end
                chip.BackgroundTransparency = filter == i and 0 or 0.46
                set_ui_property(chip, "TextColor3", filter == i and accent_color(palette.accent_ink) or palette.text)
                chip.Size = dim2(1 / visible, -6, 1, 0)
                chip.Position = dim2((index + 0.5) / visible, 0, 0.5, 0)
                index += 1
            end
            input.PlaceholderText = filter and ("Search " .. layers[filter]:lower()) or "Search"
            scroller.CanvasPosition, scroller.CanvasSize = vec2(), dim_offset(0,#candidates * rowHeight)
            fit()
            render_rows()
            show(true)
            select_result(1)
            complete()
        end
        local header = library:create("Frame", {
            Name = "Layers", Parent = panel, Position = dim_offset(5,7),
            Size = dim2(1,-10,0,ui.hit), BackgroundTransparency = 1,
        })
        local function select_layer(i)
            filter = filter ~= i and i or nil
            state.searching = true
            if field:GetAttribute("CompactSearch") then layout() end
            if not input:IsFocused() then input:CaptureFocus() end
            update()
        end
        for i, name in ipairs(layers) do
            local chip = library:create("TextButton", {
                Name = name, Parent = header, Text = name, FontFace = fonts.font, TextSize = ui.type.detail,
                BackgroundColor3 = palette.selected_tab, AutoButtonColor = false, BorderSizePixel = 0,
                AnchorPoint = vec2(0.5,0.5), TextTruncate = Enum.TextTruncate.AtEnd,
            })
            round_panel(chip, ui.pill)
            liquid.press(chip)
            local drop = library:create("TextButton", {
                Name = name, Parent = field, ZIndex = 2, Visible = false, Text = "",
                AnchorPoint = vec2(0.5, 0.5), AutoButtonColor = false, BorderSizePixel = 0,
                BackgroundColor3 = palette.selected_tab,
            })
            ui.icon(drop, "Scope", icons[i], 16, palette.muted)
            liquid.face(drop, "badge", ui.pill)
            liquid.press(drop, drop, 0.07)
            chips[i], drops[i] = chip, drop
            chip.Activated:Connect(function() select_layer(i) end)
            drop.Activated:Connect(function() select_layer(i) end)
        end
        local function offer_layers()
            if not input.Parent or not input.Visible or opened or input.Text ~= "" then return end
            if not (inside or input:IsFocused()) then return end
            local room = field.AbsoluteSize.X - 92
            local d = clamp(floor(room / 3) - 4, min(uis.TouchEnabled and 30 or 24, ui.search.height - 8), ui.search.height - 8)
            local count = min(3, floor(room / (d + 4)))
            for i, drop in ipairs(drops) do
                drop.Visible = i <= count
                if drop.Visible then
                    local x = -4 - d / 2 - (count - i) * (d + 4)
                    drop.Position = dim2(1, x + 12, 0.5, 0)
                    drop.Size = dim_offset(d, d)
                    motion(drop, {Position = dim2(1,x,0.5,0)}, 0.19 + i * 0.035)
                end
            end
        end
        local function arm()
            task.delay(0.42, offer_layers)
        end
        field.MouseEnter:Connect(function() inside = true arm() end)
        field.MouseLeave:Connect(function()
            inside = false
            if not input:IsFocused() and not opened then close() end
        end)
        field:GetPropertyChangedSignal("AbsolutePosition"):Connect(fit)
        field:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() fit() offer_layers() end)
        input.Focused:Connect(function() library:close_element() update() arm() end)
        input:GetPropertyChangedSignal("Text"):Connect(function() update() if input.Text == "" then arm() end end)
        input.FocusLost:Connect(function(enter)
            if enter and opened then
                if candidates[selected] then navigate(candidates[selected]) else close() end
                return
            end
            task.delay(0.17, function()
                if not input.Parent or input:IsFocused() then return end
                if opened and (uis:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                    or pointer_inside(panel, uis:GetMouseLocation() - gui_service:GetGuiInset())) then return end
                close()
            end)
        end)
        library:connection(uis.InputBegan, function(event)
            if not opened then return end
            if event.UserInputType == Enum.UserInputType.MouseButton1 or event.UserInputType == Enum.UserInputType.Touch then
                if not pointer_inside(panel,event.Position) and not pointer_inside(field,event.Position) then close() end
                return
            end
            local key = event.KeyCode
            if key == Enum.KeyCode.Escape then
                close()
            elseif key == Enum.KeyCode.Backspace and filter and input.Text == "" then
                select_layer(filter)
            elseif key == Enum.KeyCode.Up or key == Enum.KeyCode.Down then
                select_result(selected + (key == Enum.KeyCode.Up and -1 or 1))
            elseif (key == Enum.KeyCode.Tab or key == Enum.KeyCode.Right) and ghost.Visible and candidates[selected] then
                input.Text = candidates[selected].text
                input.CursorPosition = utf8.len(input.Text) + 1
            end
        end)
        screen:GetPropertyChangedSignal("Enabled"):Connect(function() if not screen.Enabled then close() end end)
    end

    function library:column(properties)
        local cfg = {items = {}, size = properties.size or 1}
        local parent = self.parent or self.items.tab_parent
        local row = page_rows[parent]
        cfg.items.column = library:create("Frame", {
            Parent = parent, Name = "Column", BackgroundTransparency = 1,
            Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BorderSizePixel = 0, Visible = not row,
        })
        library:create("UIListLayout", {
            Parent = cfg.items.column, Padding = dim(0, ui.space.gutter), SortOrder = Enum.SortOrder.LayoutOrder,
        })
        column_rows[cfg] = row
        return setmetatable(cfg, library)
    end

    function library:sub_tab(properties)
        local cfg = {items = {}, order = properties.order or 0, size = properties.size or 1}
        local page = self.items.tab
        local layout = page and layouts_by_page[page]
        if not layout and page then
            local state = page_windows[page]
            layout = {
                query = "", rows = {},
                single_column = state and state.single_column or false,
                empty = library:create("TextLabel", {
                    Parent = page, Name = "NoMatches", BackgroundTransparency = 1,
                    Size = dim2(1, 0, 0, 104), Text = "No controls on this page", FontFace = fonts.small,
                    TextColor3 = palette.muted, TextSize = ui.type.body, LineHeight = 1.35, TextWrapped = true,
                }),
            }
            layouts_by_page[page] = layout
            page_search[page] = function(query)
                if query ~= layout.query then
                    layout.query = query
                    page.CanvasPosition = vec2(0, 0)
                    refresh_page(layout)
                end
            end
            if state then
                insert(state.pages, function()
                    if layout.single_column == state.single_column then return end
                    layout.single_column = state.single_column
                    refresh_page(layout)
                end)
            end
        end

        local parent = library:create("Frame", {
            Parent = page, Name = "PageRow", BackgroundTransparency = 1, Visible = false,
            Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = cfg.order, BorderSizePixel = 0,
        })
        cfg.items.tab_parent = parent
        if not layout then return setmetatable(cfg, library) end

        library:create("UIListLayout", {
            Parent = parent, FillDirection = Enum.FillDirection.Horizontal,
            Padding = dim(0, ui.space.gutter), SortOrder = Enum.SortOrder.LayoutOrder,
        })
        local row = {page = layout, frame = parent, cards = {}, lanes = {}, lane_layouts = {}}
        for i = 1, 2 do
            row.lanes[i] = library:create("Frame", {
                Parent = parent, Name = "SectionColumn" .. i,
                BackgroundTransparency = 1, LayoutOrder = i,
                Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0,
            })
            row.lane_layouts[i] = library:create("UIListLayout", {
                Parent = row.lanes[i], Padding = dim(0, ui.space.gutter), SortOrder = Enum.SortOrder.LayoutOrder,
            })
        end
        page_rows[parent] = row
        insert(layout.rows, row)
        size_lanes(row, 0)
        -- Uneven widths put the spare pixel in the trailing column.
        local screen = library.items
        local function resize_lanes()
            if not row.paired or not parent.Parent or defer_window_layout(screen, resize_lanes) then return end
            if math.round(parent.AbsoluteSize.X) ~= row.width then size_lanes(row, 2) end
        end
        parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize_lanes)
        return setmetatable(cfg, library)
    end
    -- The short-cut editor is a sibling of the page so it is not clipped by either lane.
    function ui.section_actions(items, screen, config_only, row, card)
        local anchor = library:create("TextButton", {
            Parent = items.inline, Name = "SectionOptions", AutoButtonColor = false, Text = "",
            BackgroundColor3 = palette.raised, BackgroundTransparency = 1, ZIndex = 3,
            AnchorPoint = vec2(1, 0.5), Size = dim_offset(ui.hit, ui.hit),
        })
        items.options = anchor
        round_panel(anchor, ui.radius.selection)
        local dots = ui.icon(anchor, "More", ui.icons.more, 18, palette.muted)
        local panel = library:create("CanvasGroup", {
            Parent = items.inline, Name = "SectionActions", BackgroundColor3 = palette.surface,
            Visible = false, Active = true, ZIndex = 2, BorderSizePixel = 0,
        })
        round_panel(panel, ui.radius.popover, palette.border, 0.28)
        local height = ui.row + 4
        local function label(text, index)
            return library:create("TextLabel", {
                Parent = panel, Name = text, Text = text, TextColor3 = palette.text, TextSize = ui.type.body,
                Position = dim_offset(ui.settings.edge, 8 + index * height), Size = dim2(1, index == 0 and -124 or -92, 0, height),
                TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1,
            })
        end
        label("Shortcut", 0)
        label("Notifications", 1)
        items.section_keybind = library:create("TextButton", {
            Parent = panel, Name = "SectionKeybind", FontFace = fonts.font,
            Text = "None", TextSize = ui.type.detail, TextColor3 = palette.muted, TextTruncate = Enum.TextTruncate.AtEnd,
            AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = palette.raised,
            AnchorPoint = vec2(1, 0.5), Position = dim2(1, -ui.settings.edge, 0, 8 + height / 2),
            Size = dim_offset(84, uis.TouchEnabled and 44 or 30),
        })
        liquid.face(items.section_keybind, "field", ui.radius.key)
        items.section_alert = library:create("TextButton", {
            Parent = panel, Name = "SectionAlerts", Text = "",
            AutoButtonColor = false, BorderSizePixel = 0,
            AnchorPoint = vec2(1, 0.5), Position = dim2(1, -ui.settings.edge, 0, 8 + height * 1.5),
        })
        local _, _, alert = ui.switch_art(items.section_alert)
        alert(false)
        if config_only then
            label("Enabled", 2)
            items.toggle.Parent = panel
            items.toggle.Position = dim2(1, -ui.settings.edge, 0, 8 + height * 2.5)
        end
        local menu = {open = false}
        ui.hover(anchor, function() return menu.open end)
        local steps, directions
        local function neighbour(delta)
            local index = row and find(row.cards, card)
            if not index then return end
            for i = index + delta, delta > 0 and #row.cards or 1, delta do
                local other = row.cards[i]
                if other.items.outline.Visible then return other end
            end
        end
        local function section_steps(y)
            if not card.details_open or not row or #row.cards < 2 then
                if steps then steps.Visible = false end
                return 0
            end
            if not steps then
                steps = library:create("Frame", {
                    Name = "SectionNavigation", Parent = panel, BackgroundColor3 = palette.raised,
                    BorderSizePixel = 0, Size = dim2(1, -2 * ui.settings.edge, 0, ui.hit),
                })
                liquid.face(steps, "group", ui.pill)
                directions = {}
                local function control(name, image, index, delta)
                    local btn = library:create("TextButton", {
                        Parent = steps, Name = name, Text = "", AutoButtonColor = false, ZIndex = 2,
                        BackgroundTransparency = 1, Size = dim2(1 / 3, 0, 1, 0), Position = dim2(index / 3, 0, 0, 0),
                    })
                    local icon = ui.icon(btn, "Symbol", image, 18, palette.text)
                    liquid.press(btn, icon, 0.08)
                    if delta then directions[delta] = btn end
                    btn.Activated:Connect(function()
                        local next_card = delta and neighbour(delta)
                        library:close_element()
                        if next_card then
                            next_card.reveal(true, true)
                        elseif not delta then
                            card.reveal(false)
                        end
                    end)
                end
                control("PreviousSection", ui.icons.chevronUp, 0, -1)
                control("NextSection", ui.icons.chevron, 1, 1)
                control("CollapseSection", ui.icons.close, 2)
            end
            steps.Visible = true
            steps.Position = dim_offset(ui.settings.edge, y)
            for delta, btn in pairs(directions) do
                btn.Interactable = neighbour(delta) ~= nil
                btn.Symbol.ImageTransparency = btn.Interactable and 0 or 0.68
            end
            return ui.hit + 6
        end
        local layer, follow, show
        local function fit()
            local bounds, inset = screen.AbsoluteSize, ui.settings.edge
            local area = items.inline.AbsoluteSize
            local origin = items.inline.AbsolutePosition - screen.AbsolutePosition
            local width = min(clamp(math.round(area.X) + 2 * inset, ui.settings.minWidth, ui.settings.maxWidth),
                max(1, bounds.X - 16))
            local total = height * (config_only and 3 or 2) + 16
            total += section_steps(total - 2)
            panel.Size = dim_offset(width, total)
            -- Start beyond the entire disclosure, including its optional subtitle.
            local below = origin.Y + items.button.AbsoluteSize.Y + ui.space.sm
            local above = origin.Y - total - ui.space.sm
            local y = below + total + 8 <= bounds.Y and below or (above >= 8 and above or below)
            local x = origin.X + area.X + inset - width
            panel.Position = dim_offset(clamp(math.round(x), 8, max(8, bounds.X - width - 8)),
                clamp(math.round(y), 8, max(8, bounds.Y - total - 8)))
        end
        function menu.set_visible(open)
            if menu.open == open then return end
            if open then
                library:close_element(menu)
                if not layer then
                    layer = library:create("TextButton", {
                        Parent = screen, Name = "QuickSettings", Text = "", BackgroundTransparency = 1,
                        AutoButtonColor = false, Size = dim2(1, 0, 1, 0), ZIndex = 24, Modal = true, Visible = false,
                    })
                    layer.Activated:Connect(function() library:close_element() end)
                    panel.Parent = layer
                    liquid.menu_surface(layer, panel)
                    show = liquid.popup(layer, anchor, panel, "stretch")
                    items.outline.Destroying:Once(function() layer:Destroy() end)
                end
                fit()
                panel.Visible = true
                follow = anchor:GetPropertyChangedSignal("AbsolutePosition"):Connect(fit)
            elseif follow then
                follow:Disconnect()
                follow = nil
                finish_section_key_capture()
            end
            menu.open = open
            motion(anchor, {BackgroundTransparency = open and 0 or 1}, 0.12)
            show(open)
        end
        anchor.Activated:Connect(function() menu.set_visible(true) end)
        return menu, function(on, key)
            alert(on, 0.16)
            set_ui_property(dots, "ImageColor3", (on or key) and accent_color(palette.accent_ink) or palette.muted)
        end
    end
    function library:section(properties)
        local cfg = {
            name = properties.name or properties.Name or "section",
            side = properties.side or properties.Side or "left",
            default = properties.default or properties.Default or false,
            size = properties.size or properties.Size or self.size or 0.5,
            icon = properties.icon or properties.Icon or "rbxassetid://6022668898",
            fading_toggle = properties.fading or properties.Fading or false,
            items = {},
        }
        local items = cfg.items
        local row = column_rows[self]
        local description = properties.info or properties.Info or properties.description or properties.Description
        local custom_icon = properties.icon or properties.Icon
        local config_only = properties.utility == ui
        local card = {items = items, expanded = not not cfg.default, settings = {}}
        local scope = {enabled = not cfg.fading_toggle or not not cfg.default, toggles = {}, settings = card.settings}
        local alerts_enabled = false
        local screen = library.items
        local closed_height = ui.hit + 4
        local heading_inset = custom_icon and 26 or 0
        local switch_area = config_only and 0 or ui.switch.width + ui.space.sm
        local trailing = ui.hit + switch_area
        local content_inset = 0
        local padding = ui.settings.inset
        items.outline = library:create("Frame", {
            Parent = row and row.lanes[1] or self.items.column, Name = "Section",
            Size = dim2(1, 0, 0, closed_height), BackgroundTransparency = 1, BorderSizePixel = 0,
        })
        items.background = library:create("Frame", {
            Name = "SectionGlass", Parent = items.outline, BorderSizePixel = 0,
            BackgroundColor3 = palette.card, AnchorPoint = vec2(0.5, 0.5),
            Position = dim2(0.5, 0, 0.5, 0), Size = dim2(1, 0, 1, 0),
        })
        liquid.face(items.background, "card", ui.radius.card)
        items.inline = library:create("Frame", {
            Name = "SectionContent", Parent = items.outline, ZIndex = 2,
            Size = dim2(1, -2 * padding, 1, -16), Position = dim_offset(padding, 8), BackgroundTransparency = 1,
        })
        items.divider = library:create("Frame", {
            Parent = items.inline, Name = "SectionDivider", BackgroundColor3 = palette.line,
            Size = dim2(1, 0, 0, 1), BorderSizePixel = 0, BackgroundTransparency = 0.18, Visible = false,
        })
        items.button = library:create("TextButton", {
            Parent = items.inline, Name = "Disclosure", Text = "", AutoButtonColor = false,
            BackgroundTransparency = 1, Size = dim2(1, -trailing, 0, closed_height),
        })
        items.section_title = library:create("TextLabel", {
            Parent = items.button, Name = "Title", Text = cfg.name, FontFace = fonts.font,
            BackgroundTransparency = 1, TextColor3 = palette.heading_text, TextSize = ui.type.heading,
            TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y,
            Position = dim_offset(heading_inset, 0), Size = dim2(1, -heading_inset - 24, 0, 0),
        })
        if description and description ~= "" then
            items.description = library:create("TextLabel", {
                Parent = items.button, Name = "Description", Text = description, FontFace = fonts.regular,
                BackgroundTransparency = 1, TextColor3 = palette.description, TextSize = ui.type.detail,
                TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y,
                Size = dim2(1, trailing - heading_inset, 0, 0),
            })
        end
        items.Icon = library:create("ImageLabel", {
            Parent = items.button, Image = cfg.icon, ImageColor3 = palette.muted,
            AnchorPoint = vec2(0, 0.5), Size = dim_offset(18, 18), BackgroundTransparency = 1,
            Visible = not not custom_icon,
        })
        ui.wrap(items.section_title, ui.type.heading)
        if items.description then ui.wrap(items.description, ui.type.detail) end
        local chevron = ui.chevron(items.button)
        items.toggle = library:create("TextButton", {
            Parent = items.inline, Name = "SectionToggle", AutoButtonColor = false, Text = "",
            AnchorPoint = vec2(1, 0.5), ZIndex = 3, BorderSizePixel = 0,
        })
        local render_switch
        items.toggle_outline, items.toggle_circle, render_switch = ui.switch_art(items.toggle)
        library:apply_theme(items.toggle, "accent", "BackgroundColor3")
        local menu, refresh_actions = ui.section_actions(items, screen, config_only, row, card)

        local function fit_toolbar()
            if defer_window_layout(screen, fit_toolbar) then return end
            local title = items.section_title
            local h = max(ui.hit, title.AbsoluteSize.Y + 10)
            local middle = floor(h / 2)
            local x = heading_inset + math.round(min(title.AbsoluteSize.X, title.TextBounds.X)) + 12
            title.Position = dim_offset(heading_inset, middle - floor(title.AbsoluteSize.Y / 2))
            items.Icon.Position = dim_offset(0, middle)
            chevron.Position = dim_offset(x, middle)
            items.options.Position = dim2(1, -switch_area, 0, middle)
            if not config_only then items.toggle.Position = dim2(1, 0, 0, middle) end
            if items.description then
                items.description.Position = dim_offset(heading_inset, h - 1)
                h += items.description.AbsoluteSize.Y + 6
            end
            h = max(ui.hit, h)
            items.button.Size = dim2(1, -trailing, 0, h)
            closed_height = h + 16
            items.divider.Position = dim_offset(0, h + 3)
            items.scrolling.Position = dim_offset(0, h + 8)
            items.outline.Size = dim2(1, 0, 0, closed_height + items.scrolling.Size.Y.Offset)
        end

        items.scrolling = library:create("Frame", {
            Parent = items.inline, Name = "Details", Position = dim_offset(0, closed_height),
            Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1,
        })
        items.elements = library:create("Frame", {
            Parent = items.scrolling, Name = "Controls", Position = dim_offset(content_inset, 2),
            Size = dim2(1, -2 * content_inset, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
        })
        section_scopes[items.elements] = scope
        control_order[items.elements] = 0
        library:create("UIListLayout", {
            Parent = items.elements, Padding = dim(0, ui.space.xs), SortOrder = Enum.SortOrder.LayoutOrder,
        })

        local set_details, set_detail_height = reveal(items.scrolling, items.elements, dim_offset(content_inset, 2), function(height)
            items.scrolling.Size = dim2(1, 0, 0, height)
            items.outline.Size = dim2(1, 0, 0, closed_height + height)
        end)
        local function fit_section()
            if defer_window_layout(screen, fit_section) then return end
            set_detail_height(items.elements.AbsoluteSize.Y + 14)
        end
        items.section_title:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit_toolbar)
        items.section_title:GetPropertyChangedSignal("TextBounds"):Connect(fit_toolbar)
        if items.description then items.description:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit_toolbar) end
        fit_toolbar()

        function card.show_details(open)
            if card.details_open == open then return end
            local animate = card.details_open ~= nil
            card.details_open = open
            items.divider.Visible = open
            set_details(open, animate)
            ui.face_chevron(chevron, open, animate)
        end

        items.button.MouseEnter:Connect(function()
            motion(items.section_title, {TextColor3 = palette.selected_nav_text}, 0.12)
        end)
        items.button.MouseLeave:Connect(function()
            motion(items.section_title, {TextColor3 = palette.heading_text}, 0.12)
        end)

        local function toggle_section(enabled)
            local previous = scope.enabled
            scope.enabled = not not enabled
            if cfg.fading_toggle then cfg.default = scope.enabled end
            render_switch(scope.enabled, 0.18)
            local changed = {}
            for _, sync in ipairs(scope.toggles) do
                local notify = sync()
                if notify then insert(changed, notify) end
            end
            for _, notify in ipairs(changed) do
                local ok, err = pcall(notify)
                if not ok then warn(err) end
            end
            if alerts_enabled and previous ~= scope.enabled then
                notifications:create_notification({name = cfg.name, info = scope.enabled and "Enabled" or "Disabled"})
            end
        end

        if cfg.fading_toggle then cfg.toggle_section = toggle_section end
        local function flip_section()
            toggle_section(not scope.enabled)
        end
        ui.switch_target(items.toggle, flip_section)

        local binding = {root = items.outline, toggle = flip_section, menu = menu}
        function binding.refresh()
            local waiting = section_key_capture == binding
            local key = section_keybinds[binding]
            items.section_keybind.Text = waiting and "Press key" or (key and (keys[key] or key.Name) or "None")
            set_ui_property(items.section_keybind, "TextColor3", (waiting or key) and palette.selected_nav_text or palette.muted)
            refresh_actions(alerts_enabled, key)
        end
        items.section_keybind.Activated:Connect(function() start_key_capture(binding) end)
        local function flip_alerts()
            finish_section_key_capture()
            alerts_enabled = not alerts_enabled
            refresh_actions(alerts_enabled, section_keybinds[binding])
        end
        ui.switch_target(items.section_alert, flip_alerts)
        function card.reveal(open, scroll)
            card.expanded = open
            card.show_details(open)
            if open then liquid.last_card = card elseif liquid.last_card == card then liquid.last_card = nil end
            if not scroll then return end
            task.delay(ui.reduce and 0 or 0.30, function()
                if not card.details_open or not visible_in(items.outline, screen) then return end
                local page = items.outline:FindFirstAncestorWhichIsA("ScrollingFrame")
                if not page then return end
                local y = page.CanvasPosition.Y + items.outline.AbsolutePosition.Y - page.AbsolutePosition.Y - 8
                motion(page, {CanvasPosition = vec2(0, clamp(y, 0, max(0, page.AbsoluteCanvasSize.Y - page.AbsoluteWindowSize.Y)))}, 0.24)
            end)
        end
        items.button.Activated:Connect(function()
            library:close_element()
            card.reveal(not card.details_open)
        end)
        library:connection(items.elements:GetPropertyChangedSignal("AbsoluteSize"), fit_section)

        render_switch(scope.enabled)
        add_page_entrance(items.outline, function()
            if scope.enabled then
                render_switch(false)
                render_switch(true, 0.3)
            end
        end)
        fit_section()
        card.show_details(card.expanded)
        if row then
            local order = #row.cards + 1
            insert(row.cards, card)
            if row.page.query ~= "" then
                refresh_page(row.page)
            else
                place_card(row, items.outline, order, order)
                row.frame.Visible = true
                row.page.empty.Visible = false
                size_lanes(row, order)
            end

            local refresh_pending = false
            local function refresh_if_searching(child)
                if not child:IsA("TextLabel") or row.page.query == "" or refresh_pending then return end
                refresh_pending = true
                task.defer(function()
                    refresh_pending = false
                    if items.outline.Parent then refresh_page(row.page) end
                end)
            end
            library:connection(items.elements.DescendantAdded, refresh_if_searching)
            library:connection(items.elements.DescendantRemoving, refresh_if_searching)
            scope.refresh_if_searching = refresh_if_searching
        end

        return setmetatable(cfg, library)
    end

    function library:toggle(options) 
        local cfg = {
            enabled = options.enabled or nil,
            name = options.name or "Toggle",
            info = options.info or nil,
            flag = options.flag or library:next_flag(),
            
            type = options.type and string.lower(options.type) or "toggle"; -- "toggle", "checkbox"

            default = options.default or false,
            folding = options.folding or false, 
            callback = options.callback or function() end,

            items = {};
            seperator = options.seperator or options.Seperator or false;
        }

        flags[cfg.flag] = cfg.default
        local scope = find_section(self.items.elements)
        local effective
        local initialized = false

        local render_switch
        local items = cfg.items; do
            items[ "toggle" ] = library:create( "TextButton" , {
                FontFace = fonts.small;
                TextColor3 = rgb(0, 0, 0);
                BorderColor3 = rgb(0, 0, 0);
                Text = "";
                Parent = self.items[ "elements" ];
                Name = "\0";
                BackgroundTransparency = 1;
                Size = dim2(1, 0, 0, 0);
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.Y;
                TextSize = ui.type.detail;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            items[ "name" ] = library:create( "TextLabel" , {
                FontFace = fonts.small;
                TextColor3 = palette.text;  -- NEW: --text
                BorderColor3 = rgb(0, 0, 0);
                Text = cfg.name;
                Parent = items[ "toggle" ];
                Name = "\0";
                Size = dim2(1, 0, 0, 0);
                BackgroundTransparency = 1;
                TextXAlignment = Enum.TextXAlignment.Left;
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.XY;
                TextSize = 14;
                BackgroundColor3 = rgb(207, 210, 220)
            });

            if cfg.info then 
                items[ "info" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = palette.muted;  -- NEW: text-sub
                    BorderColor3 = rgb(0, 0, 0);
                    TextWrapped = true;
                    Text = cfg.info;
                    Parent = items[ "toggle" ];
                    Name = "\0";
                    Position = dim2(0, 5, 0, 17);
                    Size = dim2(1, -10, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
            end 
            
            items[ "right_components" ] = library:create( "Frame" , {
                Parent = items[ "toggle" ];
                Name = "\0";
                Position = dim2(1, 0, 0, 0);
                BorderColor3 = rgb(0, 0, 0);
                Size = dim2(0, 0, 1, 0);
                BorderSizePixel = 0;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            library:create( "UIListLayout" , {
                FillDirection = Enum.FillDirection.Horizontal;
                HorizontalAlignment = Enum.HorizontalAlignment.Right;
                Parent = items[ "right_components" ];
                Padding = dim(0, 9);
                SortOrder = Enum.SortOrder.LayoutOrder
            });
            
            -- Toggle
                if cfg.type == "checkbox" then 
                    items[ "toggle_button" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        LayoutOrder = 2;
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 0);
                        Parent = items[ "right_components" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        Size = dim_offset(20, 20);
                        BorderSizePixel = 0;
                        TextSize = ui.type.detail;
                        BackgroundColor3 = palette.checkbox_off
                    }); library:apply_theme(items[ "toggle_button" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle_button" ];
                        CornerRadius = dim(0, ui.radius.check)
                    });
                    
                    items[ "outline" ] = library:create( "Frame" , {
                        Parent = items[ "toggle_button" ];
                        Size = dim2(1, -2, 1, -2);
                        Name = "\0";
                        BorderMode = Enum.BorderMode.Inset;
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(0, 1, 0, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = palette.checkbox_off
                    }); library:apply_theme(items[ "outline" ], "accent", "BackgroundColor3");
                    
                    items[ "tick" ] = library:create( "ImageLabel" , {
                        ImageTransparency = 1;
                        ImageColor3 = palette.on_accent;
                        BorderColor3 = rgb(0, 0, 0);
                        Image = ui.icons.check;
                        BackgroundTransparency = 1;
                        AnchorPoint = vec2(0.5, 0.5);
                        Position = dim2(0.5, 0, 0.5, 0);
                        Parent = items[ "outline" ];
                        Size = dim2(1, 2, 1, 2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(207, 210, 220);
                        ZIndex = 1;
                    });

                    library:create( "UICorner" , {
                        Parent = items[ "outline" ];
                        CornerRadius = dim(0, ui.radius.check - 1)
                    });
                    liquid.face(items.toggle_button, "tint", ui.radius.check)
                    local glass_scale = library:create("UIScale", {Parent = items.outline})
                    items.outline.AnchorPoint, items.outline.Position = vec2(0.5,0.5), dim2(0.5,0,0.5,0)
                    local lift = liquid.spring(items.outline, "cap", 0, function(p)
                        glass_scale.Scale = 1 + 0.18 * p
                    end)
                    items.toggle_button:GetPropertyChangedSignal("GuiState"):Connect(function()
                        lift(items.toggle_button.GuiState == Enum.GuiState.Press and 1 or 0, 16, 0.6)
                    end)
                    
            else
                items.toggle_button = library:create("TextButton", {
                    Parent = items.right_components, Name = "Switch", Text = "", LayoutOrder = 2,
                    AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = palette.switch_off,
                })
                items.inline, items.circle, render_switch = ui.switch_art(items.toggle_button)
            end
        end

        function cfg.set(bool)
            cfg.enabled = bool
            
            if cfg.type == "checkbox" then 
                library:tween(items[ "tick" ], {Rotation = bool and 0 or 45, ImageTransparency = bool and 0 or 1})
                library:tween(items[ "toggle_button" ], {BackgroundColor3 = bool and accent_color() or palette.checkbox_off})
                library:tween(items[ "outline" ], {BackgroundColor3 = bool and accent_color() or palette.checkbox_off})
            else
                render_switch(bool, initialized and 0.18 or nil)
            end

            local value = bool
            if scope and not scope.enabled then value = false end
            local notify = not initialized or not scope or scope.enabled or effective ~= value
            effective = value
            initialized = true
            if notify then cfg.callback(value) end

            if cfg.folding then 
                elements.Visible = bool
            end

            flags[cfg.flag] = effective
        end 
        
        local function activate()
            cfg.set(not cfg.enabled)
        end
        items.toggle.Activated:Connect(activate)
        ui.switch_target(items.toggle_button, activate)
        
        if cfg.seperator then
            library:create( "Frame" , {
                AnchorPoint = vec2(0, 1);
                Parent = self.items[ "elements" ];
                Position = dim2(0, 0, 1, 0);
                BorderColor3 = rgb(0, 0, 0);
                Size = dim2(1, 1, 0, 1);
                BorderSizePixel = 0;
                BackgroundTransparency = 0.5;
                BackgroundColor3 = palette.control_divider
            });
        end

        apply_setting(cfg.set, cfg.default)

        if cfg.type ~= "checkbox" then
            add_page_entrance(items.toggle, function()
                if cfg.enabled then
                    render_switch(false)
                    render_switch(true, 0.3)
                end
            end)
        end
        config_flags[cfg.flag] = cfg.set
        if scope then
            toggle_preferences[cfg.flag] = {control = cfg, scope = scope}
            insert(scope.toggles, function()
                if config_flags[cfg.flag] ~= cfg.set then return end
                local value = scope.enabled and cfg.enabled or false
                local previous = effective
                effective = value
                flags[cfg.flag] = value
                if previous == value then return end
                return function()
                    if effective == value then cfg.callback(value) end
                end
            end)
        end

        return setmetatable(cfg, library)
    end 
    
    function library:slider(options) 
        local cfg = {
            name = options.name or nil,
            suffix = options.suffix or "",
            flag = options.flag or library:next_flag(),
            callback = options.callback or function() end, 
            info = options.info or nil; 

            -- value settings
            min = options.min or options.minimum or 0,
            max = options.max or options.maximum or 100,
            interval = options.interval or options.decimal or 1,
            default = options.default or 10,
            value = options.default or 10, 
            seperator = options.seperator or options.Seperator or false;

            dragging = false,
            items = {}
        } 

        if cfg.interval == 0 then cfg.interval = 1 end

        flags[cfg.flag] = cfg.default

        local items = cfg.items; do
            items[ "slider_object" ] = library:create( "TextButton" , {
                FontFace = fonts.small;
                TextColor3 = rgb(0, 0, 0);
                BorderColor3 = rgb(0, 0, 0);
                Text = "";
                Parent = self.items[ "elements" ];
                Name = "\0";
                BackgroundTransparency = 1;
                Size = dim2(1, 0, 0, 0);
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.Y;
                TextSize = ui.type.detail;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            items[ "name" ] = library:create( "TextLabel" , {
                FontFace = fonts.small;
                TextColor3 = palette.text;  -- NEW: --text
                BorderColor3 = rgb(0, 0, 0);
                Text = cfg.name;
                Parent = items[ "slider_object" ];
                Name = "\0";
                Size = dim2(1, 0, 0, 0);
                BackgroundTransparency = 1;
                TextXAlignment = Enum.TextXAlignment.Left;
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.XY;
                TextSize = 14;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            if cfg.info then 
                items[ "info" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = palette.muted;  -- NEW: text-sub
                    BorderColor3 = rgb(0, 0, 0);
                    TextWrapped = true;
                    Text = cfg.info;
                    Parent = items[ "slider_object" ];
                    Name = "\0";
                    Position = dim2(0, 5, 0, 37);
                    Size = dim2(1, -10, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
            end 

            items[ "right_components" ] = library:create( "Frame" , {
                Parent = items[ "slider_object" ];
                Name = "\0";
                BackgroundTransparency = 1;
                Position = dim2(0, 4, 0, 23);
                BorderColor3 = rgb(0, 0, 0);
                Size = dim2(1, 0, 0, 12);
                BorderSizePixel = 0;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            
            items[ "slider" ] = library:create( "TextButton" , {
                FontFace = fonts.small;
                TextColor3 = rgb(0, 0, 0);
                BorderColor3 = rgb(0, 0, 0);
                Text = "";
                AutoButtonColor = false;
                AnchorPoint = vec2(0, 0.5);
                Parent = items[ "right_components" ];
                Name = "\0";
                Position = dim2(0, 0, 0.5, 0);
                Size = dim2(1, 0, 0, ui.rail);
                BorderSizePixel = 0;
                TextSize = ui.type.detail;
                BackgroundColor3 = palette.slider_track
            });
            
            library:create( "UICorner" , {
                Parent = items[ "slider" ];
                CornerRadius = ui.pill
            });
            
            items[ "fill" ] = library:create( "Frame" , {
                Name = "\0";
                Parent = items[ "slider" ];
                BorderColor3 = rgb(0, 0, 0);
                Size = dim2(0.5, 0, 1, 0);
                BorderSizePixel = 0;
                BackgroundColor3 = accent_color(palette.slider_fill)
            })
            library:apply_theme(items.fill, "accent", "BackgroundColor3")
            
            library:create( "UICorner" , {
                Parent = items[ "fill" ];
                CornerRadius = ui.pill
            });
            
            items[ "circle" ] = library:create( "Frame" , {
                AnchorPoint = vec2(0.5, 0.5);
                Parent = items[ "fill" ];
                Name = "\0";
                Position = dim2(1, 0, 0.5, 0);
                BorderColor3 = rgb(0, 0, 0);
                Size = dim_offset(ui.thumb, ui.thumb);
                BorderSizePixel = 0;
                BackgroundColor3 = palette.slider_thumb
            });
            
            items.hit = library:create("TextButton", {
                Parent = items.slider, Name = "AdjustValue", Text = "", AutoButtonColor = false,
                AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0),
                Size = dim2(1, 0, 0, ui.hit), BackgroundTransparency = 1,
            })
            items.slider.Selectable = false
            items.circle.Name = "SliderThumb"
            items.circle.ZIndex = 2
            items[ "value" ] = library:create( "TextLabel" , {
                FontFace = fonts.font;
                TextColor3 = palette.slider_value;
                BorderColor3 = rgb(0, 0, 0);
                Text = "50%";
                Parent = items[ "slider_object" ];
                Name = "\0";
                Size = dim2(1, 0, 0, 0);
                Position = dim2(0, 6, 0, 0);
                BackgroundTransparency = 1;
                TextXAlignment = Enum.TextXAlignment.Right;
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.XY;
                TextSize = 14;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
        end 

        local range = cfg.max - cfg.min
        local unit = ui.rail / 32
        local pos, press, stretch = {x = 0, v = 0}, {x = 0, v = 0}, 0
        local fraction, initialized = 0, false
        local draw = liquid.thumb(items.circle)
        local function frame(dt, snap)
            local width = max(1, items.slider.AbsoluteSize.X)
            local a, b
            if snap then
                pos.x, pos.v, press.x, press.v, stretch = fraction, 0, 0, 0, 0
            else
                a = liquid.step(pos, fraction, 30, 1, dt)
                b = liquid.step(press, cfg.dragging and 1 or 0, 16, 0.6, dt)
                local speed = pos.v * width / unit
                stretch += (clamp(speed * 0.00009, -0.04, 0.04) - stretch) * min(1, dt * 18)
            end
            local p, clear = clamp(press.x, -0.12, 1.15), clamp(press.x, 0, 1)
            local w = ui.even((ui.thumb + (245 * unit - ui.thumb) * p) * (1 + abs(stretch)))
            local h = (ui.switch.height - 2 * ui.switch.inset) * (1 - p) + 120 * unit * p
            local inset = min(width * 0.5, w * 0.5 * (1 - 0.44 * clear))
            local fill = math.round(clamp(pos.x, 0, 1) * width)
            local x = math.round(clamp(fill, inset, width - inset))
            items.fill.Size = dim2(0, fill, 1, 0)
            items.circle.Position = dim2(1, x - fill, 0.5, 0)
            draw(p, w, h * (1 - abs(stretch) * 0.45), 0.5 + (fill - x) / max(w - 8, 1))
            return a or b or abs(stretch) > 0.0001
        end
        local function wake()
            if ui.reduce then frame(0, true) else liquid.run(items.slider, "slider", frame) end
        end
        items.slider:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            if not cfg.dragging then frame(0, true) end
        end)
        add_page_entrance(items.slider_object, function()
            if cfg.dragging then return end
            pos.x, pos.v = 0, 0
            frame(0, false)
            wake()
        end)
        function cfg.set(value)
            cfg.value = clamp(library:round(value, cfg.interval), cfg.min, cfg.max)
            fraction = range > 0 and (cfg.value - cfg.min) / range or 0
            if initialized then wake() else frame(0, true) end
            initialized = true
            items.value.Text = tostring(cfg.value) .. cfg.suffix
            flags[cfg.flag] = cfg.value
            cfg.callback(flags[cfg.flag])
        end
        items.hit.InputBegan:Connect(function(input)
            if cfg.dragging then return end
            local track, start = items.slider, input.Position.X
            local width = max(1, track.AbsoluteSize.X)
            local origin = fraction
            local center = items.circle.AbsolutePosition.X + items.circle.AbsoluteSize.X / 2
            local inside = abs(start - center) <= items.circle.AbsoluteSize.X / 2 + 2
            local function update(current)
                local x = current.Position.X
                local f = inside and (origin + (x - start) / width) or ((x - track.AbsolutePosition.X) / width)
                if x <= track.AbsolutePosition.X then f = 0 elseif x >= track.AbsolutePosition.X + width then f = 1 end
                local value = cfg.min + range * clamp(f, 0, 1)
                if library:round(value, cfg.interval) ~= cfg.value then cfg.set(value) end
            end
            if liquid.capture(items.hit, input, update, function(cancelled, last)
                if not cancelled then update(last) end
                cfg.dragging = false
                wake()
            end) then
                cfg.dragging = true
                if not inside then update(input) end
                wake()
            end
        end)

        if cfg.seperator then 
            library:create( "Frame" , {
                AnchorPoint = vec2(0, 1);
                Parent = self.items[ "elements" ];
                Position = dim2(0, 0, 1, 0);
                BorderColor3 = rgb(0, 0, 0);
                Size = dim2(1, 1, 0, 1);
                BorderSizePixel = 0;
                BackgroundTransparency = 0.5;
                BackgroundColor3 = palette.control_divider
            });
        end 

        apply_setting(cfg.set, cfg.default)
        config_flags[cfg.flag] = cfg.set

        return setmetatable(cfg, library)
    end 

    -- Reveal only the edges that lead to more content. Never wash out the fixed search bar.
    function ui.scroll_edges(scroller, top, bottom)
        local function edge(upper)
            local fade = library:create("Frame", {
                Parent = scroller.Parent, Name = upper and "MoreAbove" or "MoreBelow", ZIndex = 3,
                Size = dim2(1, -18, 0, 18), BorderSizePixel = 0, BackgroundTransparency = 1,
                Position = upper and dim_offset(8, top) or dim2(0, 8, 1, -bottom - 18),
                BackgroundColor3 = palette.surface, Interactable = false,
            })
            library:create("UIGradient", {
                Parent = fade, Rotation = upper and 90 or -90,
                Transparency = numseq({numkey(0, 0.04), numkey(1, 1)}),
            })
            local visible = false
            return function(show)
                if show == visible then return end
                visible = show
                motion(fade, {BackgroundTransparency = show and 0 or 1}, 0.12)
            end
        end
        local before, after = edge(true), edge(false)
        local function update()
            local y = scroller.CanvasPosition.Y
            before(scroller.Visible and y > 1)
            after(scroller.Visible and y + scroller.AbsoluteWindowSize.Y < scroller.AbsoluteCanvasSize.Y - 1)
        end
        for _, key in ipairs({"CanvasPosition", "AbsoluteWindowSize", "AbsoluteCanvasSize", "Visible"}) do
            scroller:GetPropertyChangedSignal(key):Connect(update)
        end
        update()
    end

    function ui.check(button, x)
        local check = ui.icon(button, "Check", ui.icons.check, 16, accent_color(palette.accent_ink), dim2(0, x, 0.5, 0))
        check.Visible = false
        return check
    end

    function ui.option(parent, text, size)
        local button = library:create("TextButton", {
            Parent = parent, Name = "Option", Text = text, AutoButtonColor = false,
            Size = dim2(1, 0, 0, ui.menu.row), TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = fonts.small, TextSize = ui.text_size(text, size),
            TextWrapped = true, LineHeight = ui.menu.line, TextColor3 = palette.text,
            BorderSizePixel = 0, BackgroundColor3 = palette.raised, BackgroundTransparency = 1,
        })
        round_panel(button, ui.radius.selection)
        library:create("UIPadding", {
            Parent = button, PaddingLeft = dim(0, ui.menu.inset - 8), PaddingRight = dim(0, 12),
        })
        ui.check(button, -18)
        button:GetPropertyChangedSignal("GuiState"):Connect(function()
            local hover = button.GuiState == Enum.GuiState.Hover or button.GuiState == Enum.GuiState.Press
            motion(button, {BackgroundTransparency = hover and 0 or 1}, 0.1)
        end)
        return button
    end

    function ui.option_height(option, remaining)
        local text, size = option.Text, option.TextSize
        if (utf8.len(text) or #text) * (size + 10) <= remaining and not text:find("\n") then return ui.menu.row end
        local box = measure_text(text, fonts.font, size, remaining)
            or text_service:GetTextSize(text, size, Enum.Font.GothamBold, vec2(remaining, 10000))
        if box.Y <= size + 2 then return ui.menu.row end
        return max(ui.menu.row, ui.even(math.ceil(box.Y * ui.menu.line) + ui.space.lg))
    end

    function ui.paint_option(button, selected)
        button.Check.Visible = selected
        button.BackgroundTransparency = button.GuiState == Enum.GuiState.Hover and 0 or 1
        button.FontFace = selected and fonts.font or fonts.small
        set_ui_property(button, "TextColor3", selected and palette.selected_nav_text or palette.nav_text)
    end

    function library:dropdown(options)
        local cfg = {
            name = options.name or nil;
            info = options.info or nil;
            flag = options.flag or library:next_flag();
            options = options.items or {""};
            callback = options.callback or function() end;
            multi = options.multi or false;
            scrolling = options.scrolling or false;
            max_visible_items = options.max_visible_items or 12;
            searchable = options.searchable ~= false;
            width = options.width or 100;
            open = false;
            option_instances = {};
            multi_items = {};
            ignore = options.ignore or false;
            items = {};
            y_size = 0;
            seperator = options.seperator or options.Seperator or false;
            search_text = "";
        }   

        cfg.default = options.default or (cfg.multi and {cfg.options[1]}) or cfg.options[1] or "None"
        flags[cfg.flag] = cfg.default

        local header_height = cfg.info and 38 or 22
        local screen = library.items
        local option_height, search_height = ui.menu.row, ui.search.height
        local list_top = cfg.searchable and search_height + 16 or ui.menu.edge
        local outside, layer, viewport, backdrop

        local items = cfg.items; do 
            items["dropdown_object"] = library:create("Frame", {
                Parent = self.items["elements"];
                Name = "\0";
                BackgroundTransparency = 1;
                Size = dim2(1, 0, 0, 0);
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.Y;
                BackgroundColor3 = rgb(207, 210, 220);
            });

            items["header"] = library:create("Frame", {
                Parent = items["dropdown_object"];
                Name = "\0";
                BackgroundTransparency = 1;
                Size = dim2(1, 0, 0, header_height);
                BorderSizePixel = 0;
                BackgroundColor3 = rgb(207, 210, 220);
            });

            items["name"] = library:create("TextLabel", {
                FontFace = fonts.small;
                TextColor3 = palette.text;
                BorderColor3 = rgb(0, 0, 0);
                Text = cfg.name or "Dropdown";
                Parent = items["header"];
                Name = "\0";
                Position = dim2(0, 0, 0, 0);
                Size = dim2(1, -55, 0, 20);
                BackgroundTransparency = 1;
                TextXAlignment = Enum.TextXAlignment.Left;
                BorderSizePixel = 0;
                TextSize = 14;
                BackgroundColor3 = rgb(207, 210, 220);
            });

            if cfg.info then
                items["info"] = library:create("TextLabel", {
                    FontFace = fonts.small;
                    TextColor3 = palette.muted;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.info;
                    Parent = items["header"];
                    Name = "\0";
                    Position = dim2(0, 5, 0, 20);
                    Size = dim2(1, -60, 0, 16);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    TextSize = 12;
                    BackgroundColor3 = rgb(207, 210, 220);
                });
            end

            items["dropdown"] = library:create("TextButton", {
                Text = "";
                AutoButtonColor = false;
                AnchorPoint = vec2(1, 0);
                Parent = items["header"];
                Name = "\0";
                Position = dim2(1, 0, 0, 0);
                Size = dim2(0, 0, 0, 22);
                AutomaticSize = Enum.AutomaticSize.X;
                BorderSizePixel = 0;
                BackgroundColor3 = palette.raised;
                BorderColor3 = rgb(0, 0, 0);
                ClipsDescendants = false;
            });

            liquid.face(items.dropdown, "field", ui.radius.field)
            items.sub_text = library:create("TextLabel", {
                Parent = items.dropdown, Name = "Selection", BackgroundTransparency = 1,
                Position = dim_offset(ui.fieldInset, 0), Size = dim2(1, -ui.fieldInset - 40, 1, 0),
                FontFace = fonts.regular, TextColor3 = palette.text, Text = "Select",
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                TextSize = ui.type.body,
            })
            items.indicator = ui.chevron(items.dropdown)
            items.indicator.Position = dim2(1, -ui.hit / 2, 0.5, 0)
            items.dropdown:GetPropertyChangedSignal("GuiState"):Connect(function()
                local state = items.dropdown.GuiState
                local tint = state == Enum.GuiState.Press and palette.border
                    or (state == Enum.GuiState.Hover and palette.selected_tab or palette.raised)
                motion(items.dropdown, {BackgroundColor3 = tint}, 0.12)
            end)

            -- Keep the overlay outside the section's layout and scrolling/clipping hierarchy.
            layer = library:create("Frame", {
                Parent = screen, Name = "DropdownModal", Visible = false, ZIndex = 40,
                Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1,
            })
            outside = library:create("TextButton", {
                Parent = layer, Name = "Dismiss", Text = "", AutoButtonColor = false,
                Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1, Modal = true,
            })
            -- Native UIBlur cannot render inside the reveal CanvasGroup. Match
            -- the panel itself, leaving the shadow padding outside the blur.
            backdrop = library:create("Frame", {
                Parent = layer, Name = "DropdownBackdrop", BackgroundTransparency = 1, Interactable = false,
            })
            round_panel(backdrop, ui.radius.popover)
            viewport = library:create("CanvasGroup", {
                Parent = layer, Name = "DropdownReveal", ZIndex = 2,
                BackgroundTransparency = 1, GroupTransparency = 1,
            })
            items.dropdown_reveal = viewport
            items.dropdown_holder = library:create("Frame", {
                Parent = viewport, Name = "DropdownPanel", ZIndex = 2, Active = true,
                Position = dim_offset(9, 9), Size = dim2(1, -18, 1, -22),
                BorderSizePixel = 0, BackgroundColor3 = palette.surface,
            })
            modal_shadow(items.dropdown_holder)
            round_panel(items.dropdown_holder, ui.radius.popover, palette.border, 0.2)
            ipad.surface(items.dropdown_holder, {
                blur = "Heavy", shared = true, alpha = 0.17, frost = true,
                modal = layer, backdrop = backdrop, fade = viewport,
            })
            liquid.face(items.dropdown_holder, "panel", ui.radius.popover, {noShadow = true})

            if cfg.searchable then
                items.search_holder = library:create("Frame", {
                    Parent = items.dropdown_holder, Name = "DropdownSearch",
                    Position = dim_offset(8, 8), Size = dim2(1, -16, 0, search_height),
                    BackgroundColor3 = palette.raised, BorderSizePixel = 0,
                })
                liquid.face(items.search_holder, "field", ui.radius.field)
                create_search_icon(items.search_holder)
                items.search_box = library:create("TextBox", {
                    Parent = items.search_holder, Name = "Search", Text = "", PlaceholderText = "Search",
                    FontFace = fonts.regular, TextColor3 = palette.text, PlaceholderColor3 = palette.search_placeholder,
                    TextXAlignment = Enum.TextXAlignment.Left, TextSize = ui.type.body,
                    Position = dim_offset(ui.search.inset, 0), BackgroundTransparency = 1, ClearTextOnFocus = false,
                })
                items.clear_search = ui.search_field(items.search_holder, items.search_box, ui.search.inset)
            end
            items.scroll_frame = library:create("ScrollingFrame", {
                Parent = items.dropdown_holder, Name = "DropdownOptions",
                Position = dim_offset(8, list_top), Size = dim2(1, -16, 1, -list_top - ui.menu.edge),
                BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = dim2(),
                ScrollingDirection = Enum.ScrollingDirection.Y, ElasticBehavior = Enum.ElasticBehavior.Never,
                ScrollBarThickness = 3, ScrollBarImageColor3 = palette.border,
            })
            library:create("UIListLayout", {
                Parent = items.scroll_frame, SortOrder = Enum.SortOrder.LayoutOrder,
            })
            items.empty = library:create("TextLabel", {
                Parent = items.dropdown_holder, Name = "Empty", Text = "No results", Visible = false,
                Position = dim_offset(8, list_top), Size = dim2(1, -16, 0, option_height),
                BackgroundTransparency = 1, TextColor3 = palette.muted, TextSize = ui.type.detail, TextWrapped = true,
            })
            ui.scroll_edges(items.scroll_frame, list_top, ui.menu.edge)
        end

        function cfg.render_option(text)
            return ui.option(items.scroll_frame, text, ui.type.body)
        end
        local paint_option = ui.paint_option

        local above, measured_width, initial_height, intrinsic_width
        local host = screen:FindFirstChild("Millenium")
        local function fit_dropdown()
            if not cfg.open then return end
            local anchor = items.dropdown
            local origin = anchor.AbsolutePosition - screen.AbsolutePosition
            local bounds = screen.AbsoluteSize
            local region = host and min(bounds.X, host.AbsoluteSize.X) or bounds.X
            local cap = min(max(1, bounds.X - 16), max(anchor.AbsoluteSize.X, math.floor(region * ui.menu.maxShare + 2)))
            if not intrinsic_width then
                -- Measure once per option set. Filtering must never change the width under the pointer.
                local natural = ui.menu.minWidth
                for _, option in ipairs(cfg.option_instances) do
                    local label, size = option.Text, option.TextSize
                    local natural_label = max(ui.width(label, fonts.font, size), ui.width(label, fonts.small, size))
                    if not cfg.open or not option.Parent then return end
                    natural = max(natural, natural_label + 68)
                end
                intrinsic_width = natural
            end
            local width = min(max(intrinsic_width, anchor.AbsoluteSize.X), cap)
            local limit = cfg.scrolling and max(1, cfg.max_visible_items) or 8
            local content, count, visible_height = 0, 0, 0
            local remaining = max(1, width - 66)
            for _, option in ipairs(cfg.option_instances) do
                if measured_width ~= width then
                    local height = ui.option_height(option, remaining)
                    if not cfg.open or not option.Parent then return end
                    option.Size = dim2(1, 0, 0, height)
                end
                if option.Visible then
                    count += 1
                    content += option.Size.Y.Offset
                    if count <= limit then visible_height = content end
                end
            end
            measured_width = width
            items.scroll_frame.CanvasSize = dim_offset(0, content)
            local peek = count > limit and floor(option_height * 0.52) or 0
            local desired = list_top + max(option_height, visible_height) + ui.menu.edge + peek
            -- Keep the search box stationary when a menu opens above the field.
            local anchor_height = cfg.search_text ~= "" and initial_height or desired
            local below = origin.Y + anchor.AbsoluteSize.Y + 6
            local bottom_room, top_room = bounds.Y - below - 8, origin.Y - 14
            above = anchor_height > bottom_room and top_room > bottom_room
            local room = max(list_top + option_height + ui.menu.edge, bottom_room, top_room)
            local height = min(desired, room, max(1, bounds.Y - 16))
            if cfg.search_text == "" then initial_height = height end
            local x = clamp(origin.X, 8, max(8, bounds.X - width - 8))
            local y = clamp(above and origin.Y - min(anchor_height, room) - 6 or below, 8, max(8, bounds.Y - height - 8))
            backdrop.Size = dim_offset(width, height)
            backdrop.Position = dim_offset(x, y)
            viewport.Size = dim_offset(width + 18, height + 22)
            viewport.Position = dim_offset(x - 9, y - 9)
        end

        function cfg.filter_options(search)
            local query, count = search:lower():match("^%s*(.-)%s*$"), 0
            for _, option in cfg.option_instances do
                option.Visible = query == "" or option.Text:lower():find(query, 1, true) ~= nil
                if option.Visible then count += 1 end
            end
            items.empty.Visible = count == 0
            items.empty.Text = #cfg.option_instances == 0 and "No options available" or "No matching options"
            items.scroll_frame.CanvasSize = dim_offset(0, count * option_height)
            items.scroll_frame.CanvasPosition = vec2()
            fit_dropdown()
        end
        ui.on_text_change(items.dropdown, function()
            intrinsic_width, measured_width = nil, nil
            fit_dropdown()
        end)
        local focus_request, follow, resize, restore_selection
        local show = liquid.popup(layer, items.dropdown, items.dropdown_holder, "stretch", viewport)
        function cfg.set_visible(bool)
            bool = not not bool
            local was_open = active_dropdown == cfg
            cfg.open = bool
            if was_open == bool then return end
            if focus_request then task.cancel(focus_request) focus_request = nil end
            if bool then
                -- A dropdown in a gear panel must not dismiss its parent.
                if library.current_open ~= self then
                    library:close_element()
                elseif active_dropdown then
                    active_dropdown.set_visible(false)
                end
                active_dropdown = cfg
                if items.search_box then items.search_box.Text = "" end
                cfg.filter_options("")
                if not cfg.open then return end
                local offset = 0
                local focus_option
                local view = backdrop.Size.Y.Offset - list_top - ui.menu.edge
                for _, option in ipairs(cfg.option_instances) do
                    focus_option = focus_option or option
                    if option.Check.Visible then
                        focus_option = option
                        if offset + option.Size.Y.Offset > view then
                            items.scroll_frame.CanvasPosition = vec2(0, max(0, offset - floor((view - option.Size.Y.Offset) / 2)))
                        end
                        break
                    end
                    offset += option.Size.Y.Offset
                end
                follow = items.dropdown:GetPropertyChangedSignal("AbsolutePosition"):Connect(fit_dropdown)
                resize = items.dropdown:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit_dropdown)
                show(true)
                restore_selection = gui_service.SelectedObject == items.dropdown
                if restore_selection and focus_option then gui_service.SelectedObject = focus_option end
                ui.face_chevron(items.indicator, true, true)
                if not restore_selection and (options.searchable or #cfg.option_instances > 7) and cfg.searchable and not uis.TouchEnabled then
                    focus_request = task.delay(0.16, function()
                        focus_request = nil
                        if library and screen.Enabled and visible_in(items.search_box, screen) then
                            items.search_box:CaptureFocus()
                        end
                    end)
                end
            else
                active_dropdown = nil
                if follow then follow:Disconnect() follow = nil end
                if resize then resize:Disconnect() resize = nil end
                if items.search_box then items.search_box:ReleaseFocus() end
                local selected = gui_service.SelectedObject
                if restore_selection and selected and selected:IsDescendantOf(layer) then
                    gui_service.SelectedObject = items.dropdown
                end
                restore_selection = false
                ui.face_chevron(items.indicator, false, true)
            end
            outside.Visible = bool
            viewport.Interactable = bool
            if not bool then show(false) end
        end

        outside.Activated:Connect(function() cfg.set_visible(false) end)
        items.dropdown_object.Destroying:Once(function()
            if active_dropdown == cfg then active_dropdown = nil end
            if focus_request then task.cancel(focus_request) end
            layer:Destroy()
        end)

        function cfg.set(value)
            local selected = {}
            local isTable = type(value) == "table"

            for _, option in cfg.option_instances do 
                paint_option(option, false)
            end

            if value == nil then
                if cfg.multi then
                    cfg.multi_items = {}
                end

                if items["sub_text"] then
                    items.sub_text.Text = #cfg.option_instances > 0 and "Select" or "No options"
                end

                flags[cfg.flag] = cfg.multi and {} or ""
                cfg.callback(flags[cfg.flag])
                return
            end

            if cfg.multi then
                if isTable then
                    cfg.multi_items = {}
                    for _, v in ipairs(value) do
                        insert(cfg.multi_items, v)
                    end

                    for _, option in cfg.option_instances do 
                        if find(cfg.multi_items, option.Text) then
                            insert(selected, option.Text)
                            paint_option(option, true)
                        end
                    end
                else
                    local found = false
                    for i, item in ipairs(cfg.multi_items) do
                        if item == value then
                            remove(cfg.multi_items, i)
                            found = true
                            break
                        end
                    end

                    if not found then
                        insert(cfg.multi_items, value)
                    end

                    for _, option in cfg.option_instances do 
                        if find(cfg.multi_items, option.Text) then
                            paint_option(option, true)
                        end
                    end

                    for _, item in ipairs(cfg.multi_items) do
                        insert(selected, item)
                    end
                end
            else
                for _, option in cfg.option_instances do 
                    if option.Text == value then 
                        insert(selected, option.Text)
                        paint_option(option, true)
                    end
                end
            end

            if items["sub_text"] then
                items.sub_text.Text = #selected > 0 and concat(selected, ", ") or (#cfg.option_instances > 0 and "Select" or "No options")
            end

            flags[cfg.flag] = cfg.multi and selected or (selected[1] or "")
            cfg.callback(flags[cfg.flag]) 
        end

        function cfg.refresh_options(list) 
            measured_width, intrinsic_width = nil, nil
            cfg.y_size = 0
            for _, option in cfg.option_instances do 
                option:Destroy() 
            end
            cfg.option_instances = {} 

            for _, option in list do 
                local button = cfg.render_option(option)
                cfg.y_size += option_height
                insert(cfg.option_instances, button)

                paint_option(button, (cfg.multi and find(cfg.multi_items, button.Text) ~= nil)
                    or (not cfg.multi and flags[cfg.flag] == button.Text))
                button.Activated:Connect(function()
                    if not cfg.multi then cfg.set_visible(false) end
                    cfg.set(button.Text)
                end)
            end
            local available = #cfg.option_instances > 0
            items.dropdown.Interactable = available
            items.indicator.Visible = available
            items.sub_text.Size = dim2(1, available and -52 or -26, 1, 0)
            set_ui_property(items.sub_text, "TextColor3", available and palette.text or palette.muted)
            if not available then
                items.sub_text.Text = "No options"
            elseif items.sub_text.Text == "No options" then
                items.sub_text.Text = "Select"
            end
            cfg.filter_options(cfg.open and cfg.search_text or "")
        end

        items.dropdown.Activated:Connect(function()
            cfg.set_visible(not cfg.open)
        end)

        if cfg.searchable then
            items.search_box:GetPropertyChangedSignal("Text"):Connect(function()
                cfg.search_text = items.search_box.Text
                cfg.filter_options(cfg.search_text)
            end)
        end

        if cfg.seperator then 
            library:create("Frame", {
                AnchorPoint = vec2(0, 1);
                Parent = self.items["elements"];
                Position = dim2(0, 0, 1, 0);
                BorderColor3 = rgb(0, 0, 0);
                Size = dim2(1, 1, 0, 1);
                BorderSizePixel = 0;
                BackgroundTransparency = 0.5;
                BackgroundColor3 = palette.control_divider;
            });
        end

        if cfg.multi then
            local default_items = type(cfg.default) == "table" and cfg.default or {cfg.default}
            cfg.multi_items = {}
            for _, v in ipairs(default_items) do
                insert(cfg.multi_items, v)
            end
            flags[cfg.flag] = {}
            for _, v in ipairs(cfg.multi_items) do
                insert(flags[cfg.flag], v)
            end
        else
            flags[cfg.flag] = cfg.default
        end

        config_flags[cfg.flag] = cfg.set
        cfg.refresh_options(cfg.options)
        apply_setting(cfg.set, cfg.default)
            
        return setmetatable(cfg, library)
    end

    -- A value badge sizes to its text, then loops only the clipped part. Keep
    -- the original TextLabel as the data source for config changes.
    function liquid.badge(row, value)
        local holder = library:create("Frame", {
            Parent = row.right_components, Name = "Badge", BorderSizePixel = 0,
            Size = dim_offset(50, 26), BackgroundColor3 = palette.selected_tab,
        })
        liquid.face(holder, "badge", ui.pill)
        local clip = library:create("Frame", {
            Parent = holder, Name = "BadgeText", ClipsDescendants = true, BackgroundTransparency = 1,
            Position = dim_offset(10, 0), Size = dim2(1, -20, 1, 0),
        })
        local function label()
            return library:create("TextLabel", {
                Parent = clip, TextColor3 = accent_color(palette.accent_ink), Text = "",
                FontFace = fonts.font, TextSize = ui.type.detail, BackgroundTransparency = 1,
            })
        end
        local first, copy = label(), label()
        local hot, width, text = false
        local revision = 0
        local function fit()
            revision += 1
            local id = revision
            local str = first.Text
            if str ~= text then
                local measured = ui.width(str, first.FontFace, first.TextSize)
                if id ~= revision or not first.Parent or first.Text ~= str then return end
                text, width = str, measured + 2
                copy.Text = str
            end
            local available = clamp(floor(row.label.AbsoluteSize.X * 0.53), 50, 220)
            local overflow = width + 20 > available
            holder.Size = dim_offset(min(width + 20, available), 26)
            first.Position = dim2()
            first.Size = dim2(1, 0, 1, 0)
            first.TextTruncate = Enum.TextTruncate.AtEnd
            copy.Visible = false
            if not overflow or ui.reduce then return end
            first.Size, copy.Size = dim_offset(width, 26), dim_offset(width, 26)
            first.TextTruncate = Enum.TextTruncate.None
            local x, speed, delay = 0, 1, 0.85
            local period = width + 24
            liquid.run(holder, "marquee", function(dt, reduce)
                if id ~= revision or not library or not holder.Parent then return false end
                if reduce then
                    first.Size, first.Position, first.TextTruncate = dim2(1, 0, 1, 0), dim2(), Enum.TextTruncate.AtEnd
                    copy.Visible = false
                    return false
                end
                if not library.items.Enabled or not visible_in(holder, library.items) then
                    task.delay(0.35, function()
                        if library and id == revision and holder.Parent then fit() end
                    end)
                    return false
                end
                delay -= dt
                if delay <= 0 then
                    speed += clamp((hot and 3.5 or 1) - speed, -dt * 1.6, dt * 1.6)
                    x = (x + dt * 24 * speed) % period
                    first.Position, copy.Position = dim_offset(-math.round(x), 0), dim_offset(period - math.round(x), 0)
                    copy.Visible = true
                end
                return true
            end)
        end
        holder.MouseEnter:Connect(function() hot = true end)
        holder.MouseLeave:Connect(function() hot = false end)
        row.label:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
        first.Text = tostring(value)
        first:GetPropertyChangedSignal("Text"):Connect(fit)
        fit()
        return first
    end

    function library:label(options)
        local cfg = {
            enabled = options.enabled or nil,
            name = options.name or nil,
            seperator = options.seperator or options.Seperator or false;
            info = options.info or nil; 

            items = {};
        }

        local items = cfg.items; do 
        items[ "label" ] = library:create( "TextButton" , {
            FontFace = fonts.small;
            TextColor3 = rgb(0, 0, 0);
            BorderColor3 = rgb(0, 0, 0);
            Text = "";
            Parent = self.items[ "elements" ] or self[ "parent" ];
            Name = "\0";
            BackgroundTransparency = 1;
            Size = dim2(1, 0, 0, 0);
            BorderSizePixel = 0;
            AutomaticSize = Enum.AutomaticSize.Y;
            TextSize = ui.type.detail;
            BackgroundColor3 = rgb(207, 210, 220)
        });
        
        if cfg.name then
            items[ "name" ] = library:create( "TextLabel" , {
                FontFace = fonts.small;
                TextColor3 = palette.text;  -- NEW: --text
                BorderColor3 = rgb(0, 0, 0);
                Text = cfg.name;
                Parent = items[ "label" ];
                Name = "\0";
                Size = dim2(1, 0, 0, 0);
                BackgroundTransparency = 1;
                TextXAlignment = Enum.TextXAlignment.Left;
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.XY;
                TextSize = 14;
                BackgroundColor3 = rgb(207, 210, 220)
            });
        end

        if cfg.info then 
            items[ "info" ] = library:create( "TextLabel" , {
            FontFace = fonts.small;
            TextColor3 = palette.muted;  -- NEW: text-sub
            BorderColor3 = rgb(0, 0, 0);
            TextWrapped = true;
            Text = cfg.info;
            Parent = items[ "label" ];
            Name = "\0";
            Position = dim2(0, 5, 0, 17);
            Size = dim2(1, -10, 0, 0);
            BackgroundTransparency = 1;
            TextXAlignment = Enum.TextXAlignment.Left;
            BorderSizePixel = 0;
            AutomaticSize = Enum.AutomaticSize.XY;
            TextSize = 14;
            BackgroundColor3 = rgb(207, 210, 220)
            });
        end 
        
        if items[ "name" ] then
        end
        
        items[ "right_components" ] = library:create( "Frame" , {
            Parent = items[ "label" ];
            Name = "\0";
            Position = dim2(1, 0, 0, 0);
            BorderColor3 = rgb(0, 0, 0);
            Size = dim2(0, 0, 1, 0);
            BorderSizePixel = 0;
            BackgroundColor3 = rgb(207, 210, 220)
        });
        
        library:create( "UIListLayout" , {
            FillDirection = Enum.FillDirection.Horizontal;
            HorizontalAlignment = Enum.HorizontalAlignment.Right;
            Parent = items[ "right_components" ];
            Padding = dim(0, 9);
            SortOrder = Enum.SortOrder.LayoutOrder
        });                
        end 
        if options.badge ~= nil then items.badge = liquid.badge(items, options.badge) end

        function cfg.set_name(text)
            cfg.name = text
            if items[ "name" ] then
                items[ "name" ].Text = text
            else
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = palette.text;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = text;
                    Parent = items[ "label" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
            end
        end

        function cfg.set_info(text)
            cfg.info = text
            if items[ "info" ] then
                items[ "info" ].Text = text
            else
                items[ "info" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = palette.muted;
                    BorderColor3 = rgb(0, 0, 0);
                    TextWrapped = true;
                    Text = text;
                    Parent = items[ "label" ];
                    Name = "\0";
                    Position = dim2(0, 5, 0, 17);
                    Size = dim2(1, -10, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
            end
        end

        if cfg.seperator then 
            library:create( "Frame" , {
                AnchorPoint = vec2(0, 1);
                Parent = self.items[ "elements" ];
                Position = dim2(0, 0, 1, 0);
                BorderColor3 = rgb(0, 0, 0);
                Size = dim2(1, 1, 0, 1);
                BorderSizePixel = 0;
                BackgroundTransparency = 0.5;
                BackgroundColor3 = palette.control_divider
            });
        end 

        return setmetatable(cfg, library)
    end 
    -- A nested picker owns only its dismiss layer. Closing it leaves the gear panel in place.
    function ui.popup(owner, cfg, anchor, panel, width, height)
        local screen = library.items
        local layer = library:create("Frame", {
            Parent = screen, Name = "PopupLayer", Size = dim2(1, 0, 1, 0),
            BackgroundTransparency = 1, Visible = false, ZIndex = 44,
        })
        local outside = library:create("TextButton", {
            Parent = layer, Name = "Dismiss", Size = dim2(1, 0, 1, 0),
            Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Modal = true,
        })
        panel.Parent, panel.ZIndex, panel.Active = layer, 2, true
        liquid.menu_surface(layer, panel)
        local show = liquid.popup(layer, anchor, panel, "grow")
        local follow
        local function fit()
            local bounds = screen.AbsoluteSize
            local w, h = min(width, max(1, bounds.X - 16)), min(height, max(1, bounds.Y - 16))
            panel.Size = dim_offset(w, h)
            place_popup(panel, anchor, w, h, true)
        end
        anchor.Destroying:Once(function()
            if follow then follow:Disconnect() end
            if library then
                local index = find(library.open_popups, cfg)
                if index then remove(library.open_popups, index) end
            end
            layer:Destroy()
        end)
        outside.Activated:Connect(function() cfg.set_visible(false) end)
        return function(open)
            if cfg.open == open then return end
            cfg.open = open
            if open then
                local current = library.current_open
                local parent = current and current.items and current.items.outline
                local nested = parent and anchor:IsDescendantOf(parent)
                if current ~= owner and not nested then library:close_element() end
                insert(library.open_popups, cfg)
                fit()
                follow = anchor:GetPropertyChangedSignal("AbsolutePosition"):Connect(fit)
            else
                local index = find(library.open_popups, cfg)
                if index then remove(library.open_popups, index) end
                if follow then follow:Disconnect() follow = nil end
            end
            show(open)
        end
    end
    function library:colorpicker(options) 
        local cfg = {
            name = options.name or "Color", 
            flag = options.flag or library:next_flag(),

            color = options.color or color(1, 1, 1),
            alpha = options.alpha and 1 - options.alpha or 0,
            
            open = false, 
            callback = options.callback or function() end,
            items = {};

            seperator = options.seperator or options.Seperator or false;
        }

        local pointer, dragging, sample

        local h, s, v = cfg.color:ToHSV() 
        local a = cfg.alpha 

        flags[cfg.flag] = {Color = cfg.color, Transparency = cfg.alpha}

        local label; 
        if not self.items.right_components then 
            label = self:label({name = cfg.name, seperator = cfg.seperator})
        end

        local items = cfg.items; do 
            -- Component
                items[ "colorpicker" ] = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    AnchorPoint = vec2(1, 0);
                    Parent = label and label.items.right_components or self.items[ "right_components" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    Size = dim_offset(26, 26);
                    BorderSizePixel = 0;
                    TextSize = ui.type.detail;
                    BackgroundColor3 = rgb(54, 31, 184)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "colorpicker" ];
                    CornerRadius = dim(0, ui.radius.key)
                });
                
                items[ "colorpicker_inline" ] = library:create( "Frame" , {
                    Parent = items[ "colorpicker" ];
                    Size = dim2(1, -2, 1, -2);
                    Name = "\0";
                    BorderMode = Enum.BorderMode.Inset;
                    BorderColor3 = rgb(0, 0, 0);
                    Position = dim2(0, 1, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(54, 31, 184)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "colorpicker_inline" ];
                    CornerRadius = dim(0, ui.radius.key - 1)
                });
                
                inset_stroke(library:create("UIStroke", {
                    Parent = items.colorpicker, Color = palette.muted,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.55,
                }))
            --
            
            -- Colorpicker
                items[ "colorpicker_holder" ] = library:create( "CanvasGroup" , {
                    Parent = library[ "other" ];
                    Name = "\0";
                    Position = dim2();
                    Size = dim_offset(248, 256);
                    BorderSizePixel = 0;
                    Visible = true;
                    BackgroundTransparency = 0;
                    BackgroundColor3 = palette.surface
                });

                items.colorpicker_fade = library:create("Frame", {
                    Parent = items.colorpicker_holder, Name = "Fade", BackgroundTransparency = 1,
                    BorderSizePixel = 0, Size = dim2(1, 0, 1, 0), ZIndex = 100, BackgroundColor3 = palette.card,
                })
                round_panel(items.colorpicker_fade, ui.radius.popover)
                
                items[ "colorpicker_components" ] = library:create( "Frame" , {
                    Parent = items[ "colorpicker_holder" ];
                    Name = "\0";
                    Position = dim2();
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1,
                });
                
                items[ "saturation_holder" ] = library:create( "Frame" , {
                    Parent = items[ "colorpicker_components" ];
                    Name = "\0";
                    Position = dim_offset(14, 14);
                    Size = dim2(1, -28, 1, -ui.field - (uis.TouchEnabled and 134 or 118));
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 39, 39)
                });
                
                items[ "sat" ] = library:create( "TextButton" , {
                    Parent = items[ "saturation_holder" ];
                    Name = "\0";
                    Size = dim2(1, 0, 1, 0);
                    Text = "";
                    AutoButtonColor = false;
                    BorderColor3 = rgb(0, 0, 0);
                    ZIndex = 2;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "sat" ];
                    CornerRadius = dim(0, ui.radius.field)
                });
                
                library:create( "UIGradient" , {
                    Rotation = 270;
                    Transparency = numseq{numkey(0, 0), numkey(1, 1)};
                    Parent = items[ "sat" ];
                    Color = rgbseq{rgbkey(0, rgb(0, 0, 0)), rgbkey(1, rgb(0, 0, 0))}
                });
                
                items[ "val" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = items[ "saturation_holder" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIGradient" , {
                    Parent = items[ "val" ];
                    Transparency = numseq{numkey(0, 0), numkey(1, 1)}
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "val" ];
                    CornerRadius = dim(0, ui.radius.field)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "saturation_holder" ];
                    CornerRadius = dim(0, ui.radius.field)
                });
                
                items[ "satvalpicker" ] = library:create( "TextButton" , {
                    BorderColor3 = rgb(0, 0, 0);
                    AutoButtonColor = false;
                    Text = "";
                    AnchorPoint = vec2(0.5, 0.5);
                    Parent = items[ "saturation_holder" ];
                    Name = "\0";
                    Position = dim2(0, 0, 4, 0);
                    Size = dim_offset(14, 14);
                    ZIndex = 5;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 0, 0)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "satvalpicker" ];
                    CornerRadius = ui.pill
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(255, 255, 255), Thickness = 2;
                    Parent = items[ "satvalpicker" ];
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                });
                
                items[ "hue_gradient" ] = library:create( "TextButton" , {
                    Parent = items[ "colorpicker_components" ];
                    Name = "\0";
                    Position = dim2(0, 14, 1, -ui.field - (uis.TouchEnabled and 94 or 82));
                    Size = dim2(1, -28, 0, 12);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255);
                    AutoButtonColor = false;
                    Text = "";
                });
                
                library:create( "UIGradient" , {
                    Color = rgbseq{rgbkey(0, rgb(255, 0, 0)), rgbkey(0.17, rgb(255, 255, 0)), rgbkey(0.33, rgb(0, 255, 0)), rgbkey(0.5, rgb(0, 255, 255)), rgbkey(0.67, rgb(0, 0, 255)), rgbkey(0.83, rgb(255, 0, 255)), rgbkey(1, rgb(255, 0, 0))};
                    Parent = items[ "hue_gradient" ]
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "hue_gradient" ];
                    CornerRadius = ui.pill
                });
                
                items[ "hue_picker" ] = library:create( "TextButton" , {
                    BorderColor3 = rgb(0, 0, 0);
                    AutoButtonColor = false;
                    Text = "";
                    AnchorPoint = vec2(0.5, 0.5);
                    Parent = items[ "hue_gradient" ];
                    Name = "\0";
                    Position = dim2(0, 0, 0.5, 0);
                    Size = dim_offset(14, 14);
                    ZIndex = 5;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 0, 0)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "hue_picker" ];
                    CornerRadius = ui.pill
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(255, 255, 255), Thickness = 2;
                    Parent = items[ "hue_picker" ];
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                });
                
                items[ "alpha_gradient" ] = library:create( "TextButton" , {
                    Parent = items[ "colorpicker_components" ];
                    Name = "\0";
                    Position = dim2(0, 14, 1, -ui.field - (uis.TouchEnabled and 54 or 50));
                    Size = dim2(1, -28, 0, 12);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255);
                    AutoButtonColor = false;
                    Text = "";
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "alpha_gradient" ];
                    CornerRadius = ui.pill
                });
                
                items[ "alpha_picker" ] = library:create( "TextButton" , {
                    BorderColor3 = rgb(0, 0, 0);
                    AutoButtonColor = false;
                    Text = "";
                    AnchorPoint = vec2(0.5, 0.5);
                    Parent = items[ "alpha_gradient" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0.5, 0);
                    Size = dim_offset(14, 14);
                    ZIndex = 5;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 0, 0)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "alpha_picker" ];
                    CornerRadius = ui.pill
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(255, 255, 255), Thickness = 2;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    Parent = items[ "alpha_picker" ]
                });
                
                items[ "alpha_indicator" ] = library:create( "ImageLabel" , {
                    ScaleType = Enum.ScaleType.Tile;
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "alpha_gradient" ];
                    Image = "rbxassetid://18274452449";
                    BackgroundTransparency = 1;
                    Name = "\0";
                    Size = dim2(1, 0, 1, 0);
                    TileSize = dim2(0, 6, 0, 6);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(0, 0, 0)
                });
                
                library:create( "UIGradient" , {
                    Transparency = numseq{numkey(0, 0), numkey(1, 1)};
                    Parent = items[ "alpha_indicator" ]
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "alpha_indicator" ];
                    CornerRadius = ui.pill
                });
                
                items[ "input" ] = library:create( "TextBox" , {
                    FontFace = fonts.font;
                    AnchorPoint = vec2(1, 1);
                    Text = "";
                    Parent = items[ "colorpicker_components" ];
                    Name = "\0";
                    TextTruncate = Enum.TextTruncate.AtEnd;
                    BorderSizePixel = 0;
                    PlaceholderColor3 = palette.text;
                    CursorPosition = -1;
                    ClearTextOnFocus = false;
                    TextSize = ui.type.body;
                    TextColor3 = palette.text;
                    Position = dim2(1, -14, 1, -14);
                    Size = dim2(1, -28, 0, ui.field);
                    BackgroundColor3 = palette.raised  -- NEW: --lift
                }); 
                
                liquid.face(items.input, "field", ui.radius.field)
                ui.focus_ring(items.input, items.input)
                
            items.UICorenr = round_panel(items.colorpicker_holder, ui.radius.popover)
            --                  
        end;

        local show = ui.popup(self, cfg, items.colorpicker, items.colorpicker_holder, 248, uis.TouchEnabled and 294 or 262)
        function cfg.set_visible(bool)
            show(not not bool)
            if bool then
                items.colorpicker_fade.BackgroundTransparency = 0.45
                motion(items.colorpicker_fade, {BackgroundTransparency = 1}, 0.15)
            else
                pointer, dragging, sample = nil, nil, nil
            end
        end

        function cfg.set(color, alpha)
            if type(color) == "boolean" then 
                return
            end 

            if type(color) == "table" then
                if color.Color and color.Transparency then
                    alpha = color.Transparency
                    color = color.Color
                end
            end
            
            if type(color) == "string" then
                color = hex(color)
            end

            if color then 
                if type(color) == "table" and not color.ToHSV then
                    if color.h and color.s and color.v then
                        h, s, v = color.h, color.s, color.v
                    elseif color.R and color.G and color.B then
                        color = Color3.new(color.R, color.G, color.B)
                        h, s, v = color:ToHSV()
                    else
                        print_table(color)
                        warn("Invalid color format:", color)
                        return
                    end
                elseif typeof(color) == "Color3" then
                    h, s, v = color:ToHSV()
                else
                    warn("Unexpected color type:", typeof(color), color)
                    return
                end
            end
            
            if alpha then 
                a = alpha
            end
            
            local Color = hsv(h, s, v)

            motion(items.hue_picker, {Position = dim2(h, 0, 0.5, 0)}, 0.05)
            motion(items.alpha_picker, {Position = dim2(1 - a, 0, 0.5, 0)}, 0.05)
            motion(items.satvalpicker, {Position = dim2(s, 0, 1 - v, 0)}, 0.05)
            items.alpha_gradient.BackgroundColor3 = Color
            
            items[ "colorpicker" ].BackgroundColor3 = Color
            items[ "colorpicker_inline" ].BackgroundColor3 = Color
            items[ "saturation_holder" ].BackgroundColor3 = hsv(h, 1, 1)

            items[ "hue_picker" ].BackgroundColor3 = hsv(h, 1, 1)
            items.alpha_picker.BackgroundColor3 = Color
            items[ "satvalpicker" ].BackgroundColor3 = hsv(h, s, v)

            flags[cfg.flag] = {
                Color = Color;
                Transparency = a 
            }
            
            local color = items[ "colorpicker" ].BackgroundColor3
            items[ "input" ].Text = string.format("%s, %s, %s, ", library:round(color.R * 255), library:round(color.G * 255), library:round(color.B * 255))
            items[ "input" ].Text ..= library:round(1 - a, 0.01)
            
            cfg.callback(Color, a)
        end
        
        function cfg.update_color()
            local point = sample or (uis:GetMouseLocation() - gui_service:GetGuiInset())
            local function relative(object)
                local delta, bounds = point - object.AbsolutePosition, object.AbsoluteSize
                return clamp(delta.X / max(1, bounds.X), 0, 1), clamp(delta.Y / max(1, bounds.Y), 0, 1)
            end
            if dragging == items.sat then
                local x, y = relative(dragging)
                s, v = x, 1 - y
            elseif dragging == items.hue_gradient then
                h = relative(dragging)
            elseif dragging == items.alpha_gradient then
                a = 1 - relative(dragging)
            end
            cfg.set()
        end
        items.colorpicker.Activated:Connect(function() cfg.set_visible(not cfg.open) end)
        local function sample_input(input)
            sample = vec2(input.Position.X, input.Position.Y)
            cfg.update_color()
        end
        for _, pair in ipairs({{items.sat, items.satvalpicker}, {items.hue_gradient, items.hue_picker}, {items.alpha_gradient, items.alpha_picker}}) do
            local function begin(input)
                if pointer or not cfg.open then return end
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    pointer, dragging = input, pair[1]
                    sample_input(input)
                end
            end
            pair[1].InputBegan:Connect(begin)
            pair[2].InputBegan:Connect(begin)
            if pair[1] ~= items.sat then
                local hit = library:create("TextButton", {
                    Parent = pair[1], Name = "Adjust", BackgroundTransparency = 1, Text = "",
                    Size = dim2(1, 0, 0, uis.TouchEnabled and 38 or 30), ZIndex = 7,
                    AnchorPoint = vec2(0, 0.5), Position = dim2(0, 0, 0.5, 0),
                })
                hit.InputBegan:Connect(begin)
            end
        end
        library:connection(uis.InputChanged, function(input)
            if pointer and (input == pointer or (input.UserInputType == Enum.UserInputType.MouseMovement
                and pointer.UserInputType == Enum.UserInputType.MouseButton1)) then sample_input(input) end
        end)
        library:connection(uis.InputEnded, function(input)
            if pointer and (pointer == input or (input.UserInputType == Enum.UserInputType.MouseButton1
                and pointer.UserInputType == input.UserInputType)) then
                pointer, dragging, sample = nil, nil, nil
            end
        end)
        items.input.FocusLost:Connect(function()
            local r, g, b, alpha = library:convert(items.input.Text)
            if r and g and b and alpha and min(r, g, b, alpha) >= 0 and max(r, g, b) <= 255 and alpha <= 1 then
                cfg.set(rgb(r, g, b), 1 - alpha)
            else
                local value = items.colorpicker.BackgroundColor3
                items.input.Text = string.format("%d, %d, %d, %s", math.round(value.R * 255), math.round(value.G * 255),
                    math.round(value.B * 255), tostring(library:round(1 - a, 0.01)))
                notifications:create_notification({name = "Invalid color", info = "Enter red, green, blue (0–255) and opacity (0–1)."})
            end
        end)
        
        apply_setting(cfg.set, cfg.color, cfg.alpha)
        config_flags[cfg.flag] = cfg.set

        return setmetatable(cfg, library)
    end

    liquid.date_patterns = {date = "YYYY-MM-DD", time = "HH:MM", datetime = "YYYY-MM-DD HH:MM"}
    function liquid.days(year, month)
        if month == 2 then
            local leap = year % 4 == 0 and (year % 100 ~= 0 or year % 400 == 0)
            return leap and 29 or 28
        end
        return (month == 4 or month == 6 or month == 9 or month == 11) and 30 or 31
    end

    function liquid.parse_date(value, mode)
        local date, time
        if mode == "datetime" then
            date, time = value:match("^(%d%d%d%d%-%d%d%-%d%d)[ T](%d%d:%d%d)$")
        elseif mode == "date" then date = value else time = value end
        local result = {}
        if mode ~= "time" then
            local year, month, day = (date or ""):match("^(%d%d%d%d)%-(%d%d)%-(%d%d)$")
            year, month, day = tonumber(year), tonumber(month), tonumber(day)
            if not year or year < 1 or month < 1 or month > 12 or day < 1 or day > liquid.days(year, month) then return end
            result.year, result.month, result.day = year, month, day
        end
        if mode ~= "date" then
            local hour, minute = (time or ""):match("^(%d%d):(%d%d)$")
            hour, minute = tonumber(hour), tonumber(minute)
            if not hour or hour > 23 or minute > 59 then return end
            result.hour, result.min = hour, minute
        end
        return result
    end

    -- A drum is recycled around the nearest row. Keyboard, wheel and direct
    -- manipulation all land on the same entry without writing during a preview.
    function liquid.reel_column(parent, spec, index, total, changed)
        local col = library:create("TextButton", {
            Parent = parent, Name = spec.key, BackgroundTransparency = 1, AutoButtonColor = false,
            Size = dim2(1 / total, 0, 1, 0), Position = dim2((index - 1) / total, 0, 0, 0),
            Text = "", Selectable = true, ZIndex = 2, ClipsDescendants = true,
        })
        local current = {x = spec.value, v = 0}
        local target, prev, waitTime = spec.value, nil, 0
        local cells = {}
        for i = -4, 4 do
            cells[i] = library:create("TextLabel", {
                Parent = col, Name = "Value", Size = dim2(1, 0, 0, 32), AnchorPoint = vec2(0.5, 0.5),
                BackgroundTransparency = 1, FontFace = fonts.font, TextColor3 = palette.text, Text = "",
            })
        end
        local function bounded(n)
            return spec.cycle and n or clamp(n, spec.low, spec.high)
        end
        local function entry(n)
            return spec.cycle and (n - spec.low) % (spec.high - spec.low + 1) + spec.low or n
        end
        local function draw()
            local center = math.round(current.x)
            for i = -4, 4 do
                local n, cell = center + i, cells[i]
                local angle = math.rad(20) * (n - current.x)
                local y, co = 3.36 * 36 * sin(angle), math.cos(angle)
                local p = 4 / (5 - co)
                cell.Visible = co > 0 and bounded(n) == n and abs(y) < parent.AbsoluteSize.Y / 2 + 12
                if cell.Visible then
                    local num = entry(n)
                    cell.Text = spec.names and spec.names[num] or string.format(spec.key == "year" and "%04d" or "%02d", num)
                    cell.Position = dim2(0.5, 0, 0.5, math.round(y))
                    cell.TextSize = 2 * clamp(math.round(9 * p * co^0.4), 6, 9)
                    cell.TextTransparency = 1 - co^1.5 * (i == 0 and 1 or 0.72)
                    set_ui_property(cell, "TextColor3", i == 0 and accent_color(palette.accent_ink) or palette.muted)
                end
            end
        end
        local function land(n, motion, velocity)
            target = bounded(math.round(n))
            local value = entry(target)
            if motion ~= "intro" and value ~= prev then
                prev = value
                changed(spec.key, value)
            end
            local rate = velocity and velocity / (target - current.x)
            local glide = motion == "intro" or (rate and rate > 1 and rate < 8)
            if motion == "intro" then rate = 6 end
            local wheel = motion == "wheel"
            local omega, zeta = wheel and 52.5 or 17.5, wheel and 1.18 or 1.04
            if motion ~= "intro" then waitTime = 0 end
            current.v = velocity or 0
            liquid.run(col, "turn", function(dt, reduce)
                if waitTime > 0 and not reduce then waitTime -= dt return true end
                local active
                if reduce then
                    current.x = target
                elseif glide and abs(target - current.x) > 0.06 then
                    current.x = target + (current.x - target) * math.exp(-rate * dt)
                    active = true
                else
                    active = liquid.step(current, target, omega, zeta, dt)
                end
                draw()
                return active
            end)
        end
        local function step(delta)
            if not liquid.grabs[col] then land(target + delta, "wheel") end
        end
        col.InputChanged:Connect(function(event)
            if event.UserInputType == Enum.UserInputType.MouseWheel then
                step(-math.sign(event.Position.Z))
            end
        end)
        col.InputBegan:Connect(function(event)
            local start, first = current.x, event.Position.Y
            local last, t, speed, dx = first, os.clock(), 0, 0
            local function move(nextInput)
                local y, now = nextInput.Position.Y, os.clock()
                if last ~= y then
                    speed = clamp((last - y) / (42 * max(now - t, 0.008)), -48, 48)
                    t, last = now, y
                end
                dx = max(dx, abs(first - y))
                local raw = start + (first - y) / 42
                local edge = bounded(raw)
                current.x = edge + (raw - edge) / (2 + abs(raw - edge) / 3)
                draw()
            end
            local grabbed = liquid.capture(col, event, move, function(cancelled, lastInput)
                if not col.Parent then return end
                if cancelled then land(target, "intro") return end
                move(lastInput)
                if dx < 5 then
                    local center = col.AbsolutePosition.Y + col.AbsoluteSize.Y / 2
                    local theta = math.asin(clamp((first - center) / (3.36 * 36), -1, 1))
                    land(start + theta / math.rad(20))
                elseif os.clock() - t < 0.1 and abs(speed) > 0.5 then
                    land(current.x + speed / 3, "fling", speed)
                else
                    land(current.x)
                end
            end)
            if grabbed then
                local tasks = liquid.active[col]
                if tasks then tasks.turn = nil end
            end
        end)
        local key = uis.InputBegan:Connect(function(input)
            if gui_service.SelectedObject ~= col then return end
            local code = input.KeyCode
            if code == Enum.KeyCode.Up or code == Enum.KeyCode.DPadUp then step(-1)
            elseif code == Enum.KeyCode.Down or code == Enum.KeyCode.DPadDown then step(1)
            elseif code == Enum.KeyCode.PageUp then step(-5)
            elseif code == Enum.KeyCode.PageDown then step(5)
            elseif code == Enum.KeyCode.Home then land(spec.low)
            elseif code == Enum.KeyCode.End then land(spec.high) end
        end)
        col.Destroying:Once(function() key:Disconnect() end)
        col:GetPropertyChangedSignal("AbsoluteSize"):Connect(draw)
        if not ui.reduce then
            waitTime = 0.12 + (index - 1) * 0.07
            current.x = bounded(target - 5 - index)
        end
        prev = spec.value
        land(target, "intro")
        draw()
        return function(value, high)
            spec.high = high
            prev = value
            land(value)
        end
    end

    function liquid.date_reel(anchor, mode, title, commit)
        local now = os.date("*t")
        local selected = liquid.parse_date(anchor.Text, mode) or now
        local function accept()
            local date = mode ~= "time" and string.format("%04d-%02d-%02d", selected.year, selected.month, selected.day)
            local time = mode ~= "date" and string.format("%02d:%02d", selected.hour, selected.min)
            commit(mode == "datetime" and date .. " " .. time or date or time)
        end
        local function build(parent)
            local content = library:create("Frame", {Parent = parent, Name = "DateReel", BackgroundTransparency = 1})
            local lens = library:create("Frame", {
                Parent = content, Name = "SelectionLens", AnchorPoint = vec2(0, 0.5), Position = dim2(0, 0, 0.5, 0),
                Size = dim2(1, 0, 0, 36), BorderSizePixel = 0, BackgroundColor3 = palette.selected_tab,
            })
            liquid.face(lens, "lens", ui.pill)
            local columns, day = {}, nil
            local function add(key, low, high, names)
                insert(columns, {key = key, low = low, high = high, cycle = key ~= "year", value = selected[key], names = names})
            end
            if mode ~= "time" then
                add("year", min(now.year - 100, selected.year), max(now.year + 20, selected.year))
                add("month", 1, 12, {"Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"})
                add("day", 1, liquid.days(selected.year, selected.month))
            end
            if mode ~= "date" then
                add("hour", 0, 23)
                add("min", 0, 59)
                local sep = library:create("TextLabel", {
                    Parent = content, Text = ":", TextColor3 = palette.text, FontFace = fonts.font, TextSize = ui.type.heading,
                    Size = dim_offset(8, 24), AnchorPoint = vec2(0.5,0.5), BackgroundTransparency = 1,
                    Position = dim2(1 - 1 / #columns, 0, 0.5, -1), ZIndex = 3,
                })
            end
            local function changed(key, value)
                selected[key] = value
                if day and (key == "year" or key == "month") then
                    local length = liquid.days(selected.year, selected.month)
                    selected.day = min(selected.day, length)
                    day(selected.day, length)
                end
            end
            for i, spec in ipairs(columns) do
                local update = liquid.reel_column(content, spec, i, #columns, changed)
                if spec.key == "day" then day = update end
            end
            return content
        end
        liquid.dialog(anchor, {title = title, width = mode == "datetime" and 426 or 330, height = 196, confirm = "Set"}, accept, build)
    end

    function library:textbox(options) 
        local cfg = {
            name = options.name or "TextBox",
            placeholder = options.placeholder or options.placeholdertext or options.holder or options.holdertext or "type here...",
            default = options.default or "",
            flag = options.flag or library:next_flag(),
            callback = options.callback or function() end,
            visible = options.visible or true,
            items = {};
        }

        flags[cfg.flag] = cfg.default

        local items = cfg.items; do 
            items[ "textbox" ] = library:create( "TextButton" , {
                FontFace = fonts.font;
                TextColor3 = rgb(0, 0, 0);
                BorderColor3 = rgb(0, 0, 0);
                Text = "";
                Parent = self.items[ "elements" ];
                Name = "\0";
                BackgroundTransparency = 1;
                Size = dim2(1, 0, 0, 0);
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.Y;
                TextSize = ui.type.detail;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            items[ "name" ] = library:create( "TextLabel" , {
                FontFace = fonts.font;
                TextColor3 = palette.text;  -- NEW: --text
                BorderColor3 = rgb(0, 0, 0);
                Text = cfg.name;
                Parent = items[ "textbox" ];
                Name = "\0";
                Size = dim2(1, 0, 0, 0);
                BackgroundTransparency = 1;
                TextXAlignment = Enum.TextXAlignment.Left;
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.XY;
                TextSize = 14;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            
            items[ "right_components" ] = library:create( "Frame" , {
                Parent = items[ "textbox" ];
                Name = "\0";
                BackgroundTransparency = 1;
                Position = dim2(0, 4, 0, 19);
                BorderColor3 = rgb(0, 0, 0);
                Size = dim2(1, 0, 0, 12);
                BorderSizePixel = 0;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            items.field = library:create("Frame", {
                Parent = items.right_components, Name = "InputSurface", Size = dim2(1, 0, 1, 0),
                BorderSizePixel = 0, BackgroundColor3 = palette.raised,
            })
            liquid.face(items.field, "field", ui.radius.field)
            items[ "input" ] = library:create( "TextBox" , {
                FontFace = fonts.small;
                TextXAlignment = Enum.TextXAlignment.Left;
                Text = "";
                Parent = items.field;
                Name = "Input";
                TextTruncate = Enum.TextTruncate.AtEnd;
                BorderSizePixel = 0;
                PlaceholderColor3 = palette.muted;  -- NEW: text-dim
                PlaceholderText = cfg.placeholder;
                CursorPosition = -1;
                ClearTextOnFocus = false;
                TextSize = ui.type.body;
                TextColor3 = palette.text;
                BorderColor3 = rgb(0, 0, 0);
                Position = dim_offset(ui.fieldInset, 0);
                Size = dim2(1, -2 * ui.fieldInset, 1, 0);
                BackgroundTransparency = 1;
                BackgroundColor3 = palette.raised  -- NEW: --lift
            }); 

            local reel = options.reel == "date" or options.reel == "time" or options.reel == "datetime"
            local clear = ui.search_field(items.field, items.input, ui.fieldInset, reel and ui.hit or 0)
            clear.Name = "ClearInput"
            if reel then
                local picker = library:create("TextButton", {
                    Parent = items.field, Name = "OpenReel", Text = "", AutoButtonColor = false,
                    Size = dim2(0, ui.hit, 1, 0), Position = dim2(1, -ui.hit, 0, 0),
                    BackgroundTransparency = 1, BackgroundColor3 = palette.selected_tab,
                })
                round_panel(picker, ui.pill)
                ui.hover(picker)
                ui.icon(picker, "Reel", ui.icons.chevron, 18, accent_color(palette.accent_ink))
                picker.Activated:Connect(function()
                    liquid.date_reel(items.input, options.reel, cfg.name, cfg.set)
                end)
            end
            if type(options.validate) == "function" or reel then
                local warning = library:create("TextLabel", {
                    Parent = items.textbox, Name = "InputError", Text = "", Visible = false,
                    TextXAlignment = Enum.TextXAlignment.Left, FontFace = fonts.font,
                    TextColor3 = palette.confirm_text, TextSize = ui.type.detail, BackgroundTransparency = 1,
                    Size = dim2(1, -16, 0, ui.type.detail),
                })
                ui.wrap(warning, ui.type.detail)
                items.warning = warning
                local function validate()
                    local value = items.input.Text
                    local problem
                    if reel and value ~= "" and not liquid.parse_date(value, options.reel) then
                        problem = "Use " .. liquid.date_patterns[options.reel]
                    elseif type(options.validate) == "function" then
                        problem = options.validate(value)
                    end
                    if not warning.Parent or items.input.Text ~= value then return end
                    warning.Text = type(problem) == "string" and problem or ""
                    warning.Visible = warning.Text ~= ""
                    if not warning.Visible or ui.reduce then return end
                    local t = 0
                    local offsets = {0, -2, 2, -2, 2, 0}
                    liquid.run(items.field, "invalid", function(dt, reduce)
                        t += dt * 25
                        local i = floor(t) + 1
                        if i >= #offsets or reduce then items.field.Position = dim2() return false end
                        local x = offsets[i] + (offsets[i + 1] - offsets[i]) * (t % 1)
                        items.field.Position = dim_offset(x, 0)
                        return true
                    end)
                end
                items.input.FocusLost:Connect(validate)
                items.input:GetPropertyChangedSignal("Text"):Connect(function() warning.Visible = false end)
            end
        end

        function cfg.set(text)
            if type(text) == "table" then
                text = ""
            elseif type(text) ~= "string" then
                text = tostring(text or "")
            end
            
            flags[cfg.flag] = text
            items[ "input" ].Text = text
            cfg.callback(text)
        end
        
        items[ "input" ]:GetPropertyChangedSignal("Text"):Connect(function()
            -- cfg.set records the text before writing it back to the TextBox.
            local text = items.input.Text
            if flags[cfg.flag] ~= text then cfg.set(text) end
        end)

        if cfg.default then 
            apply_setting(cfg.set, cfg.default)
        end

        config_flags[cfg.flag] = cfg.set

        return setmetatable(cfg, library)
    end

    function library:keybind(options) 
        local cfg = {
            flag = options.flag or library:next_flag(),
            callback = options.callback or function() end,
            name = options.name or nil, 
            ignore_key = options.ignore or false, 

            key = options.key or nil, 
            mode = options.mode or "Toggle",
            active = options.default or false, 

            open = false,
            binding = nil, 

            hold_instances = {},
            items = {};
        }

        flags[cfg.flag] = {
            mode = cfg.mode,
            key = cfg.key, 
            active = cfg.active
        }

        local items = cfg.items; do 
            -- Component
                items[ "keybind_element" ] = library:create( "TextButton" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = ui.type.detail;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = palette.text;  -- NEW: --text
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "keybind_element" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                
                items[ "right_components" ] = library:create( "Frame" , {
                    Parent = items[ "keybind_element" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UIListLayout" , {
                    FillDirection = Enum.FillDirection.Horizontal;
                    HorizontalAlignment = Enum.HorizontalAlignment.Right;
                    Parent = items[ "right_components" ];
                    Padding = dim(0, 7);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                items[ "keybind_holder" ] = library:create( "TextButton" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = items[ "right_components" ];
                    AutoButtonColor = false;
                    AnchorPoint = vec2(1, 0);
                    Size = dim_offset(44, uis.TouchEnabled and 44 or 30);
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.X;
                    TextSize = ui.type.detail;
                    BackgroundColor3 = palette.raised  -- NEW: --lift
                });

                liquid.face(items.keybind_holder, "field", ui.radius.key)
                
                items[ "key" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = palette.muted;  -- NEW: text-dim
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "LSHIFT";
                    Parent = items[ "keybind_holder" ];
                    Name = "\0";
                    Size = dim2(0, 44, 1, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Center;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.X;
                    TextSize = ui.type.detail;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "key" ];
                    PaddingRight = dim(0, 10);
                    PaddingLeft = dim(0, 10)
                });                                  
            -- 
            
            items.dropdown = library:create("CanvasGroup", {
                Name = "KeyModeMenu", BorderSizePixel = 0, BackgroundColor3 = palette.surface,
            })
            round_panel(items.dropdown, ui.radius.popover, palette.border, 0.2)
            items.inline = library:create("Frame", {
                Parent = items.dropdown, Name = "Modes", BackgroundTransparency = 1,
                Position = dim_offset(ui.menu.edge, ui.menu.edge), Size = dim2(1, -2 * ui.menu.edge, 1, -2 * ui.menu.edge),
            })
            library:create("UIListLayout", {Parent = items.inline, SortOrder = Enum.SortOrder.LayoutOrder})
            local modes = {"Hold", "Toggle", "Always"}
            cfg.y_size = 2 * ui.menu.edge + ui.row * #modes
            for i, option in ipairs(modes) do
                local name = library:create("TextButton", {
                    Parent = items.inline, Text = option, Name = option, LayoutOrder = i,
                    AutoButtonColor = false, BackgroundTransparency = 1, BackgroundColor3 = palette.selected_tab,
                    Size = dim2(1, 0, 0, ui.row), TextColor3 = palette.text, TextSize = ui.type.body,
                    TextXAlignment = Enum.TextXAlignment.Left, BorderSizePixel = 0,
                })
                library:create("UIPadding", {Parent = name, PaddingLeft = dim(0, 12)})
                round_panel(name, ui.radius.selection)
                ui.hover(name, function() return cfg.mode == option end)
                cfg.hold_instances[option] = name
                name.Activated:Connect(function()
                    cfg.set(option)
                    cfg.set_visible(false)
                end)
            end
        end
        
        function cfg.modify_mode_color(path)
            for mode, button in pairs(cfg.hold_instances) do
                local selected = mode == path
                set_ui_property(button, "TextColor3", selected and palette.selected_nav_text or palette.text)
                button.FontFace = selected and fonts.font or fonts.small
                motion(button, {BackgroundTransparency = selected and 0 or 1}, 0.12)
            end
        end

        function cfg.set_mode(mode) 
            cfg.mode = mode 

            if mode == "Always" then
                cfg.set(true)
            elseif mode == "Hold" then
                cfg.set(false)
            end

            flags[cfg.flag]["mode"] = mode
            cfg.modify_mode_color(mode)
        end 

        function cfg.set(input)
            if type(input) == "boolean" then 
                cfg.active = input

                if cfg.mode == "Always" then 
                    cfg.active = true
                end
            elseif tostring(input):find("Enum") then 
                input = input.Name == "Escape" and "NONE" or input
                
                cfg.key = input or "NONE"	
            elseif find({"Toggle", "Hold", "Always"}, input) then 
                if input == "Always" then 
                    cfg.active = true 
                end 

                cfg.mode = input
                cfg.set_mode(cfg.mode) 
            elseif type(input) == "table" then 
                input.key = type(input.key) == "string" and input.key ~= "NONE" and library:convert_enum(input.key) or input.key
                input.key = input.key == Enum.KeyCode.Escape and "NONE" or input.key

                cfg.key = input.key or "NONE"
                cfg.mode = input.mode or "Toggle"

                if input.active then
                    cfg.active = input.active
                end

                cfg.set_mode(cfg.mode) 
            end 

            cfg.callback(cfg.active)

            local text = tostring(cfg.key) ~= "Enums" and (keys[cfg.key] or tostring(cfg.key):gsub("Enum.", "")) or nil
            local __text = text and (tostring(text):gsub("KeyCode.", ""):gsub("UserInputType.", ""))
            
            items.key.Text = __text == "NONE" and "None" or __text

            flags[cfg.flag] = {
                mode = cfg.mode,
                key = cfg.key, 
                active = cfg.active
            }
        end

        local show = ui.popup(self, cfg, items.keybind_holder, items.dropdown, 148, cfg.y_size)
        function cfg.set_visible(bool)
            show(not not bool)
        end
    
        items.keybind_holder.Activated:Connect(function()
            if cfg.binding then return end
            items.key.Text = "Press key"
            cfg.binding = uis.InputBegan:Connect(function(input)
                cfg.binding:Disconnect()
                cfg.binding = nil
                cfg.set(input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode or input.UserInputType)
            end)
        end)
        items.keybind_holder.Destroying:Once(function()
            if cfg.binding then cfg.binding:Disconnect() end
        end)

        items.keybind_holder.MouseButton2Down:Connect(function()
            cfg.set_visible(not cfg.open)
        end)

        library:connection(uis.InputBegan, function(input, game_event) 
            if not game_event then
                local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType

                if selected_key == cfg.key then 
                    if cfg.mode == "Toggle" then 
                        cfg.active = not cfg.active
                        cfg.set(cfg.active)
                    elseif cfg.mode == "Hold" then 
                        cfg.set(true)
                    end
                end
            end
        end)    

        library:connection(uis.InputEnded, function(input, game_event) 
            if game_event then 
                return 
            end 

            local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType

            if selected_key == cfg.key then
                if cfg.mode == "Hold" then 
                    cfg.set(false)
                end
            end
        end)
        
        apply_setting(cfg.set, {mode = cfg.mode, active = cfg.active, key = cfg.key})
        config_flags[cfg.flag] = cfg.set

        return setmetatable(cfg, library)
    end

    -- Confirmation is committed on release, never by the return spring.
    function liquid.confirm_track(parent, text, danger, submit)
        local rail = library:create("TextButton", {
            Name = "SlideToConfirm", Parent = parent, AutoButtonColor = false, Text = "",
            BackgroundColor3 = palette.raised, BorderSizePixel = 0, Size = dim2(1, 0, 0, 50),
        })
        liquid.face(rail, "track", ui.pill)
        local fill = library:create("Frame", {
            Parent = rail, Name = "Tail", BackgroundColor3 = danger and palette.confirm_text or accent_color(),
            BackgroundTransparency = 0.78, BorderSizePixel = 0, Position = dim_offset(4, 4),
        })
        round_panel(fill, ui.pill)
        local caption = library:create("TextLabel", {
            Parent = rail, Name = "Hint", BackgroundTransparency = 1, Position = dim_offset(48, 0),
            Size = dim2(1, -70, 1, 0), Text = text, TextSize = ui.type.detail, FontFace = fonts.font,
            TextColor3 = danger and palette.confirm_text or palette.text, TextTruncate = Enum.TextTruncate.AtEnd,
        })
        local knob = library:create("Frame", {
            Parent = rail, Name = "Thumb", AnchorPoint = vec2(0.5, 0.5), BackgroundColor3 = palette.surface,
            BorderSizePixel = 0, ZIndex = 3,
        })
        liquid.face(knob, "knob", ui.pill)
        local mark = ui.icon(knob, "Arrow", ui.icons.chevronRight, 22, danger and palette.confirm_text or accent_color(palette.accent_ink))
        local target, held, holding, done, progress = 0, false, nil, false, 0
        local function distance() return max(1, rail.AbsoluteSize.X - 50) end
        local function paint(p, speed)
            progress = clamp(p, 0, 1)
            local stretch = ui.reduce and 0 or clamp(abs(speed) / 9, 0, 1)
            local scale = held and not ui.reduce and 1.12 or 1
            local travel = progress * distance()
            local side = 42 * scale
            knob.Position = dim2(0, 25 + travel, 0.5, 0)
            knob.Size = dim_offset(math.round(side * (1 + stretch * 0.2)), math.round(side * (1 - stretch * 0.12)))
            fill.Size = dim_offset(42 + travel, 42)
            caption.TextTransparency = clamp(progress * 2.2, 0, 1)
            mark.Rotation = ui.reduce and 0 or 90 * clamp((progress - 0.6) / 0.4, 0, 1)
        end
        local follow = liquid.spring(rail, "slide", 0, paint)
        local function release(confirm)
            if done then return end
            held, holding = false, nil
            if not confirm or not library or not rail:IsDescendantOf(library.items) or not parent.Interactable then
                target = 0
                follow(0, 22, 0.75)
                return
            end
            done, target = true, 1
            rail.Interactable = false
            mark.Image = ui.icons.check
            follow(1, 36, 1)
            task.delay(ui.reduce and 0 or 0.15, function()
                if rail.Parent and parent.Interactable then submit() end
            end)
        end
        paint(0, 0)
        rail:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() paint(progress, 0) end)
        rail.InputBegan:Connect(function(input)
            if done or held or not parent.Interactable then return end
            local origin = input.Position.X
            if origin - rail.AbsolutePosition.X > 56 then return end
            local x, t, speed, last = origin, os.clock(), 0, 0
            local start = progress
            local function move(event)
                local next_x, now = event.Position.X, os.clock()
                if next_x ~= x then
                    speed = (next_x - x) / max(1, (now - t) * 1000)
                    x, t, last = next_x, now, now
                end
                target = clamp(start + (x - origin) / distance(), 0, 1)
                follow(target, 40, 1)
            end
            held = liquid.capture(rail, input, move, function(cancelled, event)
                if not cancelled then move(event) end
                local flick = target >= 0.5 and os.clock() - last <= 0.08 and speed >= 0.6
                release(not cancelled and (target >= 0.90 or flick))
            end)
            if held then follow(start, 24, 0.8) end
        end)
        local keys = uis.InputBegan:Connect(function(input)
            if done or held or gui_service.SelectedObject ~= rail or not parent.Interactable then return end
            local key = input.KeyCode
            if key ~= Enum.KeyCode.ButtonA and key ~= Enum.KeyCode.Return and key ~= Enum.KeyCode.Space then return end
            holding, held = input, true
            local start = os.clock()
            liquid.run(rail, "hold", function()
                if holding ~= input or done then return false end
                if input.UserInputState ~= Enum.UserInputState.Begin or gui_service.SelectedObject ~= rail then
                    release(false)
                    return false
                end
                target = min(1, (os.clock() - start) / 0.9)
                follow(target, 40, 1, true)
                if target >= 1 then release(true) return false end
                return true
            end)
        end)
        rail.Destroying:Once(function() keys:Disconnect() end)
        return rail
    end

    -- A nested dialog owns its backdrop. Escape or cancel restores the previous
    -- picker and never commits a draft value.
    function liquid.dialog(anchor, settings, submit, populate)
        local screen = library.items
        if active_dropdown then active_dropdown.set_visible(false) end
        local parent = library.current_open
        local owner = parent and parent.items and parent.items.outline
        if not owner or not anchor:IsDescendantOf(owner) then library:close_element() end
        local previous = gui_service.SelectedObject
        local layer = library:create("Frame", {
            Parent = screen, Name = "GlassDialog", Size = dim2(1,0,1,0), BackgroundTransparency = 1,
            ZIndex = 56, SelectionGroup = true, Visible = false,
        })
        for _, direction in ipairs({"Up", "Down", "Left", "Right"}) do
            layer["SelectionBehavior" .. direction] = Enum.SelectionBehavior.Stop
        end
        local shade = library:create("TextButton", {
            Parent = layer, Name = "Dismiss", AutoButtonColor = false, Modal = true, Selectable = false,
            Text = "", BackgroundColor3 = color(0,0,0), BackgroundTransparency = 1,
            Size = dim2(1, 0, 1, 0), BorderSizePixel = 0,
        })
        local pane = library:create("CanvasGroup", {
            Parent = layer, Name = "Dialog", GroupTransparency = 1, ZIndex = 2, Active = true,
            BackgroundColor3 = palette.surface, AnchorPoint = vec2(0.5, 0.5), BorderSizePixel = 0,
        })
        round_panel(pane, ui.radius.popover)
        liquid.menu_surface(layer, pane)
        local function label(name, value, size, font, tint)
            local o = library:create("TextLabel", {
                Parent = pane, Name = name, Text = value, FontFace = font, TextSize = size,
                BackgroundTransparency = 1, TextColor3 = tint, TextWrapped = true,
                Size = dim2(1, -40, 0, size), TextTruncate = Enum.TextTruncate.AtEnd,
            })
            return o
        end
        local title = label("Title", settings.title, ui.type.heading, fonts.font, palette.text)
        local desc = label("Description", settings.description or "", ui.type.detail, fonts.regular, palette.muted)
        local modal = {open = true, items = {outline = pane}}
        insert(library.open_popups, modal)
        local scale = library:create("UIScale", {Parent = pane, Scale = ui.reduce and 1 or 0.94})
        local animate = liquid.spring(pane, "dialog", 0, function(value)
            local p = clamp(value, 0, 1)
            pane.Position = dim2(0.5, 0, 0.5, (1 - value) * 18)
            scale.Scale = 0.94 + value * 0.06
            shade.BackgroundTransparency = 1 - p * 0.3
            liquid.fade_panel(pane, 1 - p)
        end)
        local destroy_anchor, resize
        local finished = false
        function modal.set_visible(show)
            if show or finished then return end
            finished, modal.open = true, false
            local index = find(library.open_popups, modal)
            if index then remove(library.open_popups, index) end
            if destroy_anchor then destroy_anchor:Disconnect() end
            if resize then resize:Disconnect() end
            pane.Interactable, layer.Interactable = false, false
            if previous and previous.Parent then gui_service.SelectedObject = previous end
            animate(0, 25, 1, false, function() layer:Destroy() end)
        end
        local function cancel() modal.set_visible(false) end
        local function confirm()
            if finished or not anchor.Parent or not screen.Enabled then return end
            cancel()
            submit()
        end
        local function action(name, text, primary, callback)
            local button = library:create("TextButton", {
                Name = name, Parent = pane, AutoButtonColor = false, Text = text,
                FontFace = fonts.font, TextSize = ui.type.detail, TextTruncate = Enum.TextTruncate.AtEnd,
                TextColor3 = primary and palette.on_accent or palette.text, BorderSizePixel = 0,
                BackgroundColor3 = primary and (settings.danger and palette.confirm_text or accent_color()) or palette.raised,
                AnchorPoint = vec2(0.5, 0.5),
            })
            liquid.face(button, primary and "tint" or "field", ui.radius.field)
            liquid.press(button)
            button.Activated:Connect(callback)
            return button
        end
        local back = action("Cancel", settings.cancel or "Cancel", false, cancel)
        local accept = settings.slide and liquid.confirm_track(pane, settings.confirm or "Slide to confirm", settings.danger, confirm)
            or action("Commit", settings.confirm or "Confirm", true, confirm)
        local content = populate and populate(pane)
        local function fit()
            local bounds = screen.AbsoluteSize
            local top, bottom = gui_service:GetGuiInset()
            shade.Position = dim_offset(-top.X, -top.Y)
            shade.Size = dim2(1, top.X + bottom.X, 1, top.Y + bottom.Y)
            local w = max(1, min(settings.width or 340, bounds.X - 24))
            local h = max(1, bounds.Y - 16)
            local compact = h < 330
            local head = compact and 10 or 20
            local line = min(48, max(24, title.TextBounds.Y))
            title.Position, title.Size = dim_offset(20, head), dim2(1, -40, 0, line)
            local y = head + line + 6
            local details = desc.Text == "" and 0 or min(58, max(20, desc.TextBounds.Y))
            desc.Position, desc.Size = dim_offset(20, y), dim2(1, -40, 0, details)
            y += details + (compact and 6 or 12)
            local button_height = compact and 36 or max(40, ui.field)
            local space = button_height + (settings.slide and 58 or 0) + 14
            if content then
                local height = max(1, min(settings.height or 180, h - y - space - 8))
                content.Position, content.Size = dim_offset(14, y), dim2(1, -28, 0, height)
                y += height + 8
            end
            if settings.slide then
                accept.Position, accept.Size = dim_offset(14, y), dim2(1, -28, 0, 50)
                y += 58
                back.Size, back.Position = dim2(1, -28, 0, button_height), dim2(0.5,0,0,y + button_height / 2)
            else
                back.Size, accept.Size = dim2(0.5, -18, 0, button_height), dim2(0.5, -18, 0, button_height)
                back.Position = dim2(0.25, 5, 0, y + button_height / 2)
                accept.Position = dim2(0.75, -5, 0, y + button_height / 2)
            end
            pane.Size = dim_offset(w, y + button_height + 14)
        end
        destroy_anchor = anchor.Destroying:Once(cancel)
        resize = screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
        title:GetPropertyChangedSignal("TextBounds"):Connect(fit)
        desc:GetPropertyChangedSignal("TextBounds"):Connect(fit)
        shade.Activated:Connect(cancel)
        layer.Destroying:Once(function()
            destroy_anchor:Disconnect()
            resize:Disconnect()
        end)
        fit()
        layer.Visible = true
        animate(1, 23, 0.82)
        if previous then gui_service.SelectedObject = back end
        return modal
    end

    -- Split action: the arrow is a second lens at rest. Both parts are one
    -- activation target, including during the async/pending transition.
    function liquid.action(items, primary, options, run_action)
        local button, label = items.button, items.name
        local tint = primary and accent_color() or palette.raised
        local fg = primary and palette.on_accent or palette.text
        local body = library:create("Frame", {
            Parent = button, Name = "ActionSurface", BackgroundColor3 = tint, BorderSizePixel = 0,
            Size = dim2(1, 0, 1, 0),
        })
        local drop = library:create("Frame", {
            Parent = button, Name = "ActionDroplet", AnchorPoint = vec2(1, 0.5),
            Position = dim2(1, 0, 0.5, 0), BackgroundColor3 = tint, BorderSizePixel = 0,
        })
        local radius = ui.radius.field
        liquid.face(body, primary and "tint" or "field", radius, {dynamic = true})
        local _, shadow = liquid.face(drop, primary and "tint" or "field", ui.pill, {dynamic = true})
        local rim = drop:FindFirstChildOfClass("UIStroke")
        local inset = drop:FindFirstChild("InnerReflection")
        local arrow = ui.icon(drop, "ActionMark", ui.icons.chevronRight, 20, fg)
        local current, busy, version = 0, false, 0
        local function draw(p)
            current = clamp(p, 0, 1)
            local d = max(ui.field, button.Size.Y.Offset)
            local gap = math.round((d + 6) * (1 - current))
            body.Size, drop.Size = dim2(1, -gap, 1, 0), dim_offset(d, d)
            label.Size = dim2(1, -24 - gap - math.round(current * (2 * d - 16)), 0, 0)
            label.Position = dim2(0, 12 + math.round(current * (d - 11)), 0.5, 0)
            drop.BackgroundTransparency = current
            rim.Enabled = current < 0.8
            if inset then inset.Enabled = current < 0.8 end
            if shadow then shadow.Enabled = current < 0.8 end
            local hot = button.GuiState == Enum.GuiState.Hover
            local down = button.GuiState == Enum.GuiState.Press
            body.BackgroundTransparency = (primary and 0 or 0.24) + (down and 0.16 or hot and 0.06 or 0)
            arrow.Position = dim2(0.5, (hot and not busy and not ui.reduce) and 2 or 0, 0.5, 0)
        end
        label.ZIndex = 2
        button.BackgroundTransparency = 1
        local join = liquid.spring(button, "merge", 0, draw)
        button:GetPropertyChangedSignal("GuiState"):Connect(function() draw(current) end)
        button:GetPropertyChangedSignal("Size"):Connect(function() draw(current) end)
        draw(0)
        return function()
            if busy then return end
            busy, version = true, version + 1
            local turn = version
            button.Interactable = false
            local rest = options.name or label.Text
            label.Text = options.pending or rest
            arrow.Image = ui.icons.refresh
            join(1, 22, 0.78)
            local start = os.clock()
            liquid.run(arrow, "spin", function(dt, reduce)
                if not busy or version ~= turn then return false end
                if not reduce then arrow.Rotation = (arrow.Rotation + dt * 360) % 360 end
                return not reduce
            end)
            local ok, result = pcall(run_action)
            if not ui.reduce and os.clock() - start < 0.22 then task.wait(0.22 - (os.clock() - start)) end
            if not button.Parent then return end
            busy, version = false, version + 1
            local success = ok and result ~= false
            arrow.Image, arrow.Rotation = success and ui.icons.check or ui.icons.close, 0
            label.Text = success and (options.success or rest) or (options.failure or rest)
            button.Interactable = true
            if not ok then warn("Millenium action", result) end
            if success and options.sweep and liquid.sweep then liquid.sweep(button) end
            task.delay(0.85, function()
                if not button.Parent or version ~= turn + 1 then return end
                arrow.Image = ui.icons.chevronRight
                if label.Text == options.success or label.Text == options.failure then label.Text = rest end
                join(0, 22, 0.74)
            end)
        end
    end

    function library:button(options) 
        local cfg = {
            name = options.name or "TextBox",
            callback = options.callback or function() end,
            items = {};
        }
        
        local items = cfg.items; do 
            items[ "button_element" ] = library:create( "Frame" , {
                Parent = self.items[ "elements" ];
                Name = "\0";
                BackgroundTransparency = 1;
                Size = dim2(1, 0, 0, 0);
                BorderColor3 = rgb(0, 0, 0);
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.Y;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            items[ "button" ] = library:create( "TextButton" , {
                FontFace = fonts.font;
                TextColor3 = rgb(0, 0, 0);
                BorderColor3 = rgb(0, 0, 0);
                Text = "";
                AutoButtonColor = false;
                AnchorPoint = vec2(1, 0);
                Parent = items[ "button_element" ];
                Name = "\0";
                Position = dim2(1, -4, 0, 0);
                Size = dim2(1, -8, 0, 30);
                BorderSizePixel = 0;
                TextSize = ui.type.detail;
                BackgroundTransparency = 0;
                BackgroundColor3 = palette.raised  -- NEW: --lift
            });

            round_panel(items.button, ui.radius.field)
            
            items[ "name" ] = library:create( "TextLabel" , {
                FontFace = fonts.font;
                TextColor3 = palette.text;  -- NEW: --text
                BorderColor3 = rgb(0, 0, 0);
                Text = cfg.name;
                Parent = items[ "button" ];
                Name = "\0";
                BackgroundTransparency = 1;
                Size = dim2(1, 0, 1, 0);
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.XY;
                TextSize = ui.type.detail;
                BackgroundColor3 = rgb(207, 210, 220)
            }); library:apply_theme(items[ "name" ], "accent", "BackgroundColor3");                            
        end 

        local button, label = items.button, items.name
        local primary = options.tone == "primary"
        local danger = options.tone == "danger"
        local quiet = danger or options.tone == "quiet"
        local text_color = primary and palette.on_accent or (danger and palette.confirm_text or palette.text)
        local confirming, reset, target
        local source = options.confirm_input
        local function run_callback()
            return cfg.callback()
        end
        local invoke = run_callback
        liquid.press(button, button, 0.018)
        if options.pull ~= false and not options.slide then liquid.pull(button) end
        local function paint()
            local state = button.GuiState
            local hot = state == Enum.GuiState.Hover
            local pressed = state == Enum.GuiState.Press
            local fill = pressed and palette.border or (hot and palette.selected_tab or palette.raised)
            if primary then fill = accent_color() end
            local alpha = quiet and not hot and not pressed and 1 or 0
            if primary then alpha = pressed and 0.18 or (hot and 0.09 or 0) end
            motion(button, {BackgroundColor3 = fill, BackgroundTransparency = alpha}, 0.12)
        end
        local function cancel()
            if reset then task.cancel(reset) reset = nil end
            if ui.cancel_config_action == cancel then ui.cancel_config_action = nil end
            confirming, target = false, nil
            label.Text = cfg.name
            set_ui_property(label, "TextColor3", text_color)
        end
        set_ui_property(label, "TextColor3", text_color)
        if options.action then
            invoke = liquid.action(items, primary, options, run_callback)
        else
            set_ui_property(button, "BackgroundColor3", primary and accent_color() or palette.raised)
            button.BackgroundTransparency = quiet and 1 or 0
            if not quiet then liquid.face(button, primary and "tint" or "field", ui.radius.field, {dynamic = true}) end
            button:GetPropertyChangedSignal("GuiState"):Connect(paint)
        end
        if source then
            source:GetPropertyChangedSignal("Text"):Connect(function()
                if confirming and target ~= source.Text then cancel() end
            end)
        end
        button.Activated:Connect(function()
            if confirming and source and target ~= source.Text then cancel() end
            if options.dialog or options.slide then
                if options.beforeConfirm and not options.beforeConfirm() then return end
                local detail = type(options.dialog) == "table" and options.dialog or {}
                local pinned = source and source.Text
                liquid.dialog(button, {
                    title = detail.title or cfg.name, danger = danger, slide = options.slide,
                    description = detail.description or (pinned and ("“" .. pinned .. "”") or ""),
                    confirm = detail.confirm or options.confirm_text, cancel = detail.cancel,
                }, function()
                    if not source or source.Text == pinned then invoke() end
                end)
                return
            end
            if options.confirm and not confirming then
                if source then
                    if ui.cancel_config_action then ui.cancel_config_action() end
                    target = source.Text
                    ui.cancel_config_action = cancel
                end
                confirming = true
                label.Text = options.confirm_text or "Are you sure?"
                if not primary then set_ui_property(label, "TextColor3", palette.confirm_text) end
                reset = task.delay(options.confirm_time or 1, function()
                    reset = nil
                    if button.Parent then cancel() end
                end)
                return
            end
            if confirming then cancel() end
            invoke()
        end)
        
        return setmetatable(cfg, library)
    end 

    function library:settings(options)
        local cfg = {open = false, items = {}, sanity = true}
        local owner = self.items
        local right = owner.right_components
        local root = owner.toggle or owner.slider_object or owner.textbox or owner.keybind_element
            or owner.label or owner.dropdown_object or owner.button or owner.list or owner.colorpicker
            or owner.outline or owner.elements
        local scope = find_section(right or owner.elements or root)

        if not right then
            right = library:create("Frame", {
                Parent = root, BackgroundTransparency = 1,
                AnchorPoint = vec2(1, 0), Position = dim2(1, -6, 0, 0),
                Size = dim2(0, 50, 1, 0), BorderSizePixel = 0,
            })
            owner.right_components = right
            library:create("UIListLayout", {
                Parent = right, FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right, VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = dim(0, 7), SortOrder = Enum.SortOrder.LayoutOrder,
            })
        end

        local items = cfg.items
        local screen = library.items
        local layer = library:create("Frame", {
            Parent = screen, Name = "SettingsModal", Visible = false,
            BackgroundTransparency = 1, Size = dim2(1, 0, 1, 0), ZIndex = 20,
        })
        local outside = library:create("TextButton", {
            Parent = layer, Name = "Dismiss", Text = "", AutoButtonColor = false,
            BackgroundTransparency = 1, Size = dim2(1, 0, 1, 0), Modal = true, Visible = false,
        })
        local viewport = library:create("Frame", {
            Parent = layer, Name = "SettingsViewport", BackgroundTransparency = 1, ZIndex = 2, Visible = false,
        })
        -- Clip the reveal, not the layout: the controls stay at their final width and height.
        local surface = library:create("Frame", {
            Parent = viewport, Name = "SettingsSurface", BackgroundTransparency = 1,
            Size = dim_offset(ui.settings.minWidth, 0),
        })
        items.outline = library:create("CanvasGroup", {
            Parent = surface, Name = "SettingsPanel", BackgroundColor3 = palette.settings_surface, ZIndex = 2,
            Size = dim2(1, 0, 1, 0), GroupTransparency = 1, BorderSizePixel = 0, Active = true,
        })
        modal_shadow(items.outline)
        round_panel(items.outline, ui.radius.popover, palette.border, 0.2)
        ipad.surface(items.outline, {blur = "Heavy", shared = true, alpha = 0.17, frost = true, modal = layer})
        liquid.face(items.outline, "panel", ui.radius.popover, {noShadow = true})

        -- Keep the originating control's title in view when the popover covers its row.
        local inset = ui.settings.edge
        local header = ui.row + ui.space.md
        local source = owner.name or owner.section_title
        local title = library:create("TextLabel", {
            Parent = items.outline, Name = "SettingsTitle", BackgroundTransparency = 1,
            Position = dim_offset(inset, 6), Size = dim2(1, -2 * inset - ui.hit, 0, header - 12),
            Text = "Settings", TextWrapped = true, TextSize = ui.type.body, FontFace = fonts.font,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            TextColor3 = palette.heading_text,
        })
        if typeof(source) == "Instance" and (source:IsA("TextLabel") or source:IsA("TextButton")) then
            local function update_title()
                title.Text = source.Text ~= "" and source.Text or "Settings"
            end
            update_title()
            source:GetPropertyChangedSignal("Text"):Connect(update_title)
        end
        local close = library:create("TextButton", {
            Parent = items.outline, Name = "CloseSettings", Text = "", BackgroundTransparency = 1,
            AutoButtonColor = false, AnchorPoint = vec2(1, 0.5), Size = dim_offset(ui.hit, ui.hit),
            Position = dim2(1, ui.hit / 2 - inset - 12, 0, header / 2),
        })
        local bead = library:create("Frame", {
            Parent = close, Name = "Cap", BackgroundColor3 = palette.muted, BackgroundTransparency = 0.89,
            AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0),
            Size = dim_offset(24, 24), BorderSizePixel = 0,
        })
        round_panel(bead, ui.pill)
        ui.icon(bead, "Close", ui.icons.close, 16, palette.muted)
        close:GetPropertyChangedSignal("GuiState"):Connect(function()
            local state = close.GuiState
            motion(bead, {BackgroundTransparency = state == Enum.GuiState.Press and 0.68
                or state == Enum.GuiState.Hover and 0.78 or 0.89}, 0.12)
        end)
        close.Activated:Connect(function() cfg.set_visible(false) end)
        library:create("Frame", {
            Parent = items.outline, Name = "Divider", BackgroundColor3 = palette.muted,
            Position = dim_offset(inset, header - 1), Size = dim2(1, -2 * inset, 0, 1),
            BackgroundTransparency = 0.84, BorderSizePixel = 0,
        })
        items.inline = library:create("ScrollingFrame", {
            Parent = items.outline, Name = "SettingsContent", BorderSizePixel = 0, BackgroundTransparency = 1,
            Position = dim_offset(2, header), Size = dim2(1, -4, 1, -header - 2), CanvasSize = dim2(),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            ScrollBarImageColor3 = palette.muted, ScrollBarThickness = 3,
            VerticalScrollBarInset = Enum.ScrollBarInset.None,
        })
        items.elements = library:create("Frame", {
            Parent = items.inline, Name = "Controls", BackgroundTransparency = 1,
            Position = dim_offset(inset - 2, ui.space.sm),
            Size = dim2(1, 4 - 2 * inset, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        })
        control_order[items.elements] = 0
        section_scopes[items.elements] = scope
        liquid.gears[items.elements] = cfg
        if scope then
            insert(scope.settings, items.elements)
            if scope.refresh_if_searching then
                library:connection(items.elements.DescendantAdded, scope.refresh_if_searching)
                library:connection(items.elements.DescendantRemoving, scope.refresh_if_searching)
            end
        end
        library:create("UIListLayout", {
            Parent = items.elements, Padding = dim(0, ui.space.xs), SortOrder = Enum.SortOrder.LayoutOrder,
        })

        local size = uis.TouchEnabled and 18 or 16
        local target = library:create("TextButton", {
            Parent = right, Name = "EditOptions", Text = "", AutoButtonColor = false, Selectable = true,
            BackgroundColor3 = palette.raised, BackgroundTransparency = 1, Size = dim_offset(ui.hit, ui.hit),
        })
        round_panel(target, ui.radius.selection)
        ui.hover(target)
        items.tick = library:create("ImageButton", {
            Parent = target, Name = "Settings", Image = ui.icons.settings,
            AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0),
            AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = dim_offset(size, size), ImageColor3 = palette.muted, Selectable = false,
        })
        target.Activated:Connect(function() cfg.set_visible(not cfg.open) end)

        local show = liquid.popup(layer, target, items.outline, "morph")
        surface.Position = dim_offset(8, 8)
        viewport.Visible = true

        local host = screen:FindFirstChild("Millenium")
        local row = root or right.Parent
        local section = row:FindFirstAncestor("Section")
        local function fit_modal()
            if not cfg.open then return end
            local bounds = screen.AbsoluteSize
            local gear = items.tick.AbsolutePosition - screen.AbsolutePosition
            local size = items.tick.AbsoluteSize
            local center = gear.X + size.X / 2
            -- Align the popover's controls with their source column, even after resizing.
            local left = row.AbsolutePosition.X - screen.AbsolutePosition.X
            local edge = floor(left + row.AbsoluteSize.X + 0.5)
            local column = edge - floor(left + 0.5)
            local low, high = 8, bounds.X - 8
            if host then
                local origin = host.AbsolutePosition.X - screen.AbsolutePosition.X
                low = max(low, origin + 8)
                high = min(high, origin + host.AbsoluteSize.X - 8)
            end
            local width = clamp(column + inset * 2, ui.settings.minWidth, ui.settings.maxWidth)
            width = max(1, min(width, high - low))
            local body = max(ui.hit, items.elements.AbsoluteSize.Y) + ui.space.sm + ui.settings.inset
            local height = min(header + body, max(1, bounds.Y - ui.space.lg))
            local x = edge + inset - width
            if x > center or x + width < center then x = center - width / 2 end
            local y = math.round(gear.Y + (size.Y - height) / 2 + ui.space.xs)
            y = clamp(y, 8, max(8, bounds.Y - height - 8))
            -- On a short landscape screen, cover the whole heading rather than
            -- leaving half a label and the tip of a switch above the glass.
            if section then
                local top = math.round(section.AbsolutePosition.Y - screen.AbsolutePosition.Y)
                if top >= 8 and y > top and y < top + ui.hit + ui.space.sm
                    and top + height >= gear.Y + size.Y + ui.space.xs then
                    y = top
                end
            end
            viewport.Position = dim_offset(
                clamp(math.round(x), low, max(low, high - width)) - 8,
                y - 8
            )
            surface.Size = dim_offset(width, height)
            items.inline.CanvasSize = dim_offset(0, body - 2)
            viewport.Size = dim_offset(width + 16, height + 24)
        end
        items.elements:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit_modal)
        ui.scroll_edges(items.inline, header, 2)

        local follow, restore_selection
        function cfg.set_visible(bool)
            bool = not not bool
            if cfg.open == bool then return end
            if not bool and library.current_open == cfg then
                library:close_element()
                return
            end
            if bool then library:close_element(cfg) end
            cfg.open = bool
            outside.Visible = bool
            if bool then
                if not layer.Visible then items.inline.CanvasPosition = vec2() end
                fit_modal()
                show(true)
                follow = items.tick:GetPropertyChangedSignal("AbsolutePosition"):Connect(fit_modal)
                restore_selection = gui_service.SelectedObject == target
                if restore_selection then
                local first = items.elements:FindFirstChildWhichIsA("GuiButton", true) or close
                    if first then gui_service.SelectedObject = first end
                end
            elseif follow then
                follow:Disconnect()
                follow = nil
                local selected = gui_service.SelectedObject
                if restore_selection and selected and selected:IsDescendantOf(layer) then
                    gui_service.SelectedObject = target
                end
                restore_selection = false
            end
            motion(items.tick, {ImageColor3 = bool and accent_color(palette.accent_ink) or palette.muted}, 0.16)
            if not bool then show(false) end
        end

        outside.Activated:Connect(function() library:close_element() end)
        items.tick.Activated:Connect(function() cfg.set_visible(not cfg.open) end)
        return setmetatable(cfg, library)
    end

    function library:list(properties) 
        local cfg = {
            items = {};
            options = properties.options or {"1", "2", "3"};
            flag = properties.flag or library:next_flag();    
            callback = properties.callback or function() end;
            data_store = {};        
            current_element;
        }

        local items = cfg.items
        items.list = library:create("Frame", {
            Parent = self.items.elements, Name = "Options", BackgroundTransparency = 1,
            Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0,
        })
        library:create("UIListLayout", {
            Parent = items.list, Padding = dim(0, 2), SortOrder = Enum.SortOrder.LayoutOrder,
        })
        items.empty = library:create("TextLabel", {
            Parent = items.list, Name = "Empty", Text = "No options available", Visible = false,
            TextSize = ui.type.detail, Size = dim2(1, 0, 0, ui.row), TextColor3 = palette.muted,
            BackgroundTransparency = 1,
        })
        local function paint(label, selected)
            label.FontFace = selected and fonts.font or fonts.small
            set_ui_property(label, "TextColor3", selected and palette.selected_nav_text or palette.text)
            local button = label.Parent
            motion(button, {BackgroundTransparency = selected and 0 or 1}, 0.12)
            button.Check.Visible = selected
        end
        function cfg.refresh_options(options_to_refresh)
            for _, item in ipairs(cfg.data_store) do item:Destroy() end
            table.clear(cfg.data_store)
            cfg.current_element = nil
            for _, value in options_to_refresh do
                local button = library:create("TextButton", {
                    Parent = items.list, Name = "Option", Text = "", BorderSizePixel = 0, AutoButtonColor = false,
                    BackgroundColor3 = palette.selected_tab, BackgroundTransparency = 1,
                    Size = dim2(1, 0, 0, ui.row), LayoutOrder = #cfg.data_store + 1,
                })
                insert(cfg.data_store, button)
                round_panel(button, ui.radius.selection)
                local label = library:create("TextLabel", {
                    Parent = button, Name = "Value", Text = value, BackgroundTransparency = 1,
                    TextColor3 = palette.text, TextXAlignment = Enum.TextXAlignment.Left,
                    Size = dim2(1, -52, 0, ui.type.body), TextSize = ui.type.body,
                    AnchorPoint = vec2(0, 0.5), Position = dim2(0, 36, 0.5, 0),
                })
                ui.wrap(label, ui.type.body)
                label:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                    button.Size = dim2(1, 0, 0, max(ui.row, label.AbsoluteSize.Y + 14))
                end)
                ui.check(button, 18)
                if flags[cfg.flag] == value then cfg.current_element = label end
                paint(label, cfg.current_element == label)
                ui.hover(button, function() return cfg.current_element == label end)
                button.Activated:Connect(function()
                    if cfg.current_element then paint(cfg.current_element, false) end
                    cfg.current_element = label
                    paint(label, true)
                    flags[cfg.flag] = value
                    cfg.callback(value)
                end)
            end
            items.empty.Visible = #cfg.data_store == 0
        end

        cfg.refresh_options(cfg.options)

        return setmetatable(cfg, library)
    end 

    -- Sweep crosses the live window, never a frozen clone of the controls.
    -- Store only visible colour bindings. If input retargets a property while
    -- the front is travelling, its new binding takes effect immediately.
    function liquid.stop_sweep()
        if not liquid.wave then return end
        local wave = liquid.wave
        liquid.wave = nil
        for _, item in ipairs(wave.colors) do
            if item.gradient then item.gradient:Destroy() end
            if item.object.Parent and item.roles[item.key] == item.binding then
                item.object[item.key] = palette_color(item.binding.token)
            end
        end
        wave.strip:Destroy()
    end
    function liquid.snapshot()
        liquid.stop_sweep()
        local main = library.items:FindFirstChild("Millenium")
        if ui.reduce or not main or not main.Interactable or not library.items.Enabled then return end
        local result = {}
        for object, record in pairs(tracked_colors) do
            if object:IsA("GuiObject") and visible_in(object, main) then
                local pos = object.AbsolutePosition + object.AbsoluteSize * 0.5 - main.AbsolutePosition
                local uv = pos / main.AbsoluteSize
                if uv.Y >= 0 and uv.Y <= 1 then
                    for key, binding in pairs(record.properties) do
                        local data = {object = object, roles = record.properties, key = key,
                            binding = binding, old = object[key], y = uv.Y + (uv.X - 0.5)^2 * 0.11}
                        if key == "BackgroundColor3" and object.AbsoluteSize.Y >= 64
                            and object.BackgroundTransparency < 1 and object:IsA("Frame")
                            and not object:FindFirstChildOfClass("UIGradient") then
                            data.span = object.AbsoluteSize.Y / main.AbsoluteSize.Y
                        end
                        insert(result, data)
                    end
                end
            end
        end
        return result
    end

    function liquid.wave_image()
        liquid.images = liquid.images or {}
        if liquid.images.wave then return liquid.images.wave end
        local image
        local ok = pcall(function()
            local size = vec2(160, 48)
            image = game:GetService("AssetService"):CreateEditableImage({Size = size})
            if not image then return end
            local pixels = buffer.create(size.X * size.Y * 4)
            local tau = 2 * math.pi
            for x = 0, 159 do
                local u = x / 159
                local offset = (u - 0.5)^2 * 0.42 + 0.025 * sin(u * tau)
                local r = 0.3868 + 0.3987 * math.cos(tau * (0.5 * u + 0.4333))
                local g = 0.4775 + 0.2431 * math.cos(tau * (0.5 * u + 0.0268))
                local b = 0.9051 + 0.0931 * math.cos(tau * (0.5 * u + 0.7671))
                for y = 0, 47 do
                    local d = y / 47 - 0.5 + offset
                    local rim = math.exp(-abs(d) * 88)
                    local strength = math.exp(-(d * (d > 0 and 9 or 6))^2)
                    local i = (y * 160 + x) * 4
                    buffer.writeu8(pixels, i, math.floor(clamp(r + rim, 0, 1) * 255))
                    buffer.writeu8(pixels, i + 1, math.floor(min(1, g + rim) * 255))
                    buffer.writeu8(pixels, i + 2, math.floor(min(1, b + rim) * 255))
                    buffer.writeu8(pixels, i + 3, math.floor(255 * (0.52 * strength + 0.44 * rim)))
                end
            end
            image:WritePixelsBuffer(Vector2.zero, size, pixels)
        end)
        if not ok then
            if image then image:Destroy() end
            return
        end
        liquid.images.wave = image
        return image
    end

    function liquid.sweep(anchor, previous)
        liquid.stop_sweep()
        local main = library.items:FindFirstChild("Millenium")
        if not main or ui.reduce or not library.items.Enabled or not main.Interactable then return end
        local wave = {colors = previous or {}, front = -0.17}
        for _, item in ipairs(wave.colors) do
            if item.object == main and item.key == "BackgroundColor3" then wave.oldWindow = item.old end
            if item.span and item.object.Parent and item.roles[item.key] == item.binding then
                item.gradient = library:create("UIGradient", {Name = "SweepColor", Parent = item.object, Rotation = 90})
                item.object[item.key] = color(1, 1, 1)
            end
        end
        local image = liquid.wave_image()
        local strip = library:create("ImageLabel", {
            Parent = main, Name = "Sweep", Active = false, Interactable = false, Selectable = false,
            BackgroundTransparency = image and 1 or 0.74, BackgroundColor3 = accent_color(),
            BorderSizePixel = 0, ZIndex = 160, AnchorPoint = vec2(0.5,0.5),
            ImageTransparency = colors.window.R > 0.5 and 0.53 or 0.36,
            Position = dim2(0.5,0,-0.15,0), Size = dim2(1,-6,0.26,0),
        })
        if image then
            strip.ImageContent = Content.fromObject(image)
        else
            library:create("UIGradient", {
                Parent = strip, Rotation = 90,
                Transparency = numseq({numkey(0,1), numkey(0.52,0), numkey(0.8,1), numkey(1,1)}),
            })
        end
        wave.strip, liquid.wave = strip, wave
        local fromBottom = anchor and anchor.AbsolutePosition.Y > main.AbsolutePosition.Y + main.AbsoluteSize.Y / 2
        if fromBottom then strip.Rotation = 180 end
        local elapsed = 0
        local function paint(dt, reduce)
            if liquid.wave ~= wave then return false end
            elapsed += dt
            local t = clamp(elapsed / 0.82, 0, 1)
            if reduce or not main.Interactable or not library.items.Enabled or t >= 1 then
                liquid.stop_sweep()
                return false
            end
            local p = 1 - (1 - t)^2
            local front = -0.17 + 1.34 * p
            wave.front = front
            local startY, endY = clamp(front - 0.13, 0, 1), clamp(front + 0.13, 0, 1)
            local edge = clamp(min(front, 1 - front) / 0.10, 0, 1)
            local margin = math.ceil(ui.radius.window * (1 - edge)) + 2
            strip.Visible = endY > startY
            if image then
                local first = clamp(math.round(48 * (startY - front + 0.13) / 0.26), 0, 47)
                local height = clamp(math.round(48 * (endY - startY) / 0.26), 1, 48 - first)
                strip.ImageRectOffset, strip.ImageRectSize = vec2(0, first), vec2(160, height)
            else
                strip.BackgroundTransparency = 1 - 0.26 * edge
            end
            local center = (startY + endY) / 2
            strip.Position = dim2(0.5, 0, fromBottom and 1 - center or center, 0)
            strip.Size = dim2(1, -2 * margin, endY - startY, 0)
            for n = #wave.colors, 1, -1 do
                local item = wave.colors[n]
                if not item.object.Parent or item.roles[item.key] ~= item.binding then
                    if item.gradient then item.gradient:Destroy() end
                    remove(wave.colors, n)
                elseif item.gradient then
                    local change = palette_color(item.binding.token)
                    local distance = front - item.y
                    if distance > item.span * 0.5 + 0.09 then
                        item.gradient:Destroy()
                        item.object[item.key] = change
                        remove(wave.colors, n)
                    else
                        local keys = table.create(9)
                        for i = 0, 8 do
                            local k = clamp(0.5 + (distance - (i / 8 - 0.5) * item.span) * 6, 0, 1)
                            keys[i + 1] = rgbkey(i / 8, item.old:Lerp(change, k * k * (3 - 2 * k)))
                        end
                        item.gradient.Color = rgbseq(keys)
                    end
                else
                    local k = clamp(0.5 + (front - item.y) * 6, 0, 1)
                    if k ~= item.progress then
                        item.object[item.key] = item.old:Lerp(palette_color(item.binding.token), k * k * (3 - 2*k))
                        item.progress = k
                    end
                    if k == 1 then remove(wave.colors, n) end
                end
            end
            return true
        end
        paint(0, false)
        liquid.run(strip, "front", paint)
    end

    function library:init_config(window) 
        if config_windows[window] then return end
        local main = window:tab({name = "Settings", tabs = {"Main"}})
        config_windows[window] = true
        
        local column = main:column({})
        local function group(name)
            return column:section({name = name, default = true, utility = ui})
        end

        local interface = group("Interface")
        local section = group("Configurations")
        local startup = group("On startup")
        interface:dropdown({
            name = "Theme",
            flag = "menu_theme",
            items = theme_names,
            default = active_theme,
            callback = function(name)
                if active_theme == name or not theme_colors[name] then return end
                local previous = not applying_settings[coroutine.running()] and liquid.snapshot()
                select_theme(name)
                if previous then liquid.sweep(nil, previous) end
            end,
        })
        interface:dropdown({
            name = "Glass", flag = "menu_glass_surface", items = {"Hybrid", "Liquid", "Frosted"},
            default = liquid.material, searchable = false,
            callback = function(value)
                if liquid.material == value then return end
                liquid.material = value
                liquid.refresh()
            end,
        })
        local key_row = interface:toggle({
            name = "UI shortcut",
            flag = "menu_toggle_enabled",
            default = true,
        })
        local key_button = library:create("TextButton", {
            Parent = key_row.items.right_components, Name = "WindowToggleKey",
            AutoButtonColor = false, BackgroundColor3 = palette.raised, BorderSizePixel = 0,
            Size = uis.TouchEnabled and dim_offset(84, 44) or dim_offset(80, 30),
            TextSize = 14, FontFace = fonts.font, TextTruncate = Enum.TextTruncate.AtEnd,
        })
        liquid.face(key_button, "field", ui.radius.key)
        library:create("UIPadding", {
            Parent = key_button, PaddingLeft = dim(0, 8), PaddingRight = dim(0, 8),
        })
        library:create("UISizeConstraint", {Parent = key_button, MaxSize = vec2(84, 44)})

        local shortcut_labels = {
            [Enum.KeyCode.LeftShift] = "L Shift", [Enum.KeyCode.RightShift] = "R Shift",
            [Enum.KeyCode.LeftControl] = "L Ctrl", [Enum.KeyCode.RightControl] = "R Ctrl",
            [Enum.KeyCode.LeftAlt] = "L Alt", [Enum.KeyCode.RightAlt] = "R Alt",
        }
        local shortcut = {toggle = function()
            window.toggle_menu(window.is_minimized())
        end}
        menu_shortcut = shortcut
        function shortcut.refresh()
            local waiting = section_key_capture == shortcut
            local key = shortcut.key
            key_button.Text = waiting and "Press key" or (key and (shortcut_labels[key] or keys[key] or key.Name) or "None")
            set_ui_property(key_button, "TextColor3", (waiting or key) and palette.text or palette.muted)
        end
        function shortcut.set_key(key)
            shortcut.key = key
            flags.menu_toggle_key = key and key.Name or "None"
            shortcut.refresh()
        end
        config_flags.menu_toggle_key = function(name)
            if name == "None" then
                shortcut.set_key(nil)
            elseif type(name) == "string" then
                local ok, key = pcall(function() return Enum.KeyCode[name] end)
                if ok and key and key ~= Enum.KeyCode.Unknown then shortcut.set_key(key) end
            end
        end
        shortcut.set_key(nil)
        key_button.Activated:Connect(function() start_key_capture(shortcut) end)
        section_key_connection = section_key_connection or library:connection(uis.InputBegan, on_section_key_input)

        local config_input
        config_holder = section:dropdown({
            name = "Saved configs",
            items = {},
            scrolling = true,
            max_visible_items = 6,
            flag = "config_name_list",
            callback = function(option)
                if config_input and option ~= "" and option ~= flags.config_name_text then
                    config_input.set(option)
                end
            end,
        })
        local function validate_name(name)
            if name:find('[%c<>:"/\\|?*]') or name:find("[%.%s]$") then
                return "Avoid paths, special characters and trailing spaces."
            end
        end
        config_input = section:textbox({
            name = "Config name", flag = "config_name_text", placeholder = "Enter a name",
            validate = validate_name,
            callback = function(name)
                if config_holder and not config_holder.read_error and #config_holder.option_instances > 0
                    and flags.config_name_list ~= name then
                    config_holder.set(name)
                end
            end,
        })
        local refresh = library:create("TextButton", {
            Parent = config_holder.items.header, Name = "Refresh", Text = "Refresh",
            Position = dim2(1, 0, 0, ui.row / 2), AnchorPoint = vec2(1, 0.5), Size = dim_offset(112, ui.hit),
            TextXAlignment = Enum.TextXAlignment.Right, BackgroundTransparency = 1,
            FontFace = fonts.font, TextSize = ui.type.body, TextColor3 = palette.selected_nav_text,
        })
        local refresh_icon = ui.icon(refresh, "Reload", ui.icons.refresh, 16, palette.selected_nav_text)
        local function fit_refresh()
            local label = config_holder.items.name
            local text_width = math.ceil(refresh.TextBounds.X)
            local space = refresh.Parent.AbsoluteSize.X - label.TextBounds.X - ui.space.sm
            refresh_icon.Visible = text_width + 22 <= min(space, refresh.AbsoluteSize.X)
            refresh_icon.Position = dim2(1, -text_width - 14, 0.5, 0)
        end
        refresh:GetPropertyChangedSignal("TextBounds"):Connect(fit_refresh)
        config_holder.items.name:GetPropertyChangedSignal("TextBounds"):Connect(fit_refresh)
        config_holder.items.header:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit_refresh)
        fit_refresh()
        local ok, autoload = pcall(library.get_auto_load_config, library)
        local autoload_label = startup:label({name = "Auto-load"})
        local current = liquid.badge(autoload_label.items, ok and (autoload or "None") or "Unavailable")
        current.Name = "CurrentConfig"

        local busy = false
        local function notify(title, message)
            notifications:create_notification({name = title, info = message})
        end
        local function run_action(button, pending, run_action_body)
            if busy then return false end
            busy = true
            local text = button.Text
            button.Text = pending
            local success, result = pcall(run_action_body)
            busy = false
            if not button.Parent then return end
            button.Text = text
            if not success then
                notify("Couldn’t finish", "Check file access and try again.")
            end
            return success and result ~= false
        end
        local function reload()
            library:update_config_list()
            if config_holder.read_error then
                notify("Couldn’t refresh", "Check file access and try again.")
            end
        end
        refresh.Activated:Connect(function()
            run_action(refresh, "Refreshing…", reload)
        end)
        local function action(parent, text, tone, confirmation, pending, requires_file, callback)
            local control
            control = parent:button({
                name = text, tone = tone, confirm = confirmation ~= nil, confirm_text = confirmation, confirm_time = 3,
                confirm_input = confirmation and config_input.items.input,
                action = confirmation ~= nil and tone ~= "danger", pending = pending,
                success = tone == "primary" and "Saved" or "Loaded",
                slide = tone == "danger", dialog = tone == "danger" and {
                    title = "Delete config?", confirm = "Slide to delete",
                } or nil,
                beforeConfirm = function()
                    local value = config_input.items.input.Text
                    if not value:find("%S") or validate_name(value) then
                        notify("Choose a config", "Select a saved config or enter its name.")
                        config_input.items.input:CaptureFocus()
                        return false
                    end
                    return true
                end,
                callback = function()
                    return run_action(control.items.name, pending, function()
                        local name = flags.config_name_text or ""
                        if not name:find("%S") then
                            notify("Name required", "Choose a saved config or enter a name.")
                            config_input.items.input:CaptureFocus()
                            return false
                        end
                        if validate_name(name) then
                            notify("Invalid name", "Use a file name without paths or trailing spaces.")
                            return false
                        end
                        local path = library.directory .. "/configs/" .. library.game_id .. "/" .. name .. ".cfg"
                        if requires_file and not isfile(path) then
                            notify("Config not found", "Choose a saved config first.")
                            return false
                        end
                        return callback(name, path)
                    end)
                end,
            })
        end
        action(section, "Save config", "primary", "Confirm save", "Saving…", false, function(name, path)
            writefile(path, library:get_config())
            reload()
            notify("Config saved", name)
        end)
        action(section, "Load config", "secondary", "Confirm load", "Loading…", true, function(name, path)
            if not apply_config(readfile(path)) then
                notify("Couldn’t load config", "Check that the file is a valid config.")
                return false
            end
            config_input.set(name)
            notify("Config loaded", name)
        end)
        action(section, "Delete config", "danger", "Confirm deletion", "Deleting…", true, function(name, path)
            delfile(path)
            if library:get_auto_load_config() == name then
                library:set_auto_load_config(nil)
                current.Text = "None"
            end
            config_input.set("")
            reload()
            notify("Config deleted", name)
        end)
        action(startup, "Use selected config", "secondary", nil, "Updating…", true, function(name)
            library:set_auto_load_config(name)
            current.Text = name
            notify("Auto-load enabled", name)
        end)
        local clear
        clear = startup:button({name = "Clear auto-load", tone = "quiet", callback = function()
            run_action(clear.items.name, "Clearing…", function()
                library:set_auto_load_config(nil)
                current.Text = "None"
                notify("Auto-load cleared", "No config will load on startup.")
            end)
        end})
        reload()
    end
--

-- Notification Library
    local function notification_row(offset, width, height)
        local controls = notification_controls
        if not controls or not controls.Parent or not library.items.Enabled then return offset end
        -- The notifications GUI ignores the top inset, unlike the window.
        local screen = library.notifications_gui
        local origin = controls.AbsolutePosition - screen.AbsolutePosition
        local edge = origin + controls.AbsoluteSize
        if edge.X > screen.AbsoluteSize.X - 20 - width - ui.space.sm
            and offset < edge.Y + ui.space.sm and offset + height + ui.space.sm > origin.Y then
            return math.ceil(edge.Y + ui.space.sm)
        end
        return offset
    end

    -- One scroll region for the expanded list. In the folded stack only the
    -- newest card and the next two edges draw or receive input.
    function liquid.toast_stack(screen)
        local stack = {expanded = false, entries = {}, screen = screen}
        liquid.toasts = stack
        local list = library:create("ScrollingFrame", {
            Name = "Notifications", Parent = screen, BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y,
            AnchorPoint = vec2(1, 0), CanvasSize = dim2(), AutomaticCanvasSize = Enum.AutomaticSize.None,
        })
        stack.list = list
        local header = library:create("Frame", {
            Name = "NotificationControls", Parent = screen, BackgroundTransparency = 1,
            AnchorPoint = vec2(1, 0), Visible = false, ZIndex = 2,
        })
        stack.header = header
        local function command(name, title, right, callback)
            local item = library:create("TextButton", {
                Parent = header, Name = name, Text = title, TextColor3 = palette.text,
                AutoButtonColor = false, BackgroundColor3 = palette.surface, BorderSizePixel = 0,
                AnchorPoint = vec2(0.5, 0.5), TextSize = ui.type.detail, FontFace = fonts.font,
                Size = dim2(0.5, -4, 1, 0), Position = dim2(right and 0.75 or 0.25, right and 2 or -2, 0.5, 0),
            })
            liquid.face(item, "panel", ui.pill, {noShadow = true})
            liquid.press(item)
            item.Activated:Connect(callback)
            return item
        end
        function stack.toggle(open)
            stack.expanded = open
            list.CanvasPosition = vec2()
            notifications:refresh_notifs()
        end
        local less = command("Collapse", "Show less", false, function() stack.toggle(false) end)
        command("Clear", "Clear all", true, function()
            for _, notice in ipairs(table.clone(notifications.notifs)) do
                stack.entries[notice].dismiss(1, true)
            end
            stack.toggle(false)
        end)
        library:connection(uis.InputBegan, function(input, handled)
            if #notifications.notifs == 0 or uis:GetFocusedTextBox() or not screen.Enabled then return end
            if input.KeyCode == Enum.KeyCode.Escape and stack.expanded then stack.toggle(false)
            elseif input.KeyCode == Enum.KeyCode.F6 and not handled and #notifications.notifs > 1
                and not section_key_capture and not library.current_open and not active_dropdown then
                if menu_shortcut and flags.menu_toggle_enabled and menu_shortcut.key == input.KeyCode then return end
                for _, key in pairs(section_keybinds) do if key == input.KeyCode then return end end
                stack.toggle(true)
                gui_service.SelectedObject = less
            end
        end)
        screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            if #notifications.notifs > 0 then notifications:refresh_notifs() end
        end)
        return stack
    end

    function notifications:refresh_notifs()
        local stack = liquid.toasts
        local count = #notifications.notifs
        if not stack then return 50 end
        local list, header, screen = stack.list, stack.header, stack.screen
        if not list.Parent then return 50 end
        if count < 2 then stack.expanded = false end
        local expanded = stack.expanded
        header.Visible = expanded
        list.Visible = count > 0
        if count == 0 then return 50 end
        local bounds = screen.AbsoluteSize
        local width = min(300, max(1, bounds.X - 34))
        local h = stack.entries[notifications.notifs[count]].height
        local header_h = expanded and ui.field + 8 or 0
        -- Convert the safe top edge into the notification GUI's coordinate space.
        local top = max(0, library.items.AbsolutePosition.Y - screen.AbsolutePosition.Y) + ui.space.sm
        local offset = notification_row(top, width, h + 20 + header_h)
        if offset + h + 20 + header_h > bounds.Y then offset = top end
        local inset = uis.TouchEnabled and 14 or 20
        header.Position, header.Size = dim2(1, -inset, 0, offset), dim_offset(width, ui.field)
        list.Position = dim2(1, 9 - inset, 0, offset + header_h - 7)
        list.ScrollingEnabled, list.ScrollBarThickness = expanded, expanded and 2 or 0
        local span = 7
        for i = count, 1, -1 do
            local notice = notifications.notifs[i]
            local item, depth = stack.entries[notice], count - i
            local back = not expanded and depth > 0
            local show = expanded or depth <= 2
            local scale = back and 1 - depth * 0.054 or 1
            local top = back and (7 + h + depth * 9 - item.height * scale) or span
            notice.Visible, notice.ZIndex = show, 3 + i
            notice.Interactable = not back
            notice.Size = dim_offset(width, item.height)
            if show then
                local arrival = not item.placed
                if arrival then
                    item.placed = true
                    item.slide(top - 8, 1, 1, true)
                end
                item.slide(top, 20, 0.8)
                item.scale(scale, 16, 0.65)
                item.fade(back and depth * 0.20 or 0, 20, 1)
                item.body.Visible = not back
                if item.blur then item.blur.Enabled = not back and depth < 3 end
            elseif item.blur then item.blur.Enabled = false end
            span += item.height + 10
        end
        if not expanded then span = h + min(count - 1, 2) * 9 + 18 end
        list.Size = dim_offset(width + 18, min(max(1, bounds.Y - offset - header_h), span))
        list.CanvasSize = dim_offset(0, span)
        return offset + header_h + span
    end

    function notifications:fade(path, is_fading)
        local fading = is_fading and 1 or 0
        if path:IsA("CanvasGroup") then
            library:tween(path, {GroupTransparency = fading}, Enum.EasingStyle.Quad, 0.3)
            return
        end

        library:tween(path, {BackgroundTransparency = fading}, Enum.EasingStyle.Quad, 1)
        for _, instance in path:GetDescendants() do
            if instance:IsA("UIStroke") then
                library:tween(instance, {Transparency = fading}, Enum.EasingStyle.Quad, 1)
            elseif instance:IsA("TextLabel") then
                library:tween(instance, {TextTransparency = fading})
            elseif instance:IsA("Frame") then
                library:tween(instance, {BackgroundTransparency = is_fading and 1 or 0.6}, Enum.EasingStyle.Quad, 1)
            end
        end
    end

    function notifications:create_notification(options)
        local name = tostring(options.name or "AntiLua")
        local info = tostring(options.info or "")
        local lifetime = max(0, tonumber(options.lifetime) or 3)
        local screen = library.notifications_gui
        local width = screen.AbsoluteSize.X > 0 and min(300, max(1, screen.AbsoluteSize.X - 34)) or 300
        local text_width = max(1, width - max(84, ui.hit + 48))
        local size = ui.text_size(info, ui.type.detail)
        local bounds = measure_text(info, fonts.small, size, text_width)
            or text_service:GetTextSize(info, size, Enum.Font.GothamMedium, vec2(text_width, 10000))
        local info_height = info == "" and 0 or max(18, math.ceil(bounds.Y))
        local action = type(options.action) == "table" and options.action or nil
        local action_height = action and ui.hit or 0
        local timer_inset, timer_height, timer_gap = ui.space.lg, 3, 10
        local title_y = info == "" and 25 or 23
        local height = 34 + info_height + action_height + timer_gap * 2 + timer_height
        if not screen.Parent or not library then return end
        local stack = liquid.toasts or liquid.toast_stack(screen)
        local notice = library:create("CanvasGroup", {
            Parent = stack.list, Name = "Notification", AnchorPoint = vec2(0.5, 0),
            Size = dim_offset(width, height), BackgroundColor3 = palette.surface,
            BorderSizePixel = 0, GroupTransparency = 1,
        })
        round_panel(notice, ui.radius.popover, palette.border)
        modal_shadow(notice)
        liquid.face(notice, "panel", ui.radius.popover, {noShadow = true, dynamic = true})
        notice.BackgroundTransparency = 0.065
        local entry = {height = height, blur = ipad.blur(notice, "Heavy"), dx = 0}
        stack.entries[notice] = entry
        local scale = library:create("UIScale", {Parent = notice, Scale = ui.reduce and 1 or 0.8})
        local body = library:create("Frame", {
            Parent = notice, Name = "Content", BackgroundTransparency = 1, Size = dim2(1,0,1,0),
        })
        entry.body = body
        local hit = library:create("TextButton", {
            Parent = body, Name = "OpenNotifications", Text = "", BackgroundTransparency = 1,
            AutoButtonColor = false, Size = dim2(1, 0, 1, 0), ZIndex = 2,
        })
        local close = library:create("TextButton", {
            Parent = body, Name = "Close", Text = "", BackgroundTransparency = 1, AutoButtonColor = false,
            AnchorPoint = vec2(0.5, 0.5), Position = dim2(1, -23, 0, title_y), Size = dim_offset(ui.hit, ui.hit), ZIndex = 3,
        })
        ui.icon(close, "CloseMark", ui.icons.close, 16, palette.muted)
        if options.icon or options.type == "success" or options.type == "error" then
            local icon = options.icon or (options.type == "success" and ui.icons.check or ui.icons.clear)
            ui.icon(body, "NotificationIcon", icon, 20, options.type == "error" and palette.confirm_text or accent_color(palette.accent_ink), dim_offset(23, title_y))
        else
            create_bell(body, dim_offset(23, title_y), palette.accent)
        end
        local title = library:create("TextLabel", {
            Parent = body, Name = "Title", FontFace = fonts.font, Text = name, TextSize = ui.text_size(name, ui.type.body),
            TextColor3 = palette.heading_text, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, BackgroundTransparency = 1,
            Position = dim_offset(44, title_y - 10), Size = dim2(1, -max(84, ui.hit + 48), 0, 20),
        })
        local status = library:create("TextLabel", {
            Parent = body, Name = "Status", FontFace = fonts.regular, Text = info, TextSize = size,
            TextColor3 = palette.description, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
            BackgroundTransparency = 1, Position = dim_offset(44, 34), Size = dim2(1, -max(84, ui.hit + 48), 0, info_height),
        })
        local track = library:create("Frame", {
            Parent = body, Name = "ProgressTrack", BorderSizePixel = 0,
            BackgroundColor3 = palette.slider_track, BackgroundTransparency = 0.2,
            Position = dim2(0, timer_inset, 1, -timer_gap - timer_height),
            Size = dim2(1, -2 * timer_inset, 0, timer_height),
        })
        round_panel(track, ui.pill)
        local progress = library:create("Frame", {
            Parent = track, Name = "Progress", BorderSizePixel = 0,
            BackgroundColor3 = palette.accent, BackgroundTransparency = 0.08,
            Size = dim2(1, 0, 1, 0),
        })
        round_panel(progress, ui.pill)

        local function position()
            notice.Position = dim2(0.5, math.round(entry.dx), 0, math.round(entry.y))
        end
        entry.slide = liquid.spring(notice, "row", 0, function(y) entry.y = y position() end)
        entry.scale = liquid.spring(notice, "size", scale.Scale, function(s) scale.Scale = s end)
        entry.fade = liquid.spring(notice, "opacity", 1, function(t) notice.GroupTransparency = clamp(t,0,1) end)
        local swipe = liquid.spring(notice, "swipe", 0, function(dx) entry.dx = dx position() end)
        local timer = tween_service:Create(progress, TweenInfo.new(lifetime, Enum.EasingStyle.Linear), {
            Size = dim2(0, 0, 1, 0),
        })
        function entry.dismiss(direction, batch)
            if not notice.Parent or not stack.entries[notice] then return end
            local index = find(notifications.notifs, notice)
            if index then remove(notifications.notifs, index) end
            stack.entries[notice] = nil
            timer:Cancel()
            notice.Interactable = false
            local location = notice.AbsolutePosition - screen.AbsolutePosition + vec2(notice.AbsoluteSize.X / 2, 0)
            notice.Parent = screen
            notice.Position = dim_offset(location.X, location.Y)
            liquid.active[notice] = nil
            if not batch then notifications:refresh_notifs() end
            if ui.reduce or not notice.Visible then notice:Destroy() return end
            motion(notice, {GroupTransparency = 1, Position = dim_offset(location.X + direction * 92, location.Y - 3)}, 0.18)
            task.delay(0.2, function() notice:Destroy() end)
        end
        close.Activated:Connect(function() entry.dismiss(1) end)
        local moved = false
        hit.InputBegan:Connect(function(input)
            local start = input.Position
            local dx, horizontal = 0, nil
            moved = false
            local grabbed = liquid.capture(hit, input, function(event)
                local delta = event.Position - start
                if horizontal == nil and delta.Magnitude > 6 then
                    moved, horizontal = true, abs(delta.X) > abs(delta.Y)
                end
                if horizontal then
                    dx = delta.X
                    swipe(dx, 1, 1, true)
                end
            end, function(cancelled)
                if not stack.entries[notice] then return end
                if not cancelled and horizontal and abs(dx) > notice.AbsoluteSize.X * 0.28 then
                    entry.dismiss(math.sign(dx))
                    return
                end
                swipe(0, 24, 0.78)
                timer:Play()
            end)
            if grabbed then timer:Pause() end
        end)
        hit.Activated:Connect(function()
            if stack.entries[notice] and not moved and #notifications.notifs > 1 and not stack.expanded then stack.toggle(true) end
        end)
        if action and type(action.onAction) == "function" then
            local perform = library:create("TextButton", {
                Parent = body, Name = "Action", ZIndex = 3, Text = tostring(action.label or "Open"),
                AutoButtonColor = false, BackgroundTransparency = 1, FontFace = fonts.font,
                TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left,
                TextSize = ui.type.detail, TextColor3 = accent_color(palette.accent_ink),
                Size = dim2(1,-62,0,action_height), Position = dim2(0,44,1,-23-action_height),
            })
            perform.Activated:Connect(function()
                entry.dismiss(1)
                action.onAction()
            end)
        end
        status:GetPropertyChangedSignal("TextBounds"):Connect(function()
            if info == "" or not stack.entries[notice] then return end
            local computed = math.ceil(max(18, status.TextBounds.Y))
            if computed ~= status.Size.Y.Offset then
                entry.height += computed - status.Size.Y.Offset
                status.Size = dim2(1, -max(84, ui.hit + 48), 0, computed)
                notifications:refresh_notifs()
            end
        end)
        insert(notifications.notifs, notice)
        notifications:refresh_notifs()
        if not ui.reduce then
            local wave = library:create("UIStroke", {
                Parent = notice, Color = accent_color(), Thickness = 1, Transparency = 0.78,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            })
            motion(wave, {Thickness = 3, Transparency = 1}, 0.5)
            task.delay(0.55, function() wave:Destroy() end)
        end
        timer.Completed:Connect(function(state)
            if state == Enum.PlaybackState.Completed then entry.dismiss(1) end
        end)
        timer:Play()
    end

-- Pages and settings panels share one control scale. Only their containers differ.
local function layout_control(control, kind)
    local items = control.items
    local name, info = items.name, items.info
    local root = items.toggle or items.slider_object or items.textbox or items.keybind_element or items.label or items.dropdown_object
    if not root or not name then return end
    liquid.searchNames[root] = name
    root.AutomaticSize = Enum.AutomaticSize.None
    local text_size = ui.type.body
    name.TextSize, name.FontFace = text_size, fonts.regular
    name.TextWrapped = true
    name.TextTruncate = Enum.TextTruncate.None
    name.Size = dim2(1, 0, 0, text_size)
    ui.wrap(name, text_size)
    if info then
        info.TextWrapped = true
        info.TextSize = ui.type.detail
        info.Size = dim2(1, 0, 0, ui.type.detail)
        ui.wrap(info, ui.type.detail)
        set_ui_property(info, "TextColor3", palette.description)
    end
    local right = items.right_components
    if right then right.BackgroundTransparency = 1 end
    local list = right and right:FindFirstChildOfClass("UIListLayout")
    local screen = library.items
    local row_height = ui.row
    if kind == "dropdown" then
        items.dropdown.AnchorPoint = vec2()
        items.dropdown.AutomaticSize = Enum.AutomaticSize.None
        items.dropdown.Size = dim2(1, 0, 0, ui.field)
        items.sub_text.TextSize = text_size
    elseif kind == "slider" then
        items.value.TextSize = text_size
        items.value.AutomaticSize = Enum.AutomaticSize.None
        -- Truncation would measure the ellipsis instead of the full numeric value and its unit.
        items.value.TextTruncate = Enum.TextTruncate.None
        items.value.TextWrapped = false
        items.value.AnchorPoint = vec2(1, 0.5)
    elseif kind == "textbox" then
        items.input.TextSize = text_size
        items.field.Size = dim2(1, 0, 1, 0)
    elseif list then
        list.VerticalAlignment = Enum.VerticalAlignment.Center
        local clearance = 0
        if uis.TouchEnabled and kind == "toggle" and items.toggle_button then
            clearance = max(0, (ui.hit - items.toggle_button.Size.X.Offset) / 2)
        end
        list.Padding = dim(0, ui.space.sm + clearance)
    end

    local function refresh()
        if not root.Parent or defer_window_layout(screen, refresh) then return end
        local bottom
        local heading = max(20, name.AbsoluteSize.Y)
        if kind == "dropdown" or kind == "textbox" then
            local inset = floor((row_height - 20) / 2)
            local y = heading + inset + ui.space.xs
            name.Position = dim_offset(0, inset + floor((heading - name.AbsoluteSize.Y) / 2))
            local field = kind == "dropdown" and items.dropdown or right
            field.Position = dim_offset(0, y)
            field.Size = dim2(1, 0, 0, ui.field)
            bottom = y + ui.field + ui.space.xs
            if items.warning and items.warning.Visible then
                items.warning.Position = dim_offset(8, bottom + 3)
                bottom += items.warning.AbsoluteSize.Y + 8
            end
        elseif kind == "slider" then
            local w = max(42, items.value.TextBounds.X + ui.space.sm)
            local stacked = w > root.AbsoluteSize.X * 0.55
            name.Size = dim2(1, stacked and 0 or -w, 0, name.Size.Y.Offset)
            local inset = floor((row_height - 20) / 2)
            local value_height = max(heading, items.value.TextBounds.Y)
            if not stacked then heading = value_height end
            -- The minimum row can be taller than the font. Align both text centers.
            name.Position = dim_offset(0, inset + floor((heading - name.AbsoluteSize.Y) / 2))
            if stacked then
                value_height = max(text_size, items.value.TextBounds.Y)
                heading += value_height + ui.space.xs
            end
            items.value.Position = dim2(1, 0, 0, inset + heading - math.ceil(value_height / 2))
            items.value.Size = dim_offset(w, value_height)
            right.Position = dim_offset(0, heading + inset - (row_height - ui.hit) / 2)
            right.Size = dim2(1, 0, 0, ui.hit)
            bottom = heading + inset + ui.hit
        else
            local reserve = list and list.AbsoluteContentSize.X or 0
            local width = reserve > 0 and reserve + ui.space.md or 0
            name.Size = dim2(1, -width, 0, name.Size.Y.Offset)
            bottom = max(row_height, heading + 12)
            name.AnchorPoint = vec2(0, 0.5)
            name.Position = dim_offset(0, floor(bottom / 2))
            if right then
                right.AnchorPoint = vec2(1, 0)
                right.Position = dim2(1, 0, 0, 0)
                right.Size = dim_offset(reserve, bottom)
            end
        end
        if info then
            local offset = kind == "toggle" or kind == "label" or kind == "keybind"
            local top = bottom + (offset and -2 or 3)
            info.Position = dim_offset(0, top)
            bottom = top + info.AbsoluteSize.Y + 7
        end
        if kind == "dropdown" then items.header.Size = dim2(1, 0, 0, bottom) end
        root.Size = dim2(1, 0, 0, bottom)
    end
    name:GetPropertyChangedSignal("AbsoluteSize"):Connect(refresh)
    if list and kind ~= "textbox" then list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refresh) end
    if items.value then
        items.value:GetPropertyChangedSignal("TextBounds"):Connect(refresh)
        root:GetPropertyChangedSignal("AbsoluteSize"):Connect(refresh)
    end
    if info then info:GetPropertyChangedSignal("AbsoluteSize"):Connect(refresh) end
    if items.warning then
        items.warning:GetPropertyChangedSignal("AbsoluteSize"):Connect(refresh)
        items.warning:GetPropertyChangedSignal("Visible"):Connect(refresh)
    end
    refresh()
end
for _, kind in ipairs({"toggle", "slider", "dropdown", "textbox", "keybind", "label"}) do
local original = library[kind]
library[kind] = function(self, options)
    local control = original(self, options)
    layout_control(control, kind)
    return control
end
end
do
local original = library.button
library.button = function(self, options)
    local control = original(self, options)
    local button, name = control.items.button, control.items.name
    local height = ui.field
    local root = control.items.button_element
    liquid.searchNames[root] = name
    root.AutomaticSize = Enum.AutomaticSize.None
    button.AnchorPoint = vec2(0.5, 0.5)
    button.Position = dim2(0.5, 0, 0.5, (ui.row - ui.field - ui.space.xs) / 2)
    name.TextWrapped = true
    name.TextSize = ui.type.body
    name.AutomaticSize = Enum.AutomaticSize.Y
    name.AnchorPoint = vec2(0, 0.5)
    if not options.action then
        name.Size = dim2(1, -24, 0, 0)
        name.Position = dim2(0, 12, 0.5, 0)
    end
    local function fit()
        local h = max(height, math.round(name.AbsoluteSize.Y / button.UIScale.Scale) + 16)
        root.Size = dim2(1, 0, 0, h + ui.space.xs)
        button.Size = dim2(1, 0, 0, h)
    end
    name:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
    fit()
    return control
end
end

return library
