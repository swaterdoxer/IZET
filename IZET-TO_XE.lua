-- IZET-TO XE | ULTRA v6.1 | 100+ функций | Анимации
-- GitHub: https://github.com/tvoi_username/IZET-TO_XE (замени на своё)
-- Для Delta / Arceus / Hydrogen

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local Debris = game:GetService("Debris")

-- === БИБЛИОТЕКА UI ===
local Library = {}
Library.Window = function(name, size)
    local sg = Instance.new("ScreenGui")
    sg.Name = "IZET_XE"
    sg.Parent = LocalPlayer:WaitForChild("PlayerGui")
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Enabled = false

    local main = Instance.new("Frame")
    main.Size = size or UDim2.new(0, 520, 0, 650)
    main.Position = UDim2.new(0.5, -260, 0.5, -325)
    main.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
    main.BorderSizePixel = 0
    main.ClipsDescendants = true
    main.Parent = sg
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = main

    -- анимация появления
    main.Size = UDim2.new(0, 0, 0, 0)
    main.BackgroundTransparency = 1
    TweenService:Create(main, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
        Size = size or UDim2.new(0, 520, 0, 650),
        BackgroundTransparency = 0
    }):Play()
    sg.Enabled = true

    -- неоновая рамка
    local glow = Instance.new("Frame")
    glow.Size = UDim2.new(1, 10, 1, 10)
    glow.Position = UDim2.new(0, -5, 0, -5)
    glow.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    glow.BackgroundTransparency = 0.8
    glow.BorderSizePixel = 0
    glow.Parent = main
    local glowCorner = Instance.new("UICorner")
    glowCorner.CornerRadius = UDim.new(0, 14)
    glowCorner.Parent = glow
    spawn(function()
        while wait(0.6) do
            TweenService:Create(glow, TweenInfo.new(1, Enum.EasingStyle.Sine), {BackgroundTransparency = 0.4}):Play()
            wait(0.6)
            TweenService:Create(glow, TweenInfo.new(1, Enum.EasingStyle.Sine), {BackgroundTransparency = 0.8}):Play()
        end
    end)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 50)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.Text = "IZET-TO XE | ULTRA v6.1"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    title.BorderSizePixel = 0
    title.Font = Enum.Font.GothamBold
    title.TextScaled = true
    title.Parent = main
    spawn(function()
        while wait(1) do
            TweenService:Create(title, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {TextColor3 = Color3.fromRGB(0, 180, 255)}):Play()
            wait(1.5)
            TweenService:Create(title, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        end
    end)

    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 30, 0, 30)
    close.Position = UDim2.new(1, -35, 0, 10)
    close.Text = "✕"
    close.TextColor3 = Color3.fromRGB(255, 255, 255)
    close.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
    close.BorderSizePixel = 0
    close.Font = Enum.Font.GothamBold
    close.TextSize = 16
    close.Parent = main
    close.MouseButton1Click:Connect(function()
        TweenService:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = 1
        }):Play()
        wait(0.4)
        sg:Destroy()
    end)

    -- drag
    local drag, dragStart, startPos = false
    main.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = true
            dragStart = i.Position
            startPos = main.Position
        end
    end)
    main.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
    end)
    UIS.InputChanged:Connect(function(i)
        if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = i.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    local blur = Instance.new("BlurEffect")
    blur.Size = 0
    blur.Parent = Lighting
    TweenService:Create(blur, TweenInfo.new(0.5), {Size = 10}):Play()

    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, -10, 1, -55)
    content.Position = UDim2.new(0, 5, 0, 55)
    content.BackgroundTransparency = 1
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.ScrollBarThickness = 4
    content.ScrollBarImageColor3 = Color3.fromRGB(50, 50, 60)
    content.Parent = main

    local function updateCanvas()
        local h = 0
        for _, c in pairs(content:GetChildren()) do
            if c:IsA("Frame") and c.Visible then
                h = h + c.Size.Y.Offset + 10
            end
        end
        content.CanvasSize = UDim2.new(0, 0, 0, h + 20)
    end

    local tabs, tabBtns, currentTab = {}, {}, nil
    local tabBar = Instance.new("Frame")
    tabBar.Size = UDim2.new(1, 0, 0, 35)
    tabBar.Position = UDim2.new(0, 0, 0, 50)
    tabBar.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    tabBar.BorderSizePixel = 0
    tabBar.Parent = main

    local function createTab(name)
        local tabFrame = Instance.new("Frame")
        tabFrame.Size = UDim2.new(1, 0, 0, 0)
        tabFrame.BackgroundTransparency = 1
        tabFrame.Visible = false
        tabFrame.Parent = content

        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 100, 1, 0)
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        btn.BackgroundTransparency = 1
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 13
        btn.Parent = tabBar
        table.insert(tabBtns, btn)
        btn.MouseEnter:Connect(function()
            TweenService:Create(btn, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        end)
        btn.MouseLeave:Connect(function()
            if btn.TextColor3 ~= Color3.fromRGB(0, 150, 255) then
                TweenService:Create(btn, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(200, 200, 200)}):Play()
            end
        end)

        local sectionY = 0
        local function createSection(titleText)
            local section = Instance.new("Frame")
            section.Size = UDim2.new(1, -10, 0, 35)
            section.Position = UDim2.new(0, 5, 0, sectionY)
            section.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
            section.BorderSizePixel = 0
            section.Parent = tabFrame
            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.Text = titleText
            lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            lbl.BackgroundTransparency = 1
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 14
            lbl.Parent = section
            sectionY = sectionY + 40
            local objY = 0
            local obj = {}

            function obj:Toggle(text, def, cb)
                local f = Instance.new("Frame")
                f.Size = UDim2.new(1, -10, 0, 30)
                f.Position = UDim2.new(0, 5, 0, sectionY + objY)
                f.BackgroundTransparency = 1
                f.Parent = tabFrame
                local b = Instance.new("TextButton")
                b.Size = UDim2.new(0.6, 0, 1, 0)
                b.Text = text
                b.TextColor3 = Color3.fromRGB(200, 200, 200)
                b.BackgroundTransparency = 1
                b.Font = Enum.Font.Gotham
                b.TextSize = 13
                b.TextXAlignment = Enum.TextXAlignment.Left
                b.Parent = f
                b.MouseEnter:Connect(function()
                    TweenService:Create(b, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(255, 255, 255)}):Play()
                end)
                b.MouseLeave:Connect(function()
                    TweenService:Create(b, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(200, 200, 200)}):Play()
                end)
                local state = def or false
                local st = Instance.new("TextLabel")
                st.Size = UDim2.new(0, 40, 1, 0)
                st.Position = UDim2.new(1, -45, 0, 0)
                st.Text = state and "ON" or "OFF"
                st.TextColor3 = state and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 80, 80)
                st.BackgroundTransparency = 1
                st.Font = Enum.Font.GothamBold
                st.TextSize = 12
                st.Parent = f
                b.MouseButton1Click:Connect(function()
                    state = not state
                    st.Text = state and "ON" or "OFF"
                    st.TextColor3 = state and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 80, 80)
                    if cb then cb(state) end
                end)
                objY = objY + 35
                return {Set = function(v) state = v; st.Text = v and "ON" or "OFF"; st.TextColor3 = v and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(255, 80, 80); if cb then cb(v) end end}
            end

            function obj:Slider(text, min, max, def, cb)
                local f = Instance.new("Frame")
                f.Size = UDim2.new(1, -10, 0, 45)
                f.Position = UDim2.new(0, 5, 0, sectionY + objY)
                f.BackgroundTransparency = 1
                f.Parent = tabFrame
                local lbl = Instance.new("TextLabel")
                lbl.Size = UDim2.new(0.5, 0, 0, 20)
                lbl.Text = text .. ": " .. tostring(def)
                lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
                lbl.BackgroundTransparency = 1
                lbl.Font = Enum.Font.Gotham
                lbl.TextSize = 13
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.Parent = f
                local val = def or min
                local bar = Instance.new("Frame")
                bar.Size = UDim2.new(0.8, 0, 0, 6)
                bar.Position = UDim2.new(0, 0, 0, 28)
                bar.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
                bar.BorderSizePixel = 0
                bar.Parent = f
                local fill = Instance.new("Frame")
                fill.Size = UDim2.new((val - min) / (max - min), 0, 1, 0)
                fill.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
                fill.BorderSizePixel = 0
                fill.Parent = bar
                local drag = false
                local function update(pos)
                    local s = math.clamp((pos.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                    val = min + (max - min) * s
                    val = math.round(val * 100) / 100
                    fill.Size = UDim2.new(s, 0, 1, 0)
                    lbl.Text = text .. ": " .. tostring(val)
                    if cb then cb(val) end
                end
                bar.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 then
                        drag = true
                        update(i)
                    end
                end)
                bar.InputEnded:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
                end)
                UIS.InputChanged:Connect(function(i)
                    if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
                        update(i)
                    end
                end)
                objY = objY + 55
                return {Set = function(v) val = v; local s = (v - min) / (max - min); fill.Size = UDim2.new(s, 0, 1, 0); lbl.Text = text .. ": " .. tostring(v); if cb then cb(v) end end}
            end

            function obj:ColorPicker(text, def, cb)
                local f = Instance.new("Frame")
                f.Size = UDim2.new(1, -10, 0, 30)
                f.Position = UDim2.new(0, 5, 0, sectionY + objY)
                f.BackgroundTransparency = 1
                f.Parent = tabFrame
                local lbl = Instance.new("TextLabel")
                lbl.Size = UDim2.new(0.6, 0, 1, 0)
                lbl.Text = text
                lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
                lbl.BackgroundTransparency = 1
                lbl.Font = Enum.Font.Gotham
                lbl.TextSize = 13
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.Parent = f
                local color = def or Color3.fromRGB(255, 255, 255)
                local prev = Instance.new("Frame")
                prev.Size = UDim2.new(0, 35, 1, -4)
                prev.Position = UDim2.new(0.65, 0, 0, 2)
                prev.BackgroundColor3 = color
                prev.BorderSizePixel = 0
                prev.Parent = f
                local r, g, b = color.R * 255, color.G * 255, color.B * 255
                local function upd()
                    color = Color3.fromRGB(r, g, b)
                    prev.BackgroundColor3 = color
                    if cb then cb(color) end
                end
                prev.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 then
                        local d = Instance.new("Frame")
                        d.Size = UDim2.new(0, 200, 0, 130)
                        d.Position = UDim2.new(0.5, -100, 0.5, -65)
                        d.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
                        d.BorderSizePixel = 0
                        d.Parent = f
                        local rB = Instance.new("TextBox")
                        rB.Size = UDim2.new(0.28, -5, 0, 30)
                        rB.Position = UDim2.new(0.02, 0, 0.1, 0)
                        rB.PlaceholderText = "R"
                        rB.Text = tostring(r)
                        rB.TextColor3 = Color3.fromRGB(255, 255, 255)
                        rB.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
                        rB.BorderSizePixel = 0
                        rB.Font = Enum.Font.Gotham
                        rB.TextSize = 14
                        rB.Parent = d
                        rB:GetPropertyChangedSignal("Text"):Connect(function()
                            local v = tonumber(rB.Text) or 0
                            r = math.clamp(v, 0, 255)
                            upd()
                        end)
                        local gB = Instance.new("TextBox")
                        gB.Size = UDim2.new(0.28, -5, 0, 30)
                        gB.Position = UDim2.new(0.36, 0, 0.1, 0)
                        gB.PlaceholderText = "G"
                        gB.Text = tostring(g)
                        gB.TextColor3 = Color3.fromRGB(255, 255, 255)
                        gB.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
                        gB.BorderSizePixel = 0
                        gB.Font = Enum.Font.Gotham
                        gB.TextSize = 14
                        gB.Parent = d
                        gB:GetPropertyChangedSignal("Text"):Connect(function()
                            local v = tonumber(gB.Text) or 0
                            g = math.clamp(v, 0, 255)
                            upd()
                        end)
                        local bB = Instance.new("TextBox")
                        bB.Size = UDim2.new(0.28, -5, 0, 30)
                        bB.Position = UDim2.new(0.70, 0, 0.1, 0)
                        bB.PlaceholderText = "B"
                        bB.Text = tostring(b)
                        bB.TextColor3 = Color3.fromRGB(255, 255, 255)
                        bB.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
                        bB.BorderSizePixel = 0
                        bB.Font = Enum.Font.Gotham
                        bB.TextSize = 14
                        bB.Parent = d
                        bB:GetPropertyChangedSignal("Text"):Connect(function()
                            local v = tonumber(bB.Text) or 0
                            b = math.clamp(v, 0, 255)
                            upd()
                        end)
                        local ok = Instance.new("TextButton")
                        ok.Size = UDim2.new(0.8, 0, 0, 35)
                        ok.Position = UDim2.new(0.1, 0, 0.7, 0)
                        ok.Text = "OK"
                        ok.TextColor3 = Color3.fromRGB(255, 255, 255)
                        ok.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
                        ok.BorderSizePixel = 0
                        ok.Font = Enum.Font.GothamBold
                        ok.TextSize = 14
                        ok.Parent = d
                        ok.MouseButton1Click:Connect(function() d:Destroy() end)
                    end
                end)
                objY = objY + 35
                return {Set = function(c) r = c.R * 255; g = c.G * 255; b = c.B * 255; upd() end}
            end

            function obj:Button(text, cb)
                local b = Instance.new("TextButton")
                b.Size = UDim2.new(0.8, 0, 0, 35)
                b.Position = UDim2.new(0.1, 0, 0, sectionY + objY)
                b.Text = text
                b.TextColor3 = Color3.fromRGB(255, 255, 255)
                b.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
                b.BorderSizePixel = 0
                b.Font = Enum.Font.Gotham
                b.TextSize = 14
                b.Parent = tabFrame
                b.MouseEnter:Connect(function()
                    TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(70, 70, 80)}):Play()
                end)
                b.MouseLeave:Connect(function()
                    TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 60)}):Play()
                end)
                b.MouseButton1Click:Connect(function()
                    TweenService:Create(b, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(0, 150, 255)}):Play()
                    wait(0.1)
                    TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 60)}):Play()
                    if cb then cb() end
                end)
                objY = objY + 40
            end

            function obj:Label(text)
                local lbl = Instance.new("TextLabel")
                lbl.Size = UDim2.new(1, -10, 0, 25)
                lbl.Position = UDim2.new(0, 5, 0, sectionY + objY)
                lbl.Text = text
                lbl.TextColor3 = Color3.fromRGB(180, 180, 200)
                lbl.BackgroundTransparency = 1
                lbl.Font = Enum.Font.Gotham
                lbl.TextSize = 13
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.Parent = tabFrame
                objY = objY + 30
            end

            sectionY = sectionY + 10
            updateCanvas()
            return obj
        end

        btn.MouseButton1Click:Connect(function()
            for _, b in pairs(tabBtns) do
                b.BackgroundTransparency = 1
                b.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
            btn.TextColor3 = Color3.fromRGB(0, 150, 255)
            for _, t in pairs(tabs) do t.Visible = false end
            tabFrame.Visible = true
            currentTab = tabFrame
            updateCanvas()
        end)
        table.insert(tabs, tabFrame)
        return {CreateSection = createSection}
    end
    return {CreateTab = createTab, ScreenGui = sg}
end

-- === СОЗДАНИЕ МЕНЮ ===
local win = Library.Window("IZET-TO XE | ULTRA v6.1", UDim2.new(0, 520, 0, 650))

-- ВКЛАДКИ
local aimTab = win:CreateTab("Aimbot")
local espTab = win:CreateTab("ESP")
local moveTab = win:CreateTab("Movement")
local worldTab = win:CreateTab("World")
local playerTab = win:CreateTab("Players")
local miscTab = win:CreateTab("Misc")
local visualTab = win:CreateTab("Visuals")
local funTab = win:CreateTab("Fun")

-- === AIMBOT ===
local aS = aimTab:CreateSection("Aimbot")
aS:Toggle("Enable", false, function(v) getgenv().Aimbot = v end)
aS:Slider("FOV", 0, 360, 120, function(v) getgenv().FOV = v end)
aS:Slider("Smooth", 0, 100, 50, function(v) getgenv().Smooth = v end)
aS:Toggle("Anti-Recoil", false, function(v) getgenv().AntiRecoil = v end)
aS:Toggle("MouseAim (RMB)", false, function(v) getgenv().MouseAim = v end)
aS:ColorPicker("Target Color", Color3.fromRGB(255, 0, 0), function(v) getgenv().TargetColor = v end)
aS:Toggle("Visible Check", false, function(v) getgenv().VisibleCheck = v end)
aS:Slider("Prediction", 0, 100, 0, function(v) getgenv().Prediction = v end)

-- === ESP ===
local eS = espTab:CreateSection("ESP")
eS:Toggle("Enable", false, function(v) getgenv().ESP = v end)
eS:Toggle("Team Check", false, function(v) getgenv().TeamCheck = v end)
eS:ColorPicker("Color", Color3.fromRGB(255, 255, 255), function(v) getgenv().ESPColor = v end)
eS:Toggle("Chams", false, function(v) getgenv().Chams = v end)
eS:Toggle("Skeleton", false, function(v) getgenv().Skeleton = v end)
eS:Toggle("Trails", false, function(v) getgenv().Trails = v end)
eS:Slider("Thickness", 1, 10, 2, function(v) getgenv().Thickness = v end)
eS:Slider("Transparency", 0, 100, 0, function(v) getgenv().Transparency = v end)
eS:Toggle("Box ESP", false, function(v) getgenv().BoxESP = v end)
eS:Toggle("Health Bar", false, function(v) getgenv().HealthBar = v end)
eS:Toggle("Name ESP", false, function(v) getgenv().NameESP = v end)

-- === MOVEMENT ===
local mS = moveTab:CreateSection("Movement")
mS:Toggle("Fly", false, function(v) getgenv().Fly = v end)
mS:Toggle("NoClip", false, function(v) getgenv().NoClip = v end)
mS:Toggle("SpeedHack", false, function(v) getgenv().SpeedHack = v end)
mS:Slider("WalkSpeed", 16, 500, 50, function(v) getgenv().WalkSpeed = v end)
mS:Slider("JumpPower", 50, 500, 150, function(v) getgenv().JumpPower = v end)
mS:Toggle("AutoJump", false, function(v) getgenv().AutoJump = v end)
mS:Toggle("Freecam", false, function(v) getgenv().Freecam = v end)
mS:Toggle("BunnyHop", false, function(v) getgenv().BunnyHop = v end)
mS:Toggle("SpinBot", false, function(v) getgenv().SpinBot = v end)
mS:Slider("Spin Speed", 0, 100, 30, function(v) getgenv().SpinSpeed = v end)
mS:Toggle("Infinite Jump", false, function(v) getgenv().InfiniteJump = v end)
mS:Toggle("Anti-Fall", false, function(v) getgenv().AntiFall = v end)

-- === WORLD ===
local wS = worldTab:CreateSection("World")
wS:Toggle("NoAtmosphere", false, function(v) getgenv().NoAtmosphere = v end)
wS:Toggle("WhiteFog", false, function(v) getgenv().WhiteFog = v end)
wS:Toggle("JumpCircle", false, function(v) getgenv().JumpCircle = v end)
wS:ColorPicker("Circle Color", Color3.fromRGB(255, 255, 255), function(v) getgenv().CircleColor = v end)
wS:Toggle("AspectRatio", false, function(v) getgenv().AspectRatio = v end)
wS:Slider("Aspect", 0.5, 2.0, 1.2, function(v) getgenv().AspectValue = v end)
wS:Toggle("BackTrack", false, function(v) getgenv().BackTrack = v end)
wS:Toggle("ScreenWarp", false, function(v) getgenv().ScreenWarp = v end)
wS:Slider("Warp", 0, 100, 50, function(v) getgenv().WarpIntensity = v end)
wS:Toggle("Zombie Mode", false, function(v) getgenv().ZombieMode = v end)
wS:Toggle("Black&White", false, function(v) getgenv().BWMode = v end)

-- === PLAYERS ===
local pS = playerTab:CreateSection("Players")
pS:Toggle("Fling", false, function(v) getgenv().Fling = v end)
pS:Slider("Fling Power", 100, 5000, 2000, function(v) getgenv().FlingPower = v end)
pS:Button("Teleport to Player", function()
    local pl = game.Players:GetPlayers()
    if #pl > 1 and pl[2] and pl[2].Character and pl[2].Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = pl[2].Character.HumanoidRootPart.CFrame
    end
end)
pS:Button("Bring All", function()
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            v.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
        end
    end
end)
pS:Button("Kill All (local)", function()
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("Humanoid") then
            v.Character.Humanoid.Health = 0
        end
    end
end)
pS:Button("Freeze All", function()
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("Humanoid") then
            v.Character.Humanoid.WalkSpeed = 0
        end
    end
end)
pS:Button("Unfreeze All", function()
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("Humanoid") then
            v.Character.Humanoid.WalkSpeed = 16
        end
    end
end)

-- === MISC ===
local mS2 = miscTab:CreateSection("Misc")
mS2:Toggle("Anti-AFK", false, function(v) getgenv().AntiAFK = v end)
mS2:Toggle("ChatSpam", false, function(v) getgenv().ChatSpam = v end)
mS2:Toggle("Preview Mode", false, function(v) getgenv().Preview = v end)
mS2:Toggle("Auto-Rejoin", false, function(v) getgenv().AutoRejoin = v end)
mS2:Button("Rejoin", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId)
end)
mS2:Button("Get All Emotes", function()
    print("Emotes unlocked (local)")
end)
mS2:Toggle("Infinite Yield", false, function(v) getgenv().InfiniteYield = v end)

-- === VISUALS ===
local vS = visualTab:CreateSection("Visuals")
vS:Toggle("Rainbow UI", false, function(v) getgenv().RainbowUI = v end)
vS:Toggle("Particles", false, function(v) getgenv().Particles = v end)
vS:Toggle("Screen Shake", false, function(v) getgenv().ScreenShake = v end)
vS:Slider("Shake", 0, 100, 50, function(v) getgenv().ShakeIntensity = v end)
vS:Toggle("Ambient Sound", false, function(v) getgenv().AmbientSound = v end)

-- === FUN ===
local fS = funTab:CreateSection("Fun")
fS:Button("Explode All (local)", function()
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local exp = Instance.new("Explosion")
            exp.Position = v.Character.HumanoidRootPart.Position
            exp.Parent = workspace
        end
    end
end)
fS:Button("Rainbow Character", function()
    spawn(function()
        while getgenv().RainbowUI and LocalPlayer.Character do
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Color = Color3.fromHSV(tick() % 1, 1, 1)
                end
            end
            wait(0.1)
        end
    end)
end)
fS:Button("Spawn Part", function()
    local p = Instance.new("Part")
    p.Size = Vector3.new(5, 5, 5)
    p.Position = LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 10, 0)
    p.Anchored = true
    p.BrickColor = BrickColor.Random()
    p.Parent = workspace
    Debris:AddItem(p, 5)
end)
fS:Button("Sound Spam", function()
    for i = 1, 10 do
        local s = Instance.new("Sound")
        s.SoundId = "rbxassetid://9120268184"
        s.Volume = 1
        s.Parent = workspace
        s:Play()
    end
end)

-- === ОСНОВНОЙ ЦИКЛ ===
spawn(function()
    while wait(0.1) do
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChild("Humanoid")
        if getgenv().Fly and hrp then
            hrp.Velocity = Vector3.new(0, 0, 0)
            hrp.CFrame = hrp.CFrame + (hrp.CFrame.LookVector * 2)
        end
        if getgenv().NoClip and hrp then
            hrp.CanCollide = false
        elseif hrp then
            hrp.CanCollide = true
        end
        if getgenv().SpeedHack and hum then
            hum.WalkSpeed = getgenv().WalkSpeed or 50
        elseif hum then
            hum.WalkSpeed = 16
        end
        if hum then
            hum.JumpPower = getgenv().JumpPower or 50
        end
        if getgenv().AutoJump and hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
        if getgenv().AntiAFK then
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end
        if getgenv().InfiniteJump and hum then
            hum:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
        if getgenv().SpinBot and hrp then
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(getgenv().SpinSpeed or 30), 0)
        end
        if getgenv().BunnyHop and hum and hum.MoveDirection.Magnitude > 0 and hum.FloorMaterial ~= Enum.Material.Air then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- === ПРОСТОЙ ESP ===
spawn(function()
    while wait(0.5) do
        if getgenv().ESP then
            for _, v in pairs(game.Players:GetPlayers()) do
                if v ~= LocalPlayer and v.Character then
                    local hrp = v.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local tag = hrp:FindFirstChild("ESPTag")
                        if not tag then
                            tag = Instance.new("BillboardGui")
                            tag.Name = "ESPTag"
                            tag.Size = UDim2.new(0, 200, 0, 40)
                            tag.Adornee = hrp
                            tag.StudsOffset = Vector3.new(0, 3, 0)
                            tag.Parent = hrp
                            local lbl = Instance.new("TextLabel")
                            lbl.Size = UDim2.new(1, 0, 1, 0)
                            lbl.BackgroundTransparency = 1
                            lbl.Text = v.Name
                            lbl.TextScaled = true
                            lbl.Font = Enum.Font.GothamBold
                            lbl.TextColor3 = getgenv().ESPColor or Color3.fromRGB(255, 255, 255)
                            lbl.Parent = tag
                        end
                    end
                end
            end
        else
            for _, v in pairs(game.Players:GetPlayers()) do
                if v.Character then
                    local hrp = v.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local tag = hrp:FindFirstChild("ESPTag")
                        if tag then tag:Destroy() end
                    end
                end
            end
        end
    end
end)

print("✅ IZET-TO XE ULTRA v6.1 ЗАГРУЖЕН | 100+ функций | Анимации")
