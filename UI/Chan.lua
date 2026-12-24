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

local function drag(window, target, update, ended)
    target.Active = true
    target.InputBegan:Connect(function(input)
        if not pointer(input) or window.Grab or window.Folding or next(window.Sliding) then
            return
        end
        window.Grab = { Input = input, Start = input.Position, Update = update, Ended = ended }
        update(input.Position, 0, 0, true)
    end)
end

local function movable(window, target, state)
    local x, y
    drag(window, target, function(pos, dx, dy, start)
        if start then
            x, y = state.X, state.Y
        end
        state:Move(x + dx, y + dy, true)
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

local function damp(position, velocity, target, speed, dt)
    local offset = position - target
    local travel = (velocity + speed * offset) * dt
    local decay = math.exp(-speed * dt)
    local x = target + (offset + travel) * decay
    local v = (velocity - speed * travel) * decay
    if math.abs(x - target) < 0.001 and math.abs(v) < 0.02 then
        return target, 0
    end
    return x, v
end

local function follow(value, target, speed, dt)
    local x = target + (value - target) * math.exp(-speed * dt)
    return math.abs(x - target) < 0.0001 and target or x
end

local function curve(points, t)
    if t <= 0 then
        return 0
    end
    for i = 3, #points, 2 do
        if t <= points[i] then
            return mix(points[i - 1], points[i + 1], (t - points[i - 2]) / (points[i] - points[i - 2]))
        end
    end
    return 1
end

local opening = {
    Width = { 0, 0, 0.07, 0.235, 0.14, 0.467, 0.2, 0.647, 0.27, 0.785, 0.34, 0.866, 0.42, 0.935, 0.52, 0.97, 0.64, 1 },
    Travel = { 0, 0, 0.035, 0.04, 0.07, 0.18, 0.10, 0.385, 0.135, 0.637, 0.17, 0.816, 0.2, 0.91, 0.235, 0.969, 0.285, 1 },
    White = { 0, 0, 0.065, 0.1, 0.14, 0.35, 0.215, 0.68, 0.3, 0.88, 0.395, 0.97, 0.56, 1 },
    Sides = { 0, 0, 0.234, 0, 0.28, 0.22, 0.34, 0.57, 0.41, 0.85, 0.5, 1 },
}

local closing = {
    Width = {
        0,
        0,
        0.034,
        0.16,
        0.07,
        0.33,
        0.136,
        0.565,
        0.205,
        0.725,
        0.274,
        0.83,
        0.34,
        0.897,
        0.407,
        0.945,
        0.47,
        0.979,
        0.54,
        1,
    },
    Travel = { 0, 0, 0.034, 0.26, 0.07, 0.51, 0.105, 0.69, 0.14, 0.8, 0.21, 0.91, 0.28, 0.966, 0.38, 1 },
    White = { 0, 0, 0.04, 0.4, 0.07, 0.61, 0.135, 0.82, 0.235, 0.955, 0.32, 1 },
    Sides = { 0, 0, 0.035, 0.86, 0.065, 1 },
}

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
    self.SmallX, self.SmallY = (self.ViewX - 104) / 2, 50
    self.DrawX, self.DrawY = self.X, self.Y
    self.VX, self.VY = 0, 0
    self.Rotation = 0
    self.Shrink, self.ScaleSpeed = 1, 0
    self.Moving = false
    self.Dragging = false
    for _, bar in ipairs(self.Bars) do
        bar:Move(bar.X, bar.Y)
    end
    for _, note in ipairs(self.Notices) do
        note.Slot = nil
    end
end

function Window:Toggle(show)
    if self.Dead then
        return
    end
    if show == nil then
        show = self.Hidden
    end
    local hide = not show
    if self.Hidden == hide then
        return
    end
    self.Hidden = hide
    self:Release(true)
    self.FoldStart = { Width = self.Progress, Travel = self.Travel, White = self.White, Sides = self.Sides }
    self.FoldTime = 0
    self.Folding = true
    self:Place(0)
end

function Window:DragStep(dt)
    local before = self.DrawX
    self.DrawX, self.VX = damp(self.DrawX, self.VX, self.X, 34, dt)
    self.DrawY, self.VY = damp(self.DrawY, self.VY, self.Y, 34, dt)
    local elapsed = self.Time - self.DragTime
    local speed = (self.DrawX - before) / math.max(dt, 0.0001)
    local weight = 0.113 + 0.887 * math.exp(-math.max(0, elapsed - 0.625) * 8.7)
    local tilt = math.clamp(speed * 0.00565, -6.05, 6.05) * weight
    self.Rotation = follow(self.Rotation, tilt, 29.5, dt)
    self.Shrink, self.ScaleSpeed = damp(self.Shrink, self.ScaleSpeed, self.Dragging and 0.95 or 1, 23, dt)
    self.Moving = self.Dragging
        or self.DrawX ~= self.X
        or self.DrawY ~= self.Y
        or self.Rotation ~= 0
        or self.Shrink ~= 1
end

function Window:Place(dt)
    if self.Moving then
        self:DragStep(dt)
    end
    if self.Folding then
        self.FoldTime += dt
        local t = self.FoldTime
        local profile = self.Hidden and closing or opening
        local target = self.Hidden and 1 or 0
        local origin = self.FoldStart
        self.Progress = mix(origin.Width, target, curve(profile.Width, t))
        self.Travel = mix(origin.Travel, target, curve(profile.Travel, t))
        self.White = mix(origin.White, target, curve(profile.White, t))
        self.Sides = mix(origin.Sides, target, curve(profile.Sides, t))
        if
            self.Progress == target
            and self.Travel == target
            and self.White == target
            and self.Sides == target
        then
            self.Folding = false
        end
    end
    local width = mix(W, 104, self.Progress)
    local height = mix(H, 92, self.Progress)
    local cx = mix(self.DrawX + W / 2, self.SmallX + 52, self.Travel)
    local cy = mix(self.DrawY + H / 2, self.SmallY + 46, self.Travel)
    self.Main.Position = px(cx, cy)
    self.Main.Rotation = self.Rotation * (1 - self.Progress)
    self.MainScale.Scale = mix(self.Shrink, 1, self.Progress)
    if
        self.LastProgress ~= self.Progress
        or self.LastSides ~= self.Sides
        or self.LastWhite ~= self.White
        or self.Folding
    then
        self.LastProgress, self.LastSides, self.LastWhite = self.Progress, self.Sides, self.White
        self.Shell.Position = px((W - width) / 2 + 5, (H - height) / 2 + 5)
        self.Shell.Size = px(width, height)

        self.Panel.GroupTransparency = self.White ^ 5
        self.Main.Visible = self.White < 1
        self.Tile.Visible = self.White > 0
        self.Tile.Size = px(width, height)
        self.Tile.BackgroundTransparency = 1 - self.White
        self.TileStroke.Transparency = 1 - self.White
        local side = 1 - self.Sides
        self.SearchHolder.Visible = side > 0.01
        self.RailHolder.Visible = side > 0.01
        self.Markers.Visible = side > 0.65
        self.SearchHolder.GroupTransparency = self.Sides
        self.RailHolder.GroupTransparency = self.Sides
        self.RailHolder.Position = px((W + width) / 2 + 6 - self.Sides * 38, -6)
        self.SearchHolder.Position = px((W - width) / 2 - 5, (H - height) / 2 - 37 + 10 * self.Sides)
        self.SearchWrap.Size = px(math.max(25, 364 * side), 25)
    end
    if self.Tile.Visible then
        self.Tile.Position = px(cx - width / 2, cy - height / 2)
    end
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

function Window:LayoutTabs()
    local rail = self.Rail
    local offset = rail.Offset
    local focus = rail.Focus
    for i, page in ipairs(self.Pages) do
        local y = 45 + (i - 1) * 50 - offset
        local edge = math.min(y, 326 - y)
        local visible = edge > -17
        if page.TabButton.Visible ~= visible then
            page.TabButton.Visible = visible
        end
        if visible then
            local t = saturate((edge - 12) / 55)
            local fade = 1 - t * t * (3 - 2 * t)
            local shrink = fade * rail.Curve
            if i == 1 or i == #self.Pages then
                shrink *= 1 - 0.85 * saturate((edge - 18) / 20)
            end
            local scale = 1 - 0.41 * shrink
            local shift = shrink * (y < 163 and 8 or -8)
            page.Mid = y + shift
            page.TabButton.Position = px(10, page.Mid)
            page.TabScale.Scale = scale
            local a = 1 - saturate((edge + 3) / 34)
            if y > 280 then
                a = math.max(a, 0.38 * (1 - rail.Curve))
            end
            page.Caption.TextTransparency = a
            page.Caption.TextStrokeTransparency = 0.12 + a * 0.88
            page.Back.BackgroundTransparency = a
            page.Stroke.Transparency = a
            if page == focus then
                page.PressScale.Scale = 0.93
            end
        end
    end
end

function Window:ShowTab(page)
    local rail = self.Rail
    local idx = table.find(self.Pages, page)
    local middleY = 45 + (idx - 1) * 50
    local y = middleY - rail.Offset
    if y >= 25 and y <= 301 then
        return
    end
    rail.Target = math.clamp(middleY - (y < 25 and 67 or 259), 0, rail.Limit)
    rail.Scrolled = true
    rail.Speed = 0
end

function Window:ScrollStep(dt)
    local rail = self.Rail
    local old = rail.Offset
    local oldCurve = rail.Curve
    if rail.Held then
        local nextY = follow(old, rail.Target, 47, dt)
        rail.Speed = follow(rail.Speed, (nextY - old) / math.max(0.0001, dt), 24, dt)
        rail.Offset = nextY
    elseif rail.Target then
        rail.Offset, rail.Speed = damp(old, rail.Speed, rail.Target, 30, dt)
        if rail.Offset == rail.Target then
            rail.Target = nil
        end
    elseif math.abs(rail.Speed) > 1 then
        local decay = math.exp(-dt * 10.6)
        rail.Offset = old + rail.Speed * (1 - decay) / 10.6
        rail.Speed *= decay
        if rail.Offset < 0 or rail.Offset > rail.Limit then
            rail.Target = math.clamp(rail.Offset, 0, rail.Limit)
            rail.Speed *= 0.25
        end
    else
        rail.Speed = 0
    end
    if rail.Scrolled then
        rail.Curve = follow(rail.Curve, 1, 14, dt)
    end
    if rail.Dirty or old ~= rail.Offset or rail.Curve ~= oldCurve then
        rail.Dirty = false
        self:LayoutTabs()
    end
end

function Window:BindRail()
    local rail = self.Rail
    local pad = hit(self.RailHolder, "Scroll", px(0, 0), full)
    self.RailPad = pad
    drag(self, pad, function(pos, dx, dy, start)
        if start then
            rail.Origin = rail.Offset
            rail.Target = rail.Offset
            rail.Speed = 0
            rail.Held = true
            rail.Swiped = false
            local y = (pos.Y - self.RailHolder.AbsolutePosition.Y)
                * 326
                / math.max(1, self.RailHolder.AbsoluteSize.Y)
            local distance = 26
            for _, page in ipairs(self.Pages) do
                if page.TabButton.Visible and page.Mid and math.abs(y - page.Mid) < distance then
                    rail.Focus = page
                    distance = math.abs(y - page.Mid)
                end
            end
            if rail.Focus then
                ease(rail.Focus.PressScale, 0.07, { Scale = 0.93 })
            end
            return
        end
        if math.abs(dy) > 8 or math.abs(dx) > 14 then
            rail.Swiped = true
            if rail.Focus then
                self:Unpress()
            end
        end
        if not rail.Swiped then
            return
        end
        rail.Scrolled = true
        local target = rail.Origin - dy
        local edge = math.clamp(target, 0, rail.Limit)
        local pull = target - edge
        rail.Target = edge + pull / (3 + math.abs(pull) / 18)
    end, function(cancelled)
        local focus = rail.Focus
        rail.Held = false
        self:Unpress()
        local limit = math.clamp(rail.Target, 0, rail.Limit)
        if cancelled or not rail.Swiped then
            rail.Target = nil
            rail.Speed = 0
            if focus and not cancelled then
                focus:Select()
            end
        elseif rail.Target ~= limit then
            rail.Target = limit
            rail.Speed = 0
        else
            rail.Speed = math.clamp(rail.Speed * 0.55 + (rail.Target - rail.Offset) * 12, -1050, 1050)
            rail.Target = nil
        end
    end)
    pad.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseWheel and not rail.Held then
            rail.Scrolled = true
            rail.Target = math.clamp((rail.Target or rail.Offset) - input.Position.Z * 54, 0, rail.Limit)
        end
    end)
end

function Window:Unpress()
    local page = self.Rail.Focus
    if not page then
        return
    end
    self.Rail.Focus = nil
    ease(page.PressScale, 0.18, { Scale = page == self.Selected and 1.07 or 1 }, Enum.EasingStyle.Back)
end

local function sliderKey(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        return input
    end
    if
        input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.MouseMovement
    then
        return "Mouse"
    end
end

function Window:EndSlide(key)
    local slider = self.Sliding[key]
    if not slider then
        return
    end
    self.Sliding[key] = nil
    slider.Pointer = nil
    for _, other in pairs(self.Sliding) do
        if other.Page == slider.Page then
            return
        end
    end
    slider.Page.Frame.ScrollingEnabled = true
end

function Window:CancelSlides()
    for key in pairs(self.Sliding) do
        self:EndSlide(key)
    end
end

function Window:Release(cancelled)
    if cancelled then
        self:CancelSlides()
    end
    local grab = self.Grab
    if not grab then
        return
    end
    self.Grab = nil

    if grab.Ended then
        grab.Ended(cancelled)
    end
end

function Window:Step(dt)
    self.Time += dt
    if self.Folding or self.Moving then
        self:Place(dt)
    end
    for _, bar in ipairs(self.Bars) do
        if bar.Moving then
            bar:Step(dt)
        end
    end
    for slider in pairs(self.Animating) do
        slider:Step(dt)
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

    self:ScrollStep(dt)
end

function Window:Bind()
    self:BindRail()
    local x, y
    drag(self, self.TitleHandle, function(pos, dx, dy, start)
        if start then
            x, y = self.DrawX, self.DrawY
            self.DragTime = self.Time
            self.Dragging = true
            self.Moving = true
        end
        local left = math.min(62, (self.ViewX - W - 148) / 2)
        self.X = math.clamp(
            x + dx,
            left,
            math.max(left, self.ViewX - W - math.min(242, 148 + math.max(0, self.ViewX - 1000) * 0.32))
        )
        self.Y = math.clamp(y + dy, 46, self.ViewY - H - 32)
    end, function()
        self.Dragging = false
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
    self:Connect(Input.InputChanged, function(input)
        local item = self.Sliding[sliderKey(input)]
        if item then
            item:Slide(input.Position)
            return
        end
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
        local key = sliderKey(input)
        if key and self.Sliding[key] then
            self:EndSlide(key)
            return
        end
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
            self:Release(input.UserInputState == Enum.UserInputState.Cancel)
        end
    end)
    self:Connect(Input.WindowFocusReleased, function()
        self:Release(true)
    end)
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
        self:Release(true)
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
        MaxScale = math.clamp(opts.Scale or (Input.TouchEnabled and 3 or 1.65), 0.25, 4),
        ToggleKey = opts.ToggleKey or Enum.KeyCode.RightControl,
        Shimmer = opts.Shimmer ~= false,
        Time = 0,
        Rotation = 0,
        Progress = 0,
        Travel = 0,
        White = 0,
        Sides = 0,
        Hidden = false,
        Folding = false,
        Rail = { Offset = 0, Speed = 0, Limit = 0, Dirty = true, Curve = 0 },
        Animating = {},
        Sliding = {},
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
    self.Shell = shell
    shell.ClipsDescendants = true
    shell.Active = true
    local head = frame(shell, "Header", px(3, 3), box(1, -6, 0, 52), white)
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
    self.Content = frame(shell, "Pages", px(7, 63), box(1, -14, 0, H - 74))
    self.SearchHolder = group(self.Main, "SearchHolder", px(-5, -37), px(374, 34))
    self.Search, self.SearchWrap =
        inputBox(self.SearchHolder, "Search", "Tìm kiếm...", px(5, 4), px(364, 25), true)
    self.Search:GetPropertyChangedSignal("Text"):Connect(function()
        if self.Selected then
            self.Selected:Filter(self.Search.Text)
        end
    end)
    self.RailHolder = group(self.Main, "Rail", px(W + 6, -6), px(140, 326))
    self.Nav = frame(self.RailHolder, "Tabs", px(0, 0), full)
    make(
        "UIGradient",
        self.RailHolder,
        "FadeEnds",
        {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.052, 0.45),
                NumberSequenceKeypoint.new(0.105, 0),
                NumberSequenceKeypoint.new(0.86, 0),
                NumberSequenceKeypoint.new(0.939, 0.47),
                NumberSequenceKeypoint.new(1, 1),
            }),
        }
    )
    self.Markers = frame(self.Main, "Markers", px(W + 6, -6), px(140, 326), nil, 5)
    for _, y in ipairs({ 5, 321 }) do
        local mark = frame(self.Markers, "Limit", px(27, y - 2), px(86, 5), white, 0.13, 10)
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
    if opts.Intro then
        self.Hidden = true
        self.Progress, self.Travel, self.White, self.Sides = 1, 1, 1, 1
        self:Toggle(true)
    else
        self:Place(0)
    end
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
        ease(tab.PressScale, 0.19, { Scale = on and 1.07 or 1 }, Enum.EasingStyle.Back)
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
    page.TabButton = frame(self.Nav, name, px(10, 45 + index * 50), px(120, 46))
    page.TabButton.AnchorPoint = point(0, 0.5)
    page.TabScale = make("UIScale", page.TabButton, "CurveScale", { Scale = 1 })
    local tab = frame(page.TabButton, "Tab", px(60, 23), px(118, 44), white)
    page.Back = tab
    page.PressScale = scaleAtCenter(tab)
    round(tab, 5)
    page.Stroke = border(tab, deep, 2)
    page.Gradient = shade(tab, sky, blue)
    page.Caption = label(tab, name, px(1, 0), box(1, -2, 1, 0), 23, middle)
    tabStyle(page, false, true)
    table.insert(self.Pages, page)
    self.Rail.Limit = math.max(0, index * 50 - 242)
    self.Rail.Dirty = true
    self:LayoutTabs()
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
    self.Window:CancelSlides()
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
    window:ShowTab(self)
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
            item.Frame.Position = item.PressScale and box(0.5, 0, 0, y + item.Height / 2) or px(6, y)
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
        local duration = value and 0.125 or 0.18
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
            ease(a, 0.092, { BackgroundTransparency = alpha })
            ease(b, 0.092, { BackgroundTransparency = alpha })
            ease(
                scale,
                value and 0.165 or 0.105,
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
    item.PressScale = scaleAtCenter(item.Frame)
    self:Layout()
    local target = hit(item.Frame, "Toggle")
    local down = false
    local function bounce()
        down = false
        ease(item.PressScale, 0.24, { Scale = 1 }, Enum.EasingStyle.Back)
    end
    target.InputBegan:Connect(function(input)
        if pointer(input) then
            down = true
            ease(item.PressScale, 0.072, { Scale = 0.96 })
        end
    end)
    target.InputEnded:Connect(function(input)
        if down and pointer(input) then
            bounce()
        end
    end)
    target.MouseLeave:Connect(function()
        if down then
            bounce()
        end
    end)
    target.Activated:Connect(function()
        item.PressScale.Scale = math.min(item.PressScale.Scale, 0.976)
        bounce()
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
    local animations = self.Window.Animating
    local function position(x)
        fill.Size = px(x, 16)
        thumb.Position = px(x + 1, 9)
    end
    function item:Step(dt)
        self.Draw = follow(self.Draw, self.Target, 43, dt)
        position(self.Draw)
        if self.Draw == self.Target then
            animations[self] = nil
        end
    end
    item.Paint = function(v, instant)
        local value = opts.Format and string.format(opts.Format, v) or tostring(v)
        read.Text = value .. (opts.Suffix or "")
        item.Target = 244 * (v - low) / (high - low)
        if instant then
            item.Draw = item.Target
            position(item.Draw)
            animations[item] = nil
        elseif item.Target ~= item.Draw then
            animations[item] = true
        end
    end
    local grab = hit(track, "Slide", px(-10, -12), px(266, 42))
    function item:Slide(pos)
        local percent = saturate((pos.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X))
        local value = self.Normalize(mix(low, high, percent))
        if value ~= self.Value then
            self:Set(value)
        end
    end
    grab.InputBegan:Connect(function(input)
        local window = self.Window
        if not pointer(input) or window.Grab or window.Folding or item.Pointer then
            return
        end
        local key = sliderKey(input)
        if window.Sliding[key] then
            return
        end
        item.Pointer = key
        window.Sliding[key] = item
        self.Frame.ScrollingEnabled = false
        item:Slide(input.Position)
    end)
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

function Quick:Move(x, y, smooth)
    self.X = math.clamp(x, 0, math.max(0, self.Window.ViewX - self.Width))
    self.Y = math.clamp(y, 0, math.max(0, self.Window.ViewY - self.Height))
    self.Moving = smooth
    if not smooth then
        self.DrawX, self.DrawY = self.X, self.Y
        self.VX, self.VY = 0, 0
        self.Frame.Position = px(self.X, self.Y)
    end
end

function Quick:Step(dt)
    self.DrawX, self.VX = damp(self.DrawX, self.VX, self.X, 46, dt)
    self.DrawY, self.VY = damp(self.DrawY, self.VY, self.Y, 46, dt)
    self.Frame.Position = px(self.DrawX, self.DrawY)
    self.Moving = self.DrawX ~= self.X or self.DrawY ~= self.Y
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
