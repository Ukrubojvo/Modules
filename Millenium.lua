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
    local coregui = cloneref(game:GetService("CoreGui"))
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

    local themes = {
        preset = {
            accent = rgb(207, 210, 220),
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

    local fonts = {}; do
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
        
        pcall(function()
            local Medium = Register_Font("Medium", 200, "Normal", {
                Id = "Medium.ttf",
                Font = game:HttpGet("https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Inter_28pt-Medium.ttf"),
            })

            local SemiBold = Register_Font("SemiBold", 200, "Normal", {
                Id = "SemiBold.ttf",
                Font = game:HttpGet("https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Inter_28pt-SemiBold.ttf"),
            })

            fonts = {
                small = Font.new(Medium, Enum.FontWeight.Regular, Enum.FontStyle.Normal);
                font = Font.new(SemiBold, Enum.FontWeight.Regular, Enum.FontStyle.Normal);
            }
        end)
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
            local Frame = Instance.new("TextButton")
            Frame.Position = dim2(1, -10, 1, -10)
            Frame.BorderColor3 = rgb(0, 0, 0)
            Frame.Size = dim2(0, 10, 0, 10)
            Frame.BorderSizePixel = 0
            Frame.BackgroundColor3 = rgb(207, 210, 220)
            Frame.Parent = frame
            Frame.BackgroundTransparency = 1 
            Frame.Text = ""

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
                    local viewport_x = camera.ViewportSize.X
                    local viewport_y = camera.ViewportSize.Y

                    local current_size = dim2(
                        start_size.X.Scale,
                        math.clamp(
                            start_size.X.Offset + (input.Position.X - start.X),
                            og_size.X.Offset,
                            viewport_x
                        ),
                        start_size.Y.Scale,
                        math.clamp(
                            start_size.Y.Offset + (input.Position.Y - start.Y),
                            og_size.Y.Offset,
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
            local dragging = false
            local drag_start = nil
            local frame_start = nil
            local input_object = nil

            frame.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    drag_start = vec2(input.Position.X, input.Position.Y)
                    frame_start = vec2(
                        frame.AbsolutePosition.X + frame.AbsoluteSize.X * frame.AnchorPoint.X,
                        frame.AbsolutePosition.Y + frame.AbsoluteSize.Y * frame.AnchorPoint.Y + gui_offset
                    )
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
                        local viewport_x = camera.ViewportSize.X
                        local viewport_y = camera.ViewportSize.Y
                        
                        local delta = vec2(input.Position.X - drag_start.X, input.Position.Y - drag_start.Y)
                        
                        local half_width = frame.AbsoluteSize.X * frame.AnchorPoint.X
                        local half_height = frame.AbsoluteSize.Y * frame.AnchorPoint.Y

                        local current_position = dim2(
                            0,
                            clamp(
                                frame_start.X + delta.X,
                                half_width,
                                viewport_x - (frame.AbsoluteSize.X - half_width)
                            ),
                            0,
                            clamp(
                                frame_start.Y + delta.Y,
                                half_height,
                                viewport_y - (frame.AbsoluteSize.Y - half_height)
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
            
            for _, v in next, flags do
                if type(v) == "table" and v.key then
                    Config[_] = {active = v.active, mode = v.mode, key = tostring(v.key)}
                elseif type(v) == "table" and v["Transparency"] and v["Color"] then
                    -- skip (컬러 저장 안함) Config[_] = {Transparency = v["Transparency"], Color = v["Color"]:ToHex()}
                else
                    Config[_] = v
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
            for _, property in themes.utility[theme] do 

                for m, object in property do 
                    if object[_] == themes.preset[theme] then 
                        object[_] = color 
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
        function library:window(properties)
            local cfg = { 
                suffix = properties.suffix or properties.Suffix or "tech";
                name = properties.name or properties.Name or "nebula";
                game_name = properties.gameInfo or properties.game_info or properties.GameInfo or "Milenium for Counter-Strike: Global Offensive";
                size = properties.size or properties.Size or dim2(0, 700, 0, 565);
                selected_tab;
                items = {};

                tween;
            }
            
            library[ "items" ] = library:create( "ScreenGui" , {
                Parent = gethui and gethui() or coregui;
                Name = "\0";
                Enabled = true;
                ZIndexBehavior = Enum.ZIndexBehavior.Global;
                IgnoreGuiInset = true;
            });
            
            library[ "other" ] = library:create( "ScreenGui" , {
                Parent = coregui;
                Name = "\0";
                Enabled = false;
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
                IgnoreGuiInset = true;
            }); 

            library[ "notifications_gui" ] = library:create( "ScreenGui" , {
                Parent = coregui;
                Name = "\0";
                Enabled = true;
                ZIndexBehavior = Enum.ZIndexBehavior.Global;
                IgnoreGuiInset = true;
            });

            local items = cfg.items; do
                items[ "main" ] = library:create( "Frame" , {
                    Parent = library[ "items" ];
                    Size = cfg.size;
                    Name = "\0";
                    Position = dim2(0.5, 0, 0.5, 0);
                    AnchorPoint = vec2(0.5, 0.5);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(10, 11, 16);  -- NEW: --bg
                    BackgroundTransparency = 0;
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "main" ];
                    CornerRadius = dim(0, 10)
                });
                library:apply_acrylic(items["main"])
                
                library:create( "UIStroke" , {
                    Color = rgb(46, 49, 62);  -- NEW: --stroke
                    Parent = items[ "main" ];
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });
                
                items[ "side_frame" ] = library:create( "Frame" , {
                    Parent = items[ "main" ];
                    BackgroundTransparency = 1;
                    Name = "\0";
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 196, 1, -25);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(10, 11, 16)  -- NEW: --bg
                });
                
                items[ "button_holder" ] = library:create( "ScrollingFrame" , {
                    Parent = items[ "side_frame" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 70);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 1, -140);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(207, 210, 220);
                    CanvasSize = dim2(0, 0, 0, 0);
                    ScrollBarThickness = 0;
                    VerticalScrollBarInset = Enum.ScrollBarInset.None;
                    AutomaticCanvasSize = Enum.AutomaticSize.Y;
                    ScrollingDirection = Enum.ScrollingDirection.Y;
                }); cfg.button_holder = items[ "button_holder" ];
                
                library:create( "UIListLayout" , {
                    Parent = items[ "button_holder" ];
                    Padding = dim(0, 4);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    PaddingTop = dim(0, 0);
                    PaddingBottom = dim(0, 0);
                    Parent = items[ "button_holder" ];
                    PaddingRight = dim(0, 11);
                    PaddingLeft = dim(0, 10)
                });

                local function fit_navigation()
                    local buttons, extra, count = {}, 0, 0
                    for _, child in ipairs(items.button_holder:GetChildren()) do
                        if child:IsA("GuiObject") and child.Visible then
                            count += 1
                            if child:IsA("TextButton") then insert(buttons, child)
                            else extra += child.AbsoluteSize.Y end
                        end
                    end
                    if #buttons == 0 then return end
                    local height = math.clamp(math.floor((items.button_holder.AbsoluteSize.Y - extra - math.max(0, count - 1) * 4) / #buttons), 24, 36)
                    for _, button in ipairs(buttons) do button.Size = dim2(1, 0, 0, height) end
                end
                library:connection(items.button_holder:GetPropertyChangedSignal("AbsoluteSize"), fit_navigation)
                library:connection(items.button_holder.ChildAdded, function() task.defer(fit_navigation) end)
                library:connection(items.button_holder.ChildRemoved, fit_navigation)

				--[[
                library:create("Frame", {
                    Parent = items["side_frame"];
                    AnchorPoint = vec2(0, 0);
                    Position = dim2(0, 0, 0, 10);
                    Size = dim2(1, 0, 0, 65);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(10, 11, 16);
                });
				]]

                items["title"] = library:create("ViewportFrame", {
                    Parent = items["side_frame"];
                    Name = "\0";
                    Size = dim2(0.3, 0, 0, 70);
                    Position = dim2(0.075, 0, 0, 0);
                    BackgroundTransparency = 1;
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(10, 11, 16);
                    ImageColor3 = rgb(207, 210, 220);
                    LightDirection = vec3(-1, -2, -1);
                    Ambient = rgb(180, 180, 180);
                });

                library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "side_frame" ];
                    Name = "\0";
                    Text = string.format('%s<font color = "rgb(255, 255, 255)">%s</font>', cfg.name, cfg.suffix);
                    BackgroundTransparency = 1;
                    Size = dim2(0.7, 0, 0, 70);
                    Position = dim2(0.22, 0, 0, 0);
                    TextColor3 = rgb(207, 210, 220);
                    BorderSizePixel = 0;
                    RichText = true;
                    TextSize = 24;
                    BackgroundColor3 = rgb(207, 210, 220)
                }); library:apply_theme(items[ "title" ], "accent", "TextColor3");

                items["profile"] = library:create("Frame", {
                    Parent = items[ "side_frame" ];
                    AnchorPoint = vec2(0, 1);
                    Position = dim2(0, 0, 1, 0);
                    Size = dim2(1, 0, 0, 70);
                    BorderSizePixel = 0;
					BackgroundTransparency = 1;
                    BackgroundColor3 = rgb(10, 11, 16);  -- NEW: --bg
                })

                items["ProfileImage"] = library:create("ImageLabel", {
                    Parent = items["profile"];
                    AnchorPoint = vec2(0, 0);
                    Position = dim2(0, 10, 0, 10);
                    Size = dim2(0, 50, 0, 50);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    Image = lp.UserId and ("https://www.roblox.com/headshot-thumbnail/image?userId=%s&width=420&height=420&format=png"):format(lp.UserId) or "";
                });

                library:create("UICorner", {
                    Parent = items["ProfileImage"];
                    CornerRadius = dim(0, 999);
                });

                library:create("TextLabel", {
                    Parent = items["profile"];
                    AnchorPoint = vec2(0, 0);
                    Position = dim2(0, 70, 0, 15);
                    Size = dim2(1, -70, 0, 20);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    TextColor3 = rgb(207, 210, 220);  -- NEW: text-dim
                    FontFace = fonts.small;
                    TextSize = 13;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    Text = lp.DisplayName or "Unknown";
                });

                library:create("TextLabel", {
                    Parent = items["profile"];
                    AnchorPoint = vec2(0, 0);
                    Position = dim2(0, 70, 0, 30);
                    Size = dim2(1, -70, 0, 20);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    TextColor3 = rgb(111, 116, 132);  -- NEW: text-dim-2
                    FontFace = fonts.small;
                    TextSize = 13;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    Text = "@" .. (lp.Name or "unknown");
                });

                do
                    local LOGO_ASSET_ID = "rbxassetid://82139490777282"

                    local world_model = Instance.new("WorldModel")
                    world_model.Parent = items["title"]

                    local vp_camera = Instance.new("Camera")
                    vp_camera.Parent = items["title"]
                    items["title"].CurrentCamera = vp_camera

                    local logo_model = nil

                    pcall(function()
                        local objects = game:GetObjects(LOGO_ASSET_ID)
                        local found = objects and objects[1]

                        if found then
                            found.Parent = world_model
                            logo_model = found

                            local parts = logo_model:IsA("BasePart") and {logo_model} or logo_model:GetDescendants()
                            for _, part in ipairs(parts) do
                                if part:IsA("BasePart") then
                                    part.Material = Enum.Material.Neon
                                    part.Color = rgb(207, 210, 220)
                                    part.CastShadow = false
                                    part.Anchored = true
                                end
                            end
                        end
                    end)

                    if not logo_model then
                        warn("[ViewportFrame] Model Load Failed - ID:", LOGO_ASSET_ID)
                    else
                        local center_pos
                        if logo_model:IsA("Model") then
                            center_pos = logo_model:GetPivot().Position
                        else
                            center_pos = logo_model.Position
                        end

                        --------------------
                        local CAM_DIST = 6
                        local CAM_HEIGHT = 0
                        local ROT_SPEED = 1
                        ---------------------
                        local angle = 0

                        library:connection(run.RenderStepped, function(dt)
                            angle = angle + ROT_SPEED * dt
                            vp_camera.CFrame = CFrame.lookAt(
                                vec3(
                                    center_pos.X + math.cos(angle) * CAM_DIST,
                                    center_pos.Y + CAM_HEIGHT,
                                    center_pos.Z + math.sin(angle) * CAM_DIST
                                ),
                                center_pos
                            )
                        end)
                    end
                end
                
                items[ "multi_holder" ] = library:create( "Frame" , {
                    Parent = items[ "main" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 196, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -196, 0, 56);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(207, 210, 220)
                }); cfg.multi_holder = items[ "multi_holder" ];

                library:create( "Frame" , {
                    AnchorPoint = vec2(1, 0);
                    Parent = items[ "side_frame" ];
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 1, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 0;
                    BackgroundColor3 = rgb(20, 22, 30)  -- NEW: --lift
                });
                
                items[ "global_fade" ] = library:create( "Frame" , {
                    Parent = items[ "main" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 196, 0, 56);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -196, 1, -81);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(10, 11, 16);  -- NEW: --bg
                    ZIndex = 2;
                });                
                
                items[ "info" ] = library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "main" ];
                    Name = "\0";
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 25);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "info" ];
                    CornerRadius = dim(0, 10)
                });
                
                items[ "grey_fill" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = items[ "info" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 0;
                    BackgroundColor3 = rgb(20, 22, 30)
                });
                
                items[ "game" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    Parent = items[ "info" ];
                    TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.game_name;
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    AnchorPoint = vec2(0, 0.5);
                    Position = dim2(0, 10, 0.5, -1);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 13;
                    BackgroundColor3 = rgb(207, 210, 220)
                }); 
                
                items[ "other_info" ] = library:create( "TextLabel" , {
                    Parent = items[ "info" ];
                    RichText = true;
                    Name = "\0";
                    TextColor3 = themes.preset.accent;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = '<font color="rgb(166, 170, 184)">Welcome, </font>' .. cfg.name .. cfg.suffix;
                    Size = dim2(1, 0, 0, 0);
                    Position = dim2(0, -10, 0.5, -1);
                    AnchorPoint = vec2(0, 0.5);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Right;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    FontFace = fonts.font;
                    TextSize = 13;
                    BackgroundColor3 = rgb(207, 210, 220)
                }); library:apply_theme(items[ "other_info" ], "accent", "TextColor3");        
            end 

            do -- Other
                library:draggify(items[ "main" ])
                library:resizify(items[ "main" ])
            end 

            function cfg.toggle_menu(bool) 
                library[ "items" ].Enabled = bool
                if _acrylic_dof then _acrylic_dof.Enabled = bool end
            end 
                
            return setmetatable(cfg, library)
        end 

        function library:tab(properties)
            local cfg = {
                name = properties.name or properties.Name or "visuals"; 
                icon = properties.icon or properties.Icon or "http://www.roblox.com/asset/?id=6034767608";
                
                -- multi 
                tabs = properties.tabs or properties.Tabs or {"Main", "Misc.", "Settings"};
                pages = {}; -- data store for multi sections
                current_multi; 
                
                items = {};
            } 

            local items = cfg.items; do 
                items[ "tab_holder" ] = library:create( "Frame" , {
                    Parent = library.cache;
                    Name = "\0";
                    Visible = false;
                    BackgroundTransparency = 1;
                    Position = dim2(0, 196, 0, 56);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -216, 1, -101);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                -- Tab buttons 
                    items[ "button" ] = library:create( "TextButton" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(235, 237, 244);  -- NEW: --text
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = self.items[ "button_holder" ];
                        AutoButtonColor = false;
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Size = dim2(1, 0, 0, 35);
                        BorderSizePixel = 0;
                        TextSize = 14;
                        BackgroundColor3 = rgb(20, 22, 30)  -- NEW: --lift
                    });
                    
                    items[ "icon" ] = library:create( "ImageLabel" , {
                        ImageColor3 = rgb(166, 170, 184);  -- NEW: text-dim
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = items[ "button" ];
                        AnchorPoint = vec2(0, 0.5);
                        Image = "http://www.roblox.com/asset/?id=6034767608";
                        BackgroundTransparency = 1;
                        Position = dim2(0, 10, 0.5, 0);
                        Name = "\0";
                        Size = dim2(0, 22, 0, 22);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(207, 210, 220)
                    }); library:apply_theme(items[ "icon" ], "accent", "ImageColor3");
                    
                    items[ "name" ] = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
                        BorderColor3 = rgb(0, 0, 0);
                        Text = cfg.name;
                        Parent = items[ "button" ];
                        Name = "\0";
                        Size = dim2(0, 0, 1, 0);
                        Position = dim2(0, 40, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.X;
                        TextSize = 14;
                        BackgroundColor3 = rgb(207, 210, 220)
                    });
                    
                    library:create( "UIPadding" , {
                        Parent = items[ "name" ];
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "button" ];
                        CornerRadius = dim(0, 7)
                    });
                    
                    library:create( "UIStroke" , {
                        Color = rgb(46, 49, 62);  -- NEW: --stroke
                        Parent = items[ "button" ];
                        Enabled = false;
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    });
                -- 

                -- Multi Sections
                    items[ "multi_section_button_holder" ] = library:create( "ScrollingFrame" , {
                        Parent = library.cache;
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Visible = false;
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(207, 210, 220);
                        CanvasSize = dim2(0, 0, 0, 0);
                        ScrollBarThickness = 0;
                        AutomaticCanvasSize = Enum.AutomaticSize.X;
                        ScrollingDirection = Enum.ScrollingDirection.X;
                        ClipsDescendants = true;
                    });
                    
                    library:create( "UIListLayout" , {
                        Parent = items[ "multi_section_button_holder" ];
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder;
                        FillDirection = Enum.FillDirection.Horizontal
                    });
                    
                    library:create( "UIPadding" , {
                        PaddingTop = dim(0, 8);
                        PaddingBottom = dim(0, 7);
                        Parent = items[ "multi_section_button_holder" ];
                        PaddingRight = dim(0, 7);
                        PaddingLeft = dim(0, 7)
                    });                        

                    for _, section in cfg.tabs do
                        local data = {items = {}} 

                        local multi_items = data.items; do 
                            -- Button
                                multi_items[ "button" ] = library:create( "TextButton" , {
                                    FontFace = fonts.font;
                                    TextColor3 = rgb(235, 237, 244);
                                    BorderColor3 = rgb(0, 0, 0);
                                    AutoButtonColor = false;
                                    Text = "";
                                    Parent = items[ "multi_section_button_holder" ];
                                    Name = "\0";
                                    Size = dim2(0, 0, 0, 39);
                                    BackgroundTransparency = 1;
                                    ClipsDescendants = true;
                                    BorderSizePixel = 0;
                                    AutomaticSize = Enum.AutomaticSize.X;
                                    TextSize = 14;
                                    BackgroundColor3 = rgb(10, 11, 16)  -- NEW: --lift
                                });
                                
                                multi_items[ "name" ] = library:create( "TextLabel" , {
                                    FontFace = fonts.font;
                                    TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
                                    BorderColor3 = rgb(0, 0, 0);
                                    Text = section;
                                    Parent = multi_items[ "button" ];
                                    Name = "\0";
                                    Size = dim2(0, 0, 1, 0);
                                    BackgroundTransparency = 1;
                                    TextXAlignment = Enum.TextXAlignment.Left;
                                    BorderSizePixel = 0;
                                    AutomaticSize = Enum.AutomaticSize.XY;
                                    TextSize = 14;
                                    BackgroundColor3 = rgb(207, 210, 220)
                                });
                                
                                library:create( "UIPadding" , {
                                    Parent = multi_items[ "name" ];
                                    PaddingRight = dim(0, 5);
                                    PaddingLeft = dim(0, 5)
                                });
                                
                                multi_items[ "accent" ] = library:create( "Frame" , {
                                    BorderColor3 = rgb(0, 0, 0);
                                    AnchorPoint = vec2(0, 1);
                                    Parent = multi_items[ "button" ];
                                    BackgroundTransparency = 1;
                                    Position = dim2(0, 10, 1, 4);
                                    Name = "\0";
                                    Size = dim2(1, -20, 0, 6);
                                    BorderSizePixel = 0;
                                    BackgroundColor3 = themes.preset.accent
                                }); library:apply_theme(multi_items[ "accent" ], "accent", "BackgroundColor3");
                                
                                library:create( "UICorner" , {
                                    Parent = multi_items[ "accent" ];
                                    CornerRadius = dim(0, 999)
                                });
                                
                                library:create( "UIPadding" , {
                                    Parent = multi_items[ "button" ];
                                    PaddingRight = dim(0, 10);
                                    PaddingLeft = dim(0, 10)
                                });
                                
                                library:create( "UICorner" , {
                                    Parent = multi_items[ "button" ];
                                    CornerRadius = dim(0, 7)
                                }); 
                            --

                            -- Tab 
                                multi_items[ "tab" ] = library:create( "ScrollingFrame" , {
                                    Active = true;
                                    ClipsDescendants = true;
                                    ScrollingDirection = Enum.ScrollingDirection.Y;
                                    CanvasSize = dim2(0, 0, 0, 0);
                                    AutomaticCanvasSize = Enum.AutomaticSize.Y;
                                    ScrollBarThickness = 5;
                                    ScrollBarImageColor3 = rgb(70, 75, 92);
                                    VerticalScrollBarInset = Enum.ScrollBarInset.Always;
                                    ElasticBehavior = Enum.ElasticBehavior.WhenScrollable;
                                    Parent = library.cache;
                                    BackgroundTransparency = 1;
                                    Name = "\0";
                                    BorderColor3 = rgb(0, 0, 0);
                                    Size = dim2(1, -20, 1, -20);
                                    BorderSizePixel = 0;
                                    Visible = false;
                                    BackgroundColor3 = rgb(207, 210, 220)
                                });
                                
                                library:create( "UIListLayout" , {
                                    FillDirection = Enum.FillDirection.Vertical;
                                    HorizontalFlex = Enum.UIFlexAlignment.Fill;
                                    Parent = multi_items[ "tab" ];
                                    Padding = dim(0, 7);
                                    SortOrder = Enum.SortOrder.LayoutOrder;
                                    VerticalFlex = Enum.UIFlexAlignment.None
                                });
                                
                                library:create( "UIPadding" , {
                                    PaddingTop = dim(0, 7);
                                    PaddingBottom = dim(0, 7);
                                    Parent = multi_items[ "tab" ];
                                    PaddingRight = dim(0, 7);
                                    PaddingLeft = dim(0, 7)
                                });
                            --
                        end

                        data.text = multi_items[ "name" ]
                        data.accent = multi_items[ "accent" ]
                        data.button = multi_items[ "button" ]
                        data.page = multi_items[ "tab" ]
                        data.parent = setmetatable(data, library):sub_tab({}).items[ "tab_parent" ]
                        
                        function data.open_page()
							local page = cfg.current_multi; 
                            
                            if page and page.text ~= data.text then 
                                self.items[ "global_fade" ].BackgroundTransparency = 1
                                library:tween(self.items[ "global_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)
                                
                                local old_size = page.page.Size
                                page.page.Size = dim2(1, -20, 1, -20)
                            end

                            if page then
                                library:tween(page.text, {TextColor3 = rgb(166, 170, 184)})
                                library:tween(page.accent, {BackgroundTransparency = 1})
                                library:tween(page.button, {BackgroundTransparency = 1})

                                page.page.Visible = false
                                page.page.Parent = library[ "cache" ] 
                            end 
                            
                            library:tween(data.text, {TextColor3 = rgb(235, 237, 244)})
                            library:tween(data.accent, {BackgroundTransparency = 0})
                            library:tween(data.button, {BackgroundTransparency = 1})
                            library:tween(data.page, {Size = dim2(1, 0, 1, 0)}, Enum.EasingStyle.Quad, 0.4)

                            data.page.Visible = true
                            data.page.Parent = items["tab_holder"]

                            cfg.current_multi = data

                            library:close_element()
						end

						multi_items[ "button" ].MouseButton1Down:Connect(function()
							data.open_page() 
						end)

						cfg.pages[#cfg.pages + 1] = setmetatable(data, library)
                    end 

                    cfg.pages[1].open_page()
                --
            end 

            function cfg.open_tab() 
                local selected_tab = self.selected_tab
                
                if selected_tab then 
                    if selected_tab[ 4 ] ~= items[ "tab_holder" ] then 
                        self.items[ "global_fade" ].BackgroundTransparency = 1
                        
                        library:tween(self.items[ "global_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)
                        selected_tab[ 4 ].Size = dim2(1, -216, 1, -101)
                    end

                    library:tween(selected_tab[ 1 ], {BackgroundTransparency = 1})
                    library:tween(selected_tab[ 2 ], {ImageColor3 = rgb(166, 170, 184)})
                    library:tween(selected_tab[ 3 ], {TextColor3 = rgb(166, 170, 184)})

                    selected_tab[ 4 ].Visible = false
                    selected_tab[ 4 ].Parent = library[ "cache" ]
                    selected_tab[ 5 ].Visible = false
                    selected_tab[ 5 ].Parent = library[ "cache" ]
                end

                library:tween(items[ "button" ], {BackgroundTransparency = 0})
                library:tween(items[ "icon" ], {ImageColor3 = themes.preset.accent})
                library:tween(items[ "name" ], {TextColor3 = rgb(235, 237, 244)})
                library:tween(items[ "tab_holder" ], {Size = dim2(1, -196, 1, -81)}, Enum.EasingStyle.Quad, 0.4)
                
                items[ "tab_holder" ].Visible = true 
                items[ "tab_holder" ].Parent = self.items[ "main" ]
                items[ "multi_section_button_holder" ].Visible = true 
                items[ "multi_section_button_holder" ].Parent = self.items[ "multi_holder" ]

                self.selected_tab = {
                    items[ "button" ];
                    items[ "icon" ];
                    items[ "name" ];
                    items[ "tab_holder" ];
                    items[ "multi_section_button_holder" ];
                }

                library:close_element()
            end

            items[ "button" ].MouseButton1Down:Connect(function()
                cfg.open_tab()
            end)
            
            if not self.selected_tab then 
                cfg.open_tab(true) 
            end

            return unpack(cfg.pages)
        end

        function library:seperator(properties)
            local cfg = {items = {}, name = properties.Name or properties.name or "General"}
            if cfg.name == 'Home' then return setmetatable(cfg, library) end
            local items = cfg.items do 
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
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

        -- Miscellaneous 
            local page_rows = setmetatable({}, {__mode = "k"})
            function library:column(properties)
                local cfg = {items = {}, size = properties.size or 1}
                local parent = self.parent or self.items.tab_parent
                local column = library:create("Frame", {
                    Parent = parent, Name = "Column", BackgroundTransparency = 1,
                    Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                })
                cfg.items.column = column
                library:create("UIListLayout", {
                    Parent = column, Padding = dim(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
                local row = page_rows[parent]
                if row then
                    insert(row.columns, {frame = column, weight = cfg.size})
                    row.layout()
                end
                return setmetatable(cfg, library)
            end

            function library:sub_tab(properties)
                local cfg = {items = {}, order = properties.order or 0, size = properties.size or 1}
                local parent = library:create("Frame", {
                    Parent = self.items.tab, Name = "PageRow", BackgroundTransparency = 1,
                    Size = dim2(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                })
                cfg.items.tab_parent = parent
                local layout = library:create("UIListLayout", {
                    Parent = parent, FillDirection = Enum.FillDirection.Vertical,
                    Padding = dim(0, 12), SortOrder = Enum.SortOrder.LayoutOrder,
                })
                local row = {columns = {}}
                function row.layout()
                    local count, weight = #row.columns, 0
                    for _, col in ipairs(row.columns) do weight += col.weight end
                    local side_by_side = count > 1 and (parent.AbsoluteSize.X - (count - 1) * 12) / count >= 240
                    layout.FillDirection = side_by_side and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
                    for _, col in ipairs(row.columns) do
                        local share = side_by_side and col.weight / math.max(weight, 0.001) or 1
                        col.frame.Size = dim2(share, side_by_side and -(count - 1) * 12 * share or 0, 0, 0)
                    end
                end
                page_rows[parent] = row
                library:connection(parent:GetPropertyChangedSignal("AbsoluteSize"), row.layout)
                return setmetatable(cfg, library)
            end
        --

        function library:section(properties)
            local cfg = {
                name = properties.name or properties.Name or "section"; 
                side = properties.side or properties.Side or "left";
                default = properties.default or properties.Default or false;
                size = properties.size or properties.Size or self.size or 0.5; 
                icon = properties.icon or properties.Icon or "http://www.roblox.com/asset/?id=6022668898";
                fading_toggle = properties.fading or properties.Fading or false;
                items = {};
            };
            
            local items = cfg.items; do 
                items[ "outline" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = self.items[ "column" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 40);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 0;
                    BackgroundColor3 = rgb(14, 15, 21)  -- NEW: --surface
                });

                library:create( "UICorner" , {
                    Parent = items[ "outline" ];
                    CornerRadius = dim(0, 7)
                });

                library:create( "UIStroke" , {
                    Color = rgb(25, 27, 36);  -- NEW: --stroke
                    Parent = items[ "outline" ];
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });
                
                items[ "inline" ] = library:create( "Frame" , {
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 0;
                    BackgroundColor3 = rgb(14, 15, 21)  -- NEW: --surface-2
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "inline" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "scrolling" ] = library:create( "Frame" , {
                    Parent = items[ "inline" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 35);
                    BackgroundColor3 = rgb(207, 210, 220);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                });
                
                items[ "elements" ] = library:create( "Frame" , {
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "scrolling" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 10, 0, 10);
                    Size = dim2(1, -20, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "elements" ];
                    Padding = dim(0, 10);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 15);
                    Parent = items[ "elements" ]
                });
                
                items[ "button" ] = library:create( "TextButton" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(235, 237, 244);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    Size = dim2(1, -2, 0, 35);
                    BorderSizePixel = 0;
                    TextSize = 14;
                    BackgroundTransparency = 1;
                    BackgroundColor3 = rgb(20, 20, 26)  -- NEW: --lift
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(46, 49, 62);  -- NEW: --stroke
                    Parent = items[ "button" ];
                    Enabled = false;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "button" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "Icon" ] = library:create( "ImageLabel" , {
                    ImageColor3 = themes.preset.accent;
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "button" ];
                    AnchorPoint = vec2(0, 0.5);
                    Image = cfg.icon;
                    BackgroundTransparency = 1;
                    Position = dim2(0, 10, 0.5, 0);
                    Name = "\0";
                    Size = dim2(0, 22, 0, 22);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(207, 210, 220)
                }); library:apply_theme(items[ "Icon" ], "accent", "ImageColor3");
                
                items[ "section_title" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(235, 237, 244);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "button" ];
                    Name = "\0";
                    Size = dim2(0, 0, 1, 0);
                    Position = dim2(0, 40, 0, -1);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.X;
                    TextSize = 14;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "button" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    BackgroundColor3 = rgb(20, 20, 26)  -- NEW: --lift
                });
                
                if cfg.fading_toggle then 
                    items[ "toggle" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        AutoButtonColor = false;
                        Text = "";
                        AnchorPoint = vec2(1, 0.5);
                        Parent = items[ "button" ];
                        Name = "\0";
                        Position = dim2(1, -9, 0.5, 0);
                        Size = dim2(0, 36, 0, 18);
                        BorderSizePixel = 0;
                        TextSize = 13;
                        BackgroundColor3 = rgb(20, 22, 30)  -- NEW: --lift
                    });  library:apply_theme(items[ "toggle" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    items[ "toggle_outline" ] = library:create( "Frame" , {
                        Parent = items[ "toggle" ];
                        Size = dim2(1, -2, 1, -2);
                        Name = "\0";
                        BorderMode = Enum.BorderMode.Inset;
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(0, 1, 0, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(20, 22, 30)  -- NEW: --lift
                    });  library:apply_theme(items[ "toggle_outline" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle_outline" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))};
                        Parent = items[ "toggle_outline" ]
                    });
                    
                    items[ "toggle_circle" ] = library:create( "Frame" , {
                        Parent = items[ "toggle_outline" ];
                        Name = "\0";
                        Position = dim2(0, 2, 0, 2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 12, 0, 12);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(46, 49, 62)  -- NEW: --stroke
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle_circle" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "outline" ];
                        CornerRadius = dim(0, 7)
                    });
                
                    items[ "fade" ] = library:create( "Frame" , {
                        Parent = items[ "outline" ];
                        BackgroundTransparency = 0.800000011920929;
                        Name = "\0";
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "fade" ];
                        CornerRadius = dim(0, 7)
                    });
                end 
            end;

            if cfg.fading_toggle then
                items[ "button" ].MouseButton1Click:Connect(function()
                    cfg.default = not cfg.default 
                    cfg.toggle_section(cfg.default) 
                end)

                function cfg.toggle_section(bool)
                    library:tween(items[ "toggle" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(20, 22, 30)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "toggle_outline" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(20, 22, 30)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "toggle_circle" ], {BackgroundColor3 = bool and rgb(235, 237, 244) or rgb(46, 49, 62), Position = bool and dim2(1, -14, 0, 2) or dim2(0, 2, 0, 2)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "fade" ], {BackgroundTransparency = bool and 1 or 0.8}, Enum.EasingStyle.Quad)
                end 
            end 

            -- Sections grow with their controls; only the containing page scrolls.
            local function fit_section()
                local height = items.elements.AbsoluteSize.Y
                items.scrolling.Size = dim2(1, 0, 0, height + 20)
                items.outline.Size = dim2(1, 0, 0, height + 60)
            end
            library:connection(items.elements:GetPropertyChangedSignal("AbsoluteSize"), fit_section)
            items.section_title.AutomaticSize = Enum.AutomaticSize.None
            items.section_title.Size = dim2(1, -54, 1, 0)
            items.section_title.TextTruncate = Enum.TextTruncate.AtEnd
            fit_section()

            return setmetatable(cfg, library)
        end  

        function library:toggle(options) 
            local rand = math.random(1, 2) 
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
                    TextColor3 = rgb(235, 237, 244);  -- NEW: --text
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
                        TextColor3 = rgb(105, 105, 105);  -- NEW: text-sub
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
                            BackgroundColor3 = rgb(108, 108, 108)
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
                            BackgroundColor3 = rgb(43, 46, 58)
                        }); library:apply_theme(items[ "outline" ], "accent", "BackgroundColor3");
                        
                        items[ "tick" ] = library:create( "ImageLabel" , {
                            ImageTransparency = 1;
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
                            BackgroundColor3 = rgb(111, 116, 132)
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
                            BackgroundColor3 = rgb(111, 116, 132)
                        }); library:apply_theme(items[ "inline" ], "accent", "BackgroundColor3");
                        
                        library:create( "UICorner" , {
                            Parent = items[ "inline" ];
                            CornerRadius = dim(0, 999)
                        });
                        
                        library:create( "UIGradient" , {
                            Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))};
                            Parent = items[ "inline" ]
                        });
                        
                        items[ "circle" ] = library:create( "Frame" , {
                            Parent = items[ "inline" ];
                            Name = "\0";
                            Position = dim2(1, -14, 0, 2);
                            BorderColor3 = rgb(0, 0, 0);
                            Size = dim2(0, 12, 0, 12);
                            BorderSizePixel = 0;
                            BackgroundColor3 = rgb(235, 237, 244)  -- NEW: --text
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
                    library:tween(items[ "toggle_button" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(20, 22, 30)})
                    library:tween(items[ "outline" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(14, 15, 21)})
                else
                    library:tween(items[ "toggle_button" ], {BackgroundColor3 = bool and rgb(111, 116, 132) or rgb(43, 46, 58)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "inline" ], {BackgroundColor3 = bool and rgb(111, 116, 132) or rgb(43, 46, 58)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "circle" ], {BackgroundColor3 = bool and rgb(235, 237, 244) or rgb(108, 108, 108), Position = bool and dim2(1, -14, 0, 2) or dim2(0, 2, 0, 2)}, Enum.EasingStyle.Quad)
                end

                cfg.callback(bool)

                if cfg.folding then 
                    elements.Visible = bool
                end

                flags[cfg.flag] = bool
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
                    TextColor3 = rgb(235, 237, 244);  -- NEW: --text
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
                        TextColor3 = rgb(105, 105, 105);  -- NEW: text-sub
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
                    Size = dim2(1, -4, 0, 4);
                    BorderSizePixel = 0;
                    TextSize = 13;
                    BackgroundColor3 = rgb(43, 46, 58)  -- NEW: --lift
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "slider" ];
                    CornerRadius = dim(0, 999)
                });
                
                items[ "fill" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = items[ "slider" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0.5, 0, 0, 4);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.accent
                });  library:apply_theme(items[ "fill" ], "accent", "BackgroundColor3");
                
                library:create( "UICorner" , {
                    Parent = items[ "fill" ];
                    CornerRadius = dim(0, 999)
                });
                
                items[ "circle" ] = library:create( "Frame" , {
                    AnchorPoint = vec2(0.5, 0.5);
                    Parent = items[ "fill" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0.5, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 12, 0, 12);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(235, 237, 244)  -- NEW: --text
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
                    TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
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

                library:tween(items[ "fill" ], {Size = dim2((cfg.value - cfg.min) / (cfg.max - cfg.min), cfg.value == cfg.min and 0 or -4, 0, 2)}, Enum.EasingStyle.Linear, 0.05)
                items[ "value" ].Text = tostring(cfg.value) .. cfg.suffix

                flags[cfg.flag] = cfg.value
                cfg.callback(flags[cfg.flag])
            end

            items[ "slider" ].InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 
                or input.UserInputType == Enum.UserInputType.Touch then
                    cfg.dragging = true 
                    library:tween(items[ "value" ], {TextColor3 = rgb(235, 237, 244)}, Enum.EasingStyle.Quad, 0.2)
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
                    library:tween(items[ "value" ], {TextColor3 = rgb(166, 170, 184)}, Enum.EasingStyle.Quad, 0.2) 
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
                    TextColor3 = rgb(235, 237, 244);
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
                        TextColor3 = rgb(105, 105, 105);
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
                    BackgroundColor3 = rgb(29, 29, 29);
                    BorderColor3 = rgb(0, 0, 0);
                    ClipsDescendants = false;
                });

                library:create("UICorner", {
                    Parent = items["dropdown"];
                    CornerRadius = dim(0, 5);
                });

                library:create("UIStroke", {
                    Parent = items["dropdown"];
                    Color = rgb(24, 24, 24);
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
                    TextColor3 = rgb(166, 170, 184);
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
                    ImageColor3 = rgb(166, 170, 184);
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
                    BackgroundColor3 = rgb(20, 22, 30);
                });

                library:create("UICorner", {
                    Parent = items["dropdown_holder"];
                    CornerRadius = dim(0, 5);
                });

                library:create("UIStroke", {
                    Parent = items["dropdown_holder"];
                    Color = rgb(24, 24, 24);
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
                        PlaceholderColor3 = rgb(166, 170, 184);
                        TextColor3 = rgb(235, 237, 244);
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
                    TextColor3 = rgb(166, 170, 184);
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
                    option.TextColor3 = rgb(166, 170, 184)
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
                        library:tween(button, {TextColor3 = rgb(166, 170, 184)})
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
                    TextColor3 = rgb(235, 237, 244);  -- NEW: --text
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
                TextColor3 = rgb(105, 105, 105);  -- NEW: text-sub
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
                        TextColor3 = rgb(235, 237, 244);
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
                        TextColor3 = rgb(105, 105, 105);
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
                        BackgroundColor3 = rgb(14, 15, 21)  -- NEW: --surface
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
                        BackgroundColor3 = rgb(14, 15, 21)  -- NEW: --surface
                    });
                    
                    items[ "colorpicker_components" ] = library:create( "Frame" , {
                        Parent = items[ "colorpicker_holder" ];
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(14, 15, 21)  -- NEW: --surface-2
                    });
                    
                    library:create("UIStroke", {
                        Parent = items["outline"];
                        Color = rgb(25, 27, 36);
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
                        Color = rgb(235, 237, 244);  -- NEW: --text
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
                        Color = rgb(235, 237, 244);  -- NEW: --text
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
                        Color = rgb(235, 237, 244);  -- NEW: --text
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
                        PlaceholderColor3 = rgb(235, 237, 244);
                        CursorPosition = -1;
                        ClearTextOnFocus = false;
                        TextSize = 13;
                        TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(1, -8, 1, -11);
                        Size = dim2(1, -16, 0, 18);
                        BackgroundColor3 = rgb(20, 22, 30)  -- NEW: --lift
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
                items[ "colorpicker_holder" ].Position = dim_offset(items[ "colorpicker" ].AbsolutePosition.X, items[ "colorpicker" ].AbsolutePosition.Y + items[ "colorpicker" ].AbsoluteSize.Y + 45)

                library:tween(items[ "colorpicker_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)
                library:tween(items[ "colorpicker_holder" ], {Position = items[ "colorpicker_holder" ].Position + dim_offset(0, 20)})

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
                library:tween(items[ "input" ], {TextColor3 = rgb(235, 237, 244)})
            end)

            items[ "input" ].FocusLost:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(166, 170, 184)})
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
                    TextColor3 = rgb(235, 237, 244);  -- NEW: --text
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
                    PlaceholderColor3 = rgb(166, 170, 184);  -- NEW: text-dim
                    PlaceholderText = cfg.placeholder;
                    CursorPosition = -1;
                    ClearTextOnFocus = false;
                    TextSize = 13;
                    TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
                    BorderColor3 = rgb(0, 0, 0);
                    Position = dim2(1, 0, 0, 0);
                    Size = dim2(1, -4, 0, 30);
                    BackgroundTransparency = 0;
                    BackgroundColor3 = rgb(20, 22, 30)  -- NEW: --lift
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
                library:tween(items[ "input" ], {TextColor3 = rgb(235, 237, 244)})
            end)

            items[ "input" ].FocusLost:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(166, 170, 184)})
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
                        TextColor3 = rgb(235, 237, 244);  -- NEW: --text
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
                        BackgroundColor3 = rgb(20, 22, 30)  -- NEW: --lift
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
                        TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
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
                        BackgroundColor3 = rgb(14, 15, 21)  -- NEW: --surface-2
                    });

                    library:create("UIStroke", {
                        Parent = items["outline"];
                        Color = rgb(25, 27, 36);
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
                            TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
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
                    v.TextColor3 = rgb(166, 170, 184)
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

                items[ "dropdown" ].Position = dim_offset(items[ "keybind_holder" ].AbsolutePosition.X, items[ "keybind_holder" ].AbsolutePosition.Y + items[ "keybind_holder" ].AbsoluteSize.Y + 60)
            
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
                    BackgroundColor3 = rgb(20, 22, 30)  -- NEW: --lift
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "button" ];
                    CornerRadius = dim(0, 3)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(235, 237, 244);  -- NEW: --text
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
                        items[ "name" ].TextColor3 = rgb(235, 237, 244)
                        cfg.callback()
                    else
                        confirming = true
                        items[ "name" ].Text = confirm_text
                        items[ "name" ].TextColor3 = rgb(255, 60, 60)

                        confirm_thread = task.delay(1, function()
                            confirming = false
                            confirm_thread = nil
                            items[ "name" ].Text = original_name
                            items[ "name" ].TextColor3 = rgb(235, 237, 244)
                        end)
                    end
                else
                    cfg.callback()
                    items[ "name" ].TextColor3 = themes.preset.accent
                    library:tween(items[ "name" ], {TextColor3 = rgb(235, 237, 244)})
                end
            end)
            
            return setmetatable(cfg, library)
        end 

        function library:settings(options)  
            local cfg = {
                open = false; 
                items = {}; 
                sanity = true; -- made this for my own sanity.
            }

            if not self.items["right_components"] then
                self.items["right_components"] = library:create("Frame", {
                    Parent = self.items[next(self.items)];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(207, 210, 220)
                })
                
                library:create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal;
                    HorizontalAlignment = Enum.HorizontalAlignment.Right;
                    Parent = self.items["right_components"];
                    Padding = dim(0, 7);
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end

            local items = cfg.items; do 
                items["outline"] = library:create("Frame", {
                    Name = "\0";
                    Visible = false;
                    Parent = library["items"];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 240, 0, 0);
                    ClipsDescendants = false;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundTransparency = 0.5;
                    BackgroundColor3 = rgb(14, 15, 21)  -- NEW: --surface
                });
                
                items[ "inline" ] = library:create( "Frame" , {
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 0.5;
                    BackgroundColor3 = rgb(14, 15, 21)  -- NEW: --surface-2
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "inline" ];
                    CornerRadius = dim(0, 7)
                });

                library:create("UIStroke", {
                    Parent = items["outline"];
                    Color = rgb(25, 27, 36);
                    Enabled = true;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                })
                
                items[ "elements" ] = library:create( "Frame" , {
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "inline" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 10, 0, 10);
                    Size = dim2(1, -20, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(207, 210, 220)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "elements" ];
                    Padding = dim(0, 10);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 15);
                    Parent = items[ "elements" ]
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "outline" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "tick" ] = library:create( "ImageButton" , {
                    Image = "rbxassetid://101463883805422";
                    Name = "\0";
                    AutoButtonColor = false;
                    Parent = self.items[ "right_components" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 16, 0, 16);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    BackgroundColor3 = rgb(207, 210, 220)
                });                
            end 

            function cfg.set_visible(bool)
                if bool then
                    items["outline"].Position = dim_offset(
                        items["tick"].AbsolutePosition.X - 270 + items["tick"].AbsoluteSize.X,
                        items["tick"].AbsolutePosition.Y + items["tick"].AbsoluteSize.Y + 5
                    )
                end
                items["outline"].Visible = bool
                library:close_element(cfg)
            end
            
            items[ "tick" ].MouseButton1Click:Connect(function()
                cfg.open = not cfg.open

                cfg.set_visible(cfg.open)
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
                        BackgroundColor3 = rgb(20, 22, 30)  -- NEW: --lift
                    }); cfg.data_store[#cfg.data_store + 1] = button;

                    local name = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(166, 170, 184);  -- NEW: text-dim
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
                            library:tween(current, {TextColor3 = rgb(166, 170, 184)})
                        end

                        flags[cfg.flag] = option_data
                        cfg.callback(option_data)
                        library:tween(name, {TextColor3 = rgb(235, 237, 244)})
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

                        library:tween(name, {TextColor3 = rgb(166, 170, 184)})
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
            items.dropdown.Size = dim2(1, 0, 0, 32)
            items.sub_text.AutomaticSize = Enum.AutomaticSize.None
            items.sub_text.Size = dim2(1, -28, 1, 0)
            bottom = y + 32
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
            right.Size = dim2(1, 0, 0, 34)
            bottom = y + 38
        else
            name.Size = dim2(1, -math.max(10, reserve), 0, 0)
            if right then
                right.AnchorPoint = vec2(1, 0)
                right.Position = dim2(1, 0, 0, 8)
                right.Size = dim2(0, math.max(0, reserve - 8), 0, 24)
            end
            bottom = math.max(32, name.AbsoluteSize.Y + 10)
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
        button.Size = dim2(1, -8, 0, 34)
        name.AutomaticSize = Enum.AutomaticSize.None
        name.Size = dim2(1, -12, 1, -4)
        name.Position = dim2(0, 6, 0, 2)
        name.TextWrapped = true
        return control
    end
end

return library
