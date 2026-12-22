local Players = game:GetService("Players")
local Input = game:GetService("UserInputService")
local Run = game:GetService("RunService")
local Tweens = game:GetService("TweenService")

local Prism, Window, Page, Control, Quick = {}, {}, {}, {}, {}
Window.__index = Window
Page.__index = Page
Control.__index = Control
Quick.__index = Quick

local px, box, point = UDim2.fromOffset, UDim2.new, Vector2.new
local full = box(1, 0, 1, 0)
local rgb = Color3.fromRGB
local ink, white, muted = rgb(4, 4, 9), rgb(255, 255, 255), rgb(192, 196, 208)
local glass, surface, well = rgb(28, 28, 37), rgb(36, 35, 44), rgb(17, 17, 24)
local blue, sky, deep = rgb(29, 140, 224), rgb(109, 206, 255), rgb(11, 35, 80)
local face, normal = Enum.Font.FredokaOne, Enum.Font.GothamMedium
local middle, right = Enum.TextXAlignment.Center, Enum.TextXAlignment.Right
local W, H = 608, 314
local activeWindow

local function make(kind, parent, name, props)
    local o = Instance.new(kind)
    o.Name = name
    for k, v in pairs(props) do
        o[k] = v
    end
    o.Parent = parent
    return o
end

local function studs()
    if not writefile or not (getcustomasset or getsynasset) then
        return
    end
    local filename = "PrismStud_v1.png"
    local asset = getcustomasset or getsynasset
    if isfile and isfile(filename) then
        return asset(filename)
    end
    local function word(n)
        return string.char(
            bit32.extract(n, 24, 8),
            bit32.extract(n, 16, 8),
            bit32.extract(n, 8, 8),
            bit32.extract(n, 0, 8)
        )
    end
    local function chunk(name, data)
        local crc = 0xffffffff
        local bytes = name .. data
        for i = 1, #bytes do
            crc = bit32.bxor(crc, bytes:byte(i))
            for _ = 1, 8 do
                local odd = bit32.band(crc, 1) == 1
                crc = bit32.rshift(crc, 1)
                if odd then
                    crc = bit32.bxor(crc, 0xedb88320)
                end
            end
        end
        return word(#data) .. bytes .. word(bit32.bnot(crc))
    end
    local rows = {}
    for y = 1, 16 do
        local row = string.char(0)
        for x = 1, 16 do
            local inside = x >= 3 and x <= 13 and y >= 3 and y <= 13
            local light = inside and (x == 3 or y == 3)
            local dark = inside and (x == 13 or y == 13)
            local lum = light and 255 or 0
            row ..= string.char(lum, lum, lum, light and 14 or dark and 50 or inside and 18 or 0)
        end
        table.insert(rows, row)
    end
    local pixels = table.concat(rows)
    local a, b = 1, 0
    for i = 1, #pixels do
        a = (a + pixels:byte(i)) % 65521
        b = (b + a) % 65521
    end
    local lo, hi = #pixels % 256, math.floor(#pixels / 256)
    local block = string.char(120, 1, 1, lo, hi, 255 - lo, 255 - hi) .. pixels .. word(b * 65536 + a)
    local header = word(16) .. word(16) .. string.char(8, 6, 0, 0, 0)
    local png = string.char(137, 80, 78, 71, 13, 10, 26, 10)
        .. chunk("IHDR", header)
        .. chunk("IDAT", block)
        .. chunk("IEND", "")
    writefile(filename, png)
    return asset(filename)
end

local function texture(parent, id, alpha)
    make("ImageLabel", parent, "Studs", {
        Position = px(1, 1),
        Size = box(1, -2, 1, -2),
        BackgroundTransparency = 1,
        Image = id,
        ImageTransparency = alpha,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = px(17, 17),
    })
end

local function ease(o, duration, properties, style)
    local info = TweenInfo.new(duration, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local t = Tweens:Create(o, info, properties)
    t:Play()
    return t
end

local function frame(parent, name, pos, size, color, alpha, z)
    return make("Frame", parent, name, {
        Position = pos,
        Size = size,
        BackgroundColor3 = color or white,
        BackgroundTransparency = alpha or (color and 0 or 1),
        BorderSizePixel = 0,
        ZIndex = z or 1,
    })
end

local function group(parent, name, pos, size, z)
    return make("CanvasGroup", parent, name, {
        Position = pos,
        Size = size,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        GroupTransparency = 0,
        ZIndex = z or 1,
    })
end

local function round(o, radius)
    return make("UICorner", o, "Corner", { CornerRadius = UDim.new(0, radius) })
end

local function border(o, color, width)
    return make(
        "UIStroke",
        o,
        "Border",
        { Color = color or ink, Thickness = width or 2.4, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }
    )
end

local function panel(parent, name, pos, size, color, alpha, radius, z)
    local o = frame(parent, name, pos, size, color or glass, alpha, z)
    round(o, radius or 5)
    border(o)
    return o
end

local function shade(o, top, bottom)
    return make("UIGradient", o, "Gradient", { Color = ColorSequence.new(top, bottom), Rotation = 90 })
end

local function label(parent, value, pos, size, height, align, font, color)
    local o = make("TextLabel", parent, "Label", {
        Position = pos,
        Size = size,
        Text = tostring(value or ""),
        TextSize = height or 20,
        Font = font or face,
        TextColor3 = color or white,
        TextXAlignment = align or Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextStrokeColor3 = ink,
        TextStrokeTransparency = font == normal and 0.55 or 0.12,
        BackgroundTransparency = 1,
        ZIndex = 3,
    })
    return o
end

local function hit(parent, name, pos, size)
    return make("TextButton", parent, name, {
        Position = pos or px(0, 0),
        Size = size or full,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        Active = true,
        ZIndex = 7,
    })
end

local function scaleAtCenter(o)
    o.AnchorPoint = point(0.5, 0.5)
    return make("UIScale", o, "Scale", { Scale = 1 })
end

local function listen(button, scale, callback)
    local function release()
        ease(scale, 0.14, { Scale = 1 }, Enum.EasingStyle.Back)
    end
    button.MouseButton1Down:Connect(function()
        ease(scale, 0.07, { Scale = 0.92 })
    end)
    button.MouseButton1Up:Connect(release)
    button.MouseLeave:Connect(release)
    button.Activated:Connect(function()
        release()
        callback()
    end)
end

local function command(parent, name, title, pos, size, callback)
    local o = panel(parent, name, pos, size, blue, 0, 4, 4)
    local scale = scaleAtCenter(o)
    local caption = label(o, title, px(2, 0), box(1, -4, 1, 0), 17, middle)
    local key = hit(o, "Press")
    key.MouseEnter:Connect(function()
        ease(o, 0.12, { BackgroundColor3 = rgb(66, 170, 248) })
    end)
    key.MouseLeave:Connect(function()
        ease(o, 0.16, { BackgroundColor3 = blue })
    end)
    listen(key, scale, callback)
    return o, caption
end

local function line(parent, name, pos, w, h, angle, color)
    local bar = frame(parent, name, pos, px(w, h), color or white, 0, 3)
    bar.AnchorPoint = point(0.5, 0.5)
    bar.Rotation = angle
    round(bar, h / 2)
    return bar
end

local function closeButton(parent, pos, size, callback)
    local o = command(parent, "Close", "", pos, px(size, size), callback)
    local c = box(0.5, 0, 0.5, 0)
    line(o, "Cross", c, size * 0.61, size * 0.13, 45)
    line(o, "Cross", c, size * 0.61, size * 0.13, -45)
    return o
end

local function arrow(parent)
    local v = frame(parent, "Chevron", box(0.5, -9, 0.5, -9), px(18, 18))
    line(v, "Left", px(5, 10), 12, 3, 45)
    line(v, "Right", px(13, 10), 12, 3, -45)
    return v
end

local function inputBox(parent, name, placeholder, pos, size, search)
    local wrap = frame(parent, name, pos, size, search and glass or well, search and 0.43 or 0.16)
    round(wrap, 4)
    local stroke = border(wrap, ink, 2)
    local edit = make("TextBox", wrap, "Edit", {
        Position = px(9, 0),
        Size = box(1, -18, 1, 0),
        Text = "",
        PlaceholderText = placeholder or "",
        PlaceholderColor3 = muted,
        Font = normal,
        TextSize = search and 12 or 14,
        TextColor3 = white,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        BackgroundTransparency = 1,
        ClipsDescendants = true,
    })
    edit.Focused:Connect(function()
        ease(stroke, 0.13, { Color = blue })
    end)
    edit.FocusLost:Connect(function()
        ease(stroke, 0.18, { Color = ink })
    end)
    return edit, wrap
end

local function scrolling(parent, name, pos, size)
    return make("ScrollingFrame", parent, name, {
        Position = pos,
        Size = size,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = px(0, 0),
        CanvasPosition = point(0, 0),
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ElasticBehavior = Enum.ElasticBehavior.Never,
        ClipsDescendants = true,
        Active = true,
    })
end

local function pointer(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
end

local function drag(window, target, update, scroll)
    target.Active = true
    target.InputBegan:Connect(function(input)
        if not pointer(input) or window.Grab then
            return
        end
        if scroll then
            scroll.ScrollingEnabled = false
        end
        window.Grab = { Input = input, Start = input.Position, Update = update, Scroll = scroll }
        update(input.Position, 0, 0, true)
    end)
end

local function movable(window, target, state)
    local x, y
    drag(window, target, function(pos, dx, dy, start)
        if start then
            x, y = state.X, state.Y
        end
        state:Move(x + dx, y + dy)
    end)
end

local function saturate(t)
    return math.clamp(t, 0, 1)
end

local function mix(a, b, t)
    return a + (b - a) * t
end

local function call(f, ...)
    if f then
        task.spawn(f, ...)
    end
end

local function shadeRule(parent, pos)
    local rule = frame(parent, "Rule", pos, box(1, -14, 0, 3), blue)
    make("UIGradient", rule, "Feather", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.32, 0),
            NumberSequenceKeypoint.new(0.68, 0),
            NumberSequenceKeypoint.new(1, 1),
        }),
    })
end

local function shine(parent)
    local glint = frame(parent, "Shine", px(0, 0), full, white, 0, 2)
    local points = {}
    for _, pair in ipairs({
        { 0, 1 },
        { 0.419, 1 },
        { 0.42, 0.77 },
        { 0.489, 0.77 },
        { 0.49, 1 },
        { 0.519, 1 },
        { 0.52, 0.83 },
        { 0.545, 0.83 },
        { 0.546, 1 },
        { 1, 1 },
    }) do
        table.insert(points, NumberSequenceKeypoint.new(pair[1], pair[2]))
    end
    return make(
        "UIGradient",
        glint,
        "Sweep",
        { Rotation = 24, Transparency = NumberSequence.new(points), Offset = point(-1, 0) }
    )
end

function Window:Connect(signal, fn)
    table.insert(self.Connections, signal:Connect(fn))
end

function Window:Destroy()
    if self.Dead then
        return
    end
    self.Dead = true
    for _, connection in ipairs(self.Connections) do
        connection:Disconnect()
    end
    if activeWindow == self then
        activeWindow = nil
    end
    self.Gui:Destroy()
end

function Window:Fit()
    local size = self.Screen.AbsoluteSize
    if size.X <= 0 or size.Y <= 0 then
        size = point(1330, 600)
    end
    local scale = math.min(self.MaxScale, size.X / 800, size.Y / 600)
    self.Scale.Scale = scale
    self.ViewX, self.ViewY = size.X / scale, size.Y / scale
    self.Desktop.Size = px(self.ViewX, self.ViewY)
    self.X = math.min((self.ViewX - W) / 2, self.ViewX - W - 148)
    self.Y = (self.ViewY - H) / 2
    self.SmallX, self.SmallY = (self.ViewX - 104) / 2, 34
    self.DrawX, self.DrawY = self.X, self.Y
    for _, bar in ipairs(self.Bars) do
        bar:Move(bar.X, bar.Y)
    end
    for _, note in ipairs(self.Notices) do
        note.Slot = nil
    end
end

function Window:Toggle(show)
    if show == nil then
        show = self.Hidden
    end
    self.Hidden = not show
    self.Tile.Visible = true
    self.Main.Visible = true
    self.SearchHolder.Visible = true
    self.RailHolder.Visible = true
    self.Folding = true
    self.Rotation = 0
end

function Window:Place(dt)
    local goal = self.Hidden and 1 or 0
    local progress = self.Progress
    if self.Folding then
        progress = goal + (progress - goal) * math.exp(-dt * (self.Hidden and 6.8 or 10.8))
        if math.abs(goal - progress) < 0.009 then
            progress = goal
            self.Folding = false
        end
        self.Progress = progress
    end
    local factor = 1 - math.exp(-dt * 25)
    local old = self.DrawX
    self.DrawX = mix(old, self.X, factor)
    self.DrawY = mix(self.DrawY, self.Y, factor)
    local tilt = math.clamp((self.DrawX - old) / math.max(dt, 0.001) * 0.003, -5.5, 5.5)
    self.Rotation = mix(self.Rotation, tilt, 1 - math.exp(-dt * 17))
    if math.abs(self.Rotation) < 0.03 then
        self.Rotation = 0
    end
    local x = mix(self.DrawX, self.SmallX, progress)
    local y = mix(self.DrawY, self.SmallY, progress)
    local width = mix(W, 104, progress)
    local height = mix(H, 92, progress)
    self.Main.Position = px(math.round(x + width / 2), math.round(y + height / 2))
    self.Main.Rotation = self.Rotation * (1 - progress)
    self.MainScale.Scale = width / W
    local veil = saturate(progress * 1.45)
    self.Panel.GroupTransparency = veil
    self.Main.Visible = progress < 0.7
    self.Tile.Visible = progress > 0
    self.Tile.Position = px(math.round(x), math.round(y))
    self.Tile.Size = px(math.round(width), math.round(height))
    self.Tile.BackgroundTransparency = 1 - veil
    self.TileStroke.Transparency = 1 - veil
    local fade = saturate(progress * 4.4)
    for _, part in ipairs({ self.SearchHolder, self.RailHolder }) do
        part.Visible = fade < 1
        part.GroupTransparency = fade
    end
    self.RailHolder.Position = px(W + 6 + math.round(50 * fade), -6)
    self.SearchHolder.Size = px(math.max(1, math.round(374 * (1 - fade))), 34)
end

function Window:Notify(opts, duration)
    if type(opts) == "string" then
        opts = { Title = opts, Duration = duration }
    end
    if self.Dead then
        return
    end
    local width = 340
    local height = 87
    local card = panel(self.Desktop, "Notice", box(1, 18, 1, -106), px(width, height), glass, 0.2, 5, 40)
    label(card, opts.Title or self.Title, px(14, 12), px(width - 28, 28), 19)
    label(card, opts.Text or opts.Description or "", px(14, 43), px(width - 28, 24), 15, nil, normal)
    local rail = frame(card, "Timer", px(1, height - 7), px(width - 2, 6), deep, 0.45)
    local bar = frame(rail, "Remaining", px(0, 0), full, sky)
    shade(bar, sky, blue)
    local seconds = math.max(0.15, opts.Duration or duration or 3)
    local notice = { Frame = card, Bar = bar, Duration = seconds, Time = seconds }
    function notice:Close()
        if self.Closed then
            return
        end
        self.Closed = true
        ease(card, 0.28, { Position = box(1, 20, 1, self.Y or -106) }, Enum.EasingStyle.Quart)
        task.delay(0.3, function()
            card:Destroy()
        end)
    end
    table.insert(self.Notices, 1, notice)
    return notice
end

function Window:UpdateNotices(dt)
    for i = #self.Notices, 1, -1 do
        local note = self.Notices[i]
        note.Time -= dt
        if note.Time <= 0 or i > math.floor((self.ViewY - 10) / 96) then
            note:Close()
        end
        if note.Closed then
            table.remove(self.Notices, i)
        end
    end
    for index, note in ipairs(self.Notices) do
        if note.Slot ~= index then
            note.Slot = index
            note.Y = -106 - 96 * (index - 1)
            ease(
                note.Frame,
                0.39,
                { Position = box(1, -340 - math.min(80, self.ViewX * 0.06), 1, note.Y) },
                Enum.EasingStyle.Back
            )
        end
        note.Bar.Size = box(note.Time / note.Duration, 0, 1, 0)
    end
end

function Window:Step(dt)
    self.Time += dt
    if
        self.Folding
        or math.abs(self.DrawX - self.X) > 0.01
        or math.abs(self.DrawY - self.Y) > 0.01
        or self.Rotation ~= 0
    then
        self:Place(dt)
    end
    if not self.Hidden and self.Shimmer then
        local phase = (self.Time % 4) / 1.53
        if phase < 1.05 then
            self.Sweep.Offset = point(-0.69 + 1.42 * phase, 0)
        end
    end
    if #self.Notices > 0 then
        self:UpdateNotices(dt)
    end
    local y = self.Nav.CanvasPosition.Y
    if self.NavY ~= y then
        self.NavY = y
        for i, page in ipairs(self.Pages) do
            local mid = 41 + (i - 1) * 51 - y
            local f = saturate((math.min(mid, 326 - mid) - 4) / 42)
            if page == self.Selected and mid > 24 and mid < 302 then
                f = 1
            end
            page.TabScale.Scale = 0.52 + 0.48 * f
            page.TabButton.GroupTransparency = 1 - f * f
        end
    end
end

function Window:Bind()
    local x, y
    drag(self, self.TitleHandle, function(pos, dx, dy, start)
        if start then
            x, y = self.X, self.Y
        end
        self.X = math.clamp(x + dx, 5, self.ViewX - W - 145)
        self.Y = math.clamp(y + dy, 36, self.ViewY - H - 12)
    end)
    local moved = false
    drag(self, self.Reopen, function(pos, dx, dy, start)
        if start then
            x, y = self.SmallX, self.SmallY
            moved = false
        end
        if math.abs(dx) + math.abs(dy) > 6 then
            moved = true
        end
        if moved and self.Hidden then
            self.SmallX = math.clamp(x + dx, 2, self.ViewX - 106)
            self.SmallY = math.clamp(y + dy, 2, self.ViewY - 94)
            self:Place(0)
        end
    end)
    self.Reopen.Activated:Connect(function()
        if not moved and self.Hidden then
            self:Toggle(true)
        end
    end)
    local function finish()
        if self.Grab and self.Grab.Scroll then
            self.Grab.Scroll.ScrollingEnabled = true
        end
        self.Grab = nil
    end
    self:Connect(Input.InputChanged, function(input)
        local grab = self.Grab
        if not grab then
            return
        end
        if
            input == grab.Input
            or (
                input.UserInputType == Enum.UserInputType.MouseMovement
                and grab.Input.UserInputType == Enum.UserInputType.MouseButton1
            )
        then
            grab.Update(
                input.Position,
                (input.Position.X - grab.Start.X) / self.Scale.Scale,
                (input.Position.Y - grab.Start.Y) / self.Scale.Scale,
                false
            )
        end
    end)
    self:Connect(Input.InputEnded, function(input)
        local grab = self.Grab
        if
            grab
            and (
                input == grab.Input
                or (
                    input.UserInputType == Enum.UserInputType.MouseButton1
                    and grab.Input.UserInputType == input.UserInputType
                )
            )
        then
            finish()
        end
    end)
    self:Connect(Input.WindowFocusReleased, finish)
    self:Connect(Input.InputBegan, function(input, processed)
        if input.UserInputType ~= Enum.UserInputType.Keyboard or Input:GetFocusedTextBox() then
            return
        end
        local key = input.KeyCode
        if self.Binding then
            local item = self.Binding
            self.Binding = nil
            item:Set(key == Enum.KeyCode.Escape and item.Value or key)
            return
        end
        if processed then
            return
        end
        if key == self.ToggleKey then
            self:Toggle()
        end
        for _, item in ipairs(self.Bindings) do
            if key == item.Value then
                call(item.OnPress, key)
            end
        end
    end)
    self:Connect(self.Screen:GetPropertyChangedSignal("AbsoluteSize"), function()
        self:Fit()
        self:Place(0)
    end)
    self:Connect(Run.RenderStepped, function(dt)
        self:Step(dt)
    end)
    self:Connect(self.Gui.Destroying, function()
        self.Dead = true
        for _, connection in ipairs(self.Connections) do
            connection:Disconnect()
        end
    end)
end

function Prism:CreateWindow(opts)
    opts = opts or {}
    if activeWindow then
        activeWindow:Destroy()
    end
    local self = setmetatable({
        Title = opts.Title or "Sample Library - 10 Tab",
        MaxScale = math.clamp(opts.Scale or 1.35, 0.25, 3),
        ToggleKey = opts.ToggleKey or Enum.KeyCode.RightControl,
        Shimmer = opts.Shimmer ~= false,
        Time = 0,
        Rotation = 0,
        Progress = opts.Intro and 1 or 0,
        Folding = opts.Intro == true,
        Hidden = false,
        Notices = {},
        Pages = {},
        Bars = {},
        Bindings = {},
        Connections = {},
    }, Window)
    activeWindow = self
    local parent = opts.Parent or Players.LocalPlayer:WaitForChild("PlayerGui")
    local old = parent:FindFirstChild("PrismSampleUI")
    if old then
        old:Destroy()
    end
    self.Gui = make("ScreenGui", parent, "PrismSampleUI", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 750,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    self.Screen = frame(self.Gui, "Screen", px(0, 0), full)
    self.Desktop = frame(self.Screen, "Desktop", px(0, 0), full)
    self.Scale = make("UIScale", self.Desktop, "DPI", { Scale = 1 })
    self.Main = frame(self.Desktop, "Main", px(0, 0), px(W, H))
    self.MainScale = scaleAtCenter(self.Main)
    self.Panel = group(self.Main, "Panel", px(-5, -5), px(W + 10, H + 10))
    local shell = panel(self.Panel, "Window", px(5, 5), px(W, H), glass, 0.25, 5)
    shell.Active = true
    local head = frame(shell, "Header", px(3, 3), px(W - 6, 52), white)
    shade(head, sky, blue)
    if opts.Texture ~= false then
        local ok, id = pcall(studs)
        if ok and id then
            texture(shell, id, 0.72)
            texture(head, id, 0.76)
            self.Texture = id
        end
    end
    self.Sweep = shine(head)
    label(head, self.Title, px(13, 0), box(1, -72, 1, 0), 24)
    self.TitleHandle = hit(head, "Drag", px(0, 0), box(1, -55, 1, 0))
    closeButton(head, box(1, -28, 0.5, 0), 46, function()
        self:Toggle(false)
    end)
    self.Content = frame(shell, "Pages", px(7, 63), px(W - 14, H - 74))
    self.SearchHolder = group(self.Main, "SearchHolder", px(-5, -37), px(374, 34))
    self.Search = inputBox(self.SearchHolder, "Search", "Tìm kiếm...", px(5, 4), px(364, 25), true)
    self.Search:GetPropertyChangedSignal("Text"):Connect(function()
        if self.Selected then
            self.Selected:Filter(self.Search.Text)
        end
    end)
    self.RailHolder = group(self.Main, "Rail", px(W + 6, -6), px(140, 326))
    self.Nav = scrolling(self.RailHolder, "Tabs", px(0, 0), full)
    for _, y in ipairs({ 5, 321 }) do
        local mark = frame(self.RailHolder, "Limit", px(27, y - 2), px(86, 5), white, 0.13, 10)
        round(mark, 3)
    end
    self.Tile = frame(self.Desktop, "Restore", px(0, 0), px(104, 92), white, 0, 8)
    round(self.Tile, 6)
    self.TileStroke = border(self.Tile, blue, 3)
    if opts.Icon then
        make("ImageLabel", self.Tile, "Icon", {
            Position = px(3, 3),
            Size = box(1, -6, 1, -6),
            Image = opts.Icon,
            BackgroundTransparency = 1,
            ScaleType = Enum.ScaleType.Fit,
        })
    end
    self.Reopen = hit(self.Tile, "Open")
    self:Fit()
    self:Place(0)
    self:Bind()
    return self
end

local function newPage(window, name, parent, pos, size, height)
    local page = setmetatable({ Name = name, Window = window, Items = {}, Height = height, Query = "" }, Page)
    page.Frame = scrolling(parent, name, pos, size)
    return page
end

local function tabStyle(tab, on, instant)
    if tab.PressScale then
        ease(tab.PressScale, 0.19, { Scale = on and 1.04 or 1 }, Enum.EasingStyle.Back)
    end
    local color = on and sky or rgb(39, 83, 142)
    local bottom = on and blue or deep
    tab.Gradient.Color = ColorSequence.new(color, bottom)
    local props = { TextColor3 = on and white or rgb(176, 182, 196) }
    if instant then
        tab.Caption.TextColor3 = props.TextColor3
    else
        ease(tab.Caption, 0.12, props)
    end
    tab.Stroke.Color = on and rgb(0, 57, 127) or rgb(11, 33, 64)
end

function Window:CreateTab(name)
    if type(name) == "table" then
        name = name.Name
    end
    local index = #self.Pages
    local page = newPage(self, name, self.Content, px(0, 0), full, H - 74)
    page.Frame.Visible = false
    page.TabButton = group(self.Nav, name, px(70, 41 + index * 51), px(128, 50))
    page.TabScale = scaleAtCenter(page.TabButton)
    local tab = frame(page.TabButton, "Tab", px(64, 25), px(118, 44), white)
    page.PressScale = scaleAtCenter(tab)
    round(tab, 5)
    page.Stroke = border(tab, deep, 2)
    page.Gradient = shade(tab, sky, blue)
    page.Caption = label(tab, name, px(1, 0), box(1, -2, 1, 0), 23, middle)
    tabStyle(page, false, true)
    local press = hit(tab, "Choose")
    press.Activated:Connect(function()
        page:Select()
    end)
    press.MouseButton1Down:Connect(function()
        ease(page.PressScale, 0.07, { Scale = 0.93 })
    end)
    local function release()
        ease(page.PressScale, 0.16, { Scale = page == self.Selected and 1.04 or 1 }, Enum.EasingStyle.Back)
        self.NavY = nil
    end
    press.MouseButton1Up:Connect(release)
    press.MouseLeave:Connect(release)
    table.insert(self.Pages, page)
    self.Nav.CanvasSize = px(0, #self.Pages * 51 + 30)
    self.NavY = nil
    if index == 0 then
        page:Select()
    end
    return page
end

function Window:SelectTab(name)
    for _, page in ipairs(self.Pages) do
        if page == name or page.Name == name then
            page:Select()
            return page
        end
    end
end

function Page:Select()
    if self.Owner then
        local parent = self.Owner
        parent.Current = self
        for _, page in ipairs(parent.Children) do
            page.Frame.Visible = page == self
            tabStyle(page, page == self)
        end
        self:Filter(self.Window.Search.Text)
        return
    end
    local window = self.Window
    if window.Selected then
        window.Selected.Frame.Visible = false
        tabStyle(window.Selected, false)
    end
    window.Selected = self
    window.Search.Text = ""
    self.Frame.Visible = true
    self:Filter("")
    tabStyle(self, true)
    window.NavY = nil
    local index = table.find(window.Pages, self)
    local target = math.clamp((index - 1) * 51 - 51, 0, math.max(0, #window.Pages * 51 + 30 - 326))
    ease(window.Nav, 0.29, { CanvasPosition = point(0, target) }, Enum.EasingStyle.Quart)
end

function Page:MiniAddTab(name)
    if not self.Children then
        self.Children = {}
        self.Strip = frame(self.Frame, "MiniTabs", px(5, 4), box(1, -10, 0, 39))
    end
    local tab = newPage(self.Window, name, self.Frame, px(0, 48), box(1, 0, 1, -48), self.Height - 48)
    tab.Owner = self
    tab.Frame.Visible = false
    local button = frame(self.Strip, name, px(0, 0), full, white)
    tab.TabButton = button
    tab.Stroke = border(button)
    tab.Gradient = shade(button, sky, blue)
    tab.Caption = label(button, name, px(0, 0), full, 17, middle)
    hit(button, "Choose").Activated:Connect(function()
        tab:Select()
    end)
    table.insert(self.Children, tab)
    local count = #self.Children
    for i, t in ipairs(self.Children) do
        t.TabButton.Position = box((i - 1) / count, 1, 0, 0)
        t.TabButton.Size = box(1 / count, -2, 1, 0)
        tabStyle(t, t == self.Current, true)
    end
    if count == 1 then
        tab:Select()
    end
    return tab
end

function Page:Filter(query)
    if self.Current then
        self.Current:Filter(query)
        return
    end
    self.Query = query:lower()
    self.Frame.CanvasPosition = point(0, 0)
    self:Layout()
end

function Page:Layout()
    local y = 5
    for _, item in ipairs(self.Items) do
        local show = self.Query == "" or item.Search:find(self.Query, 1, true) ~= nil
        item.Frame.Visible = show
        if show then
            item.Top = y
            item.Frame.Position = px(6, y)
            item.Frame.Size = box(1, -12, 0, item.Height)
            y += item.Height + item.Gap
        end
    end
    self.Total = y + 4
    self.Frame.CanvasSize = px(0, self.Total)
    if self.Bar then
        self.Bar:Reflow()
    end
end

function Page:Row(opts, height, space, plain)
    if type(opts) == "string" then
        opts = { Name = opts }
    end
    local name = opts.Name or ""
    local description = opts.Description or ""
    local row = plain and frame(self.Frame, name, px(0, 0), full)
        or panel(self.Frame, name, px(0, 0), full, surface, 0.23, 6)
    if not plain and self.Window.Texture then
        texture(row, self.Window.Texture, 0.78)
    end
    local item = setmetatable({
        Frame = row,
        Page = self,
        Name = name,
        Search = (name .. " " .. description):lower(),
        Height = height,
        Gap = 8,
        Value = opts.Default,
        Callback = opts.Callback,
    }, Control)
    if not plain then
        local desc = description ~= ""
        item.Title =
            label(row, name, px(17, desc and 5 or 0), box(1, -space - 24, 0, desc and 26 or height), 20)
        if desc then
            local sub = label(
                row,
                description,
                px(17, 30),
                box(1, -space - 26, 0, height - 32),
                14,
                nil,
                normal,
                muted
            )
            sub.TextWrapped = true
            sub.TextYAlignment = Enum.TextYAlignment.Top
        end
    end
    table.insert(self.Items, item)
    self:Layout()
    return item
end

function Page:Section(title)
    local item = self:Row(title, 36, 0, true)
    label(item.Frame, title, px(6, 0), box(1, -12, 0, 28), 21)
    shadeRule(item.Frame, px(7, 34))
    return item
end

function Page:Label(value)
    local item = self:Row(value, 22, 0, true)
    item.Title = label(item.Frame, item.Name, px(7, 0), box(1, -14, 1, 0), 16, nil, normal, muted)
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
        call(self.Callback, value, self)
    end
    return self
end

function Control:SetText(value)
    self.Caption.Text = tostring(value)
    return self
end

function Page:Button(opts)
    local height = opts.Height or (opts.Description and 60 or 44)
    local item = self:Row(opts, height, 154)
    local width = self.Bar and 75 or 128
    item.Button, item.Caption = command(
        item.Frame,
        "Action",
        opts.Text or "Bấm",
        box(1, -width / 2 - 15, 0.5, 0),
        px(width, 31),
        function()
            call(item.Callback, item)
        end
    )
    return item
end

local function checkbox(parent, pos, size)
    local pad = panel(parent, "CheckBox", pos, px(size, size), well, 0.22, 4, 4)
    local check = frame(pad, "Tick", box(0.5, 0, 0.5, 0), px(size, size))
    local scale = scaleAtCenter(check)
    local a = line(check, "Short", box(0.295, 0, 0.57, 0), size * 0.42, size * 0.17, 45)
    local b = line(check, "Long", box(0.615, 0, 0.49, 0), size * 0.73, size * 0.17, -48)
    local function paint(value, instant)
        local duration = instant and 0 or 0.16
        local alpha = value and 0 or 1
        local props = {
            BackgroundColor3 = value and blue or well,
            BackgroundTransparency = value and 0 or 0.22,
        }
        if instant then
            pad.BackgroundColor3 = props.BackgroundColor3
            pad.BackgroundTransparency = props.BackgroundTransparency
            scale.Scale = value and 1 or 0.06
            a.BackgroundTransparency = alpha
            b.BackgroundTransparency = alpha
        else
            ease(pad, duration, props)
            ease(a, 0.11, { BackgroundTransparency = alpha })
            ease(b, 0.11, { BackgroundTransparency = alpha })
            ease(
                scale,
                value and 0.23 or 0.13,
                { Scale = value and 1 or 0.06 },
                value and Enum.EasingStyle.Back or Enum.EasingStyle.Quad
            )
        end
    end
    return paint
end

function Page:Toggle(opts)
    local item = self:Row(opts, 44, 62)
    item.Paint = checkbox(item.Frame, box(1, -43, 0.5, -14), 28)
    item.Normalize = function(value)
        return value == true
    end
    hit(item.Frame, "Toggle").Activated:Connect(function()
        item:Set(not item.Value)
    end)
    return item:Set(opts.Default, true)
end

function Page:Slider(opts)
    local item = self:Row(opts, 44, 342)
    local low, high, step = opts.Min or 0, opts.Max or 100, opts.Step or 1
    assert(high > low and step > 0, "Invalid slider range")
    local track = panel(item.Frame, "Track", box(1, -372, 0.5, -9), px(246, 18), well, 0.1, 4)
    local fill = frame(track, "Fill", px(1, 1), px(0, 16), blue)
    round(fill, 3)
    local thumb = panel(track, "Thumb", px(0, 9), px(18, 31), white, 0, 4, 4)
    thumb.AnchorPoint = point(0.5, 0.5)
    local read = label(item.Frame, "", box(1, -115, 0, 0), px(94, 44), 18, right)
    item.Normalize = function(v)
        local n = math.clamp(tonumber(v) or low, low, high)
        if n == high then
            return high
        end
        return math.clamp(math.round((low + math.round((n - low) / step) * step) * 1e6) / 1e6, low, high)
    end
    item.Paint = function(v, instant)
        local x = math.round(244 * (v - low) / (high - low))
        local value = opts.Format and string.format(opts.Format, v) or tostring(v)
        read.Text = value .. (opts.Suffix or "")
        if instant then
            fill.Size = px(x, 16)
            thumb.Position = px(x + 1, 9)
        else
            ease(fill, 0.065, { Size = px(x, 16) })
            ease(thumb, 0.065, { Position = px(x + 1, 9) })
        end
    end
    local grab = hit(track, "Slide", px(-10, -12), px(266, 42))
    drag(self.Window, grab, function(pos)
        local percent = saturate((pos.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X))
        item:Set(mix(low, high, percent))
    end, self.Frame)
    return item:Set(opts.Default or low, true)
end

function Page:Input(opts)
    local item = self:Row(opts, 44, 310)
    local edit = inputBox(item.Frame, "Input", opts.Placeholder, box(1, -302, 0.5, -15), px(285, 30))
    item.Normalize = function(value)
        if opts.Numeric then
            return tonumber(value) or tonumber(item.Value) or 0
        end
        return tostring(value or "")
    end
    item.Paint = function(value)
        edit.Text = tostring(value)
    end
    item.Edit = edit
    edit.FocusLost:Connect(function()
        item:Set(edit.Text)
    end)
    return item:Set(opts.Default, true)
end

function Page:Keybind(opts)
    local window = self.Window
    local item = self:Row(opts, 44, 194)
    local btn = panel(item.Frame, "Key", box(1, -175, 0.5, -15), px(163, 30), well, 0.22, 4)
    local value = label(btn, "", px(0, 0), full, 15, middle)
    item.OnPress = opts.OnPress
    item.Paint = function(key)
        local active = window.Binding == item
        value.Text = active and "..." or key.Name
        ease(btn, 0.12, { BackgroundColor3 = active and blue or well })
    end
    hit(btn, "Bind").Activated:Connect(function()
        if window.Binding then
            local last = window.Binding
            window.Binding = nil
            last.Paint(last.Value)
            if last == item then
                return
            end
        end
        window.Binding = item
        item.Paint(item.Value)
    end)
    table.insert(window.Bindings, item)
    return item:Set(opts.Default or Enum.KeyCode.G, true)
end

function Page:Dropdown(opts)
    local item = self:Row(opts, 44, 275)
    local read = label(item.Frame, "", box(1, -285, 0, 0), px(212, 44), 17, right, normal)
    local button = panel(item.Frame, "Arrow", box(1, -43, 0, 8), px(28, 28), well, 0.22, 4)
    local chevron = arrow(button)
    local menu = frame(item.Frame, "Options", px(6, 44), box(1, -12, 0, 0), well, 0.1, 5)
    menu.ClipsDescendants = true
    local list = scrolling(menu, "Choices", px(0, 0), full)
    local entries, values = {}, {}
    function item:Expand(open)
        local height = open and math.min(4, #values) * 38 or 0
        self.Open = open
        self.Height = 44 + height
        self.Page:Layout()
        ease(chevron, 0.18, { Rotation = open and 180 or 0 })
        ease(menu, 0.18, { Size = box(1, -12, 0, height) })
        if open then
            local shift = math.max(0, self.Top + self.Height + 4 - self.Page.Height)
            if shift > self.Page.Frame.CanvasPosition.Y then
                ease(self.Page.Frame, 0.18, { CanvasPosition = point(0, shift) })
            end
        end
    end
    item.Normalize = function(v)
        return table.find(values, v) and v or values[1]
    end
    item.Paint = function(value)
        read.Text = tostring(value or "")
        for i, entry in ipairs(entries) do
            entry.BackgroundTransparency = values[i] == value and 0.2 or 1
        end
    end
    function item:SetOptions(options)
        self:Expand(false)
        values = table.clone(options)
        for _, entry in ipairs(entries) do
            entry:Destroy()
        end
        table.clear(entries)
        for i, v in ipairs(values) do
            local entry = frame(list, "Choice", px(0, (i - 1) * 38), box(1, 0, 0, 38), blue)
            label(entry, v, px(14, 0), box(1, -28, 1, 0), 17)
            hit(entry, "Select").Activated:Connect(function()
                item:Set(v)
                item:Expand(false)
            end)
            table.insert(entries, entry)
        end
        list.CanvasSize = px(0, #values * 38)
        return self:Set(self.Value, true)
    end
    hit(item.Frame, "Expand", px(0, 0), box(1, 0, 0, 44)).Activated:Connect(function()
        item:Expand(not item.Open)
    end)
    return item:SetOptions(opts.Options or {})
end

Page.TextBox = Page.Input
Page.SelectBox = Page.Dropdown

function Quick:Move(x, y)
    self.X = math.clamp(x, 0, math.max(0, self.Window.ViewX - self.Width))
    self.Y = math.clamp(y, 0, math.max(0, self.Window.ViewY - self.Height))
    self.Frame.Position = px(math.round(self.X), math.round(self.Y))
end

function Quick:Reflow()
    if self.Dead then
        return
    end
    local height = math.min(300, self.Page.Total)
    self.Height = 48 + (self.Expanded and height or 0)
    self.Page.Frame.Size = box(1, -8, 0, height)
    ease(self.Frame, 0.21, { Size = px(self.Width, self.Height) }, Enum.EasingStyle.Quart)
    self:Move(self.X, self.Y)
end

function Quick:Expand(open)
    self.Expanded = open
    self:Reflow()
    ease(self.Chevron, 0.18, { Rotation = open and 0 or -90 })
end

function Quick:Destroy()
    if self.Dead then
        return
    end
    self.Dead = true
    local bars = self.Window.Bars
    local index = table.find(bars, self)
    if index then
        table.remove(bars, index)
    end
    ease(self.Frame, 0.16, { Size = px(self.Width, 0), BackgroundTransparency = 1 })
    task.delay(0.17, function()
        self.Frame:Destroy()
    end)
    call(self.OnRemove)
end

function Window:CreateQuickBar(opts)
    local expandable = opts.Expandable == true
    local width = opts.Width or (expandable and 355 or 258)
    local bar = setmetatable({
        Window = self,
        Width = width,
        Height = 48,
        X = opts.X or 80,
        Y = opts.Y or 210 + #self.Bars * 58,
        OnRemove = opts.OnRemove,
        Expanded = false,
    }, Quick)
    local card = panel(self.Desktop, opts.Name, px(0, 0), px(width, 0), glass, 0.15, 4, 20)
    if self.Texture then
        texture(card, self.Texture, 0.78)
    end
    bar.Frame = card
    card.ClipsDescendants = true
    card.Active = true
    bar:Move(bar.X, bar.Y)
    table.insert(self.Bars, bar)
    local left = expandable and 48 or 14
    label(card, opts.Name, px(left, 0), box(1, -left - 48, 0, 48), 23)
    local handle = hit(card, "Move", px(left - 5, 0), box(1, -left - 40, 0, 48))
    movable(self, handle, bar)
    bar.Page = newPage(self, "Options", card, px(4, 47), box(1, -8, 0, 0), 300)
    bar.Page.Bar = bar
    if expandable then
        local pad = panel(card, "Expand", px(9, 9), px(30, 30), well, 0.2, 4)
        bar.Chevron = arrow(pad)
        bar.Chevron.Rotation = -90
        hit(pad, "Fold").Activated:Connect(function()
            bar:Expand(not bar.Expanded)
        end)
    end
    bar.Switch = setmetatable({ Value = opts.Default == true, Callback = opts.Callback }, Control)
    bar.Switch.Paint = checkbox(card, box(1, -40, 0, 10), 28)
    bar.Switch:Set(bar.Switch.Value, true)
    hit(card, "QuickToggle", box(1, -44, 0, 0), px(44, 48)).Activated:Connect(function()
        bar.Switch:Set(not bar.Switch.Value)
    end)
    ease(card, 0.19, { Size = px(width, 48) }, Enum.EasingStyle.Back)
    return bar
end

return Prism
