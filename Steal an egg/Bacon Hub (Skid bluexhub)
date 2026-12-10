if not game:IsLoaded() then game.Loaded:Wait() end

local ps, rs, ru, cl = game:GetService("Players"), game:GetService("ReplicatedStorage"), game:GetService("RunService"), game:GetService("CollectionService")
repeat task.wait() until ps.LocalPlayer

local lp = ps.LocalPlayer
local es = require(rs:WaitForChild("Client"):WaitForChild("EggState"))
local ad = require(rs:WaitForChild("Data"):WaitForChild("Assets"))
local si = require(rs:WaitForChild("Shared"):WaitForChild("Util"):WaitForChild("AreaEggSlotIdentity"))
local cy = require(rs:WaitForChild("Shared"):WaitForChild("Util"):WaitForChild("AreaEggCycle"))
local rg = require(rs:WaitForChild("Shared"):WaitForChild("Modules"):WaitForChild("Ragdoll"))
local ai = require(rs:WaitForChild("Shared"):WaitForChild("Util"):WaitForChild("AssetItems"))
local er = require(rs:WaitForChild("Shared"):WaitForChild("Util"):WaitForChild("EggRecords"))
local sv = require(rs:WaitForChild("Shared"):WaitForChild("Save"))
local rm = require(rs:WaitForChild("Shared"):WaitForChild("Remotes"))
local hh = require(rs:WaitForChild("Client"):WaitForChild("HiddenUIHandler"))
local tq = require(rs:WaitForChild("Packages"):WaitForChild("TopBarPlus"))
local dr = ad.Directory or ad
repeat
	task.wait(0.2)
	local c = lp.Character
	local ok, f = pcall(es.HasFieldSnapshot)
until lp:GetAttribute("ProfileReady") == true and ok and f == true and c and c:FindFirstChild("HumanoidRootPart")

local ge = getgenv()
if ge.__SaeAf then
	if ge.__SaeAf.Stop then pcall(ge.__SaeAf.Stop, true) end
	ge.__SaeAf.on = false
	for _, c in ge.__SaeAf.cn do pcall(function() c:Disconnect() end) end
	for _, c in ge.__SaeAf.tc or {} do pcall(function() c:Disconnect() end) end
	for p, v in ge.__SaeAf.ta or {} do if p.Parent then pcall(function() p.CanTouch = v end) end end
	for _, c in ge.__SaeAf.uc or {} do pcall(function() c:Disconnect() end) end
	for h in ge.__SaeAf.uh or {} do pcall(function() h:SetStateEnabled(Enum.HumanoidStateType.Physics, true) end) end
	pcall(function()
		local c = require(lp.PlayerScripts.PlayerModule):GetControls()
		if rawget(c, "GetMoveVector") then c.GetMoveVector = nil end
	end)
end
local st ={on = false, g = 0, cn = {}, bl = {}, bk = {}, sl = {}, so = nil, sc = nil, dc = nil, n = 0, ms = "Idle", at = nil, h0 = nil, rz = 4, mr = {}, az = {}, wf = nil, wo = false, bx = false, fp = false, gr = false, ra = false, rg = 0, rx = false, rv = false, rmv = nil, ss = false, sg = 0, sx = false, sc3 = 0, sb = false, gx = false, gg = 0, lx = false, lb = false, tq = false, th = 0, tx = false, tb = false, rsh = 0, pu = nil, dw = 0.3, pc = 0, ps = false, es = false, sp = {}, se = {}, pf = nil, fm = 1.15, gc = 0, ct = nil, sr = false, fz = false, nd = false, qc = {}, pv = false, mc = {}, me = {}, ft = 0, fb = nil, hq = false, ta = {}, tc = {}, pi = false, bt = nil, tr = nil, uc = {}, uh = {}, uu = 0, bf = false, bo = false, bi = 0, ap = false, mq = 0, ah = false, hf = {}}
ge.__SaeAf = st

local function lg(s)
	if s == st.ms then return end
	st.ms = s
	print("[Sae] " .. s)
	pcall(appendfile, "SaeLog.txt", string.format("%s %s\n", os.date("%H:%M:%S"), s))
end

local function rt()
	local c = lp.Character
	return c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
end


local function sp()
	local w = workspace:FindFirstChild("World") or workspace:FindFirstChild("__OBJECTS")
	local a = w and w:FindFirstChild("Areas")
	local l = a and a:FindFirstChild("SeparationLine")
	return l and l:IsA("BasePart") and l or nil
end

local function cz()
	local w = workspace:FindFirstChild("World") or workspace:FindFirstChild("__OBJECTS")
	local a = w and w:FindFirstChild("Areas")
	local b = a and a:FindFirstChild("EggCarryBounds")
	local g = b and b:FindFirstChild("Gameplay1")
	if not (g and g:IsA("BasePart")) then return nil end
	return g.Position.Z - g.Size.Z / 2 + 15, g.Position.Z + g.Size.Z / 2 - 15
end

local function dl()
	if workspace:GetAttribute("Event_AdminAbuse") == true then return math.huge end
	local t = workspace:GetServerTimeNow()
	local o1, n = pcall(cy.IsNightPhase, t)
	local o2, ns = pcall(cy.NightStartTime, t)
	local o3, nr = pcall(cy.NextResetTime, t)
	if not (o1 and o2 and o3) or type(ns) ~= "number" or type(nr) ~= "number" then return nil, "Cycle Read Failed" end
	if n or t - (nr - cy.ResetPeriodSeconds) < 5 then return 0 end
	return ns - t
end

local function fs()
	local l, h = sp(), rt()
	return l ~= nil and h ~= nil and l.CFrame.LookVector:Dot(h.Position - l.Position) > 0
end

local function cr()
	local ok, s = pcall(es.ReadCarryState)
	return ok and type(s) == "table" and s.IsCarrying == true
end

local function av(u)
	local ok, r = pcall(es.ReadFieldEgg, u)
	return ok and type(r) == "table" and (r.State == "Slot" or r.State == "Dropped")
end

local function cd()
	local ok, s = pcall(es.ReadFieldEggs)
	if not ok or type(s) ~= "table" then return {} end
	local o, t, ix, oc = {}, os.clock(), {}, {}
	if st.pi then
		local o3, v = pcall(sv.Await)
		ix = o3 and type(v) == "table" and type(v.Index) == "table" and v.Index or {}
		local o4, w = pcall(es.ReadOwnerEggs, lp.UserId)
		for _, x in o4 and type(w) == "table" and w or {} do
			if type(x) == "table" and type(x.AssetCategory) == "string" then oc[x.AssetCategory] = true end
		end
	end
	for _, r in s.Records or {} do
		local a = dr[r.AssetCategory]
		local wt
		if st.wf then wt = st.wf.a and r.AreaId == st.wf.a or st.wf.r and a and a.Rarity and a.Rarity._id == st.wf.r or false elseif st.pi then wt = ix[r.AssetCategory] ~= true and not oc[r.AssetCategory] elseif next(st.az) then wt = st.az[r.AreaId] == true else wt = a and a.Rarity and st.mr[a.Rarity._id] end
		if a and (r.State == "Slot" or r.State == "Dropped") and typeof(r.BoundsCFrame) == "CFrame" and (st.bl[r.Uid] or 0) < t and wt then
			o[#o + 1] = {u = r.Uid, r = r, k = tonumber(a.Rarity and a.Rarity.Rank) or 0, e = tonumber(a.EarningRate) or 0, p = r.BoundsCFrame.Position}
		end
	end
	table.sort(o, function(x, y)
		if (x.u == st.pu) ~= (y.u == st.pu) then return x.u == st.pu end
		if x.k ~= y.k then return x.k > y.k end
		return x.e > y.e
	end)
	return o
end

local gd = {[Enum.HumanoidStateType.Running] = true, [Enum.HumanoidStateType.RunningNoPhysics] = true, [Enum.HumanoidStateType.Landed] = true}

local function ct(hu)
	pcall(function() require(lp.PlayerScripts.PlayerModule):GetControls().humanoid = hu end)
end

local function ra(ch)
	local a = ch and ch:FindFirstChild("Animate")
	if not (a and a:IsA("LocalScript")) then return end
	task.spawn(function()
		a.Enabled = false
		task.wait()
		a.Enabled = true
	end)
end

local function fz(on)
	if on ~= st.fz then
		st.fz = on
		local c = lp.Character
		local a = c and c:FindFirstChild("Animate")
		if a and a:IsA("LocalScript") then a.Enabled = not on end
	end
	if not on then return end
	local _, hu = rt()
	local am = hu and hu:FindFirstChildOfClass("Animator")
	for _, t in am and am:GetPlayingAnimationTracks() or {} do pcall(function() t:Stop(0) end) end
end

local function ul()
	for _, c in st.sl do pcall(function() c:Disconnect() end) end
	table.clear(st.sl)
end

local function qh(on)
	local pg = lp:FindFirstChildOfClass("PlayerGui")
	local oi, ic = pcall(tq.getIcon, "Settings")
	if not oi or type(ic) ~= "table" then ic = nil end
	if not on then
		for _, c in st.qc do pcall(function() c:Disconnect() end) end
		table.clear(st.qc)
		for _, n in {"HUD", "BackpackGui"} do
			local g = pg and pg:FindFirstChild(n)
			if g and g:IsA("ScreenGui") and hh.IsHidden() then g.Enabled = false end
		end
		if ic and hh.IsHidden() then pcall(ic.setEnabled, ic, false) end
		return
	end
	if #st.qc > 0 then return end
	if ic then
		local function fi()
			task.defer(function()
				if ge.__SaeAf == st and #st.qc > 0 and hh.IsHidden() and not ic.isEnabled then pcall(ic.setEnabled, ic, true) end
			end)
		end
		local o, c = pcall(function() return hh.Changed:Connect(fi) end)
		if o and c then st.qc[#st.qc + 1] = c end
		fi()
	end
	if pg then
		local oc = Color3.fromRGB(255, 175, 0)
		st.qc[#st.qc + 1] = pg.DescendantAdded:Connect(function(d)
			if d:IsA("Frame") and d.Parent and d.Parent.Name == "OverlayUI" and d.BackgroundColor3 == oc then d.Visible = false end
		end)
	end
	for _, n in {"RunBackEffects", "DropHeldEgg", "AreaGui", "HUD", "BackpackGui"} do
		local g = pg and pg:FindFirstChild(n)
		if g and g:IsA("ScreenGui") then
			local v = n == "HUD" or n == "BackpackGui"
			local function f() if g.Enabled ~= v and (not v or hh.IsHidden()) then g.Enabled = v end end
			f()
			st.qc[#st.qc + 1] = g:GetPropertyChangedSignal("Enabled"):Connect(f)
		end
	end
end

local function sm(on)
	if not on then
		for _, c in st.mc do pcall(function() c:Disconnect() end) end
		for _, e in st.me do pcall(function() e:Destroy() end) end
		table.clear(st.mc)
		table.clear(st.me)
		return
	end
	if #st.mc > 0 then return end
	local w = workspace:FindFirstChild("World")
	local ga = w and w:FindFirstChild("Areas") and w.Areas:FindFirstChild("GuardAreas")
	local mt2 = game:GetService("SoundService"):FindFirstChild("MusicTracks")
	local cb = rs:FindFirstChild("Controllers") and rs.Controllers:FindFirstChild("Game") and rs.Controllers.Game:FindFirstChild("AreaEggsController")
	cb = cb and cb:FindFirstChild("CarryRunBackEffects")
	local gn = {AfterWakeSound = true, Detected = true, FootstepSound = true}
	local function mu(s)
		if not s:IsA("Sound") or s:FindFirstChild("SaeMute") then return end
		local e = Instance.new("EqualizerSoundEffect")
		e.Name, e.LowGain, e.MidGain, e.HighGain, e.Priority = "SaeMute", -80, -80, -80, 1000
		e.Parent = s
		st.me[#st.me + 1] = e
	end
	local function gs(d) if gn[d.Name] then mu(d) end end
	if ga then
		for _, d in ga:GetDescendants() do gs(d) end
		st.mc[#st.mc + 1] = ga.DescendantAdded:Connect(gs)
	end
	if mt2 and mt2:FindFirstChild("ChaseMusic") then mu(mt2.ChaseMusic) end
	if cb then
		for _, d in cb:GetChildren() do mu(d) end
		st.mc[#st.mc + 1] = cb.ChildAdded:Connect(mu)
	end
end

local function fv()
	local cm = workspace.CurrentCamera
	if not cm then return end
	st.ft = os.clock()
	if st.fb then return end
	local b = cm.FieldOfView
	st.fb = b
	local fc = cm:GetPropertyChangedSignal("FieldOfView"):Connect(function() if cm.FieldOfView ~= b then cm.FieldOfView = b end end)
	pcall(ru.UnbindFromRenderStep, ru, "SaeFov")
	ru:BindToRenderStep("SaeFov", Enum.RenderPriority.Last.Value, function()
		cm.FieldOfView = b
		if os.clock() - st.ft < 1.7 and ge.__SaeAf == st then return end
		ru:UnbindFromRenderStep("SaeFov")
		fc:Disconnect()
		st.fb = nil
	end)
end

local function hv(ch, v)
	for _, p in ch and ch:GetDescendants() or {} do
		if p:IsA("BasePart") or p:IsA("Decal") then p.LocalTransparencyModifier = v end
	end
end

local function dk()
	local d = st.dc
	st.dc = nil
	if d then pcall(function() d:Destroy() end) end
	hv(lp.Character, 0)
end

local function dm(ch)
	local r = ch:FindFirstChild("HumanoidRootPart")
	if not r then return end
	ch.Archivable = true
	local ok, d = pcall(ch.Clone, ch)
	ch.Archivable = false
	if not ok or not d then return end
	d.Name = "Decoy"
	for _, x in d:GetDescendants() do
		if x:IsA("LuaSourceContainer") or x:IsA("Tool") or x:IsA("ForceField") then
			x:Destroy()
		elseif x:IsA("BasePart") then
			x.CanCollide, x.CanQuery, x.CanTouch, x.Anchored = false, false, false, x.Name == "HumanoidRootPart"
		end
	end
	local dr2 = d:FindFirstChild("HumanoidRootPart")
	if dr2 then dr2.CFrame = r.CFrame + Vector3.new(0, 4000, 0) end
	d.Parent = workspace.CurrentCamera
	local dh = d:FindFirstChildOfClass("Humanoid")
	local am, an = dh and dh:FindFirstChildOfClass("Animator"), ch:FindFirstChild("Animate")
	local id = an and an:FindFirstChild("idle") and an.idle:FindFirstChild("Animation1")
	if am and id then pcall(function() local t = am:LoadAnimation(id) t.Looped = true t:Play() end) end
	st.dc = d
	return dh
end

local function cs(ch, dh)
	workspace.CurrentCamera.CameraSubject = dh
	hv(ch, 1)
end

local function rv()
	st.pv = true
	if not st.dc then return end
	dk()
	local _, hu = rt()
	if hu then workspace.CurrentCamera.CameraSubject = hu end
end

local function aq(on)
	if on and #st.tc > 0 then return end
	for _, c in st.tc do pcall(function() c:Disconnect() end) end
	table.clear(st.tc)
	if not on then
		for p, v in st.ta do
			if p.Parent then pcall(function() p.CanTouch = v end) end
		end
		table.clear(st.ta)
		return
	end
	local function np(p)
		if not p:IsA("BasePart") or st.ta[p] ~= nil then return end
		st.ta[p] = p.CanTouch
		pcall(function() p.CanTouch = false end)
		st.tc[#st.tc + 1] = p:GetPropertyChangedSignal("CanTouch"):Connect(function() if p.CanTouch then p.CanTouch = false end end)
	end
	local function tr(t)
		if not t.Parent or t:GetAttribute("Owner") == lp.Name then return end
		np(t)
		for _, d in t:GetDescendants() do np(d) end
		st.tc[#st.tc + 1] = t.DescendantAdded:Connect(np)
	end
	for _, t in cl:GetTagged("PlacedTrap") do pcall(tr, t) end
	st.tc[#st.tc + 1] = cl:GetInstanceAddedSignal("PlacedTrap"):Connect(function(t) task.defer(pcall, tr, t) end)
end

local function su(on)
	for _, c in st.uc do pcall(function() c:Disconnect() end) end
	table.clear(st.uc)
	for h in st.uh do pcall(function() h:SetStateEnabled(Enum.HumanoidStateType.Physics, true) end) end
	table.clear(st.uh)
	if not on then return end
	local ph = Enum.HumanoidStateType.Physics
	local function nd(d)
		if d:IsA("Motor6D") then
			if not d.Enabled then d.Enabled = true end
			st.uc[#st.uc + 1] = d:GetPropertyChangedSignal("Enabled"):Connect(function() if not d.Enabled then d.Enabled = true end end)
		elseif (d:IsA("BallSocketConstraint") or d:IsA("HingeConstraint")) and d:GetAttribute("RagdollConstraint") then
			d.Enabled = false
		elseif d:IsA("Humanoid") and not st.uh[d] then
			st.uh[d] = true
			pcall(function() d:SetStateEnabled(ph, false) end)
			st.uc[#st.uc + 1] = d.StateChanged:Connect(function(_, n) if n == ph then pcall(function() d:ChangeState(Enum.HumanoidStateType.GettingUp) end) end end)
		end
	end
	local function bc(ch)
		for _, d in ch:GetDescendants() do nd(d) end
		st.uc[#st.uc + 1] = ch.DescendantAdded:Connect(nd)
	end
	if lp.Character then bc(lp.Character) end
	st.uc[#st.uc + 1] = lp.CharacterAdded:Connect(bc)
	st.uc[#st.uc + 1] = lp:GetAttributeChangedSignal("RagdollEndTime"):Connect(function() st.uu = os.clock() + 0.5 end)
	st.uc[#st.uc + 1] = ru.Heartbeat:Connect(function()
		if os.clock() >= st.uu then return end
		local h, hu = rt()
		if not h or not hu then return end
		local v = h.AssemblyLinearVelocity
		local hv, ws = Vector3.new(v.X, 0, v.Z), hu.WalkSpeed
		if hv.Magnitude <= ws and v.Y <= 0 then return end
		if hv.Magnitude > ws then hv = hv.Unit * ws end
		h.AssemblyLinearVelocity = Vector3.new(hv.X, math.min(v.Y, 0), hv.Z)
	end)
end

local function un()
	ul()
	qh(false)
	sm(false)
	dk()
	fz(false)
	local ch, o, c = lp.Character, st.so, st.sc
	st.so, st.sc = nil, nil
	if not (o and c and ch and o.Parent == nil and c.Parent == ch) then return end
	o.Parent = ch
	workspace.CurrentCamera.CameraSubject = o
	ct(o)
	pcall(function() c:Destroy() end)
	ra(ch)
end

local function sw()
	local ch = lp.Character
	local hu = ch and ch:FindFirstChildOfClass("Humanoid")
	if st.sc and hu == st.sc and st.sc.Parent == ch then
		local dh = st.dc and st.dc.Parent and st.dc:FindFirstChildOfClass("Humanoid")
		if not dh and not st.nd and not st.pv then dh = dm(ch) end
		if dh then cs(ch, dh) end
		return true
	end
	if st.sc then un() end
	if not hu or hu.Health <= 0 or hu.FloorMaterial == Enum.Material.Air or not gd[hu:GetState()] then return false end
	local c = hu:Clone()
	hu.Parent = nil
	c.Parent = ch
	local dh = not st.nd and not st.pv and dm(ch)
	if dh then cs(ch, dh) else workspace.CurrentCamera.CameraSubject = c end
	ct(c)
	ra(ch)
	st.so, st.sc, st.at = hu, c, nil
	local a, b = hu:FindFirstChildOfClass("Animator"), c:FindFirstChildOfClass("Animator")
	if a and b then
		st.sl[#st.sl + 1] = a.AnimationPlayed:Connect(function(k)
			if not k.Animation or c.Parent == nil then return end
			local ok, t = pcall(function() return b:LoadAnimation(k.Animation) end)
			if not ok or not t then return end
			pcall(function()
				t.Priority, t.Looped = k.Priority, k.Looped
				t:Play(0.05, math.max(k.WeightTarget, 0.01), k.Speed)
			end)
			local s
			s = k.Stopped:Connect(function()
				s:Disconnect()
				pcall(function() t:Stop(0.1) end)
			end)
		end)
	end
	st.sl[#st.sl + 1] = c.Died:Connect(function()
		ul()
		dk()
		st.so, st.sc = nil, nil
		local cc = lp.Character
		if cc and hu.Parent == nil then
			hu.Parent = cc
			workspace.CurrentCamera.CameraSubject = hu
			ct(hu)
		end
		pcall(function() c:Destroy() end)
		hu.Health = 0
	end)
	return true
end

local function ac()
	if typeof(filtergc) ~= "function" then return "Monitor Check Failed: No Filtergc" end
	if not st.at or rawget(st.at, "InitializingUntil") == nil then
		local ok, r = pcall(filtergc, "table", {Keys = {"InitializingUntil"}}, false)
		st.at = ok and type(r) == "table" and r[1] or nil
		st.h0 = st.at and tonumber(rawget(st.at, "HistoryCount")) or nil
	end
	local t = st.at
	if not t then return "Monitor Check Failed: Monitor Not Found" end
	local h, c = tonumber(rawget(t, "HistoryCount")) or 0, rawget(t, "CorrectionReason")
	if c ~= nil then return "Monitor Active: Correction " .. tostring(c) end
	if h > (st.h0 or 0) + 2 then return "Monitor Active: Sampling" end
	return nil
end

local function mv(tg, ck, to, cp)
	local c = lp.Character
	if not rt() then return false, "Move Failed: No Character" end
	local t0, dn, wy = os.clock(), nil, nil
	local kp, kt = rt().Position, os.clock()
	local cn = ru.PreSimulation:Connect(function(d)
		if dn ~= nil then return end
		local hr, hm = rt()
		if ge.__SaeAf ~= st or not (st.on or st.bo) then dn, wy = false, "Stopped" return end
		if not hr or not hm or hm.Health <= 0 or lp.Character ~= c then dn, wy = false, "Move Failed: Character Lost" return end
		fz(hm.FloorMaterial == Enum.Material.Air)
		local r = ck and ck()
		if r then dn, wy = false, r return end
		if os.clock() - t0 > to then dn, wy = false, "Move Failed: Timeout" return end
		local v = tg - hr.Position
		local m = v.Magnitude
		if m <= 1 then
			hr.AssemblyLinearVelocity = Vector3.zero
			dn = true
			return
		end
		if os.clock() - kt >= 1 then
			if (hr.Position - kp).Magnitude < 2 then dn, wy = false, "Move Failed: Blocked" return end
			kp, kt = hr.Position, os.clock()
		end
		hr.AssemblyLinearVelocity = v.Unit * math.min(hm.WalkSpeed * (cp or 1), m / math.max(d, 1 / 240)) + Vector3.new(0, workspace.Gravity * d * 0.5, 0)
		hr.AssemblyAngularVelocity = Vector3.zero
	end)
	st.cn[#st.cn + 1] = cn
	while dn == nil do ru.Heartbeat:Wait() end
	cn:Disconnect()
	return dn, wy
end

local function hp(en, y, rq, ck)
	while true do
		if ge.__SaeAf ~= st or not (st.on or st.bo) then return false, "Stopped" end
		local r = ck and ck()
		if r then return false, r end
		local hr = rt()
		if not hr then return false, "Home Failed: Character Lost" end
		if rq and not cr() then return false, "Home Failed: Egg Lost" end
		fz(true)
		local d = Vector3.new(en.X - hr.Position.X, 0, en.Z - hr.Position.Z)
		if d.Magnitude <= 264 then
			hr.CFrame = CFrame.new(en) * hr.CFrame.Rotation
			hr.AssemblyLinearVelocity = Vector3.zero
			return true
		end
		hr.CFrame = CFrame.new(hr.Position.X + d.Unit.X * 264, y, hr.Position.Z + d.Unit.Z * 264) * hr.CFrame.Rotation
		hr.AssemblyLinearVelocity = Vector3.zero
		task.wait(0.1)
	end
end


local function go(e)
	local z0, z1 = cz()
	if not z0 then return false, "Fly Failed: No Corridor" end
	local h = rt()
	if not h then return false, "Fly Failed: No Character" end
	local hz = math.clamp(h.Position.Z, z0, z1)
	if hz ~= h.Position.Z then
		local ok, wy = mv(Vector3.new(h.Position.X, h.Position.Y, hz), nil, 10)
		if not ok then return false, wy end
		h = rt()
		if not h then return false, "Fly Failed: No Character" end
	end
	local a, b = Vector3.new(h.Position.X, 0, h.Position.Z), Vector3.new(e.p.X, 0, math.clamp(e.p.Z, z0, z1))
	local y, dh = math.max(h.Position.Y, e.p.Y) + 50, (b - a).Magnitude
	local u, nt = dh > 0.1 and (b - a).Unit or Vector3.zero, 0
	local function ck()
		if os.clock() < nt then return nil end
		nt = os.clock() + 0.25
		if not av(e.u) then return "Fly Failed: Egg Gone" end
		local dd = dl()
		if not dd or dd < 2 then return "Fly Failed: Night Coming" end
		return nil
	end
	local w = dh > 200 and {a + u * 100, b - u * 100} or {a + u * dh * 0.5}
	for _, p in w do
		local hr, hu = rt()
		local q = Vector3.new(p.X, y, p.Z)
		local ok, wy = mv(q, ck, hr and hu and (q - hr.Position).Magnitude / math.max(hu.WalkSpeed * st.fm, 16) + 10 or 30, st.fm)
		if not ok then return false, wy end
	end
	return mv(e.p + Vector3.new(0, 3, 0), ck, 10, st.fm)
end

local function kd()
	local ok, r = pcall(rg.IsRagdolled, lp.Character)
	if ok and r == true then return true end
	local n = tonumber(lp:GetAttribute("RagdollEndTime"))
	return n ~= nil and n > workspace:GetServerTimeNow()
end

local function tk(e)
	local k = si.LooksLikeFirstAreaUid(e.u) and si.SlotKey(e.r.AreaId, e.r.NestId) or nil
	local t0 = os.clock()
	while kd() and os.clock() - t0 < 5 do task.wait(0.1) end
	local t1 = os.clock()
	local ok, a, b = pcall(es.CarryFieldEgg, e.u, k)
	while ok and not a and ((tostring(b):find("knocked down", 1, true) and os.clock() - t0 < 6) or (tostring(b):find("Get closer", 1, true) and os.clock() - t1 < 1.5)) do
		task.wait(0.25)
		ok, a, b = pcall(es.CarryFieldEgg, e.u, k)
	end
	if ok and not a and tostring(b):find("gameplay area", 1, true) then
		local l = sp()
		local o2, r = pcall(es.ReadFieldEgg, e.u)
		local p = o2 and type(r) == "table" and typeof(r.BoundsCFrame) == "CFrame" and r.BoundsCFrame.Position
		if l and p then
			local lv = l.CFrame.LookVector
			lg(string.format("Retake Inside | Egg %d", math.floor(lv:Dot(p - l.Position))))
			if mv(p - lv * (lv:Dot(p - l.Position) - 4) + Vector3.new(0, 3, 0), nil, 5) then ok, a, b = pcall(es.CarryFieldEgg, e.u, k) end
		end
	end
	if not ok then return false, "Take Failed: " .. tostring(a) end
	if not a then return false, "Take Failed: " .. tostring(b or "Denied") end
	local t = os.clock()
	repeat task.wait(0.05) until cr() or os.clock() - t > 1
	if not cr() then return false, "Take Failed: Not Carrying" end
	st.pu = e.u
	return true
end

local function rp()
	local t0 = os.clock()
	task.wait(st.dw)
	local o1, cs = pcall(es.ReadCarryState)
	local u = o1 and type(cs) == "table" and cs.Uid
	if type(u) ~= "string" then return false, "Drop Failed: No Carry Uid" end
	local o2, a, b = pcall(es.DropFieldEgg, "PlayerRequest")
	if not o2 or not a then return false, "Drop Failed: " .. tostring(o2 and (b or "Denied") or a) end
	local t1 = os.clock()
	repeat task.wait(0.03) until not cr() or os.clock() - t1 > 1
	if cr() then return false, "Drop Failed: Still Carrying" end
	local o3, r = pcall(es.ReadFieldEgg, u)
	local ok, wy = tk({u = u, r = o3 and type(r) == "table" and r or {}})
	if not ok then return false, "Repick " .. tostring(wy) end
	lg(string.format("Relay %dms (Drop %dms, Take %dms)", (os.clock() - t0) * 1000, (t1 - t0 - st.dw) * 1000, (os.clock() - t1) * 1000))
	return true
end

local function ze()
	local w = workspace:FindFirstChild("World") or workspace:FindFirstChild("__OBJECTS")
	local a = w and w:FindFirstChild("Areas")
	local g = a and a:FindFirstChild("GuardAreas")
	local o = {}
	if not g then return o end
	for _, z in g:GetChildren() do
		local b = z:FindFirstChild("Bounds")
		if b and b:IsA("BasePart") then o[#o + 1] = b.Position.X - b.Size.X / 2 end
	end
	table.sort(o, function(x1, x2) return x1 > x2 end)
	return o
end

local function dg()
	local l, h = sp(), rt()
	if not (l and h) then return "No Character" end
	local nd = math.huge
	for _, p in ps:GetPlayers() do
		local r = p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
		if r then nd = math.min(nd, (r.Position - h.Position).Magnitude) end
	end
	return string.format("Me %d Z %d Ragdoll %s Trapped %s Player %s", math.floor(l.CFrame.LookVector:Dot(h.Position - l.Position)), math.floor(h.Position.Z), tostring(kd()), tostring(lp.Character and lp.Character:GetAttribute("IsTrapped") == true), nd == math.huge and "None" or tostring(math.floor(nd)))
end

local function sz(z, lq, lv)
	local tf, hb = workspace:FindFirstChild("Transient"), {}
	for _, d in tf and tf:GetDescendants() or {} do
		if d.Name == "PlayerTrap" then
			local x = d:FindFirstChild("Hitbox") or d
			if x:IsA("BasePart") and d:GetAttribute("Owner") ~= lp.Name then
				local s = lv:Dot(x.Position - lq)
				if s > -40 and s < 70 then hb[#hb + 1] = {x.Position.Z, math.max(x.Size.X, x.Size.Z) / 2 + 6} end
			end
		end
	end
	if #hb == 0 then return z end
	local z0, z1 = cz()
	z0, z1 = z0 or z - 60, z1 or z + 60
	for k = 0, 60 do
		for _, c in {z + k * 3, z - k * 3} do
			if c >= z0 and c <= z1 then
				local ok = true
				for _, t in hb do
					if math.abs(c - t[1]) < t[2] then
						ok = false
						break
					end
				end
				if ok then
					if c ~= z then lg(string.format("Trap Lane %d -> %d", math.floor(z), math.floor(c))) end
					return c
				end
			end
		end
	end
	return z
end

local function hm(rq)
	local l, h = sp(), rt()
	if not l then return false, "Home Failed: No Separation Line" end
	if not h then return false, "Home Failed: No Character" end
	local lv, lq = l.CFrame.LookVector, l.Position
	local q = h.Position - lv * (lv:Dot(h.Position - lq) - 48)
	local en, y = Vector3.new(q.X, lq.Y + 3, sz(q.Z, lq, lv)), lq.Y + 45
	if rq then
		local k = 0
		for _, x in ze() do
			if x < h.Position.X then
				k += 1
				if k % st.rz == 0 and x + 10 > en.X + 150 then
					lg("Relay At " .. math.floor(x + 10))
					local ok, wy = hp(Vector3.new(x + 10, en.Y, q.Z), y, true)
					if not ok then return false, wy end
					ok, wy = rp()
					if not ok then return false, wy end
				end
			end
		end
	end
	local ok, wy = hp(en, y, rq)
	if not ok then return false, wy end
	if not rq then
		task.wait(0.1)
		return mv(en - lv * 70, nil, 5)
	end
	ok, wy = rp()
	if not ok then return false, wy end
	local o1, cs = pcall(es.ReadCarryState)
	local sm = o1 and type(cs) == "table" and tonumber(cs.SpeedMultiplier) or 0.9
	local cu = o1 and type(cs) == "table" and cs.Uid
	local n0, dw2 = st.n, nil
	ok, wy = mv(en - lv * 70, function()
		if not cr() then
			dw2 = dw2 or dg()
			return "Delivered"
		end
		return nil
	end, 5, sm)
	if wy ~= "Delivered" and not ok then return false, wy end
	local t = os.clock()
	repeat task.wait(0.05) until (not cr() and st.n > n0) or os.clock() - t > 3
	if st.n <= n0 then
		local o2, r = pcall(es.ReadFieldEgg, cu)
		local ep = o2 and type(r) == "table" and typeof(r.BoundsCFrame) == "CFrame" and r.BoundsCFrame.Position
		return false, string.format("Home Failed: Not Claimed | %s | Egg %s %s", dw2 or dg(), o2 and type(r) == "table" and tostring(r.State) or "Gone", ep and tostring(math.floor(lv:Dot(ep - lq))) or "?")
	end
	return true
end

local function ow()
	local ok, o = pcall(es.ReadOwnerEggs, lp.UserId)
	local u, p = {}, {}
	if not ok or type(o) ~= "table" then return u, p end
	local o5, v5 = pcall(sv.Await)
	local ix = o5 and type(v5) == "table" and type(v5.Index) == "table" and v5.Index or {}
	for k, v in pairs(o) do
		if type(v) == "table" then
			local c = type(v.Placement) == "table" and v.Placement.LocalCFrame
			if typeof(c) == "CFrame" then
				p[#p + 1] = Vector2.new(c.X, c.Z)
			elseif v.Placement == nil and type(k) == "string" then
				local a, w = dr[v.AssetCategory], nil
				if st.pi and not st.ap then
					w = ix[v.AssetCategory] ~= true
				else
					w = not (st.es and a and a.Rarity and st.se[a.Rarity._id]) or (st.pi and ix[v.AssetCategory] ~= true)
				end
				if w then
					u[#u + 1] = {u = k, k = tonumber(a and a.Rarity and a.Rarity.Rank) or 0, e = tonumber(a and a.EarningRate) or 0}
				end
			end
		end
	end
	table.sort(u, function(x, y)
		if x.k ~= y.k then return x.k > y.k end
		return x.e > y.e
	end)
	return u, p
end

local function pm()
	local f = workspace:FindFirstChild("Plots")
	for _, c in f and f:GetChildren() or {} do
		local s = c:FindFirstChild("PlotSign")
		s = s and s:FindFirstChild("PlayerPlotSign")
		s = s and s:FindFirstChild("Frame")
		s = s and s:FindFirstChild("PlayerName")
		if s and s:IsA("TextLabel") and (s.Text:lower() == lp.Name:lower() or s.Text:lower() == lp.DisplayName:lower()) then return c end
	end
	return nil
end

local function pn()
	local c = pm()
	local t = c and c:FindFirstChild("ToUpdate")
	local a = t and t:FindFirstChild("StarterPen") or c and c:FindFirstChild("CenterPoint")
	if not a then return nil end
	local ok, r = pcall(function() return a:IsA("Model") and a:GetPivot() or a.CFrame end)
	return ok and r.Position or nil
end

local function tb()
	local p = pm()
	local b = p and p:FindFirstChild("TreadmillBottom")
	return b and b:IsA("BasePart") and b or nil
end

local function tm()
	local b = tb()
	if not b then return nil end
	for _, m in cl:GetTagged("ActiveTreadmill") do
		local ok, q = pcall(function() return m:IsA("Model") and m:GetPivot().Position or m.Position end)
		if ok and (q - b.Position).Magnitude < 15 then return m end
	end
	return nil
end

local function lt()
	local ok, a, b = pcall(rm.Treadmill.AskDoff.InvokeServer, rm.Treadmill.AskDoff)
	if not ok then return false, "Doff Failed: " .. tostring(a) end
	if not a then return false, "Doff Failed: " .. tostring(b or "Denied") end
	return true
end

st.bt = tm() and true or nil
do
	local ok, c = pcall(function() return rm.Treadmill.AssignedBeltShifted.OnClientEvent:Connect(function(a) st.bt = a end) end)
	if ok and c then st.cn[#st.cn + 1] = c end
	ok, c = pcall(function()
		return game:GetService("LogService").MessageOut:Connect(function(m)
			local r = m:match("Static treadmill entry rejected: (.-)%s*$")
			if r then st.tr = r:gsub("%f[%a]%a", string.upper) end
		end)
	end)
	if ok and c then st.cn[#st.cn + 1] = c end
end

local function mt()
	if st.bt then return true end
	st.tr = nil
	local b = tb()
	if not b then return false, "Treadmill Failed: No Treadmill" end
	local h, hu = rt()
	if not h or not hu or hu.Health <= 0 then return false, "Treadmill Failed: No Character" end
	if (b.Position - h.Position).Magnitude > 200 then return false, "Treadmill Failed: Too Far" end
	for _ = 1, 2 do
		h = rt()
		if not h then return false, "Treadmill Failed: Character Lost" end
		local ok, wy = mv(Vector3.new(b.Position.X, h.Position.Y, b.Position.Z), nil, 10)
		if not ok then return false, tostring(wy) end
		local t1 = os.clock()
		repeat task.wait(0.2) until st.bt or os.clock() - t1 > 3
		if st.bt then return true end
	end
	if st.tr == "Not Grounded" then return false, "Treadmill Failed: Not Grounded | Respawn" end
	return false, "Treadmill Failed: " .. (st.tr or "Not Mounted")
end

local function pe()
	local u, p = ow()
	if #u == 0 then return 0, "Place Skipped: Bag Empty" end
	if st.pf and #p >= st.pf then return 0, "Place Skipped: Pen Full" end
	st.pf = nil
	local a, h = pn(), rt()
	if not a then return 0, "Place Failed: No Pen" end
	if not h then return 0, "Place Failed: No Character" end
	rv()
	if (h.Position - a).Magnitude > 20 then
		for _, q in {Vector3.new(h.Position.X, a.Y + 20, h.Position.Z), Vector3.new(a.X, a.Y + 20, a.Z), a + Vector3.new(0, 3, 0)} do
			local ok, wy = mv(q, nil, 15)
			if not ok then return 0, wy end
		end
	end
	local bd, n, wy = {}, 0, nil
	for _, e in u do
		if ge.__SaeAf ~= st or not st.on then break end
		local o1, a1, b1 = pcall(es.WearEggTool, e.u)
		if not o1 or not a1 then
			wy = "Wear Failed: " .. tostring(o1 and (b1 or "Denied") or a1)
			continue
		end
		task.wait(0.15)
		local dn = false
		for x = -24, 8, 5 do
			for z = 4, 69, 5 do
				local v, fr = Vector2.new(x, z), true
				if bd[x .. "," .. z] then fr = false end
				for _, q in p do
					if fr and (q - v).Magnitude < 5 then fr = false end
				end
				if fr then
					local o2, a2, b2 = pcall(es.PlantEgg, e.u, CFrame.new(x, -0.5, z))
					if o2 and a2 then
						p[#p + 1], n, dn = v, n + 1, true
						break
					end
					wy = "Place Failed: " .. tostring(o2 and (b2 or "Denied") or a2)
					if tostring(b2):find("too many", 1, true) then
						st.pf = #p
						pcall(es.DoffEggTool, e.u)
						return n, wy
					end
					bd[x .. "," .. z] = true
				end
			end
			if dn then break end
		end
		if not dn then
			pcall(es.DoffEggTool, e.u)
			break
		end
	end
	return n, wy
end

local function rr(c)
	local a = dr[c]
	return a and a.Rarity and a.Rarity._id or ""
end

local function sc()
	local ok, s = pcall(sv.Await)
	if not ok or type(s) ~= "table" then return {}, {} end
	local p, e = {}, {}
	if st.ps and next(st.sp) then
		local q = {}
		for _, u in ipairs(s.EquippedAssets or {}) do q[u] = true end
		for k, v in pairs(s.Inventory or {}) do
			local o, i = pcall(ai.Decode, v)
			if o and type(i) == "table" and not i.IsFavorite and not i.InFuse and not q[k] and st.sp[rr(i.Category)] then p[#p + 1] = k end
		end
	end
	if st.es and next(st.se) then
		for k, v in pairs(s.EggInventory or {}) do
			if type(v) == "table" and v.Placement == nil then
				local o, r = pcall(er.Decode, v)
				if o and type(r) == "table" and st.se[rr(r.AssetCategory)] and not (st.pi and type(s.Index) == "table" and s.Index[r.AssetCategory] ~= true) then e[#e + 1] = k end
			end
		end
	end
	return p, e
end

local function sl(p, e)
	for _, z in {{p, false}, {e, true}} do
		local l, g = z[1], z[2]
		for i = 1, #l, 512 do
			local b = table.move(l, i, math.min(i + 511, #l), 1, {})
			pcall(function() rm.PetSatchel.SellSelection:FireServer({Assets = g and {} or b, Eggs = g and b or {}}) end)
		end
	end
end

local function wq()
	local l = cd()
	if #l == 0 then return "No Eggs" end
	local d, h, hu = dl(), rt()
	if d and h and hu and d < math.abs(l[1].p.X - h.Position.X) / math.max(hu.WalkSpeed, 16) + 9 then return "Waiting For Day" end
	return nil
end

local function lo(g)
	while not st.gr and ge.__SaeAf == st do task.wait(0.1) end
	while ge.__SaeAf == st and st.on and st.g == g do
		if st.sr then break end
		if (st.bx or st.rx or st.sx or st.lx or st.tx) and not cr() then
			if not st.fp then
				st.fp = true
				un()
				lg(st.rx and "Paused For Race" or st.sx and "Paused For Star" or st.lx and "Paused For Red Light" or st.tx and "Paused For T-Rex" or "Paused For Butterflies")
			end
			task.wait(1)
			continue
		end
		if st.fp then
			if st.bo then
				task.wait(0.5)
				continue
			end
			st.fp = false
			lg("Resuming Farm")
		end
		fz(false)
		if st.bt or tm() then
			local wy = not cr() and wq()
			if wy then
				lg(wy .. " | On Treadmill")
				task.wait(1)
				continue
			end
			lg("Leaving Treadmill")
			local ok, wy = lt()
			if not ok then lg(tostring(wy)) end
			task.wait(1)
			continue
		end
		if not sw() then
			lg("Waiting To Swap")
			task.wait(0.2)
			continue
		end
		qh(true)
		sm(true)
		local r = ac()
		if r then
			st.on, st.sr = false, false
			un()
			lg(r)
			warn("[Sae] Farm Stopped: " .. r)
			break
		end
		local h, hu = rt()
		if not h or not hu or hu.Health <= 0 then
			lg("Waiting For Character")
			task.wait(0.5)
			continue
		end
		if not cr() then
			local l = cd()
			if #l == 0 then
				rv()
				if fs() then
					lg("No Eggs | Going Home")
					hm(false)
					continue
				end
				if (st.pi or st.ap) and os.clock() >= st.pc then
					st.pc = os.clock() + 15
					lg("Placing Eggs")
					local n, wy = pe()
					lg(string.format("Placed %d%s", n, wy and (" | " .. wy) or ""))
				end
				if os.clock() >= st.mq then
					st.mq = os.clock() + 3
					lg("No Eggs | Mounting Treadmill")
					un()
					local ok, wy = mt()
					lg(ok and "Treadmill Mounted" or tostring(wy))
					continue
				end
				lg("No Eggs")
				task.wait(1)
				continue
			end
			local e = l[1]
			local d, de = dl()
			if not d then
				lg(tostring(de))
				task.wait(1)
				continue
			end
			if d < math.abs(e.p.X - h.Position.X) / math.max(hu.WalkSpeed, 16) + 9 then
				if fs() then
					lg("Night Coming, Going Home")
					hm(false)
				else
					if (st.pi or st.ap) and os.clock() >= st.pc then
						lg("Placing Eggs")
						local n, wy = pe()
						st.pc = os.clock() + 15
						lg(string.format("Placed %d%s", n, wy and (" | " .. wy) or ""))
					end
					if os.clock() >= st.mq then
						st.mq = os.clock() + 3
						lg("Waiting For Day | Mounting Treadmill")
						un()
						local ok, wy = mt()
						lg(ok and "Treadmill Mounted" or tostring(wy))
						continue
					end
					lg("Waiting For Day")
					task.wait(0.5)
				end
				continue
			end
			if st.pv then
				st.pv = false
				sw()
			end
			lg("Flying To " .. tostring(e.r.AssetCategory) .. " (" .. tostring(e.r.AreaId) .. ")")
			st.ct = os.clock()
			local ok, wy = go(e)
			if ok then
				lg("Taking " .. tostring(e.r.AssetCategory))
				ok, wy = tk(e)
			end
			if not ok then
				if tostring(wy):find("inventory full", 1, true) then
					lg(tostring(wy))
					task.wait(1)
					continue
				end
				if tostring(wy):find("Get closer", 1, true) then
					st.gc += 1
					lg(tostring(wy))
					if st.gc >= 2 then
						st.gc = 0
						lg("Waiting For Position Sync")
						task.wait(4)
					end
					continue
				end
				if wy == "Move Failed: Blocked" then
					st.bk[e.u] = (st.bk[e.u] or 0) + 1
					if st.bk[e.u] >= 3 then
						st.bl[e.u], st.bk[e.u] = os.clock() + 30, nil
					else
						task.wait(1)
					end
				elseif wy ~= "Stopped" and wy ~= "Move Failed: Character Lost" and wy ~= "Fly Failed: Night Coming" and not tostring(wy):find("knocked down", 1, true) then
					st.bl[e.u] = os.clock() + 30
				end
				lg(tostring(wy))
				task.wait(0.2)
				continue
			end
		end
		lg("Flying Home")
		local ok, wy = hm(true)
		if ok then
			st.pu, st.gc = nil, 0
			lg(string.format("Delivered %.1fs", st.ct and os.clock() - st.ct or 0))
			st.ct = nil
		else
			lg(tostring(wy))
			if tostring(wy):find("Get closer", 1, true) then
				st.gc += 1
				if st.gc >= 2 then
					st.gc = 0
					lg("Waiting For Position Sync")
					task.wait(4)
				end
			end
			task.wait(0.2)
		end
	end
	if not st.sr or ge.__SaeAf ~= st or st.g ~= g then return end
	st.on, st.sr = false, false
	if st.fp then
		st.fp = false
		lg("Idle")
		return
	end
	if st.bt or tm() then
		lg("Leaving Treadmill")
		local ok, wy = lt()
		if not ok then lg(tostring(wy)) end
	end
	un()
	lg("Idle")
end

local ok, c = pcall(function()
	return es.FieldClaimed:Connect(function(a)
		if st.on then fv() end
		st.n += 1
		print("[Sae] Claimed #" .. st.n .. " " .. tostring(type(a) == "table" and a.DisplayName or a))
	end)
end)
if ok and c then st.cn[#st.cn + 1] = c end

function st.Start()
	st.sr, st.pv = false, false
	if st.on then return end
	st.on, st.g, st.at = true, st.g + 1, nil
	task.spawn(lo, st.g)
end

function st.Stop(f)
	if st.on and not f then
		st.sr = true
		lg("Stopping After Trip")
		return
	end
	st.on, st.sr = false, false
	local _, hu = rt()
	local t = os.clock()
	while hu and hu.Parent and hu.FloorMaterial == Enum.Material.Air and os.clock() - t < 3 do task.wait(0.1) end
	un()
	lg("Idle")
end

local bb, bw, bq = (function()
	local ok, a, b, c = pcall(function()
		local e = rs.Controllers.Game.AdminAbuseClientController.Events.ButterflyBloom
		return require(e), require(e.Swarm), require(rs.Shared.Modules.ButterflyCatalog)
	end)
	if ok then return a, b, c end
	return nil, nil, nil
end)()

local function ba()
	if not bb then return false end
	local ok, a, e = pcall(function() return debug.getupvalue(bb.StartEvent, 1), debug.getupvalue(bb.StartEvent, 2) end)
	return ok and a == true and type(e) == "number" and e > workspace:GetServerTimeNow()
end

local bfl = (function()
	local ok, r = pcall(function() return require(rs.Shared.Flags.ButterflyFlags) end)
	return ok and type(r) == "table" and r or nil
end)()

local function bc()
	local t = workspace:GetServerTimeNow()
	local function tf(x)
		x = math.max(0, math.floor(x))
		return string.format("%02d:%02d", x // 60, x % 60)
	end
	if bb then
		local ok, a, e = pcall(function() return debug.getupvalue(bb.StartEvent, 1), debug.getupvalue(bb.StartEvent, 2) end)
		if ok and a == true and type(e) == "number" and e > t then return "Butterfly Bloom Active: " .. tf(e - t) .. " Left" end
	end
	local function fv2(k)
		local f = bfl and bfl[k]
		return type(f) == "table" and f.Value or nil
	end
	if fv2("Enabled") == false then return "Next Butterfly Bloom: Disabled" end
	local i, o = tonumber(fv2("IntervalSeconds")), tonumber(fv2("OffsetSeconds"))
	if not (i and o and i > 0) then return "Next Butterfly Bloom: Unknown" end
	return "Next Butterfly Bloom: " .. tf(o + math.ceil((t - o) / i) * i - t)
end

local function bn()
	local ok, s = pcall(sv.Await)
	local b = ok and type(s) == "table" and s.Butterflies
	if type(b) ~= "table" then return false, 0 end
	return b.NetClaimed == true, tonumber(b.TotalCaught) or 0
end

local function bv()
	for _, c in {lp.Character, lp:FindFirstChildOfClass("Backpack")} do
		for _, t in c and c:GetChildren() or {} do
			if t:IsA("Tool") and t:GetAttribute("ButterflyNet") == true then return t end
		end
	end
	return nil
end

local function bz()
	local w = workspace:FindFirstChild("World")
	local a = w and w:FindFirstChild("Areas")
	local b = a and a:FindFirstChild("ButterflyBloom")
	b = b and b:FindFirstChild("Bounds")
	return b and b:IsA("BasePart") and b or nil
end

local bs = (function()
	local ok, f = pcall(function()
		local n = require(rs.Controllers.Game.AdminAbuseClientController.Events.ButterflyBloom.Net)
		for i = 1, 40 do
			local o1, v = pcall(debug.getupvalue, n.Step, i)
			if not o1 then break end
			if type(v) == "function" and debug.info(v, "n") == "autoSwing" then
				for j = 1, 10 do
					local o2, x = pcall(debug.getupvalue, v, j)
					if not o2 then break end
					if type(x) == "number" then return function() pcall(debug.setupvalue, v, j, os.clock()) end end
				end
			end
		end
		return nil
	end)
	return ok and f or nil
end)()

local function bw2()
	local w = workspace:FindFirstChild("World")
	local a = w and w:FindFirstChild("Areas")
	local p = a and a:FindFirstChild("WallStartCollision")
	return p ~= nil and p:IsA("BasePart") and p.CanCollide
end

local function bd2()
	local o1, r = pcall(bq.EssenceRecipe)
	local o2, s = pcall(sv.Await)
	local c = o2 and type(s) == "table" and type(s.Butterflies) == "table" and s.Butterflies.Counts
	if not o1 or type(r) ~= "table" or type(c) ~= "table" then return nil, true end
	local n, an = {}, false
	for k, v in r do
		local d = (tonumber(v) or 0) - (tonumber(c[k]) or 0)
		if d > 0 then n[k], an = d, true end
	end
	return n, an
end

local function bh(p)
	if not (p and p:IsA("ProximityPrompt")) then return end
	p:InputHoldBegin()
	task.wait(p.HoldDuration + 0.15)
	p:InputHoldEnd()
end

local function bn2()
	local wd = workspace:FindFirstChild("World")
	local mk = wd and wd:FindFirstChild("Build")
	mk = mk and mk:FindFirstChild("EnchantedTreeInterior")
	mk = mk and mk:FindFirstChild("Markers")
	local en = mk and mk:FindFirstChild("EnterTrigger")
	en = en and en:FindFirstChild("EnchantedTreeEntrance")
	local ep, ex = en and en:FindFirstChildWhichIsA("ProximityPrompt"), mk and mk:FindFirstChild("ExitTrigger")
	local ns = wd and wd:FindFirstChild("Machines")
	ns = ns and ns:FindFirstChild("ButterflyStation")
	ns = ns and ns:FindFirstChild("NetStand")
	local an, np = ns and ns:FindFirstChild("Anchor"), ns and ns:FindFirstChildWhichIsA("ProximityPrompt", true)
	if not (en and en:IsA("Attachment") and ep and ex and an and np) then return nil end
	return {en = en, ep = ep, ex = ex, an = an, np = np}
end

local function fp(a, r)
	r = tostring(r)
	return r:find(":", 1, true) and r or (a .. ": " .. r)
end

local function bd(p, ck)
	local h, hu = rt()
	if not h or not hu then return false, "No Character" end
	local a = p.en.WorldPosition
	if (h.Position - a).Magnitude > 9 then
		if dl() == 0 or bw2() then return false, "Waiting For Day" end
		if st.bt or tm() then
			lt()
			task.wait(1)
		end
		st.pv = true
		if not sw() then st.pv = false return false, "Swap" end
		local o2, wy = true, nil
		local z0, z1 = cz()
		if z0 and (h.Position.Z < z0 or h.Position.Z > z1) then
			o2, wy = mv(Vector3.new(h.Position.X, h.Position.Y, math.clamp(h.Position.Z, z0, z1)), ck, 10)
			h, hu = rt()
			if o2 and not (h and hu) then o2, wy = false, "No Character" end
		end
		if o2 then
			local y = math.max(h.Position.Y, a.Y) + 50
			o2, wy = hp(Vector3.new(a.X, y, a.Z - 7), y, false, ck)
			if o2 then o2, wy = hp(Vector3.new(a.X, a.Y + 1, a.Z - 7), y, false, ck) end
		end
		fz(false)
		local _, h2 = rt()
		local t = os.clock()
		while h2 and h2.Parent and h2.FloorMaterial == Enum.Material.Air and os.clock() - t < 3 do task.wait(0.1) end
		t = os.clock()
		while o2 and os.clock() - t < 8 do
			local r = ck and ck()
			if r then o2, wy = false, r end
			task.wait(0.2)
		end
		un()
		st.pv = false
		if not o2 then return false, wy end
	end
	return true
end

local function bj(p, ck)
	local ok, s = pcall(sv.Await)
	local w = ok and type(s) == "table" and s.WispCompanion
	if type(w) ~= "table" or w.Unlocked ~= true then return false, "Wisp Locked" end
	if lp:GetAttribute("InEnchantedTree") == true then return true end
	local o2, wy = bd(p, ck)
	if not o2 then return false, wy end
	bh(p.ep)
	local t = os.clock()
	repeat task.wait(0.2) until lp:GetAttribute("InEnchantedTree") == true or os.clock() - t > 6
	if lp:GetAttribute("InEnchantedTree") ~= true then return false, "Not Entered" end
	task.wait(0.5)
	return true
end

local function be(p, ck)
	local h = rt()
	if h then mv(Vector3.new(p.ex.Position.X, h.Position.Y, p.ex.Position.Z), function() if lp:GetAttribute("InEnchantedTree") ~= true then return "Left" end return ck and ck() end, 10) end
	local t = os.clock()
	repeat task.wait(0.2) until lp:GetAttribute("InEnchantedTree") ~= true or os.clock() - t > 5
	fz(false)
	return lp:GetAttribute("InEnchantedTree") ~= true
end

local function bk()
	local p = bn2()
	if not p then return false, "Net Failed: No Tree" end
	local function ck() if st.on or not st.bf then return "Stopped" end return nil end
	st.bo = true
	local ok, r = bj(p, ck)
	if not ok then st.bo = false return false, fp("Net Failed", r) end
	local h = rt()
	if not h then st.bo = false return false, "Net Failed: No Character" end
	local o2, wy = mv(Vector3.new(p.an.Position.X - 5, h.Position.Y, p.an.Position.Z), ck, 10)
	if not o2 then st.bo = false return false, fp("Net Failed", wy) end
	task.wait(0.3)
	bh(p.np)
	local t = os.clock()
	repeat task.wait(0.2) until bn() or os.clock() - t > 5
	local got = bn()
	be(p, ck)
	st.bo = false
	return got, not got and "Net Failed: Not Claimed" or nil
end

local function bu()
	if st.on then return false, "Teleport Failed: Farm Running" end
	if st.bo then return false, "Teleport Failed: Busy" end
	local p = bn2()
	if not p then return false, "Teleport Failed: No Tree" end
	local function ck() if st.on then return "Stopped" end return nil end
	st.bo = true
	local ok, r = bj(p, ck)
	if not ok then st.bo = false return false, fp("Teleport Failed", r) end
	local h = rt()
	if not h then st.bo = false return false, "Teleport Failed: No Character" end
	local o2, wy = mv(Vector3.new(p.an.Position.X - 5, h.Position.Y, p.an.Position.Z), ck, 10)
	fz(false)
	st.bo = false
	if not o2 then return false, fp("Teleport Failed", wy) end
	return true
end

local wqd = (function()
	local ok, r = pcall(function() return require(rs.Data.WispQuests) end)
	return ok and type(r) == "table" and r or nil
end)()

local function ws()
	local o, s = pcall(sv.Await)
	local w = o and type(s) == "table" and s.WispCompanion
	return type(w) == "table" and w or nil
end

local function wu()
	local w = ws()
	return w ~= nil and w.Unlocked == true
end

local function fi(r, ...)
	local a = table.pack(pcall(r.InvokeServer, r, ...))
	if a[1] and a[2] then return true end
	return false, tostring(a[1] and (a[3] or "Denied") or a[2])
end

local function wr(a, b)
	return fi(rm.WispCompanion.Request, a, b)
end

local function wa(id)
	local ok, r = pcall(function() return require(rs.Data.Areas) end)
	local d = ok and type(r) == "table" and (r.Directory or r)[id]
	local o = {}
	for _, x in type(d) == "table" and d.DropTable or {} do
		if type(x) == "table" and type(x[1]) == "string" then o[x[1]] = true end
	end
	return o
end

local function wp(id)
	local o, s = pcall(sv.Await)
	if not o or type(s) ~= "table" then return nil end
	local c, q, g = wa(id), {}, {}
	for _, u in ipairs(s.EquippedAssets or {}) do q[u] = true end
	for k, v in pairs(s.Inventory or {}) do
		local o2, i = pcall(ai.Decode, v)
		if o2 and type(i) == "table" and c[i.Category] and not i.IsFavorite and not i.InFuse and not i.CreatorTemporary and not q[k] then
			g[i.Category] = g[i.Category] or {}
			table.insert(g[i.Category], k)
			if #g[i.Category] >= 3 then return g[i.Category] end
		end
	end
	return nil
end

local function wz(l)
	local m = workspace:FindFirstChild("World")
	m = m and m:FindFirstChild("Machines")
	m = m and m:FindFirstChild("FuseMachine")
	m = m and m:FindFirstChild("Machine")
	if not (m and m:IsA("BasePart")) then return false, "Fuse Failed: No Machine" end
	local h = rt()
	if not h then return false, "Fuse Failed: No Character" end
	if st.bt or tm() then
		lt()
		task.wait(1)
		h = rt()
		if not h then return false, "Fuse Failed: No Character" end
	end
	local d = Vector3.new(h.Position.X - m.Position.X, 0, h.Position.Z - m.Position.Z)
	if d.Magnitude > 6 then
		st.bo = true
		local ok, wy = mv(Vector3.new(m.Position.X, h.Position.Y, m.Position.Z) + d.Unit * 5, nil, 15)
		st.bo = false
		fz(false)
		if not ok then return false, fp("Fuse Failed", wy) end
	end
	local o, s = pcall(sv.Await)
	if not o or type(s) ~= "table" then return false, "Fuse Failed: No Save" end
	if s.FusionInfoAcknowledged == false then fi(rm.Fusery.ConfirmBriefing) end
	if s.FusionEggReward then fi(rm.Fusery.FinishReveal) end
	for _, u in table.clone(type(s.FusionSlots) == "table" and s.FusionSlots or {}) do fi(rm.Fusery.EjectPet, u) end
	for _, u in l do
		local ok, wy = fi(rm.Fusery.LoadPet, u, false)
		if not ok then return false, "Fuse Failed: " .. wy end
		task.wait(0.3)
	end
	local ok, wy = fi(rm.Fusery.BeginFuse)
	if not ok then return false, "Fuse Failed: " .. wy end
	task.wait(0.6)
	ok, wy = fi(rm.Fusery.FinishReveal)
	if not ok then return false, "Fuse Reveal Failed: " .. wy end
	return true
end

local function we()
	st.wf = nil
	if not st.wo then return end
	st.wo = false
	if st.on then st.Stop() end
end

local function wt()
	local p, z = bn2(), workspace:FindFirstChild("World")
	z = z and z:FindFirstChild("Build")
	z = z and z:FindFirstChild("EnchantedForestZone")
	local a = z and z:FindFirstChild("Zone13Props")
	a = a and a:FindFirstChild("EnchantedTree")
	a = a and a:FindFirstChild("WispAnchor")
	local pr = a and a:FindFirstChild("WispTreePrompt")
	if not (p and pr) then return "Wisp Return Failed: No Tree" end
	local function ck() if st.on or not st.bf then return "Stopped" end return nil end
	st.bo = true
	local ok, wy = bd(p, ck)
	if ok then
		bh(pr)
		local t = os.clock()
		repeat task.wait(0.2) until wu() or os.clock() - t > 8
		ok, wy = wu(), "Not Unlocked"
	end
	st.bo = false
	return ok and "Wisp Unlocked" or fp("Wisp Return Failed", wy)
end

local function wd()
	local w = ws()
	if not w or not wqd then return "Wisp Failed: No State" end
	if not w.Accepted then
		local ok, m = wr("Accept")
		return ok and "Wisp Accepted" or "Wisp Accept Failed: " .. tostring(m)
	end
	local q = wqd.List[w.Stage]
	if q and not w.Claimed[q.Id] and (w.Progress[q.Id] or 0) >= q.Target then
		local ok, m = wr("Claim", q.Id)
		return ok and "Wisp Claimed | " .. q.Title or "Wisp Claim Failed: " .. tostring(m)
	end
	if q and q.Event == "EggSecured" then
		st.wf = q.Match.AreaId and {a = q.Match.AreaId} or {r = q.Match.Rarity}
		if not st.on then
			st.wo = true
			st.Start()
		end
		return string.format("Wisp Quest | %s %d/%d", q.Title, w.Progress[q.Id] or 0, q.Target)
	end
	if q and q.Event == "PetFused" then
		local l = wp(q.Match.AreaId)
		if not l then
			st.wf = {a = q.Match.AreaId}
			if not st.on then
				st.wo = true
				st.Start()
			end
			return "Wisp Quest | " .. q.Title .. " | Waiting For 3 Same Pets"
		end
		we()
		if st.on then return "Wisp | Waiting For Farm" end
		local ok, m = wz(l)
		return ok and "Wisp Fused" or tostring(m)
	end
	we()
	if st.on then return "Wisp | Waiting For Farm" end
	if q then return "Wisp Quest | " .. q.Title .. " | Not Automated" end
	if not w.Returning then
		local ok, m = wr("BeginReturn")
		return ok and "Wisp Returning" or "Wisp Return Failed: " .. tostring(m)
	end
	return wt()
end

local rcm = (function()
	local ok, r = pcall(function() return require(lp.PlayerScripts.PlayerModule):GetControls() end)
	return ok and type(r) == "table" and r or nil
end)()

local rpa = (function()
	local ok, r = pcall(function() return require(rs.Data.RacePowerUps).Attributes end)
	return ok and type(r) == "table" and r or nil
end)()

local function rk2()
	local id = lp:GetAttribute("RaceId")
	if type(id) ~= "string" then return nil end
	for _, t in cl:GetTagged("RaceTrack") do
		if t.Name == id then return t end
	end
	return nil
end

local function rp3(t)
	local a = t:FindFirstChild("AttachmentTrack")
	local o = {}
	for i = 1, a and #a:GetChildren() or 0 do
		local x = a:FindFirstChild(tostring(i))
		if not (x and x:IsA("Attachment")) then return nil end
		o[i] = x.WorldPosition
	end
	return #o >= 3 and o or nil
end

local function rn(p, pos, k, w)
	local n, bi, bd = #p, k, math.huge
	for j = 0, w do
		local i = (k + j - 1) % n + 1
		local d = (p[i] - pos).Magnitude
		if d < bd then bi, bd = i, d end
	end
	return bi, bd
end

local function rv3(p, k, hr, hl, al)
	local n, pos, sp = #p, hr.Position, hr.AssemblyLinearVelocity.Magnitude
	local function at(la)
		local i, acc = k, 0
		while acc < la do
			local j = i % n + 1
			acc += (p[j] - p[i]).Magnitude
			i = j
			if i == k then break end
		end
		return p[i]
	end
	local up, lv, rv = hr.CFrame.UpVector, hr.CFrame.LookVector, hr.CFrame.RightVector
	local function fl(v)
		v -= up * v:Dot(up)
		return v.Magnitude > 0.1 and v.Unit or nil
	end
	local a = at(20 + sp * 0.2)
	local fw = fl(lv) or lv
	local bz
	for _, z in hl or {} do
		local rl2 = z[1] - pos
		rl2 -= up * rl2:Dot(up)
		local al = rl2:Dot(fw)
		if al > -2 and al < 40 + sp * 1.2 then
			local lt2, cl = rl2:Dot(rv), z[2] + 4
			if math.abs(lt2) < cl and (not bz or al < bz[1]) then bz = {al, z[1], cl} end
		end
	end
	if bz then
		local s1, s2 = bz[2] + rv * (bz[3] + 1), bz[2] - rv * (bz[3] + 1)
		a = (s1 - a).Magnitude <= (s2 - a).Magnitude and s1 or s2
	else
		local bt3
		for _, z in al or {} do
			local rl3 = z[1] - pos
			local hy = rl3:Dot(up)
			rl3 -= up * hy
			local ag = rl3:Dot(fw)
			if ag > 8 and ag < 40 + sp * 0.8 and math.abs(hy) < 20 and math.abs(rl3:Dot(rv)) < z[2] and (not bt3 or ag < bt3[1]) then bt3 = {ag, z[1]} end
		end
		if bt3 then a = bt3[2] end
	end
	local d = fl(a - pos)
	if not d then return Vector3.new(0, 0, -1) end
	local x = d:Dot(rv)
	if d:Dot(lv) < 0 then x = x >= 0 and 1 or -1 end
	local f, z = fl(at(50 + sp * 0.5) - pos), -1
	local c = f and f:Dot(lv) or 1
	if c < 0.5 and sp > 60 then z = 0.6 elseif c < 0.8 and sp > 85 then z = 0 end
	return Vector3.new(math.clamp(x * 2.5, -1, 1), 0, z), bz ~= nil and bz[1] > 4 and bz[1] < 45
end

local function rg2(on)
	if not rcm then return end
	if on then
		rcm.GetMoveVector = function() return st.rmv or Vector3.zero end
	else
		rcm.GetMoveVector = nil
	end
end

local function ru2(hr)
	if not rpa then return end
	local now = workspace:GetServerTimeNow()
	local it, re, ef, ee = lp:GetAttribute(rpa.Item), lp:GetAttribute(rpa.RollEndsAt), lp:GetAttribute(rpa.Effect), lp:GetAttribute(rpa.EffectEndsAt)
	if type(it) ~= "string" or (type(re) == "number" and now < re) or (type(ef) == "string" and type(ee) == "number" and now < ee) then return end
	if it == "Shield" and os.clock() > st.rsh then return end
	local up, f = hr.CFrame.UpVector, hr.CFrame.LookVector
	f -= up * f:Dot(up)
	pcall(function() rm.MountRace.PowerUp:FireServer("Use", hr.Position, f.Magnitude > 0.01 and f.Unit or hr.CFrame.LookVector) end)
	lg("Race | Used " .. it)
end

local rrs, rre = (function()
	local ok, a, b = pcall(function()
		return require(rs.Shared.Util.RaceRallySchedule), require(rs.Shared.Util.RaceRallyEligibility)
	end)
	if ok then return a, b end
	return nil, nil
end)()

local function rj2()
	local je = workspace:GetAttribute("RaceRallyJoinEndsAt")
	if type(je) ~= "number" or je - workspace:GetServerTimeNow() < 1.5 then return false end
	local w = workspace:FindFirstChild("World")
	local pt = w and w:FindFirstChild("RaceRallyPortal")
	if not (pt and pt:FindFirstChild("Hitbox")) then return false end
	local ok, sv2 = pcall(sv.Await)
	local sp4 = ok and type(sv2) == "table" and sv2.SpeedPower
	if rre and type(rre.IsEligible) == "function" then
		local o2, e = pcall(rre.IsEligible, sp4)
		if o2 and e == false then return false end
	end
	return true
end

local function rj3()
	local w = workspace:FindFirstChild("World")
	local pt = w and w:FindFirstChild("RaceRallyPortal")
	local hb = pt and pt:FindFirstChild("Hitbox")
	local h = rt()
	if not (hb and hb:IsA("BasePart") and h) then return false end
	if st.bt or tm() then
		lt()
		task.wait(1)
		h = rt()
		if not h then return false end
	end
	local function ck()
		local je = workspace:GetAttribute("RaceRallyJoinEndsAt")
		if type(je) ~= "number" or je - workspace:GetServerTimeNow() < 0.5 then return "Move Failed: Join Closed" end
		return nil
	end
	local function fy(q, to)
		local ok, wy = mv(q, ck, to, st.fm)
		if not ok then lg("Race | " .. tostring(wy)) end
		return ok
	end
	local z0, z1 = cz()
	local tg = hb.Position
	st.bo = true
	if z0 then
		local hz = math.clamp(h.Position.Z, z0, z1)
		if hz ~= h.Position.Z and not fy(Vector3.new(h.Position.X, h.Position.Y, hz), 10) then st.bo = false return false end
	end
	h = rt()
	if not h then st.bo = false return false end
	local ar2 = w:FindFirstChild("Areas")
	local wl = ar2 and ar2:FindFirstChild("WallStartCollision")
	if wl and wl:IsA("BasePart") and wl.CanCollide then
		local lk = wl.CFrame.LookVector
		if (h.Position - wl.Position):Dot(lk) * (tg - wl.Position):Dot(lk) < 0 then
			lg("Race | Waiting For Wall")
			repeat task.wait(0.2) until not wl.CanCollide or ck()
			local r = ck()
			if r then lg("Race | " .. r) st.bo = false return false end
			h = rt()
			if not h then st.bo = false return false end
		end
	end
	local a, b = Vector3.new(h.Position.X, 0, h.Position.Z), Vector3.new(tg.X, 0, tg.Z)
	local y, dh = math.max(h.Position.Y, tg.Y) + 50, (b - a).Magnitude
	local u = dh > 0.1 and (b - a).Unit or Vector3.zero
	for _, p in dh > 200 and {a + u * 100, b - u * 100} or {a + u * dh * 0.5} do
		local hr, hu = rt()
		local q = Vector3.new(p.X, y, p.Z)
		if not fy(q, hr and hu and (q - hr.Position).Magnitude / math.max(hu.WalkSpeed * st.fm, 16) + 10 or 30) then st.bo = false return false end
	end
	fy(tg, 10)
	st.bo = false
	h = rt()
	if not h then return false end
	pcall(function()
		firetouchinterest(h, hb, 0)
		task.wait(0.1)
		firetouchinterest(h, hb, 1)
	end)
	local t1 = os.clock()
	repeat task.wait(0.1) until type(lp:GetAttribute("RaceId")) == "string" or os.clock() - t1 > 5
	return type(lp:GetAttribute("RaceId")) == "string"
end

local function rs3()
	local now = workspace:GetServerTimeNow()
	local function tf(x)
		x = math.max(0, math.floor(x))
		return string.format("%02d:%02d", x // 60, x % 60)
	end
	if type(lp:GetAttribute("RaceId")) == "string" then
		local fp2 = lp:GetAttribute("RaceFinishPlace")
		if type(fp2) == "number" then return "Race Finished | Place " .. fp2 end
		return string.format("Racing | Lap %s | Place %s", tostring(lp:GetAttribute("RaceLap") or "-"), tostring(lp:GetAttribute("RacePlace") or "-"))
	end
	local je = workspace:GetAttribute("RaceRallyJoinEndsAt")
	if type(je) == "number" and je > now then return "Race Rally Open: " .. tf(je - now) .. " Left" end
	if workspace:GetAttribute("RaceRallyRunning") == true then return "Race Rally Running" end
	if rrs and type(rrs.IsScheduled) == "function" then
		local ok, on = pcall(rrs.IsScheduled)
		if ok and on then
			local o2, a = pcall(rrs.NextOpening, now)
			if o2 and type(a) == "number" then return "Next Race Rally: " .. tf(a - now) end
		end
	end
	return "Race Rally: Off"
end

local hs2 = game:GetService("HttpService")

local function rmc(hr)
	if typeof(filtergc) ~= "function" or not hr then return nil end
	local ok, l = pcall(filtergc, "table", {Keys = {"LastJumpAt", "IgnoreGroundUntil", "TravelDirection"}}, false)
	if not ok or type(l) ~= "table" then return nil end
	for _, t in l do
		local rg3 = type(t) == "table" and rawget(t, "Rig")
		if type(rg3) == "table" and rawget(rg3, "Root") == hr then
			local mt = getmetatable(t)
			local ix = type(mt) == "table" and rawget(mt, "__index")
			local jf = rawget(t, "Jump") or (type(mt) == "table" and rawget(mt, "Jump")) or (type(ix) == "table" and rawget(ix, "Jump"))
			if type(jf) == "function" then return t, jf end
		end
	end
	return nil
end

local function rl(g)
	local p, tr, k, nu, lm = nil, nil, nil, 0, nil
	local mc, mj, nj = nil, nil, 0
	local hz, er, sr, dr2, sp3, tsp = {}, 5.5, 9, 9, {}, nil
	local hl2, lsp, lft = nil, {}, nil
	pcall(function()
		local d = hs2:JSONDecode(readfile("SaeRaceSpots.json"))
		if type(d) == "table" then lsp = d end
	end)
	local function lsv()
		pcall(function() writefile("SaeRaceSpots.json", hs2:JSONEncode(lsp)) end)
	end
	local function lad(q)
		local nm = tr and tr.Name or "?"
		lsp[nm] = lsp[nm] or {}
		for _, v in lsp[nm] do
			if (Vector3.new(v[1], v[2], v[3]) - q).Magnitude < 12 then return end
		end
		table.insert(lsp[nm], {math.floor(q.X), math.floor(q.Y), math.floor(q.Z)})
		lsv()
		lg(string.format("Race | Learned Egg Spot %d,%d,%d", q.X, q.Y, q.Z))
	end
	pcall(function()
		local tu = require(rs.Data.RacePowerUps).Tuning
		er, sr, dr2 = tonumber(tu.EggRadius) or 5.5, tonumber(tu.SpikeRadius) or 9, tonumber(tu.DrillaRadius) or 9
	end)
	local oc, cc = pcall(function()
		return rm.MountRace.PowerUpMoment.OnClientEvent:Connect(function(kd2, a, b, c, _, e)
			if kd2 == "Egg" and a ~= nil and typeof(c) == "CFrame" then
				hz[a] = c.Position
				local h = rt()
				if h and b ~= lp and (c.Position - h.Position).Magnitude < 45 then st.rsh, nu = os.clock() + 1.5, 0 end
			elseif (kd2 == "EggEnd" or kd2 == "Clear") and a ~= nil then
				hz[a] = nil
			elseif ((kd2 == "PodLock" or kd2 == "DrillaWarn") and b == lp) or (kd2 == "Drilla" and e == lp) then
				st.rsh, nu = os.clock() + 2, 0
			elseif kd2 == "Hit" and a == lp then
				local h = rt()
				local nh = {}
				if h and b == "Egg" then
					local bq, bd3 = nil, 35
					for _, v in hz do
						local d = (v - h.Position).Magnitude
						if d < bd3 then bq, bd3 = v, d end
					end
					if bq then lad(bq) end
				end
				if h then
					for _, z in hl2() do
						local d = (z[1] - h.Position).Magnitude
						if d < 120 then nh[#nh + 1] = string.format("%.0f@%.0f", z[2], d) end
					end
				end
				lg(string.format("Race | Hit By %s at %s | Near %s", tostring(b), h and string.format("%d,%d,%d", h.Position.X, h.Position.Y, h.Position.Z) or "?", #nh > 0 and table.concat(nh, ",") or "None"))
			end
		end)
	end)
	if oc and cc then st.cn[#st.cn + 1] = cc end
	local bxs, bps, tsb = {}, {}, nil
	local function al2()
		if tsb ~= tr then
			tsb, bxs, bps = tr, {}, {}
			for _, x in cl:GetTagged("RacePowerUpSpawn") do
				local pd = tr and x:IsDescendantOf(tr) and x:FindFirstChild("Pad")
				if pd and pd:IsA("BasePart") then bxs[#bxs + 1] = {x, pd} end
			end
			for _, x in cl:GetTagged("RaceBoostPad") do
				local pd = tr and x:IsDescendantOf(tr) and x:FindFirstChild("Pad")
				if pd and pd:IsA("BasePart") then bps[#bps + 1] = pd end
			end
		end
		local o, now = {}, workspace:GetServerTimeNow()
		for _, pd in bps do o[#o + 1] = {pd.Position, 40} end
		local it = rpa and lp:GetAttribute(rpa.Item)
		if type(it) ~= "string" then
			for _, b in bxs do
				local ra4 = rpa and b[1]:GetAttribute(rpa.BoxReadyAt)
				if type(ra4) ~= "number" or ra4 <= now then o[#o + 1] = {b[2].Position, 20} end
			end
		end
		return o
	end
	hl2 = function()
		local o = {}
		for _, v in hz do o[#o + 1] = {v, er} end
		local fx = workspace:FindFirstChild("RacePowerUpFX")
		for _, x in fx and fx:GetChildren() or {} do
			local r2 = (x.Name == "Spike" and sr) or ((x.Name == "Warning" or x.Name == "Drilla") and dr2) or (x.Name == "Splat" and er) or nil
			if r2 and x:IsA("PVInstance") then
				local ok, pv = pcall(function() return x:GetPivot().Position end)
				if ok then o[#o + 1] = {pv, r2} end
			end
		end
		if tsp ~= tr then
			tsp, sp3 = tr, {}
			for _, x in cl:GetTagged("RaceSlowPad") do
				if tr and x:IsA("BasePart") and x:IsDescendantOf(tr) then sp3[#sp3 + 1] = {x.Position, math.max(x.Size.X, x.Size.Z) / 2} end
			end
		end
		for _, v in sp3 do o[#o + 1] = v end
		for _, v in tr and lsp[tr.Name] or {} do o[#o + 1] = {Vector3.new(v[1], v[2], v[3]), er + 2} end
		local cm = workspace.CurrentCamera
		for _, x in cm and cm:GetChildren() or {} do
			if x.Name == "KrakenMark" and x:IsA("BasePart") then o[#o + 1] = {x.Position, x.Size.Y / 2} end
		end
		return o
	end
	local function l2(m)
		if m == lm then return end
		lm = m
		lg(m)
	end
	while ge.__SaeAf == st and st.ra and st.rg == g do
		local t, hr = rk2(), rt()
		st.rx = t ~= nil
		local fin = type(lp:GetAttribute("RaceFinishTime")) == "number"
		local ph, go = t and t:GetAttribute("RacePhase"), t and t:GetAttribute("RaceGoAt")
		if t and hr and not fin and ph == "Racing" and (type(go) ~= "number" or workspace:GetServerTimeNow() >= go) then
			if tr ~= t then tr, p, k = t, rp3(t), nil end
			if p then
				local bd
				if k then k, bd = rn(p, hr.Position, k, 12) end
				if not k or bd > 80 then k = rn(p, hr.Position, 1, #p - 1) end
				local jp2
				st.rmv, jp2 = rv3(p, k, hr, hl2(), al2())
				if jp2 and os.clock() >= nj then
					nj = os.clock() + 0.4
					if not mc or rawget(rawget(mc, "Rig") or {}, "Root") ~= hr then mc, mj = rmc(hr) end
					if mc and mj then
						local o4 = pcall(mj, mc)
						if o4 then lg("Race | Jumped Hazard") end
					end
				end
				if not st.rv then
					st.rv = true
					rg2(true)
					l2("Racing")
				end
				if os.clock() >= nu then
					nu = os.clock() + 0.5
					ru2(hr)
				end
			else
				l2("Race Failed: No Track Path")
			end
		else
			if st.rv then
				st.rv, st.rmv = false, nil
				rg2(false)
			end
			if t and fin then
				l2("Race Finished | Place " .. tostring(lp:GetAttribute("RaceFinishPlace")))
				local ft = lp:GetAttribute("RaceFinishTime")
				if lft ~= ft then
					lft = ft
					task.wait(1.5)
					local ok3 = pcall(function() rm.MountRace.AskLeave:FireServer() end)
					l2(ok3 and "Race | Returning Home" or "Race | Leave Failed")
				end
			elseif t then
				l2("Race | " .. tostring(ph))
			elseif rj2() then
				st.rx = true
				if cr() or (st.on and not st.fp) or st.bo then
					l2("Race | Waiting To Join Rally")
				else
					l2("Race | Joining Rally")
					l2(rj3() and "Race | Joined Rally" or "Race | Join Failed")
				end
			else
				l2("Race | Waiting For Race")
			end
		end
		ru.Heartbeat:Wait()
	end
	if oc and cc then pcall(function() cc:Disconnect() end) end
	st.rx, st.rmv = false, nil
	if st.rv and ge.__SaeAf == st then rg2(false) end
	st.rv = false
end

local function sb()
	local f = workspace:FindFirstChild("ShootingStarClient")
	local p = f and f:FindFirstChild("CatchPrompt", true)
	return p and p:IsA("ProximityPrompt") and p.Parent and p.Parent:IsA("BasePart") and p or nil
end

local function sk(p, ck)
	local h, hu = rt()
	if not h or not hu then return false, "No Character" end
	local z0, z1 = cz()
	if z0 and (h.Position.Z < z0 or h.Position.Z > z1) then
		local ok, wy = mv(Vector3.new(h.Position.X, h.Position.Y, math.clamp(h.Position.Z, z0, z1)), ck, 10)
		if not ok then return false, wy end
		h, hu = rt()
		if not h or not hu then return false, "No Character" end
	end
	local q = p.Parent.Position
	if (q - h.Position).Magnitude > 60 then
		local y = math.max(h.Position.Y, q.Y) + 50
		local ok, wy = mv(Vector3.new(h.Position.X, y, h.Position.Z), ck, 5, st.fm)
		if not ok then return false, wy end
		local a = Vector3.new(q.X, y, z0 and math.clamp(q.Z, z0, z1) or q.Z)
		ok, wy = mv(a, ck, (a - h.Position).Magnitude / math.max(hu.WalkSpeed * st.fm, 16) + 10, st.fm)
		if not ok then return false, wy end
	end
	local t = os.clock()
	while os.clock() - t < 25 do
		if not p.Parent then return false, "Star Gone" end
		local hr = rt()
		if not hr then return false, "No Character" end
		if (p.Parent.Position - hr.Position).Magnitude <= 6 then return true end
		local ok, wy = mv(p.Parent.Position + Vector3.new(0, 2, 0), function()
			local r = ck and ck()
			if r then return r end
			local h2 = rt()
			if not p.Parent then return "Star Gone" end
			if h2 and (p.Parent.Position - h2.Position).Magnitude <= 6 then return "Near" end
			return nil
		end, 2, st.fm)
		if not ok and wy ~= "Near" and wy ~= "Move Failed: Timeout" then return false, wy end
	end
	return false, "Chase Timeout"
end

local function sh(p)
	local hr = rt()
	local cn = ru.Heartbeat:Connect(function()
		local h = rt()
		local _, hu = rt()
		if not (h and hu and p.Parent) then return end
		local d = p.Parent.Position + Vector3.new(0, 2, 0) - h.Position
		h.AssemblyLinearVelocity = d.Magnitude > 2 and d.Unit * math.min(hu.WalkSpeed * st.fm, d.Magnitude * 10) or Vector3.zero
	end)
	st.cn[#st.cn + 1] = cn
	local t = os.clock()
	while p.Parent and not p.Enabled and os.clock() - t < 6 do task.wait(0.1) end
	if not p.Parent then cn:Disconnect() return false, "Star Gone" end
	if not p.Enabled then cn:Disconnect() return false, "Not Noticed" end
	local n0 = st.sc3
	pcall(function() p:InputHoldBegin() end)
	task.wait(p.HoldDuration + 0.25)
	pcall(function() p:InputHoldEnd() end)
	t = os.clock()
	repeat task.wait(0.1) until st.sc3 > n0 or os.clock() - t > 4
	cn:Disconnect()
	if hr and hr.Parent then hr.AssemblyLinearVelocity = Vector3.zero end
	return st.sc3 > n0, "Not Claimed"
end

local function sq2(g)
	local lm
	local function l2(m)
		if m == lm then return end
		lm = m
		lg(m)
	end
	local ok0, c0 = pcall(function() return rm.ShootingStar.Claimed.OnClientEvent:Connect(function() st.sc3 += 1 end) end)
	if ok0 and c0 then st.cn[#st.cn + 1] = c0 end
	local function ck() if not st.ss or st.sg ~= g or ge.__SaeAf ~= st or st.rx then return "Stopped" end return nil end
	while ge.__SaeAf == st and st.ss and st.sg == g do
		local p = sb()
		st.sx = p ~= nil and not st.rx
		if not st.sx then
			l2(p and "Star | Waiting For Race" or "Star | Waiting For Star")
			task.wait(1)
			continue
		end
		if cr() or (st.on and not st.fp) or (st.bo and not st.sb) then
			l2("Star | Waiting For Control")
			task.wait(0.5)
			continue
		end
		if dl() == 0 or bw2() then
			l2("Star | Waiting For Day")
			task.wait(0.5)
			continue
		end
		if st.bt or tm() then
			lt()
			task.wait(1)
		end
		st.bo, st.sb, st.pv = true, true, true
		if not sw() then
			st.bo, st.sb, st.pv = false, false, false
			l2("Star | Waiting To Swap")
			task.wait(0.5)
			continue
		end
		l2("Star | Flying To Star")
		local ok, wy = sk(p, ck)
		if ok then
			l2("Star | Catching")
			ok, wy = sh(p)
		end
		l2(ok and "Star Caught" or fp("Star Failed", wy))
		fz(false)
		if fs() then hm(false) end
		local _, h2 = rt()
		local t = os.clock()
		while h2 and h2.Parent and h2.FloorMaterial == Enum.Material.Air and os.clock() - t < 3 do task.wait(0.1) end
		un()
		st.bo, st.sb, st.pv = false, false, false
		task.wait(ok and 2 or 1)
	end
	st.sx = false
	if st.sb then
		un()
		st.bo, st.sb, st.pv = false, false, false
	end
end

local function gl()
	local v = workspace:GetAttribute("RLGL_Light")
	return type(v) == "string" and v or "Rise"
end

local function ge2()
	return workspace:GetAttribute("Event_RedLightGreenLight") == true and typeof(workspace:GetAttribute("RLGL_EggPosition")) == "Vector3"
end

local function gr2(ep)
	local p = workspace:GetAttribute(ep)
	if typeof(p) ~= "Vector3" then return nil end
	local ok, s = pcall(es.ReadFieldEggs)
	local b, bd = nil, 25
	for _, r in ok and type(s) == "table" and s.Records or {} do
		if typeof(r.BoundsCFrame) == "CFrame" then
			local d = (r.BoundsCFrame.Position - p).Magnitude
			if d < bd then b, bd = r, d end
		end
	end
	return b
end

local function gm(tg, sp, ck, to, gt, aj)
	local t0, dn, wy = os.clock(), nil, nil
	local cn = ru.PreSimulation:Connect(function(d)
		if dn ~= nil then return end
		local hr, hm = rt()
		if ge.__SaeAf ~= st then dn, wy = false, "Stopped" return end
		if not hr or not hm or hm.Health <= 0 then dn, wy = false, "Character Lost" return end
		fz(hm.FloorMaterial == Enum.Material.Air)
		local r = ck and ck()
		if r then dn, wy = false, r return end
		if os.clock() - t0 > to then dn, wy = false, "Timeout" return end
		local g = Vector3.new(0, workspace.Gravity * d * 0.5, 0)
		hr.AssemblyAngularVelocity = Vector3.zero
		if gt and not gt() then
			hr.AssemblyLinearVelocity = g
			return
		end
		local a2 = aj and aj(hr.Position, tg)
		local v = (a2 or tg) - hr.Position
		local m = v.Magnitude
		if m <= 1 and not a2 then
			hr.AssemblyLinearVelocity = g
			dn = true
			return
		end
		hr.AssemblyLinearVelocity = v.Unit * math.min(sp(), m / math.max(d, 1 / 240)) + g
	end)
	st.cn[#st.cn + 1] = cn
	while dn == nil do ru.Heartbeat:Wait() end
	cn:Disconnect()
	return dn, wy
end

local function gb()
	local ok, g = pcall(function() return require(rs.Data.Gears).Directory end)
	for _, c in {lp.Character, lp:FindFirstChildOfClass("Backpack")} do
		for _, t in c and c:GetChildren() or {} do
			local n = t:IsA("Tool") and t.Name:gsub("%s*%b[]$", "")
			if n and ok and type(g) == "table" and type(g[n]) == "table" and g[n].BatControllerData then return t end
		end
	end
	return nil
end

local function gh(p, gt)
	local hr, hu = rt()
	local tr = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
	if not (hr and tr) then return false, "No Target" end
	if (tr.Position - hr.Position).Magnitude > 14 or (gt and not gt()) then return false, "Not Ready" end
	local t = gb()
	if not t then return false, "No Bat" end
	if t.Parent ~= lp.Character and hu then
		pcall(function() hu:EquipTool(t) end)
		task.wait(0.1)
	end
	pcall(function() t:Activate() end)
	return true
end

local function gq(g, c)
	local lm, nb = nil, 0
	local function l2(m)
		if m == lm then return end
		lm = m
		lg(m)
	end
	local function ck()
		if not c.on(g) or ge.__SaeAf ~= st or st.rx or not c.ev() then return "Stopped" end
		return nil
	end
	local function gm2(a, sp2, ck3, to2)
		return gm(a, sp2, ck3, to2, c.gt, c.aj)
	end
	local function own(on)
		if on then
			st.bo, st[c.fb], st.pv = true, true, true
			return sw()
		end
		local _, hu = rt()
		if hu then pcall(function() hu:UnequipTools() end) end
		fz(false)
		local t = os.clock()
		while hu and hu.Parent and hu.FloorMaterial == Enum.Material.Air and os.clock() - t < 3 do task.wait(0.1) end
		un()
		st.bo, st[c.fb], st.pv = false, false, false
		return true
	end
	while ge.__SaeAf == st and c.on(g) do
		st[c.fx] = c.ev() and not st.rx
		if st[c.fx] and c.pre then c.pre() end
		if not st[c.fx] then
			if st[c.fb] then own(false) end
			l2(c.n .. " | Waiting For Event")
			task.wait(1)
			continue
		end
		local lv0 = c.lv and lp:GetAttribute(c.lv)
		if type(lv0) == "number" and lv0 <= 0 then
			if st[c.fb] then own(false) end
			l2(c.n .. " | No Lives")
			task.wait(1)
			continue
		end
		local r = gr2(c.ep)
		local o1, cs0 = pcall(es.ReadCarryState)
		local mine = o1 and type(cs0) == "table" and cs0.IsCarrying == true and workspace:GetAttribute(c.cu) == lp.UserId
		if not st[c.fb] then
			if (cr() and not mine) or (st.on and not st.fp) or (st.bo and not st[c.fb]) then
				l2(c.n .. " | Waiting For Control")
				task.wait(0.5)
				continue
			end
			if st.bt or tm() then
				lt()
				task.wait(1)
			end
			if not own(true) then
				st.bo, st[c.fb], st.pv = false, false, false
				l2(c.n .. " | Waiting To Swap")
				task.wait(0.5)
				continue
			end
		end
		local _, hu = rt()
		local ws = hu and hu.WalkSpeed or 16
		if mine then
			local sm = tonumber(cs0.SpeedMultiplier) or 0.5
			local function vs() return ws * sm end
			local l, h = sp(), rt()
			if l and h then
				local lv, lq = l.CFrame.LookVector, l.Position
				local q = h.Position - lv * (lv:Dot(h.Position - lq) - 48)
				local z0, z1 = cz()
				local en = Vector3.new(q.X, lq.Y + 3, z0 and math.clamp(q.Z, z0, z1) or q.Z)
				local y = math.max(h.Position.Y, lq.Y + 45)
				local function ck2()
					local c = ck()
					if c then return c end
					if not cr() then return "Dropped" end
					return nil
				end
				l2(c.n .. " | Carrying Home")
				local ok, wy = gm2(Vector3.new(h.Position.X, y, h.Position.Z), vs, ck2, 30)
				if ok then ok, wy = gm2(Vector3.new(en.X, y, en.Z), vs, ck2, (en - h.Position).Magnitude / math.max(vs(), 8) * 3 + 30) end
				if ok then ok, wy = gm2(en, vs, ck2, 30) end
				if ok then ok, wy = gm2(en - lv * 70, vs, ck2, 40) end
				l2(ok and c.n .. " | Walked In" or c.n .. " | " .. tostring(wy))
				if not cr() then
					task.wait(2)
					if not c.ev() or not gr2(c.ep) then l2(c.n .. " Delivered") end
				end
			end
		elseif r then
			local cu = workspace:GetAttribute(c.cu)
			local cp = type(cu) == "number" and cu ~= lp.UserId and ps:GetPlayerByUserId(cu) or nil
			local function vs() return ws * st.fm end
			if cp then
				local tr = cp.Character and cp.Character:FindFirstChild("HumanoidRootPart")
				if tr then
					l2(c.n .. " | Chasing " .. cp.Name)
					gm2(tr.Position + Vector3.new(0, 2, 0), vs, function()
						local c = ck()
						if c then return c end
						local h = rt()
						if h and (tr.Position - h.Position).Magnitude <= 8 then return "Near" end
						return nil
					end, 3)
					if os.clock() >= nb and gh(cp, c.gt) then
						nb = os.clock() + 0.7
						l2(c.n .. " | Hit " .. cp.Name)
					end
				else
					task.wait(0.2)
				end
			else
				local p = r.BoundsCFrame.Position
				l2(c.n .. " | Flying To Egg")
				local h = rt()
				local ok = true
				if h and (p - h.Position).Magnitude > 60 then
					local y = math.max(h.Position.Y, p.Y) + 50
					ok = gm2(Vector3.new(h.Position.X, y, h.Position.Z), vs, ck, 20)
					if ok then ok = gm2(Vector3.new(p.X, y, p.Z), vs, ck, (p - h.Position).Magnitude / math.max(vs(), 16) * 3 + 30) end
				end
				if ok then ok = gm2(p + Vector3.new(0, 3, 0), vs, ck, 20) end
				if ok then
					while c.gt and not c.gt() and ck() == nil do task.wait(0.05) end
					l2(c.n .. " | Taking Egg")
					local o2, wy = tk({u = r.Uid, r = r})
					l2(o2 and c.n .. " | Egg Taken" or c.n .. " | " .. tostring(wy))
					local t2 = os.clock()
					while o2 and workspace:GetAttribute(c.cu) ~= lp.UserId and os.clock() - t2 < 1.5 do task.wait(0.05) end
				end
			end
		else
			l2(c.n .. " | No Egg")
			task.wait(0.5)
		end
		task.wait(0.05)
	end
	st[c.fx] = false
	if st[c.fb] then own(false) end
end

local lc = {n = "Red Light", fx = "lx", fb = "lb", ep = "RLGL_EggPosition", cu = "RLGL_CarrierUserId", lv = "RLGL_Lives", ev = ge2, gt = function() return gl() == "Green" end, on = function(g) return st.gx and st.gg == g end}

local trh = (function()
	local ok, r = pcall(function() return require(rs.Shared.Modules.TrexRunHerd) end)
	return ok and type(r) == "table" and r or nil
end)()

local tw = {}

local function tw2(l)
	table.clear(tw)
	for _, w in type(l) == "table" and l or {} do
		if type(w) == "table" and type(w.Id) == "number" then tw[w.Id] = w end
	end
end

pcall(function()
	st.cn[#st.cn + 1] = rm.TrexRun.Wave.OnClientEvent:Connect(function(w)
		if type(w) == "table" and type(w.Id) == "number" then tw[w.Id] = w end
	end)
	st.cn[#st.cn + 1] = rm.TrexRun.Herd.OnClientEvent:Connect(tw2)
end)

local function te2()
	return workspace:GetAttribute("Event_TrexRun") == true and typeof(workspace:GetAttribute("TrexRun_EggPosition")) == "Vector3"
end

local function ta2(pos)
	if not trh then return nil end
	local co = trh.ReadCourse(workspace)
	if not co then return nil end
	local now = workspace:GetServerTimeNow()
	local dp, lt = trh.Locate(co, pos)
	local bad, thr, hw = {}, false, co.LaneWidth * 0.5 + 4
	for id, w in tw do
		if trh.IsExpired(w, co, now) then
			tw[id] = nil
		elseif trh.IsMoving(w, now) and type(w.Lanes) == "table" then
			local ah = (dp - trh.DepthAt(w, now)) * w.Direction
			if ah > -10 and ah < (tonumber(w.Speed) or 150) * 1.2 + 30 then
				for k in w.Lanes do
					local la = trh.TrexLateral(co, w, k)
					bad[#bad + 1] = la
					if math.abs(la - lt) < hw then thr = true end
				end
			end
		end
	end
	if not thr then return nil end
	local best, bd
	for ln = 1, co.Lanes do
		local c0 = trh.LaneOffset(co, ln)
		local ok = true
		for _, la in bad do
			if math.abs(la - c0) < hw then
				ok = false
				break
			end
		end
		if ok and (not bd or math.abs(c0 - lt) < bd) then best, bd = c0, math.abs(c0 - lt) end
	end
	if not best then return nil end
	local q = trh.Point(co, dp, best)
	return Vector3.new(q.X, pos.Y, q.Z)
end

local nf = 0

local function tp2()
	if next(tw) ~= nil or os.clock() < nf then return end
	nf = os.clock() + 3
	local ok, l = pcall(function() return rm.TrexRun.FetchHerd:InvokeServer() end)
	if ok then tw2(l) end
end

local tc2 = {n = "T-Rex", fx = "tx", fb = "tb", ep = "TrexRun_EggPosition", cu = "TrexRun_CarrierUserId", lv = nil, ev = te2, gt = nil, aj = ta2, pre = tp2, on = function(g) return st.tq and st.th == g end}

local function bg(g)
	if not (bb and bw and bq) then lg("Butterfly Failed: No Module") return end
	local by, c0, nx, lw = false, 0, 0, nil
	local function ed()
		if not by then return end
		by = false
		if st.on and not st.fp then
			st.bo = false
			return
		end
		local _, hu = rt()
		local t = os.clock()
		while hu and hu.Parent and hu.FloorMaterial == Enum.Material.Air and os.clock() - t < 3 do task.wait(0.1) end
		if hu then pcall(function() hu:UnequipTools() end) end
		un()
		st.pv, st.bo = false, false
	end
	local function ck()
		if (st.on and not st.fp) or not st.bf or st.bi ~= g or not ba() then return "Stopped" end
		return nil
	end
	while ge.__SaeAf == st and st.bf and st.bi == g do
		local nc, tc = bn()
		if st.rx or st.sx or st.lx or st.tx then
			st.bx = false
			ed()
			task.wait(1)
			continue
		end
		st.bx = nc and ba() and true or false
		if not nc and not wu() then
			ed()
			local m = wd()
			if m ~= lw then
				lw = m
				lg(m)
			end
			task.wait(1)
			continue
		end
		if st.wf or st.wo then we() end
		if st.on and not st.fp then
			by, st.bo = false, false
			task.wait(1)
			continue
		end
		if not nc then
			ed()
			lg("Claiming Net")
			local ok, wy = bk()
			lg(ok and "Net Claimed" or tostring(wy))
			task.wait(ok and 1 or 30)
			continue
		end
		if not ba() then
			ed()
			lg("Butterfly Waiting For Event")
			task.wait(1)
			continue
		end
		local nd, na = bd2()
		if not na then nd = nil end
		local b = bz()
		if not b then
			lg("Butterfly Failed: No Area")
			task.wait(5)
			continue
		end
		if not by then
			st.pv, st.bo = true, true
			if not sw() then
				st.bo = false
				lg("Butterfly Waiting To Swap")
				task.wait(0.5)
				continue
			end
			by, c0 = true, tc
		end
		local h, hu = rt()
		if not h or not hu or hu.Health <= 0 then
			task.wait(0.5)
			continue
		end
		local o = b.CFrame:PointToObjectSpace(h.Position)
		local fr = math.max(math.abs(o.X) - b.Size.X / 2, math.abs(o.Z) - b.Size.Z / 2)
		if fr > 20 then
			if lp:GetAttribute("InEnchantedTree") == true then
				local p2 = bn2()
				lg("Leaving Tree")
				if p2 then be(p2, ck) end
				task.wait(0.5)
				continue
			end
			local dn = dl()
			if dn == 0 or bw2() or (dn and dn < (b.Position - h.Position).Magnitude / math.max(hu.WalkSpeed, 16) + 5) then
				lg("Butterfly Waiting For Day")
				task.wait(0.5)
				continue
			end
			if fr < 150 then
				hu:MoveTo(Vector3.new(b.Position.X, h.Position.Y, b.Position.Z))
				task.wait(0.2)
				continue
			end
			if st.bt or tm() then
				lg("Leaving Treadmill")
				local o3, w3 = lt()
				if not o3 then lg(tostring(w3)) end
				task.wait(1)
				continue
			end
			lg("Flying To Butterflies")
			local z0, z1 = cz()
			if z0 and (h.Position.Z < z0 or h.Position.Z > z1) then
				local ok, wy = mv(Vector3.new(h.Position.X, h.Position.Y, math.clamp(h.Position.Z, z0, z1)), ck, 10)
				h, hu = rt()
				if not ok or not h or not hu then
					lg(tostring(wy or "Move Failed: Character Lost"))
					task.wait(0.5)
					continue
				end
			end
			local y = math.max(h.Position.Y, b.Position.Y) + 50
			local ok, wy = hp(Vector3.new(b.Position.X, y, b.Position.Z), y, false, ck)
			if ok then ok, wy = hp(b.Position + Vector3.new(0, 3, 0), y, false, ck) end
			fz(false)
			if not ok then
				lg(tostring(wy))
				task.wait(0.5)
			end
			continue
		end
		fz(false)
		local t = bv()
		if t and t.Parent ~= lp.Character then pcall(function() hu:EquipTool(t) end) end
		if bs then bs() end
		local p, pk, pd, s, sk, sd = nil, -1, math.huge, nil, -1, math.huge
		local x1, xk, xd, y1, yk, yd = nil, -1, math.huge, nil, -1, math.huge
		for _, e in bw.Each() do
			local eo = typeof(e.Position) == "Vector3" and b.CFrame:PointToObjectSpace(e.Position)
			if (e.Alpha or 0) >= 0.5 and eo and math.abs(eo.X) <= b.Size.X / 2 + 10 and math.abs(eo.Z) <= b.Size.Z / 2 + 10 and type(e.Flight) == "table" then
				local m, k = (e.Position - h.Position).Magnitude, tonumber(type(e.Tier) == "table" and e.Tier.Order) or 0
				if not nd or (type(e.Tier) == "table" and nd[e.Tier.Id] ~= nil) then
					if k > pk or (k == pk and m < pd) then p, pk, pd = e, k, m end
					if m <= 13 and (k > sk or (k == sk and m < sd)) then s, sk, sd = e, k, m end
				end
				if k > xk or (k == xk and m < xd) then x1, xk, xd = e, k, m end
				if m <= 13 and (k > yk or (k == yk and m < yd)) then y1, yk, yd = e, k, m end
			end
		end
		p, s = p or x1, s or y1
		if s and os.clock() >= nx then
			nx = os.clock() + 0.5
			local id = s.Flight.Id
			task.spawn(function()
				local ok, r = pcall(function() return rm.Butterflies.AskSwing:InvokeServer(id) end)
				if ok and (r == "Caught" or r == "Gone") then pcall(bw.Remove, id) end
			end)
		end
		if p then
			local q = p.Position
			pcall(function() q = bq.PositionAt(p.Flight, workspace:GetServerTimeNow() + 0.3) end)
			local v = Vector3.new(h.Position.X - q.X, 0, h.Position.Z - q.Z)
			q = v.Magnitude > 0.1 and q + v.Unit * 11 or q
			hu:MoveTo(Vector3.new(q.X, h.Position.Y, q.Z))
		else
			hu:MoveTo(Vector3.new(b.Position.X, h.Position.Y, b.Position.Z))
		end
		lg(string.format("%s | Caught %d", nd and "Catching For Essence" or "Catching Rarest", tc - c0))
		task.wait(0.1)
	end
	st.bx = false
	ed()
	we()
end

local function ht()
	local ok, o = pcall(es.ReadOwnerEggs, lp.UserId)
	if not ok or type(o) ~= "table" then return 0 end
	local n, t = 0, os.clock()
	for k, v in pairs(o) do
		if ge.__SaeAf ~= st or not st.ah or n >= 5 then break end
		if type(k) == "string" and type(v) == "table" and v.Placement and (st.hf[k] or 0) < t then
			local o2, r = pcall(es.IsReadyToHatch, k)
			if o2 and r == true then
				local o3, a = pcall(es.BeginHatch, k)
				local o4, b = false, false
				if o3 and a then o4, b = pcall(es.FinishHatch, k) end
				if o4 and b then
					n += 1
				else
					st.hf[k] = t + 60
				end
				task.wait(0.3)
			end
		end
	end
	return n
end

task.spawn(function()
	while ge.__SaeAf == st do
		task.wait(10)
		if ge.__SaeAf ~= st then break end
		if st.ah then
			local n = ht()
			if n > 0 then pcall(appendfile, "SaeLog.txt", string.format("%s Hatched %d\n", os.date("%H:%M:%S"), n)) end
		end
		if st.ps or st.es then
			local p, e = sc()
			if #p + #e > 0 then
				sl(p, e)
				pcall(appendfile, "SaeLog.txt", string.format("%s Sold %d Pets, %d Eggs\n", os.date("%H:%M:%S"), #p, #e))
			end
		end
	end
end)

local L = (function()
local ps, uis, tws, gs, hs = game:GetService("Players"), game:GetService("UserInputService"), game:GetService("TweenService"), game:GetService("GuiService"), game:GetService("HttpService")
local ge = getgenv and getgenv() or _G
local c = {bg = Color3.fromRGB(37, 37, 34), cd = Color3.fromRGB(47, 47, 43), hv = Color3.fromRGB(58, 58, 54), pr = Color3.fromRGB(68, 68, 63), tx = Color3.fromRGB(244, 240, 232), dm = Color3.fromRGB(168, 164, 156), ac = Color3.fromRGB(76, 194, 255), er = Color3.fromRGB(214, 106, 94)}
local fn, fb, ww, wh, nw, th = Enum.Font.BuilderSansMedium, Enum.Font.BuilderSansBold, 580, 340, 150, 40
local ip = "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
local ir, ib = Font.new(ip), Font.new(ip, Enum.FontWeight.Bold)
local mb, tc, mm, kb = Enum.UserInputType.MouseButton1, Enum.UserInputType.Touch, Enum.UserInputType.MouseMovement, Enum.UserInputType.Keyboard
local ti = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local L = {Flags = {}}

local function mk(k, p, ch)
	local o = Instance.new(k)
	for i, v in p do
		if i ~= "Parent" then o[i] = v end
	end
	for _, x in ch or {} do x.Parent = o end
	o.Parent = p.Parent
	return o
end

local function rc(r) return mk("UICorner", {CornerRadius = UDim.new(0, r)}) end
local function sk(t, col) return mk("UIStroke", {Color = col or c.tx, Transparency = t, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}) end
local function pd(l, r, t, b) return mk("UIPadding", {PaddingLeft = UDim.new(0, l), PaddingRight = UDim.new(0, r or l), PaddingTop = UDim.new(0, t or 0), PaddingBottom = UDim.new(0, b or t or 0)}) end
local function ll(g) return mk("UIListLayout", {Padding = UDim.new(0, g), SortOrder = Enum.SortOrder.LayoutOrder}) end
local function tw(o, p, d) tws:Create(o, d and TweenInfo.new(d, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) or ti, p):Play() end

local function tl(p, ch)
	local d = {BackgroundTransparency = 1, Font = fn, TextColor3 = c.tx, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Text = ""}
	for i, v in p do d[i] = v end
	return mk("TextLabel", d, ch)
end

local function ig(p, ch)
	local d = {BackgroundTransparency = 1, FontFace = ir, TextColor3 = c.tx, TextSize = 16, Text = ""}
	for i, v in p do d[i] = v end
	return mk("TextLabel", d, ch)
end

local function bt(p, ch)
	local d = {BackgroundTransparency = 1, AutoButtonColor = false, Text = "", BorderSizePixel = 0}
	for i, v in p do d[i] = v end
	return mk("TextButton", d, ch)
end

local function hov(b, base)
	b.MouseEnter:Connect(function() if uis.MouseEnabled then tw(b, {BackgroundColor3 = c.hv}) end end)
	b.MouseLeave:Connect(function() tw(b, {BackgroundColor3 = base()}) end)
	b.MouseButton1Down:Connect(function() tw(b, {BackgroundColor3 = c.pr}, 0.05) end)
	b.MouseButton1Up:Connect(function() tw(b, {BackgroundColor3 = uis.MouseEnabled and c.hv or base()}) end)
end

local function gui()
	local sg = mk("ScreenGui", {Name = hs:GenerateGUID(false), IgnoreGuiInset = true, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999})
	if not pcall(function() sg.Parent = gethui and gethui() or game:GetService("CoreGui") end) then sg.Parent = ps.LocalPlayer:WaitForChild("PlayerGui") end
	return sg
end

local function fit(sg, f, sc, w, h)
	local s, i = sg.AbsoluteSize, gs:GetGuiInset().Y
	local v = math.clamp(math.min((s.X - 24) / w, (s.Y - i - 24) / h), 0.5, 1)
	sc.Scale = v
	f.Position = UDim2.fromOffset(s.X / 2, i + (s.Y - i) / 2)
	return v
end

local function cfn(s)
	if s == nil then return true end
	if type(s) ~= "string" or s == "" then return false end
	for seg in (s .. "/"):gmatch("([^/]*)/") do
		if not seg:match("^[%w _%-]+$") then return false end
	end
	return true
end


function L:Window(o)
	o = o or {}
	if not cfn(o.Config) then error("Window Failed: Bad Config", 0) end
	if ge.__AvW then pcall(ge.__AvW.Destroy, ge.__AvW) end
	local W = {Tabs = {}, Current = nil, cn = {}, key = o.Key == nil and Enum.KeyCode.LeftControl or o.Key, sx = false, sl = "", kw = false, fc = nil, sv = 1, fd = nil, w = ww, h = wh}
	local sg = gui()
	W.Gui = sg
	local mn = mk("Frame", {Name = "Main", Size = UDim2.fromOffset(ww, wh), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = c.bg, BorderSizePixel = 0, Parent = sg}, {rc(12), sk(0.85)})
	W.Main = mn
	local sc = mk("UIScale", {Parent = mn})
	local tb = mk("Frame", {Size = UDim2.new(1, 0, 0, th), BackgroundTransparency = 1, Parent = mn})
	tl({Text = tostring(o.Title or "Avenoric"), Font = fb, Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -116, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = tb})
	local function cap(x, g)
		local b = bt({Size = UDim2.fromOffset(40, 28), Position = UDim2.new(1, x, 0, 6), BackgroundColor3 = c.hv, Parent = tb}, {rc(6)})
		local i = ig({Text = g, TextSize = 14, TextColor3 = c.dm, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, Parent = b})
		b.MouseEnter:Connect(function() if uis.MouseEnabled then tw(b, {BackgroundTransparency = 0}) end end)
		b.MouseLeave:Connect(function() tw(b, {BackgroundTransparency = 1}) end)
		return b, i
	end
	local xb, xi = cap(-46, "x")
	local nb = cap(-88, "minus")
	local tsf = mk("Frame", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -12, 1, -12), Size = UDim2.fromOffset(300, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 100, Parent = sg}, {ll(8)})

	function W:Notify(n)
		n = n or {}
		if n.Title == nil and n.Text == nil then error("Notify Failed: No Text", 0) end
		local t = n.Time == nil and 4 or n.Time
		if type(t) ~= "number" or t ~= t or t <= 0 then error("Notify Failed: Bad Time", 0) end
		local f = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = c.cd, BorderSizePixel = 0, ZIndex = 100, Parent = tsf}, {rc(8), sk(0.9), pd(18, 14, 10, 10)})
		mk("Frame", {Position = UDim2.fromOffset(-12, 2), Size = UDim2.new(0, 3, 1, -4), BackgroundColor3 = n.Error and c.er or c.ac, BorderSizePixel = 0, ZIndex = 101, Parent = f}, {rc(2)})
		local lay = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 101, Parent = f}, {ll(2)})
		tl({Text = tostring(n.Title or "Avenoric"), Font = fb, Size = UDim2.new(1, 0, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 102, LayoutOrder = 1, Parent = lay})
		if n.Text ~= nil then tl({Text = tostring(n.Text), TextSize = 13, TextColor3 = c.dm, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, ZIndex = 102, LayoutOrder = 2, Parent = lay}) end
		local us = mk("UIScale", {Scale = 0.9, Parent = f})
		tw(us, {Scale = 1})
		task.delay(t, function() if f.Parent then f:Destroy() end end)
		return f
	end

	local function run(f, ...)
		if not f then return end
		local ok, e = pcall(f, ...)
		if ok then return end
		warn("Callback Failed: " .. tostring(e))
		W:Notify({Title = "Callback Failed", Text = tostring(e), Error = true})
	end

	local cp, cd, dirty, pend, dead = o.Config and `Avenoric/Configs/{o.Config}.json`, {}, false, false, false
	if cp and isfile and isfile(cp) then
		local ok, d = pcall(function() return hs:JSONDecode(readfile(cp)) end)
		if ok and type(d) == "table" then cd = d else
			pcall(function() writefile(cp .. ".bad", readfile(cp)); delfile(cp) end)
			W:Notify({Title = "Config Load Failed", Text = "Invalid Json", Error = true})
		end
	end
	local function save()
		if not cp or not dirty then return end
		dirty = false
		pcall(function()
			mkd(cp)
			writefile(cp, hs:JSONEncode(cd))
		end)
	end
	local function put(e, v)
		if not e.Flag then return end
		L.Flags[e.Flag] = v
		if not cp then return end
		if e.sv then cd[e.Flag] = e.sv(v) else cd[e.Flag] = v end
		dirty = true
		if pend or dead then return end
		pend = true
		task.delay(0.5, function() pend = false; save() end)
	end
	local function done(e)
		if not e.Flag then return end
		L.Flags[e.Flag] = e:Get()
		local s = cd[e.Flag]
		if s == nil then return end
		pcall(function()
			if e.ld then s = e.ld(s) end
			e:Set(s)
		end)
	end

	local nv = mk("Frame", {Position = UDim2.fromOffset(12, th + 4), Size = UDim2.new(0, nw, 1, -(th + 16)), BackgroundTransparency = 1, Parent = mn})
	local sbx = mk("Frame", {Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = c.cd, BorderSizePixel = 0, ClipsDescendants = true, Parent = nv}, {rc(6), sk(0.9)})
	local sst = sbx:FindFirstChildOfClass("UIStroke")
	ig({Text = "magnifying-glass", TextSize = 14, TextColor3 = c.dm, Position = UDim2.fromOffset(9, 0), Size = UDim2.fromOffset(16, 32), Parent = sbx})
	local sb = mk("TextBox", {BackgroundTransparency = 1, Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -36, 1, 0), Font = fn, TextSize = 13, TextColor3 = c.tx, PlaceholderText = "Search", PlaceholderColor3 = c.dm, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, Text = "", Parent = sbx})
	sb.Focused:Connect(function() tw(sst, {Color = c.ac, Transparency = 0}) end)
	sb.FocusLost:Connect(function() tw(sst, {Color = c.tx, Transparency = 0.9}) end)
	local tf = mk("ScrollingFrame", {Position = UDim2.fromOffset(0, 40), Size = UDim2.new(1, 0, 1, -40), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, Parent = nv}, {ll(4)})
	local pg = mk("Frame", {Position = UDim2.fromOffset(nw + 20, th + 4), Size = UDim2.new(1, -(nw + 32), 1, -(th + 16)), BackgroundTransparency = 1, ClipsDescendants = true, Parent = mn})
	local function page()
		local p = mk("ScrollingFrame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = c.dm, ScrollBarImageTransparency = 0.5, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false, Parent = pg}, {ll(4), pd(2, 8, 2, 4)})
		for _, k in {"CanvasPosition", "AbsoluteCanvasSize", "AbsoluteWindowSize"} do p:GetPropertyChangedSignal(k):Connect(function() W.fd() end) end
		return p
	end
	local sr = page()
	local function fade(top)
		local f = mk("Frame", {Size = UDim2.new(1, -8, 0, 20), Position = top and UDim2.new() or UDim2.new(0, 0, 1, -20), BackgroundColor3 = c.bg, BorderSizePixel = 0, ZIndex = 5, Visible = false, Parent = pg})
		mk("UIGradient", {Rotation = 90, Transparency = NumberSequence.new(top and 0 or 1, top and 1 or 0), Parent = f})
		return f
	end
	local ft, fb2 = fade(true), fade(false)
	local function fd()
		local p = W.sx and sr or W.Current and W.Current.Page
		if not p then ft.Visible, fb2.Visible = false, false; return end
		ft.Visible, fb2.Visible = p.CanvasPosition.Y > 1, p.AbsoluteCanvasSize.Y - p.AbsoluteWindowSize.Y - p.CanvasPosition.Y > 1
	end
	W.fd = fd
	local ov = bt({Size = UDim2.fromScale(1, 1), ZIndex = 50, Visible = false, Parent = mn})
	ov.Activated:Connect(function() if W.fc then W.fc() end end)
	local fl = bt({Size = UDim2.fromOffset(44, 44), BackgroundColor3 = Color3.fromRGB(18, 18, 21), BackgroundTransparency = 0.08, Parent = sg}, {rc(22)})
	ig({Text = "studio", FontFace = ib, TextSize = 24, TextColor3 = Color3.fromRGB(247, 247, 248), Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(24, 24), Active = false, Parent = fl})

	local function cl()
		local s, n, hw, hh = sg.AbsoluteSize, gs:GetGuiInset().Y, W.w * sc.Scale / 2, W.h * sc.Scale / 2
		mn.Position = UDim2.fromOffset(math.clamp(mn.Position.X.Offset, hw, s.X - hw), math.clamp(mn.Position.Y.Offset, n + hh, s.Y - hh))
	end
	local function rsz(w, h)
		local s, n = sg.AbsoluteSize, gs:GetGuiInset().Y
		W.w, W.h = math.clamp(math.round(tonumber(w) or W.w), 420, math.max(420, s.X - 24)), math.clamp(math.round(tonumber(h) or W.h), 260, math.max(260, s.Y - n - 24))
		mn.Size = UDim2.fromOffset(W.w, W.h)
		W.sv = math.clamp(math.min((s.X - 24) / W.w, (s.Y - n - 24) / W.h), 0.5, 1)
		sc.Scale = W.sv
		cl()
	end
	local function fx()
		W.sv = fit(sg, mn, sc, W.w, W.h)
		fl.Position = UDim2.fromOffset(16, gs:GetGuiInset().Y + 8)
	end
	function W:Resize(w, h) rsz(w, h) end
	fx()
	local dr
	local function hd(p, ax, ay)
		local b = bt({AnchorPoint = p.AnchorPoint, Position = p.Position, Size = p.Size, ZIndex = 3, Parent = mn})
		table.insert(W.cn, b.InputBegan:Connect(function(i)
			if i.UserInputType ~= mb and i.UserInputType ~= tc then return end
			local w0, h0, d0, s0 = W.w, W.h, i.Position, sc.Scale
			local lx, ly = mn.Position.X.Offset - W.w * s0 / 2, mn.Position.Y.Offset - W.h * s0 / 2
			dr = {i = i, mv = function(q)
				rsz(ax and w0 + (q.X - d0.X) / s0 or W.w, ay and h0 + (q.Y - d0.Y) / s0 or W.h)
				mn.Position = UDim2.fromOffset(lx + W.w * sc.Scale / 2, ly + W.h * sc.Scale / 2)
				cl()
			end}
		end))
	end
	hd({AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, 0), Size = UDim2.fromOffset(16, 16)}, true, true)
	hd({AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, -16, 0, 10)}, false, true)
	hd({AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, th), Size = UDim2.new(0, 10, 1, -(th + 16))}, true, false)
	table.insert(W.cn, sg:GetPropertyChangedSignal("AbsoluteSize"):Connect(fx))

	function W:Show()
		mn.Visible, sc.Scale = true, W.sv
	end
	function W:Hide() mn.Visible = false end
	local function tg() if mn.Visible then W:Hide() else W:Show() end end
	fl.Activated:Connect(tg)
	nb.Activated:Connect(function() W:Hide() end)
	local arm, an = false, 0
	xb.Activated:Connect(function()
		if arm then (W :: any):Destroy(); return end
		arm, an = true, an + 1
		local n = an
		tw(xb, {BackgroundColor3 = c.er, BackgroundTransparency = 0})
		xi.TextColor3 = Color3.new(1, 1, 1)
		task.delay(3, function()
			if an ~= n or not arm then return end
			arm = false
			tw(xb, {BackgroundColor3 = c.hv, BackgroundTransparency = 1})
			xi.TextColor3 = c.dm
		end)
	end)

	table.insert(W.cn, tb.InputBegan:Connect(function(i)
		if i.UserInputType ~= mb and i.UserInputType ~= tc then return end
		local p0, d0 = mn.Position, i.Position
		dr = {i = i, mv = function(p)
			local s, n, hw, hh = sg.AbsoluteSize, gs:GetGuiInset().Y, mn.AbsoluteSize.X / 2, mn.AbsoluteSize.Y / 2
			mn.Position = UDim2.fromOffset(math.clamp(p0.X.Offset + p.X - d0.X, hw, s.X - hw), math.clamp(p0.Y.Offset + p.Y - d0.Y, n + hh, s.Y - hh))
		end}
	end))
	table.insert(W.cn, uis.InputChanged:Connect(function(i)
		if not dr or (i.UserInputType ~= mm and i ~= dr.i) then return end
		dr.mv(i.Position)
	end))
	table.insert(W.cn, uis.InputEnded:Connect(function(i)
		if not dr or (i ~= dr.i and i.UserInputType ~= mb) then return end
		if dr.up then dr.up() end
		dr = nil
	end))
	table.insert(W.cn, uis.InputBegan:Connect(function(i)
		if i.UserInputType ~= kb or W.kw or not W.key or i.KeyCode ~= W.key or uis:GetFocusedTextBox() then return end
		tg()
	end))

	local function jump(e)
		local p = e.Tab.Page
		p.CanvasPosition = Vector2.new(0, math.max(0, (e.Row.AbsolutePosition.Y - p.AbsolutePosition.Y) / sc.Scale + p.CanvasPosition.Y - 4))
		local st = e.Row:FindFirstChildOfClass("UIStroke")
		if not st then return end
		tw(st, {Color = c.ac, Transparency = 0})
		task.delay(0.8, function() tw(st, {Color = c.tx, Transparency = 0.92}, 0.4) end)
	end

	function W:Search(s)
		s = tostring(s or "")
		W.sl = s
		if sb.Text ~= s then sb.Text = s end
		for _, x in sr:GetChildren() do
			if x:IsA("GuiButton") then x:Destroy() end
		end
		if s == "" then
			if not W.sx then return nil end
			W.sx, sr.Visible = false, false
			if W.Current then W.Current.Page.Visible = true end
			fd()
			return nil
		end
		local n, q = 0, s:lower()
		for _, T in W.Tabs do
			for _, e in T.Rows do
				if e.Kind ~= "Section" and e.Kind ~= "Label" and e.Name:lower():find(q, 1, true) then
					n += 1
					local b = bt({Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = c.cd, LayoutOrder = n, Parent = sr}, {rc(6), sk(0.92), pd(12, 12)})
					tl({Text = e.Name, Size = UDim2.new(0.6, 0, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = b})
					tl({Text = e.Sec and `{T.Name} · {e.Sec}` or T.Name, TextSize = 12, TextColor3 = c.dm, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0.4, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, Parent = b})
					hov(b, function() return c.cd end)
					b.Activated:Connect(function()
						W:Search("")
						T:Select()
						task.defer(jump, e)
					end)
				end
			end
		end
		if not W.sx then
			W.sx, sr.Visible = true, true
			if W.Current then W.Current.Page.Visible = false end
		end
		fd()
		return n
	end
	sb:GetPropertyChangedSignal("Text"):Connect(function() if sb.Text ~= W.sl then W:Search(sb.Text) end end)

	function W:Tab(t)
		t = t or {}
		local T = {Rows = {}, Name = tostring(t.Name or "Tab"), W = W, n = 0, sec = nil}
		local b = bt({Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = c.cd, LayoutOrder = #W.Tabs + 1, Parent = tf}, {rc(6)})
		local bar = mk("Frame", {Size = UDim2.fromOffset(3, 16), Position = UDim2.fromOffset(0, 10), BackgroundColor3 = c.ac, BorderSizePixel = 0, Visible = false, Parent = b}, {rc(2)})
		local ico = t.Icon and ig({Text = tostring(t.Icon), TextColor3 = c.dm, Position = UDim2.fromOffset(10, 0), Size = UDim2.fromOffset(20, 36), TextXAlignment = Enum.TextXAlignment.Center, Parent = b})
		local nm = tl({Text = T.Name, TextColor3 = c.dm, Position = UDim2.fromOffset(ico and 38 or 12, 0), Size = UDim2.new(1, -(ico and 46 or 20), 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = b})
		local p = page()
		T.Page, T.Btn = p, b
		local function paint(on)
			tw(b, {BackgroundTransparency = on and 0 or 1})
			bar.Visible, nm.TextColor3 = on, on and c.tx or c.dm
			if ico then ico.TextColor3, ico.FontFace = on and c.tx or c.dm, on and ib or ir end
		end
		T.pt = paint
		b.MouseEnter:Connect(function() if uis.MouseEnabled then tw(b, {BackgroundColor3 = c.hv, BackgroundTransparency = 0}) end end)
		b.MouseLeave:Connect(function() tw(b, {BackgroundColor3 = c.cd, BackgroundTransparency = W.Current == T and 0 or 1}) end)
		function T:Select()
			if W.sx then W:Search("") end
			if W.Current == T then return end
			if W.Current then W.Current.Page.Visible = false; W.Current.pt(false) end
			W.Current, p.Visible = T, true
			paint(true)
			fd()
		end
		b.Activated:Connect(function() T:Select() end)
		table.insert(W.Tabs, T)
		if not W.Current then T:Select() else paint(false) end

		local function add(e)
			T.n += 1
			e.Row.LayoutOrder = T.n
			table.insert(T.Rows, e)
			return e
		end
		local function row(k, r)
			if type(r.Name) ~= "string" then error(`{k} Failed: Bad Name`, 0) end
			if r.Flag ~= nil and type(r.Flag) ~= "string" then error(`{k} Failed: Bad Flag`, 0) end
			local f = bt({Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = c.cd, Parent = p}, {rc(6), sk(0.92), pd(12, 12)})
			hov(f, function() return c.cd end)
			local l = tl({Text = r.Name, Size = UDim2.new(0.5, 0, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = f})
			local e = {Row = f, Kind = k, Name = r.Name, Flag = r.Flag, Tab = T, Sec = T.sec, Label = l}
			function e:Get() return (e :: any).v end
			return add(e), f, l
		end
		local function txt(e, l)
			function e:Set(s) l.Text = tostring(s) end
			function e:Get() return l.Text end
			return e
		end

		function T:Section(r)
			r = r or {}
			local l = tl({Text = tostring(r.Name or ""), Font = fb, TextSize = 13, Size = UDim2.new(1, 0, 0, 30), TextYAlignment = Enum.TextYAlignment.Bottom, Parent = p}, {pd(4, 0, 0, 4)})
			T.sec = l.Text
			return txt(add({Row = l, Kind = "Section", Name = l.Text, Tab = T}), l)
		end

		function T:Label(r)
			r = r or {}
			local f = mk("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = c.cd, BorderSizePixel = 0, Parent = p}, {rc(6), sk(0.92), pd(12, 12, 10, 10)})
			local l = tl({Text = tostring(r.Text or ""), TextSize = 13, TextColor3 = c.dm, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, Parent = f})
			return txt(add({Row = f, Kind = "Label", Name = l.Text, Tab = T, Sec = T.sec}), l)
		end

		function T:Button(r)
			r = r or {}
			local e, f, l = row("Button", r)
			ig({Text = "chevron-small-right", TextSize = 14, TextColor3 = c.dm, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(16, 44), TextXAlignment = Enum.TextXAlignment.Center, Parent = f})
			f.Activated:Connect(function() run(r.Callback) end)
			return txt(e, l)
		end

		function T:Toggle(r)
			r = r or {}
			local e, f = row("Toggle", r)
			local sw = mk("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(40, 20), BackgroundColor3 = c.ac, BackgroundTransparency = 1, BorderSizePixel = 0, Parent = f}, {rc(10), sk(0.2, c.dm)})
			local st = sw:FindFirstChildOfClass("UIStroke")
			local kn = mk("Frame", {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = c.dm, BorderSizePixel = 0, Parent = sw}, {rc(6)})
			local sl = tl({Text = "Off", TextSize = 13, TextColor3 = c.dm, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -48, 0, 0), Size = UDim2.fromOffset(40, 44), TextXAlignment = Enum.TextXAlignment.Right, Parent = f})
			e.v, e.ld = r.Default == true, function(s) return s == true end
			local function draw(a)
				local on, g = e.v, a and tw or function(x, q) for i, v in q do x[i] = v end end
				g(sw, {BackgroundTransparency = on and 0 or 1})
				g(st, {Transparency = on and 1 or 0.2})
				g(kn, {Position = UDim2.new(0, on and 24 or 4, 0.5, 0), BackgroundColor3 = on and c.bg or c.dm})
				sl.Text = on and "On" or "Off"
			end
			draw(false)
			function e:Set(v)
				v = v == true
				if v == e.v then return end
				e.v = v
				draw(true)
				put(e, v)
				run(r.Callback, v)
			end
			f.Activated:Connect(function() e:Set(not e.v) end)
			done(e)
			return e
		end

		function T:Slider(r)
			r = r or {}
			local lo, hi, st = tonumber(r.Min), tonumber(r.Max), r.Step == nil and 1 or tonumber(r.Step)
			if not (lo and hi and hi > lo) then error("Slider Failed: Bad Range", 0) end
			if not (st and st > 0) then error("Slider Failed: Bad Step", 0) end
			local e, f = row("Slider", r)
			local vl = tl({Text = "", TextSize = 13, TextColor3 = c.dm, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(44, 44), TextXAlignment = Enum.TextXAlignment.Right, Parent = f})
			local hit = bt({AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -52, 0.5, 0), Size = UDim2.fromOffset(120, 28), Parent = f})
			local tr = mk("Frame", {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(1, 0, 0, 4), BackgroundColor3 = c.hv, BorderSizePixel = 0, Parent = hit}, {rc(2)})
			local fi = mk("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = c.ac, BorderSizePixel = 0, Parent = tr}, {rc(2)})
			local kn = mk("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = c.ac, BorderSizePixel = 0, Parent = hit}, {rc(7), mk("UIStroke", {Color = c.bg, Thickness = 2})})
			local function q(v) return math.clamp(lo + math.round((v - lo) / st) * st, lo, hi) end
			local d0 = r.Default
			e.v, e.ld = q(type(d0) == "number" and d0 == d0 and d0 or lo), tonumber
			local function draw()
				local a = (e.v - lo) / (hi - lo)
				fi.Size, kn.Position, vl.Text = UDim2.new(a, 0, 1, 0), UDim2.new(a, 0, 0.5, 0), ("%g"):format(e.v)
			end
			draw()
			function e:Set(v)
				if type(v) ~= "number" or v ~= v then error("Slider Set Failed: Not A Number", 0) end
				v = q(v)
				if v == e.v then return end
				e.v = v
				draw()
				put(e, v)
				run(r.Callback, v)
			end
			local function at(x) e:Set(lo + math.clamp((x - hit.AbsolutePosition.X) / hit.AbsoluteSize.X, 0, 1) * (hi - lo)) end
			hit.InputBegan:Connect(function(i)
				if i.UserInputType ~= mb and i.UserInputType ~= tc then return end
				p.ScrollingEnabled = false
				dr = {i = i, mv = function(v) at(v.X) end, up = function() p.ScrollingEnabled = true end}
				at(i.Position.X)
			end)
			done(e)
			return e
		end

		function T:Dropdown(r)
			r = r or {}
			if type(r.Options) ~= "table" then error("Dropdown Failed: Bad Options", 0) end
			local e, f = row("Dropdown", r)
			local mu = r.Multi == true
			e.Options = {}
			local function opts(l)
				local seen = {}
				e.Options = {}
				for _, s in l do
					if type(s) == "string" and not seen[s] then seen[s] = true; table.insert(e.Options, s) end
				end
			end
			opts(r.Options)
			local box = bt({AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(150, 28), BackgroundColor3 = c.bg, Parent = f}, {rc(4), sk(0.9)})
			local bl = tl({Text = "", TextSize = 13, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -34, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = box})
			local ch = ig({Text = "chevron-small-down", TextSize = 14, TextColor3 = c.dm, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 0), Size = UDim2.fromOffset(16, 28), TextXAlignment = Enum.TextXAlignment.Center, Parent = box})
			local function norm(v)
				if mu then
					if type(v) ~= "table" then error("Dropdown Set Failed: Not A Table", 0) end
					local want, out = {}, {}
					for _, s in v do want[s] = true end
					for _, s in e.Options do
						if want[s] then table.insert(out, s) end
					end
					return out
				end
				if v == nil then return nil end
				if table.find(e.Options, v) then return v end
				error("Dropdown Set Failed: Unknown Option", 0)
			end
			local function same(a, b)
				if not mu then return a == b end
				if #a ~= #b then return false end
				for i, s in a do
					if b[i] ~= s then return false end
				end
				return true
			end
			e.v = if mu then (if type(r.Default) == "table" then norm(r.Default) else {}) else (if table.find(e.Options, r.Default) then r.Default else nil)
			if mu then e.ld = function(s) return type(s) == "table" and s or {} end else e.sv, e.ld = function(v) return if v == nil then false else v end, function(s) return s ~= false and s or nil end end
			local function has(s) return mu and table.find(e.v, s) ~= nil or not mu and e.v == s end
			local function draw()
				local any = mu and #e.v > 0 or not mu and e.v ~= nil
				bl.Text, bl.TextColor3 = any and (mu and table.concat(e.v, ", ") or e.v) or "None", any and c.tx or c.dm
			end
			draw()
			function e:Get() return mu and table.clone(e.v) or e.v end
			local function emit(v)
				e.v = v
				draw()
				put(e, e:Get())
				run(r.Callback, e:Get())
			end
			function e:Set(v)
				v = norm(v)
				if same(v, e.v) then return end
				emit(v)
			end
			function e:Refresh(l)
				if type(l) ~= "table" then error("Dropdown Refresh Failed: Bad Options", 0) end
				opts(l)
				local v = mu and norm(e.v) or (table.find(e.Options, e.v) and e.v or nil)
				if not same(v, e.v) then emit(v) end
				draw()
			end
			local fy
			local function close()
				if not fy then return end
				fy:Destroy()
				fy, ov.Visible, ch.Text, W.fc = nil, false, "chevron-small-down", nil
			end
			local function open()
				if fy then close(); return end
				if W.fc then W.fc() end
				W.fc, ov.Visible, ch.Text = close, true, "chevron-small-up"
				local s, bp = sc.Scale, (box.AbsolutePosition - mn.AbsolutePosition) / sc.Scale
				local h = math.max(math.min(#e.Options, 5), 1) * 32 + 8
				local y = bp.Y + 32
				if y + h > wh - 8 then y = bp.Y - h - 4 end
				fy = mk("Frame", {Position = UDim2.fromOffset(bp.X, y), Size = UDim2.fromOffset(box.AbsoluteSize.X / s, h), BackgroundColor3 = c.cd, BorderSizePixel = 0, Parent = ov}, {rc(6), sk(0.85), pd(4, 4, 4, 4)})
				local ls = mk("ScrollingFrame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = c.dm, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, Parent = fy}, {ll(0)})
				if #e.Options == 0 then tl({Text = "No Options", TextSize = 13, TextColor3 = c.dm, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -10, 0, 32), Parent = ls}) end
				for n, s in e.Options do
					local sel = has(s)
					local b = bt({Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = c.hv, BackgroundTransparency = sel and 0 or 1, LayoutOrder = n, Parent = ls}, {rc(4)})
					tl({Text = s, TextSize = 13, Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -36, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = b})
					local ck = ig({Text = "check", TextSize = 14, TextColor3 = c.ac, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 0), Size = UDim2.fromOffset(16, 32), TextXAlignment = Enum.TextXAlignment.Center, Visible = sel, Parent = b})
					b.MouseEnter:Connect(function() if uis.MouseEnabled then tw(b, {BackgroundTransparency = 0}) end end)
					b.MouseLeave:Connect(function() tw(b, {BackgroundTransparency = has(s) and 0 or 1}) end)
					b.Activated:Connect(function()
						if not mu then e:Set(s); close(); return end
						local v, i = e:Get(), table.find(e.v, s)
						if i then table.remove(v, i) else table.insert(v, s) end
						e:Set(v)
						ck.Visible = has(s)
						tw(b, {BackgroundTransparency = ck.Visible and 0 or 1})
					end)
				end
			end
			box.Activated:Connect(open)
			hov(box, function() return c.bg end)
			done(e)
			return e
		end

		function T:TextBox(r)
			r = r or {}
			local e, f = row("TextBox", r)
			local bx = mk("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(150, 28), BackgroundColor3 = c.bg, BorderSizePixel = 0, ClipsDescendants = true, Parent = f}, {rc(4), sk(0.9)})
			local st = bx:FindFirstChildOfClass("UIStroke")
			local x = mk("TextBox", {BackgroundTransparency = 1, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -16, 1, 0), Font = fn, TextSize = 13, TextColor3 = c.tx, PlaceholderText = tostring(r.Placeholder or ""), PlaceholderColor3 = c.dm, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, Text = type(r.Default) == "string" and r.Default or "", Parent = bx})
			e.v, e.ld = x.Text, tostring
			function e:Set(v)
				v = tostring(v)
				x.Text = v
				if v == e.v then return end
				e.v = v
				put(e, v)
				run(r.Callback, v)
			end
			x.Focused:Connect(function() tw(st, {Color = c.ac, Transparency = 0}) end)
			x.FocusLost:Connect(function()
				tw(st, {Color = c.tx, Transparency = 0.9})
				e:Set(x.Text)
			end)
			done(e)
			return e
		end

		local function kc(v)
			if v == nil then return nil end
			if typeof(v) == "EnumItem" and v.EnumType == Enum.KeyCode then return v end
			return false
		end

		function T:Keybind(r)
			r = r or {}
			local d = kc(r.Default)
			if d == false then error("Keybind Failed: Bad Key", 0) end
			local e, f = row("Keybind", r)
			local cb = bt({AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = c.bg, Parent = f}, {rc(4), sk(0.9), pd(10, 10)})
			local kl = tl({Text = "", TextSize = 12, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, TextXAlignment = Enum.TextXAlignment.Center, Parent = cb})
			local wt = false
			e.v, e.sv, e.ld = d, function(v) return v and v.Name or false end, function(s) return type(s) == "string" and Enum.KeyCode[s] or nil end
			local function draw()
				kl.Text, kl.TextColor3 = wt and "..." or (e.v and e.v.Name or "None"), (wt or e.v) and c.tx or c.dm
			end
			draw()
			function e:Set(v)
				local k = kc(v)
				if k == false then error("Keybind Set Failed: Bad Key", 0) end
				if k == e.v then return end
				e.v = k
				draw()
				put(e, k)
			end
			hov(cb, function() return c.bg end)
			cb.Activated:Connect(function()
				wt = not wt
				W.kw = wt
				draw()
			end)
			table.insert(W.cn, uis.InputBegan:Connect(function(i, gp)
				if i.UserInputType ~= kb then return end
				if wt then
					wt, W.kw = false, false
					if i.KeyCode == Enum.KeyCode.Backspace then e:Set(nil) elseif i.KeyCode ~= Enum.KeyCode.None then e:Set(i.KeyCode) end
					draw()
					return
				end
				if gp or not e.v or i.KeyCode ~= e.v or uis:GetFocusedTextBox() then return end
				run(r.Callback)
			end))
			done(e)
			return e
		end

		return T
	end

	function W:Destroy()
		dead = true
		for _, x in W.cn do x:Disconnect() end
		W.cn = {}
		save()
		sg:Destroy()
		if ge.__AvW == W then ge.__AvW = nil end
	end

	ge.__AvW = W
	return W
end

return L
end)()

local function bo()
	if ge.__SaeP then return nil, "Already On" end
	ge.__SaeP = true
	local li, tr = game:GetService("Lighting"), workspace.Terrain
	local function ko(d, k)
		k = k or "Enabled"
		d[k] = false
		d:GetPropertyChangedSignal(k):Connect(function() if d[k] then d[k] = false end end)
	end
	local function lf() if li.GlobalShadows then li.GlobalShadows = false end end
	lf()
	li:GetPropertyChangedSignal("GlobalShadows"):Connect(lf)
	local function kx(d) if d:IsA("PostEffect") then ko(d) end end
	for _, d in li:GetDescendants() do pcall(kx, d) end
	li.DescendantAdded:Connect(function(d) pcall(kx, d) end)
	local cu = tr:FindFirstChildOfClass("Clouds")
	if cu then pcall(ko, cu) end
	pcall(function() tr.WaterWaveSize, tr.WaterWaveSpeed, tr.WaterReflectance = 0, 0, 0 end)
	local function px(d)
		if d:IsA("ParticleEmitter") then
			d.Lifetime = NumberRange.new(0)
			ko(d)
		elseif d:IsA("Beam") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") or d:IsA("Light") or d:IsA("Highlight") then
			ko(d)
		elseif d:IsA("Decal") then
			d.Transparency = 1
		elseif d:IsA("SurfaceAppearance") then
			task.defer(pcall, d.Destroy, d)
		elseif d:IsA("VideoFrame") then
			ko(d, "Playing")
			ko(d, "Visible")
		elseif d:IsA("BasePart") and d.Material ~= Enum.Material.Water then
			d.Material, d.Reflectance, d.CastShadow = Enum.Material.SmoothPlastic, 0, false
		end
	end
	workspace.DescendantAdded:Connect(function(d) pcall(px, d) end)
	task.spawn(function()
		for i, d in workspace:GetDescendants() do
			pcall(px, d)
			if i % 2000 == 0 then task.wait() end
		end
	end)
	local pg2 = lp:FindFirstChildOfClass("PlayerGui")
	if pg2 then
		for _, d in pg2:GetDescendants() do if d:IsA("VideoFrame") then pcall(px, d) end end
		pg2.DescendantAdded:Connect(function(d) if d:IsA("VideoFrame") then pcall(px, d) end end)
	end
	local ok, aa = pcall(function() return require(rs.Controllers.Game.Plots.ActiveAssetsController) end)
	if ok and type(aa) == "table" and type(aa.SetAllPetsHidden) == "function" then
		task.spawn(function()
			while ge.__SaeP do
				pcall(aa.SetAllPetsHidden, true)
				task.wait(5)
			end
		end)
	end
	local ui = game:GetService("UserInputService")
	ui.WindowFocusReleased:Connect(function() pcall(ru.Set3dRenderingEnabled, ru, false) end)
	ui.WindowFocused:Connect(function() pcall(ru.Set3dRenderingEnabled, ru, true) end)
	local function ax(d)
		if d:IsA("Accoutrement") or d:IsA("Clothing") or d:IsA("ShirtGraphic") or d:IsA("CharacterMesh") then task.defer(pcall, d.Destroy, d) end
	end
	local function cx(c)
		for _, d in c:GetDescendants() do pcall(ax, d) end
		c.DescendantAdded:Connect(function(d) pcall(ax, d) end)
	end
	local function pa(p)
		if p == lp then return end
		if p.Character then cx(p.Character) end
		p.CharacterAdded:Connect(cx)
	end
	for _, p in ps:GetPlayers() do pa(p) end
	ps.PlayerAdded:Connect(pa)
	if not ok then return nil, "Hide Pets Failed: No Controller" end
	return true
end

local function hx(lo2)
	local hs, ts = game:GetService("HttpService"), game:GetService("TeleportService")
	local function go2(f)
		local fe
		local cn = ts.TeleportInitFailed:Connect(function(p, _, m) if p == lp then fe = tostring(m) end end)
		local o3, e3 = pcall(f)
		if not o3 then fe = tostring(e3) end
		local t = os.clock()
		while not fe and os.clock() - t < 10 do task.wait(0.25) end
		cn:Disconnect()
		return fe == nil
	end
	while ge.__SaeAf == st do
		local ok, r = pcall(function() return game:HttpGet(("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId), true) end)
		local o2, d = false, nil
		if ok then o2, d = pcall(hs.JSONDecode, hs, r) end
		local l = {}
		for _, v in o2 and type(d) == "table" and type(d.data) == "table" and d.data or {} do
			if v.id ~= game.JobId and type(v.playing) == "number" and type(v.maxPlayers) == "number" and v.playing < v.maxPlayers then l[#l + 1] = v end
		end
		if lo2 then
			table.sort(l, function(x, y) return x.playing < y.playing end)
		else
			for i = #l, 2, -1 do
				local j = math.random(1, i)
				l[i], l[j] = l[j], l[i]
			end
		end
		for _, v in l do
			if ge.__SaeAf ~= st then return false, "Hop Failed: Stopped" end
			if go2(function() ts:TeleportToPlaceInstance(game.PlaceId, v.id, lp) end) then return true end
			task.wait(1)
		end
		if not lo2 and ge.__SaeAf == st and go2(function() ts:Teleport(game.PlaceId, lp) end) then return true end
		task.wait(3)
	end
	return false, "Hop Failed: Stopped"
end

local W = L:Window({Title = "Bacon Hub | Steal An Egg", Config = `StealAnEgg/{lp.Name}`})
local pg = W:Tab({Name = "General", Icon = "egg"})
local function rk()
	local m, o = {}, {}
	for _, a in pairs(dr) do
		local r = type(a) == "table" and a.Rarity
		if type(r) == "table" and type(r._id) == "string" and not m[r._id] then
			m[r._id] = true
			o[#o + 1] = r
		end
	end
	table.sort(o, function(x, y) return (tonumber(x.Rank) or 0) < (tonumber(y.Rank) or 0) end)
	local n = {}
	for _, r in o do n[#n + 1] = r._id end
	return n
end

local function rs2(v)
	local t = {}
	for _, x in v or {} do t[x] = true end
	return t
end

local function an()
	local w = workspace:FindFirstChild("World") or workspace:FindFirstChild("__OBJECTS")
	local a = w and w:FindFirstChild("Areas")
	local g = a and a:FindFirstChild("GuardAreas")
	local o = {}
	for _, z in g and g:GetChildren() or {} do
		local b = z:FindFirstChild("Bounds")
		if b and b:IsA("BasePart") then o[#o + 1] = {z.Name, b.Position.X - b.Size.X / 2} end
	end
	table.sort(o, function(x, y) return x[2] < y[2] end)
	local n = {}
	for _, v in o do n[#n + 1] = v[1] end
	return n
end

local ra = rk()
pg:Section({Name = "Farm"})
local xe, xa
xa = pg:Dropdown({Name = "Select Area", Options = an(), Multi = true, Default = {}, Flag = "ar", Callback = function(v)
	st.az = rs2(v)
	if #v > 0 and xe then xe:Set({}) end
end})
xe = pg:Dropdown({Name = "Select Egg", Options = ra, Multi = true, Default = {}, Flag = "mr", Callback = function(v)
	st.mr = rs2(v)
	if #v > 0 and xa then xa:Set({}) end
end})
pg:Toggle({Name = "Auto Steal Egg", Default = false, Flag = "ae", Callback = function(v)
	if v then st.Start() else st.Stop() end
end})
local xp = pg:Toggle({Name = "Auto Place Egg", Default = true, Flag = "ape", Callback = function(v) st.ap = v == true end})
st.ap = xp.v == true
local xh = pg:Toggle({Name = "Auto Hatch Egg", Default = true, Flag = "ahe", Callback = function(v) st.ah = v == true end})
st.ah = xh.v == true
pg:Toggle({Name = "Pet Index", Default = false, Flag = "pix", Callback = function(v) st.pi = v == true end})
pg:Button({Name = "Leave Treadmill", Callback = function()
	local ok, wy = false, "Treadmill Failed: Not Mounted"
	if st.bt or tm() then ok, wy = lt() end
	lg(ok and "Treadmill Left" or tostring(wy))
	W:Notify({Title = "Leave Treadmill", Text = ok and "Treadmill Left" or tostring(wy), Error = not ok})
end})

pg:Section({Name = "Pet"})
pg:Dropdown({Name = "Sell Pet Rarity", Options = ra, Multi = true, Default = {}, Flag = "spr", Callback = function(v) st.sp = rs2(v) end})
pg:Toggle({Name = "Auto Sell Pet", Default = false, Flag = "asp", Callback = function(v) st.ps = v end})
pg:Section({Name = "Egg"})
pg:Dropdown({Name = "Sell Egg Rarity", Options = ra, Multi = true, Default = {}, Flag = "ser", Callback = function(v) st.se = rs2(v) end})
pg:Toggle({Name = "Auto Sell Egg", Default = false, Flag = "ase", Callback = function(v) st.es = v end})

local et = W:Tab({Name = "Event", Icon = "calendar-star"})
et:Section({Name = "Butterfly"})
local xb = et:Label({Text = bc()})
task.spawn(function()
	while ge.__SaeAf == st do
		pcall(function() xb:Set(bc()) end)
		task.wait(1)
	end
end)
et:Toggle({Name = "Auto Butterfly", Default = false, Flag = "abf", Callback = function(v)
	st.bf = v == true
	st.bi += 1
	if st.bf then task.spawn(bg, st.bi) end
end})
et:Button({Name = "Teleport To Station", Callback = function()
	local ok, wy = bu()
	lg(ok and "At Station" or tostring(wy))
	W:Notify({Title = "Teleport To Station", Text = ok and "At Station" or tostring(wy), Error = not ok})
end})
et:Section({Name = "Race & Star"})
local xr = et:Label({Text = rs3()})
task.spawn(function()
	while ge.__SaeAf == st do
		pcall(function() xr:Set(rs3()) end)
		task.wait(1)
	end
end)
et:Toggle({Name = "Auto Shooting Star", Default = false, Flag = "ass", Callback = function(v)
	st.ss = v == true
	st.sg += 1
	if st.ss then task.spawn(sq2, st.sg) end
end})
et:Toggle({Name = "Auto Race", Default = false, Flag = "arc", Callback = function(v)
	st.ra = v == true
	st.rg += 1
	if st.ra then task.spawn(rl, st.rg) end
end})
et:Section({Name = "Admin"})
et:Toggle({Name = "Auto Red Light Green Light", Default = false, Flag = "arl", Callback = function(v)
	st.gx = v == true
	st.gg += 1
	if st.gx then task.spawn(gq, st.gg, lc) end
end})
et:Toggle({Name = "Auto T-Rex Run", Default = false, Flag = "atx", Callback = function(v)
	st.tq = v == true
	st.th += 1
	if st.tq then task.spawn(gq, st.th, tc2) end
end})

local mi = W:Tab({Name = "Misc", Icon = "four-squares-grid"})
mi:Section({Name = "Player"})
mi:Toggle({Name = "Anti Stun", Default = false, Flag = "ast", Callback = function(v) su(v == true) end})
local xt = mi:Toggle({Name = "Anti Trap", Default = true, Flag = "atr", Callback = function(v) aq(v == true) end})
if xt.v then aq(true) end

local tp2 = W:Tab({Name = "Teleport", Icon = "person-teleport"})
tp2:Section({Name = "Server"})
for _, z in {{"Hop Server", false}, {"Hop Low Server", true}} do
	tp2:Button({Name = z[1], Callback = function()
		if st.hq then
			W:Notify({Title = z[1], Text = "Already Hopping"})
			return
		end
		st.hq = true
		W:Notify({Title = z[1], Text = "Hopping"})
		task.spawn(function()
			local ok, wy = hx(z[2])
			st.hq = false
			if not ok then W:Notify({Title = z[1], Text = tostring(wy), Error = true}) end
		end)
	end})
end

local tz = W:Tab({Name = "Setting", Icon = "gear"})
tz:Section({Name = "Game"})
tz:Button({Name = "FPS Booster", Callback = function()
	local ok, e = bo()
	W:Notify({Title = "FPS Booster", Text = ok and "On Until Rejoin" or e, Error = not ok and e ~= "Already On"})
end})
st.gr = true

local gi = (function()
	local dc, p = crypt and crypt.base64decode or base64_decode, "Avenoric/Assets/Baconnotgay.jpg"
	if not (dc and getcustomasset and writefile) then return nil end
	local ok, r = pcall(function()
		if not isfolder("Avenoric") then makefolder("Avenoric") end
		if not isfolder("Avenoric/Assets") then makefolder("Avenoric/Assets") end
		writefile(p, dc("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"))
		return getcustomasset(p)
	end)
	return ok and type(r) == "string" and r or nil
end)()
for _, x in W.Gui:GetChildren() do
	local t = x:IsA("GuiButton") and x:FindFirstChildWhichIsA("TextLabel")
	if t and t.Text == "studio" then x.Visible = false end
end
local hd = lp:FindFirstChildOfClass("PlayerGui") and lp:FindFirstChildOfClass("PlayerGui"):FindFirstChild("HUD")
for _, n in {"GameHUD", "TradmilHud"} do
	local rb = hd and hd:FindFirstChild(n) and hd[n]:FindFirstChild("RightButtons")
	local eb = rb and rb:FindFirstChild("EggsButton")
	if eb then
		local o = rb:FindFirstChild("NgaoButton")
		if o then o:Destroy() end
		local b = eb:Clone()
		for _, k in {"Notification", "ReadyNotification", "NightImage", "NightText", "GamepadGlyph"} do
			local x = b:FindFirstChild(k)
			if x then x:Destroy() end
		end
		b.Name, b.LayoutOrder = "NgaoButton", 5
		b:SetAttribute("PressBound", nil)
		local gd2, s1, s2 = b:FindFirstChild("UIGradient"), b:FindFirstChild("UIStroke"), b:FindFirstChild("UIStrokeClr")
		if gd2 and gd2:IsA("UIGradient") then gd2.Color = ColorSequence.new(Color3.fromRGB(150, 0, 255), Color3.fromRGB(190, 95, 255)) end
		if s1 and s1:IsA("UIStroke") then s1.Color = Color3.fromRGB(42, 0, 72) end
		if s2 and s2:IsA("UIStroke") then s2.Color = Color3.fromRGB(210, 160, 255) end
		local im = b:FindFirstChild("ImageLabel")
		if im and type(gi) == "string" then im.Image = gi end
		b.Parent = rb
		st.cn[#st.cn + 1] = b.Activated:Connect(function() if W.Main.Visible then W:Hide() else W:Show() end end)
		task.spawn(pcall, function() require(rs.Client.UI.VFX.ButtonFX)(b) end)
	end
end
