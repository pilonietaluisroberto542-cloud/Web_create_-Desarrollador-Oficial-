--[[═══════════════════════════════════════════════════════════════════════════════
  WEB CREATE OFICIAL · v11.6 · ARCHIVO COMPLETO
  Gate de key · bienvenida · temas · under kill · kill all · TP con selección
  ESP en tiempo real · aimbot lock · fly por cámara · chams por categoría
  v11.5: ESP sin lag · escaneo con presupuesto · más diseño
  v11.6: snapshot compartido · aimbot · fly coche · anti dibujos colgados · verde
  Estructura: funciones globales para no reventar el límite de 200 locales
═══════════════════════════════════════════════════════════════════════════════]]

print("[WEB CREATE] iniciando v11.6")

local BOOT, BOOTERR = xpcall(function()

-- ─────────────────────────────────────────────── servicios
local cloneref = cloneref or function(o) return o end
local Players    = cloneref(game:GetService("Players"))
local RunService = cloneref(game:GetService("RunService"))
local UIS        = cloneref(game:GetService("UserInputService"))
local Tween      = cloneref(game:GetService("TweenService"))
local Lighting   = cloneref(game:GetService("Lighting"))
local VU         = cloneref(game:GetService("VirtualUser"))
local Http       = cloneref(game:GetService("HttpService"))
local MPS        = cloneref(game:GetService("MarketplaceService"))
local Stats      = cloneref(game:GetService("Stats"))
local LP         = Players.LocalPlayer

pcall(function() if setthreadidentity then setthreadidentity(8) end end)
if _G.__WC then pcall(function() _G.__WC.unload() end) end
pcall(function() math.randomseed(os.time() + math.floor(os.clock() * 1000)) end)

local HAS_DRAW  = type(Drawing) == "table" and type(Drawing.new) == "function"
local HAS_HOOK  = type(hookmetamethod) == "function" and type(newcclosure) == "function"
local HAS_TOUCH = type(firetouchinterest) == "function"

function guiParent()
    if gethui then local ok, h = pcall(gethui) if ok and h then return h end end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then return cg end
    return nil
end

function safeParent(inst)
    local p = guiParent()
    if p then
        if pcall(function() inst.Parent = p end) then return true end
    end
    local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui", 5)
    if pg then
        if pcall(function() inst.Parent = pg end) then return true end
    end
    return false
end

-- ─────────────────────────────────────────────── utilidades
function safe(fn, ...)
    local r = table.pack(pcall(fn, ...))
    if not r[1] then return nil end
    return table.unpack(r, 2, r.n)
end
function clamp(v, a, b) if v < a then return a elseif v > b then return b end return v end
function rnd(v) return math.floor(v + 0.5) end
function round2(v) return math.floor(v * 100 + 0.5) / 100 end
function getChar() return LP.Character or LP.CharacterAdded:Wait() end
function getHRP() local c = LP.Character return c and c:FindFirstChild("HumanoidRootPart") end
function getHum() local c = LP.Character return c and c:FindFirstChildOfClass("Humanoid") end
function alive() local h = getHum() return h and h.Health > 0 end
function dist3(a, b) return (a - b).Magnitude end
function isPlayerModel(m) return Players:GetPlayerFromCharacter(m) ~= nil end

-- ─────────────────────────────────────────────── avatar (sin bloquear)
AVATAR_FILE     = "webcreate_avatar.png"
AVATAR_URL      = "https://raw.githubusercontent.com/pilonietaluisroberto542-cloud/WEBCREATEV5.2/c9e94e8c1dfca81706a1807f53557ffdfcec59e1/webcreate_avatar.png"
AVATAR_FALLBACK = "rbxassetid://13347535978"

function loadAvatarCached()
    if getcustomasset and isfile and isfile(AVATAR_FILE) then
        local ok, a = pcall(getcustomasset, AVATAR_FILE)
        if ok and a then return a end
    end
    return AVATAR_FALLBACK
end

local ping, fps, frames = 0, 0, 0
task.spawn(function()
    while true do
        task.wait(2)
        pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
    end
end)
pcall(function() RunService.RenderStepped:Connect(function() frames = frames + 1 end) end)
task.spawn(function() while true do task.wait(1) fps = frames frames = 0 end end)

-- ─────────────────────────────────────────────── config
FILE = "webcreate_v11.json"
local CFG = {
    silent = false, part = "Head", aimFov = 180, chance = 100,
    visibleOnly = false, team = true, players = true, npcs = true,
    trigger = false, priority = "Ángulo", prediction = 0.1, smoothing = 0,
    aimbot = false, aimbotFov = 260, aimbotSmooth = 0.22, aimbotPart = "Head", aimbotVis = true,
    expander = 0, sticky = true, ignoreDead = true,
    aura = false, auraRange = 20, auraDelay = 0.12,
    autoKill = false, autoKillRange = 150,
    underKill = false, underKillRange = 400, underDepth = 6, underReturn = true,
    esp = false, box = true, name = true, dist = true, hp = true, hpText = true,
    angle = false, height = false, weapon = false, tracer = false, arrow = false,
    fillBox = false, espMax = 1200, espPlayers = true, espNpcs = true, espGreen = true,
    chams = false, visColor = true, fovCircle = false, fovSize = 200,
    chamsEnemy = true, chamsAlly = true, chamsNpc = true,
    objChams = false, objRange = 250, objMax = 200,
    objGold = true, objCoal = true, objBarrel = true, objGun = true, objFood = true, objHouse = true,
    glow = true, corners = true, softEsp = false,
    fullbright = false, nofog = false,
    speed = 16, jump = 50, fov = 70,
    fly = false, flySpeed = 55, safeFly = true, flyReturn = false,
    noclip = false, infJump = false, bhop = false,
    tpOffset = 4, tpDelay = 0.12, tpAnchor = true, clickTp = false,
    god = false, shield = false, autoHeal = false, freezeHP = false,
    antiAfk = false, antiVoid = false,
    accent = Color3.fromRGB(228, 26, 26), bg = Color3.fromRGB(34, 12, 48),
    bg2 = Color3.fromRGB(9, 3, 14), text = Color3.fromRGB(255, 255, 255),
    radius = 12, thickness = 2, opacity = 0,
    avatar = AVATAR_FALLBACK,
    game = "Universal",
}

if writefile and readfile and isfile then
    pcall(function()
        if isfile(FILE) then
            local d = Http:JSONDecode(readfile(FILE))
            for k, v in pairs(d) do
                if CFG[k] ~= nil and type(v) == type(CFG[k]) then
                    if typeof(v) == "Color3" then
                        CFG[k] = Color3.new(v.R or 1, v.G or 1, v.B or 1)
                    else
                        CFG[k] = v
                    end
                end
            end
        end
    end)
end
function saveCfg()
    if not writefile then return end
    pcall(function()
        local o = {}
        for k, v in pairs(CFG) do
            if typeof(v) == "Color3" then o[k] = { R = v.R, G = v.G, B = v.B }
            elseif type(v) ~= "table" and type(v) ~= "Instance" then o[k] = v end
        end
        writefile(FILE, Http:JSONEncode(o))
    end)
end

-- ─────────────────────────────────────────────── notificaciones
local queue = {}
function notify(t) queue[#queue + 1] = tostring(t) end

-- ─────────────────────────────────────────────── escáner + snapshot
local npcs = {}
local allyCache = setmetatable({}, { __mode = "k" })
local visCache = setmetatable({}, { __mode = "k" })
local snap, snapTime = nil, 0

function snapshot()
    if snap and os.clock() - snapTime < 5 then return snap end
    snap = workspace:GetDescendants()
    snapTime = os.clock()
    return snap
end

function isAlly(m)
    if not m or m == LP.Character then return true end
    local pl = Players:GetPlayerFromCharacter(m)
    if pl then return pl.Team ~= nil and LP.Team ~= nil and pl.Team == LP.Team end
    local c = allyCache[m]
    if c and os.clock() - c.t < 0.6 then return c.v end
    local v = false
    for _, a in ipairs({ "Owner", "OwnerId", "Master", "Summoner", "Creator" }) do
        local at = m:GetAttribute(a)
        if at then
            if typeof(at) == "Instance" then v = at == LP or at == LP.Character
            elseif type(at) == "number" then v = at == LP.UserId
            elseif type(at) == "string" then v = at == LP.Name end
        end
    end
    allyCache[m] = { v = v, t = os.clock() }
    return v
end

function scanNpcs()
    local f = {}
    for _, d in ipairs(snapshot()) do
        if d.Parent and d:IsA("Humanoid") and d.Health > 0 then
            local m = d.Parent
            if m and m:IsA("Model") and not isPlayerModel(m) and m ~= LP.Character then
                if m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart then f[m] = true end
            end
        end
    end
    npcs = f
end

function rootOf(m) return m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart end

local rayP = RaycastParams.new()
pcall(function() rayP.FilterType = Enum.RaycastFilterType.Exclude end)

function visible(m, part)
    local c = visCache[m]
    if c and os.clock() - c.t < 0.22 then return c.v end
    local v = false
    pcall(function()
        rayP.FilterDescendantsInstances = { LP.Character, m }
        v = workspace:Raycast(workspace.CurrentCamera.CFrame.Position, part.Position - workspace.CurrentCamera.CFrame.Position, rayP) == nil
    end)
    visCache[m] = { v = v, t = os.clock() }
    return v
end

function candidates()
    local out, my = {}, getHRP()
    if not my then return out end
    if CFG.players then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local h = p.Character:FindFirstChildOfClass("Humanoid")
                local r = rootOf(p.Character)
                if h and r and (not CFG.ignoreDead or h.Health > 0) and (not CFG.team or not isAlly(p.Character)) then
                    out[#out + 1] = { model = p.Character, hum = h, root = r, pl = p, d = dist3(r.Position, my.Position) }
                end
            end
        end
    end
    if CFG.npcs then
        for m in pairs(npcs) do
            if m.Parent then
                local h = m:FindFirstChildOfClass("Humanoid")
                local r = rootOf(m)
                if h and r and (not CFG.ignoreDead or h.Health > 0) and not isAlly(m) then
                    out[#out + 1] = { model = m, hum = h, root = r, d = dist3(r.Position, my.Position) }
                end
            end
        end
    end
    table.sort(out, function(a, b) return a.d < b.d end)
    return out
end

local candCache, candTime = {}, 0
function candidatesCached()
    if os.clock() - candTime > 0.1 then
        candCache = candidates()
        candTime = os.clock()
    end
    return candCache
end

function enemies()
    local out = {}
    for _, c in ipairs(candidates()) do
        if not c.pl then out[#out + 1] = c end
    end
    return out
end

task.spawn(function()
    while true do
        task.wait(2)
        if CFG.npcs or CFG.chams or CFG.chamsNpc or CFG.esp or CFG.aimbot then pcall(scanNpcs) end
    end
end)

-- ─────────────────────────────────────────────── hitbox
local hbFolder = Instance.new("Folder")
hbFolder.Name = "WC_Hitbox"
pcall(function() hbFolder.Parent = workspace end)

function setExpander(size)
    for _, c in ipairs(hbFolder:GetChildren()) do c:Destroy() end
    if size <= 0 then return end
    for _, e in ipairs(candidates()) do
        local hb = Instance.new("Part")
        hb.Size = Vector3.new(size, size, size)
        hb.Transparency = 1
        hb.CanCollide = false
        hb.CanQuery = false
        hb.Massless = true
        hb.Parent = hbFolder
        local w = Instance.new("Weld")
        w.Part0 = e.root
        w.Part1 = hb
        w.Parent = hb
        hb.CFrame = e.root.CFrame
    end
end

-- ─────────────────────────────────────────────── chams de personajes
local chamFolder = Instance.new("Folder")
chamFolder.Name = "WC_Chams"
pcall(function() chamFolder.Parent = workspace end)
local chams = {}

function clearChams()
    for m, h in pairs(chams) do if h then pcall(function() h:Destroy() end) end chams[m] = nil end
end

function chamTargets()
    local out, my = {}, getHRP()
    if not my then return out end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local h = p.Character:FindFirstChildOfClass("Humanoid")
            local r = rootOf(p.Character)
            if h and r and h.Health > 0 then
                local ally = isAlly(p.Character)
                if (ally and CFG.chamsAlly) or (not ally and CFG.chamsEnemy) then
                    out[#out + 1] = { model = p.Character, hum = h, root = r, ally = ally, pl = p, d = dist3(r.Position, my.Position) }
                end
            end
        end
    end
    for m in pairs(npcs) do
        if m.Parent then
            local h = m:FindFirstChildOfClass("Humanoid")
            local r = rootOf(m)
            if h and r and h.Health > 0 then
                local ally = isAlly(m)
                if (ally and CFG.chamsAlly) or (not ally and CFG.chamsNpc) then
                    out[#out + 1] = { model = m, hum = h, root = r, ally = ally, d = dist3(r.Position, my.Position) }
                end
            end
        end
    end
    table.sort(out, function(a, b) return a.d < b.d end)
    return out
end

function refreshChams()
    if not CFG.chams then if next(chams) then clearChams() end return end
    local keep, n = {}, 0
    for _, c in ipairs(chamTargets()) do
        n = n + 1
        if n > 60 or c.d > CFG.espMax then break end
        keep[c.model] = true
        local h = chams[c.model]
        if not h or not h.Parent then
            h = Instance.new("Highlight")
            h.Parent = chamFolder
            h.FillTransparency = 0.55
            h.OutlineTransparency = 0.15
            pcall(function() h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop end)
            chams[c.model] = h
        end
        h.Adornee = c.model
        local col
        if CFG.visColor then
            local p = c.model:FindFirstChild("Head") or c.root
            col = visible(c.model, p) and Color3.fromRGB(90, 255, 140) or Color3.fromRGB(255, 85, 85)
        elseif c.ally then
            col = Color3.fromRGB(70, 160, 255)
        elseif c.pl then
            col = Color3.fromRGB(255, 70, 70)
        else
            col = Color3.fromRGB(90, 255, 140)
        end
        h.FillColor = col
        h.OutlineColor = col
    end
    for m, h in pairs(chams) do if not keep[m] then pcall(function() h:Destroy() end) chams[m] = nil end end
end

-- ─────────────────────────────────────────────── chams de objetos
local objChamFolder = Instance.new("Folder")
objChamFolder.Name = "WC_ObjChams"
pcall(function() objChamFolder.Parent = workspace end)
local objChams = {}
local objPool, objPoolTime = {}, 0

OBJ_CATS = {
    { key = "objGold",   col = Color3.fromRGB(255, 205, 60),  pats = { "gold", "oro", "coin", "moneda", "bond", "money", "cash", "lingote", "ingot" } },
    { key = "objCoal",   col = Color3.fromRGB(140, 140, 155), pats = { "coal", "carbon", "carbón", "ore", "mineral", "rock", "stone", "iron", "hierro", "cobre", "copper", "crystal", "cristal" } },
    { key = "objBarrel", col = Color3.fromRGB(255, 130, 40),  pats = { "barrel", "barril", "crate", "caja", "chest", "cofre", "container", "box", "cajon", "cajón" } },
    { key = "objGun",    col = Color3.fromRGB(80, 220, 255),  pats = { "gun", "rifle", "weapon", "pistol", "shotgun", "arma", "ammo", "bullet", "knife", "sword", "revolver", "musket" } },
    { key = "objFood",   col = Color3.fromRGB(130, 255, 130), pats = { "food", "apple", "meat", "can", "bottle", "water", "potion", "comida", "bread", "pan" } },
    { key = "objHouse",  col = Color3.fromRGB(185, 215, 255), pats = { "house", "casa", "building", "edificio", "wall", "pared", "door", "puerta", "window", "ventana", "roof", "techo", "floor", "piso", "fence", "cerca", "tent", "tienda" } },
}

function objAny()
    return CFG.objGold or CFG.objCoal or CFG.objBarrel or CFG.objGun or CFG.objFood or CFG.objHouse
end

function clearObjChams()
    for k, h in pairs(objChams) do pcall(function() h:Destroy() end) objChams[k] = nil end
    objPool = {}
end

function objScan()
    if not CFG.objChams or not objAny() then objPool = {} return end
    if #objPool > 0 and os.clock() - objPoolTime < 5 then return end
    local hrp = getHRP()
    if not hrp then return end
    local out = {}
    for _, d in ipairs(snapshot()) do
        if d.Parent and d:IsA("BasePart") and d ~= hrp then
            local nm = d.Name:lower()
            local found = false
            for _, cat in ipairs(OBJ_CATS) do
                if CFG[cat.key] then
                    for _, p in ipairs(cat.pats) do
                        if nm:find(p) then
                            out[#out + 1] = { part = d, col = cat.col }
                            found = true
                            break
                        end
                    end
                end
                if found then break end
            end
            if #out >= CFG.objMax then break end
        end
    end
    objPool = out
    objPoolTime = os.clock()
end

function refreshObjChams()
    if not CFG.objChams or not objAny() then
        if next(objChams) then clearObjChams() end
        return
    end
    local hrp = getHRP()
    if not hrp then return end
    local keep = {}
    for _, item in ipairs(objPool) do
        local d = item.part
        if d and d.Parent and dist3(d.Position, hrp.Position) <= CFG.objRange then
            keep[d] = true
            local h = objChams[d]
            if not h or not h.Parent then
                h = Instance.new("Highlight")
                h.Parent = objChamFolder
                h.FillTransparency = 0.6
                h.OutlineTransparency = 0
                h.FillColor = item.col
                h.OutlineColor = item.col
                pcall(function() h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop end)
                objChams[d] = h
            end
            h.Adornee = d
        end
    end
    for k, h in pairs(objChams) do if not keep[k] then pcall(function() h:Destroy() end) objChams[k] = nil end end
end

-- ─────────────────────────────────────────────── ESP
local espHolder = Instance.new("Folder")
espHolder.Name = "WC_ESP"
safeParent(espHolder)
local espMap = {}

function newEsp()
    local e = {}
    if HAS_DRAW then
        e.glow = safe(Drawing.new, "Square")
        e.box = safe(Drawing.new, "Square")
        e.fill = safe(Drawing.new, "Square")
        e.c = {}
        for i = 1, 8 do e.c[i] = safe(Drawing.new, "Line") end
        e.nm = safe(Drawing.new, "Text")
        e.ds = safe(Drawing.new, "Text")
        e.hpT = safe(Drawing.new, "Text")
        e.ang = safe(Drawing.new, "Text")
        e.hgt = safe(Drawing.new, "Text")
        e.wp = safe(Drawing.new, "Text")
        e.hb = safe(Drawing.new, "Square")
        e.hf = safe(Drawing.new, "Square")
        e.ln = safe(Drawing.new, "Line")
        pcall(function()
            if e.box then e.box.Filled = false e.box.Thickness = 1 end
            if e.glow then e.glow.Filled = false e.glow.Thickness = 3 e.glow.Transparency = 0.9 end
            if e.fill then e.fill.Filled = true e.fill.Thickness = 1 e.fill.Transparency = 0.86 end
            for _, l in ipairs(e.c) do if l then l.Thickness = 1.4 l.Transparency = 0.1 end end
            if e.hb then e.hb.Filled = true e.hb.Color = Color3.new(0, 0, 0) e.hb.Transparency = 0.55 end
            if e.hf then e.hf.Filled = true e.hf.Transparency = 0.1 end
            if e.ln then e.ln.Thickness = 1 e.ln.Transparency = 0.55 end
        end)
        pcall(function()
            for _, t in ipairs({ e.nm, e.ds, e.hpT, e.ang, e.hgt, e.wp }) do
                if t then
                    t.Center = true
                    t.Outline = true
                    t.OutlineColor = Color3.new(0, 0, 0)
                    t.Transparency = 0.12
                end
            end
        end)
        if e.nm then pcall(function() e.nm.Size = 12 end) end
        for _, t in ipairs({ e.ds, e.hpT, e.ang, e.hgt, e.wp }) do
            if t then pcall(function() t.Size = 10 end) end
        end
    else
        e.g = Instance.new("BillboardGui")
        e.g.Size = UDim2.fromOffset(150, 56)
        e.g.AlwaysOnTop = true
        e.g.ResetOnSpawn = false
        e.g.Parent = espHolder
        e.t = Instance.new("TextLabel")
        e.t.BackgroundTransparency = 1
        e.t.Size = UDim2.fromScale(1, 1)
        e.t.Font = Enum.Font.GothamBold
        e.t.TextSize = 11
        e.t.TextStrokeTransparency = 0.4
        e.t.TextWrapped = true
        e.t.Parent = e.g
    end
    return e
end

function delEsp(e)
    for _, v in pairs(e) do
        if type(v) == "table" then
            for _, d in pairs(v) do
                if d then
                    if d.Visible ~= nil then pcall(function() d.Visible = false end) end
                    if d.Remove then pcall(d.Remove, d)
                    elseif d.Destroy then pcall(d.Destroy, d) end
                end
            end
        elseif v ~= nil and type(v) ~= "number" then
            if v.Visible ~= nil then pcall(function() v.Visible = false end) end
            if v.Remove then pcall(v.Remove, v)
            elseif v.Destroy then pcall(v.Destroy, v) end
        end
    end
end

function hideEsp(e)
    for _, v in pairs(e) do
        if type(v) == "table" then
            for _, d in pairs(v) do if d and d.Visible ~= nil then pcall(function() d.Visible = false end) end end
        elseif v and type(v) ~= "number" and v.Visible ~= nil then
            pcall(function() v.Visible = false end)
        end
    end
end

function weaponOf(m)
    local t = m:FindFirstChildOfClass("Tool")
    return t and t.Name or ""
end

function drawCorners(e, x, y, w, h, len, on, col)
    for i = 1, 8 do
        local l = e.c[i]
        if l then
            l.Visible = on
            if on then l.Color = col end
        end
    end
    if not on then return end
    local segs = {
        { x, y, x + len, y }, { x, y, x, y + len },
        { x + w, y, x + w - len, y }, { x + w, y, x + w, y + len },
        { x, y + h, x + len, y + h }, { x, y + h, x, y + h - len },
        { x + w, y + h, x + w - len, y + h }, { x + w, y + h, x + w, y + h - len },
    }
    for i, s in ipairs(segs) do
        local l = e.c[i]
        if l then
            l.From = Vector2.new(s[1], s[2])
            l.To = Vector2.new(s[3], s[4])
        end
    end
end

function refreshEsp(dt)
    if not CFG.esp then
        if next(espMap) then
            for m, e in pairs(espMap) do delEsp(e) end
            espMap = {}
        end
        return
    end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local vp = cam.ViewportSize
    local keep, i = {}, 0
    local my = getHRP()
    local k = CFG.softEsp and clamp(dt * 26, 0.15, 1) or 1
    for _, c in ipairs(candidatesCached()) do
        i = i + 1
        if i > 90 then break end
        local e = espMap[c.model]
        if c.d > CFG.espMax or not c.model.Parent then
            if e then hideEsp(e) end
        else
            keep[c.model] = true
            if not e then e = newEsp() espMap[c.model] = e end
            local col
            if CFG.espGreen then
                col = c.pl and Color3.fromRGB(120, 255, 140) or Color3.fromRGB(60, 255, 120)
            else
                col = c.pl and CFG.accent or Color3.fromRGB(155, 255, 195)
            end
            if HAS_DRAW then
                local top, on = cam:WorldToViewportPoint(c.root.Position + Vector3.new(0, 3.2, 0))
                local bot = cam:WorldToViewportPoint(c.root.Position - Vector3.new(0, 3.2, 0))
                if on and e.box then
                    local h = math.abs(bot.Y - top.Y)
                    local w = h * 0.58
                    local tx, ty = top.X - w * 0.5, top.Y
                    if not e.rx or k >= 1 then
                        e.rx, e.ry, e.rw, e.rh = tx, ty, w, h
                    else
                        e.rx = e.rx + (tx - e.rx) * k
                        e.ry = e.ry + (ty - e.ry) * k
                        e.rw = e.rw + (w - e.rw) * k
                        e.rh = e.rh + (h - e.rh) * k
                    end
                    local x, y, bw, bh = e.rx, e.ry, e.rw, e.rh
                    local len = math.min(bw, bh) * 0.22

                    e.box.Visible, e.box.Color, e.box.Transparency = CFG.box, col, 0.42
                    e.box.Position, e.box.Size = Vector2.new(x, y), Vector2.new(bw, bh)

                    if e.glow then
                        e.glow.Visible = CFG.glow and CFG.box
                        if e.glow.Visible then
                            e.glow.Color = col
                            e.glow.Position = Vector2.new(x - 1, y - 1)
                            e.glow.Size = Vector2.new(bw + 2, bh + 2)
                        end
                    end

                    drawCorners(e, x, y, bw, bh, len, CFG.corners and CFG.box, col)

                    if e.fill then
                        e.fill.Visible = CFG.fillBox
                        if CFG.fillBox then
                            e.fill.Color = col
                            e.fill.Position, e.fill.Size = Vector2.new(x, y), Vector2.new(bw, bh)
                        end
                    end

                    if e.nm then
                        e.nm.Visible, e.nm.Color, e.nm.Position = CFG.name, col, Vector2.new(top.X, y - 15)
                        e.nm.Text = c.model.Name
                    end

                    if e.ds then
                        e.ds.Visible, e.ds.Color, e.ds.Position = CFG.dist, col, Vector2.new(top.X, y + bh + 2)
                        e.ds.Text = rnd(c.d) .. "m"
                    end

                    if e.hpT then
                        e.hpT.Visible, e.hpT.Color, e.hpT.Position = CFG.hpText, col, Vector2.new(top.X, y + bh + 12)
                        e.hpT.Text = rnd(c.hum.Health) .. "/" .. rnd(c.hum.MaxHealth)
                    end

                    if e.ang then
                        e.ang.Visible = CFG.angle
                        if CFG.angle and my then
                            e.ang.Color = col
                            e.ang.Position = Vector2.new(top.X, y - 26)
                            e.ang.Text = rnd(math.deg(math.atan2(c.root.Position.Z - my.Position.Z, c.root.Position.X - my.Position.X))) .. "°"
                        end
                    end

                    if e.hgt then
                        e.hgt.Visible = CFG.height
                        if CFG.height and my then
                            e.hgt.Color = col
                            e.hgt.Position = Vector2.new(top.X, y - 37)
                            e.hgt.Text = (c.root.Position.Y > my.Position.Y and "+" or "") .. rnd(c.root.Position.Y - my.Position.Y) .. "y"
                        end
                    end

                    if e.wp then
                        e.wp.Visible = CFG.weapon
                        if CFG.weapon then
                            e.wp.Color = col
                            e.wp.Position = Vector2.new(top.X, y + bh + 22)
                            e.wp.Text = weaponOf(c.model)
                        end
                    end

                    if e.hb and e.hf then
                        e.hb.Visible, e.hf.Visible = CFG.hp, CFG.hp
                        if CFG.hp then
                            local ratio = clamp(c.hum.Health / math.max(c.hum.MaxHealth, 1), 0, 1)
                            e.hb.Position, e.hb.Size = Vector2.new(x - 5, y), Vector2.new(2, bh)
                            e.hf.Position, e.hf.Size = Vector2.new(x - 5, y + bh * (1 - ratio)), Vector2.new(2, bh * ratio)
                            e.hf.Color = Color3.fromRGB(255, 80, 80):Lerp(Color3.fromRGB(110, 255, 150), ratio)
                        end
                    end

                    if e.ln then
                        e.ln.Visible = CFG.tracer
                        if CFG.tracer then
                            e.ln.From = Vector2.new(vp.X * 0.5, vp.Y)
                            e.ln.To = Vector2.new(top.X, y + bh)
                            e.ln.Color = col
                        end
                    end
                    e.goneAt = nil
                else
                    hideEsp(e)
                end
            elseif e.g then
                e.g.Adornee = c.root
                e.t.TextColor3 = col
                local p = {}
                if CFG.name then p[#p + 1] = c.model.Name end
                if CFG.dist then p[#p + 1] = rnd(c.d) .. "m" end
                if CFG.hp then p[#p + 1] = rnd(c.hum.Health) .. "hp" end
                e.t.Text = table.concat(p, "  ")
            end
        end
    end
    for m, e in pairs(espMap) do
        if not keep[m] then
            hideEsp(e)
            if not e.goneAt then e.goneAt = os.clock() end
            if os.clock() - e.goneAt > 1 then delEsp(e) espMap[m] = nil end
        end
    end
end

-- ─────────────────────────────────────────────── aim (silent)
local aimTarget
function pickTarget()
    local my = getHRP()
    if not my then return nil end
    local best, bs = nil, math.huge
    local mouse = UIS:GetMouseLocation()
    for _, c in ipairs(candidates()) do
        if c.d <= CFG.espMax then
            local part = c.model:FindFirstChild(CFG.part) or c.root
            if part then
                local sp, on = workspace.CurrentCamera:WorldToViewportPoint(part.Position)
                if on then
                    local a = (Vector2.new(sp.X, sp.Y) - mouse).Magnitude
                    if a <= CFG.aimFov then
                        local pass = true
                        if CFG.visibleOnly then pass = visible(c.model, part) end
                        if pass then
                            local score = a
                            if CFG.priority == "Distancia" then score = c.d
                            elseif CFG.priority == "Vida" then score = c.hum.Health end
                            if score < bs then
                                local pred = part.Position
                                if CFG.prediction > 0 then
                                    pred = pred + c.root.AssemblyLinearVelocity * (c.d / 500) * CFG.prediction
                                end
                                best, bs = { model = c.model, part = part, pos = pred, hum = c.hum }, score
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

function chanceOk() return CFG.chance >= 100 or math.random(1, 100) <= CFG.chance end

if HAS_HOOK then
    pcall(function()
        local oldNC
        oldNC = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local m = getnamecallmethod()
            if CFG.silent and aimTarget and chanceOk() then
                if self == workspace and m == "Raycast" then
                    local a = table.pack(...)
                    if typeof(a[1]) == "Vector3" and typeof(a[2]) == "Vector3" then
                        a[2] = (aimTarget.pos - a[1]).Unit * a[2].Magnitude
                        if setnamecallmethod then setnamecallmethod("Raycast") end
                        return oldNC(self, table.unpack(a, 1, a.n))
                    end
                elseif m == "FindPartOnRay" or m == "FindPartOnRayWithIgnoreList" then
                    local a = table.pack(...)
                    local r = a[1]
                    if typeof(r) == "Ray" then
                        a[1] = Ray.new(r.Origin, (aimTarget.pos - r.Origin).Unit * r.Direction.Magnitude)
                        if setnamecallmethod then setnamecallmethod(m) end
                        return oldNC(self, table.unpack(a, 1, a.n))
                    end
                end
            end
            return oldNC(self, ...)
        end))
        local oldIdx
        oldIdx = hookmetamethod(game, "__index", newcclosure(function(self, k)
            if CFG.silent and aimTarget and chanceOk() then
                if self == UIS and k == "GetMouseLocation" then
                    local sp = workspace.CurrentCamera:WorldToViewportPoint(aimTarget.pos)
                    if sp then return Vector2.new(sp.X, sp.Y) end
                elseif self == LP:GetMouse() then
                    if k == "Hit" then return CFrame.new(aimTarget.pos) end
                    if k == "Target" then return aimTarget.part end
                end
            end
            return oldIdx(self, k)
        end))
    end)
end

task.spawn(function()
    while true do
        task.wait(0.04)
        if CFG.silent or CFG.aura or CFG.autoKill or CFG.underKill then
            if CFG.sticky and aimTarget and aimTarget.model.Parent and aimTarget.hum.Health > 0 then
                local p = aimTarget.model:FindFirstChild(CFG.part) or aimTarget.hum.Parent:FindFirstChild("HumanoidRootPart")
                if p then aimTarget.part, aimTarget.pos = p, p.Position end
            else
                aimTarget = pickTarget()
            end
        else
            aimTarget = nil
        end
        if CFG.trigger and aimTarget and alive() then
            local t = LP.Character and LP.Character:FindFirstChildOfClass("Tool")
            if t then safe(function() t:Activate() end) end
        end
    end
end)

-- ─────────────────────────────────────────────── aimbot lock (cabeza)
local aimbotTarget
function pickAimTarget()
    local my = getHRP()
    if not my then return nil end
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local center = cam.ViewportSize * 0.5
    local best, bs = nil, math.huge
    for _, c in ipairs(candidates()) do
        if c.d <= CFG.espMax then
            local part = c.model:FindFirstChild(CFG.aimbotPart) or c.model:FindFirstChild("Head") or c.root
            if part then
                local sp, on = cam:WorldToViewportPoint(part.Position)
                if on then
                    local a = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if a <= CFG.aimbotFov and a < bs then
                        if (not CFG.aimbotVis) or visible(c.model, part) then
                            best, bs = { model = c.model, part = part, hum = c.hum }, a
                        end
                    end
                end
            end
        end
    end
    return best
end

function aimbotStep(dt)
    if not CFG.aimbot then
        aimbotTarget = nil
        return
    end
    local cam = workspace.CurrentCamera
    if not cam then return end
    if aimbotTarget then
        local ok = aimbotTarget.model.Parent and aimbotTarget.hum.Health > 0
        if ok then
            local my = getHRP()
            if my and dist3(aimbotTarget.model:GetPivot().Position, my.Position) > CFG.espMax then ok = false end
        end
        if not ok then aimbotTarget = nil end
    end
    if not aimbotTarget then aimbotTarget = pickAimTarget() end
    if not aimbotTarget then return end
    local part = aimbotTarget.model:FindFirstChild(CFG.aimbotPart) or aimbotTarget.model:FindFirstChild("Head")
    if not part then part = aimbotTarget.part end
    if not part or not part.Parent then return end
    local goal = CFrame.lookAt(cam.CFrame.Position, part.Position)
    if CFG.aimbotSmooth <= 0 then
        cam.CFrame = goal
    else
        cam.CFrame = cam.CFrame:Lerp(goal, clamp(dt / math.max(CFG.aimbotSmooth, 0.01), 0, 1))
    end
end

-- ─────────────────────────────────────────────── equipar / aura
function equipBest()
    local c = LP.Character
    if not c then return nil end
    local cur = c:FindFirstChildOfClass("Tool")
    if cur then return cur end
    local bp = LP:FindFirstChild("Backpack")
    local hum = c:FindFirstChildOfClass("Humanoid")
    if bp and hum then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") then
                safe(function() hum:EquipTool(t) end)
                return t
            end
        end
    end
    return nil
end

task.spawn(function()
    while true do
        task.wait(CFG.auraDelay)
        if CFG.aura and alive() then
            local tool = equipBest()
            if tool then
                for _, c in ipairs(candidates()) do
                    if c.d <= CFG.auraRange then
                        safe(function() tool:Activate() end)
                        safe(function() c.hum:TakeDamage(0) end)
                    end
                end
            end
        end
    end
end)

-- ─────────────────────────────────────────────── teleport universal
local tpSaved

function tpTo(pos, quiet)
    local char = LP.Character
    local hrp = getHRP()
    if not char or not hrp then notify("sin personaje") return false end
    local goal = CFrame.new(pos)
    local wasAnchored = hrp.Anchored
    local hum = getHum()
    if CFG.tpAnchor then
        hrp.Anchored = true
        hrp.CanCollide = false
    end
    for _ = 1, (CFG.tpAnchor and 3 or 2) do
        safe(function() char:PivotTo(goal) end)
        hrp.CFrame = goal
        task.wait(0.03)
    end
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    if CFG.tpAnchor then
        hrp.Anchored = wasAnchored
        hrp.CanCollide = true
    end
    if hum then safe(function() hum:ChangeState(Enum.HumanoidStateType.Freefall) end) end
    if not quiet then notify("tp listo") end
    return true
end

function tpSide(pos)
    local my = getHRP()
    local off = Vector3.new(0, 3, 0)
    if my then
        local dir = my.Position - pos
        if dir.Magnitude > 0.1 then off = dir.Unit * CFG.tpOffset + Vector3.new(0, 3, 0) end
    end
    return pos + off
end

function tpToPlayer(p)
    if not p or not p.Character then notify("sin personaje") return end
    local r = rootOf(p.Character)
    if not r then notify("sin posición") return end
    tpTo(tpSide(r.Position))
end

function tpToModel(m)
    local r = m and rootOf(m)
    if not r then notify("sin posición") return end
    tpTo(tpSide(r.Position))
end

function tpAllPlayers()
    local list = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and rootOf(p.Character) then list[#list + 1] = p end
    end
    if #list == 0 then notify("sin jugadores") return end
    notify("tp a " .. #list .. " jugadores")
    task.spawn(function()
        for _, p in ipairs(list) do
            if p.Character then tpToPlayer(p) end
            task.wait(CFG.tpDelay)
        end
    end)
end

function tpNearestEnemy()
    local list = enemies()
    if #list == 0 then notify("sin enemigos") return end
    tpToModel(list[1].model)
end

function tpAllEnemies()
    local list = enemies()
    if #list == 0 then notify("sin enemigos") return end
    notify("tp a " .. #list .. " enemigos")
    task.spawn(function()
        for _, c in ipairs(list) do
            if c.model.Parent then tpToModel(c.model) end
            task.wait(CFG.tpDelay)
        end
    end)
end

-- ─────────────────────────────────────────────── kill all
function killAll(st)
    local list = candidates()
    if #list == 0 then if st then st("nadie cerca") end return end
    task.spawn(function()
        local done = 0
        for _, c in ipairs(list) do
            local my = getHRP()
            if my and c.hum.Health > 0 then
                my.CFrame = c.root.CFrame * CFrame.new(0, 0, 3)
                task.wait(0.03)
                local tool = equipBest()
                if tool then
                    for _ = 1, 8 do
                        safe(function() tool:Activate() end)
                        task.wait(0.018)
                    end
                end
                safe(function() c.hum:TakeDamage(math.max(c.hum.MaxHealth * 2, 5000)) end)
                done = done + 1
            end
        end
        if st then st("kill all: " .. done) end
    end)
end

-- ─────────────────────────────────────────────── auto-kill
task.spawn(function()
    local busy = false
    while true do
        task.wait(0.12)
        if CFG.autoKill and not busy and alive() then
            busy = true
            task.spawn(function()
                for _, c in ipairs(candidates()) do
                    if not CFG.autoKill then break end
                    if c.d <= CFG.autoKillRange and c.hum.Health > 0 then
                        local my = getHRP()
                        if my then
                            my.CFrame = c.root.CFrame * CFrame.new(0, 0, 3)
                            task.wait(0.04)
                            local tool = equipBest()
                            if tool then
                                for _ = 1, 6 do
                                    safe(function() tool:Activate() end)
                                    task.wait(0.025)
                                end
                            end
                            safe(function() c.hum:TakeDamage(c.hum.MaxHealth * 0.5) end)
                        end
                    end
                    task.wait(0.03)
                end
                busy = false
            end)
        end
    end
end)

-- ─────────────────────────────────────────────── UNDER KILL
task.spawn(function()
    local busy = false
    while true do
        task.wait(0.15)
        if CFG.underKill and not busy and alive() then
            busy = true
            task.spawn(function()
                local my = getHRP()
                local origin = my and my.CFrame
                local killed = 0
                for _, c in ipairs(candidates()) do
                    if not CFG.underKill then break end
                    if c.d <= CFG.underKillRange and c.hum.Health > 0 then
                        local m2 = getHRP()
                        if m2 then
                            local p = c.root.Position
                            m2.CFrame = CFrame.new(p.X, p.Y - CFG.underDepth, p.Z)
                            task.wait(0.03)
                            local tool = equipBest()
                            if tool then
                                for _ = 1, 10 do
                                    safe(function() tool:Activate() end)
                                    task.wait(0.02)
                                end
                            else
                                for _ = 1, 6 do
                                    safe(function() c.hum:TakeDamage(math.max(c.hum.MaxHealth * 0.3, 250)) end)
                                    task.wait(0.02)
                                end
                            end
                            safe(function() c.hum:TakeDamage(math.max(c.hum.MaxHealth * 2, 5000)) end)
                            killed = killed + 1
                        end
                    end
                    task.wait(0.02)
                end
                if CFG.underReturn and origin then
                    local m3 = getHRP()
                    if m3 then m3.CFrame = origin end
                end
                notify("under kill: " .. killed)
                busy = false
            end)
        end
    end
end)

-- ─────────────────────────────────────────────── FOV
local fovCircle
if HAS_DRAW then
    pcall(function()
        fovCircle = Drawing.new("Circle")
        fovCircle.Thickness = 1.5
        fovCircle.Filled = false
        fovCircle.NumSides = 48
        fovCircle.Transparency = 0.35
        fovCircle.Visible = false
    end)
end

-- ─────────────────────────────────────────────── movimiento
local bv, flyVert = nil, 0
function stopFly()
    if bv then safe(function() bv:Destroy() end) bv = nil end
    local h = getHum()
    if h then h.PlatformStand = false end
end
function startFly()
    stopFly()
    local hrp = getHRP()
    if not hrp then return end
    bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    bv.Velocity = Vector3.zero
    bv.Parent = hrp
end

pcall(function()
    RunService.RenderStepped:Connect(function(dt)
        if CFG.silent and CFG.smoothing > 0 and aimTarget and not CFG.aimbot then
            local cam = workspace.CurrentCamera
            if cam then
                cam.CFrame = cam.CFrame:Lerp(CFG.lookAt(cam.CFrame.Position, aimTarget.pos), clamp(dt * (30 / CFG.smoothing), 0, 1))
            end
        end
        if CFG.fly then
            local hrp, hum = getHRP(), getHum()
            local cam = workspace.CurrentCamera
            if hrp and hum and cam then
                if not bv or not bv.Parent then startFly() end
                if bv then
                    local cap = CFG.safeFly and math.min(CFG.flySpeed, 120) or CFG.flySpeed
                    local md = hum.MoveDirection
                    local vel
                    if md.Magnitude > 0.05 then
                        local look = cam.CFrame.LookVector
                        local right = cam.CFrame.RightVector
                        vel = (look * md:Dot(look) + right * md:Dot(right)).Unit * cap
                    else
                        vel = Vector3.zero
                    end
                    bv.Velocity = vel + Vector3.new(0, flyVert, 0)
                end
            end
        elseif bv then
            stopFly()
        end
    end)
end)

local underSaved
function setUnderground(on)
    local hrp = getHRP()
    if not hrp then return end
    if on then
        underSaved = hrp.CFrame
        hrp.CFrame = hrp.CFrame * CFrame.new(0, -7, 0)
    elseif underSaved then
        hrp.CFrame = underSaved
        underSaved = nil
    end
end

task.spawn(function()
    while true do
        task.wait(0.2)
        local hum = getHum()
        if hum then
            if hum.WalkSpeed ~= CFG.speed then hum.WalkSpeed = CFG.speed end
            if hum.UseJumpPower and hum.JumpPower ~= CFG.jump then hum.JumpPower = CFG.jump end
        end
        if CFG.infJump and hum and hum:GetState() == Enum.HumanoidStateType.Freefall then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
        if CFG.bhop and hum and hum:GetState() == Enum.HumanoidStateType.Landed then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
        if CFG.noclip and LP.Character then
            for _, p in ipairs(LP.Character:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
            end
        end
    end
end)

-- ─────────────────────────────────────────────── dios
local shield
function updateShield()
    if shield then shield:Destroy() shield = nil end
    if not CFG.shield then return end
    local hrp = getHRP()
    if not hrp or not LP.Character then return end
    local s = Instance.new("Part")
    s.Shape = Enum.PartType.Ball
    s.Size = Vector3.new(9, 9, 9)
    s.Material = Enum.Material.ForceField
    s.Color = CFG.accent
    s.Transparency = 0.5
    s.CanCollide = false
    s.CanQuery = false
    s.Massless = true
    s.Parent = LP.Character
    local w = Instance.new("Weld")
    w.Part0 = hrp
    w.Part1 = s
    w.Parent = s
    s.CFrame = hrp.CFrame
    shield = s
end

function harden(hum)
    if not hum then return end
    hum.MaxHealth = 1e12
    if hum.Health < 1e11 then hum.Health = 1e12 end
    hum.BreakJointsOnDeath = false
    if not hum:GetAttribute("WC") then
        hum:SetAttribute("WC", true)
        hum.HealthChanged:Connect(function(hp)
            if CFG.god and hum.Parent and hp < 1e11 then hum.MaxHealth = 1e12 hum.Health = 1e12 end
        end)
        hum.Died:Connect(function()
            if CFG.god and hum.Parent then
                hum.MaxHealth = 1e12
                hum.Health = 1e12
                safe(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
            end
        end)
    end
end

pcall(function() RunService.Heartbeat:Connect(function() if CFG.god or CFG.freezeHP then harden(getHum()) end end) end)
LP.CharacterAdded:Connect(function(c)
    task.wait(0.6)
    harden(c:FindFirstChildOfClass("Humanoid"))
    if CFG.shield then updateShield() end
end)

task.spawn(function()
    while true do
        task.wait(16)
        if CFG.antiAfk then safe(function() VU:CaptureController() VU:ClickButton2(Vector2.new()) end) end
        if CFG.antiVoid and alive() then
            local hrp = getHRP()
            if hrp and hrp.Position.Y < -90 then hrp.CFrame = CFrame.new(hrp.Position.X, 45, hrp.Position.Z) end
        end
        if CFG.autoHeal then
            local h = getHum()
            if h and h.Health < h.MaxHealth * 0.6 then h.Health = h.MaxHealth end
        end
    end
end)

-- ─────────────────────────────────────────────── herramientas
function copySkin(p)
    if not p or not p.Character or not LP.Character then return false end
    local ok = false
    pcall(function()
        LP.Character:FindFirstChildOfClass("Humanoid"):ApplyDescription(Players:GetHumanoidDescriptionFromUserId(p.UserId))
        ok = true
    end)
    if not ok then
        pcall(function()
            for _, cls in ipairs({ "Shirt", "Pants", "BodyColors" }) do
                local s = p.Character:FindFirstChildOfClass(cls)
                local mine = LP.Character:FindFirstChildOfClass(cls)
                if mine then mine:Destroy() end
                if s then s:Clone().Parent = LP.Character end
            end
        end)
    end
    return true
end

function dupeTools()
    local bp = LP:FindFirstChild("Backpack")
    if not bp then return 0 end
    local n = 0
    for _, t in ipairs(bp:GetChildren()) do
        if t:IsA("Tool") then t:Clone().Parent = bp n = n + 1 end
    end
    return n
end

function vacuum(r)
    local hrp = getHRP()
    if not hrp or not HAS_TOUCH then return 0 end
    local n = 0
    for _, d in ipairs(snapshot()) do
        if d.Parent and d:IsA("BasePart") and d ~= hrp then
            local nm = d.Name:lower()
            if nm:find("bond") or nm:find("gold") or nm:find("coin") or nm:find("item")
                or nm:find("loot") or nm:find("gem") or nm:find("money") or nm:find("ore") then
                if dist3(d.Position, hrp.Position) <= r then
                    safe(firetouchinterest, hrp, d, 0)
                    safe(firetouchinterest, hrp, d, 1)
                    n = n + 1
                end
            end
        end
    end
    return n
end

-- ─────────────────────────────────────────────── tema
local reg = { strokes = {}, fills = {}, texts = {}, corners = {}, dots = {}, accents = {} }
function mk(cls, props, parent)
    local o = Instance.new(cls)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end
function corner(o, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or CFG.radius)
    c.Parent = o
    reg.corners[#reg.corners + 1] = { o = o, c = c, fixed = r }
    return c
end
function stroke(o, soft)
    local s = Instance.new("UIStroke")
    s.Color = CFG.accent
    s.Thickness = CFG.thickness
    s.Transparency = soft and 0.5 or 0
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = o
    reg.strokes[#reg.strokes + 1] = { o = o, s = s, soft = soft }
    return s
end
function fill(o, kind)
    o.BackgroundColor3 = kind == "bg" and CFG.bg or CFG.bg2
    o.BackgroundTransparency = CFG.opacity
    reg.fills[#reg.fills + 1] = { o = o, kind = kind }
end
function txt(o)
    o.TextColor3 = CFG.text
    reg.texts[#reg.texts + 1] = o
end

local headGrad
function applyTheme()
    pcall(function()
        for _, r in ipairs(reg.strokes) do
            if r.s and r.s.Parent then
                r.s.Color = CFG.accent
                r.s.Thickness = CFG.thickness
                r.s.Transparency = r.soft and 0.5 or 0
            end
        end
        for _, f in ipairs(reg.fills) do
            if f.o.Parent then
                f.o.BackgroundColor3 = f.kind == "bg" and CFG.bg or CFG.bg2
                f.o.BackgroundTransparency = CFG.opacity
            end
        end
        for _, t in ipairs(reg.texts) do if t.Parent then t.TextColor3 = CFG.text end end
        for _, c in ipairs(reg.corners) do
            if c.c and c.c.Parent and not c.fixed then c.c.CornerRadius = UDim.new(0, CFG.radius) end
        end
        for _, d in ipairs(reg.dots) do if d.Parent then d.BackgroundColor3 = CFG.accent end end
        for _, a in ipairs(reg.accents) do if a.Parent then a.BackgroundColor3 = CFG.accent end end
        if fovCircle then fovCircle.Color = CFG.accent end
        if HEAD_LINE then HEAD_LINE.BackgroundColor3 = CFG.accent end
        if FOOT_GRAD then FOOT_GRAD.Color = ColorSequence.new(CFG.bg2, CFG.accent, CFG.bg2) end
        if RING_GRAD then RING_GRAD.Color = ColorSequence.new(CFG.accent, CFG.bg2) end
        if avaGrad then avaGrad.Color = ColorSequence.new(CFG.accent, Color3.fromRGB(255, 255, 255)) end
        if headGrad then
            headGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, CFG.accent:Lerp(CFG.bg2, 0.72)),
                ColorSequenceKeypoint.new(1, CFG.bg2),
            })
        end
        for _, h in pairs(chams) do if h then h.OutlineColor = CFG.accent end end
    end)
end

THEMES = {
    { "Rojo", Color3.fromRGB(228, 26, 26), Color3.fromRGB(34, 12, 48), Color3.fromRGB(9, 3, 14) },
    { "Cian", Color3.fromRGB(20, 200, 220), Color3.fromRGB(8, 28, 34), Color3.fromRGB(3, 10, 14) },
    { "Verde", Color3.fromRGB(40, 210, 110), Color3.fromRGB(8, 28, 18), Color3.fromRGB(3, 12, 7) },
    { "Morado", Color3.fromRGB(180, 70, 255), Color3.fromRGB(30, 10, 46), Color3.fromRGB(9, 3, 14) },
    { "Naranja", Color3.fromRGB(255, 140, 30), Color3.fromRGB(38, 20, 8), Color3.fromRGB(14, 7, 3) },
    { "Rosa", Color3.fromRGB(255, 80, 160), Color3.fromRGB(38, 10, 26), Color3.fromRGB(14, 3, 10) },
}

-- ─────────────────────────────────────────────── ventana
local gui = mk("ScreenGui", {
    Name = "WEBCREATE", ResetOnSpawn = false, IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 99999,
}, nil)
if not safeParent(gui) then
    pcall(function() gui.Parent = LP:WaitForChild("PlayerGui") end)
end
pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)

local cam0 = workspace.CurrentCamera
local waitCam = 0
while not cam0 and waitCam < 40 do
    task.wait(0.1)
    cam0 = workspace.CurrentCamera
    waitCam = waitCam + 1
end
vp = cam0 and cam0.ViewportSize or Vector2.new(400, 800)

W = math.min(438, vp.X - 8)
H = math.min(math.max(370, vp.Y * 0.74), vp.Y - 40)

-- ─────────────────────────────────────────────── splash de arranque
SPLASH = mk("Frame", {
    Size = UDim2.fromScale(1, 1), BackgroundColor3 = CFG.bg2, BorderSizePixel = 0, ZIndex = 200,
}, gui)
mk("UIGradient", {
    Rotation = 90,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CFG.bg),
        ColorSequenceKeypoint.new(1, CFG.bg2),
    }),
}, SPLASH)

local sRing = mk("Frame", {
    Size = UDim2.fromOffset(96, 96), Position = UDim2.new(0.5, 0, 0.5, -74),
    AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 201,
}, SPLASH)
corner(sRing, 48)
local sRingStroke = Instance.new("UIStroke")
sRingStroke.Thickness = 2
sRingStroke.Color = CFG.accent
sRingStroke.Transparency = 0.2
sRingStroke.Parent = sRing
SPLASH_GRAD = Instance.new("UIGradient")
SPLASH_GRAD.Color = ColorSequence.new(CFG.accent, CFG.bg2)
SPLASH_GRAD.Parent = sRingStroke

SAVA = mk("ImageLabel", {
    Size = UDim2.fromOffset(78, 78), Position = UDim2.new(0.5, 0, 0.5, -74),
    AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0,
    Image = loadAvatarCached(), ScaleType = Enum.ScaleType.Crop,
    BackgroundTransparency = 1, ZIndex = 202,
}, SPLASH)
corner(SAVA, 39)
stroke(SAVA)

local sTitle = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 0.5, 8),
    BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 19,
    Text = "WEB CREATE", ZIndex = 202,
}, SPLASH)
sTitle.TextColor3 = CFG.accent
local sSub = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 0.5, 34),
    BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 9,
    Text = "oficial · v11.6 · preparando", ZIndex = 202,
}, SPLASH)
txt(sSub)
local sTrack = mk("Frame", {
    Size = UDim2.fromOffset(math.min(180, W - 40), 4), Position = UDim2.new(0.5, 0, 0.5, 58),
    AnchorPoint = Vector2.new(0.5, 0), BackgroundColor3 = CFG.bg, BorderSizePixel = 0, ZIndex = 202,
}, SPLASH)
corner(sTrack, 2)
local sFill = mk("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = CFG.accent, BorderSizePixel = 0, ZIndex = 203 }, sTrack)
corner(sFill, 2)
Tween:Create(sFill, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.fromScale(1, 1) }):Play()

function closeSplash()
    if not SPLASH or not SPLASH.Parent then return end
    local sp = SPLASH
    SPLASH = nil
    Tween:Create(sp, TweenInfo.new(0.32), { Position = UDim2.new(0, 0, -0.06, 0), BackgroundTransparency = 1 }):Play()
    for _, d in ipairs(sp:GetDescendants()) do
        if d:IsA("TextLabel") then
            Tween:Create(d, TweenInfo.new(0.26), { TextTransparency = 1 }):Play()
        elseif d:IsA("ImageLabel") then
            Tween:Create(d, TweenInfo.new(0.26), { ImageTransparency = 1 }):Play()
        elseif d:IsA("Frame") then
            Tween:Create(d, TweenInfo.new(0.26), { BackgroundTransparency = 1 }):Play()
        elseif d:IsA("UIStroke") then
            Tween:Create(d, TweenInfo.new(0.26), { Transparency = 1 }):Play()
        end
    end
    task.delay(0.5, function() pcall(function() sp:Destroy() end) end)
end

local root = mk("Frame", {
    Size = UDim2.fromOffset(W, H), Position = UDim2.new(0, 5, 0.05, 0),
    BorderSizePixel = 0, Visible = false,
}, gui)
fill(root, "bg")
corner(root)
ROOT_GLOW = stroke(root)
PANEL_SCALE = mk("UIScale", { Scale = 1 }, root)
mk("UIPadding", { PaddingTop = UDim.new(0, 3), PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3) }, root)

local head = mk("Frame", { Size = UDim2.new(1, 0, 0, 48), BorderSizePixel = 0, ClipsDescendants = true }, root)
fill(head, "bg2")
corner(head)
stroke(head, true)
headGrad = mk("UIGradient", {
    Rotation = 90,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, CFG.accent:Lerp(CFG.bg2, 0.72)),
        ColorSequenceKeypoint.new(1, CFG.bg2),
    }),
}, head)

HEAD_LINE = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2),
    BackgroundColor3 = CFG.accent, BorderSizePixel = 0, BackgroundTransparency = 0.35, ZIndex = 3,
}, head)

SPARKS = {}
for i = 1, 3 do
    local sp = mk("Frame", {
        Size = UDim2.fromOffset(2, 2), Position = UDim2.new(0.6, 0, 0.9, 0),
        BackgroundColor3 = CFG.accent, BorderSizePixel = 0, BackgroundTransparency = 1, ZIndex = 2,
    }, head)
    corner(sp, 1)
    SPARKS[i] = sp
end

local avaGlow = mk("Frame", {
    Size = UDim2.fromOffset(42, 42), Position = UDim2.new(0, 4, 0, 3),
    BorderSizePixel = 0, BackgroundColor3 = CFG.accent, BackgroundTransparency = 0.78,
}, head)
corner(avaGlow, 21)
local avaStroke = stroke(avaGlow)
avaGrad = mk("UIGradient", { Color = ColorSequence.new(CFG.accent, Color3.fromRGB(255, 255, 255)) }, avaStroke)

local ava = mk("ImageLabel", {
    Size = UDim2.fromOffset(36, 36), Position = UDim2.new(0, 7, 0, 6),
    BorderSizePixel = 0, Image = loadAvatarCached(), ScaleType = Enum.ScaleType.Crop,
    BackgroundTransparency = 1,
}, head)
corner(ava, 18)
stroke(ava)

local title = mk("TextLabel", {
    Size = UDim2.new(1, -96, 0, 16), Position = UDim2.new(0, 50, 0, 7),
    BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left, Text = "WEB CREATE",
}, head)
txt(title)
local sub = mk("TextLabel", {
    Size = UDim2.new(1, -96, 0, 12), Position = UDim2.new(0, 50, 0, 24),
    BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left, Text = "oficial · v11.6",
}, head)
txt(sub)

local minB = mk("TextButton", {
    Size = UDim2.fromOffset(26, 22), Position = UDim2.new(1, -62, 0, 6),
    BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 14, Text = "–",
}, head)
fill(minB, "bg")
corner(minB, 7)
stroke(minB)
txt(minB)
local clsB = mk("TextButton", {
    Size = UDim2.fromOffset(26, 22), Position = UDim2.new(1, -32, 0, 6),
    BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 14, Text = "×",
}, head)
fill(clsB, "bg")
corner(clsB, 7)
stroke(clsB)
txt(clsB)

local bar = mk("Frame", { Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 0, 48), BackgroundTransparency = 1 }, root)
local statusLbl = mk("TextLabel", {
    Size = UDim2.new(1, -18, 1, 0), Position = UDim2.new(0, 8, 0, 0), BackgroundTransparency = 1,
    Font = Enum.Font.Gotham, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, Text = "listo",
}, bar)
txt(statusLbl)
statusDot = mk("TextLabel", {
    Size = UDim2.fromOffset(10, 10), Position = UDim2.new(1, -14, 0, 3), BackgroundTransparency = 1,
    Font = Enum.Font.GothamBlack, TextSize = 9, Text = "●",
}, bar)
statusDot.TextColor3 = Color3.fromRGB(90, 255, 140)
_G.__WC_N = function(t) statusLbl.Text = tostring(t) end

local body = mk("Frame", { Size = UDim2.new(1, 0, 1, -68), Position = UDim2.new(0, 0, 0, 66), BackgroundTransparency = 1 }, root)

local navScroll = mk("ScrollingFrame", {
    Size = UDim2.new(0, 86, 1, -12), Position = UDim2.new(0, 8, 0, 6),
    BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
}, body)
fill(navScroll, "bg2")
corner(navScroll)
stroke(navScroll, true)
mk("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5), PaddingBottom = UDim.new(0, 6) }, navScroll)
mk("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, navScroll)

local content = mk("ScrollingFrame", {
    Size = UDim2.new(1, -104, 1, -12), Position = UDim2.new(0, 100, 0, 6),
    BorderSizePixel = 0, ScrollBarThickness = 4, CanvasSize = UDim2.new(),
    AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
    ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, ClipsDescendants = true,
}, body)
fill(content, "bg2")
corner(content)
stroke(content, true)
mk("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, content)
mk("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, content)

FOOT_LINE = mk("Frame", {
    Size = UDim2.new(1, -6, 0, 2), Position = UDim2.new(0, 3, 1, -4),
    BackgroundColor3 = CFG.accent, BorderSizePixel = 0, BackgroundTransparency = 0.2, ZIndex = 3,
}, root)
FOOT_GRAD = mk("UIGradient", {
    Color = ColorSequence.new(CFG.bg2, CFG.accent, CFG.bg2),
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 1),
    }),
}, FOOT_LINE)

function dragTo(fr, hd)
    local on, sp, si
    hd.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            on, si, sp = true, i.Position, fr.Position
            i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then on = false end end)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if on and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = i.Position - si
            fr.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
        end
    end)
end
dragTo(root, head)

local sd, ss, sc
content.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        sd, ss, sc = true, i.Position, content.CanvasPosition
    end
end)
UIS.InputChanged:Connect(function(i)
    if sd and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = i.Position - ss
        if math.abs(d.Y) > 4 then content.CanvasPosition = Vector2.new(0, math.max(0, sc.Y - d.Y)) end
    end
end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then sd = false end
end)

-- ─────────────────────────────────────────────── globo (con avatar)
local bubble = mk("TextButton", {
    Size = UDim2.fromOffset(54, 54), Position = UDim2.new(0, 30, 0.4, 0),
    BorderSizePixel = 0, Text = "", Font = Enum.Font.GothamBlack, TextSize = 17,
    Visible = false, BackgroundColor3 = CFG.bg2, ZIndex = 90,
}, gui)
corner(bubble, 27)
stroke(bubble)
local bubbleScale = mk("UIScale", { Scale = 0.8 }, bubble)

RING = mk("Frame", {
    Size = UDim2.fromScale(1.16, 1.16), Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 89,
}, bubble)
corner(RING, 32)
local ringStroke = Instance.new("UIStroke")
ringStroke.Thickness = 2
ringStroke.Transparency = 0.2
ringStroke.Color = CFG.accent
ringStroke.Parent = RING
RING_GRAD = Instance.new("UIGradient")
RING_GRAD.Color = ColorSequence.new(CFG.accent, CFG.bg2)
RING_GRAD.Parent = ringStroke

local bLetter = mk("TextLabel", {
    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "W",
    Font = Enum.Font.GothamBlack, TextSize = 18, ZIndex = 91,
}, bubble)
txt(bLetter)

BUBBLE_AVA = mk("ImageLabel", {
    Size = UDim2.fromOffset(44, 44), Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1,
    Image = loadAvatarCached(), ScaleType = Enum.ScaleType.Crop, ZIndex = 92,
}, bubble)
corner(BUBBLE_AVA, 22)

BADGE = mk("Frame", {
    Size = UDim2.fromOffset(12, 12), Position = UDim2.new(1, -13, 1, -13),
    BackgroundColor3 = Color3.fromRGB(90, 255, 140), BorderSizePixel = 0, ZIndex = 93,
}, bubble)
corner(BADGE, 6)
stroke(BADGE, true)

function stagger(page)
    if not page then return end
    local n = 0
    for _, c in ipairs(page:GetChildren()) do
        if c:IsA("GuiObject") then
            n = n + 1
            local s = c:FindFirstChildOfClass("UIScale") or mk("UIScale", { Scale = 1 }, c)
            s.Scale = 0.94
            Tween:Create(s, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
            if n >= 8 then break end
        end
    end
end

function activePage()
    for _, p in ipairs(content:GetChildren()) do
        if p:IsA("Frame") and p.Visible then return p end
    end
    return nil
end

function setMin(v)
    if v then
        if PANEL_SCALE then PANEL_SCALE.Scale = 0.9 end
        root.Visible = false
        bubble.Visible = true
        if bubbleScale then
            bubbleScale.Scale = 0.8
            Tween:Create(bubbleScale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
        end
    else
        bubble.Visible = false
        root.Visible = true
        if PANEL_SCALE then
            PANEL_SCALE.Scale = 0.9
            Tween:Create(PANEL_SCALE, TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
        end
        stagger(activePage())
    end
end
minB.MouseButton1Click:Connect(function() setMin(true) end)

local bd, bm, bs, bp
bubble.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        bd, bm, bs, bp = true, false, bubble.Position, i.Position
    end
end)
UIS.InputChanged:Connect(function(i)
    if bd and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = i.Position - bp
        if d.Magnitude > 6 then bm = true end
        if bm then bubble.Position = UDim2.new(bs.X.Scale, bs.X.Offset + d.X, bs.Y.Scale, bs.Y.Offset + d.Y) end
    end
end)
UIS.InputEnded:Connect(function(i)
    if bd and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1) then
        bd = false
        if not bm then setMin(false) end
    end
end)

-- ─────────────────────────────────────────────── widgets
function innerBorder(b, r)
    local f = mk("Frame", {
        Size = UDim2.new(1, -4, 1, -4), Position = UDim2.new(0, 2, 0, 2),
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2,
    }, b)
    corner(f, r or math.max(CFG.radius - 3, 2))
    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(255, 255, 255)
    s.Thickness = 1
    s.Transparency = 0.6
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = f
    return s
end

function cardAccents(c)
    local a1 = mk("Frame", {
        Size = UDim2.fromOffset(11, 1), Position = UDim2.new(0, 6, 0, 5),
        BackgroundColor3 = CFG.accent, BorderSizePixel = 0, BackgroundTransparency = 0.35, ZIndex = 2,
    }, c)
    local a2 = mk("Frame", {
        Size = UDim2.fromOffset(1, 11), Position = UDim2.new(0, 5, 0, 6),
        BackgroundColor3 = CFG.accent, BorderSizePixel = 0, BackgroundTransparency = 0.35, ZIndex = 2,
    }, c)
    local a3 = mk("Frame", {
        Size = UDim2.fromOffset(11, 1), Position = UDim2.new(1, -17, 1, -6),
        BackgroundColor3 = CFG.accent, BorderSizePixel = 0, BackgroundTransparency = 0.35, ZIndex = 2,
    }, c)
    local a4 = mk("Frame", {
        Size = UDim2.fromOffset(1, 11), Position = UDim2.new(1, -6, 1, -17),
        BackgroundColor3 = CFG.accent, BorderSizePixel = 0, BackgroundTransparency = 0.35, ZIndex = 2,
    }, c)
    reg.accents[#reg.accents + 1] = a1
    reg.accents[#reg.accents + 1] = a2
    reg.accents[#reg.accents + 1] = a3
    reg.accents[#reg.accents + 1] = a4
end

function card(titleText, parent)
    local c = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 0), BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.Y,
    }, parent)
    fill(c, "bg")
    corner(c)
    stroke(c, true)
    mk("UIPadding", { PaddingTop = UDim.new(0, 7), PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7) }, c)
    mk("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, c)
    local t = mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1, Font = Enum.Font.GothamBold,
        TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, Text = "  " .. titleText,
    }, c)
    t.TextColor3 = CFG.accent
    reg.texts[#reg.texts + 1] = t
    cardAccents(c)
    return c
end

function pressFx(b, st)
    local s = mk("UIScale", { Scale = 1 }, b)
    b.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            Tween:Create(s, TweenInfo.new(0.08), { Scale = 0.985 }):Play()
            if st then st.Transparency = 0.5 end
        end
    end)
    b.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            Tween:Create(s, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
            if st then st.Transparency = 0.2 end
        end
    end)
end

function button(t, cb, par)
    local b = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 29), BorderSizePixel = 0, Font = Enum.Font.GothamBold,
        TextSize = 10, Text = t, ZIndex = 1,
    }, par)
    fill(b, "bg2")
    corner(b)
    local st = stroke(b, true)
    innerBorder(b)
    txt(b)
    pressFx(b, st)
    b.MouseButton1Click:Connect(function()
        local ok, e = pcall(cb)
        if not ok then
            warn(e)
            notify("error: " .. tostring(e):sub(1, 64))
        end
    end)
    return b
end

function toggle(t, key, cb, par)
    local b = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 28), BorderSizePixel = 0, Font = Enum.Font.Gotham,
        TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }, par)
    mk("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 42) }, b)
    corner(b)
    local st = stroke(b, true)
    innerBorder(b)
    local knob = mk("Frame", {
        Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, -21, 0.5, -7),
        BackgroundColor3 = CFG.text, BorderSizePixel = 0, ZIndex = 3,
    }, b)
    corner(knob, 7)
    local function paint(anim)
        local on = CFG[key]
        b.Text = (on and "●  " or "○  ") .. t
        if anim then
            Tween:Create(b, TweenInfo.new(0.18), { BackgroundColor3 = on and CFG.accent or CFG.bg }):Play()
            Tween:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
                Position = on and UDim2.new(1, -21, 0.5, -7) or UDim2.new(1, -36, 0.5, -7),
                BackgroundColor3 = on and Color3.fromRGB(18, 0, 0) or CFG.text,
            }):Play()
        else
            b.BackgroundColor3 = on and CFG.accent or CFG.bg
            knob.Position = on and UDim2.new(1, -21, 0.5, -7) or UDim2.new(1, -36, 0.5, -7)
            knob.BackgroundColor3 = on and Color3.fromRGB(18, 0, 0) or CFG.text
        end
        b.TextColor3 = on and Color3.fromRGB(18, 0, 0) or CFG.text
        if st then st.Transparency = on and 0 or 0.45 end
    end
    b.MouseButton1Click:Connect(function()
        CFG[key] = not CFG[key]
        paint(true)
        if cb then
            local ok, e = pcall(cb, CFG[key])
            if not ok then warn(e) notify("error: " .. tostring(e):sub(1, 64)) end
        end
        saveCfg()
    end)
    paint(false)
    return b
end

function slider(t, key, mn, mx, st, par)
    local row = mk("Frame", { Size = UDim2.new(1, 0, 0, 36), BorderSizePixel = 0 }, par)
    fill(row, "bg")
    corner(row)
    stroke(row, true)
    local l = mk("TextLabel", {
        Size = UDim2.new(1, -52, 0, 14), Position = UDim2.new(0, 8, 0, 3),
        BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left, Text = t,
    }, row)
    txt(l)
    local v = mk("TextLabel", {
        Size = UDim2.fromOffset(44, 14), Position = UDim2.new(1, -50, 0, 3),
        BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Right, Text = tostring(round2(CFG[key])),
    }, row)
    v.TextColor3 = CFG.accent
    local track = mk("Frame", { Size = UDim2.new(1, -16, 0, 6), Position = UDim2.new(0, 8, 0, 24), BorderSizePixel = 0 }, row)
    fill(track, "bg2")
    corner(track, 3)
    stroke(track, true)
    local barFill = mk("Frame", { Size = UDim2.fromScale(0, 1), BorderSizePixel = 0, BackgroundColor3 = CFG.accent }, track)
    corner(barFill, 3)
    local dot = mk("Frame", {
        Size = UDim2.fromOffset(8, 8), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = CFG.accent, BorderSizePixel = 0,
    }, barFill)
    corner(dot, 4)
    reg.dots[#reg.dots + 1] = dot
    local function paint()
        barFill.Size = UDim2.fromScale(clamp((CFG[key] - mn) / math.max(mx - mn, 1), 0, 1), 1)
        v.Text = tostring(round2(CFG[key]))
    end
    local hit = mk("TextButton", { Size = UDim2.new(1, -16, 0, 18), Position = UDim2.new(0, 8, 0, 18), BackgroundTransparency = 1, Text = "" }, row)
    local function setX(x)
        local a = clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        CFG[key] = round2((mn + a * (mx - mn)) / st) * st
        paint()
    end
    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            setX(i.Position.X)
            local c
            c = UIS.InputChanged:Connect(function(e)
                if e.UserInputType == Enum.UserInputType.Touch or e.UserInputType == Enum.UserInputType.MouseMovement then setX(e.Position.X) end
            end)
            UIS.InputEnded:Connect(function() c:Disconnect() saveCfg() end)
        end
    end)
    paint()
    return row
end

function choice(t, key, list, par)
    local b = button(t .. ": " .. tostring(CFG[key]), function()
        local i = 1
        for k, v in ipairs(list) do if v == CFG[key] then i = k break end end
        CFG[key] = list[i % #list + 1]
        b.Text = t .. ": " .. tostring(CFG[key])
        if key == "expander" then setExpander(CFG.expander) end
        saveCfg()
    end, par)
    return b
end

function inputBox(placeholder, par)
    local box = mk("TextBox", {
        Size = UDim2.new(1, 0, 0, 28), BorderSizePixel = 0, Font = Enum.Font.Gotham,
        TextSize = 10, Text = "", PlaceholderText = placeholder, ClearTextOnFocus = false,
    }, par)
    fill(box, "bg")
    corner(box)
    stroke(box, true)
    innerBorder(box)
    mk("UIPadding", { PaddingLeft = UDim.new(0, 8) }, box)
    txt(box)
    return box
end

-- ─────────────────────────────────────────────── pestañas
local tabBtns = {}
function makeTab(name, order)
    local b = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 27), BorderSizePixel = 0, Font = Enum.Font.GothamBold,
        TextSize = 9, Text = name, LayoutOrder = order, ZIndex = 1,
    }, navScroll)
    fill(b, "bg")
    corner(b)
    local st = stroke(b, true)
    innerBorder(b, math.max(CFG.radius - 4, 2))
    txt(b)
    pressFx(b, st)
    tabBtns[#tabBtns + 1] = b
    local page = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1,
        LayoutOrder = order, AutomaticSize = Enum.AutomaticSize.Y,
    }, content)
    mk("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, page)
    local pageScale = mk("UIScale", { Scale = 1 }, page)
    b.MouseButton1Click:Connect(function()
        for _, p in ipairs(content:GetChildren()) do if p:IsA("Frame") and p ~= page then p.Visible = false end end
        page.Visible = true
        content.CanvasPosition = Vector2.new(0, 0)
        for _, t in ipairs(tabBtns) do
            t.BackgroundColor3 = (t == b) and CFG.accent or CFG.bg
            t.TextColor3 = (t == b) and Color3.fromRGB(18, 0, 0) or CFG.text
        end
        pageScale.Scale = 0.97
        Tween:Create(pageScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
        stagger(page)
    end)
    return page
end

-- inicio
local pgH = makeTab("Inicio", 1)
local cH = card("BIENVENIDA", pgH)
local wel = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, Font = Enum.Font.GothamBold,
    TextSize = 10, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
    Text = "Hola " .. LP.DisplayName .. ", bienvenido a WEB CREATE OFICIAL.",
}, cH)
wel.TextColor3 = CFG.accent
reg.texts[#reg.texts + 1] = wel

local cQ = card("PRESETS", pgH)
button("Combate", function()
    CFG.esp, CFG.chams, CFG.silent, CFG.aura = true, true, true, true
    notify("preset combate")
end, cQ)
button("Farm", function()
    CFG.autoKill, CFG.underKill, CFG.esp, CFG.noclip = true, true, true, true
    notify("preset farm")
end, cQ)
button("Movimiento", function()
    CFG.fly, CFG.noclip, CFG.infJump, CFG.speed = true, true, true, 90
    startFly()
    notify("preset movimiento")
end, cQ)
button("Apagar todo", function()
    for _, k in ipairs({ "esp", "chams", "silent", "aura", "autoKill", "underKill", "fly", "noclip", "god", "trigger", "infJump", "objChams", "aimbot" }) do CFG[k] = false end
    stopFly()
    notify("todo off")
end, cQ)

-- combate
local pgC = makeTab("Combate", 2)
local cA = card("SILENT AIM", pgC)
toggle("Silent aim", "silent", nil, cA)
slider("FOV aim", "aimFov", 20, 600, 10, cA)
slider("Precisión %", "chance", 10, 100, 5, cA)
choice("Prioridad", "priority", { "Ángulo", "Distancia", "Vida" }, cA)
choice("Parte", "part", { "Head", "HumanoidRootPart", "Torso" }, cA)
slider("Predicción", "prediction", 0, 1, 0.02, cA)
slider("Suavizado", "smoothing", 0, 30, 1, cA)
toggle("Solo visibles", "visibleOnly", nil, cA)
toggle("Sticky", "sticky", nil, cA)
toggle("Trigger bot", "trigger", nil, cA)

local cAB = card("AIMBOT (BLOQUEO)", pgC)
toggle("Aimbot pegado a la cabeza", "aimbot", nil, cAB)
slider("FOV aimbot", "aimbotFov", 40, 900, 10, cAB)
slider("Suavizado aimbot", "aimbotSmooth", 0, 1, 0.02, cAB)
choice("Parte aimbot", "aimbotPart", { "Head", "HumanoidRootPart", "Torso" }, cAB)
toggle("Solo visibles (aimbot)", "aimbotVis", nil, cAB)
button("Soltar objetivo", function()
    aimbotTarget = nil
    notify("objetivo suelto")
end, cAB)

local cB = card("AURA / AUTO", pgC)
toggle("Aura", "aura", nil, cB)
slider("Rango aura", "auraRange", 5, 80, 1, cB)
slider("Cadencia", "auraDelay", 0.04, 1, 0.01, cB)
toggle("Auto-kill (TP)", "autoKill", nil, cB)
slider("Rango auto-kill", "autoKillRange", 20, 500, 10, cB)
button("MATAR A TODOS (instantáneo)", function() killAll(notify) end, cB)

local cU = card("UNDER KILL", pgC)
toggle("Under kill automático", "underKill", nil, cU)
slider("Rango", "underKillRange", 30, 900, 10, cU)
slider("Profundidad", "underDepth", 2, 20, 1, cU)
toggle("Volver arriba", "underReturn", nil, cU)

local cF = card("FILTROS", pgC)
toggle("Jugadores", "players", nil, cF)
toggle("NPC", "npcs", nil, cF)
toggle("Ignorar aliados", "team", nil, cF)
toggle("Ignorar muertos", "ignoreDead", nil, cF)

-- visual
local pgV = makeTab("Visual", 3)
local cE = card("ESP", pgV)
toggle("ESP", "esp", nil, cE)
toggle("Líneas verdes", "espGreen", nil, cE)
toggle("Cajas", "box", nil, cE)
toggle("Esquinas", "corners", nil, cE)
toggle("Brillo", "glow", nil, cE)
toggle("Suavizado (más suave)", "softEsp", nil, cE)
toggle("Relleno", "fillBox", nil, cE)
toggle("Nombres", "name", nil, cE)
toggle("Distancia", "dist", nil, cE)
toggle("Vida barra", "hp", nil, cE)
toggle("Vida texto", "hpText", nil, cE)
toggle("Ángulo", "angle", nil, cE)
toggle("Altura", "height", nil, cE)
toggle("Arma", "weapon", nil, cE)
toggle("Trazadoras", "tracer", nil, cE)
slider("Distancia máx", "espMax", 100, 3000, 50, cE)

local cW = card("ENTORNO", pgV)
toggle("Fullbright", "fullbright", nil, cW)
toggle("Sin niebla", "nofog", nil, cW)
slider("FOV cámara", "fov", 40, 120, 1, cW)
toggle("Círculo FOV", "fovCircle", nil, cW)
slider("Tamaño círculo", "fovSize", 60, 500, 10, cW)

-- chams
local pgCh = makeTab("Chams", 4)
local cC1 = card("PERSONAJES", pgCh)
toggle("Chams (general)", "chams", nil, cC1)
toggle("Enemigos · rojo", "chamsEnemy", nil, cC1)
toggle("Aliados · azul", "chamsAlly", nil, cC1)
toggle("NPC / mobs · verde", "chamsNpc", nil, cC1)
toggle("Color por visibilidad", "visColor", nil, cC1)

local cC2 = card("OBJETOS", pgCh)
toggle("Chams de objetos", "objChams", nil, cC2)
toggle("Oro / dinero · dorado", "objGold", nil, cC2)
toggle("Minerales / carbón · gris", "objCoal", nil, cC2)
toggle("Barriles / cajas · naranja", "objBarrel", nil, cC2)
toggle("Armas / munición · cian", "objGun", nil, cC2)
toggle("Comida / agua · verde", "objFood", nil, cC2)
toggle("Casas / puertas · azul", "objHouse", nil, cC2)
slider("Rango objetos", "objRange", 50, 600, 10, cC2)
slider("Máx objetos", "objMax", 50, 400, 10, cC2)
button("Limpiar objetos resaltados", function()
    clearObjChams()
    notify("objetos limpios")
end, cC2)

-- movimiento
local pgM = makeTab("Movimiento", 5)
local cS = card("VELOCIDAD", pgM)
slider("Walkspeed", "speed", 16, 400, 1, cS)
slider("Salto", "jump", 50, 400, 5, cS)
toggle("Salto infinito", "infJump", nil, cS)
toggle("Bunny hop", "bhop", nil, cS)

local cFy = card("VUELO", pgM)
toggle("FLY por cámara", "fly", function(v) if v then startFly() else stopFly() end end, cFy)
slider("Velocidad vuelo", "flySpeed", 10, 300, 5, cFy)
toggle("Fly seguro", "safeFly", nil, cFy)
local upB = button("▲ SUBIR", function() flyVert = CFG.flySpeed end, cFy)
local dnB = button("▼ BAJAR", function() flyVert = -CFG.flySpeed end, cFy)
for _, b in ipairs({ upB, dnB }) do
    b.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            flyVert = (b == upB) and CFG.flySpeed or -CFG.flySpeed
        end
    end)
end
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then flyVert = 0 end
end)

local cN = card("COLISIÓN", pgM)
toggle("Noclip", "noclip", nil, cN)
toggle("Bajo tierra", "underground", function(v)
    setUnderground(v)
    if v then CFG.noclip = true end
end, cN)

-- TP
local pgTp = makeTab("TP", 6)
local cT1 = card("TELEPORT RÁPIDO", pgTp)
button("TP ALL JUGADORES", function() tpAllPlayers() end, cT1)
button("TP AL ENEMIGO MÁS CERCANO", function() tpNearestEnemy() end, cT1)
button("TP ALL ENEMIGOS", function() tpAllEnemies() end, cT1)

local cT6 = card("ELEGIR JUGADOR", pgTp)
tpSel = mk("ScrollingFrame", {
    Size = UDim2.new(1, 0, 0, 150), BackgroundTransparency = 1, ScrollBarThickness = 3,
    CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, cT6)
mk("UIListLayout", { Padding = UDim.new(0, 3) }, tpSel)

local cT2 = card("AJUSTES DE TP", pgTp)
slider("Offset lateral", "tpOffset", 0, 20, 1, cT2)
slider("Delay entre TP", "tpDelay", 0.02, 1, 0.02, cT2)
toggle("Anclar al llegar (recomendado)", "tpAnchor", nil, cT2)
toggle("TP con toque en el mapa", "clickTp", nil, cT2)

local cT3 = card("POSICIÓN", pgTp)
button("GUARDAR POSICIÓN", function()
    local hrp = getHRP()
    if hrp then tpSaved = hrp.CFrame notify("posición guardada") end
end, cT3)
button("VOLVER A POSICIÓN", function()
    if tpSaved then tpTo(tpSaved.Position) else notify("sin posición") end
end, cT3)

local cT4 = card("COORDENADAS", pgTp)
local coordRow = mk("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1 }, cT4)
mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4) }, coordRow)
local cx = inputBox("X", coordRow)
cx.Size = UDim2.new(0.32, -3, 1, 0)
local cy = inputBox("Y", coordRow)
cy.Size = UDim2.new(0.32, -3, 1, 0)
local cz = inputBox("Z", coordRow)
cz.Size = UDim2.new(0.32, -3, 1, 0)
button("IR A COORDENADAS", function()
    local x, y, z = tonumber(cx.Text), tonumber(cy.Text), tonumber(cz.Text)
    if x and y and z then
        tpTo(Vector3.new(x, y, z))
    else
        notify("coordenadas inválidas")
    end
end, cT4)

local cT5 = card("LISTA DE JUGADORES", pgTp)
local tpList = mk("ScrollingFrame", {
    Size = UDim2.new(1, 0, 0, 190), BackgroundTransparency = 1, ScrollBarThickness = 3,
    CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, cT5)
mk("UIListLayout", { Padding = UDim.new(0, 3) }, tpList)

-- jugadores (lista en vivo)
local pgP = makeTab("Jugadores", 7)
local cPl = card("CERCA DE TI", pgP)
button("TP ALL JUGADORES", function() tpAllPlayers() end, cPl)
local plList = mk("ScrollingFrame", {
    Size = UDim2.new(1, 0, 0, 190), BackgroundTransparency = 1, ScrollBarThickness = 3,
    CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
}, cPl)
mk("UIListLayout", { Padding = UDim.new(0, 3) }, plList)

function buildRow(parent, p, withSkin)
    local row = mk("Frame", { Size = UDim2.new(1, 0, 0, 25), BorderSizePixel = 0 }, parent)
    fill(row, "bg2")
    corner(row)
    stroke(row, true)
    local lbl = mk("TextButton", {
        Size = UDim2.new(1, -82, 1, 0), BackgroundTransparency = 1, Font = Enum.Font.Gotham,
        TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, Text = "  " .. p.Name,
    }, row)
    txt(lbl)
    local tp = mk("TextButton", {
        Size = UDim2.fromOffset(24, 19), Position = UDim2.new(1, -27, 0, 3),
        BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 8, Text = "TP",
    }, row)
    fill(tp, "bg2")
    corner(tp, 5)
    stroke(tp, true)
    txt(tp)
    tp.MouseButton1Click:Connect(function() tpToPlayer(p) end)
    lbl.MouseButton1Click:Connect(function() tpToPlayer(p) end)
    if withSkin then
        local sk = mk("TextButton", {
            Size = UDim2.fromOffset(26, 19), Position = UDim2.new(1, -56, 0, 3),
            BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 8, Text = "SK",
        }, row)
        sk.BackgroundColor3 = CFG.accent
        sk.TextColor3 = Color3.fromRGB(18, 0, 0)
        corner(sk, 5)
        sk.MouseButton1Click:Connect(function() notify(copySkin(p) and ("skin " .. p.Name) or "fallo") end)
    end
    return row, lbl
end

function liveList(frame, withSkin)
    local rows = {}
    task.spawn(function()
        while frame.Parent do
            task.wait(1.0)
            local my = getHRP()
            local seen, order = {}, 0
            if my then
                local list = {}
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LP and p.Character and rootOf(p.Character) then list[#list + 1] = p end
                end
                table.sort(list, function(a, b)
                    local ra, rb = rootOf(a.Character), rootOf(b.Character)
                    if not ra or not rb then return false end
                    return dist3(ra.Position, my.Position) < dist3(rb.Position, my.Position)
                end)
                for _, p in ipairs(list) do
                    seen[p] = true
                    order = order + 1
                    local rec = rows[p]
                    if not rec or not rec.row.Parent then
                        local row, lbl = buildRow(frame, p, withSkin)
                        rec = { row = row, lbl = lbl }
                        rows[p] = rec
                    end
                    rec.row.LayoutOrder = order
                    local r = rootOf(p.Character)
                    if r then
                        rec.lbl.Text = "  " .. p.Name .. " [" .. rnd(dist3(r.Position, my.Position)) .. "m]"
                    end
                end
            end
            for p, rec in pairs(rows) do
                if not seen[p] then
                    if rec.row.Parent then rec.row:Destroy() end
                    rows[p] = nil
                end
            end
        end
    end)
end

liveList(plList, true)
liveList(tpList, false)
liveList(tpSel, false)

-- utilidades
local pgU = makeTab("Utilidades", 8)
local cIt = card("ÍTEMS", pgU)
button("Duplicar herramientas", function() notify(dupeTools() .. " dup") end, cIt)
button("Vacuum 40m", function() notify(vacuum(40) .. " recogidos") end, cIt)

local cPt = card("PROTECCIÓN", pgU)
toggle("Anti-AFK", "antiAfk", nil, cPt)
toggle("Anti-caída", "antiVoid", nil, cPt)
toggle("Auto-curar", "autoHeal", nil, cPt)

local cGd = card("DIOS", pgU)
toggle("God mode", "god", function(v) if v then harden(getHum()) end end, cGd)
toggle("Escudo", "shield", function() updateShield() end, cGd)
toggle("Congelar vida", "freezeHP", nil, cGd)
button("Curar", function()
    local h = getHum()
    if h then h.MaxHealth = 1e12 h.Health = 1e12 end
end, cGd)
button("Re-escanear mundo", function() snap = nil scanNpcs() notify("escaneado") end, cGd)

-- temas
local pgT = makeTab("Temas", 9)
local cTh = card("TEMAS RÁPIDOS", pgT)
for _, t in ipairs(THEMES) do
    local b = button(t[1], function()
        CFG.accent, CFG.bg, CFG.bg2 = t[2], t[3], t[4]
        applyTheme()
        saveCfg()
        notify("tema " .. t[1])
    end, cTh)
    b.TextColor3 = t[2]
end

local cCol = card("PALETA MANUAL", pgT)
local dest = "accent"
local dRow = mk("Frame", { Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1 }, cCol)
mk("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 3) }, dRow)
local destBtns = {}
for _, k in ipairs({ "accent", "bg", "bg2", "text" }) do
    local b = mk("TextButton", {
        Size = UDim2.fromOffset(56, 22), BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 8, Text = k,
    }, dRow)
    fill(b, "bg")
    corner(b, 6)
    stroke(b, true)
    txt(b)
    destBtns[k] = b
    b.MouseButton1Click:Connect(function()
        dest = k
        for kk, bb in pairs(destBtns) do
            bb.BackgroundColor3 = (kk == k) and CFG.accent or CFG.bg
            bb.TextColor3 = (kk == k) and Color3.fromRGB(18, 0, 0) or CFG.text
        end
        notify("editando " .. k)
    end)
end

local pad = mk("Frame", { Size = UDim2.new(1, 0, 0, 130), BorderSizePixel = 0, BackgroundColor3 = Color3.new(1, 0, 0) }, cCol)
corner(pad)
stroke(pad)
mk("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
    }),
}, pad)

local shade = mk("Frame", { Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0) }, pad)
corner(shade)
mk("UIGradient", {
    Rotation = 90,
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(1, 0),
    }),
}, shade)

local cur = mk("Frame", {
    Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
}, pad)
corner(cur, 8)
stroke(cur)

function applyPad(x, y)
    local ap, as = pad.AbsolutePosition, pad.AbsoluteSize
    local h = clamp((x - ap.X) / math.max(as.X, 1), 0, 1)
    local v = clamp(1 - (y - ap.Y) / math.max(as.Y, 1), 0, 1)
    local col = Color3.fromHSV(h, 1, math.max(v, 0.06))
    cur.Position = UDim2.fromOffset(clamp(x - ap.X, 0, as.X), clamp(y - ap.Y, 0, as.Y))
    cur.BackgroundColor3 = col
    CFG[dest] = col
    pcall(applyTheme)
end

pad.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        applyPad(i.Position.X, i.Position.Y)
        local c
        c = UIS.InputChanged:Connect(function(e)
            if e.UserInputType == Enum.UserInputType.Touch or e.UserInputType == Enum.UserInputType.MouseMovement then
                applyPad(e.Position.X, e.Position.Y)
            end
        end)
        UIS.InputEnded:Connect(function() c:Disconnect() saveCfg() end)
    end
end)

local hexBox = inputBox("#FF1A1A", cCol)
hexBox.FocusLost:Connect(function()
    local s = hexBox.Text:gsub("#", "")
    if #s == 6 then
        local ok = pcall(function()
            CFG[dest] = Color3.fromRGB(tonumber(s:sub(1, 2), 16), tonumber(s:sub(3, 4), 16), tonumber(s:sub(5, 6), 16))
        end)
        if ok then pcall(applyTheme) saveCfg() notify("hex aplicado") end
    end
end)

local cSh = card("FORMA", pgT)
slider("Redondeo", "radius", 0, 24, 1, cSh)
slider("Grosor línea", "thickness", 1, 4, 1, cSh)
slider("Opacidad", "opacity", 0, 0.5, 0.02, cSh)
button("Restaurar tema base", function()
    CFG.accent = Color3.fromRGB(228, 26, 26)
    CFG.bg = Color3.fromRGB(34, 12, 48)
    CFG.bg2 = Color3.fromRGB(9, 3, 14)
    CFG.text = Color3.fromRGB(255, 255, 255)
    CFG.radius = 12
    CFG.thickness = 2
    CFG.opacity = 0
    applyTheme()
    saveCfg()
    notify("tema base")
end, cSh)

-- info
local pgI = makeTab("Info", 10)
local cCr = card("DESARROLLADO POR", pgI)
mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Font = Enum.Font.GothamBlack,
    TextSize = 12, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
    Text = "WEB CREATE OFICIAL\nCapo Cypher",
}, cCr).TextColor3 = CFG.accent

local cCh2 = card("CANALES OFICIALES", pgI)
function openChannel(label, url)
    button(label, function()
        if setclipboard then
            pcall(function() setclipboard(url) end)
            notify("link copiado")
        else
            notify("no se pudo copiar")
        end
    end, cCh2)
end
openChannel("ENTRAR AL CANAL WEB CREATE OFICIAL", "https://whatsapp.com/channel/0029VbE5oq6HrDZcn0XBaZ2l")
openChannel("ENTRAR AL CANAL CAPO CYPHER OFC", "https://whatsapp.com/channel/0029VbDQaXj7Noa5g9ExjO1N")

local cCf = card("CONFIGURACIONES", pgI)
button("Guardar configuración", function() saveCfg() notify("guardada") end, cCf)
button("Cargar configuración", function()
    if readfile and isfile and isfile(FILE) then
        pcall(function()
            local d = Http:JSONDecode(readfile(FILE))
            for k, v in pairs(d) do
                if CFG[k] ~= nil and type(v) == type(CFG[k]) then
                    if typeof(v) == "Color3" then CFG[k] = Color3.new(v.R or 1, v.G or 1, v.B or 1)
                    else CFG[k] = v end
                end
            end
            pcall(applyTheme)
        end)
        notify("cargada")
    else
        notify("sin archivo")
    end
end, cCf)

local cDg = card("DIAGNÓSTICO", pgI)
local infoLbl = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 100), BackgroundTransparency = 1, Font = Enum.Font.Code,
    TextSize = 9, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top, Text = "",
}, cDg)
txt(infoLbl)
button("Actualizar", function()
    local npcN = 0
    for _ in pairs(npcs) do npcN = npcN + 1 end
    local objN = 0
    for _ in pairs(objChams) do objN = objN + 1 end
    local espN = 0
    for _ in pairs(espMap) do espN = espN + 1 end
    local nm = "?"
    pcall(function() nm = MPS:GetProductInfo(game.PlaceId).Name end)
    infoLbl.Text = table.concat({
        "juego: " .. nm,
        "place: " .. tostring(game.PlaceId),
        "drawing: " .. tostring(HAS_DRAW),
        "hooks: " .. tostring(HAS_HOOK),
        "touch: " .. tostring(HAS_TOUCH),
        "npcs: " .. npcN,
        "objetos: " .. objN,
        "esp: " .. espN,
        "ping: " .. ping .. "ms",
        "fps: " .. fps,
    }, "\n")
end, cDg)

-- ─────────────────────────────────────────────── mundo
local lightSaved
function worldStep()
    if CFG.fullbright then
        if not lightSaved then lightSaved = { b = Lighting.Brightness, a = Lighting.Ambient, o = Lighting.OutdoorAmbient } end
        Lighting.Brightness = 2
        Lighting.Ambient = Color3.fromRGB(190, 190, 190)
        Lighting.OutdoorAmbient = Color3.fromRGB(190, 190, 190)
    elseif lightSaved then
        Lighting.Brightness = lightSaved.b
        Lighting.Ambient = lightSaved.a
        Lighting.OutdoorAmbient = lightSaved.o
        lightSaved = nil
    end
    if CFG.nofog then
        Lighting.FogEnd = 1e6
        local a = Lighting:FindFirstChildOfClass("Atmosphere")
        if a then a.Density = 0 a.Haze = 0 end
    end
    local cam = workspace.CurrentCamera
    if cam and cam.FieldOfView ~= CFG.fov then cam.FieldOfView = CFG.fov end
end

-- ─────────────────────────────────────────────── render
local acc, accHb, accObj = 0, 0, 0
pcall(function()
    RunService.RenderStepped:Connect(function(dt)
        pcall(refreshEsp, dt)
        pcall(aimbotStep, dt)
        acc = acc + dt
        accHb = accHb + dt
        accObj = accObj + dt
        if acc >= 0.1 then
            acc = 0
            pcall(refreshChams)
            pcall(worldStep)
        end
        if accHb >= 1 then
            accHb = 0
            if CFG.expander > 0 then pcall(setExpander, CFG.expander) end
        end
        if accObj >= 1 then
            accObj = 0
            pcall(objScan)
            pcall(refreshObjChams)
        end
        if fovCircle then
            fovCircle.Visible = CFG.fovCircle
            if CFG.fovCircle then
                local cam = workspace.CurrentCamera
                if cam then
                    local center = cam.ViewportSize
                    fovCircle.Position = Vector2.new(center.X * 0.5, center.Y * 0.5)
                    fovCircle.Radius = CFG.fovSize
                    fovCircle.Color = CFG.accent
                end
            end
        end
    end)
end)

-- ─────────────────────────────────────────────── efectos (animaciones)
FX = 0
pcall(function()
    RunService.RenderStepped:Connect(function(dt)
        FX = FX + dt
        local s1 = math.sin(FX * 2)
        local s2 = math.abs(math.sin(FX * 1.6))
        if headGrad then headGrad.Offset = Vector2.new(s1 * 0.35, 0) end
        if FOOT_GRAD then FOOT_GRAD.Offset = Vector2.new(s1 * 0.5, 0) end
        if avaGrad then avaGrad.Rotation = (FX * 70) % 360 end
        if RING_GRAD then RING_GRAD.Rotation = (FX * 110) % 360 end
        if SPLASH_GRAD then SPLASH_GRAD.Rotation = (FX * 90) % 360 end
        if HEAD_LINE then HEAD_LINE.BackgroundTransparency = 0.2 + math.abs(s1) * 0.55 end
        if ROOT_GLOW then ROOT_GLOW.Transparency = 0.12 + s2 * 0.35 end
        if BADGE then BADGE.BackgroundTransparency = 0.1 + math.abs(math.sin(FX * 3)) * 0.55 end
        if bubbleScale and bubble.Visible then bubbleScale.Scale = 1 + s2 * 0.045 end
        if statusDot then statusDot.TextTransparency = 0.15 + math.abs(s1) * 0.6 end
        if avaGlow then avaGlow.BackgroundTransparency = 0.68 + s2 * 0.22 end
        for _, d in ipairs(reg.dots) do
            if d.Parent then
                local k = 1 + s2 * 0.4
                d.Size = UDim2.fromOffset(8 * k, 8 * k)
            end
        end
        for i, sp in ipairs(SPARKS) do
            if sp.Parent then
                local ph = (FX * 0.32 + i * 0.33) % 1
                sp.Position = UDim2.new(0.52 + i * 0.13, 0, 1 - ph, 0)
                sp.BackgroundTransparency = 1 - math.sin(ph * math.pi) * 0.6
            end
        end
    end)
end)

-- ─────────────────────────────────────────────── TP por toque
UIS.InputBegan:Connect(function(i, gp)
    if gp or not CFG.clickTp then return end
    if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local ray = cam:ViewportPointToRay(i.Position.X, i.Position.Y)
    local rp = RaycastParams.new()
    pcall(function() rp.FilterType = Enum.RaycastFilterType.Exclude end)
    rp.FilterDescendantsInstances = { LP.Character }
    local hit = workspace:Raycast(ray.Origin, ray.Direction * 2000, rp)
    if hit then tpTo(hit.Position + Vector3.new(0, 3, 0), true) end
end)

-- ─────────────────────────────────────────────── toasts
task.spawn(function()
    while true do
        task.wait(0.25)
        if #queue > 0 then
            local t = table.remove(queue, 1)
            _G.__WC_N(t)
            local f = mk("Frame", {
                Size = UDim2.fromOffset(W - 26, 30), Position = UDim2.new(0.5, 0, 0, -44),
                AnchorPoint = Vector2.new(0.5, 0), BorderSizePixel = 0, ZIndex = 120,
            }, gui)
            fill(f, "bg2")
            corner(f)
            stroke(f)
            local accBar = mk("Frame", {
                Size = UDim2.new(0, 3, 1, -8), Position = UDim2.new(0, 5, 0, 4),
                BackgroundColor3 = CFG.accent, BorderSizePixel = 0,
            }, f)
            corner(accBar, 2)
            local l = mk("TextLabel", {
                Size = UDim2.new(1, -22, 1, 0), Position = UDim2.new(0, 14, 0, 0),
                BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9,
                TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Text = t,
            }, f)
            l.TextColor3 = CFG.accent
            local prog = mk("Frame", {
                Size = UDim2.fromScale(1, 0.07), Position = UDim2.new(0, 0, 1, -2),
                BackgroundColor3 = CFG.accent, BorderSizePixel = 0,
            }, f)
            Tween:Create(f, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0, 6) }):Play()
            Tween:Create(prog, TweenInfo.new(2, Enum.EasingStyle.Linear), { Size = UDim2.fromScale(0, 0.07) }):Play()
            task.delay(2, function()
                Tween:Create(f, TweenInfo.new(0.26), { Position = UDim2.new(0.5, 0, 0, -44) }):Play()
                task.delay(0.3, function() pcall(function() f:Destroy() end) end)
            end)
        end
    end
end)

-- ─────────────────────────────────────────────── desactivar todo
function shutAll()
    for k, v in pairs(CFG) do
        if type(v) == "boolean" and k ~= "antiAfk" and k ~= "antiVoid" then CFG[k] = false end
    end
    aimbotTarget = nil
    stopFly()
    clearChams()
    clearObjChams()
    for m, e in pairs(espMap) do delEsp(e) end
    espMap = {}
    for _, c in ipairs(hbFolder:GetChildren()) do c:Destroy() end
    local h = getHum()
    if h then
        h.MaxHealth = 100
        if h.Health > 100 then h.Health = 100 end
        h.WalkSpeed = 16
    end
    local cam = workspace.CurrentCamera
    if cam then cam.FieldOfView = 70 end
end

-- ─────────────────────────────────────────────── modal base
function modal(titleText)
    local back = mk("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 40,
    }, gui)
    local holder = mk("Frame", {
        Size = UDim2.fromOffset(W, 0), Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 50,
    }, back)
    fill(holder, "bg")
    corner(holder)
    stroke(holder)
    local hs = mk("UIScale", { Scale = 0.9 }, holder)
    Tween:Create(hs, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
    mk("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12) }, holder)
    mk("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, holder)
    local t = mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Font = Enum.Font.GothamBlack,
        TextSize = 12, TextWrapped = true, Text = titleText, ZIndex = 50,
    }, holder)
    t.TextColor3 = CFG.accent
    holder.AncestryChanged:Connect(function()
        if not holder.Parent then pcall(function() back:Destroy() end) end
    end)
    return holder
end

-- ─────────────────────────────────────────────── gate de key
KEY_CHARS = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
local keyBox
local gAva

function newKey()
    local t = { "WC-" }
    for _ = 1, 4 do
        local n = math.random(1, #KEY_CHARS)
        t[#t + 1] = KEY_CHARS:sub(n, n)
    end
    t[#t + 1] = "-"
    for _ = 1, 4 do
        t[#t + 1] = tostring(math.random(0, 9))
    end
    return table.concat(t)
end

function fillKey()
    if not keyBox then return end
    local k = newKey()
    keyBox.Text = k
    if setclipboard then pcall(setclipboard, k) end
    return k
end

GW = math.min(462, vp.X - 14)
GOFF = (vp.X > 620) and 26 or 0

local gate = mk("Frame", {
    Size = UDim2.fromOffset(GW, 0), Position = UDim2.new(0.5, GOFF, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0,
    AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 60,
}, gui)
fill(gate, "bg")
corner(gate)
stroke(gate)
local gateScale = mk("UIScale", { Scale = 0.9 }, gate)
Tween:Create(gateScale, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
mk("UIPadding", { PaddingTop = UDim.new(0, 12), PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18), PaddingBottom = UDim.new(0, 12) }, gate)
mk("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, gate)

local gGlow = mk("Frame", {
    Size = UDim2.fromOffset(58, 58), Position = UDim2.new(0.5, 0, 0, 0),
    AnchorPoint = Vector2.new(0.5, 0), BorderSizePixel = 0,
    BackgroundColor3 = CFG.accent, BackgroundTransparency = 0.8,
}, gate)
corner(gGlow, 29)

gAva = mk("ImageLabel", {
    Size = UDim2.fromOffset(50, 50), Position = UDim2.new(0.5, 0, 0, 4),
    AnchorPoint = Vector2.new(0.5, 0), BorderSizePixel = 0,
    Image = ava.Image, ScaleType = Enum.ScaleType.Crop, BackgroundTransparency = 1,
}, gate)
corner(gAva, 25)
stroke(gAva)

local gTitle = mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Font = Enum.Font.GothamBlack,
    TextSize = 13, TextWrapped = true, Text = "WEB CREATE OFICIAL\nSISTEMA DE LLAVE",
}, gate)
gTitle.TextColor3 = CFG.accent

keyBox = inputBox("key aleatoria lista", gate)
keyBox.Size = UDim2.new(1, 0, 0, 32)

local keyGen = button("GENERAR KEY", function()
    fillKey()
    notify("key nueva generada")
end, gate)

local keyGo = button("CONTINUAR", function()
    if #keyBox.Text < 4 then
        notify("key inválida")
        return
    end

    gate.Visible = false
    gate.ZIndex = 0
    setMin(false)
    pcall(function() gate:Destroy() end)

    local w = modal("BIENVENIDO A WEB CREATE OFICIAL\n" .. LP.DisplayName .. "\nbuena suerte")
    local go = button("ENTRAR", function() w:Destroy() end, w)
    go.ZIndex = 50
    task.delay(6, function() if w.Parent then w:Destroy() end end)
end, gate)

keyBox.FocusLost:Connect(function()
    if #keyBox.Text < 4 then fillKey() end
end)

task.defer(fillKey)
task.delay(1.15, closeSplash)

-- avatar en segundo plano (no bloquea el arranque)
task.spawn(function()
    if not (getcustomasset and writefile) then return end
    if isfile and isfile(AVATAR_FILE) then return end
    local ok = pcall(function()
        writefile(AVATAR_FILE, game:HttpGet(AVATAR_URL))
    end)
    if not ok then return end
    local ok2, a = pcall(getcustomasset, AVATAR_FILE)
    if ok2 and a then
        pcall(function() ava.Image = a end)
        if gAva then pcall(function() gAva.Image = a end) end
        if BUBBLE_AVA then pcall(function() BUBBLE_AVA.Image = a end) end
        if SAVA and SAVA.Parent then pcall(function() SAVA.Image = a end) end
    end
end)

-- ─────────────────────────────────────────────── confirmar salida
clsB.MouseButton1Click:Connect(function()
    local m = modal("¿Seguro que quieres quitar el panel?\nSe apagarán todas las funciones.")
    button("SÍ, QUITAR TODO", function()
        m:Destroy()
        shutAll()
        gui:Destroy()
        _G.__WC = nil
    end, m)
    button("NO, SEGUIR", function() m:Destroy() end, m)
end)

-- ─────────────────────────────────────────────── arranque
for _, p in ipairs(content:GetChildren()) do if p:IsA("Frame") then p.Visible = false end end
local first = content:FindFirstChildOfClass("Frame")
if first then first.Visible = true end
if tabBtns[1] then
    tabBtns[1].BackgroundColor3 = CFG.accent
    tabBtns[1].TextColor3 = Color3.fromRGB(18, 0, 0)
end
applyTheme()
stagger(first)

UIS.InputBegan:Connect(function(i, gp)
    if not gp and i.KeyCode == Enum.KeyCode.RightShift then
        if root.Visible then setMin(true) elseif not gate.Parent then setMin(false) end
    end
end)

_G.__WC = {
    cfg = CFG,
    unload = function()
        shutAll()
        gui:Destroy()
        _G.__WC = nil
    end,
}

print("[WEB CREATE] listo")

end, function(e) return tostring(e) .. "\n" .. tostring(debug.traceback()) end)

if not BOOT then
    print("[WEB CREATE] FALLO: " .. tostring(BOOTERR))
    warn("[WEB CREATE] " .. tostring(BOOTERR))
    pcall(function()
        local LPx = game:GetService("Players").LocalPlayer
        local parent = LPx and (LPx:FindFirstChild("PlayerGui") or LPx:WaitForChild("PlayerGui", 5))
        if not parent then parent = game:GetService("CoreGui") end
        local sg = Instance.new("ScreenGui")
        sg.Name = "WEBCREATE_ERR"
        sg.DisplayOrder = 99999
        sg.IgnoreGuiInset = true
        sg.Parent = parent

        local f = Instance.new("Frame")
        f.Size = UDim2.fromScale(1, 1)
        f.BackgroundColor3 = Color3.fromRGB(14, 6, 10)
        f.BorderSizePixel = 0
        f.Parent = sg

        local head = Instance.new("TextLabel")
        head.Size = UDim2.new(1, -20, 0, 34)
        head.Position = UDim2.new(0, 10, 0, 10)
        head.BackgroundTransparency = 1
        head.Font = Enum.Font.GothamBlack
        head.TextSize = 16
        head.TextXAlignment = Enum.TextXAlignment.Left
        head.TextColor3 = Color3.fromRGB(255, 90, 90)
        head.Text = "WEB CREATE · error de arranque"
        head.Parent = f

        local scroll = Instance.new("ScrollingFrame")
        scroll.Size = UDim2.new(1, -20, 1, -110)
        scroll.Position = UDim2.new(0, 10, 0, 48)
        scroll.BackgroundColor3 = Color3.fromRGB(24, 10, 16)
        scroll.BorderSizePixel = 0
        scroll.ScrollBarThickness = 4
        scroll.CanvasSize = UDim2.new()
        scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        scroll.Parent = f
        local sc = Instance.new("UICorner")
        sc.CornerRadius = UDim.new(0, 8)
        sc.Parent = scroll

        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, -16, 0, 0)
        l.Position = UDim2.new(0, 8, 0, 8)
        l.BackgroundTransparency = 1
        l.Font = Enum.Font.Code
        l.TextSize = 13
        l.TextWrapped = true
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextYAlignment = Enum.TextYAlignment.Top
        l.AutomaticSize = Enum.AutomaticSize.Y
        l.TextColor3 = Color3.fromRGB(255, 170, 170)
        l.Text = tostring(BOOTERR)
        l.Parent = scroll

        local copy = Instance.new("TextButton")
        copy.Size = UDim2.new(0.5, -15, 0, 38)
        copy.Position = UDim2.new(0, 10, 1, -48)
        copy.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        copy.BorderSizePixel = 0
        copy.Font = Enum.Font.GothamBold
        copy.TextSize = 12
        copy.TextColor3 = Color3.fromRGB(255, 255, 255)
        copy.Text = "COPIAR ERROR"
        copy.Parent = f
        local cc = Instance.new("UICorner")
        cc.CornerRadius = UDim.new(0, 8)
        cc.Parent = copy
        copy.MouseButton1Click:Connect(function()
            if setclipboard then pcall(function() setclipboard(tostring(BOOTERR)) end) end
            copy.Text = "COPIADO"
        end)

        local close = Instance.new("TextButton")
        close.Size = UDim2.new(0.5, -15, 0, 38)
        close.Position = UDim2.new(0.5, 5, 1, -48)
        close.BackgroundColor3 = Color3.fromRGB(50, 24, 34)
        close.BorderSizePixel = 0
        close.Font = Enum.Font.GothamBold
        close.TextSize = 12
        close.TextColor3 = Color3.fromRGB(255, 255, 255)
        close.Text = "CERRAR"
        close.Parent = f
        local cc2 = Instance.new("UICorner")
        cc2.CornerRadius = UDim.new(0, 8)
        cc2.Parent = close
        close.MouseButton1Click:Connect(function() sg:Destroy() end)
    end)
end