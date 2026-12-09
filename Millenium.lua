--[[

    Milenium Library
    -> Made by @finobe
	-> Edited by @.antilua.
    -> Kind of got bored idk what to do with life
    -> Idk who or why this got leaked, ui was VERY popular and high in demand with customers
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

    local palette = {
        window = rgb(9, 11, 10),
        window_border = rgb(12, 13, 13),
        card = rgb(11, 13, 15),
        surface = rgb(12, 14, 16),
        raised = rgb(16, 18, 19),
        border = rgb(18, 20, 22),
        open_border = rgb(41, 44, 43),
        line = rgb(20, 22, 24),
        selected_tab = rgb(13, 16, 15),
        text = rgb(150, 152, 153),
        heading_text = rgb(172, 174, 175),
        brand_text = rgb(182, 184, 184),
        profile_text = rgb(191, 194, 195),
        profile_handle = rgb(69, 71, 73),
        nav_text = rgb(61, 63, 63),
        selected_nav_text = rgb(151, 153, 152),
        muted = rgb(111, 113, 115),
        description = rgb(115, 118, 121),
        search_placeholder = rgb(53, 55, 57),
        search_icon = rgb(77, 79, 81),
        switch_on = rgb(87, 89, 90),
        switch_off = rgb(2, 4, 5),
        knob_off = rgb(58, 60, 61),
        checkbox_off = rgb(21, 24, 25),
        slider_fill = rgb(105, 107, 112),
        slider_thumb = rgb(222, 224, 225),
        slider_value = rgb(76, 78, 80),
        accent = rgb(210, 212, 214),
    }

    local themes = {
        preset = {
            accent = palette.accent,
        }, 

        utility = {
            accent = {
                BackgroundColor3 = {}, 	
                TextColor3 = {}, 
                ImageColor3 = {}, 
                ScrollBarImageColor3 = {} 
            },
        }
    }
    local accent_defaults = setmetatable({}, {__mode = "k"})

    local function accent_color(default)
        local accent = themes.preset.accent
        return accent == palette.accent and default or accent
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

    local _acrylic_dof = nil
    local _acrylic_root = nil

    for _, path in next, library.folders do 
        makefolder(library.directory .. path)
    end

    local flags = library.flags 
    local config_flags = library.config_flags
    local notifications = library.notifications 
    local toggle_preferences = {}
    local section_scopes = setmetatable({}, {__mode = "k"})
    local control_order = setmetatable({}, {__mode = "k"})
    local control_stacks = setmetatable({}, {__mode = "k"})
    local menu_screens = setmetatable({}, {__mode = "k"})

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
        function library:tween(obj, properties, easing_style, time) 
            local tween = tween_service:Create(obj, TweenInfo.new(time or 0.25, easing_style or Enum.EasingStyle.Quint, Enum.EasingDirection.InOut, 0, false, 0), properties):Play()
                
            return tween
        end

        function library:apply_acrylic(frame, transparency)
            return
        end

        function library:resizify(frame) 
            local screen = menu_screens[frame]
            local Frame = Instance.new("TextButton")
            Frame.Position = dim2(1, -10, 1, -10)
            Frame.BorderColor3 = rgb(0, 0, 0)
            Frame.Size = dim2(0, 10, 0, 10)
            Frame.BorderSizePixel = 0
            Frame.BackgroundColor3 = rgb(207, 210, 220)
            Frame.Parent = frame
            Frame.BackgroundTransparency = 1 
            Frame.Text = ""
            Frame.FontFace = fonts.small

            local resizing = false 
            local start_size 
            local start 
            local og_size = frame.Size  

            Frame.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    resizing = true
                    start = input.Position
                    start_size = frame.Size
                end
            end)

            Frame.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    resizing = false
                end
            end)

            library:connection(uis.InputChanged, function(input, game_event) 
                if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local bounds = screen and screen.AbsoluteSize or camera.ViewportSize
                    local viewport_x, viewport_y = bounds.X, bounds.Y
                    if screen then
                        local center = frame.AbsolutePosition - screen.AbsolutePosition + frame.AbsoluteSize * 0.5
                        viewport_x = 2 * min(center.X, bounds.X - center.X)
                        viewport_y = 2 * min(center.Y, bounds.Y - center.Y)
                        viewport_x = max(frame.AbsoluteSize.X, viewport_x)
                        viewport_y = max(frame.AbsoluteSize.Y, viewport_y)
                    end

                    local current_size = dim2(
                        start_size.X.Scale,
                        math.clamp(
                            start_size.X.Offset + (input.Position.X - start.X),
                            min(og_size.X.Offset, viewport_x),
                            viewport_x
                        ),
                        start_size.Y.Scale,
                        math.clamp(
                            start_size.Y.Offset + (input.Position.Y - start.Y),
                            min(og_size.Y.Offset, viewport_y),
                            viewport_y
                        )
                    )

                    library:tween(frame, {Size = current_size}, Enum.EasingStyle.Linear, 0.05)
                end
            end)
        end

        function fag(tbl)
            local Size = 0
            
            for _ in tbl do
                Size = Size + 1
            end
        
            return Size
        end
        
        function library:next_flag()
            local index = fag(library.flags) + 1;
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
            local dragging = false
            local drag_start = nil
            local frame_start = nil
            local input_object = nil

            frame.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    drag_start = vec2(input.Position.X, input.Position.Y)
                    local origin = screen and screen.AbsolutePosition or vec2(0, -gui_offset)
                    frame_start = frame.AbsolutePosition - origin
                        + vec2(frame.AbsoluteSize.X * frame.AnchorPoint.X, frame.AbsoluteSize.Y * frame.AnchorPoint.Y)
                    input_object = input
                end
            end)

            frame.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    if input == input_object or input_object == nil then
                        dragging = false
                        input_object = nil
                    end
                end
            end)

            library:connection(uis.InputChanged, function(input, game_event) 
                if dragging then
                    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                        local viewport = screen and screen.AbsoluteSize or camera.ViewportSize
                        
                        local delta = vec2(input.Position.X - drag_start.X, input.Position.Y - drag_start.Y)
                        
                        local half_width = frame.AbsoluteSize.X * frame.AnchorPoint.X
                        local half_height = frame.AbsoluteSize.Y * frame.AnchorPoint.Y

                        local current_position = dim2(
                            0,
                            clamp(
                                frame_start.X + delta.X,
                                half_width,
                                max(half_width, viewport.X - (frame.AbsoluteSize.X - half_width))
                            ),
                            0,
                            clamp(
                                frame_start.Y + delta.Y,
                                half_height,
                                max(half_height, viewport.Y - (frame.AbsoluteSize.Y - half_height))
                            )
                        )

                        frame.Position = current_position
                        library:close_element()
                    end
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

        function library:load_config(config_json) 
            local success, config = pcall(function() return http_service:JSONDecode(config_json) end)
            if not success then
                warn("The config file format is incorrect.")
                return
            end
            
            for flag, v in pairs(config) do 
                if flag == "config_name_list" then continue end

                local function_set = library.config_flags[flag]
                
                if function_set then 
                    if type(v) == "table" and v["Color"] and v["Transparency"] ~= nil then
                        local color_obj = hex(v["Color"])
                        function_set(color_obj, v["Transparency"])
                    else
                        function_set(v)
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
                    local default = theme == "accent" and accent_defaults[object]
                    local old_color = default and previous == palette.accent and default or previous
                    if object[property] == old_color then
                        object[property] = default and color == palette.accent and default or color
                    end
                end
            end
            themes.preset[theme] = color
        end

        function library:connection(signal, callback)
            local connection = signal:Connect(callback)
            
            insert(library.connections, connection)

            return connection 
        end

        function library:close_element(new_path) 
            local open_element = library.current_open

            if open_element and new_path ~= open_element then
                if open_element.set_visible then
                    open_element.set_visible(false)
                end
                open_element.open = false
            end 

            if not new_path then
                for _, popup in pairs(library.open_popups) do
                    if popup and popup.set_visible then
                        popup.set_visible(false)
                        popup.open = false
                    end
                end
                library.open_popups = {}
            end

            if new_path ~= open_element then 
                library.current_open = new_path or nil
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
                pcall(function() ins[prop] = value end)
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
            
            for index, connection in library.connections do 
                connection:Disconnect() 
                connection = nil 
            end

            if _acrylic_dof then
                _acrylic_dof.Enabled = false
            end
            
            library = nil 
        end
    --
    
    -- Library element functions
        local sidebar_width = 174
        local header_height = 58
        local page_search = setmetatable({}, {__mode = "k"})
        local window_layouts = setmetatable({}, {__mode = "k"})
        local page_windows = setmetatable({}, {__mode = "k"})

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

        local function round_panel(parent, radius, stroke)
            library:create("UICorner", {Parent = parent, CornerRadius = dim(0, radius)})
            if stroke then
                library:create("UIStroke", {
                    Parent = parent, Color = stroke, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                })
            end
        end

        local function refresh_search(window)
            local holder = window.selected_tab and window.selected_tab[4]
            local page = holder and holder:FindFirstChildOfClass("ScrollingFrame")
            if page and page_search[page] then
                page_search[page](string.lower(window.items.search.Text):match("^%s*(.-)%s*$"))
            end
        end

        local function place_popup(popup, anchor, width, height)
            local screen = library.items
            local origin = anchor.AbsolutePosition - screen.AbsolutePosition
            local bounds = screen.AbsoluteSize
            local below = origin.Y + anchor.AbsoluteSize.Y + 6
            local y = below + height <= bounds.Y and below or origin.Y - height - 6
            popup.Position = dim_offset(
                clamp(origin.X, 0, max(0, bounds.X - width)),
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
                    part.Material = Enum.Material.Neon
                    part.Color = rgb(207, 210, 220)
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
                Name = "\0", Enabled = true, ZIndexBehavior = Enum.ZIndexBehavior.Global,
                ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
                SafeAreaCompatibility = Enum.SafeAreaCompatibility.None, ResetOnSpawn = false,
            })
            parent_menu(library.items)
            local screen = library.items
            local state = {single_column = false, pages = {}, touch = uis.TouchEnabled}
            window_layouts[cfg] = state

            library.other = library:create("ScreenGui", {
                Parent = library.items.Parent, Name = "\0", Enabled = false,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, ResetOnSpawn = false,
            })
            library.notifications_gui = library:create("ScreenGui", {
                Parent = library.items.Parent, Name = "\0", Enabled = true,
                ZIndexBehavior = Enum.ZIndexBehavior.Global, IgnoreGuiInset = true, ResetOnSpawn = false,
            })

            local items = cfg.items
            items.main = library:create("Frame", {
                Parent = screen, Size = cfg.size, Name = "Millenium",
                Position = dim2(0.5, 0, 0.5, 0), AnchorPoint = vec2(0.5, 0.5),
                BorderSizePixel = 0, BackgroundColor3 = palette.window,
            })
            menu_screens[items.main] = screen
            round_panel(items.main, 13, palette.window_border)
            library:apply_acrylic(items.main)

            items.side_frame = library:create("Frame", {
                Parent = items.main, Name = "Sidebar", Size = dim2(0, sidebar_width, 1, 0),
                BorderSizePixel = 0, BackgroundColor3 = palette.window,
            })
            round_panel(items.side_frame, 13)
            local sidebar_fill = library:create("Frame", {
                Parent = items.side_frame, Position = dim2(1, -13, 0, 0),
                Size = dim2(0, 13, 1, 0), BackgroundColor3 = palette.window, BorderSizePixel = 0,
            })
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
            round_panel(items.profile, 9, palette.border)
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
                Parent = items.main, Name = "SearchBox", BackgroundColor3 = palette.surface,
                BorderSizePixel = 0, AnchorPoint = vec2(1, 0), Position = dim2(1, -15, 0, 12),
                Size = dim2(0.43, -(sidebar_width + 26) * 0.43, 0, 35),
            })
            round_panel(search_box, 9, palette.border)
            local search_icon = library:create("Frame", {
                Parent = search_box, Name = "SearchIcon", BackgroundTransparency = 1,
                AnchorPoint = vec2(0, 0.5), Size = dim_offset(18, 18), Position = dim2(0, 12, 0.5, 0),
            })
            local lens = library:create("Frame", {
                Parent = search_icon, Name = "Lens", BackgroundTransparency = 1,
                Position = dim_offset(1, 1), Size = dim_offset(13, 13),
            })
            round_panel(lens, 7)
            library:create("UIStroke", {
                Parent = lens, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = palette.search_icon, Thickness = 1.5,
            })
            local handle = library:create("Frame", {
                Parent = search_icon, Name = "Handle", BackgroundColor3 = palette.search_icon, BorderSizePixel = 0,
                AnchorPoint = vec2(0.5, 0.5), Position = dim_offset(14, 14), Size = dim_offset(7, 2), Rotation = 45,
            })
            round_panel(handle, 2)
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
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                })
            end

            items.content = library:create("Frame", {
                Parent = items.main, Name = "Content", BackgroundTransparency = 1, BorderSizePixel = 0,
            })
            local function layout()
                local size = items.main.AbsoluteSize
                local compact = size.X < 515 or (state.touch and size.Y < 360)
                local navigation_width = compact and 0 or (state.touch and size.X < 800 and 150 or sidebar_width)
                local navigation_height = compact and 92 or 0
                local top = navigation_height + (compact and 48 or header_height)
                local footer = items.info and 25 or 8

                items.side_frame.Size = compact and dim2(1, 0, 0, navigation_height) or dim2(0, navigation_width, 1, 0)
                sidebar_fill.Position = compact and dim2(0, 0, 1, -13) or dim2(1, -13, 0, 0)
                sidebar_fill.Size = compact and dim2(1, 0, 0, 13) or dim2(0, 13, 1, 0)
                sidebar_divider.Position = compact and dim2(0, 0, 1, -1) or dim2(1, -1, 0, 0)
                sidebar_divider.Size = compact and dim2(1, 0, 0, 1) or dim2(0, 1, 1, 0)
                local brand_area = compact and size.X - compact_profile_width - 10 or navigation_width
                local label_width = min(brand_text_width, max(0, brand_area - logo_size - logo_gap - 12))
                local brand_left = max(0, (brand_area - logo_size - logo_gap - label_width - logo_left_space + title_right_space) / 2)
                local brand_top = compact and 5 or 10
                items.title.Position = dim_offset(brand_left, brand_top)
                items.title.Size = dim_offset(logo_size, logo_size)
                brand_label.Position = dim_offset(brand_left + logo_size + logo_gap, brand_top)
                brand_label.Size = dim_offset(label_width, logo_size)

                items.button_holder.Position = dim_offset(0, compact and 45 or header_height + 5)
                items.button_holder.Size = compact and dim2(1, 0, 0, 44) or dim2(1, -1, 1, -145)
                items.button_holder.ScrollingDirection = compact and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
                items.button_holder.AutomaticCanvasSize = compact and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
                nav_layout.FillDirection = compact and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical

                items.profile.AnchorPoint = compact and vec2(1, 0) or vec2(0, 1)
                items.profile.Position = compact and dim2(1, -10, 0, 5) or dim2(0, 10, 1, -12)
                items.profile.Size = compact and dim_offset(compact_profile_width, 36) or dim2(1, -21, 0, 55)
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
                local split_width = navigation_width + 26
                items.multi_holder.Position = dim_offset(navigation_width + 13, navigation_height)
                items.multi_holder.Size = dim2(1 - search_share, -split_width * (1 - search_share), 0, compact and 48 or header_height)
                search_box.Position = dim2(1, -15, 0, navigation_height + (compact and 6 or 12))
                search_box.Size = dim2(search_share, -split_width * search_share, 0, 35)
                items.content.Position = dim_offset(navigation_width + 9, top)
                items.content.Size = dim2(1, -navigation_width - 17, 1, -top - footer)
                if items.info then
                    items.info.Position = dim2(0, navigation_width + 15, 1, -3)
                    items.info.Size = dim2(1, -navigation_width - 30, 0, 20)
                end

                local single_column = compact and size.X < 580
                if state.compact ~= compact or state.single_column ~= single_column then
                    state.compact, state.single_column = compact, single_column
                    items.button_holder.CanvasPosition = vec2()
                    for _, refresh in ipairs(state.pages) do refresh() end
                    for _, refresh in ipairs(state.tabs) do refresh() end
                end
            end

            local function fit_window()
                local bounds = screen.AbsoluteSize
                if bounds.X <= 1 or bounds.Y <= 1 then return end
                local width = max(1, bounds.X - (bounds.X < 600 and 16 or 24))
                local height = max(1, bounds.Y - (bounds.Y < 400 and 12 or 24))
                local desired_width = bounds.X * cfg.size.X.Scale + cfg.size.X.Offset
                local desired_height = bounds.Y * cfg.size.Y.Scale + cfg.size.Y.Offset
                if state.touch then
                    desired_width = max(desired_width, min(820, width))
                    desired_height = max(desired_height, min(650, height))
                end
                items.main.Size = dim_offset(clamp(desired_width, 1, width), clamp(desired_height, 1, height))
                items.main.Position = dim2(0.5, 0, 0.5, 0)
                layout()
                library:close_element()
            end

            state.tabs = {}
            library:connection(screen:GetPropertyChangedSignal("AbsoluteSize"), fit_window)
            library:connection(items.main:GetPropertyChangedSignal("AbsoluteSize"), layout)
            fit_window()
            task.spawn(load_logo, items.title, screen)

            library:connection(items.search:GetPropertyChangedSignal("Text"), function()
                library:close_element()
                refresh_search(cfg)
            end)
            if not state.touch then
                library:draggify(items.main)
                library:resizify(items.main)
            end

            function cfg.toggle_menu(bool)
                library.items.Enabled = bool
                if _acrylic_dof then _acrylic_dof.Enabled = bool end
            end

            return setmetatable(cfg, library)
        end

        function library:tab(properties)
            local cfg = {
                name = properties.name or properties.Name or "visuals",
                icon = properties.icon or properties.Icon or "rbxassetid://6034767608",
                tabs = properties.tabs or properties.Tabs or {"Main", "Misc.", "Settings"},
                pages = {},
                items = {},
            }
            local items = cfg.items
            local state = window_layouts[self]
            items.tab_holder = library:create("Frame", {
                Name = "TabContent", BackgroundTransparency = 1, Visible = false, Size = dim2(1, 0, 1, 0),
            })

            items.button = library:create("TextButton", {
                Parent = self.items.button_holder, Name = cfg.name, Text = "",
                AutoButtonColor = false, BackgroundColor3 = palette.selected_tab, BackgroundTransparency = 1,
                BorderSizePixel = 0, Size = dim2(1, 0, 0, 39),
            })
            round_panel(items.button, 7)
            local selected = library:create("Frame", {
                Parent = items.button, Name = "SelectionIndicator", Visible = false,
                Size = dim_offset(3, 17), Position = dim2(0, 1, 0.5, -8),
                BackgroundColor3 = themes.preset.accent, BorderSizePixel = 0,
            })
            round_panel(selected, 2)
            library:apply_theme(selected, "accent", "BackgroundColor3")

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

            items.multi_section_button_holder = library:create("ScrollingFrame", {
                Name = "SubTabButtons", Visible = false, BackgroundTransparency = 1, BorderSizePixel = 0,
                Position = dim2(0, 0, 0.5, -18), Size = dim2(1, 0, 0, 38), CanvasSize = dim2(),
                ScrollBarThickness = 0, AutomaticCanvasSize = Enum.AutomaticSize.X,
                ScrollingDirection = Enum.ScrollingDirection.X,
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
                round_panel(data.button, 7)
                library:create("UIPadding", {
                    Parent = data.button, PaddingLeft = dim(0, 12), PaddingRight = dim(0, 12),
                })
                data.accent = library:create("Frame", {
                    Parent = data.button, Position = dim2(0.5, -7, 1, -3), Size = dim_offset(14, 2),
                    BorderSizePixel = 0, BackgroundColor3 = themes.preset.accent, BackgroundTransparency = 1,
                })
                round_panel(data.accent, 1)
                library:apply_theme(data.accent, "accent", "BackgroundColor3")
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
                multi_items.button, multi_items.name, multi_items.accent, multi_items.tab = data.button, data.text, data.accent, data.page
                page_windows[data.page] = state
                data.parent = data:sub_tab({}).items.tab_parent

                function data.open_page()
                    local previous = cfg.current_multi
                    if previous then
                        previous.text.TextColor3 = palette.nav_text
                        previous.button.BackgroundTransparency = 1
                        previous.accent.BackgroundTransparency = 1
                        previous.page.Visible = false
                        previous.page.Parent = library.cache
                    end
                    data.text.TextColor3 = palette.selected_nav_text
                    data.button.BackgroundTransparency = 0
                    data.accent.BackgroundTransparency = 0
                    data.page.Parent = items.tab_holder
                    data.page.Visible = true
                    cfg.current_multi = data
                    library:close_element()
                    if items.tab_holder.Visible then refresh_search(self) end
                end
                data.button.Activated:Connect(data.open_page)
                insert(cfg.pages, data)
            end

            if cfg.pages[1] then cfg.pages[1].open_page() end

            function cfg.open_tab()
                local previous = self.selected_tab
                if previous and previous[1] == items.button then return end
                if previous then
                    previous[1].BackgroundTransparency = 1
                    previous.indicator.Visible = false
                    previous[2].ImageColor3 = palette.muted
                    previous[3].TextColor3 = palette.nav_text
                    previous[4].Visible = false
                    previous[4].Parent = library.cache
                    previous[5].Visible = false
                    previous[5].Parent = library.cache
                end
                items.button.BackgroundTransparency = 0
                selected.Visible = true
                items.icon.ImageColor3 = themes.preset.accent
                items.name.TextColor3 = palette.selected_nav_text
                items.tab_holder.Parent = self.items.content
                items.tab_holder.Visible = true
                items.multi_section_button_holder.Parent = self.items.multi_holder
                items.multi_section_button_holder.Visible = true
                self.selected_tab = {
                    items.button, items.icon, items.name, items.tab_holder, items.multi_section_button_holder,
                    indicator = selected,
                }
                library:close_element()
                refresh_search(self)
            end
            items.button.Activated:Connect(cfg.open_tab)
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

        local page_rows = setmetatable({}, {__mode = "k"})
        local column_rows = setmetatable({}, {__mode = "k"})
        local layouts_by_page = setmetatable({}, {__mode = "k"})

        local function contains_text(value, query)
            return string.find(string.lower(value), query, 1, true) ~= nil
        end

        local function place_card(row, outline, order, visible)
            local lane = row.page.single_column and 1 or (visible - 1) % 2 + 1
            outline.LayoutOrder = order
            outline.Parent = row.lanes[lane]
        end

        local function size_lanes(row)
            row.lanes[1].Size = row.page.single_column and dim2(1, 0, 0, 0) or dim2(0.5, -5.5, 0, 0)
            row.lanes[2].Visible = not row.page.single_column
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
                        for _, row in ipairs(layout.rows) do size_lanes(row) end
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
                Padding = dim(0, 11), SortOrder = Enum.SortOrder.LayoutOrder,
            })
            local row = {page = layout, frame = parent, cards = {}, lanes = {}}
            for i = 1, 2 do
                row.lanes[i] = library:create("Frame", {
                    Parent = parent, Name = "SectionColumn" .. i,
                    BackgroundTransparency = 1, LayoutOrder = i,
                    Size = dim2(0.5, -5.5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0,
                })
                library:create("UIListLayout", {
                    Parent = row.lanes[i], Padding = dim(0, 11), SortOrder = Enum.SortOrder.LayoutOrder,
                })
            end
            page_rows[parent] = row
            insert(layout.rows, row)
            size_lanes(row)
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
            local closed_height = header + toolbar_height
            local custom_icon = properties.icon or properties.Icon
            local card = {items = items, expanded = not not cfg.default}
            local scope = {enabled = not cfg.fading_toggle or not not cfg.default, toggles = {}}

            items.outline = library:create("Frame", {
                Parent = row and row.lanes[1] or self.items.column, Name = "Section",
                Size = dim2(1, 0, 0, closed_height), BorderSizePixel = 0, BackgroundColor3 = palette.card,
            })
            round_panel(items.outline, 10, palette.border)
            local outline_stroke = items.outline:FindFirstChildOfClass("UIStroke")
            items.inline = library:create("Frame", {
                Parent = items.outline, Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1,
            })

            items.button = library:create("TextButton", {
                Parent = items.inline, Name = "Disclosure", Text = "", AutoButtonColor = false,
                BackgroundTransparency = 1, Size = dim2(1, 0, 0, closed_height),
            })
            items.section_title = library:create("TextLabel", {
                Parent = items.button, Name = "Title", Text = cfg.name, FontFace = fonts.small,
                BackgroundTransparency = 1, TextColor3 = palette.heading_text, TextSize = 17,
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                Position = dim_offset(13, 7), Size = dim2(1, -26, 0, 30),
            })
            if header == 60 then
                items.description = library:create("TextLabel", {
                    Parent = items.button, Name = "Description", Text = description, FontFace = fonts.small,
                    BackgroundTransparency = 1, TextColor3 = palette.description, TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    Position = dim_offset(13, 35), Size = dim2(1, -26, 0, 18),
                })
            end

            library:create("Frame", {
                Parent = items.button, Position = dim_offset(0, header), Size = dim2(1, 0, 0, 1),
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
                    Position = dim_offset((i - 1) * 4, 4), Size = dim_offset(7, 2), Rotation = i == 1 and 45 or -45,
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
            accent_defaults[items.toggle] = palette.switch_on
            library:apply_theme(items.toggle, "accent", "BackgroundColor3")

            items.scrolling = library:create("Frame", {
                Parent = items.inline, Name = "Details", Position = dim_offset(0, closed_height),
                Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1,
            })
            items.elements = library:create("Frame", {
                Parent = items.scrolling, Name = "Controls", Position = dim_offset(13, 2),
                Size = dim2(1, -26, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
            })
            section_scopes[items.elements] = scope
            control_order[items.elements] = 0
            library:create("UIListLayout", {
                Parent = items.elements, Padding = dim(0, 5), SortOrder = Enum.SortOrder.LayoutOrder,
            })

            local function fit_section()
                local height = items.elements.AbsoluteSize.Y + 11
                items.scrolling.Size = dim2(1, 0, 0, height)
                items.outline.Size = dim2(1, 0, 0, closed_height + (items.scrolling.Visible and height or 0))
            end

            function card.show_details(open)
                items.scrolling.Visible = open
                chevron.Rotation = open and 180 or 0
                items.outline.BackgroundColor3 = open and palette.surface or palette.card
                outline_stroke.Color = open and palette.open_border or palette.border
                fit_section()
            end

            local function render_switch()
                items.toggle.BackgroundColor3 = scope.enabled and accent_color(palette.switch_on) or palette.switch_off
                items.toggle_circle.BackgroundColor3 = scope.enabled and palette.accent or palette.knob_off
                items.toggle_circle.Position = scope.enabled and dim2(1, -knob_size - 3, 0, 3) or dim_offset(3, 3)
            end

            local function toggle_section(enabled)
                scope.enabled = not not enabled
                if cfg.fading_toggle then cfg.default = scope.enabled end
                render_switch()
                local changed = {}
                for _, sync in ipairs(scope.toggles) do
                    local notify = sync()
                    if notify then insert(changed, notify) end
                end
                for _, notify in ipairs(changed) do
                    local ok, err = pcall(notify)
                    if not ok then warn(err) end
                end
            end

            if cfg.fading_toggle then cfg.toggle_section = toggle_section end
            items.toggle.Activated:Connect(function() toggle_section(not scope.enabled) end)
            items.button.Activated:Connect(function()
                library:close_element()
                card.expanded = not items.scrolling.Visible
                card.show_details(card.expanded)
            end)
            library:connection(items.elements:GetPropertyChangedSignal("AbsoluteSize"), fit_section)

            render_switch()
            card.show_details(card.expanded)
            if row then
                local order = #row.cards + 1
                insert(row.cards, card)
                if row.page.query ~= "" then
                    refresh_page(row.page)
                else
                    place_card(row, items.outline, order, order)
                    row.frame.Visible = true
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
                            ImageColor3 = palette.window;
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
                            BackgroundColor3 = palette.accent
                        });
                        
                        library:create( "UICorner" , {
                            Parent = items[ "circle" ];
                            CornerRadius = dim(0, 999)
                        });                        
                    end 
                --                
            end;
            
            function cfg.set(bool)
                cfg.enabled = bool
                
                if cfg.type == "checkbox" then 
                    library:tween(items[ "tick" ], {Rotation = bool and 0 or 45, ImageTransparency = bool and 0 or 1})
                    library:tween(items[ "toggle_button" ], {BackgroundColor3 = bool and themes.preset.accent or palette.checkbox_off})
                    library:tween(items[ "outline" ], {BackgroundColor3 = bool and themes.preset.accent or palette.checkbox_off})
                else
                    local track = bool and palette.switch_on or palette.switch_off
                    library:tween(items[ "toggle_button" ], {BackgroundColor3 = track}, Enum.EasingStyle.Quad)
                    library:tween(items[ "inline" ], {BackgroundColor3 = track}, Enum.EasingStyle.Quad)
                    library:tween(items[ "circle" ], {BackgroundColor3 = bool and palette.accent or palette.knob_off, Position = bool and dim2(1, -14, 0, 2) or dim2(0, 2, 0, 2)}, Enum.EasingStyle.Quad)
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
                    BackgroundColor3 = rgb(31, 34, 44)  -- NEW: --lift
                });
            end

            cfg.set(cfg.default)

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
                    BackgroundColor3 = palette.raised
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
                accent_defaults[items.fill] = palette.slider_fill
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

            function cfg.set(value)
                cfg.value = clamp(library:round(value, cfg.interval), cfg.min, cfg.max)

                local progress = (cfg.value - cfg.min) / (cfg.max - cfg.min)
                library:tween(items[ "fill" ], {Size = dim2(progress, 0, 1, 0)}, Enum.EasingStyle.Linear, 0.05)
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
                    BackgroundColor3 = rgb(31, 34, 44)  -- NEW: --lift
                });
            end 

            cfg.set(cfg.default)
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
                searchable = options.searchable or false;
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

                library:create("UICorner", {
                    Parent = items["dropdown"];
                    CornerRadius = dim(0, 5);
                });

                library:create("UIStroke", {
                    Parent = items["dropdown"];
                    Color = palette.border;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                });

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

                items["dropdown_holder"] = library:create("Frame", {
                    Parent = items["dropdown_object"];
                    Name = "\0";
                    BackgroundTransparency = 0;
                    Position = dim2(0, 0, 0, header_height + 6);
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = cfg.scrolling and Enum.AutomaticSize.None or Enum.AutomaticSize.Y;
                    Visible = false;
                    BackgroundColor3 = palette.raised;
                });

                library:create("UICorner", {
                    Parent = items["dropdown_holder"];
                    CornerRadius = dim(0, 5);
                });

                library:create("UIStroke", {
                    Parent = items["dropdown_holder"];
                    Color = palette.border;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                });

                if cfg.searchable then
                    items["search_holder"] = library:create("Frame", {
                        Parent = items["dropdown_holder"];
                        Size = dim2(1, 0, 0, 24);
                        BackgroundColor3 = rgb(20, 20, 20);
                        BorderSizePixel = 0;
                    });

                    library:create("UICorner", {
                        Parent = items["search_holder"];
                        CornerRadius = dim(0, 4);
                    });

                    items["search_box"] = library:create("TextBox", {
                        FontFace = fonts.small;
                        Text = "";
                        Parent = items["search_holder"];
                        PlaceholderText = "Search...";
                        PlaceholderColor3 = palette.muted;
                        TextColor3 = palette.text;
                        BorderSizePixel = 0;
                        Size = dim2(1, -10, 1, 0);
                        Position = dim2(0, 5, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        TextSize = 13;
                        ClearTextOnFocus = false;
                    });
                end

                local scroll_offset = cfg.searchable and 28 or 0

                if cfg.scrolling then
                    local max_height = cfg.max_visible_items * 28
                    items["scroll_frame"] = library:create("ScrollingFrame", {
                        Parent = items["dropdown_holder"];
                        Size = dim2(1, 0, 0, max_height);
                        Position = dim2(0, 0, 0, scroll_offset);
                        BackgroundTransparency = 1;
                        BorderSizePixel = 0;
                        ScrollBarThickness = 3;
                        ScrollBarImageColor3 = rgb(100, 100, 100);
                        ScrollBarImageTransparency = 0;
                        AutomaticCanvasSize = Enum.AutomaticSize.Y;
                        CanvasSize = dim2(0, 0, 0, 0);
                        ElasticBehavior = Enum.ElasticBehavior.Never;
                    });

                    items["dropdown_holder"].Size = dim2(1, 0, 0, max_height + scroll_offset)
                    items["dropdown_holder"].AutomaticSize = Enum.AutomaticSize.None
                else
                    items["scroll_frame"] = library:create("Frame", {
                        Parent = items["dropdown_holder"];
                        Size = dim2(1, 0, 0, 0);
                        Position = dim2(0, 0, 0, scroll_offset);
                        BackgroundTransparency = 1;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                    });
                end

                library:create("UIListLayout", {
                    Parent = items["scroll_frame"];
                    Padding = dim(0, 0);
                    SortOrder = Enum.SortOrder.LayoutOrder;
                });
            end

            function cfg.render_option(text)
                local button = library:create("TextButton", {
                    FontFace = fonts.small;
                    TextColor3 = palette.muted;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = text;
                    Parent = items["scroll_frame"];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 28);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    AutoButtonColor = false;
                    BorderSizePixel = 0;
                    TextSize = 13;
                    BackgroundColor3 = rgb(207, 210, 220);
                });

                library:create("UIPadding", {
                    Parent = button;
                    PaddingTop = dim(0, 1);
                    PaddingLeft = dim(0, 5);
                });

                return button
            end

            function cfg.filter_options(search)
                for _, option in cfg.option_instances do
                    local text_lower = option.Text:lower()
                    local search_lower = search:lower()
                    option.Visible = search == "" or text_lower:find(search_lower, 1, true) ~= nil
                end
            end

            function cfg.set_visible(bool)
                if bool then
                    for _, option in cfg.option_instances do
                        option.Visible = true
                    end
                end

                items["dropdown_holder"].Visible = bool

                if cfg.searchable and bool and items["search_box"] then
                    items["search_box"].Text = ""
                    cfg.filter_options("")
                    task.wait(0.1)
                    items["search_box"]:CaptureFocus()
                end
            end

            function cfg.set(value)
                local selected = {}
                local isTable = type(value) == "table"

                for _, option in cfg.option_instances do 
                    option.TextColor3 = palette.muted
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
                                option.TextColor3 = rgb(255, 255, 255)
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
                                option.TextColor3 = rgb(255, 255, 255)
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
                            option.TextColor3 = rgb(255, 255, 255)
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
                    cfg.y_size += 28
                    insert(cfg.option_instances, button)

                    button.MouseButton1Down:Connect(function()
                        if cfg.multi then 
                            cfg.set(button.Text)
                        else 
                            cfg.set_visible(false)
                            cfg.open = false 
                            cfg.set(button.Text)
                        end
                    end)

                    button.MouseEnter:Connect(function()
                        local isSelected = cfg.multi and find(cfg.multi_items, button.Text) or (not cfg.multi and flags[cfg.flag] == button.Text)
                        if isSelected then return end
                        library:tween(button, {TextColor3 = rgb(225, 225, 225)})
                    end)

                    button.MouseLeave:Connect(function()
                        local isSelected = cfg.multi and find(cfg.multi_items, button.Text) or (not cfg.multi and flags[cfg.flag] == button.Text)
                        if isSelected then return end
                        library:tween(button, {TextColor3 = palette.muted})
                    end)
                end
            end

            items["dropdown"].MouseButton1Click:Connect(function()
                cfg.open = not cfg.open 
                cfg.set_visible(cfg.open)
            end)

            if cfg.searchable then
                items["search_box"]:GetPropertyChangedSignal("Text"):Connect(function()
                    cfg.search_text = items["search_box"].Text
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
                    BackgroundColor3 = rgb(31, 34, 44);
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
            cfg.set(cfg.default)
                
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
                    BackgroundColor3 = rgb(31, 34, 44)  -- NEW: --lift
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
                        BackgroundColor3 = rgb(18, 18, 23);  -- NEW: --surface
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
                
                if not (self.sanity and library.current_open == self and self.open) then 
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
            
            cfg.set(cfg.color, cfg.alpha)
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
                    Size = dim2(1, -4, 0, 30);
                    BackgroundTransparency = 0;
                    BackgroundColor3 = palette.raised  -- NEW: --lift
                }); 

                library:create( "UICorner" , {
                    Parent = items[ "input" ];
                    CornerRadius = dim(0, 3)
                });                
                
                library:create( "UIPadding" , {
                    Parent = items[ "right_components" ];
                    PaddingTop = dim(0, 4);
                    PaddingRight = dim(0, 4)
                });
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
                cfg.set(items[ "input" ].Text) 
            end)

            items[ "input" ].Focused:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = palette.text})
            end)

            items[ "input" ].FocusLost:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = palette.muted})
            end)
                
            if cfg.default then 
                cfg.set(cfg.default) 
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
                        Color = rgb(24, 24, 24);
                        Enabled = true;
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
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

                    library:create("UIStroke", {
                        Parent = items["outline"];
                        Color = palette.line;
                        Enabled = true;
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    })
                    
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
                    v.TextColor3 = palette.muted
                end 

                cfg.hold_instances[path].TextColor3 = themes.preset.accent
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
            
            cfg.set({mode = cfg.mode, active = cfg.active, key = cfg.key})           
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
                
                library:create( "UICorner" , {
                    Parent = items[ "button" ];
                    CornerRadius = dim(0, 3)
                });
                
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

            items[ "button" ].MouseButton1Click:Connect(function()
                if options.confirm then
                    if confirming then
                        confirming = false
                        if confirm_thread then task.cancel(confirm_thread) confirm_thread = nil end
                        items[ "name" ].Text = original_name
                        items[ "name" ].TextColor3 = palette.text
                        cfg.callback()
                    else
                        confirming = true
                        items[ "name" ].Text = confirm_text
                        items[ "name" ].TextColor3 = rgb(255, 60, 60)

                        confirm_thread = task.delay(1, function()
                            confirming = false
                            confirm_thread = nil
                            items[ "name" ].Text = original_name
                            items[ "name" ].TextColor3 = palette.text
                        end)
                    end
                else
                    cfg.callback()
                    items[ "name" ].TextColor3 = themes.preset.accent
                    library:tween(items[ "name" ], {TextColor3 = palette.text})
                end
            end)
            
            return setmetatable(cfg, library)
        end 

        function library:settings(options)
            local cfg = {open = false, items = {}, sanity = true}
            local owner = self.items
            local right = owner.right_components
            local component = right or owner.name or owner.button or owner.list or owner.colorpicker
            local root = component
            while root and not control_stacks[root] and not control_order[root.Parent] do
                root = root.Parent
            end

            local host = owner.elements
            if not root and not host then
                root = owner.toggle or owner.slider_object or owner.textbox or owner.keybind_element
                    or owner.label or owner.dropdown_object or owner.button_element or owner.list or component
            end
            if root then
                host = control_stacks[root]
                if not host then
                    host = library:create("Frame", {
                        Parent = root.Parent, Name = "ControlStack", BackgroundTransparency = 1,
                        BorderSizePixel = 0, Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                        LayoutOrder = root.LayoutOrder,
                    })
                    library:create("UIListLayout", {
                        Parent = host, SortOrder = Enum.SortOrder.LayoutOrder, Padding = dim(0, 4),
                    })
                    control_stacks[root] = host
                    root.Parent = host
                    root.LayoutOrder = 0
                end
            end

            if not right then
                right = library:create("Frame", {
                    Parent = owner.button or root or component or host, BackgroundTransparency = 1,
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
            items.outline = library:create("Frame", {
                Parent = host, Name = "InlineSettings", Visible = false, BorderSizePixel = 0,
                Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = #host:GetChildren(), BackgroundColor3 = palette.raised,
            })
            round_panel(items.outline, 7, palette.line)
            items.inline = library:create("Frame", {
                Parent = items.outline, BorderSizePixel = 0, BackgroundTransparency = 1,
                Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            })
            library:create("UIPadding", {
                Parent = items.inline, PaddingTop = dim(0, 7), PaddingBottom = dim(0, 7),
                PaddingLeft = dim(0, 9), PaddingRight = dim(0, 9),
            })
            items.elements = library:create("Frame", {
                Parent = items.inline, Name = "Controls", BackgroundTransparency = 1,
                Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            })
            control_order[items.elements] = 0
            section_scopes[items.elements] = find_section(host)
            library:create("UIListLayout", {
                Parent = items.elements, Padding = dim(0, 5), SortOrder = Enum.SortOrder.LayoutOrder,
            })

            local size = uis.TouchEnabled and 28 or 22
            items.tick = library:create("ImageButton", {
                Parent = right, Name = "Settings", Image = "rbxassetid://101463883805422",
                AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0,
                Size = dim_offset(size, size), ImageColor3 = palette.muted,
            })

            function cfg.set_visible(bool)
                if not bool then library:close_element() end
                cfg.open = not not bool
                items.outline.Visible = cfg.open
                items.tick.ImageColor3 = cfg.open and themes.preset.accent or palette.muted
            end

            items.tick.Activated:Connect(function()
                cfg.set_visible(not cfg.open)
            end)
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

                        library:tween(name, {TextColor3 = rgb(200, 200, 200)})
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
            window:seperator({name = "Settings"})
            local main = window:tab({name = "Configs", tabs = {"Main"}})
            
            local column = main:column({})
            local section = column:section({name = "Configs", size = 1, default = true, icon = "rbxassetid://139628202576511"})
            
            config_holder = section:list({
                options = {}, 
                callback = function(option) 
                    flags["config_name_text"] = option
                    library.config_flags["config_name_text"](option)
                end, 
                flag = "config_name_list"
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
            
            local column2 = main:column({})
            local section2 = column2:section({name = "Settings", size = 1, default = true, icon = "rbxassetid://75339943202126"})
            
            section2:textbox({
                name = "Config Name:", 
                flag = "config_name_text",
                placeholder = "Enter config name..."
            })
            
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
            
            section2:label({name = "", seperator = true})
            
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
		
		    for i, v in notifications.notifs do
		        local Position = vec2(1, offset)
		        library:tween(
		            v,
		            { Position = dim2(1, -20, 0, offset) },
		            Enum.EasingStyle.Quad,
		            0.4
		        )
		
		        offset += (v.AbsoluteSize.Y + 10)
		    end
		
		    return offset
		end

        
        function notifications:fade(path, is_fading)
            local fading = is_fading and 1 or 0
            
            library:tween(path, {BackgroundTransparency = fading}, Enum.EasingStyle.Quad, 1)

            for _, instance in path:GetDescendants() do 
                if not instance:IsA("GuiObject") then 
                    if instance:IsA("UIStroke") then
                        library:tween(instance, {Transparency = fading}, Enum.EasingStyle.Quad, 1)
                    end
        
                    continue
                end 
        
                if instance:IsA("TextLabel") then
                    library:tween(instance, {TextTransparency = fading})
                elseif instance:IsA("Frame") then
                    library:tween(instance, {BackgroundTransparency = instance.Transparency and 0.6 and is_fading and 1 or 0.6}, Enum.EasingStyle.Quad, 1)
                end
            end
        end 
        
        function notifications:create_notification(options)
            local cfg = {
                name = options.name or "This is a title!";
                info = options.info or "This is extra info!";
                lifetime = options.lifetime or 3;
                items = {};
                outline;
            }

            local items = cfg.items; do 
                items[ "notification" ] = library:create( "Frame" , {
                    Parent = library[ "notifications_gui" ];
                    Size = dim2(0, 210, 0, 53);
                    Name = "\0";
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AnchorPoint = vec2(1, 0);
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(10, 11, 16);  -- NEW: --bg
                    BackgroundTransparency = 0;
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(46, 49, 62);  -- NEW: --stroke
                    Parent = items[ "notification" ];
                    Transparency = 1;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });

                library:apply_acrylic(items["notification"])
                
                items[ "title" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(235, 237, 244);  -- NEW: --text
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "notification" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 7, 0, 6);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 13;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "notification" ];
                    CornerRadius = dim(0, 3)
                });
                
                items[ "info" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(105, 105, 105);  -- NEW: text-sub
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.info;
                    Parent = items[ "notification" ];
                    Name = "\0";
                    Position = dim2(0, 9, 0, 22);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    TextWrapped = true;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 13;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 17);
                    PaddingRight = dim(0, 8);
                    Parent = items[ "info" ]
                });
                
                items[ "bar" ] = library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "notification" ];
                    Name = "\0";
                    Position = dim2(0, 8, 1, -6);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 0, 5);
                    BackgroundTransparency = 1;
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.accent
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "bar" ];
                    CornerRadius = dim(0, 999)
                });
                
                library:create( "UIPadding" , {
                    PaddingRight = dim(0, 8);
                    Parent = items[ "notification" ]
                });
            end
            
            local index = #notifications.notifs + 1
            notifications.notifs[index] = items[ "notification" ]

            notifications:fade(items[ "notification" ], false)
            
            local offset = notifications:refresh_notifs()

            items["notification"].Position = dim2(1, 300, 0, offset)

            library:tween(
			    items["notification"],
			    { Position = dim2(1, -20, 0, offset) },
			    Enum.EasingStyle.Quad,
			    0.6
			)
            library:tween(items[ "bar" ], {Size = dim2(1, -8, 0, 5)}, Enum.EasingStyle.Quad, cfg.lifetime)

            task.spawn(function()
                task.wait(cfg.lifetime)
                notifications.notifs[index] = nil
                notifications:fade(items[ "notification" ], true)
                library:tween(
				    items["notification"],
				    { Position = dim2(1, 300, 0, items["notification"].Position.Y.Offset) },
				    Enum.EasingStyle.Quad,
				    1
				)
                task.wait(1)
                items[ "notification" ]:Destroy() 
            end)
        end
    --
-- 


-- Shared control geometry. Names never share the selected-value hit area.
local function layout_control(control, kind)
    local items = control.items
    local name, info = items.name, items.info
    local root = items.toggle or items.slider_object or items.textbox or items.keybind_element or items.label or items.dropdown_object
    if not root or not name then return end
    root.AutomaticSize = kind == "dropdown" and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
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
    local function refresh()
        if busy or not root.Parent then return end
        busy = true
        local reserve = list and list.AbsoluteContentSize.X + 12 or 0
        local bottom
        if kind == "dropdown" then
            name.Size = dim2(1, -10, 0, 0)
            local y = math.max(20, name.AbsoluteSize.Y) + 8
            items.dropdown.AnchorPoint = vec2(0, 0)
            items.dropdown.Position = dim2(0, 0, 0, y)
            items.dropdown.AutomaticSize = Enum.AutomaticSize.None
            items.dropdown.Size = dim2(1, 0, 0, row_height)
            items.sub_text.AutomaticSize = Enum.AutomaticSize.None
            items.sub_text.Size = dim2(1, -28, 1, 0)
            bottom = y + row_height
            if info then info.Position = dim2(0, 5, 0, bottom + 4) bottom += info.AbsoluteSize.Y + 8 end
            items.header.Size = dim2(1, 0, 0, bottom)
            items.dropdown_holder.Position = dim2(0, 0, 0, bottom + 6)
        elseif kind == "slider" then
            reserve = math.max(48, items.value.TextBounds.X + 12)
            name.Size = dim2(1, -reserve, 0, 0)
            items.value.AutomaticSize = Enum.AutomaticSize.None
            items.value.AnchorPoint = vec2(1, 0)
            items.value.Position = dim2(1, 0, 0, 4)
            items.value.Size = dim2(0, reserve, 0, 20)
            local y = math.max(20, name.AbsoluteSize.Y) + 10
            right.Position = dim2(0, 4, 0, y)
            right.Size = dim2(1, -8, 0, 20)
            bottom = y + 22
        elseif kind == "textbox" then
            name.Size = dim2(1, -10, 0, 0)
            local y = math.max(20, name.AbsoluteSize.Y) + 8
            right.Position = dim2(0, 0, 0, y)
            right.Size = dim2(1, 0, 0, row_height + 2)
            bottom = y + row_height + 6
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
                right.Position = dim2(1, 0, 0, 0)
                right.Size = dim2(0, math.max(0, reserve - 8), 0, bottom)
                if list then list.VerticalAlignment = Enum.VerticalAlignment.Center end
            end
        end
        if kind ~= "dropdown" then
            if info then info.Position = dim2(0, 5, 0, bottom) bottom += info.AbsoluteSize.Y + 6 end
            root.Size = dim2(1, 0, 0, bottom)
        end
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
        layout_control(control, kind)
        return control
    end
end
do
    local original = library.button
    library.button = function(self, options)
        local control = original(self, options)
        local button, name = control.items.button, control.items.name
        button.Size = dim2(1, -8, 0, uis.TouchEnabled and 44 or 34)
        name.AutomaticSize = Enum.AutomaticSize.None
        name.Size = dim2(1, -12, 1, -4)
        name.Position = dim2(0, 6, 0, 2)
        name.TextWrapped = true
        return control
    end
end

return library
