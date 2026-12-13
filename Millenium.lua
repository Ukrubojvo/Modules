--[[

    Milenium Library
	-> Made by @antiiua
    -> Keep the window visible while applying defaults and loading saved settings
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
        switch_off = hex("353535"),
        knob_off = hex("A3A3A3"),
        checkbox_off = hex("2D2D2D"),
        slider_track = hex("656565"),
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
        switch_off = hex("505050"),
        knob_off = hex("C0C0C0"),
        checkbox_off = hex("525252"),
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
        switch_off = hex("D0D0D0"),
        knob_off = hex("606060"),
        checkbox_off = hex("CDCDCD"),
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
        switch_off = hex("484C53"),
        knob_off = hex("BCC2CC"),
        checkbox_off = hex("4A4F57"),
        slider_track = hex("69727E"),
        slider_fill = hex("55B6FF"),
        slider_thumb = hex("FFFFFF"),
        slider_value = hex("C6E5FF"),
        accent = hex("158BE0"),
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
        switch_off = hex("C7D0DB"),
        knob_off = hex("4E6074"),
        checkbox_off = hex("C2CDD9"),
        slider_track = hex("808D9B"),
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
        window = hex("F1F3F8"),
        sidebar = hex("E2E8F1"),
        window_border = hex("FFFFFF"),
        card = hex("FFFFFF"),
        surface = hex("F9FBFF"),
        raised = hex("E9EDF3"),
        border = hex("D0D7E2"),
        line = hex("DFE3EB"),
        selected_tab = hex("D5E5FA"),
        text = hex("1C1C1E"),
        heading_text = hex("121216"),
        brand_text = hex("17181B"),
        profile_text = hex("1C1C1E"),
        profile_handle = hex("555D6D"),
        nav_text = hex("363B45"),
        selected_nav_text = hex("0054B7"),
        muted = hex("515D70"),
        description = hex("626A78"),
        search_placeholder = hex("606878"),
        search_icon = hex("525D70"),
        switch_on = hex("34C759"),
        switch_off = hex("C8CDD6"),
        knob_off = hex("FFFFFF"),
        checkbox_off = hex("D9DFE9"),
        slider_track = hex("C4CBD6"),
        slider_fill = hex("007AFF"),
        slider_thumb = hex("FFFFFF"),
        slider_value = hex("465166"),
        accent = hex("006FE8"),
        on_accent = hex("FFFFFF"),
        shadow = hex("8594AC"),
        control_divider = hex("BCC6D4"),
        list_hover = hex("0054B7"),
        confirm_text = hex("AD2121"),
        logo_material = Enum.Material.SmoothPlastic,
    },
}

local theme_names = {"Raycast Dark", "ChatGPT Dark", "ChatGPT Light", "VS Code Dark", "VS Code Light", "IpadOS"}
local active_theme = "IpadOS"
local ipad = {styles = {}}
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
    local was_ipad = active_theme == "IpadOS"
    active_theme, colors = name, next_colors
    library:update_theme("accent", colors.accent)
    refresh_palette()
    if was_ipad or name == "IpadOS" then
        for _, render in pairs(ipad.styles) do
            render(name == "IpadOS")
        end
    end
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
    makefolder(library.directory .. path)
end

local flags = library.flags 
local config_flags = library.config_flags
local notifications = library.notifications 
local toggle_preferences = {}
local section_scopes = setmetatable({}, {__mode = "k"})
local control_order = setmetatable({}, {__mode = "k"})
local menu_screens = setmetatable({}, {__mode = "k"})
local window_inputs = setmetatable({}, {__mode = "k"})
local paused_layouts = setmetatable({}, {__mode = "k"})
local menu_corner_radius = 13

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
    end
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

    function library:apply_acrylic(frame, transparency)
        return
    end

    function library:resizify(frame) 
        local screen = menu_screens[frame]
        local input_state = window_inputs[frame]
        local target = uis.TouchEnabled and 34 or 23
        local handle_inset, icon_inset, icon_size = 2, 1, 17
        local visual_inset = icon_inset + 2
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
        local center = handle_inset + icon_inset + icon_size - menu_corner_radius
        local radius = menu_corner_radius - 4
        -- Use the window corner's arc and move the finished glyph inward.
        local tangent = math.round(radius * 4 / 3 * (math.sqrt(2) - 1))
        local start_point, end_point = dim_offset(center, center + radius), dim_offset(center + radius, center)
        path:SetControlPoints({
            Path2DControlPoint.new(start_point, dim2(), dim_offset(tangent, 0)),
            Path2DControlPoint.new(end_point, dim_offset(0, tangent), dim2()),
        })
        for _, point in ipairs({start_point, end_point}) do
            local cap = library:create("Frame", {
                Parent = arc, Name = "RoundEnd", AnchorPoint = vec2(0.5, 0.5),
                Position = point, Size = dim_offset(3, 3),
                BackgroundColor3 = palette.muted, BorderSizePixel = 0,
            })
            library:create("UICorner", {Parent = cap, CornerRadius = dim(1, 0)})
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

                local compact_resize = uis.TouchEnabled or (screen and active_theme == "IpadOS")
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
            position = position:Lerp(target, 1 - math.exp(-dt * 18))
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
        
        local list = {}
        local game_config_path = library.directory .. "/configs/" .. library.game_id
        
        if not isfolder(game_config_path) then
            makefolder(game_config_path)
        end
        
        for idx, file in listfiles(game_config_path) do
            local name = file:match("([^/\\]+)%.cfg$") or file:match("([^/\\]+)$")
            if name and name ~= "" and not name:find("autoload") then
                list[#list + 1] = name
            end
        end

        config_holder.refresh_options(list)
        config_holder.set(flags.config_name_text)

        local items = config_holder.items
        if #list == 0 then
            config_holder.set_visible(false)
            config_holder.open = false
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

    function library:load_config(config_json) 
        local success, config = pcall(function() return http_service:JSONDecode(config_json) end)
        if not success then
            warn("The config file format is incorrect.")
            return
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
        local config_name = library:get_auto_load_config()
        
        if config_name then
            local config_path = library.directory .. "/configs/" .. library.game_id .. "/" .. config_name .. ".cfg"
            
            if isfile(config_path) then
                task.wait(1)
                library:load_config(readfile(config_path))
                notifications:create_notification({
                    name = "Auto Load", 
                    info = "Loaded config:\n" .. config_name
                })
            else
                notifications:create_notification({
                    name = "Auto Load Error", 
                    info = "Config not found:\n" .. config_name
                })
            end
        end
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

    local active_dropdown
    function library:close_element(new_path)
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
    local sidebar_width = 174
    local header_height = 58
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
        local entrances = page_entrances[page]
        holder.GroupTransparency = 0.38
        page.Position = dim_offset(0, 9)
        motion(holder, {GroupTransparency = 0}, 0.24)
        motion(page, {Position = dim2()}, 0.24)
        for root, play in pairs(entrances) do
            if visible_in(root, page) then play() end
        end
    end

    local reveal_open = TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local reveal_close = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    local dropdown_close = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)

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
            if not animate then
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

    local control_corner_radius = 12

    local function round_panel(parent, radius, stroke, stroke_transparency)
        library:create("UICorner", {Parent = parent, CornerRadius = dim(0, radius)})
        if stroke then
            library:create("UIStroke", {
                Parent = parent, Color = stroke, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Transparency = stroke_transparency or 0,
            })
        end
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

    local function modal_shadow(panel)
        local opacity = 0.20
        local shadow = ipad.shadow(panel, 8, 3, opacity)
        if not shadow then return end
        set_ui_property(shadow, "Color", palette.shadow)

        -- Dropdowns fade with their parent. Settings animates the panel itself.
        if panel:IsA("CanvasGroup") then
            local function sync_fade()
                shadow.Transparency = 1 - opacity * (1 - panel.GroupTransparency)
            end
            panel:GetPropertyChangedSignal("GroupTransparency"):Connect(sync_fade)
            sync_fade()
        end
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

    -- During the UIBlur Studio beta the player can create a blur without rendering it.
    -- Approximate the backdrop with a small, bilinearly scaled grid of surface colors.
    local function surface_frost(frame, modal)
        local screen = modal and modal.Parent or menu_screens[frame]
        local size = modal and vec2(9, 6) or vec2(10, 6)
        local image
        local layer = Instance.new("ImageLabel")
        local ok = pcall(function()
            image = game:GetService("AssetService"):CreateEditableImage({Size = size})
            assert(image)
            layer.ImageContent = Content.fromObject(image)
        end)
        if not ok then
            if image then image:Destroy() end
            layer:Destroy()
            return
        end

        layer.Name = modal and "ModalFrost" or "WindowFrost"
        layer.Size = dim2(1, 0, 1, 0)
        layer.ZIndex = 0
        layer.BackgroundTransparency = 1
        layer.ImageTransparency = 0.035
        layer.Visible = false
        round_panel(layer, frame:FindFirstChildOfClass("UICorner").CornerRadius.Offset)
        layer.Destroying:Once(function() image:Destroy() end)
        layer.Parent = frame

        local pixels = buffer.create(size.X * size.Y * 4)
        buffer.fill(pixels, 0, 255)
        local samples = table.create(size.X * size.Y)
        local sky = hex("98C6F0")
        local function paint(cam, position, bounds)
            local step = bounds / size
            local inset = modal and gui_service:GetGuiInset()
            for y = 0, size.Y - 1 do
                for x = 0, size.X - 1 do
                    local px, py = position.X + (x + 0.5) * step.X, position.Y + (y + 0.5) * step.Y
                    local index = y * size.X + x + 1
                    if modal then
                        local ui = modal_tint(screen, modal, px + inset.X, py + inset.Y)
                        if ui then
                            samples[index] = ui
                            continue
                        end
                    end
                    local ray = cam:ScreenPointToRay(px, py)
                    local hit = ws:Raycast(ray.Origin, ray.Direction * 512)
                    local part = hit and hit.Instance
                    local tint = sky
                    if part and part:IsA("Terrain") then
                        tint = part:GetMaterialColor(hit.Material)
                    elseif part and part:IsA("BasePart") then
                        tint = part.Color:Lerp(sky, part.Transparency)
                    end
                    samples[index] = tint
                end
            end
            local base = frame.BackgroundColor3
            for i, tint in ipairs(samples) do
                local x = (i - 1) % size.X
                local left = x > 0 and samples[i - 1] or tint
                local right = x < size.X - 1 and samples[i + 1] or tint
                local vertical = (samples[i - size.X] or tint):Lerp(samples[i + size.X] or tint, 0.5)
                local average = left:Lerp(right, 0.5):Lerp(vertical, 0.5)
                local c = tint:Lerp(average, 0.65):Lerp(base, modal and 0.55 or 0.65)
                local offset = (i - 1) * 4
                buffer.writeu8(pixels, offset, math.round(c.R * 255))
                buffer.writeu8(pixels, offset + 1, math.round(c.G * 255))
                buffer.writeu8(pixels, offset + 2, math.round(c.B * 255))
            end
            image:WritePixelsBuffer(Vector2.zero, size, pixels)
            layer.Visible = true
        end

        -- Limit sampling cost on low graphics settings. Modals also sample UI
        -- controls, which are not part of the camera's glass pass.
        local period = modal and 1 / 30 or 1 / 60
        local lastCamera, lastPosition, lastSize, lastFov, lastViewport, nextRefresh
        local function update()
            if not layer.Parent or not frame.Parent or not screen.Parent then return end
            local cam = ws.CurrentCamera
            if cam and screen.Enabled and frame.Visible and frame.Interactable and not paused_layouts[screen] then
                local position, bounds = frame.AbsolutePosition, frame.AbsoluteSize
                if cam.CFrame ~= lastCamera or position ~= lastPosition or bounds ~= lastSize
                    or cam.FieldOfView ~= lastFov or cam.ViewportSize ~= lastViewport or os.clock() >= nextRefresh then
                    if not pcall(paint, cam, position, bounds) then
                        layer:Destroy()
                        frame.BackgroundTransparency = 0.06
                        return
                    end
                    lastCamera, lastPosition, lastSize = cam.CFrame, position, bounds
                    lastFov, lastViewport, nextRefresh = cam.FieldOfView, cam.ViewportSize, os.clock() + (modal and 0.1 or 1 / 30)
                end
            end
            task.delay(screen.Enabled and period or 0.1, update)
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
                if style.shadow then shadow = ipad.shadow(object, unpack(style.shadow)) end
                if style.thumb then
                    stroke = library:create("UIStroke", {
                        Parent = object, Color = hex("8292AA"), Transparency = shadow and 0.63 or 0.22,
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
            if style.frost and not (blur and run:IsStudio()) then
                if enabled and not frost then
                    frost = surface_frost(object, style.modal)
                    if not frost then object.BackgroundTransparency = 0.06 end
                elseif not enabled and frost then
                    frost:Destroy()
                    frost = nil
                end
            end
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

    local function create_search_icon(parent, compact)
        local icon = library:create("Frame", {
            Parent = parent, Name = "SearchIcon", BackgroundTransparency = 1,
            AnchorPoint = vec2(0, 0.5), Size = compact and dim_offset(12, 12) or dim_offset(18, 18),
            Position = dim2(0, compact and 8 or 12, 0.5, 0),
        })
        local lens_size = compact and 8 or 12
        local lens = library:create("Frame", {
            Parent = icon, Name = "Lens", BackgroundTransparency = 1,
            Position = compact and dim_offset(1, 1) or dim2(1 / 12, 0, 1 / 12, 0),
            Size = dim_offset(lens_size, lens_size),
        })
        round_panel(lens, 7)
        library:create("UIStroke", {
            Parent = lens, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = palette.search_icon, Thickness = compact and 1 or 1.5,
        })
        local handle = library:create("Frame", {
            Parent = icon, Name = "Handle", BackgroundColor3 = palette.search_icon, BorderSizePixel = 0,
            AnchorPoint = vec2(0.5, 0.5), Position = compact and dim_offset(9, 9) or dim_offset(14, 14),
            Size = compact and dim_offset(5, 1) or dim_offset(7, 2), Rotation = 45,
        })
        round_panel(handle, 2)
    end

    local function create_bell(parent, position, tint)
        local icon = library:create("Frame", {
            Parent = parent, Name = "Bell", Position = position, AnchorPoint = vec2(0.5, 0.5),
            Size = dim_offset(16, 16), BackgroundTransparency = 1, ZIndex = parent.ZIndex + 1,
        })
        local pieces = {
            {name = "Body", x = 3, y = 2, width = 10, height = 10, radius = 5},
            {name = "Rim", x = 2, y = 10, width = 12, height = 2, radius = 1},
            {name = "Clapper", x = 6, y = 13, width = 4, height = 2, radius = 1},
        }
        for _, piece in ipairs(pieces) do
            local part = library:create("Frame", {
                Parent = icon, Name = piece.name, Position = dim_offset(piece.x, piece.y),
                Size = dim_offset(piece.width, piece.height), BackgroundColor3 = tint,
                BorderSizePixel = 0, ZIndex = icon.ZIndex,
            })
            round_panel(part, piece.radius)
        end
        return icon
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
            clamp(origin.X + (align_right and anchor.AbsoluteSize.X - width or 0), 0, max(0, bounds.X - width)),
            clamp(y, 0, max(0, bounds.Y - height))
        )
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
        local phase = 0
        local function update()
            logo_camera.CFrame = CFrame.lookAt(center + vec3(math.cos(phase) * orbit_radius, 0, math.sin(phase) * orbit_radius), center)
        end
        update()
        library:connection(run.RenderStepped, function(dt)
            if screen.Enabled then
                phase += dt
                update()
            end
        end)
    end

    local function pointer_inside(object, point)
        local top = object.AbsolutePosition
        local size = object.AbsoluteSize
        return point.X >= top.X and point.X <= top.X + size.X
            and point.Y >= top.Y and point.Y <= top.Y + size.Y
    end

    local function create_window_controls(parent)
        local touch = uis.TouchEnabled
        local reserved_width = touch and 104 or 84
        local open_width = reserved_width - 8
        local idle_height, open_height = touch and 26 or 22, math.round(open_width * 289 / 696)
        local idle_width = math.round(idle_height * 102 / 54)
        local idle_diameter, open_diameter = math.round(idle_height * 16 / 54), math.round(open_width * 156 / 696)
        local idle_spacing, open_spacing = 0.238, 0.302
        local idle_hit_size, open_hit_size = 9, touch and 26 or 18
        local actions = {
            {"Close", rgb(218, 87, 77), rgb(255, 38, 43), rgb(102, 20, 13)},
            {"Minimize", rgb(230, 170, 49), rgb(255, 184, 1), rgb(104, 55, 2)},
            {"Maximize", rgb(80, 174, 69), rgb(13, 193, 61), rgb(4, 82, 20)},
        }
        local glass_colors = {
            {idle = hex("EF5B51"), face = hex("FF0F16"), glyph = hex("550500")},
            {idle = hex("F3B83B"), face = hex("FAB805"), glyph = hex("5D2300")},
            {idle = hex("57BC50"), face = hex("09B63A"), glyph = hex("0C5D08")},
        }
        local pill = library:create("TextButton", {
            Parent = parent, Name = "WindowControls", Text = "", AutoButtonColor = false, ZIndex = 4,
            AnchorPoint = vec2(1, 0.5), Size = dim_offset(idle_width, idle_height), BorderSizePixel = 0,
            BackgroundColor3 = palette.heading_text, BackgroundTransparency = 0.87,
        })
        round_panel(pill, 99)
        local rim = library:create("UIStroke", {
            Parent = pill, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = palette.heading_text, Transparency = 0.77,
        })

        local glass, expanded, version = false, false, 0
        local hover, held, consumed
        local glass_width = touch and 104 or 96
        local transitions = {}
        local function set_expanded(value, reset)
            if expanded == value and not reset then return end
            expanded = value
            version += 1
            if hover then motion(hover, {BackgroundTransparency = 1}, 0.09) end
            local width = glass and glass_width or open_width
            local height = glass and math.round(width * 0.415) or open_height
            local duration = glass and (value and 0.38 or 0.27) or 0.19
            local function transition(object, props, seconds)
                if transitions[object] then transitions[object]:Cancel() end
                if reset then
                    for property, target in pairs(props) do object[property] = target end
                else
                    local info = TweenInfo.new(seconds or duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                    transitions[object] = tween_service:Create(object, info, props)
                    transitions[object]:Play()
                end
            end
            transition(pill, {Size = value and dim_offset(width, height) or dim_offset(idle_width, idle_height)})
            for index, action in ipairs(actions) do
                local diameter = value and math.round(width * 156 / 696) or idle_diameter
                local hit_size = value and (glass and floor(width * 0.30) or open_hit_size) or idle_hit_size
                local center_x = 0.5 + (index - 2) * (value and open_spacing or idle_spacing)
                transition(action.button, {
                    Size = dim_offset(hit_size, hit_size),
                    Position = dim2(center_x, 0, 0.5, 0),
                })
                local tint = glass_colors[index]
                transition(action.face, {
                    Size = dim_offset(diameter, diameter),
                    BackgroundColor3 = glass and (value and tint.face or tint.idle) or (value and action[3] or action[2]),
                })
                if action.bloom and (glass or reset) then
                    transition(action.bloom, {Transparency = value and 0.62 or 0.94})
                end
                for _, stroke in ipairs(action.glyph) do
                    if reset then stroke.BackgroundColor3 = glass and tint.glyph or action[4] end
                    transition(stroke, {BackgroundTransparency = value and 0 or 1}, glass and 0.24 or 0.16)
                end
            end
            if reset then table.clear(transitions) end
            if value then
                local current = version
                task.delay(3, function()
                    if pill.Parent and version == current and not actions.menu_open then set_expanded(false) end
                end)
            end
        end

        local function begin_hold(input)
            if not glass or held or (input.UserInputType ~= Enum.UserInputType.Touch
                and input.UserInputType ~= Enum.UserInputType.MouseButton1) then return end
            held, consumed = input, nil
            local start = input.Position
            task.delay(0.48, function()
                if held ~= input or not glass or not pill.Parent or not parent.Interactable
                    or (input.Position - start).Magnitude > 12 then return end
                consumed = input
                actions.show_menu()
            end)
        end

        for index, action in ipairs(actions) do
            local button = library:create("TextButton", {
                Parent = pill, Name = action[1], Text = "", AutoButtonColor = false, BorderSizePixel = 0,
                AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5 + (index - 2) * idle_spacing, 0, 0.5, 0),
                Size = dim_offset(idle_hit_size, idle_hit_size), BackgroundTransparency = 1,
            })
            local face = library:create("Frame", {
                Parent = button, Name = "Face", BorderSizePixel = 0,
                AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0),
                Size = dim_offset(idle_diameter, idle_diameter), BackgroundColor3 = action[2],
            })
            round_panel(face, 99)
            action.button, action.face, action.glyph = button, face, {}
            local glyph_center_x = 0.5 + (index == 3 and -0.5 or 0.5) / open_diameter
            local glyph_center_y = 0.5 + (index == 3 and 0.6 or 0.5) / open_diameter
            local function mark(x, y, width, height, angle, radius)
                local stroke = library:create("Frame", {
                    Parent = face, BackgroundColor3 = action[4], BackgroundTransparency = 1,
                    BorderSizePixel = 0, Size = dim2(width, 0, height, 0), Rotation = angle,
                    AnchorPoint = vec2(0.5, 0.5), Position = dim2(glyph_center_x + x, 0, glyph_center_y + y, 0),
                })
                library:create("UICorner", {Parent = stroke, CornerRadius = dim(radius or 0.5, 0)})
                insert(action.glyph, stroke)
                return stroke
            end
            if index == 1 then
                mark(0, 0, 0.5, 0.09, 45)
                mark(0, 0, 0.5, 0.09, -45)
            elseif index == 2 then
                mark(0, 0, 0.4, 0.09, 0)
            else
                for _, side in ipairs({-1, 1}) do
                    local triangle = mark(side * 0.064, side * 0.064, 0.3, 0.3, side == -1 and 0 or 180, 0.21)
                    library:create("UIGradient", {
                        Parent = triangle, Rotation = 45,
                        Transparency = numseq({numkey(0, 0), numkey(0.48, 0), numkey(0.52, 1), numkey(1, 1)}),
                    })
                end
            end
            button.InputBegan:Connect(begin_hold)
            button.MouseEnter:Connect(function()
                if glass and expanded and hover then
                    motion(hover, {Position = dim2(0.5 + (index - 2) * open_spacing, 0, 0.5, 0),
                        BackgroundTransparency = 0.89}, 0.13)
                end
            end)
            button.Activated:Connect(function(input)
                if actions.menu_open or (consumed and input == consumed) then return end
                if expanded then
                    set_expanded(false)
                    if action.run then action.run() end
                else
                    set_expanded(true)
                end
            end)
        end

        pill.InputBegan:Connect(begin_hold)
        pill.MouseLeave:Connect(function()
            if held and held.UserInputType == Enum.UserInputType.MouseButton1 then held = nil end
            if hover then motion(hover, {BackgroundTransparency = 1}, 0.14) end
        end)
        library:connection(uis.InputChanged, function(input)
            if held and held.UserInputType == Enum.UserInputType.MouseButton1
                and input.UserInputType == Enum.UserInputType.MouseMovement
                and (input.Position - held.Position).Magnitude > 12 then
                held = nil
            end
        end)
        library:connection(uis.InputEnded, function(input)
            if input == held or (held and input.UserInputType == Enum.UserInputType.MouseButton1
                and held.UserInputType == input.UserInputType) then held = nil end
        end)
        library:connection(uis.WindowFocusReleased, function()
            held = nil
            if actions.menu_open then library:close_element() end
        end)
        pill.Activated:Connect(function(input)
            if actions.menu_open or (consumed and input == consumed) then return end
            if not expanded then set_expanded(true) end
        end)
        library:connection(uis.InputBegan, function(input)
            local kind = input.UserInputType
            if actions.menu_open then
                if input.KeyCode == Enum.KeyCode.Escape then library:close_element() end
                return
            end
            if expanded and ((kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch)
                and not pointer_inside(pill, input.Position) or kind == Enum.UserInputType.Keyboard) then
                set_expanded(false)
            end
        end)
        local blur, shade, reflection, edge
        ipad.bind(pill, function(enabled)
            glass, held, consumed = enabled, nil, nil
            if enabled and not hover then
                blur = ipad.blur(pill, "Heavy")
                shade = ipad.shadow(pill, 8, 3, 0.19, hex("42638A"))
                reflection = library:create("UIGradient", {
                    Parent = pill, Rotation = 68, Color = rgbseq({
                        rgbkey(0, hex("C4DBFF")), rgbkey(0.30, hex("FFFFFF")),
                        rgbkey(0.70, hex("FAFCFF")), rgbkey(1, hex("D5F0FF")),
                    }),
                })
                edge = library:create("UIGradient", {
                    Parent = rim, Rotation = 78, Color = rgbseq({
                        rgbkey(0, hex("B5D5FF")), rgbkey(0.42, hex("FFFFFF")),
                        rgbkey(0.83, hex("FFFFFF")), rgbkey(1, hex("C0E6FF")),
                    }),
                })
                hover = library:create("Frame", {
                    Parent = pill, Name = "Highlight", BackgroundColor3 = hex("23354A"),
                    BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 0,
                    AnchorPoint = vec2(0.5, 0.5), Position = dim2(0.5, 0, 0.5, 0), Size = dim2(0.31, 0, 0.8, 0),
                })
                round_panel(hover, 99)
                for index, action in ipairs(actions) do
                    action.bloom = ipad.shadow(action.face, 6, 3, 0.06, glass_colors[index].face)
                end
            end
            if blur then blur.Enabled = enabled end
            if shade then shade.Enabled = enabled end
            if hover then reflection.Enabled, edge.Enabled, hover.Visible = enabled, enabled, enabled end
            for _, action in ipairs(actions) do
                if action.bloom then action.bloom.Enabled = enabled end
            end
            set_ui_property(pill, "BackgroundColor3", enabled and hex("FFFFFF") or palette.heading_text)
            set_ui_property(rim, "Color", enabled and hex("FFFFFF") or palette.heading_text)
            rim.Transparency = enabled and 0.1 or 0.77
            pill.BackgroundTransparency = enabled and (blur and 0.46 or 0.18) or 0.87
            set_expanded(false, true)
        end)
        return pill, actions, set_expanded, reserved_width, glass_width + 8
    end

    -- Only arrange this window. Keep the same targets on small screens, dimming
    -- layouts that cannot fit a usable set of controls.
    function ipad.layout_menu(screen, pill, actions, expand, views)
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
        round_panel(panel, 19, hex("FFFFFF"), 0.18)
        ipad.surface(panel, {blur = "Heavy", alpha = 0.42, frost = true, modal = layer})
        ipad.shadow(panel, 14, 4, 0.24)
        local scale = library:create("UIScale", {Parent = panel})
        local tiles, labels = {}, {}
        local function label(text, y)
            labels[#labels+1] = library:create("TextLabel", {
                Parent = panel, BackgroundTransparency = 1, Text = text, FontFace = fonts.font,
                Position = dim_offset(15, y), Size = dim_offset(width - 30, 16), TextSize = 12,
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
                Parent = panel, Name = name, Text = "", TextSize = 14, TextColor3 = hex("17181B"),
                Position = dim_offset(x, y), Size = dim_offset(wide and 192 or 48, 42),
                BackgroundTransparency = 1, BackgroundColor3 = hex("7891AD"), AutoButtonColor = false,
                BorderSizePixel = 0, FontFace = fonts.small,
            })
            round_panel(button, 13)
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
        round_panel(bar, 20, hex("FFFFFF"), 0.12)
        ipad.surface(bar, {blur = "Heavy", alpha = 0.42, frost = true, modal = layer})
        ipad.shadow(bar, 8, 2, 0.18)
        local indicator = library:create("Frame", {
            Parent = bar, Name = "Highlight", BackgroundColor3 = hex("DCE6F3"), BorderSizePixel = 0,
            Position = dim_offset(4, 4), Size = dim_offset(104, 32),
        })
        round_panel(indicator, 16)
        local list = library:create("ScrollingFrame", {
            Parent = panel, Name = "Views", BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = dim_offset(196, 139), Position = dim_offset(10, 10), ScrollBarThickness = 2,
            ScrollBarImageColor3 = hex("8892A4"), CanvasSize = dim2(), ScrollingDirection = Enum.ScrollingDirection.Y,
        })
        local function select_page(view)
            list.Visible = view
            for _, item in ipairs(labels) do item.Visible = not view end
            for name, item in pairs(tiles) do item.Visible = not view or name == "Navigation" end
            motion(indicator, {Position = dim_offset(view and 4 or 108, 4)}, 0.16)
            if not view then return end
            list:ClearAllChildren()
            local y = 0
            for _, tab in ipairs(views) do
                local source = tab.items.button
                if not source.Parent or not source.Visible then continue end
                local selected = source.BackgroundTransparency == 0
                local row = library:create("TextButton", {
                    Parent = list, Name = "Tab", Text = tab.items.name.Text, FontFace = fonts.small,
                    TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd,
                    TextColor3 = selected and hex("0054B7") or hex("1C1C1E"),
                    BackgroundColor3 = hex("D5E5FA"), BackgroundTransparency = selected and 0 or 1,
                    BorderSizePixel = 0, Size = dim_offset(190, 34), Position = dim_offset(2, y),
                })
                round_panel(row, 12)
                row.Activated:Connect(function()
                    library:close_element()
                    tab.open_tab()
                end)
                y += 36
            end
            list.CanvasSize = dim_offset(0, y)
            list.CanvasPosition = vec2()
        end
        for i, name in ipairs({"View", "Window"}) do
            local command = library:create("TextButton", {
                Parent = bar, Name = name, Text = name, FontFace = fonts.font, TextSize = 14,
                TextColor3 = hex("17181B"), BackgroundTransparency = 1, ZIndex = 2,
                Position = dim_offset(4 + (i-1) * 104, 0), Size = dim_offset(104, 40),
            })
            command.Activated:Connect(function() select_page(i == 1) end)
        end
        outside.Activated:Connect(function() if menu.open then library:close_element() end end)
        function menu.set_visible(show, from_edge)
            if show == menu.open then return end
            if show then library:close_element(menu) end
            menu.open, actions.menu_open = show, show
            bar.Visible = show and from_edge == true
            layer.Visible = show
            if not show then
                expand(false)
                return
            end
            select_page(bar.Visible)
            expand(not bar.Visible)
            local bounds = screen.AbsoluteSize
            local pos = pill.AbsolutePosition - screen.AbsolutePosition
            local extra = bar.Visible and 46 or 0
            local factor = min(1, max(0.1, (bounds.X-16)/width), max(0.1, (bounds.Y-16)/(height+extra)))
            local main = pill.Parent
            local anchor = main.AbsolutePosition - screen.AbsolutePosition
            local x = bar.Visible and anchor.X + (main.AbsoluteSize.X + width * factor)/2 or pos.X + pill.AbsoluteSize.X
            local y = bar.Visible and anchor.Y + 8 or pos.Y + pill.AbsoluteSize.Y / 2 + 28
            local right = clamp(x, width * factor + 8, max(width * factor + 8, bounds.X - 8))
            local top = clamp(y, 8, max(8, bounds.Y - (height+extra) * factor - 8)) + extra * factor
            panel.Position = dim_offset(right, top)
            for name, button in pairs(tiles) do
                local available, title = actions.can_arrange(name)
                button.Interactable = available
                button.Layout.UIStroke.Transparency = available and 0 or 0.72
                button.Layout.Fill.BackgroundTransparency = available and 0 or 0.72
                if title then button.Text, button.TextTransparency = title, available and 0 or 0.55 end
            end
            scale.Scale = factor * 0.82
            motion(scale, {Scale = factor}, 0.21)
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
        round_panel(bar, 99)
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
        ipad.surface(items.main, {blur = "Heavy", alpha = 0.42, frost = true, shadow = {18, 6, 0.22}})
        library:apply_acrylic(items.main)
        local visual_scale = library:create("UIScale", {Parent = items.main, Scale = 1})
        local pill, actions, expand_controls, normal_controls_width, glass_controls_width = create_window_controls(items.main)
        items.window_controls = pill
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
            if state.touch and (active_theme ~= "IpadOS" or point.Y > items.main.AbsolutePosition.Y + 45) then return false end
            if active_theme == "IpadOS" and pointer_inside(items.menu_edge, point) then return false end
            local resize = input_state.resize_handle
            return input_state.can_move() and not pointer_inside(pill, point)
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
        ipad.surface(items.side_frame, {blur = "Medium", alpha = 0.38})
        local sidebar_divider = library:create("Frame", {
            Parent = items.side_frame, Position = dim2(1, -1, 0, 0),
            Size = dim2(0, 1, 1, 0), BackgroundColor3 = palette.line, BorderSizePixel = 0,
        })

        items.title = library:create("ViewportFrame", {
            Parent = items.side_frame, Name = "Logo",
            BackgroundTransparency = 1, Ambient = rgb(180, 180, 180), LightDirection = vec3(-1, -2, -1),
        })
        items.title_label = library:create("TextLabel", {
            Parent = items.side_frame, Name = "Title", FontFace = fonts.font,
            Text = "AntiLua", TextColor3 = palette.brand_text,
            TextSize = 19, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, BackgroundTransparency = 1,
        })
        local logo_size, logo_gap = 35, 6
        -- Align the visible artwork and lettering using their inset from the frame edges.
        local logo_left_space, title_right_space = 13, 2
        local brand_label = items.title_label
        local brand_text_size = measure_text(brand_label.Text, brand_label.FontFace, brand_label.TextSize, 200)
            or text_service:GetTextSize(brand_label.Text, brand_label.TextSize, Enum.Font.GothamBold, vec2(200, 40))
        local brand_text_width = math.ceil(brand_text_size.X)
        local compact_profile_width = 113

        items.button_holder = library:create("ScrollingFrame", {
            Parent = items.side_frame, Name = "Tabs", BackgroundTransparency = 1,
            Position = dim2(0, 0, 0, header_height + 5), Size = dim2(1, -1, 1, -145),
            BorderSizePixel = 0, CanvasSize = dim2(), ScrollBarThickness = 2,
            ScrollBarImageColor3 = palette.line, AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
        })
        cfg.button_holder = items.button_holder
        local nav_layout = library:create("UIListLayout", {
            Parent = items.button_holder, Padding = dim(0, 6), SortOrder = Enum.SortOrder.LayoutOrder,
        })
        library:create("UIPadding", {
            Parent = items.button_holder, PaddingLeft = dim(0, 10), PaddingRight = dim(0, 10),
        })

        items.profile = library:create("Frame", {
            Parent = items.side_frame, Name = "Profile", AnchorPoint = vec2(0, 1),
            Position = dim2(0, 10, 1, -12), Size = dim2(1, -21, 0, 55),
            BorderSizePixel = 0, BackgroundColor3 = palette.surface,
        })
        round_panel(items.profile, 9)
        ipad.surface(items.profile, {radius = 15, shadow = {5, 2, 0.07}})
        items.ProfileImage = library:create("ImageLabel", {
            Parent = items.profile, Name = "Avatar", Position = dim2(0, 9, 0, 10),
            Size = dim2(0, 35, 0, 35), BorderSizePixel = 0, BackgroundColor3 = palette.line,
            Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(lp.UserId),
        })
        round_panel(items.ProfileImage, 8)
        for index, value in ipairs({lp.DisplayName, "@" .. lp.Name}) do
            library:create("TextLabel", {
                Name = index == 1 and "DisplayName" or "Username",
                Parent = items.profile, BackgroundTransparency = 1, FontFace = index == 1 and fonts.font or fonts.small,
                Text = value, TextSize = index == 1 and 13 or 11, TextColor3 = index == 1 and palette.profile_text or palette.profile_handle,
                Position = dim2(0, 53, 0, 7 + (index - 1) * 19), Size = dim2(1, -61, 0, 21),
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            })
        end

        items.multi_holder = library:create("Frame", {
            Parent = items.main, Name = "SubTabs", BackgroundTransparency = 1,
            Position = dim2(0, sidebar_width + 13, 0, 0),
            Size = dim2(0.57, -(sidebar_width + 26) * 0.57, 0, header_height),
        })
        cfg.multi_holder = items.multi_holder

        local search_box = library:create("Frame", {
            Parent = items.main, Name = "SearchBox", BackgroundColor3 = palette.raised,
            BorderSizePixel = 0, AnchorPoint = vec2(1, 0), Position = dim2(1, -15, 0, 12),
            Size = dim2(0.43, -(sidebar_width + 26) * 0.43, 0, 35),
        })
        round_panel(search_box, 9, palette.border, 1)
        ipad.surface(search_box, {radius = 20, shadow = {5, 2, 0.09}})
        create_search_icon(search_box, false)
        items.search = library:create("TextBox", {
            Parent = search_box, Name = "Search", FontFace = fonts.small,
            BackgroundTransparency = 1, Text = "", PlaceholderText = "Search functions",
            PlaceholderColor3 = palette.search_placeholder, TextColor3 = palette.text, ClearTextOnFocus = false,
            TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
            Position = dim2(0, 39, 0, 0), Size = dim2(1, -48, 1, 0),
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
                Text = game_info, TextColor3 = palette.muted, TextSize = 11, Size = dim2(1, 0, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
            })
        end

        items.content = library:create("Frame", {
            Parent = items.main, Name = "Content", BackgroundTransparency = 1, BorderSizePixel = 0,
        })
        local controls_right_inset, controls_gap = 14, 11
        local function position_profile()
            items.profile.Position = dim2(1, -controls_right_inset - pill.Size.X.Offset - controls_gap, 0, 5)
        end
        local function position_search(compact, navigation_height)
            local reserve = compact and 0 or pill.Size.X.Offset
            local right_inset = compact and 15 or controls_right_inset + controls_gap
            search_box.Position = dim2(1, -right_inset - reserve, 0, navigation_height + (compact and 6 or 12))
        end

        library:connection(pill:GetPropertyChangedSignal("Size"), function()
            if state.compact then position_profile() else position_search(false, 0) end
        end)

        local function layout()
            local bounds, size_spec = screen.AbsoluteSize, items.main.Size
            local size = vec2(bounds.X * size_spec.X.Scale + size_spec.X.Offset, bounds.Y * size_spec.Y.Scale + size_spec.Y.Offset)
            local glass = active_theme == "IpadOS"
            local controls_width = glass and glass_controls_width or normal_controls_width
            local compact = size.X < 515 or (state.touch and size.Y < 360)
                or (glass and (size.X < 620 or state.tab_bar == true))
            local navigation_width = compact and 0 or (state.touch and size.X < 800 and 150 or sidebar_width)
            local navigation_height = compact and 92 or 0
            local top = navigation_height + (compact and 48 or header_height)
            local footer = items.info and 25 or 8

            items.side_frame.Size = compact and dim2(1, 0, 0, navigation_height) or dim2(0, navigation_width, 1, 0)
            -- Only round corners on the window perimeter, including in top tab bar mode.
            if state.compact ~= compact then
                sidebar_corner.TopRightRadius = compact and outer_radius or square
                sidebar_corner.BottomLeftRadius = compact and square or outer_radius
            end
            sidebar_divider.Position = compact and dim2(0, 0, 1, -1) or dim2(1, -1, 0, 0)
            sidebar_divider.Size = compact and dim2(1, 0, 0, 1) or dim2(0, 1, 1, 0)
            local brand_left, label_left, label_width, profile_width
            if compact then
                -- Line up the logo and title with the first tab's icon and text.
                brand_left, label_left = 12, 48
                local room = size.X - controls_right_inset - controls_gap - controls_width - label_left
                profile_width = clamp(floor(room - brand_text_width), 68, compact_profile_width)
                label_width = min(brand_text_width, max(0, room - profile_width))
            else
                label_width = min(brand_text_width, max(0, navigation_width - logo_size - logo_gap - 12))
                brand_left = max(0, (navigation_width - logo_size - logo_gap - label_width - logo_left_space + title_right_space) / 2)
                label_left = brand_left + logo_size + logo_gap
            end
            local brand_top = compact and 5 or 10
            items.title.Position = dim_offset(brand_left, brand_top)
            items.title.Size = dim_offset(logo_size, logo_size)
            brand_label.Position = dim_offset(label_left, brand_top)
            brand_label.Size = dim_offset(label_width, logo_size)

            items.button_holder.Position = dim_offset(0, compact and 45 or header_height + 5)
            items.button_holder.Size = compact and dim2(1, 0, 0, 44) or dim2(1, -1, 1, -145)
            items.button_holder.ScrollingDirection = compact and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
            items.button_holder.AutomaticCanvasSize = compact and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
            nav_layout.FillDirection = compact and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical

            items.profile.AnchorPoint = compact and vec2(1, 0) or vec2(0, 1)
            if compact then position_profile() else items.profile.Position = dim2(0, 10, 1, -12) end
            items.profile.Size = compact and dim_offset(profile_width, 36) or dim2(1, -21, 0, 55)
            items.ProfileImage.Position = compact and dim_offset(5, 5) or dim_offset(9, 10)
            items.ProfileImage.Size = compact and dim_offset(26, 26) or dim_offset(35, 35)
            for _, label in ipairs(items.profile:GetChildren()) do
                if label:IsA("TextLabel") then
                    local handle = label.Name == "Username"
                    label.Position = dim_offset(compact and 36 or 53, compact and (handle and 17 or 2) or (handle and 26 or 7))
                    label.Size = dim2(1, compact and -41 or -61, 0, compact and 17 or 21)
                end
            end

            local search_share = compact and 0.54 or 0.43
            local controls_reserve = compact and 0 or controls_width
            local split_width = navigation_width + 26 + controls_reserve
            items.multi_holder.Position = dim_offset(navigation_width + 13, navigation_height)
            local subtab_gap = compact and 0 or 13
            items.multi_holder.Size = dim2(1 - search_share, -split_width * (1 - search_share) - subtab_gap, 0, compact and 48 or header_height)
            position_search(compact, navigation_height)
            search_box.Size = dim2(search_share, -split_width * search_share, 0, 35)
            pill.Position = dim2(1, -controls_right_inset, 0, compact and 23 or 29)
            items.content.Position = dim_offset(navigation_width + 9, top)
            items.content.Size = dim2(1, -navigation_width - 17, 1, -top - footer)
            if items.info then
                items.info.Position = dim2(0, navigation_width + 15, 1, -3)
                items.info.Size = dim2(1, -navigation_width - (state.touch and 61 or 50), 0, 20)
            end

            local single_column = compact and size.X < 580
            if state.compact ~= compact or state.single_column ~= single_column then
                state.compact, state.single_column = compact, single_column
                items.button_holder.CanvasPosition = vec2()
                for _, refresh in ipairs(state.pages) do refresh() end
                for _, refresh in ipairs(state.tabs) do refresh() end
            end
        end

        local function maximized_size()
            local bounds = screen.AbsoluteSize
            return dim_offset(max(1, bounds.X - 16), max(1, bounds.Y - 16))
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
            items.main.Size = maximized and maximized_size() or normal_size
            if shown and not moving then items.main.Position = center end
            layout()
            library:close_element()
        end

        state.tabs = {}
        library:connection(screen:GetPropertyChangedSignal("AbsoluteSize"), fit_window)
        library:connection(items.main:GetPropertyChangedSignal("Size"), layout)
        fit_window()
        ipad.bind(sidebar_corner, function()
            if actions.menu_open then library:close_element() end
            layout()
        end)
        task.spawn(load_logo, items.title, screen)

        library:connection(items.search:GetPropertyChangedSignal("Text"), function()
            library:close_element()
            refresh_search(cfg)
        end)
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
            expand_controls(false)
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

        actions[1].run = function() library:unload_menu() end
        actions[2].run = function() cfg.toggle_menu(false) end
        local function animate_geometry(size, position)
            items.resize_handle.Visible = not maximized
            geometry_target = {Size = size, Position = position}
            local animation = tween_service:Create(items.main, TweenInfo.new(0.29, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), geometry_target)
            geometry_tween = animation
            animation.Completed:Once(function()
                if geometry_tween == animation then geometry_tween = nil end
            end)
            animation:Play()
        end
        actions[3].run = function()
            if moving then return end
            stop_window_input()
            stop_geometry(true)
            library:close_element()
            if not maximized then
                normal_size, normal_position = items.main.Size, items.main.Position
            end
            maximized = not maximized
            animate_geometry(maximized and maximized_size() or normal_size, maximized and center or normal_position)
        end

        local layouts = {
            Left = {0.5, 1, 0, 0}, Right = {0.5, 1, 1, 0},
            Top = {1, 0.5, 0, 0}, Bottom = {1, 0.5, 0, 1},
            WideLeft = {2/3, 1, 0, 0}, WideRight = {2/3, 1, 1, 0},
        }
        local function tile_bounds(mode)
            local bounds, spec = screen.AbsoluteSize, layouts[mode]
            local w = floor((bounds.X - 8) * spec[1]) - 8
            local h = floor((bounds.Y - 8) * spec[2]) - 8
            local x = 8 + w/2 + spec[3] * (bounds.X - 16 - w)
            local y = 8 + h/2 + spec[4] * (bounds.Y - 16 - h)
            return w, h, x, y
        end
        function actions.can_arrange(mode)
            if mode == "Navigation" then
                local forced = items.main.AbsoluteSize.X < 620 or (state.touch and items.main.AbsoluteSize.Y < 360)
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
                actions[3].run()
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
            if not layout_menu then layout_menu = ipad.layout_menu(screen, pill, actions, expand_controls, state.views) end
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

    function library:tab(properties)
        local cfg = {
            name = properties.name or properties.Name or "visuals",
            icon = properties.icon or properties.Icon or "rbxassetid://101391159909398",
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
            AutoButtonColor = false, BackgroundColor3 = palette.selected_tab, BackgroundTransparency = 1,
            BorderSizePixel = 0, Size = dim2(1, 0, 0, 39),
        })
        round_panel(items.button, 13)
        ipad.surface(items.button, {radius = 24})

        items.icon = library:create("ImageLabel", {
            Parent = items.button, ImageColor3 = palette.muted, Image = cfg.icon,
            Position = dim2(0, 12, 0.5, -8), Size = dim_offset(16, 16), BackgroundTransparency = 1,
        })
        library:apply_theme(items.icon, "accent", "ImageColor3")

        items.name = library:create("TextLabel", {
            Parent = items.button, Text = cfg.name, FontFace = fonts.small, TextColor3 = palette.nav_text,
            Position = dim2(0, 38, 0, 0), Size = dim2(1, -45, 1, 0), BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, TextSize = 14,
        })
        local text_size = measure_text(cfg.name, items.name.FontFace, items.name.TextSize, 200)
            or text_service:GetTextSize(cfg.name, items.name.TextSize, Enum.Font.GothamMedium, vec2(200, 40))
        local function layout_button()
            items.button.Size = state.compact and dim_offset(clamp(text_size.X + 52, 84, 190), 42)
                or dim2(1, 0, 0, state.touch and 44 or 39)
        end
        insert(state.tabs, layout_button)
        layout_button()

        -- Extend the clip bounds around the shadow without moving the tab buttons.
        local selection_shadow
        items.multi_section_button_holder = library:create("ScrollingFrame", {
            Name = "SubTabButtons", Visible = false, BackgroundTransparency = 1, BorderSizePixel = 0,
            Position = dim2(0, -6, 0.5, -23), Size = dim2(1, 12, 0, 49), CanvasSize = dim2(),
            ScrollBarThickness = 0, AutomaticCanvasSize = Enum.AutomaticSize.X,
            ScrollingDirection = Enum.ScrollingDirection.X,
        })
        library:create("UIPadding", {
            Parent = items.multi_section_button_holder, PaddingTop = dim(0, 5),
            PaddingLeft = dim(0, 6), PaddingRight = dim(0, 6),
        })
        library:create("UIListLayout", {
            Parent = items.multi_section_button_holder, FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder, Padding = dim(0, 5),
        })

        for _, name in cfg.tabs do
            local data = setmetatable({items = {}}, library)
            local multi_items = data.items
            data.button = library:create("TextButton", {
                Parent = items.multi_section_button_holder, Name = name, Text = name, AutoButtonColor = false,
                FontFace = fonts.small, TextSize = 13, TextColor3 = palette.nav_text,
                BorderSizePixel = 0, BackgroundColor3 = palette.raised, BackgroundTransparency = 1,
                Size = dim2(0, 0, 0, 37), AutomaticSize = Enum.AutomaticSize.X,
            })
            round_panel(data.button, 12)
            ipad.surface(data.button, {radius = 20})
            library:create("UIPadding", {
                Parent = data.button, PaddingLeft = dim(0, 12), PaddingRight = dim(0, 12),
            })
            data.page = library:create("ScrollingFrame", {
                Name = "Page", Active = true, ClipsDescendants = true, Visible = false,
                Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
                CanvasSize = dim2(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 3,
                ScrollBarImageColor3 = palette.line, VerticalScrollBarInset = Enum.ScrollBarInset.Always,
                ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            })
            library:create("UIListLayout", {
                Parent = data.page, Padding = dim(0, 11), SortOrder = Enum.SortOrder.LayoutOrder,
            })
            library:create("UIPadding", {
                Parent = data.page, PaddingTop = dim(0, 6), PaddingBottom = dim(0, 8),
                PaddingLeft = dim(0, 6), PaddingRight = dim(0, 6),
            })

            data.text = data.button
            multi_items.button, multi_items.name, multi_items.tab = data.button, data.text, data.page
            page_windows[data.page] = state
            page_entrances[data.page] = {}
            data.parent = data:sub_tab({}).items.tab_parent

            function data.open_page()
                local previous = cfg.current_multi
                if previous == data then return end
                if previous then
                    set_ui_property(previous.text, "TextColor3", palette.nav_text)
                    previous.button.BackgroundTransparency = 1
                    previous.page.Visible = false
                    previous.page.Parent = library.cache
                end
                set_ui_property(data.text, "TextColor3", palette.selected_nav_text)
                data.button.BackgroundTransparency = 0
                if selection_shadow then selection_shadow.Parent = data.button end
                data.page.Parent = items.tab_holder
                data.page.Visible = true
                cfg.current_multi = data
                library:close_element()
                if items.tab_holder.Visible then
                    refresh_search(self)
                    play_page_entrance(items.tab_holder, data.page)
                end
            end
            data.button.Activated:Connect(data.open_page)
            insert(cfg.pages, data)
        end

        if cfg.pages[1] then cfg.pages[1].open_page() end
        ipad.bind(items.multi_section_button_holder, function(enabled)
            if enabled and not selection_shadow and cfg.current_multi then
                selection_shadow = ipad.shadow(cfg.current_multi.button, 5, 2, 0.14)
            end
            if selection_shadow then selection_shadow.Enabled = enabled end
        end)

        function cfg.open_tab()
            local previous = self.selected_tab
            if previous and previous[1] == items.button then return end
            if previous then
                previous[1].BackgroundTransparency = 1
                set_ui_property(previous[2], "ImageColor3", palette.muted)
                set_ui_property(previous[3], "TextColor3", palette.nav_text)
                previous[4].Visible = false
                previous[4].Parent = library.cache
                previous[5].Visible = false
                previous[5].Parent = library.cache
            end
            items.button.BackgroundTransparency = 0
            set_ui_property(items.icon, "ImageColor3", accent_color())
            set_ui_property(items.name, "TextColor3", palette.selected_nav_text)
            items.tab_holder.Parent = self.items.content
            items.tab_holder.Visible = true
            items.multi_section_button_holder.Parent = self.items.multi_holder
            items.multi_section_button_holder.Visible = true
            self.selected_tab = {
                items.button, items.icon, items.name, items.tab_holder, items.multi_section_button_holder,
            }
            library:close_element()
            refresh_search(self)
            if previous and cfg.current_multi then
                play_page_entrance(items.tab_holder, cfg.current_multi.page)
            end
        end
        items.button.Activated:Connect(cfg.open_tab)
        insert(state.views, cfg)
        if not self.selected_tab then cfg.open_tab() end
        return unpack(cfg.pages)
    end

    function library:seperator(properties)
        local cfg = {items = {}, name = properties.Name or properties.name or "General"}
        if cfg.name == 'Home' then return setmetatable(cfg, library) end
        local items = cfg.items do
            items[ "name" ] = library:create( "TextLabel" , {
                FontFace = fonts.font;
                TextColor3 = palette.muted;  -- NEW: text-dim
                BorderColor3 = rgb(0, 0, 0);
                Text = cfg.name;
                Parent = self.items[ "button_holder" ];
                Name = "\0";
                Size = dim2(1, 0, 0, 0);
                Position = dim2(0, 40, 0, 0);
                BackgroundTransparency = 1;
                TextXAlignment = Enum.TextXAlignment.Left;
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.XY;
                TextSize = 14;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            library:create( "UIPadding" , {
                Parent = items[ "name" ];
                PaddingRight = dim(0, 5);
                PaddingLeft = dim(0, 5)
            });
        end;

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
            AnchorPoint = vec2(0, 0.5), Position = dim2(0, 4, 0.5, 0), Size = dim2(1, -8, 0, 1),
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
        library:close_element()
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
        local lane_size = dim2(0.5, paired and -10 or -5.5, 0, 0)
        row.lanes[1].Size = row.page.single_column and dim2(1, 0, 0, 0) or lane_size
        row.lanes[2].Size = lane_size
        row.lanes[2].Visible = paired
        local vertical_gap = paired and 16 or 11
        for _, lane_layout in ipairs(row.lane_layouts) do
            lane_layout.Padding = dim(0, vertical_gap)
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
        layout.empty.Visible = layout.query ~= "" and count == 0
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
            Parent = cfg.items.column, Padding = dim(0, 11), SortOrder = Enum.SortOrder.LayoutOrder,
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
                    Parent = page, Name = "NoMatches", BackgroundTransparency = 1, Visible = false,
                    Size = dim2(1, 0, 0, 56), Text = "No matching functions", FontFace = fonts.small,
                    TextColor3 = palette.muted, TextSize = 13,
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
            Padding = dim(0, 20), SortOrder = Enum.SortOrder.LayoutOrder,
        })
        local row = {page = layout, frame = parent, cards = {}, lanes = {}, lane_layouts = {}}
        for i = 1, 2 do
            row.lanes[i] = library:create("Frame", {
                Parent = parent, Name = "SectionColumn" .. i,
                BackgroundTransparency = 1, LayoutOrder = i,
                Size = dim2(0.5, -5.5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0,
            })
            row.lane_layouts[i] = library:create("UIListLayout", {
                Parent = row.lanes[i], Padding = dim(0, 11), SortOrder = Enum.SortOrder.LayoutOrder,
            })
        end
        page_rows[parent] = row
        insert(layout.rows, row)
        size_lanes(row, 0)
        return setmetatable(cfg, library)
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
        local header = description and description ~= "" and 60 or 44
        local toolbar_height = uis.TouchEnabled and 44 or 38
        local switch_height = uis.TouchEnabled and 24 or 18
        local knob_size = switch_height - 6
        local content_inset = 13
        local heading_inset = content_inset + 5
        local closed_height = header + toolbar_height
        local custom_icon = properties.icon or properties.Icon
        local card = {items = items, expanded = not not cfg.default, settings = {}}
        local scope = {enabled = not cfg.fading_toggle or not not cfg.default, toggles = {}, settings = card.settings}
        local alerts_enabled = false

        items.outline = library:create("Frame", {
            Parent = row and row.lanes[1] or self.items.column, Name = "Section",
            Size = dim2(1, 0, 0, closed_height), BorderSizePixel = 0, BackgroundColor3 = palette.card,
        })
        round_panel(items.outline, 10, palette.border, 1)
        ipad.surface(items.outline, {radius = 16, shadow = {6, 2, 0.09}})
        items.inline = library:create("Frame", {
            Parent = items.outline, Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1,
        })

        items.button = library:create("TextButton", {
            Parent = items.inline, Name = "Disclosure", Text = "", AutoButtonColor = false,
            BackgroundTransparency = 1, Size = dim2(1, 0, 0, closed_height),
        })
        items.section_title = library:create("TextLabel", {
            Parent = items.button, Name = "Title", Text = cfg.name, FontFace = fonts.font,
            BackgroundTransparency = 1, TextColor3 = palette.heading_text, TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            Position = dim_offset(heading_inset, 7), Size = dim2(1, -heading_inset - content_inset, 0, 30),
        })
        if header == 60 then
            items.description = library:create("TextLabel", {
                Parent = items.button, Name = "Description", Text = description, FontFace = fonts.small,
                BackgroundTransparency = 1, TextColor3 = palette.description, TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                Position = dim_offset(heading_inset, 35), Size = dim2(1, -heading_inset - content_inset, 0, 18),
            })
        end

        library:create("Frame", {
            Parent = items.button, Name = "HeaderDivider", Position = dim_offset(content_inset, header),
            Size = dim2(1, -2 * content_inset, 0, 1),
            BorderSizePixel = 0, BackgroundColor3 = palette.line,
        })
        items.Icon = library:create("ImageLabel", {
            Parent = items.button, Image = cfg.icon, ImageColor3 = palette.muted,
            Position = dim_offset(13, header + (toolbar_height - 16) / 2), Size = dim_offset(16, 16), BackgroundTransparency = 1,
            Visible = not not custom_icon,
        })
        local chevron = library:create("Frame", {
            Parent = items.button, Name = "Chevron", BackgroundTransparency = 1,
            Position = dim_offset(custom_icon and 36 or 15, header + (toolbar_height - 10) / 2), Size = dim_offset(11, 10),
        })
        for i = 1, 2 do
            library:create("Frame", {
                Parent = chevron, BackgroundColor3 = palette.muted, BorderSizePixel = 0,
                Position = dim_offset((i - 1) * 4, 4), Size = dim_offset(7, 1), Rotation = i == 1 and 45 or -45,
            })
        end

        items.toggle = library:create("TextButton", {
            Parent = items.inline, Name = "SectionToggle", AutoButtonColor = false, Text = "",
            AnchorPoint = vec2(1, 0.5), Position = dim2(1, -13, 0, header + toolbar_height / 2), ZIndex = 3,
            Size = dim_offset(switch_height + 16, switch_height), BorderSizePixel = 0,
        })
        round_panel(items.toggle, 20)
        items.toggle_outline = library:create("Frame", {
            Parent = items.toggle, Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1,
        })
        items.toggle_circle = library:create("Frame", {
            Parent = items.toggle_outline, Size = dim_offset(knob_size, knob_size), BorderSizePixel = 0, ZIndex = 4,
        })
        round_panel(items.toggle_circle, knob_size)
        ipad.surface(items.toggle_circle, {shadow = {3, 1, 0.24}})
        library:apply_theme(items.toggle, "accent", "BackgroundColor3")

        items.section_keybind = library:create("TextButton", {
            Parent = items.inline, Name = "SectionKeybind", FontFace = fonts.small,
            Text = "None", TextSize = 10, TextColor3 = palette.muted, TextTruncate = Enum.TextTruncate.AtEnd,
            AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3, BackgroundColor3 = palette.raised,
        })
        round_panel(items.section_keybind, 5, palette.border, 1)
        items.section_alert = library:create("TextButton", {
            Parent = items.inline, Name = "SectionAlerts", Text = "",
            AutoButtonColor = false, BackgroundTransparency = 1, BackgroundColor3 = palette.raised,
            BorderSizePixel = 0, ZIndex = 3,
        })
        round_panel(items.section_alert, 5)
        local bell = create_bell(items.section_alert, dim2(0.5, 0, 0.5, 0), palette.muted)
        local toolbar_width
        local screen = library.items
        local function fit_toolbar()
            if defer_window_layout(screen, fit_toolbar) then return end
            local width = items.outline.AbsoluteSize.X
            if width == toolbar_width then return end
            toolbar_width = width
            local tight = width > 0 and width < 170
            local icon_size = tight and 12 or 16
            local leading_shift = tight and 3 or 4
            local arrow_x = (custom_icon and (tight and 26 or 36) or 15) + leading_shift
            local key_x = arrow_x + (tight and 19 or 23)
            local button_height = uis.TouchEnabled and 28 or 22
            local button_y = header + (toolbar_height - button_height) / 2
            local gap = 4
            local key_room = width - key_x - button_height - switch_height - 16 - 13 - gap * 2
            local key_width = width > 0 and clamp(key_room, 22, 54) or 54

            items.Icon.Position = dim_offset((tight and 9 or 13) + leading_shift, header + (toolbar_height - icon_size) / 2)
            items.Icon.Size = dim_offset(icon_size, icon_size)
            chevron.Position = dim_offset(arrow_x, header + (toolbar_height - 10) / 2)
            items.section_keybind.Position = dim_offset(key_x, button_y)
            items.section_keybind.Size = dim_offset(key_width, button_height)
            items.section_alert.Position = dim_offset(key_x + key_width + gap, button_y)
            items.section_alert.Size = dim_offset(button_height, button_height)
        end
        library:connection(items.outline:GetPropertyChangedSignal("AbsoluteSize"), fit_toolbar)
        fit_toolbar()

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
            Parent = items.elements, Padding = dim(0, 5), SortOrder = Enum.SortOrder.LayoutOrder,
        })

        local set_details, set_detail_height = reveal(items.scrolling, items.elements, dim_offset(content_inset, 2), function(height)
            items.scrolling.Size = dim2(1, 0, 0, height)
            items.outline.Size = dim2(1, 0, 0, closed_height + height)
        end)
        local function fit_section()
            if defer_window_layout(screen, fit_section) then return end
            set_detail_height(items.elements.AbsoluteSize.Y + 11)
        end

        function card.show_details(open)
            if card.details_open == open then return end
            local animate = card.details_open ~= nil
            card.details_open = open
            set_details(open, animate)
            local rotation = open and 180 or 0
            if animate then
                motion(chevron, {Rotation = rotation}, 0.2)
            else
                chevron.Rotation = rotation
            end
        end

        local function render_switch(enabled, duration)
            local track = enabled and accent_color(palette.switch_on) or palette.switch_off
            local knob = enabled and palette.on_accent or palette.knob_off
            local position = enabled and dim2(1, -knob_size - 3, 0, 3) or dim_offset(3, 3)
            if duration then
                motion(items.toggle, {BackgroundColor3 = track}, duration)
                motion(items.toggle_circle, {BackgroundColor3 = knob, Position = position}, duration)
            else
                set_ui_property(items.toggle, "BackgroundColor3", track)
                set_ui_property(items.toggle_circle, "BackgroundColor3", knob)
                items.toggle_circle.Position = position
            end
        end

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
        items.toggle.Activated:Connect(flip_section)

        local binding = {root = items.outline, toggle = flip_section}
        function binding.refresh()
            local waiting = section_key_capture == binding
            local key = section_keybinds[binding]
            items.section_keybind.Text = waiting and "..." or (key and (keys[key] or key.Name) or "None")
            set_ui_property(items.section_keybind, "TextColor3", (waiting or key) and palette.text or palette.muted)
        end
        items.section_keybind.Activated:Connect(function() start_key_capture(binding) end)
        local function flip_alerts()
            finish_section_key_capture()
            alerts_enabled = not alerts_enabled
            items.section_alert.BackgroundTransparency = alerts_enabled and 0 or 1
            for _, piece in ipairs(bell:GetChildren()) do
                set_ui_property(piece, "BackgroundColor3", alerts_enabled and palette.accent or palette.muted)
            end
        end
        items.section_alert.Activated:Connect(flip_alerts)
        items.button.Activated:Connect(function()
            library:close_element()
            card.expanded = not card.details_open
            card.show_details(card.expanded)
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
                TextSize = 13;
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
            
            library:create( "UIPadding" , {
                Parent = items[ "name" ];
                PaddingRight = dim(0, 5);
                PaddingLeft = dim(0, 5)
            });
            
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
                        Size = dim2(0, 16, 0, 16);
                        BorderSizePixel = 0;
                        TextSize = 13;
                        BackgroundColor3 = palette.checkbox_off
                    }); library:apply_theme(items[ "toggle_button" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle_button" ];
                        CornerRadius = dim(0, 4)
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
                        Image = "rbxassetid://111862698467575";
                        BackgroundTransparency = 1;
                        Position = dim2(0, -1, 0, 0);
                        Parent = items[ "outline" ];
                        Size = dim2(1, 2, 1, 2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(207, 210, 220);
                        ZIndex = 1;
                    });

                    library:create( "UICorner" , {
                        Parent = items[ "outline" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    library:create( "UIGradient" , {
                        Enabled = false;
                        Parent = items[ "outline" ];
                        Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))}
                    });  
                else 
                    items[ "toggle_button" ] = library:create( "TextButton" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        LayoutOrder = 2;
                        AnchorPoint = vec2(1, 0.5);
                        Parent = items[ "right_components" ];
                        Name = "\0";
                        Position = dim2(1, -9, 0.5, 0);
                        Size = dim2(0, 36, 0, 18);
                        BorderSizePixel = 0;
                        TextSize = 13;
                        BackgroundColor3 = palette.switch_off
                    }); library:apply_theme(items[ "toggle_button" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle_button" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    items[ "inline" ] = library:create( "Frame" , {
                        Parent = items[ "toggle_button" ];
                        Size = dim2(1, -2, 1, -2);
                        Name = "\0";
                        BorderMode = Enum.BorderMode.Inset;
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(0, 1, 0, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = palette.switch_off
                    }); library:apply_theme(items[ "inline" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "inline" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    items[ "circle" ] = library:create( "Frame" , {
                        Parent = items[ "inline" ];
                        Name = "\0";
                        Position = dim2(1, -14, 0, 2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 12, 0, 12);
                        BorderSizePixel = 0;
                        BackgroundColor3 = palette.on_accent
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "circle" ];
                        CornerRadius = dim(0, 999)
                    });                        
                end 
            --                
        end;
        
        local function render_switch(bool, duration)
            local track = bool and palette.switch_on or palette.switch_off
            local knob = bool and palette.on_accent or palette.knob_off
            local position = bool and dim2(1, -14, 0, 2) or dim_offset(2, 2)
            if duration then
                motion(items.toggle_button, {BackgroundColor3 = track}, duration)
                motion(items.inline, {BackgroundColor3 = track}, duration)
                motion(items.circle, {BackgroundColor3 = knob, Position = position}, duration)
            else
                set_ui_property(items.toggle_button, "BackgroundColor3", track)
                set_ui_property(items.inline, "BackgroundColor3", track)
                set_ui_property(items.circle, "BackgroundColor3", knob)
                items.circle.Position = position
            end
        end

        if items.circle then ipad.surface(items.circle, {shadow = {3, 1, 0.24}}) end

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
        
        items[ "toggle" ].MouseButton1Click:Connect(function()
            cfg.enabled = not cfg.enabled 
            cfg.set(cfg.enabled)
        end)

        items[ "toggle_button" ].MouseButton1Click:Connect(function()
            cfg.enabled = not cfg.enabled 
            cfg.set(cfg.enabled)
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
                TextSize = 13;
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

            library:create( "UIPadding" , {
                Parent = items[ "name" ];
                PaddingRight = dim(0, 5);
                PaddingLeft = dim(0, 5)
            });
            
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
            
            library:create( "UIListLayout" , {
                Parent = items[ "right_components" ];
                Padding = dim(0, 7);
                SortOrder = Enum.SortOrder.LayoutOrder;
                FillDirection = Enum.FillDirection.Horizontal
            });
            
            items[ "slider" ] = library:create( "TextButton" , {
                FontFace = fonts.small;
                TextColor3 = rgb(0, 0, 0);
                BorderColor3 = rgb(0, 0, 0);
                Text = "";
                AutoButtonColor = false;
                AnchorPoint = vec2(1, 0);
                Parent = items[ "right_components" ];
                Name = "\0";
                Position = dim2(1, 0, 0, 0);
                Size = dim2(1, -4, 0, 5);
                BorderSizePixel = 0;
                TextSize = 13;
                BackgroundColor3 = palette.slider_track
            });
            
            library:create( "UICorner" , {
                Parent = items[ "slider" ];
                CornerRadius = dim(0.5, 0)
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
                CornerRadius = dim(0.5, 0)
            });
            
            items[ "circle" ] = library:create( "Frame" , {
                AnchorPoint = vec2(0.5, 0.5);
                Parent = items[ "fill" ];
                Name = "\0";
                Position = dim2(1, 0, 0.5, 0);
                BorderColor3 = rgb(0, 0, 0);
                Size = dim2(0, 12, 0, 12);
                BorderSizePixel = 0;
                BackgroundColor3 = palette.slider_thumb
            });
            
            library:create( "UICorner" , {
                Parent = items[ "circle" ];
                CornerRadius = dim(0, 999)
            });
            
            library:create( "UIPadding" , {
                Parent = items[ "right_components" ];
                PaddingTop = dim(0, 4)
            });
            
            ipad.surface(items.circle, {shadow = {4, 1, 0.36}, thumb = true})
            items[ "value" ] = library:create( "TextLabel" , {
                FontFace = fonts.small;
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
            
            library:create( "UIPadding" , {
                Parent = items[ "value" ];
                PaddingRight = dim(0, 5);
                PaddingLeft = dim(0, 5)
            });                
        end 

        local function fill_size()
            local range = cfg.max - cfg.min
            return dim2(range > 0 and (cfg.value - cfg.min) / range or 0, 0, 1, 0)
        end

        add_page_entrance(items.slider_object, function()
            items.fill.Size = dim2(0, 0, 1, 0)
            motion(items.fill, {Size = fill_size()}, 0.36)
        end)

        function cfg.set(value)
            cfg.value = clamp(library:round(value, cfg.interval), cfg.min, cfg.max)

            motion(items.fill, {Size = fill_size()}, cfg.dragging and 0.1 or 0.16)
            items[ "value" ].Text = tostring(cfg.value) .. cfg.suffix

            flags[cfg.flag] = cfg.value
            cfg.callback(flags[cfg.flag])
        end

        items[ "slider" ].InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 
            or input.UserInputType == Enum.UserInputType.Touch then
                cfg.dragging = true 
                library:tween(items[ "value" ], {TextColor3 = palette.text}, Enum.EasingStyle.Quad, 0.2)
            end
        end)

        library:connection(uis.InputChanged, function(input)
            if cfg.dragging and (input.UserInputType == Enum.UserInputType.MouseMovement 
            or input.UserInputType == Enum.UserInputType.Touch) then
                local size_x = (input.Position.X - items[ "slider" ].AbsolutePosition.X) / items[ "slider" ].AbsoluteSize.X
                local value = ((cfg.max - cfg.min) * size_x) + cfg.min
                cfg.set(value)
            end
        end)

        library:connection(uis.InputEnded, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 
            or input.UserInputType == Enum.UserInputType.Touch then
                cfg.dragging = false
                library:tween(items[ "value" ], {TextColor3 = palette.slider_value}, Enum.EasingStyle.Quad, 0.2)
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
        local option_height = uis.TouchEnabled and 36 or 23
        local search_height = uis.TouchEnabled and 36 or 29
        local list_top = cfg.searchable and search_height + 11 or 6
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

            library:create("UIPadding", {
                Parent = items["name"];
                PaddingLeft = dim(0, 5);
                PaddingRight = dim(0, 5);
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

            round_panel(items.dropdown, control_corner_radius, palette.border, 1)

            library:create("UIListLayout", {
                Parent = items["dropdown"];
                FillDirection = Enum.FillDirection.Horizontal;
                VerticalAlignment = Enum.VerticalAlignment.Center;
                Padding = dim(0, 3);
                SortOrder = Enum.SortOrder.LayoutOrder;
            });

            library:create("UIPadding", {
                Parent = items["dropdown"];
                PaddingLeft = dim(0, 5);
                PaddingRight = dim(0, 5);
            });

            items["sub_text"] = library:create("TextLabel", {
                FontFace = fonts.small;
                TextColor3 = palette.muted;
                Text = "...";
                Parent = items["dropdown"];
                Name = "\0";
                Size = dim2(0, 0, 0, 0);
                AutomaticSize = Enum.AutomaticSize.XY;
                BackgroundTransparency = 1;
                TextXAlignment = Enum.TextXAlignment.Left;
                TextTruncate = Enum.TextTruncate.AtEnd;
                TextSize = 12;
                BorderColor3 = rgb(0, 0, 0);
                BorderSizePixel = 0;
                BackgroundColor3 = rgb(88, 88, 88);
                LayoutOrder = 1;
            });

            library:create("UIPadding", {
                Parent = items["sub_text"];
                PaddingLeft = dim(0, 4);
            });

            items["indicator"] = library:create("ImageLabel", {
                ImageColor3 = palette.muted;
                Parent = items["dropdown"];
                Image = "rbxassetid://114094290740453";
                BackgroundTransparency = 1;
                Name = "\0";
                Size = dim2(0, 14, 0, 14);
                BorderSizePixel = 0;
                BorderColor3 = rgb(0, 0, 0);
                BackgroundColor3 = rgb(88, 88, 88);
                LayoutOrder = 2;
            });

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
            round_panel(backdrop, 16)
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
            round_panel(items.dropdown_holder, control_corner_radius, palette.border, 0.18)
            ipad.surface(items.dropdown_holder, {
                blur = "Heavy", alpha = 0.42, radius = 16, frost = true,
                modal = layer, backdrop = backdrop, fade = viewport,
            })

            if cfg.searchable then
                items.search_holder = library:create("Frame", {
                    Parent = items.dropdown_holder, Name = "DropdownSearch",
                    Position = dim_offset(6, 6), Size = dim2(1, -12, 0, search_height),
                    BackgroundColor3 = palette.raised, BorderSizePixel = 0,
                })
                round_panel(items.search_holder, 8)
                create_search_icon(items.search_holder, true)
                items.search_box = library:create("TextBox", {
                    Parent = items.search_holder, Name = "Search", Text = "", PlaceholderText = "Search...",
                    FontFace = fonts.small, TextColor3 = palette.text, PlaceholderColor3 = palette.search_placeholder,
                    TextXAlignment = Enum.TextXAlignment.Left, TextSize = uis.TouchEnabled and 14 or 12,
                    Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1, ClearTextOnFocus = false,
                })
                library:create("UIPadding", {
                    Parent = items.search_box, PaddingLeft = dim(0, 28), PaddingRight = dim(0, 8),
                })
            end
            items.scroll_frame = library:create("ScrollingFrame", {
                Parent = items.dropdown_holder, Name = "DropdownOptions",
                Position = dim_offset(6, list_top), Size = dim2(1, -12, 1, -list_top - 9),
                BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = dim2(),
                ScrollingDirection = Enum.ScrollingDirection.Y, ElasticBehavior = Enum.ElasticBehavior.Never,
                ScrollBarThickness = 2, ScrollBarImageColor3 = palette.muted,
            })
            library:create("UIListLayout", {
                Parent = items.scroll_frame, SortOrder = Enum.SortOrder.LayoutOrder,
            })
            items.empty = library:create("TextLabel", {
                Parent = items.dropdown_holder, Name = "Empty", Text = "No results", Visible = false,
                Position = dim_offset(6, list_top), Size = dim2(1, -12, 0, option_height),
                BackgroundTransparency = 1, TextColor3 = palette.muted, TextSize = 12,
            })
        end

        function cfg.render_option(text)
            local button = library:create("TextButton", {
                Parent = items.scroll_frame, Name = "Option", Text = text, AutoButtonColor = false,
                Size = dim2(1, 0, 0, option_height), TextXAlignment = Enum.TextXAlignment.Left,
                FontFace = fonts.small, TextSize = uis.TouchEnabled and 14 or 12,
                TextTruncate = Enum.TextTruncate.AtEnd, TextColor3 = palette.muted,
                BorderSizePixel = 0, BackgroundColor3 = palette.selected_tab, BackgroundTransparency = 1,
            })
            round_panel(button, 7)
            library:create("UIPadding", {
                Parent = button, PaddingLeft = dim(0, 9), PaddingRight = dim(0, 24),
            })
            local check = library:create("Frame", {
                Name = "Check", Parent = button, BackgroundTransparency = 1, Visible = false,
                AnchorPoint = vec2(0.5, 0.5), Position = dim2(1, 12, 0.5, 0), Size = dim_offset(11, 10),
            })
            for i = 1, 2 do
                local line = library:create("Frame", {
                    Parent = check, BorderSizePixel = 0, BackgroundColor3 = accent_color(),
                    AnchorPoint = vec2(0.5, 0.5), Rotation = i == 1 and 45 or -48,
                    Position = i == 1 and dim_offset(3, 6) or dim_offset(7, 5),
                    Size = dim_offset(i == 1 and 5 or 8, 2),
                })
                round_panel(line, 1)
            end
            return button
        end

        local function paint_option(button, selected)
            button.Check.Visible = selected
            button.BackgroundTransparency = selected and 0 or 1
            button.FontFace = selected and fonts.font or fonts.small
            set_ui_property(button, "TextColor3", selected and palette.selected_nav_text or palette.muted)
        end

        local above = false
        local function fit_dropdown()
            if not cfg.open then return end
            local anchor = items.dropdown
            local origin = anchor.AbsolutePosition - screen.AbsolutePosition
            local bounds = screen.AbsoluteSize
            local width = min(anchor.AbsoluteSize.X, max(1, bounds.X - 16))
            local rows = #cfg.option_instances
            if cfg.scrolling then rows = min(rows, cfg.max_visible_items) end
            local desired = list_top + max(1, rows) * option_height + 9
            local below = origin.Y + anchor.AbsoluteSize.Y + 6
            local bottom_room, top_room = bounds.Y - below - 8, origin.Y - 14
            above = desired > bottom_room and top_room > bottom_room
            local room = max(list_top + option_height + 9, bottom_room, top_room)
            local height = min(desired, room, max(1, bounds.Y - 16))
            local x = clamp(origin.X, 8, max(8, bounds.X - width - 8))
            local y = clamp(above and origin.Y - height - 6 or below, 8, max(8, bounds.Y - height - 8))
            backdrop.Size = dim_offset(width, height)
            backdrop.Position = dim_offset(x, y)
            viewport.Size = dim_offset(width + 18, height + 22)
            viewport.Position = dim_offset(x - 9, y - 9)
        end

        function cfg.filter_options(search)
            local query, count = search:lower(), 0
            for _, option in cfg.option_instances do
                option.Visible = query == "" or option.Text:lower():find(query, 1, true) ~= nil
                if option.Visible then count += 1 end
            end
            items.empty.Visible = count == 0
            items.scroll_frame.CanvasSize = dim_offset(0, count * option_height)
            items.scroll_frame.CanvasPosition = vec2()
        end

        local focus_request, transition, follow, resize
        function cfg.set_visible(bool)
            bool = not not bool
            local was_open = active_dropdown == cfg
            cfg.open = bool
            if was_open == bool then return end
            if focus_request then task.cancel(focus_request) focus_request = nil end
            if transition then transition:Cancel() end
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
                fit_dropdown()
                follow = items.dropdown:GetPropertyChangedSignal("AbsolutePosition"):Connect(fit_dropdown)
                resize = items.dropdown:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit_dropdown)
                if not layer.Visible then layer.Position = dim_offset(0, above and 8 or -8) end
                layer.Visible = true
                motion(items.indicator, {Rotation = 180}, 0.18)
                if options.searchable and not uis.TouchEnabled then
                    focus_request = task.delay(0.16, function()
                        focus_request = nil
                        if library and screen.Enabled and visible_in(items.search_box, screen) then
                            items.search_box:CaptureFocus()
                        end
                    end)
                end
            else
                active_dropdown = nil
                follow:Disconnect()
                resize:Disconnect()
                if items.search_box then items.search_box:ReleaseFocus() end
                tween_properties(items.indicator, {Rotation = 0}, dropdown_close)
            end
            outside.Visible = bool
            viewport.Interactable = bool
            local info = bool and reveal_open or dropdown_close
            tween_properties(layer, {Position = dim_offset(0, bool and 0 or (above and 8 or -8))}, info)
            transition = tween_service:Create(viewport, info, {GroupTransparency = bool and 0 or 1})
            transition.Completed:Once(function(state)
                if state == Enum.PlaybackState.Completed and not cfg.open then layer.Visible = false end
            end)
            transition:Play()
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
                    items["sub_text"].Text = "..."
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
                items["sub_text"].Text = (#selected > 0) and concat(selected, ", ") or "..."
            end

            flags[cfg.flag] = cfg.multi and selected or (selected[1] or "")
            cfg.callback(flags[cfg.flag]) 
        end

        function cfg.refresh_options(list) 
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
                button.MouseEnter:Connect(function()
                    if button.Check.Visible then return end
                    library:tween(button, {TextColor3 = palette.heading_text})
                end)
                button.MouseLeave:Connect(function()
                    if button.Check.Visible then return end
                    library:tween(button, {TextColor3 = palette.muted})
                end)
            end
            cfg.filter_options(cfg.open and cfg.search_text or "")
            fit_dropdown()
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
            TextSize = 13;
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
            library:create( "UIPadding" , {
                Parent = items[ "name" ];
                PaddingRight = dim(0, 5);
                PaddingLeft = dim(0, 5)
            });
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

        local dragging_sat = false 
        local dragging_hue = false 
        local dragging_alpha = false 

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
                    Size = dim2(0, 16, 0, 16);
                    BorderSizePixel = 0;
                    TextSize = 13;
                    BackgroundColor3 = rgb(54, 31, 184)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "colorpicker" ];
                    CornerRadius = dim(0, 4)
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
                    CornerRadius = dim(0, 4)
                });
                
                library:create( "UIGradient" , {
                    Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))};
                    Parent = items[ "colorpicker_inline" ]
                });         
            --
            
            -- Colorpicker
                items[ "colorpicker_holder" ] = library:create( "Frame" , {
                    Parent = library[ "other" ];
                    Name = "\0";
                    Position = dim2(0.20000000298023224, 20, 0.296999990940094, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 166, 0, 197);
                    BorderSizePixel = 0;
                    Visible = true;
                    BackgroundTransparency = 0;
                    BackgroundColor3 = palette.card  -- NEW: --surface
                });

                items[ "colorpicker_fade" ] = library:create( "Frame" , {
                    Parent = items[ "colorpicker_holder" ];
                    Name = "\0";
                    BackgroundTransparency = 0;
                    Position = dim2(0, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 1, 0);
                    BorderSizePixel = 0;
                    ZIndex = 100;
                    BackgroundColor3 = palette.card  -- NEW: --surface
                });
                
                items[ "colorpicker_components" ] = library:create( "Frame" , {
                    Parent = items[ "colorpicker_holder" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = palette.card  -- NEW: --surface-2
                });
                
                library:create("UIStroke", {
                    Parent = items["outline"];
                    Color = palette.line;
                    Enabled = true;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                })
                
                library:create( "UICorner" , {
                    Parent = items[ "colorpicker_components" ];
                    CornerRadius = dim(0, 6)
                });
                
                items[ "saturation_holder" ] = library:create( "Frame" , {
                    Parent = items[ "colorpicker_components" ];
                    Name = "\0";
                    Position = dim2(0, 7, 0, 7);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -14, 1, -80);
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
                    CornerRadius = dim(0, 4)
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
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UIGradient" , {
                    Parent = items[ "val" ];
                    Transparency = numseq{numkey(0, 0), numkey(1, 1)}
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "val" ];
                    CornerRadius = dim(0, 4)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "saturation_holder" ];
                    CornerRadius = dim(0, 4)
                });
                
                items[ "satvalpicker" ] = library:create( "TextButton" , {
                    BorderColor3 = rgb(0, 0, 0);
                    AutoButtonColor = false;
                    Text = "";
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "saturation_holder" ];
                    Name = "\0";
                    Position = dim2(0, 0, 4, 0);
                    Size = dim2(0, 8, 0, 8);
                    ZIndex = 5;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 0, 0)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "satvalpicker" ];
                    CornerRadius = dim(0, 9999)
                });
                
                library:create( "UIStroke" , {
                    Color = palette.text;  -- NEW: --text
                    Parent = items[ "satvalpicker" ];
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                });
                
                items[ "hue_gradient" ] = library:create( "TextButton" , {
                    Parent = items[ "colorpicker_components" ];
                    Name = "\0";
                    Position = dim2(0, 10, 1, -64);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -20, 0, 8);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(207, 210, 220);
                    AutoButtonColor = false;
                    Text = "";
                });
                
                library:create( "UIGradient" , {
                    Color = rgbseq{rgbkey(0, rgb(255, 0, 0)), rgbkey(0.17, rgb(255, 255, 0)), rgbkey(0.33, rgb(0, 255, 0)), rgbkey(0.5, rgb(0, 255, 255)), rgbkey(0.67, rgb(0, 0, 255)), rgbkey(0.83, rgb(255, 0, 255)), rgbkey(1, rgb(255, 0, 0))};
                    Parent = items[ "hue_gradient" ]
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "hue_gradient" ];
                    CornerRadius = dim(0, 6)
                });
                
                items[ "hue_picker" ] = library:create( "TextButton" , {
                    BorderColor3 = rgb(0, 0, 0);
                    AutoButtonColor = false;
                    Text = "";
                    AnchorPoint = vec2(0, 0.5);
                    Parent = items[ "hue_gradient" ];
                    Name = "\0";
                    Position = dim2(0, 0, 0.5, 0);
                    Size = dim2(0, 8, 0, 8);
                    ZIndex = 5;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 0, 0)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "hue_picker" ];
                    CornerRadius = dim(0, 9999)
                });
                
                library:create( "UIStroke" , {
                    Color = palette.text;  -- NEW: --text
                    Parent = items[ "hue_picker" ];
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                });
                
                items[ "alpha_gradient" ] = library:create( "TextButton" , {
                    Parent = items[ "colorpicker_components" ];
                    Name = "\0";
                    Position = dim2(0, 10, 1, -46);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -20, 0, 8);
                    BorderSizePixel = 0;
                    BackgroundColor3 = palette.surface;
                    AutoButtonColor = false;
                    Text = "";
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "alpha_gradient" ];
                    CornerRadius = dim(0, 6)
                });
                
                items[ "alpha_picker" ] = library:create( "TextButton" , {
                    BorderColor3 = rgb(0, 0, 0);
                    AutoButtonColor = false;
                    Text = "";
                    AnchorPoint = vec2(0, 0.5);
                    Parent = items[ "alpha_gradient" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0.5, 0);
                    Size = dim2(0, 8, 0, 8);
                    ZIndex = 5;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 0, 0)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "alpha_picker" ];
                    CornerRadius = dim(0, 9999)
                });
                
                library:create( "UIStroke" , {
                    Color = palette.text;  -- NEW: --text
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    Parent = items[ "alpha_picker" ]
                });
                
                library:create( "UIGradient" , {
                    Color = rgbseq{rgbkey(0, rgb(0, 0, 0)), rgbkey(1, rgb(207, 210, 220))};
                    Parent = items[ "alpha_gradient" ]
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
                    Color = rgbseq{rgbkey(0, rgb(112, 112, 112)), rgbkey(1, rgb(255, 0, 0))};
                    Transparency = numseq{numkey(0, 0.8062499761581421), numkey(1, 0)};
                    Parent = items[ "alpha_indicator" ]
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "alpha_indicator" ];
                    CornerRadius = dim(0, 6)
                });
                
                library:create( "UIGradient" , {
                    Rotation = 90;
                    Parent = items[ "colorpicker_components" ];
                    Color = rgbseq{rgbkey(0, rgb(207, 210, 220)), rgbkey(1, rgb(66, 66, 66))}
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
                    TextSize = 13;
                    TextColor3 = palette.muted;  -- NEW: text-dim
                    BorderColor3 = rgb(0, 0, 0);
                    Position = dim2(1, -8, 1, -11);
                    Size = dim2(1, -16, 0, 18);
                    BackgroundColor3 = palette.raised  -- NEW: --lift
                }); 
                
                library:create( "UICorner" , {
                    Parent = items[ "input" ];
                    CornerRadius = dim(0, 3)
                });
                
                items[ "UICorenr" ] = library:create( "UICorner" , {
                    Parent = items[ "colorpicker_holder" ];
                    Name = "\0";
                    CornerRadius = dim(0, 4)
                });
            --                  
        end;

        function cfg.set_visible(bool)
            items[ "colorpicker_fade" ].BackgroundTransparency = 0
            items[ "colorpicker_holder" ].Parent = bool and library[ "items" ] or library[ "other" ]
            if bool then
                local size = items.colorpicker_holder.Size
                place_popup(items.colorpicker_holder, items.colorpicker, size.X.Offset, size.Y.Offset)
            end

            library:tween(items[ "colorpicker_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)

            if bool then
                library.open_popups[#library.open_popups + 1] = cfg
            else
                for i, popup in pairs(library.open_popups) do
                    if popup == cfg then
                        table.remove(library.open_popups, i)
                        break
                    end
                end
            end
            
            if bool and not (self.sanity and library.current_open == self and self.open) then
                library:close_element(cfg)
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

            library:tween(items[ "hue_picker" ], {Position = dim2(0, (items[ "hue_gradient" ].AbsoluteSize.X - items[ "hue_picker" ].AbsoluteSize.X) * h, 0.5, 0)}, Enum.EasingStyle.Linear, 0.05)
            library:tween(items[ "alpha_picker" ], {Position = dim2(0, (items[ "alpha_gradient" ].AbsoluteSize.X - items[ "alpha_picker" ].AbsoluteSize.X) * (1 - a), 0.5, 0)}, Enum.EasingStyle.Linear, 0.05)
            library:tween(items[ "satvalpicker" ], {Position = dim2(0, s * (items[ "saturation_holder" ].AbsoluteSize.X - items[ "satvalpicker" ].AbsoluteSize.X), 1, 1 - v * (items[ "saturation_holder" ].AbsoluteSize.Y - items[ "satvalpicker" ].AbsoluteSize.Y))}, Enum.EasingStyle.Linear, 0.05)

            items[ "alpha_indicator" ]:FindFirstChildOfClass("UIGradient").Color = rgbseq{rgbkey(0, rgb(112, 112, 112)), rgbkey(1, hsv(h, 1, 1))};
            
            items[ "colorpicker" ].BackgroundColor3 = Color
            items[ "colorpicker_inline" ].BackgroundColor3 = Color
            items[ "saturation_holder" ].BackgroundColor3 = hsv(h, 1, 1)

            items[ "hue_picker" ].BackgroundColor3 = hsv(h, 1, 1)
            items[ "alpha_picker" ].BackgroundColor3 = hsv(h, 1, 1 - a)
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
            local mouse = uis:GetMouseLocation() 
            local offset = vec2(mouse.X, mouse.Y - gui_offset) 

            if dragging_sat then	
                s = math.clamp((offset - items["sat"].AbsolutePosition).X / items["sat"].AbsoluteSize.X, 0, 1)
                v = 1 - math.clamp((offset - items["sat"].AbsolutePosition).Y / items["sat"].AbsoluteSize.Y, 0, 1)
            elseif dragging_hue then
                h = math.clamp((offset - items[ "hue_gradient" ].AbsolutePosition).X / items[ "hue_gradient" ].AbsoluteSize.X, 0, 1)
            elseif dragging_alpha then
                a = 1 - math.clamp((offset - items[ "alpha_gradient" ].AbsolutePosition).X / items[ "alpha_gradient" ].AbsoluteSize.X, 0, 1)
            end

            cfg.set()
        end

        items[ "colorpicker" ].MouseButton1Click:Connect(function()
            cfg.open = not cfg.open 

            cfg.set_visible(cfg.open)            
        end)

        uis.InputChanged:Connect(function(input)
            if (dragging_sat or dragging_hue or dragging_alpha) and input.UserInputType == Enum.UserInputType.MouseMovement then
                cfg.update_color() 
            end
        end)

        library:connection(uis.InputEnded, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging_sat = false
                dragging_hue = false
                dragging_alpha = false
            end
        end)    

        items[ "alpha_gradient" ].MouseButton1Down:Connect(function()
            dragging_alpha = true 
        end)
        
        items[ "hue_gradient" ].MouseButton1Down:Connect(function()
            dragging_hue = true 
        end)
        
        items[ "sat" ].MouseButton1Down:Connect(function()
            dragging_sat = true  
        end)

        items[ "input" ].FocusLost:Connect(function()
            local text = items[ "input" ].Text
            local r, g, b, a = library:convert(text)
            
            if r and g and b and a then 
                cfg.set(rgb(r, g, b), 1 - a)
            end 
        end)

        items[ "input" ].Focused:Connect(function()
            library:tween(items[ "input" ], {TextColor3 = palette.text})
        end)

        items[ "input" ].FocusLost:Connect(function()
            library:tween(items[ "input" ], {TextColor3 = palette.muted})
        end)
        
        apply_setting(cfg.set, cfg.color, cfg.alpha)
        config_flags[cfg.flag] = cfg.set

        return setmetatable(cfg, library)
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
                TextSize = 13;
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
            
            library:create( "UIPadding" , {
                Parent = items[ "name" ];
                PaddingRight = dim(0, 5);
                PaddingLeft = dim(0, 5)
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
            
            library:create( "UIListLayout" , {
                Parent = items[ "right_components" ];
                Padding = dim(0, 7);
                SortOrder = Enum.SortOrder.LayoutOrder;
                FillDirection = Enum.FillDirection.Horizontal
            });
            
            items[ "input" ] = library:create( "TextBox" , {
                FontFace = fonts.font;
                Text = "";
                Parent = items[ "right_components" ];
                Name = "\0";
                TextTruncate = Enum.TextTruncate.AtEnd;
                BorderSizePixel = 0;
                PlaceholderColor3 = palette.muted;  -- NEW: text-dim
                PlaceholderText = cfg.placeholder;
                CursorPosition = -1;
                ClearTextOnFocus = false;
                TextSize = 13;
                TextColor3 = palette.muted;  -- NEW: text-dim
                BorderColor3 = rgb(0, 0, 0);
                Position = dim2(1, 0, 0, 0);
                Size = dim2(1, 0, 0, 30);
                BackgroundTransparency = 0;
                BackgroundColor3 = palette.raised  -- NEW: --lift
            }); 

            round_panel(items.input, control_corner_radius)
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

        items[ "input" ].Focused:Connect(function()
            library:tween(items[ "input" ], {TextColor3 = palette.text})
        end)

        items[ "input" ].FocusLost:Connect(function()
            library:tween(items[ "input" ], {TextColor3 = palette.muted})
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
                    TextSize = 13;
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
                
                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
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
                    Size = dim2(0, 0, 0, 16);
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.X;
                    TextSize = 13;
                    BackgroundColor3 = palette.raised  -- NEW: --lift
                });

                library:create("UIStroke", {
                    Parent = items["keybind_holder"];
                    Color = palette.border;
                    Enabled = true;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    Transparency = 1;
                })
                
                library:create( "UICorner" , {
                    Parent = items[ "keybind_holder" ];
                    CornerRadius = dim(0, 4)
                });
                
                items[ "key" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = palette.muted;  -- NEW: text-dim
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "LSHIFT";
                    Parent = items[ "keybind_holder" ];
                    Name = "\0";
                    Size = dim2(1, -12, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 13;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "key" ];
                    PaddingTop = dim(0, 1);
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });                                  
            -- 
            
            -- Mode Holder
                items[ "dropdown" ] = library:create( "Frame" , {
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = library.items;
                    ZIndex = 101;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 0);
                    Size = dim2(0, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.X;
                    BackgroundColor3 = rgb(0, 0, 0)
                });
                
                items[ "inline" ] = library:create( "Frame" , {
                    Parent = items[ "dropdown" ];
                    Size = dim2(1, 0, 1, 0);
                    Name = "\0";
                    ClipsDescendants = true;
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = palette.card  -- NEW: --surface-2
                });

                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 6);
                    PaddingTop = dim(0, 3);
                    PaddingLeft = dim(0, 3);
                    Parent = items[ "inline" ]
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "inline" ];
                    Padding = dim(0, 5);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "inline" ];
                    CornerRadius = dim(0, 4)
                });
                
                local options = {"Hold", "Toggle", "Always"}
                
                cfg.y_size = 20
                for _, option in options do                        
                    local name = library:create( "TextButton" , {
                        FontFace = fonts.font;
                        TextColor3 = palette.muted;  -- NEW: text-dim
                        BorderColor3 = rgb(0, 0, 0);
                        Text = option;
                        Parent = items[ "inline" ];
                        Name = "\0";
                        Size = dim2(0, 0, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 13;
                        BackgroundColor3 = rgb(207, 210, 220)
                    }); cfg.hold_instances[option] = name
                    library:apply_theme(name, "accent", "TextColor3")
                    
                    cfg.y_size += name.AbsoluteSize.Y

                    library:create( "UIPadding" , {
                        Parent = name;
                        PaddingTop = dim(0, 1);
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });

                    name.MouseButton1Click:Connect(function()
                        cfg.set(option)

                        cfg.set_visible(false)

                        cfg.open = false
                    end)
                end
            -- 
        end 
        
        function cfg.modify_mode_color(path)
            for _, v in cfg.hold_instances do 
                set_ui_property(v, "TextColor3", palette.muted)
            end 

            set_ui_property(cfg.hold_instances[path], "TextColor3", accent_color())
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
            
            items[ "key" ].Text = __text

            flags[cfg.flag] = {
                mode = cfg.mode,
                key = cfg.key, 
                active = cfg.active
            }
        end

        function cfg.set_visible(bool)
            local size = bool and cfg.y_size or 0
            library:tween(items[ "dropdown" ], {Size = dim_offset(items[ "keybind_holder" ].AbsoluteSize.X, size)})

            if bool then
                place_popup(items.dropdown, items.keybind_holder, items.keybind_holder.AbsoluteSize.X, size)
            end
        
            if bool then
                library.open_popups[#library.open_popups + 1] = cfg
            else
                for i, popup in pairs(library.open_popups) do
                    if popup == cfg then
                        table.remove(library.open_popups, i)
                        break
                    end
                end
            end
        end
    
        items[ "keybind_holder" ].MouseButton1Down:Connect(function()
            task.wait()
            items[ "key" ].Text = "..."	

            cfg.binding = library:connection(uis.InputBegan, function(keycode, game_event)  
                cfg.set(keycode.KeyCode ~= Enum.KeyCode.Unknown and keycode.KeyCode or keycode.UserInputType)
                
                cfg.binding:Disconnect() 
                cfg.binding = nil
            end)
        end)

        items[ "keybind_holder" ].MouseButton2Down:Connect(function()
            cfg.open = not cfg.open 

            cfg.set_visible(cfg.open)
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
                TextSize = 13;
                BackgroundTransparency = 0;
                BackgroundColor3 = palette.raised  -- NEW: --lift
            });

            round_panel(items.button, control_corner_radius)
            
            items[ "name" ] = library:create( "TextLabel" , {
                FontFace = fonts.small;
                TextColor3 = palette.text;  -- NEW: --text
                BorderColor3 = rgb(0, 0, 0);
                Text = cfg.name;
                Parent = items[ "button" ];
                Name = "\0";
                BackgroundTransparency = 1;
                Size = dim2(1, 0, 1, 0);
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.XY;
                TextSize = 13;
                BackgroundColor3 = rgb(207, 210, 220)
            }); library:apply_theme(items[ "name" ], "accent", "BackgroundColor3");                            
        end 

        local confirming = false
        local confirm_thread = nil
        local original_name = cfg.name
        local confirm_text = options.confirm_text or "Are You Sure?"
        local button = items.button

        button:GetPropertyChangedSignal("GuiState"):Connect(function()
            local state = button.GuiState
            local color = state == Enum.GuiState.Press and palette.border
                or (state == Enum.GuiState.Hover and palette.surface or palette.raised)
            motion(button, {BackgroundColor3 = color}, 0.12)
        end)

        items[ "button" ].MouseButton1Click:Connect(function()
            if options.confirm then
                if confirming then
                    confirming = false
                    if confirm_thread then task.cancel(confirm_thread) confirm_thread = nil end
                    items[ "name" ].Text = original_name
                    set_ui_property(items[ "name" ], "TextColor3", palette.text)
                    cfg.callback()
                else
                    confirming = true
                    items[ "name" ].Text = confirm_text
                    set_ui_property(items.name, "TextColor3", palette.confirm_text)

                    confirm_thread = task.delay(1, function()
                        confirming = false
                        confirm_thread = nil
                        items[ "name" ].Text = original_name
                        set_ui_property(items[ "name" ], "TextColor3", palette.text)
                    end)
                end
            else
                cfg.callback()
                set_ui_property(items[ "name" ], "TextColor3", accent_color())
                library:tween(items[ "name" ], {TextColor3 = palette.text})
            end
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
            Size = dim_offset(184, 0),
        })
        items.outline = library:create("CanvasGroup", {
            Parent = surface, Name = "SettingsPanel", BackgroundColor3 = palette.window, ZIndex = 2,
            Size = dim2(1, 0, 1, 0), GroupTransparency = 1, BorderSizePixel = 0, Active = true,
        })
        modal_shadow(items.outline)
        round_panel(items.outline, 11, palette.border, 0.2)
        ipad.surface(items.outline, {blur = "Heavy", alpha = 0.42, radius = 16, frost = true, modal = layer})
        items.inline = library:create("ScrollingFrame", {
            Parent = items.outline, Name = "SettingsContent", BorderSizePixel = 0, BackgroundTransparency = 1,
            Position = dim_offset(2, 2), Size = dim2(1, -4, 1, -4), CanvasSize = dim2(),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            ScrollBarImageColor3 = palette.muted, ScrollBarThickness = 3,
            VerticalScrollBarInset = Enum.ScrollBarInset.None,
        })
        items.elements = library:create("Frame", {
            Parent = items.inline, Name = "Controls", BackgroundTransparency = 1,
            Position = dim_offset(7, 7), Size = dim2(1, -14, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        })
        control_order[items.elements] = 0
        section_scopes[items.elements] = scope
        if scope then
            insert(scope.settings, items.elements)
            if scope.refresh_if_searching then
                library:connection(items.elements.DescendantAdded, scope.refresh_if_searching)
                library:connection(items.elements.DescendantRemoving, scope.refresh_if_searching)
            end
        end
        library:create("UIListLayout", {
            Parent = items.elements, Padding = dim(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
        })

        local size = uis.TouchEnabled and 23 or 16
        items.tick = library:create("ImageButton", {
            Parent = right, Name = "Settings", Image = "rbxassetid://101463883805422",
            AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0,
            Size = dim_offset(size, size), ImageColor3 = palette.muted,
        })

        local set_open, set_height = reveal(viewport, surface, dim_offset(8, 8), function(height)
            viewport.Size = dim_offset(surface.Size.X.Offset + 16, height)
        end)
        viewport:GetPropertyChangedSignal("Visible"):Connect(function()
            if not viewport.Visible then layer.Visible = false end
        end)

        local function fit_modal()
            if not cfg.open then return end
            local bounds = screen.AbsoluteSize
            local gear = items.tick.AbsolutePosition - screen.AbsolutePosition
            local size = items.tick.AbsoluteSize
            local center = gear.X + size.X / 2
            local width = max(1, min(184, bounds.X - 16))
            local desired = items.elements.AbsoluteSize.Y + 34
            local below = gear.Y + size.Y + 12
            local bottom_room, top_room = bounds.Y - below - 8, gear.Y - 20
            local above = desired > bottom_room and top_room > bottom_room
            local height = min(desired, max(1, top_room, bottom_room), max(1, bounds.Y - 16))
            local x = center + 1
            if x + width > bounds.X - 8 then x = center - width - 1 end
            local y = above and gear.Y - 12 - height or below
            viewport.Position = dim_offset(
                clamp(x, 8, max(8, bounds.X - width - 8)) - 8,
                clamp(y, 8, max(8, bounds.Y - height - 8)) - 8
            )
            surface.Size = dim_offset(width, height)
            items.inline.CanvasSize = dim_offset(0, desired - 4)
            set_height(height + 24)
        end
        library:connection(items.elements:GetPropertyChangedSignal("AbsoluteSize"), fit_modal)

        local follow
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
                layer.Visible = true
                fit_modal()
                follow = items.tick:GetPropertyChangedSignal("AbsolutePosition"):Connect(fit_modal)
            elseif follow then
                follow:Disconnect()
                follow = nil
            end
            motion(items.tick, {ImageColor3 = bool and accent_color() or palette.muted}, 0.16)
            set_open(bool, true)
            tween_properties(items.outline, {GroupTransparency = bool and 0 or 1}, bool and reveal_open or reveal_close)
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

        local items = cfg.items; do
            items[ "list" ] = library:create( "Frame" , {
                Parent = self.items[ "elements" ];
                BackgroundTransparency = 1;
                Name = "\0";
                Size = dim2(1, 0, 0, 0);
                BorderColor3 = rgb(0, 0, 0);
                BorderSizePixel = 0;
                AutomaticSize = Enum.AutomaticSize.XY;
                BackgroundColor3 = rgb(207, 210, 220)
            });
            
            library:create( "UIListLayout" , {
                Parent = items[ "list" ];
                Padding = dim(0, 10);
                SortOrder = Enum.SortOrder.LayoutOrder
            });
            
            library:create( "UIPadding" , {
                Parent = items[ "list" ];
                PaddingRight = dim(0, 4);
                PaddingLeft = dim(0, 4)
            });
        end 

        function cfg.refresh_options(options_to_refresh)
            for _,option in cfg.data_store do 
                option:Destroy()
            end

            for _, option_data in options_to_refresh do
                local button = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    AnchorPoint = vec2(1, 0);
                    Parent = items[ "list" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    Size = dim2(1, 0, 0, 30);
                    BorderSizePixel = 0;
                    TextSize = 13;
                    BackgroundColor3 = palette.raised  -- NEW: --lift
                }); cfg.data_store[#cfg.data_store + 1] = button;

                local name = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = palette.muted;  -- NEW: text-dim
                    BorderColor3 = rgb(0, 0, 0);
                    Text = option_data;
                    Parent = button;
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 1, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 13;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UICorner" , {
                    Parent = button;
                    CornerRadius = dim(0, 3)
                });     

                button.MouseButton1Click:Connect(function()
                    local current = cfg.current_element 
                    if current and current ~= name then 
                        library:tween(current, {TextColor3 = palette.muted})
                    end

                    flags[cfg.flag] = option_data
                    cfg.callback(option_data)
                    library:tween(name, {TextColor3 = palette.text})
                    cfg.current_element = name
                end)

                name.MouseEnter:Connect(function()
                    if cfg.current_element == name then 
                        return 
                    end 

                    library:tween(name, {TextColor3 = palette.list_hover})
                end)

                name.MouseLeave:Connect(function()
                    if cfg.current_element == name then 
                        return 
                    end 

                    library:tween(name, {TextColor3 = palette.muted})
                end)
            end
        end

        cfg.refresh_options(cfg.options)

        return setmetatable(cfg, library)
    end 

    function library:init_config(window) 
        if config_windows[window] then return end
        local main = window:tab({name = "Settings", tabs = {"Main"}})
        config_windows[window] = true
        
        local column = main:column({})
        local section = column:section({name = "Configs", size = 1, default = true, icon = "rbxassetid://139628202576511"})

        local column2 = main:column({})
        local section2 = column2:section({name = "Settings", size = 1, default = true, icon = "rbxassetid://75339943202126"})
        local interface = column:section({name = "Interface", default = true})
        interface:dropdown({
            name = "Theme",
            flag = "menu_theme",
            items = theme_names,
            default = active_theme,
            callback = select_theme,
        })
        interface:toggle({
            name = "Enable window toggle key",
            flag = "menu_toggle_enabled",
            default = true,
        })
        local key_row = interface:label({name = "Window toggle key"})
        local key_button = library:create("TextButton", {
            Parent = key_row.items.right_components, Name = "WindowToggleKey",
            AutoButtonColor = false, BackgroundColor3 = palette.raised, BorderSizePixel = 0,
            Size = dim_offset(48, uis.TouchEnabled and 30 or 24), AutomaticSize = Enum.AutomaticSize.X,
            TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd,
        })
        round_panel(key_button, 6, palette.border, 1)
        library:create("UIPadding", {
            Parent = key_button, PaddingLeft = dim(0, 8), PaddingRight = dim(0, 8),
        })
        library:create("UISizeConstraint", {Parent = key_button, MaxSize = vec2(90, 30)})

        local shortcut = {toggle = function()
            window.toggle_menu(window.is_minimized())
        end}
        menu_shortcut = shortcut
        function shortcut.refresh()
            local waiting = section_key_capture == shortcut
            local key = shortcut.key
            key_button.Text = waiting and "..." or (key and (keys[key] or key.Name) or "None")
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

        local config_input = section2:textbox({
            name = "Config Name:",
            flag = "config_name_text",
            placeholder = "Enter config name...",
        })

        config_holder = section:dropdown({
            name = "Select Config",
            items = {},
            scrolling = true,
            max_visible_items = 6,
            flag = "config_name_list",
            callback = function(option)
                if option ~= "" and option ~= flags.config_name_text then
                    config_input.set(option)
                end
            end,
        })
        
        section:button({
            name = "Refresh List", 
            callback = function() 
                library:update_config_list()
                notifications:create_notification({
                    name = "Configs", 
                    info = "Config list refreshed"
                })
            end
        })

        library:update_config_list()
        
        section2:button({name = "Save Config", confirm = true, callback = function() 
            local config_name = flags["config_name_text"]
            
            if not config_name or config_name == "" then
                notifications:create_notification({
                    name = "Error", 
                    info = "Please enter a config name"
                })
                return
            end
            
            local save_path = library.directory .. "/configs/" .. library.game_id .. "/" .. config_name .. ".cfg"
            
            writefile(save_path, library:get_config()) 
            library:update_config_list() 
            notifications:create_notification({
                name = "Configs", 
                info = "Saved config:\n" .. config_name
            }) 
        end}) 
        
        section2:button({name = "Load Config", confirm = true, callback = function() 
            local config_name = flags["config_name_text"]
            
            if not config_name or config_name == "" then
                notifications:create_notification({
                    name = "Error", 
                    info = "Please select or enter a config name"
                })
                return
            end
            
            local load_path = library.directory .. "/configs/" .. library.game_id .. "/" .. config_name .. ".cfg"
            
            if isfile(load_path) then
                library:load_config(readfile(load_path))  
                notifications:create_notification({
                    name = "Configs", 
                    info = "Loaded config:\n" .. config_name
                }) 
            else
                notifications:create_notification({
                    name = "Error", 
                    info = "Config not found:\n" .. config_name
                }) 
            end
        end})
        
        section2:button({name = "Delete Config", callback = function() 
            local config_name = flags["config_name_text"]
            
            if not config_name or config_name == "" then
                notifications:create_notification({
                    name = "Error", 
                    info = "Please select or enter a config name"
                })
                return
            end
            
            local delete_path = library.directory .. "/configs/" .. library.game_id .. "/" .. config_name .. ".cfg"
            
            if isfile(delete_path) then
                delfile(delete_path)
                
                if library:get_auto_load_config() == config_name then
                    library:set_auto_load_config(nil)
                    if autoload_label then
                        autoload_label.set_name("Auto Load: None")
                    end
                end
                
                library:update_config_list() 
                notifications:create_notification({
                    name = "Configs", 
                    info = "Deleted config:\n" .. config_name
                }) 
            else
                notifications:create_notification({
                    name = "Error", 
                    info = "Config not found:\n" .. config_name
                }) 
            end
        end})
        
        local config_divider = section2:separator()
        config_divider.items.row.Size = dim2(1, 0, 0, 24)
        
        local current_autoload = library:get_auto_load_config()
        local autoload_label = section2:label({
            name = "Auto Load: " .. (current_autoload or "None"),
            seperator = false
        })
        
        section2:button({name = "Set Auto Load", callback = function() 
            local config_name = flags["config_name_text"]
            
            if not config_name or config_name == "" then
                notifications:create_notification({
                    name = "Error", 
                    info = "Please select a config"
                })
                return
            end
            
            local config_path = library.directory .. "/configs/" .. library.game_id .. "/" .. config_name .. ".cfg"
            
            if isfile(config_path) then
                library:set_auto_load_config(config_name)
                autoload_label.set_name("Auto Load: " .. config_name)
                notifications:create_notification({
                    name = "Auto Load", 
                    info = "Set auto load to:\n" .. config_name
                })
            else
                notifications:create_notification({
                    name = "Error", 
                    info = "Config not found:\n" .. config_name
                })
            end
        end})
        
        section2:button({name = "Clear Auto Load", callback = function() 
            library:set_auto_load_config(nil)
            autoload_label.set_name("Auto Load: None")
            notifications:create_notification({
                name = "Auto Load", 
                info = "Auto load cleared"
            })
        end})
        --[[
        section2:label({name = "", seperator = true})
        
        section2:colorpicker({
            name = "Menu Accent", 
            callback = function(color, alpha) 
                library:update_theme("accent", color) 
            end, 
            color = themes.preset.accent
        })
        ]]
    end
--

-- Notification Library
    function notifications:refresh_notifs()
        local offset = 50
        for _, notice in ipairs(notifications.notifs) do
            library:tween(notice, {Position = dim2(1, -20, 0, offset)}, Enum.EasingStyle.Quad, 0.35)
            offset += max(notice.AbsoluteSize.Y, notice.Size.Y.Offset) + 10
        end
        return offset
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
        local name = tostring(options.name or "This is a title!")
        local info = tostring(options.info or "This is extra info!")
        local lifetime = options.lifetime or 3
        local screen = library.notifications_gui
        local width = screen.AbsoluteSize.X > 0 and min(230, max(1, screen.AbsoluteSize.X - 40)) or 230
        local text_width = max(1, width - 54)
        local bounds = measure_text(info, fonts.small, 11, text_width)
            or text_service:GetTextSize(info, 11, Enum.Font.GothamMedium, vec2(text_width, 10000))
        local info_height = max(14, math.ceil(bounds.Y))
        local height = 56 + info_height - 14

        local notice = library:create("CanvasGroup", {
            Parent = screen, Name = "Notification", AnchorPoint = vec2(1, 0),
            Position = dim2(1, width + 20, 0, 50), Size = dim_offset(width, height),
            BackgroundColor3 = palette.window, BorderSizePixel = 0, GroupTransparency = 1,
        })
        round_panel(notice, 8, palette.line)
        library:apply_acrylic(notice)
        create_bell(notice, dim_offset(22, 26), palette.accent)

        library:create("TextLabel", {
            Parent = notice, Name = "Title", FontFace = fonts.font, Text = name, TextSize = 13,
            TextColor3 = palette.heading_text, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, BackgroundTransparency = 1,
            Position = dim_offset(42, 8), Size = dim2(1, -54, 0, 19),
        })
        library:create("TextLabel", {
            Parent = notice, Name = "Status", FontFace = fonts.small, Text = info, TextSize = 11,
            TextColor3 = palette.description, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
            BackgroundTransparency = 1, Position = dim_offset(42, 29), Size = dim2(1, -54, 0, info_height),
        })
        local progress = library:create("Frame", {
            Parent = notice, Name = "Progress", BorderSizePixel = 0,
            BackgroundColor3 = palette.accent, BackgroundTransparency = 0.2,
            Position = dim2(0, 8, 1, -2), Size = dim_offset(0, 1),
        })

        insert(notifications.notifs, notice)
        notifications:refresh_notifs()
        notifications:fade(notice, false)
        library:tween(progress, {Size = dim2(1, -16, 0, 1)}, Enum.EasingStyle.Linear, lifetime)

        task.delay(lifetime, function()
            if not notice.Parent then return end

            local index = find(notifications.notifs, notice)
            if index then remove(notifications.notifs, index) end
            notifications:refresh_notifs()
            notifications:fade(notice, true)
            library:tween(notice, {Position = dim2(1, width + 20, 0, notice.Position.Y.Offset)}, Enum.EasingStyle.Quad, 0.3)
            task.delay(0.35, function() notice:Destroy() end)
        end)
    end

local function size_settings_text(items)
    for _, field in ipairs({"name", "info", "value", "sub_text", "input", "key"}) do
        if items[field] then items[field].TextSize = 14 end
    end
end

-- Shared control geometry. Names never share the selected-value hit area.
local function layout_control(control, kind, in_settings)
local items = control.items
if in_settings then size_settings_text(items) end
local name, info = items.name, items.info
local root = items.toggle or items.slider_object or items.textbox or items.keybind_element or items.label or items.dropdown_object
if not root or not name then return end
root.AutomaticSize = Enum.AutomaticSize.None
name.AutomaticSize = Enum.AutomaticSize.Y
name.TextWrapped = true
name.TextTruncate = Enum.TextTruncate.None
name.Position = dim2(0, 0, 0, 4)
if info then
    info.AutomaticSize = Enum.AutomaticSize.Y
    info.TextWrapped = true
    info.Size = dim2(1, -10, 0, 0)
end
local right = items.right_components
if right then right.BackgroundTransparency = 1 end
local list = right and right:FindFirstChildOfClass("UIListLayout")
local name_padding = name:FindFirstChildOfClass("UIPadding")
local row_height = uis.TouchEnabled and 42 or 32
local measured_width, measured_text, measured_font, measured_size, measured_height
local busy = false
local screen = library.items
local function refresh()
    if busy or not root.Parent or defer_window_layout(screen, refresh) then return end
    busy = true
    local reserve = list and list.AbsoluteContentSize.X + 12 or 0
    local bottom
    if kind == "dropdown" then
        name.Size = dim2(1, -10, 0, 0)
        local y = math.max(20, name.AbsoluteSize.Y) + 8
        items.dropdown.AnchorPoint = vec2(0, 0)
        items.dropdown.Position = dim_offset(4, y)
        items.dropdown.AutomaticSize = Enum.AutomaticSize.None
        items.dropdown.Size = dim2(1, -8, 0, row_height)
        items.sub_text.AutomaticSize = Enum.AutomaticSize.None
        items.sub_text.Size = dim2(1, -28, 1, 0)
        bottom = y + row_height
        if info then info.Position = dim2(0, 5, 0, bottom + 4) bottom += info.AbsoluteSize.Y + 8 end
        items.header.Size = dim2(1, 0, 0, bottom)
    elseif kind == "slider" then
        reserve = math.max(48, items.value.TextBounds.X + 12)
        name.Size = dim2(1, -reserve, 0, 0)
        items.value.AutomaticSize = Enum.AutomaticSize.None
        items.value.AnchorPoint = vec2(1, 0)
        items.value.Position = dim2(1, 0, 0, 4)
        items.value.Size = dim2(0, reserve, 0, 20)
        local y = math.max(20, name.AbsoluteSize.Y) + (in_settings and 11 or 10)
        right.Position = dim2(0, in_settings and 5 or 4, 0, y)
        right.Size = dim2(1, in_settings and -6 or -8, 0, 20)
        bottom = y + 22
    elseif kind == "textbox" then
        name.Size = dim2(1, -10, 0, 0)
        local y = math.max(20, name.AbsoluteSize.Y) + 8
        right.Position = dim2(0, 4, 0, y)
        right.Size = dim2(1, -8, 0, row_height)
        items.input.Size = dim2(1, 0, 0, row_height)
        bottom = y + row_height
    else
        local inset = math.max(10, reserve)
        local width = root.AbsoluteSize.X - inset
        local height = name.TextSize
        if width > 0 then
            local horizontal_padding = name_padding and name_padding.PaddingLeft.Offset + name_padding.PaddingRight.Offset or 0
            width = math.max(1, math.floor(width - horizontal_padding))
            local text, font, size = name.Text, name.FontFace, name.TextSize
            if width ~= measured_width or text ~= measured_text or font ~= measured_font or size ~= measured_size then
                local bounds = measure_text(text, font, size, width)
                    or text_service:GetTextSize(text, size, Enum.Font.GothamMedium, vec2(width, 10000))
                if defer_window_layout(screen, refresh) then
                    busy = false
                    return
                end
                measured_width, measured_text, measured_font, measured_size = width, text, font, size
                measured_height = math.ceil(bounds.Y)
            end
            height = math.max(height, measured_height)
        end
        name.AutomaticSize = Enum.AutomaticSize.None
        name.Size = dim2(1, -inset, 0, height)
        bottom = math.max(row_height, height + 10)
        name.AnchorPoint = vec2(0, 0.5)
        name.Position = dim_offset(0, bottom / 2)
        if right then
            right.AnchorPoint = vec2(1, 0)
            right.Position = dim2(1, in_settings and -5 or 0, 0, 0)
            right.Size = dim2(0, math.max(0, reserve - 8), 0, bottom)
            if list then list.VerticalAlignment = Enum.VerticalAlignment.Center end
        end
    end
    if kind ~= "dropdown" then
        if info then info.Position = dim2(0, 5, 0, bottom) bottom += info.AbsoluteSize.Y + 6 end
    end
    root.Size = dim2(1, 0, 0, bottom)
    busy = false
end
library:connection(root:GetPropertyChangedSignal("AbsoluteSize"), refresh)
library:connection(name:GetPropertyChangedSignal("AbsoluteSize"), refresh)
library:connection(name:GetPropertyChangedSignal("Text"), refresh)
if list and kind ~= "slider" and kind ~= "textbox" then library:connection(list:GetPropertyChangedSignal("AbsoluteContentSize"), refresh) end
if items.value then library:connection(items.value:GetPropertyChangedSignal("TextBounds"), refresh) end
if info then library:connection(info:GetPropertyChangedSignal("AbsoluteSize"), refresh) end
refresh()
end
for _, kind in ipairs({"toggle", "slider", "dropdown", "textbox", "keybind", "label"}) do
local original = library[kind]
library[kind] = function(self, options)
    local control = original(self, options)
    layout_control(control, kind, self.sanity)
    return control
end
end
do
local original = library.button
library.button = function(self, options)
    local control = original(self, options)
    if self.sanity then size_settings_text(control.items) end
    local button, name = control.items.button, control.items.name
    local height = uis.TouchEnabled and 44 or 32
    -- Add 4px to the existing 5px list spacing only before buttons.
    control.items.button_element.AutomaticSize = Enum.AutomaticSize.None
    control.items.button_element.Size = dim2(1, 0, 0, height + 4)
    button.Position = dim2(1, -4, 0, 4)
    button.Size = dim2(1, -8, 0, height)
    name.AutomaticSize = Enum.AutomaticSize.None
    name.Size = dim2(1, -12, 1, -4)
    name.Position = dim2(0, 6, 0, 2)
    name.TextWrapped = true
    return control
end
end

return library
