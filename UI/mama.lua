local Players = game:GetService("Players")
local Input = game:GetService("UserInputService")
local Run = game:GetService("RunService")
local Tween = game:GetService("TweenService")
local TextService = game:GetService("TextService")

local Classic, Window, Tab, Control = {}, {}, {}, {}
Window.__index = Window
Tab.__index = Tab
Control.__index = Control

local px = UDim2.fromOffset
local box = UDim2.new
local point = Vector2.new
local rgb = Color3.fromRGB
local white, black = rgb(255, 255, 255), rgb(0, 0, 0)
local face, gray, dark = rgb(192, 192, 192), rgb(128, 128, 128), rgb(64, 64, 64)
local light, navy, blue = rgb(223, 223, 223), rgb(0, 0, 128), rgb(16, 132, 208)
local green, red = rgb(0, 128, 0), rgb(165, 20, 16)
local normal, bold, mono = Enum.Font.SourceSans, Enum.Font.SourceSansBold, Enum.Font.Code
local center, right = Enum.TextXAlignment.Center, Enum.TextXAlignment.Right
local full = box(1, 0, 1, 0)
local current
local function object(class, parent, name, props)
    local item = Instance.new(class)
    item.Name = name
    for key, value in pairs(props) do
        item[key] = value
    end
    item.Parent = parent
    return item
end

local function frame(parent, name, pos, size, color, z)
    return object("Frame", parent, name, {
        Position = pos,
        Size = size,
        BorderSizePixel = 0,
        BackgroundColor3 = color or face,
        BackgroundTransparency = color and 0 or 1,
        ZIndex = z or 1,
    })
end

local function text(parent, value, pos, size, font, height, color, align)
    return object("TextLabel", parent, "Caption", {
        Position = pos,
        Size = size,
        BackgroundTransparency = 1,
        Text = tostring(value or ""),
        TextColor3 = color or black,
        Font = font or normal,
        TextSize = height or 16,
        TextXAlignment = align or Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
end

local function hit(parent, name, pos, size)
    return object("TextButton", parent, name, {
        Text = "",
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Position = pos or px(0, 0),
        Size = size or full,
        ZIndex = 5,
        Active = true,
    })
end

local function ease(item, time, changes)
    Tween:Create(item, TweenInfo.new(time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), changes):Play()
end

local function gradient(parent)
    return object("UIGradient", parent, "TitleGradient", { Color = ColorSequence.new(navy, blue) })
end

local function edge(parent, inset, width)
    local w = width or 2
    local line = frame(parent, "Bevel", px(0, 0), full, nil, 3)
    local top = frame(line, "Highlight", px(0, 0), box(1, 0, 0, w), white)
    local left = frame(line, "Left", px(0, 0), box(0, w, 1, 0), white)
    local bottom = frame(line, "Shadow", box(0, w, 1, -w), box(1, -w, 0, w), dark)
    local last = frame(line, "Right", box(1, -w, 0, w), box(0, w, 1, -w), dark)
    local function paint(pressed)
        local first, second = pressed and dark or white, pressed and white or dark
        top.BackgroundColor3 = first
        left.BackgroundColor3 = first
        bottom.BackgroundColor3 = second
        last.BackgroundColor3 = second
    end
    paint(inset)
    return paint
end

local function panel(parent, name, pos, size, inset, color, z)
    local item = frame(parent, name, pos, size, color or face, z)
    edge(item, inset)
    return item
end

local function action(parent, name, title, pos, size, callback)
    local button = hit(parent, name, pos, size)
    button.BackgroundTransparency = 0
    button.BackgroundColor3 = face
    local paint = edge(button)
    local label = text(button, title, px(0, 0), full, bold, 15, black, center)
    local function press(on)
        paint(on)
        label.Position = on and px(2, 2) or px(0, 0)
    end
    button.MouseButton1Down:Connect(function()
        press(true)
    end)
    button.MouseButton1Up:Connect(function()
        press(false)
    end)
    button.MouseLeave:Connect(function()
        press(false)
    end)
    button.Activated:Connect(function()
        press(false)
        callback()
    end)
    return button, label
end

local function field(parent, name, placeholder, pos, size, padding)
    local outer = panel(parent, name, pos, size, true, white)
    local edit = object("TextBox", outer, "Input", {
        Position = px(padding or 6, 2),
        Size = box(1, -(padding or 6) - 6, 1, -4),
        Text = "",
        BackgroundTransparency = 1,
        TextColor3 = black,
        PlaceholderText = placeholder or "",
        PlaceholderColor3 = gray,
        ClearTextOnFocus = false,
        Font = mono,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClipsDescendants = true,
    })
    return edit, outer
end

local function scroll(parent, name, pos, size)
    return object("ScrollingFrame", parent, name, {
        Position = pos,
        Size = size,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = px(0, 0),
        ScrollBarThickness = 5,
        ScrollBarImageColor3 = gray,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ElasticBehavior = Enum.ElasticBehavior.Never,
        ClipsDescendants = true,
    })
end

local function pointer(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
end

local function drag(window, target, update, scroller)
    target.Active = true
    target.InputBegan:Connect(function(input)
        if not pointer(input) or window.Drag or window.Modal then
            return
        end
        if scroller then
            scroller.ScrollingEnabled = false
        end
        window.Drag = { Input = input, Start = input.Position, Update = update, Scroll = scroller }
        update(input.Position, 0, 0, true)
    end)
end

local function fraction(obj, pos)
    local origin, size = obj.AbsolutePosition, obj.AbsoluteSize
    return math.clamp((pos.X - origin.X) / math.max(1, size.X), 0, 1),
        math.clamp((pos.Y - origin.Y) / math.max(1, size.Y), 0, 1)
end

local tones = {
    Start = {
        { 0, 330, 2.8 },
        { 0.32, 659, 2.4 },
        { 1.12, 494, 2.8 },
        { 1.24, 587, 2.4 },
        { 1.35, 740, 2.8 },
        { 1.45, 988, 2.9 },
        { 2.5, 880, 2.4 },
        { 3.3, 740, 2.25 },
        { 4.1, 659, 1.9 },
    },
    Notice = { { 0, 392, 0.28 }, { 0.09, 587, 0.4 }, { 0.17, 784, 0.34 } },
    Click = { { 0, 820, 0.05 }, { 0.02, 1030, 0.05 } },
    Minimize = { { 0, 990, 0.12 }, { 0.045, 660, 0.1 }, { 0.08, 440, 0.12 } },
}

local audioCache = {}
local function synthesize(notes)
    local rate = 16000
    local last = notes[#notes]
    local count = math.ceil((last[1] + last[3]) * rate)
    local wave = buffer.create(44 + 2 * count)
    buffer.writestring(wave, 0, "RIFF")
    buffer.writeu32(wave, 4, 36 + 2 * count)
    buffer.writestring(wave, 8, "WAVEfmt ")
    buffer.writeu32(wave, 16, 16)
    buffer.writeu16(wave, 20, 1)
    buffer.writeu16(wave, 22, 1)
    buffer.writeu32(wave, 24, rate)
    buffer.writeu32(wave, 28, rate * 2)
    buffer.writeu16(wave, 32, 2)
    buffer.writeu16(wave, 34, 16)
    buffer.writestring(wave, 36, "data")
    buffer.writeu32(wave, 40, 2 * count)
    for _, note in ipairs(notes) do
        local start = math.floor(note[1] * rate)
        local length = math.floor(note[3] * rate)
        for i = 0, length - 1 do
            local t = i / rate
            local phase = 2 * math.pi * t * note[2]
            local level = math.min(1, t * 220) * (1 - i / length) ^ 3
            local sample = (math.sin(phase) + 0.22 * math.sin(phase * 2.007)) * level * 5400
            local index = 44 + 2 * (start + i)
            buffer.writei16(
                wave,
                index,
                math.clamp(math.floor(buffer.readi16(wave, index) + sample), -32768, 32767)
            )
        end
    end
    return buffer.tostring(wave)
end

function Window:Play(key)
    if not self.Sound or self.Dead then
        return
    end
    task.defer(function()
        local id = self.Sounds[key] or audioCache[key]
        local asset = getcustomasset or getsynasset
        if not id and asset and writefile and tones[key] then
            local ok, result = pcall(function()
                local file = "ClassicUI_" .. key .. "_v1.wav"
                if not isfile or not isfile(file) then
                    writefile(file, synthesize(tones[key]))
                end
                return asset(file)
            end)
            if ok then
                id = result
                audioCache[key] = id
            end
        end
        if id and not self.Dead then
            local sound = object("Sound", self.Gui, key, { SoundId = id, Volume = 0.5 })
            sound:Play()
            task.delay(8, function()
                sound:Destroy()
            end)
        end
    end)
end

local function logo(parent)
    local art = frame(parent, "Retro M", box(0.5, -151, 0.5, -168.5), px(302, 260))
    local ink = rgb(6, 6, 6)
    local coral, sky = rgb(235, 92, 82), rgb(100, 171, 215)
    local function polygon(color, coords)
        local low, high = 260, 0
        for i = 2, #coords, 2 do
            low = math.min(low, coords[i])
            high = math.max(high, coords[i])
        end
        for y = low + 1, high, 2 do
            local crossings = {}
            for i = 1, #coords, 2 do
                local j = i + 2 > #coords and 1 or i + 2
                local x1, y1, x2, y2 = coords[i], coords[i + 1], coords[j], coords[j + 1]
                if (y1 > y) ~= (y2 > y) then
                    table.insert(crossings, math.round(x1 + (x2 - x1) * (y - y1) / (y2 - y1)))
                end
            end
            table.sort(crossings)
            for i = 1, #crossings, 2 do
                frame(art, "Ink", px(crossings[i], y - 1), px(crossings[i + 1] - crossings[i], 3), color)
            end
        end
    end
    polygon(ink, {
        94,
        218,
        161,
        46,
        188,
        43,
        216,
        44,
        215,
        114,
        260,
        58,
        282,
        72,
        302,
        89,
        234,
        260,
        218,
        246,
        197,
        234,
        222,
        172,
        192,
        208,
        167,
        200,
        168,
        156,
        144,
        216,
        118,
        215,
    })
    polygon(coral, { 140, 126, 168, 54, 206, 52, 204, 130, 178, 125, 178, 105, 171, 125 })
    polygon(sky, { 108, 207, 136, 136, 165, 135, 138, 206 })
    polygon(sky, { 176, 192, 178, 136, 199, 140, 180, 193 })
    polygon(rgb(151, 202, 97), { 212, 133, 262, 71, 290, 92, 263, 161, 242, 146, 248, 128, 236, 142 })
    local yellow = rgb(255, 211, 17)
    polygon(yellow, { 188, 194, 207, 142, 228, 150, 192, 197 })
    polygon(yellow, { 209, 229, 239, 155, 259, 172, 230, 244 })
    for col = 0, 4 do
        for row = 0, 6 do
            local w = 9 + col * 4
            local h = 7 + col * 2
            local x = 60 + col * 18 - row * 9
            local y = col * 11 + row * 25
            local color = row % 3 == 0 and ink or row < 3 and coral or sky
            polygon(color, { x, y, x + w, y - 2, x + w - 6, y + h - 2, x - 6, y + h })
        end
    end
end

function Window:Intro(duration)
    if self.Boot or self.Dead then
        return
    end
    self:ClosePopup()
    local cover = object("CanvasGroup", self.Shell, "Startup", {
        Position = px(5, 48),
        Size = box(1, -10, 1, -53),
        BorderSizePixel = 0,
        BackgroundColor3 = face,
        ZIndex = 10,
    })
    logo(cover)
    local track = panel(cover, "Loading", box(0.5, -166, 1, -86), px(332, 24), true, white)
    local clip = frame(track, "Clip", px(4, 4), box(1, -8, 1, -8))
    clip.ClipsDescendants = true
    local blocks = frame(clip, "Marquee", px(-92, 0), px(92, 16))
    for i = 0, 3 do
        frame(blocks, "Cell", px(i * 23, 0), px(20, 16), rgb(0, 16 + i * 34, 80 + i * 55))
    end
    text(
        cover,
        "Starting " .. self.Title .. "...",
        box(0, 0, 1, -56),
        box(1, 0, 0, 30),
        mono,
        15,
        black,
        center
    )
    local boot = { Layer = cover, Blocks = blocks, Elapsed = 0, Duration = math.max(0.45, duration or 7) }
    self.Boot = boot
    self:Play("Start")
    hit(cover, "Skip").Activated:Connect(function()
        boot.Elapsed = math.max(boot.Elapsed, boot.Duration - 0.4)
    end)
end

function Window:ClosePopup()
    if self.Popup then
        self.Popup:Destroy()
        self.Popup = nil
    end
end

function Window:SetStatus(value)
    self.Status.Text = tostring(value)
end

function Window:SetMinimized(value)
    if self.Modal or self.Dead then
        return
    end
    self:ClosePopup()
    self.Minimized = value
    self.Content.Visible = not value
    if self.Boot then
        self.Boot.Layer.Visible = not value
    end
    self.MinLabel.Text = value and "□" or "_"
    ease(self.Shell, 0.17, { Size = px(self.Width, value and 52 or self.Height) })
    self:Play("Minimize")
end

function Window:Destroy()
    if self.Dead then
        return
    end
    self.Dead = true
    for _, connection in ipairs(self.Connections) do
        connection:Disconnect()
    end
    if current == self then
        current = nil
    end
    self.Gui:Destroy()
end

function Window:Dialog(opts)
    if self.Modal or self.Dead then
        return
    end
    if self.Minimized then
        self:SetMinimized(false)
    end
    self:ClosePopup()
    local shade = hit(self.Shell, "Modal")
    shade.ZIndex = 30
    shade.BackgroundColor3 = black
    shade.BackgroundTransparency = 0.63
    self.Modal = shade
    local card = panel(shade, "Dialog", box(0.5, -230, 0.5, -106), px(460, 212), false)
    gradient(frame(card, "TitleBar", px(4, 4), box(1, -8, 0, 38), white))
    text(card, opts.Title, px(15, 4), box(1, -30, 0, 38), bold, 17, white)
    local body = text(card, opts.Text, px(20, 58), box(1, -40, 0, 84), normal, 16)
    body.TextWrapped = true
    body.TextYAlignment = Enum.TextYAlignment.Top
    local remaining = math.max(0, math.floor(opts.Countdown or 0))
    local function finish(yes)
        if self.Modal ~= shade or (yes and remaining > 0) then
            return
        end
        self.Modal = nil
        shade:Destroy()
        self:Play("Click")
        if opts.Callback then
            opts.Callback(yes)
        end
    end
    action(card, "Cancel", opts.Cancel or "No", px(170, 156), px(132, 38), function()
        finish(false)
    end)
    local _, label = action(card, "Confirm", opts.Confirm or "Yes", px(314, 156), px(132, 38), function()
        finish(true)
    end)
    local function count()
        if self.Dead or self.Modal ~= shade then
            return
        end
        local title = opts.Confirm or "Yes"
        label.Text = remaining > 0 and title .. " (" .. remaining .. ")" or title
        label.TextColor3 = remaining > 0 and gray or black
        if remaining > 0 then
            task.delay(1, function()
                remaining -= 1
                count()
            end)
        end
    end
    count()
end

function Window:Notify(opts)
    if self.Dead then
        return
    end
    if type(opts) == "string" then
        opts = { Text = opts }
    end
    local item = panel(self.Root, "Notification", box(1, 10, 1, -106), px(364, 86), false, face, 15)
    gradient(frame(item, "TitleBar", px(4, 4), box(1, -8, 0, 32), white))
    local badge = frame(item, "Info", px(12, 9), px(22, 22), white)
    object("UICorner", badge, "Round", { CornerRadius = UDim.new(1, 0) })
    text(badge, "i", px(0, -1), full, bold, 18, navy, center)
    text(item, opts.Title or self.Title, px(40, 4), px(214, 32), bold, 16, white)
    local clock = text(item, "", px(254, 4), px(70, 32), mono, 13, white, right)
    text(item, opts.Text, px(14, 40), px(336, 28), normal, 16)
    local rail = panel(item, "Timer", px(12, 69), px(340, 10), true, white)
    local bar = frame(rail, "Progress", px(2, 2), box(1, -4, 0, 6), navy)
    local duration = math.max(0.3, opts.Duration or 3)
    local toast = { Frame = item, Clock = clock, Bar = bar, Duration = duration, Time = duration }
    function toast:Close()
        if self.Closed then
            return
        end
        self.Closed = true
        ease(item, 0.19, { Position = box(1, 10, 1, self.Y or -106) })
        task.delay(0.21, function()
            item:Destroy()
        end)
    end
    action(item, "Dismiss", "x", px(332, 8), px(23, 23), function()
        toast:Close()
    end)
    table.insert(self.Notices, 1, toast)
    self:Play("Notice")
    return toast
end

function Window:Step(dt)
    self.Frames += 1
    self.Elapsed += dt
    if self.Elapsed >= 0.5 then
        self.FPS.Text = "FPS: " .. math.round(self.Frames / self.Elapsed)
        self.Elapsed, self.Frames = 0, 0
    end
    local boot = self.Boot
    if boot and not self.Minimized then
        boot.Elapsed += dt
        boot.Blocks.Position = px(math.floor((boot.Elapsed * 430) % 416) - 92, 0)
        boot.Layer.GroupTransparency = math.clamp(1 - (boot.Duration - boot.Elapsed) / 0.4, 0, 1)
        if boot.Elapsed >= boot.Duration then
            boot.Layer:Destroy()
            self.Boot = nil
        end
    end
    for i = #self.Notices, 1, -1 do
        local toast = self.Notices[i]
        toast.Time -= dt
        if toast.Time <= 0 or i > self.MaxNotices then
            toast:Close()
        end
        if toast.Closed then
            table.remove(self.Notices, i)
        end
    end
    for i, toast in ipairs(self.Notices) do
        local y = -106 - (i - 1) * 96
        if toast.Y ~= y or toast.Margin ~= self.Margin then
            toast.Y, toast.Margin = y, self.Margin
            ease(toast.Frame, 0.19, { Position = box(1, -364 - self.Margin, 1, y) })
        end
        local value = string.format("%.1f", toast.Time)
        if toast.Clock.Text ~= value then
            toast.Clock.Text = value
        end
        toast.Bar.Size = px(math.round(336 * toast.Time / toast.Duration), 6)
    end
end

function Window:Move(x, y)
    self.X = math.clamp(x, 0, math.max(0, self.ViewWidth - self.Width))
    self.Y = math.clamp(y, 0, math.max(0, self.ViewHeight - self.Height))
    self.Shell.Position = px(math.round(self.X), math.round(self.Y))
end

function Window:Fit()
    local size = self.Screen.AbsoluteSize
    if size.X < 1 or size.Y < 1 then
        return
    end
    local scale = math.min(
        math.max(0.1, self.Zoom),
        size.X / (self.Width + 28),
        size.Y / (self.Height + 28),
        size.Y / 648
    )
    self.Scale.Scale = scale
    self.ViewWidth, self.ViewHeight = size.X / scale, size.Y / scale
    self.Root.Size = px(self.ViewWidth, self.ViewHeight)
    self.MaxNotices = math.clamp(math.floor((self.ViewHeight - 12) / 96), 1, 6)
    self.Margin = math.min(86, math.floor(self.ViewWidth * 0.06))
    self:Move((self.ViewWidth - self.Width) / 2, (self.ViewHeight - self.Height) / 2)
end

function Window:Connect(signal, handler)
    table.insert(self.Connections, signal:Connect(handler))
end

function Window:BindInput()
    local lastX, lastY
    drag(self, self.Handle, function(pos, dx, dy, start)
        if start then
            lastX, lastY = self.X, self.Y
        end
        self:Move(lastX + dx, lastY + dy)
    end)
    local w, h
    drag(self, self.Resize, function(pos, dx, dy, start)
        if start then
            w, h = self.Width, self.Height
        end
        if self.Minimized or self.Boot then
            return
        end
        self.Width = math.round(math.clamp(w + dx, 640, math.max(640, self.ViewWidth - self.X)))
        self.Height = math.round(math.clamp(h + dy, 350, math.max(350, self.ViewHeight - self.Y)))
        self.Shell.Size = px(self.Width, self.Height)
    end)
    local function release()
        if self.Drag and self.Drag.Scroll then
            self.Drag.Scroll.ScrollingEnabled = true
        end
        self.Drag = nil
    end
    self:Connect(Input.InputChanged, function(input)
        local grab = self.Drag
        if not grab then
            return
        end
        if
            input == grab.Input
            or (
                grab.Input.UserInputType == Enum.UserInputType.MouseButton1
                and input.UserInputType == Enum.UserInputType.MouseMovement
            )
        then
            local scale = self.Scale.Scale
            grab.Update(
                input.Position,
                (input.Position.X - grab.Start.X) / scale,
                (input.Position.Y - grab.Start.Y) / scale,
                false
            )
        end
    end)
    self:Connect(Input.InputEnded, function(input)
        if
            self.Drag
            and (
                input == self.Drag.Input
                or (
                    input.UserInputType == Enum.UserInputType.MouseButton1
                    and self.Drag.Input.UserInputType == input.UserInputType
                )
            )
        then
            release()
        end
    end)
    self:Connect(Input.WindowFocusReleased, release)
    self:Connect(Input.InputBegan, function(input, processed)
        if pointer(input) then
            if self.Popup then
                local p, s = self.Popup.AbsolutePosition, self.Popup.AbsoluteSize
                local x, y = input.Position.X - p.X, input.Position.Y - p.Y
                if x < 0 or x > s.X or y < 0 or y > s.Y then
                    self:ClosePopup()
                end
            end
            return
        end
        if input.UserInputType ~= Enum.UserInputType.Keyboard or Input:GetFocusedTextBox() then
            return
        end
        local key = input.KeyCode
        if self.Binding then
            local bind = self.Binding
            self.Binding = nil
            bind:Set(key == Enum.KeyCode.Escape and bind.Value or key)
            return
        end
        if processed or self.Modal then
            return
        end
        if key == self.ToggleKey then
            self.Shell.Visible = not self.Shell.Visible
        end
        for _, bind in ipairs(self.Bindings) do
            if bind.Value == key and bind.OnPress then
                task.spawn(bind.OnPress, key)
            end
        end
    end)
    self:Connect(self.Screen:GetPropertyChangedSignal("AbsoluteSize"), function()
        self:Fit()
    end)
    self:Connect(Run.RenderStepped, function(dt)
        self:Step(dt)
    end)
end

function Window:Search(query)
    self:ClosePopup()
    self.Clear.Visible = query ~= ""
    if self.Boot or self.Modal or query == "" then
        return
    end
    if self.Minimized then
        self:SetMinimized(false)
    end
    local matches = {}
    for _, tab in ipairs(self.Tabs) do
        for _, item in ipairs(tab.Items) do
            if (item.Name .. " " .. item.Description):lower():find(query:lower(), 1, true) then
                table.insert(matches, item)
            end
        end
    end
    local height = math.min(self.Height - 66, 314, math.max(1, #matches) * 51 + 6)
    local results = panel(self.Shell, "Results", box(1, -430, 0, 50), px(340, height), true, white, 20)
    self.Popup = results
    local list = scroll(results, "Matches", px(3, 3), box(1, -6, 1, -6))
    list.CanvasSize = px(0, 51 * #matches)
    if #matches == 0 then
        text(list, "Không tìm thấy", px(12, 0), full, normal, 16, gray)
    end
    for i, item in ipairs(matches) do
        local button = hit(list, item.Name, px(0, (i - 1) * 51), box(1, -6, 0, 51))
        button.BackgroundTransparency = 0
        button.BackgroundColor3 = white
        text(button, item.Name, px(12, 2), box(1, -20, 0, 26), bold, 16)
        text(button, "Tab: " .. item.Tab.Name, px(12, 26), box(1, -20, 0, 22), normal, 14, navy)
        frame(button, "Line", px(0, 49), box(1, 0, 0, 2), gray)
        button.MouseEnter:Connect(function()
            button.BackgroundColor3 = rgb(226, 234, 255)
        end)
        button.MouseLeave:Connect(function()
            button.BackgroundColor3 = white
        end)
        button.Activated:Connect(function()
            self.Query.Text = ""
            self:ClosePopup()
            item.Tab:Select()
            local page = item.Tab.Page
            local limit = math.max(0, item.Tab.Total - (self.Height - 102))
            ease(page, 0.2, { CanvasPosition = point(0, math.clamp(item.Top - 10, 0, limit)) })
            item.Outline.Transparency = 0
            task.delay(0.52, function()
                if not self.Dead then
                    ease(item.Outline, 0.32, { Transparency = 1 })
                end
            end)
        end)
    end
end

function Classic:CreateWindow(opts)
    opts = opts or {}
    if current then
        current:Destroy()
    end
    local self = setmetatable({
        Title = opts.Title or "Classic",
        Width = math.max(640, opts.Width or 720),
        Height = math.max(460, opts.Height or 460),
        Zoom = opts.Scale or 1.25,
        ToggleKey = opts.ToggleKey or Enum.KeyCode.RightShift,
        Sound = opts.Sound ~= false,
        Sounds = opts.Sounds or {},
        Frames = 0,
        Elapsed = 0,
        Tabs = {},
        Notices = {},
        Bindings = {},
        Connections = {},
        MaxNotices = 6,
        Margin = 86,
    }, Window)
    current = self
    local parent = opts.Parent or Players.LocalPlayer:WaitForChild("PlayerGui")
    local old = parent:FindFirstChild("ClassicDesktopUI")
    if old then
        old:Destroy()
    end
    self.Gui = object("ScreenGui", parent, "ClassicDesktopUI", {
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        DisplayOrder = 700,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    self.Screen = frame(self.Gui, "Screen", px(0, 0), full)
    self.Root = frame(self.Screen, "Desktop", px(0, 0), full)
    self.Scale = object("UIScale", self.Root, "DPI", { Scale = 1 })
    local shell = panel(self.Root, "Window", px(0, 0), px(self.Width, self.Height), false)
    shell.Active = true
    shell.ClipsDescendants = true
    self.Shell = shell
    local header = frame(shell, "Header", px(6, 6), box(1, -12, 0, 40), white, 6)
    gradient(header)
    local titleWidth = math.min(202, TextService:GetTextSize(self.Title, 18, bold, point(4096, 100)).X + 6)
    text(header, self.Title, px(12, 0), px(titleWidth, 40), bold, 18, white)
    text(header, opts.Subtitle, px(14 + titleWidth, 0), box(1, -titleWidth - 330, 1, 0), normal, 13, light)
    self.Handle = hit(header, "Move", px(0, 0), box(1, -304, 1, 0))
    local edit, outer = field(header, "Search", "Tìm kiếm...", box(1, -294, 0, 5), px(210, 30), 30)
    self.Query = edit
    edit.Size = box(1, -54, 1, -4)
    edit.Font = normal
    local lens = frame(outer, "Lens", px(8, 7), px(13, 13))
    object("UICorner", lens, "Circle", { CornerRadius = UDim.new(1, 0) })
    object("UIStroke", lens, "Rim", { Thickness = 1.4, Color = gray })
    frame(outer, "Handle", px(18, 20), px(9, 2), gray).Rotation = 45
    self.Clear = hit(outer, "Clear", box(1, -26, 0, 0), px(26, 30))
    text(self.Clear, "x", px(0, 0), full, bold, 16, red, center)
    self.Clear.Visible = false
    self.Clear.Activated:Connect(function()
        edit.Text = ""
        self:ClosePopup()
    end)
    edit:GetPropertyChangedSignal("Text"):Connect(function()
        self:Search(edit.Text)
    end)
    edit.Focused:Connect(function()
        self:Search(edit.Text)
    end)
    local _, minLabel = action(header, "Minimize", "_", box(1, -72, 0, 6), px(30, 28), function()
        self:SetMinimized(not self.Minimized)
    end)
    self.MinLabel = minLabel
    action(header, "Close", "X", box(1, -38, 0, 6), px(30, 28), function()
        self:Dialog({
            Title = "Close Window?",
            Text = "Are you sure you want to close this window?",
            Countdown = 2,
            Callback = function(yes)
                if yes then
                    self:Destroy()
                end
            end,
        })
    end)
    local content = frame(shell, "Content", px(0, 0), full)
    self.Content = content
    self.Nav = scroll(content, "Tabs", px(14, 62), box(0, 168, 1, -104))
    self.Pages = panel(content, "Pages", px(180, 54), box(1, -188, 1, -94), false)
    local function status(name, pos, size)
        local area = frame(content, name, pos, size, face)
        frame(area, "Top", px(0, 0), box(1, 0, 0, 2), gray)
        frame(area, "Left", px(0, 0), box(0, 2, 1, 0), gray)
        frame(area, "Bottom", box(0, 0, 1, -2), box(1, 0, 0, 2), white)
        frame(area, "Right", box(1, -2, 0, 0), box(0, 2, 1, 0), white)
        return text(area, "", px(9, 0), box(1, -14, 1, 0), normal, 15, dark)
    end
    self.Status = status("Status", box(0, 8, 1, -36), box(1, -262, 0, 30))
    self.TabName = status("CurrentTab", box(1, -248, 1, -36), px(140, 30))
    self.FPS = status("FPS", box(1, -102, 1, -36), px(94, 30))
    self.Resize = hit(content, "Resize", box(1, -34, 1, -34), px(32, 32))
    for i = 1, 9 do
        frame(self.Resize, "Grip", px(30 - i * 2, 10 + i * 2), px(i * 2, 2), gray)
    end
    self:Fit()
    self:BindInput()
    self:Connect(self.Gui.Destroying, function()
        if not self.Dead then
            self.Dead = true
            for _, connection in ipairs(self.Connections) do
                connection:Disconnect()
            end
        end
    end)
    if opts.Intro ~= false then
        self:Intro(opts.IntroDuration)
    end
    return self
end

function Window:CreateTab(name)
    if type(name) == "table" then
        name = name.Name
    end
    local index = #self.Tabs
    local button = hit(self.Nav, name, px(0, index * 44), box(1, 0, 0, 40))
    button.BackgroundColor3 = face
    button.BackgroundTransparency = 0
    edge(button)
    local mark = frame(button, "Selection", px(4, 4), px(5, 32), navy)
    local label = text(button, name, px(16, 0), box(1, -24, 1, 0), normal, 16)
    local page = scroll(self.Pages, name, px(4, 4), box(1, -8, 1, -8))
    local tab = setmetatable(
        { Window = self, Name = name, Page = page, Mark = mark, NavLabel = label, Items = {}, Total = 0 },
        Tab
    )
    table.insert(self.Tabs, tab)
    page.Visible = false
    mark.Visible = false
    self.Nav.CanvasSize = px(0, 44 * (index + 1))
    button.Activated:Connect(function()
        tab:Select()
        self:Play("Click")
    end)
    if index == 0 then
        tab:Select()
    end
    return tab
end

function Tab:Select()
    local window = self.Window
    window:ClosePopup()
    window.Selected = self
    window.TabName.Text = "Tab: " .. self.Name
    for _, tab in ipairs(window.Tabs) do
        local active = tab == self
        tab.Page.Visible = active
        tab.Mark.Visible = active
        tab.NavLabel.TextColor3 = active and navy or black
        tab.NavLabel.Font = active and bold or normal
        tab.NavLabel.Position = px(active and 12 or 18, 0)
    end
end

function Tab:Layout()
    local y = 14
    for _, item in ipairs(self.Items) do
        item.Top = y
        item.Frame.Position = px(10, y)
        item.Frame.Size = box(1, -26, 0, item.Height)
        y += item.Height + 8
    end
    self.Total = y + 6
    self.Page.CanvasSize = px(0, self.Total)
end

function Tab:Row(opts, height, space, plain)
    local row = frame(self.Page, opts.Name, px(0, 0), full, face)
    local item = setmetatable({
        Name = opts.Name,
        Description = opts.Description or "",
        Tab = self,
        Window = self.Window,
        Frame = row,
        Height = height,
        Callback = opts.Callback,
        Value = opts.Default,
    }, Control)
    item.Outline = object("UIStroke", row, "Focus", { Color = navy, Thickness = 2, Transparency = 1 })
    if not plain then
        frame(row, "Top", px(0, 0), box(1, 0, 0, 2), white)
        frame(row, "Left", px(0, 0), box(0, 2, 1, 0), white)
        frame(row, "Bottom", box(0, 0, 1, -2), box(1, 0, 0, 2), light)
        frame(row, "Right", box(1, -2, 0, 0), box(0, 2, 1, 0), light)
        local desc = item.Description ~= ""
        item.Title = text(
            row,
            item.Name,
            px(24, desc and 7 or 0),
            box(1, -space - 30, 0, desc and 26 or height),
            bold,
            18
        )
        if desc then
            text(row, item.Description, px(24, 32), box(1, -space - 30, 0, 24), normal, 15, dark)
        end
    end
    table.insert(self.Items, item)
    self:Layout()
    return item
end

function Control:Get()
    return self.Value
end

function Control:Set(value, silent)
    if self.Normalize then
        value = self.Normalize(value)
    end
    local changed = self.Value ~= value
    self.Value = value
    if self.Paint then
        self.Paint(value, silent)
    end
    if changed and not silent then
        local display = typeof(value) == "Color3" and ("#" .. value:ToHex())
            or type(value) == "table" and table.concat(value, ", ")
            or tostring(value)
        self.Window:SetStatus(self.Name .. " " .. display)
        if self.Callback then
            task.spawn(self.Callback, value)
        end
    end
    return self
end

function Tab:Section(name)
    local item = self:Row({ Name = name }, 52, 0, true)
    local row = item.Frame
    frame(row, "Rule", px(0, 25), box(1, 0, 0, 2), gray)
    frame(row, "Highlight", px(0, 27), box(1, 0, 0, 2), white)
    for _, side in ipairs({ 0, 1 }) do
        frame(row, "End", box(side, -side * 2, 0, 26), px(2, 15), gray)
    end
    local width = TextService:GetTextSize(name, 18, bold, point(4096, 100)).X + 18
    local heading = text(row, name, px(18, 10), px(math.min(width, 370), 32), bold, 18, navy, center)
    heading.BackgroundTransparency = 0
    heading.BackgroundColor3 = face
    return item
end

function Tab:Label(opts)
    if type(opts) == "string" then
        opts = { Name = opts }
    end
    local item = self:Row(opts, opts.Description and 64 or 56, 0)
    frame(item.Frame, "Accent", px(8, 8), box(0, 4, 1, -16), navy)
    item.Title.Position = px(34, opts.Description and 7 or 0)
    return item
end

function Tab:Paragraph(opts)
    local item = self:Row(opts, 76, 0, true)
    edge(item.Frame, true, 1)
    frame(item.Frame, "Accent", px(8, 8), box(0, 4, 1, -16), navy)
    text(item.Frame, item.Name, px(34, 5), box(1, -48, 0, 28), bold, 18, navy)
    frame(item.Frame, "Divider", px(34, 36), box(1, -52, 0, 2), gray)
    text(item.Frame, item.Description, px(34, 41), box(1, -48, 0, 28), normal, 16)
    return item
end

function Tab:Button(opts)
    local item = self:Row(opts, 68, 146)
    action(item.Frame, "Run", opts.Text or "Run", box(1, -132, 0, 16), px(118, 36), function()
        self.Window:SetStatus(item.Name)
        self.Window:Play("Click")
        if item.Callback then
            task.spawn(item.Callback)
        end
    end)
    return item
end

function Tab:Toggle(opts)
    local item = self:Row(opts, 64, 110)
    local housing = panel(item.Frame, "Toggle", box(1, -98, 0, 16), px(80, 32), true, green)
    local on = text(housing, "ON", px(9, 0), px(32, 32), bold, 13, white)
    local off = text(housing, "OFF", px(41, 0), px(32, 32), bold, 13, white)
    local thumb = panel(housing, "Thumb", px(3, 3), px(30, 26), false, light, 4)
    for _, x in ipairs({ 12, 18 }) do
        frame(thumb, "Grip", px(x, 7), px(2, 12), gray)
    end
    item.Normalize = function(value)
        return value == true
    end
    item.Paint = function(value, silent)
        local pos = px(value and 47 or 3, 3)
        local color = value and green or red
        on.Visible = value
        off.Visible = not value
        if silent then
            housing.BackgroundColor3 = color
            thumb.Position = pos
        else
            ease(housing, 0.14, { BackgroundColor3 = color })
            ease(thumb, 0.15, { Position = pos })
        end
    end
    hit(housing, "Switch").Activated:Connect(function()
        self.Window:Play("Click")
        item:Set(not item.Value)
    end)
    return item:Set(opts.Default, true)
end

function Tab:Slider(opts)
    local item = self:Row(opts, 64, 220)
    local minimum, maximum, step = opts.Min or 0, opts.Max or 100, opts.Step or 1
    assert(maximum > minimum and step > 0, "Invalid slider range")
    local valueLabel = text(item.Frame, "", box(1, -224, 0, 0), px(54, 64), mono, 16, navy, right)
    local track = panel(item.Frame, "Slider", box(1, -164, 0, 22), px(148, 20), true, white)
    local fill = frame(track, "Fill", px(4, 4), px(0, 12))
    fill.ClipsDescendants = true
    for i = 0, 13 do
        frame(fill, "Cell", px(10 * i, 0), px(8, 12), navy)
    end
    local thumb = panel(track, "Thumb", px(2, -2), px(12, 24), false, face, 4)
    local target = hit(track, "Drag", px(-5, -18), px(158, 56))
    item.Normalize = function(n)
        n = math.clamp(tonumber(n) or minimum, minimum, maximum)
        if n == maximum then
            return maximum
        end
        local snapped = minimum + math.round((n - minimum) / step) * step
        return math.clamp(math.round(snapped * 1e6) / 1e6, minimum, maximum)
    end
    item.Paint = function(n)
        local width = math.round(132 * (n - minimum) / (maximum - minimum))
        valueLabel.Text = tostring(n)
        fill.Size = px(width, 12)
        thumb.Position = px(2 + width, -2)
    end
    drag(self.Window, target, function(pos)
        local x = fraction(track, pos)
        item:Set(minimum + (maximum - minimum) * math.clamp((x * 148 - 8) / 132, 0, 1))
    end, self.Page)
    return item:Set(opts.Default or minimum, true)
end

local function expanded(item, value, extra)
    item.Open = value
    item.Height = 64 + (value and extra or 0)
    item.Tab:Layout()
    if value then
        local page = item.Tab.Page
        local view = item.Window.Height - 102
        local offset = item.Top + item.Height + 5 - view
        if offset > page.CanvasPosition.Y then
            ease(page, 0.16, { CanvasPosition = point(0, math.min(item.Top, offset)) })
        end
    end
end

function Tab:Dropdown(opts)
    local item = self:Row(opts, 64, 230)
    local options = opts.Options or {}
    local multi = opts.Multi == true
    local outer = panel(item.Frame, "Dropdown", box(1, -218, 0, 16), px(202, 32), true, white)
    local readout = text(outer, "", px(7, 0), px(160, 32), normal, 16)
    local arrow = panel(outer, "Arrow", px(174, 3), px(25, 26), false)
    local icon = text(arrow, "▼", px(0, 0), full, normal, 13, black, center)
    local menu = panel(item.Frame, "Options", box(1, -218, 0, 52), px(202, 0), true, white)
    menu.Visible = false
    menu.ClipsDescendants = true
    local list = scroll(menu, "List", px(3, 3), box(1, -6, 1, -6))
    local entries = {}
    local function show(open)
        local height = math.min(5, #options) * 32 + 6
        menu.Visible = open
        if open then
            menu.Size = px(202, 6)
            ease(menu, 0.13, { Size = px(202, height) })
        end
        icon.Text = open and "▲" or "▼"
        expanded(item, open, height)
    end
    item.Normalize = function(choice)
        if not multi then
            return table.find(options, choice) and choice or options[1]
        end
        local selected = {}
        for _, v in ipairs(options) do
            if type(choice) == "table" and table.find(choice, v) then
                table.insert(selected, v)
            end
        end
        return selected
    end
    item.Paint = function(choice)
        readout.Text = multi and table.concat(choice, ", ") or tostring(choice or "")
        for i, button in ipairs(entries) do
            local selected = choice == options[i] or (multi and table.find(choice, options[i]) ~= nil)
            button.BackgroundColor3 = selected and navy or white
            button.TextColor3 = selected and white or black
        end
    end
    function item:SetOptions(values)
        options = table.clone(values)
        for _, entry in ipairs(entries) do
            entry:Destroy()
        end
        table.clear(entries)
        for i, value in ipairs(options) do
            local button = hit(list, "Option", px(0, (i - 1) * 32), box(1, -5, 0, 32))
            button.Text = "  " .. tostring(value)
            button.TextXAlignment = Enum.TextXAlignment.Left
            button.Font = normal
            button.TextSize = 16
            button.TextTruncate = Enum.TextTruncate.AtEnd
            button.BackgroundTransparency = 0
            button.Activated:Connect(function()
                if multi then
                    local values = table.clone(item.Value)
                    local index = table.find(values, value)
                    if index then
                        table.remove(values, index)
                    else
                        table.insert(values, value)
                    end
                    item:Set(values)
                else
                    item:Set(value)
                    show(false)
                end
            end)
            table.insert(entries, button)
        end
        list.CanvasSize = px(0, #options * 32)
        if self.Open then
            show(false)
        end
        return self:Set(self.Value, true)
    end
    hit(outer, "Select").Activated:Connect(function()
        if #options > 0 then
            show(not item.Open)
        end
    end)
    return item:SetOptions(options)
end

function Tab:TextBox(opts)
    local item = self:Row(opts, 64, 228)
    local edit = field(item.Frame, "TextBox", opts.Placeholder, box(1, -218, 0, 16), px(202, 32))
    item.Normalize = function(value)
        return tostring(value or "")
    end
    item.Paint = function(value)
        edit.Text = value
    end
    edit.FocusLost:Connect(function()
        item:Set(edit.Text)
    end)
    if opts.Live then
        edit:GetPropertyChangedSignal("Text"):Connect(function()
            if edit.Text ~= item.Value then
                item:Set(edit.Text)
            end
        end)
    end
    return item:Set(opts.Default, true)
end

function Tab:Keybind(opts)
    local item = self:Row(opts, 64, 145)
    local window = self.Window
    item.OnPress = opts.OnPress
    local button, label = action(item.Frame, "Key", "", box(1, -130, 0, 16), px(114, 32), function()
        if window.Binding then
            local last = window.Binding
            window.Binding = nil
            last:Set(last.Value, true)
            if last == item then
                return
            end
        end
        window.Binding = item
        item.Paint(item.Value)
    end)
    item.Paint = function(key)
        local active = window.Binding == item
        button.BackgroundColor3 = active and navy or face
        label.TextColor3 = active and white or dark
        label.Font = mono
        label.Text = active and "[ ... ]" or key.Name
    end
    table.insert(window.Bindings, item)
    return item:Set(opts.Default or Enum.KeyCode.F, true)
end

local function fade(parent, color, rotation)
    local layer = frame(parent, "Mix", px(0, 0), full, color)
    object("UIGradient", layer, "Fade", { Rotation = rotation, Transparency = NumberSequence.new(0, 1) })
end

function Tab:ColorPicker(opts)
    local item = self:Row(opts, 64, 202)
    local initial = opts.Default or blue
    local hue, sat, val = initial:ToHSV()
    local label = text(item.Frame, "", box(1, -195, 0, 0), px(109, 64), mono, 14, dark, right)
    local chip = panel(item.Frame, "Swatch", box(1, -80, 0, 18), px(64, 28), false, initial)
    local drawer = panel(item.Frame, "ColorEditor", px(0, 62), box(1, 0, 0, 206), true)
    drawer.Visible = false
    drawer.ClipsDescendants = true
    local area = panel(drawer, "SV", px(14, 14), box(1, -284, 0, 178), true, white)
    local fieldColor = frame(area, "Field", px(3, 3), box(1, -6, 1, -6), white)
    fade(fieldColor, white, 0)
    fade(fieldColor, black, -90)
    local cursor = frame(fieldColor, "Cursor", px(0, 0), px(14, 14), nil, 4)
    object("UIStroke", cursor, "Ring", { Color = white, Thickness = 1.6 })
    local spectrum = panel(drawer, "Hue", box(1, -258, 0, 14), px(28, 178), true, white)
    local colors = {}
    for i = 0, 6 do
        table.insert(colors, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1)))
    end
    local strip = frame(spectrum, "Rainbow", px(2, 2), box(1, -4, 1, -4), white)
    object("UIGradient", strip, "Hues", { Rotation = 90, Color = ColorSequence.new(colors) })
    local marker = panel(strip, "Marker", px(-6, 0), px(36, 8), false)
    local sample = panel(drawer, "Sample", box(1, -218, 0, 14), px(68, 40), true, initial)
    local numbers = text(drawer, "", box(1, -142, 0, 14), px(138, 40), mono, 13, dark)
    numbers.TextWrapped = true
    local hex = field(drawer, "Hex", "#1084D0", box(1, -218, 0, 64), px(200, 32))
    local fromDrag = false
    item.Normalize = function(value)
        if typeof(value) == "Color3" then
            return value
        end
        local raw = tostring(value):gsub("^#", "")
        if #raw == 6 and raw:match("^%x+$") then
            return Color3.fromHex(raw)
        end
        return item.Value or initial
    end
    item.Paint = function(value)
        if not fromDrag then
            local h, s, v = value:ToHSV()
            if s > 0 then
                hue = h
            end
            sat, val = s, v
        end
        fieldColor.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
        cursor.Position = box(sat, -7, 1 - val, -7)
        marker.Position = box(0, -6, hue, -4)
        chip.BackgroundColor3 = value
        sample.BackgroundColor3 = value
        label.Text = "#" .. value:ToHex():upper()
        hex.Text = label.Text
        numbers.Text = string.format(
            "R:%d  G:%d\nB:%d",
            math.round(value.R * 255),
            math.round(value.G * 255),
            math.round(value.B * 255)
        )
    end
    local function update()
        fromDrag = true
        item:Set(Color3.fromHSV(hue, sat, val))
        fromDrag = false
    end
    drag(self.Window, hit(fieldColor, "SV Drag"), function(pos)
        local x, y = fraction(fieldColor, pos)
        sat, val = x, 1 - y
        update()
    end, self.Page)
    drag(self.Window, hit(strip, "Hue Drag", px(-6, 0), box(1, 12, 1, 0)), function(pos)
        local _, y = fraction(strip, pos)
        hue = y
        update()
    end, self.Page)
    hex.FocusLost:Connect(function()
        item:Set(hex.Text)
    end)
    for i, code in ipairs({ "000000", "FFFFFF", "FF0000", "00FF00", "0000FF", "FFFF00", "00FFFF", "FF00FF" }) do
        local pos = box(1, -218 + ((i - 1) % 6) * 34, 0, 104 + math.floor((i - 1) / 6) * 28)
        local choice = panel(drawer, "Preset", pos, px(27, 22), true, Color3.fromHex(code))
        hit(choice, "Choose").Activated:Connect(function()
            item:Set(code)
        end)
    end
    local function show(open)
        drawer.Visible = open
        if open then
            drawer.Size = box(1, 0, 0, 20)
            ease(drawer, 0.17, { Size = box(1, 0, 0, 206) })
        end
        expanded(item, open, 206)
    end
    action(drawer, "Reset", "Reset", box(1, -218, 0, 160), px(96, 32), function()
        item:Set(initial)
    end)
    action(drawer, "Done", "Done", box(1, -114, 0, 160), px(96, 32), function()
        show(false)
    end)
    hit(chip, "Pick").Activated:Connect(function()
        show(not item.Open)
    end)
    return item:Set(initial, true)
end

function Tab:Server(opts)
    local item = self:Row(opts, 132, 0, true)
    local row = item.Frame
    edge(row, false, 1)
    local bar = frame(row, "Title", px(2, 2), box(1, -4, 0, 28), navy)
    text(bar, item.Name, px(8, 0), box(1, -16, 1, 0), bold, 16, white)
    local icon = panel(row, "Icon", px(14, 46), px(62, 62), true, white)
    if opts.Image then
        object(
            "ImageLabel",
            icon,
            "Avatar",
            { Position = px(2, 2), Size = box(1, -4, 1, -4), Image = opts.Image, BackgroundTransparency = 1 }
        )
    end
    text(row, item.Description, px(88, 48), box(1, -250, 0, 26), normal, 15)
    text(
        row,
        tostring(opts.Online or 0) .. " Online | " .. tostring(opts.Members or 0) .. " Members",
        px(88, 84),
        box(1, -250, 0, 26),
        bold,
        13,
        green
    )
    local caption
    local _, label = action(row, "Copy", "Go to Server", box(1, -154, 0, 60), px(138, 38), function()
        local ok = opts.Link and setclipboard and pcall(setclipboard, opts.Link)
        caption.Text = ok and "Copied!" or "Copy link"
        if not ok then
            local url = field(row, "Link", "", px(86, 58), box(1, -246, 0, 32))
            url.Text = opts.Link or ""
            url:CaptureFocus()
            url.SelectionStart = 1
            url.CursorPosition = #url.Text + 1
            url.FocusLost:Connect(function()
                url.Parent:Destroy()
            end)
        end
        task.delay(2, function()
            if not self.Window.Dead then
                caption.Text = "Go to Server"
            end
        end)
        if opts.Callback then
            task.spawn(opts.Callback, ok)
        end
    end)
    caption = label
    caption.TextColor3 = green
    return item
end

return Classic
