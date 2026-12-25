local a={cache={}}do do local function b()local c = game:GetService("Players")
local d = game:GetService("ReplicatedFirst")
local e = game:GetService("ReplicatedStorage")
local f = game:GetService("TeleportService")

local g = {}

g.PLACE_ID = 112731528776884
g.REMOTE_URL = "https://raw.githubusercontent.com/ttokennxyz/vaultcc/refs/heads/main/knifeduels.lua"

local h = [==[
if game.PlaceId ~= 112731528776884 then return end
if not _G.__kd_headed_ac_bypass then
	_G.__kd_headed_ac_bypass = true
	_G.__kd_bypass_clean = false
	local ReplicatedFirst = game:GetService("ReplicatedFirst")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RunService = game:GetService("RunService")
	local neutralized = false
	local function killAc(inst)
		if inst and inst:IsA("LocalScript") and inst.Name == "LocalScript" then
			pcall(function() inst.Disabled = true; neutralized = true end)
			pcall(function() inst:Destroy() end)
		end
	end
	killAc(ReplicatedFirst:FindFirstChild("LocalScript"))
	ReplicatedFirst.ChildAdded:Connect(killAc)
	pcall(function() RunService:UnbindFromRenderStep("AimWatch") end)
	local function xorCyclic(plain, key)
		local klen = #key
		local out = table.create(#plain)
		for i = 1, #plain do
			out[i] = string.char(bit32.bxor(string.byte(plain, i), string.byte(key, ((i - 1) % klen) + 1)))
		end
		return table.concat(out)
	end
	task.spawn(function()
		local rem = ReplicatedStorage:FindFirstChild("ACRem")
		local dl = os.clock() + 15
		while not rem and os.clock() < dl do
			task.wait(0.15)
			rem = ReplicatedStorage:FindFirstChild("ACRem")
		end
		if rem and (neutralized or rem.Name == "ACRem") then
			_G.__kd_bypass_clean = true
			local jobId = game.JobId
			while rem.Parent do
				local ts = math.floor(workspace:GetServerTimeNow())
				if ts > 1700000000 and #jobId > 0 then
					pcall(rem.FireServer, rem, xorCyclic("X-" .. tostring(ts), jobId))
				end
				task.wait(1)
			end
		end
	end)
end

task.spawn(function()
	if not game:IsLoaded() then game.Loaded:Wait() end
	local Players = game:GetService("Players")
	while not Players.LocalPlayer do task.wait(0.05) end
	task.wait(0.8)
	local env = getgenv and getgenv() or _G
	if env.VaultKnifeDuels_Unload or _G.__kd_rejoin_loaded then return end
	_G.__kd_rejoin_loaded = true
	if isfile and readfile and isfile("VaultCC/KnifeDuels/cached_script.lua") then
		local src = ""
		pcall(function() src = readfile("VaultCC/KnifeDuels/cached_script.lua") end)
		if type(src) == "string" and #src > 100 then
			local fn = loadstring(src, "vault_kd_rejoin")
			if fn then task.spawn(fn) return end
		end
	end
	local ok, body = pcall(function() return game:HttpGet(__REMOTE_URL__) end)
	if ok and type(body) == "string" and #body > 100 then
		local fn = loadstring(body, "vault_kd_remote")
		if fn then task.spawn(fn) end
	end
end)
]==]

function g.isBypassClean()
	if _G.__kd_bypass_clean == true then
		return true
	end
	if _G.__kd_headed_ac_bypass == true then
		local i = d:FindFirstChild("LocalScript")
		local j = e:FindFirstChild("ACRem")
		if j ~= nil and (i == nil or (i:IsA("LocalScript") and i.Disabled == true)) then
			_G.__kd_bypass_clean = true
			return true
		end
	end
	return false
end

local function i()
	if makefolder then
		pcall(makefolder, "VaultCC")
		pcall(makefolder, "VaultCC/KnifeDuels")
	end
end

function g.setAlwaysAutoload(j)
	i()
	if j then
		if writefile then
			pcall(writefile, "VaultCC/KnifeDuels/.always_autoload", "1")
		end
	else
		if delfile and isfile and isfile("VaultCC/KnifeDuels/.always_autoload") then
			pcall(delfile, "VaultCC/KnifeDuels/.always_autoload")
		end
	end
end

function g.isAlwaysAutoload()
	return isfile ~= nil and isfile("VaultCC/KnifeDuels/.always_autoload") == true
end

function g.saveRejoinScript()
	i()
	if writefile then
		pcall(writefile, "VaultCC/KnifeDuels/.rejoin_load", tostring(os.time()))
		
		if isfile and readfile and isfile("knifeduels_dbg.lua") and not isfile("VaultCC/KnifeDuels/.prefer_remote") then
			local j = ""
			pcall(function()
				j = readfile("knifeduels_dbg.lua")
			end)
			if type(j) == "string" and #j > 100 then
				pcall(writefile, "VaultCC/KnifeDuels/cached_script.lua", j)
				return
			end
		end
		local j = getgenv and getgenv() or _G
		if type(j.VaultKnifeDuels_SourceUrl) == "string" and j.VaultKnifeDuels_SourceUrl ~= "" then
			local k = string.format('loadstring(game:HttpGet(%q))()', j.VaultKnifeDuels_SourceUrl)
			pcall(writefile, "VaultCC/KnifeDuels/cached_script.lua", k)
		end
	end
end

function g.rejoinWithBypass()
	g.saveRejoinScript()
	local j = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
	if type(j) == "function" then
		local k = getgenv and getgenv() or _G
		local l = (type(k.VaultKnifeDuels_SourceUrl) == "string" and k.VaultKnifeDuels_SourceUrl ~= "")
			and k.VaultKnifeDuels_SourceUrl
			or g.REMOTE_URL
		local m = string.gsub(h, "__REMOTE_URL__", string.format("%q", l))
		pcall(j, m)
	end

	local k = c.LocalPlayer
	if not k then
		return false
	end

	local l
	l = f.TeleportInitFailed:Connect(function(m)
		if m == k then
			if l then
				l:Disconnect()
				l = nil
			end
			pcall(f.Teleport, f, game.PlaceId, k)
		end
	end)

	if type(game.JobId) == "string" and game.JobId ~= "" then
		local m = pcall(f.TeleportToPlaceInstance, f, game.PlaceId, game.JobId, k)
		if m then
			return true
		end
	end
	return pcall(f.Teleport, f, game.PlaceId, k)
end

return g
end function a.a()local c=a.cache.a if not c then c={c=b()}a.cache.a=c end return c.c end end do local function b()








if not LPH_OBFUSCATED then
    LPH_ATTRIBUTES = function(...) end
    OPTIMIZE = function(...) return ... end
    ERROR_HANDLING = function(...) return ... end
    ENCRYPT = function(...) return ... end
    PRESET = function(...) return ... end
    VM = function(...) return ... end
    FAST = "FAST"
    NONE = "NONE"
    NO_UPVALUES = "NO_UPVALUES"
    LPH_ENCSTR = function(c) return c end
    LPH_ENCNUM = function(c) return c end
    LPH_ENCBUF = function(c) return c end
    LPH_CRASH = function() end
    LPH_STACKALLOC = function(c) return table.create(c) end
    LPH_PRECHECK = function(...) end
    LPH_REWRITE = function(c) return c end
    LPH_LINE = 0
end

local c = game:GetService("UserInputService")
local d = game:GetService("RunService")
local e = game:GetService("Players")
local f = game:GetService("CoreGui")
local g = game:GetService("Workspace")
local h = game:GetService("HttpService")
local i = e.LocalPlayer
local j = g.CurrentCamera
local k = j.WorldToViewportPoint
local l = f
local m = e
local n = {}
local o
local p
local q
local r
local s
local t = h:GenerateGUID(false)

if getgenv().SensoryESP_Unload then
    pcall(getgenv().SensoryESP_Unload)
end

local u = l:FindFirstChild("SensoryESP_Chams")
if u then
    pcall(function() u:Destroy() end)
end

local v = g:FindFirstChild("SensoryESP_MeshChams")
if v then
    pcall(function() v:Destroy() end)
end

local function w(x)
    if not x then
        return false
    end

    if x:GetAttribute("SensoryESP_MeshCham") == true then
        return true
    end

    if x:IsA("Model") and x.Name == "ChamShells" then
        return true
    end

    if x:IsA("BasePart") and x.Name:match("^ChamShell_") then
        return true
    end

    if x:IsA("Highlight") and x.Name == "ChamShellHighlight" then
        return true
    end

    return false
end

local function x(y)
    if not y then
        return
    end

    for z, A in ipairs(y:GetDescendants()) do
        if w(A) then
            pcall(function() A:Destroy() end)
        end
    end
end

local function y(z)
    if not z then
        return
    end

    for A, B in ipairs(z:GetChildren()) do
        if w(B) then
            pcall(function() B:Destroy() end)
        end
    end
end

x(g)

for z, A in ipairs(m:GetPlayers()) do
    y(A.Character)
end

local function z()
    if not o or not o.Parent then
        o = Instance.new("Folder")
        o.Name = "SensoryESP_Chams"
        o.Parent = l
    end

    if not p or not p.Parent then
        p = Instance.new("Folder")
        p.Name = "SensoryESP_MeshChams"
        p.Parent = g
    end

    if not q or not q.Parent then
        q = Instance.new("ScreenGui")
        q.Name = "SensoryESP"
        q.ResetOnSpawn = false
        q.IgnoreGuiInset = true
        q.ZIndexBehavior = Enum.ZIndexBehavior.Global
        getgenv().SensoryESP_UI = q

        q.Parent = f
    end
end

local A = setmetatable({}, { __mode = "k" })
local B = function(B, C, D, E, F)
    LPH_ATTRIBUTES(VM(NONE))
    local G = D - C
    local H = G.Magnitude
    local I = math.deg(math.atan2(G.Y, G.X))

    B.Size = UDim2.new(0, math.floor(H + 0.5), 0, E)
    B.Position = UDim2.new(0, math.floor(C.X + G.X / 2 - H / 2 + 0.5), 0,
        math.floor(C.Y + G.Y / 2 - E / 2 + 0.5))
    B.Rotation = I
    B.BackgroundColor3 = F
    B.Visible = true
end

local C = {
    
    Enabled = false,
    Keybind = {
        Enabled = false,
        Key = Enum.KeyCode.Insert,
    },
    Players = false,
    LocalPlayer = false,
    LimitFPS = 70, 
    MaxDistance = 0, 
    DynamicBoxes = true,
    DynamicBoxesCheap = false,           
    DynamicBoxesIncludeAll = false,      
    VisibilityCheckRate = 0.3,
    Filter = nil, 
    FlagProvider = nil, 

    
    Boxes = false,
    BoxType = "Normal", 
    BoxColor = Color3.fromRGB(255, 255, 255),
    BoxThickness = 1,
    Outlines = {
        Style = "Full", 
        Color = Color3.fromRGB(0, 0, 0),
        Thickness = 1,
    },

    
    BoxFill = {
        Enabled = false,
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0.9,
        Gradient = {
            Enabled = false,
            Color1 = Color3.fromRGB(180, 255, 255),
            Color2 = Color3.fromRGB(0, 255, 255),
            Color3 = Color3.fromRGB(0, 120, 255),
            Rotation = 0,
            Animated = false,
            Speed = 64,          
            Direction = "Right", 
        }
    },

    
    HealthBar = {
        Enabled = false,
        
        
        
        
        Source = "Humanoid",
        Part = "Head", 
        Position = "Left", 
        SideGap = 2,
        Width = 2,
        ShowText = false,
        TextFollowBar = false,
        HideWhenFullHP = false,
        FollowGradientColorText = false,
        Font = "Smallest Pixel-7",
        TextSize = 9,
        Outline = {
            Style = "Full",
            Color = Color3.fromRGB(0, 0, 0),
        },
        Gradient = {
            Enabled = false,
            Color1 = Color3.fromRGB(0, 255, 0),   
            Color2 = Color3.fromRGB(255, 255, 0), 
            Color3 = Color3.fromRGB(255, 0, 0),   
        }
    },

    
    Names = false,
    TextSize = 12,
    TextColor = Color3.fromRGB(255, 255, 255),
    TextOutline = false,
    TextOutlineStyle = "Full", 
    TextGap = 3,
    Font = "Proggy Clean",
    TeamIndicator = {
        Enabled = false,
        Position = "Right", 
        UseTeamColor = false,
        Color = Color3.fromRGB(255, 255, 255),
        Compact = false,
        TextSize = 10,
    },
    FriendlyIndicator = {
        Enabled = false,
        Position = "Right", 
        CheckTeam = false,
        CheckFriends = false,
        Text = "[F]",
        Color = Color3.fromRGB(0, 255, 0),
    },
    Weapon = {
        Enabled = false,
        Gap = 1,
        OutlineStyle = "Full",
        Font = "Proggy Clean",
        TextSize = 12,
        Color = Color3.fromRGB(255, 255, 255),
        InventoryPath = "ReplicatedStorage.Players.%NAME%.Inventory",
        UseToolFallback = true,
    },

    
    Flags = {
        Enabled = false,
        Position = "Right",
        Gap = 2,
        SideGap = 4,
        TextGap = 2,
        OutlineStyle = "Full",
        Font = "Smallest Pixel-7",
        TextSize = 9,
        Options = {
            Idle = false,
            Moving = false,
            Jumping = false,
            Swimming = false,
        },
        Colors = {
            Idle = Color3.fromRGB(255, 255, 255),
            Moving = Color3.fromRGB(255, 255, 255),
            Jumping = Color3.fromRGB(255, 255, 255),
            Swimming = Color3.fromRGB(65, 65, 255),
        }
    },

    
    Skeleton = {
        Enabled = false,
        Color = Color3.fromRGB(255, 255, 255),
        Outline = false,
        OutlineColor = Color3.fromRGB(0, 0, 0),
        Gradient = {
            Enabled = false,
            Color1 = Color3.fromRGB(255, 255, 255),
            Color2 = Color3.fromRGB(100, 200, 255),
        },
    },

    
    OffScreenArrows = {
        Enabled = false,
        Size = 14,
        Color = Color3.fromRGB(255, 255, 255),
        OrbitRadius = 100,
        ArrowMode = "Camera",
        Outline = false,
        OutlineColor = Color3.fromRGB(0, 0, 0),
        Names = {
            Enabled = false,
            Font = "Smallest Pixel-7",
            TextSize = 9,
            Color = Color3.fromRGB(255, 255, 255),
            Outline = true,
            OutlineColor = Color3.fromRGB(0, 0, 0),
            Side = "Bottom",
            Gap = 4,
        },
        Distance = {
            Enabled = false,
            Font = "Smallest Pixel-7",
            TextSize = 9,
            Color = Color3.fromRGB(255, 255, 255),
            Outline = false,
            OutlineColor = Color3.fromRGB(0, 0, 0),
            Side = "Bottom",
            Gap = 2,
        },
    },

    
    Distance = {
        Enabled = false,
        Unit = "Meters",
        StudsPerMeter = 3,
        Ending = "m",
        Gap = 3,
        OutlineStyle = "Full",
        Font = "Proggy Clean",
        TextSize = 12,
        Color = Color3.fromRGB(255, 255, 255),
    },

    
    Chams = {
        Enabled = false,
        Type = "MeshChams", 

        Highlight = {
            FillColor = Color3.fromRGB(255, 255, 255),
            FillTransparency = 1,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            OutlineTransparency = 0,
            VisibleCheck = false, 
        },

        Adornment = {
            Color = Color3.fromRGB(59, 144, 204),
            VisibleColor = Color3.fromRGB(59, 204, 90),
            Transparency = 0.7,
            AlwaysOnTop = false,
            VisibleCheck = false,
        },

        
        
        MeshChams = {
            FillColor = Color3.fromRGB(59, 144, 204),
            FillTransparency = 0.6,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            OutlineTransparency = 0,
            VisibleCheck = false, 
        },
    },

    
    Directories = {
        
    





































































































































































}
}

local function D(E)
    if type(E) ~= "table" then
        return E
    end

    local F = {}
    for G, H in pairs(E) do
        F[G] = D(H)
    end
    return F
end

local function E(F, G)
    if type(G) ~= "table" then
        return F
    end

    for H, I in pairs(G) do
        if type(I) == "table" and type(F[H]) == "table" then
            E(F[H], I)
        else
            F[H] = I
        end
    end

    return F
end

local F = D(C)

local function G(H)
    if type(H) ~= "string" or H == "" then
        return ""
    end

    local I = {}
    for J in H:gmatch("[^%s%-_]+") do
        if J ~= "" then
            table.insert(I, J)
        end
    end

    if #I == 0 then
        return H
    end

    if #I == 1 then
        local J = I[1]
        if #J <= 4 then
            return J:upper()
        end
        return J:sub(1, 1):upper()
    end

    local J = {}
    for K, L in ipairs(I) do
        table.insert(J, L:sub(1, 1):upper())
    end
    return table.concat(J)
end

local function H(I)
    local J = math.clamp(math.floor(I.R * 255 + 0.5), 0, 255)
    local K = math.clamp(math.floor(I.G * 255 + 0.5), 0, 255)
    local L = math.clamp(math.floor(I.B * 255 + 0.5), 0, 255)
    return string.format("#%02X%02X%02X", J, K, L)
end



local I = {
    ["Proggy Clean"] = Enum.Font.SourceSans,
    ["Smallest Pixel-7"] = Enum.Font.SourceSans,
    ["Tahoma"] = Enum.Font.SourceSans,
    ["Minecraftia"] = Enum.Font.SourceSans,
    ["Tahoma Modern Bold"] = Enum.Font.SourceSansBold,
}

local J = {
    ["Tahoma"] = { TTF = "https://github.com/LuckyHub1/LuckyHub/raw/main/zekton_rg.ttf" },
    ["Minecraftia"] = { TTF = "https://github.com/LuckyHub1/LuckyHub/raw/refs/heads/main/Minecraftia.ttf" },
    ["Smallest Pixel-7"] = { TTF = "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/smallest_pixel-7.ttf" },
    ["Proggy Clean"] = { TTF = "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/ProggyClean.ttf" },
    ["Tahoma Modern Bold"] = { TTF = "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Tahoma-Modern-Bold.ttf" },
}

local K = { Loaded = {} }
local L = true


local M = {
    
    { "UpperTorso", "LowerTorso" },
    
    { "Head", "UpperTorso" },
    
    { "UpperTorso", "LeftUpperArm" },
    { "LeftUpperArm", "LeftLowerArm" },
    { "LeftLowerArm", "LeftHand" },
    
    { "UpperTorso", "RightUpperArm" },
    { "RightUpperArm", "RightLowerArm" },
    { "RightLowerArm", "RightHand" },
    
    { "LowerTorso", "LeftUpperLeg" },
    { "LeftUpperLeg", "LeftLowerLeg" },
    { "LeftLowerLeg", "LeftFoot" },
    
    { "LowerTorso", "RightUpperLeg" },
    { "RightUpperLeg", "RightLowerLeg" },
    { "RightLowerLeg", "RightFoot" },
}

local function N(O, P)
    local Q = O:FindFirstChild(P)
    if Q then return Q.Position end

    
    if P == "Head" then
        Q = O:FindFirstChild("Head")
    elseif P == "UpperTorso" then
        Q = O:FindFirstChild("Torso")
    elseif P == "LowerTorso" then
        Q = O:FindFirstChild("Torso")
        if Q then return (Q.CFrame * CFrame.new(0, -1.2, 0)).Position end
    elseif P == "LeftUpperArm" then
        Q = O:FindFirstChild("Left Arm") or O:FindFirstChild("LeftArm")
    elseif P == "LeftLowerArm" then
        Q = O:FindFirstChild("Left Arm") or O:FindFirstChild("LeftArm")
        if Q then return (Q.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif P == "LeftHand" then
        Q = O:FindFirstChild("Left Arm") or O:FindFirstChild("LeftArm")
        if Q then return (Q.CFrame * CFrame.new(0, -1.5, 0)).Position end
    elseif P == "RightUpperArm" then
        Q = O:FindFirstChild("Right Arm") or O:FindFirstChild("RightArm")
    elseif P == "RightLowerArm" then
        Q = O:FindFirstChild("Right Arm") or O:FindFirstChild("RightArm")
        if Q then return (Q.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif P == "RightHand" then
        Q = O:FindFirstChild("Right Arm") or O:FindFirstChild("RightArm")
        if Q then return (Q.CFrame * CFrame.new(0, -1.5, 0)).Position end
    elseif P == "LeftUpperLeg" then
        Q = O:FindFirstChild("Left Leg") or O:FindFirstChild("LeftLeg")
    elseif P == "LeftLowerLeg" then
        Q = O:FindFirstChild("Left Leg") or O:FindFirstChild("LeftLeg")
        if Q then return (Q.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif P == "LeftFoot" then
        Q = O:FindFirstChild("Left Leg") or O:FindFirstChild("LeftLeg")
        if Q then return (Q.CFrame * CFrame.new(0, -1.5, 0)).Position end
    elseif P == "RightUpperLeg" then
        Q = O:FindFirstChild("Right Leg") or O:FindFirstChild("RightLeg")
    elseif P == "RightLowerLeg" then
        Q = O:FindFirstChild("Right Leg") or O:FindFirstChild("RightLeg")
        if Q then return (Q.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif P == "RightFoot" then
        Q = O:FindFirstChild("Right Leg") or O:FindFirstChild("RightLeg")
        if Q then return (Q.CFrame * CFrame.new(0, -1.5, 0)).Position end
    end

    return Q and Q.Position
end
local O = writefile and isfile and getcustomasset
local function P(Q, R)
    if not O then return end
    local S = Q:gsub("%s+", "")
    local T, U = pcall(function() return game:HttpGet(R) end)
    if not T or not U or U == "" then return end
    local V = pcall(writefile, S .. ".ttf", U)
    if not V then return end
    local W = pcall(function()
        local W = {
            name = S,
            faces = { { name = "Regular", weight = 400, style = "normal", assetId = getcustomasset(S .. ".ttf") } }
        }
        writefile(S .. ".ttf.json", h:JSONEncode(W))
    end)
    if not W then return end
    local X, Y = pcall(Font.new, getcustomasset(S .. ".ttf.json"), Enum.FontWeight.Regular)
    if X and Y then
        K.Loaded[Q] = Y
    end
end

local function Q()
    if not O then L = false; return end
    for R, S in pairs(J) do
        if K.Loaded[R] then continue end
        P(R, S.TTF)
    end
    L = false
    for R in pairs(J) do
        if not K.Loaded[R] then L = true; break end
    end
end

task.spawn(function()
    task.wait(1)
    Q()
end)



local R = {}


local function S(T)
    local U = string.split(T, ".")
    local V = game
    for W, X in ipairs(U) do
        if V == game and (X == "Workspace" or X == "workspace") then
            V = g
        elseif V == game and X == "Players" then
            V = e
        else
            local Y = V:FindFirstChild(X)
            if Y then
                V = Y
            else
                return nil
            end
        end
    end
    return V ~= game and V or nil
end

local function T(U)
    local V = Instance.new("Frame")
    V.BorderSizePixel = 0
    V.BackgroundColor3 = C.BoxColor
    V.Parent = U

    local W = Instance.new("Frame")
    W.BorderSizePixel = 0
    W.BackgroundColor3 = C.Outlines.Color
    W.ZIndex = 0
    W.Parent = V

    return V, W
end

local aa = function(U)
    LPH_ATTRIBUTES(VM(NONE))
    local V = {
        Visible = false,
        Lines = {},
        Outlines = {},
        CornerLines = {},
        CornerOutlines = {},

        FlagLabels = {},
        LastVisCheck = 0,
        CachedModelVisible = true
    }

    local W = Instance.new("Frame")
    W.BackgroundTransparency = 1
    W.Name = "ESPObj"
    W.Parent = q
    V.Container = W

    local X = Instance.new("Frame")
    X.BorderSizePixel = 0
    X.ZIndex = 0
    X.Visible = false
    X.Parent = W
    V.BoxFill = X

    local Y = Instance.new("UIGradient")
    Y.Parent = X
    V.BoxFillGradient = Y

    for Z = 1, 4 do
        local _, aa = T(W)
        V.Lines[Z] = _
        V.Outlines[Z] = aa
    end

    for aa = 1, 8 do
        local Z, _ = T(W)
        Z.Visible = false
        _.Visible = false
        V.CornerLines[aa] = Z
        V.CornerOutlines[aa] = _
    end

    local function aa(Z)
        Z.BackgroundTransparency = 1
        Z.Size = UDim2.new(0, 100, 0, C.TextSize)
        Z.Font = I[C.Font] or Enum.Font.Code
        if K.Loaded[C.Font] then
            Z.FontFace = K.Loaded[C.Font]
        end
        Z.TextSize = C.TextSize
        Z.TextColor3 = C.TextColor
        Z.TextStrokeTransparency = 1
        Z.ZIndex = 2
        Z.Parent = W

        local _ = Instance.new("UIStroke")
        _.Thickness = 1
        _.Color = C.TextOutlineColor or C.Outlines.Color
        _.LineJoinMode = Enum.LineJoinMode.Miter
        _.Enabled = C.TextOutline
        _.Parent = Z
        A[Z] = _
    end

    local Z = Instance.new("TextLabel")
    aa(Z)
    Z.TextYAlignment = Enum.TextYAlignment.Bottom
    Z.RichText = true
    Z.Text = U
    Z.Visible = C.Names
    V.Text = Z

    V.TeamText = nil
    V.TeamTextStroke = nil
    V.FriendlyText = nil
    V.FriendlyTextStroke = nil

    local _ = Instance.new("TextLabel")
    aa(_)
    _.TextYAlignment = Enum.TextYAlignment.Top
    _.Visible = false
    V.DistanceText = _

    local ab = Instance.new("TextLabel")
    aa(ab)
    ab.TextYAlignment = Enum.TextYAlignment.Top
    ab.Visible = false
    V.WeaponText = ab

    local ac = Instance.new("Frame")
    ac.BackgroundColor3 = C.Outlines.Color
    ac.BorderSizePixel = 0
    ac.Visible = false
    ac.ZIndex = 1
    ac.Parent = W
    V.HealthBarOutline = ac

    local ad = Instance.new("Frame")
    ad.BackgroundTransparency = 1
    ad.ClipsDescendants = true
    ad.BorderSizePixel = 0
    ad.ZIndex = 2
    ad.Parent = ac
    V.HealthBarContainer = ad

    local ae = Instance.new("Frame")
    ae.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ae.BorderSizePixel = 0
    ae.ZIndex = 2
    ae.Parent = ad
    V.HealthBar = ae

    local af = Instance.new("UIGradient")
    af.Enabled = C.HealthBar.Gradient.Enabled
    af.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, C.HealthBar.Gradient.Color1),
        ColorSequenceKeypoint.new(0.5, C.HealthBar.Gradient.Color2),
        ColorSequenceKeypoint.new(1, C.HealthBar.Gradient.Color3)
    })
    af.Parent = ae
    V.HealthGradient = af

    local ag = Instance.new("TextLabel")
    aa(ag)
    ag.TextYAlignment = Enum.TextYAlignment.Center
    ag.ZIndex = 3
    ag.Visible = false
    V.HealthText = ag

    for ah = 1, 12 do 
        local ai = Instance.new("TextLabel")
        aa(ai)
        ai.TextSize = C.Flags.TextSize
        ai.Font = I[C.Flags.Font] or Enum.Font.Code
        if K.Loaded[C.Flags.Font] then
            ai.FontFace = K.Loaded[C.Flags.Font]
        end
        ai.Visible = false
        V.FlagLabels[ah] = ai
    end

    V.Bones = {}
    V.BoneOutlines = {}
    for ah = 1, #M do
        local ai = Instance.new("Frame")
        ai.BorderSizePixel = 0
        ai.Visible = false
        ai.ZIndex = 1
        ai.Parent = W
        V.BoneOutlines[ah] = ai

        local aj = Instance.new("Frame")
        aj.BorderSizePixel = 0
        aj.Visible = false
        aj.ZIndex = 2
        aj.Parent = W
        V.Bones[ah] = aj
    end

    local ah = Instance.new("TextLabel")
    ah.BackgroundTransparency = 1
    ah.Text = "▲"
    ah.TextColor3 = C.OffScreenArrows.Color
    ah.TextSize = C.OffScreenArrows.Size
    ah.Font = Enum.Font.SourceSans
    ah.Size = UDim2.new(0, C.OffScreenArrows.Size * 2, 0, C.OffScreenArrows.Size * 2)
    ah.ZIndex = 100
    ah.Visible = false
    ah.Parent = q
    V.ArrowInner = ah

    local ai = Instance.new("TextLabel")
    ai.BackgroundTransparency = 1
    ai.Text = "▲"
    ai.TextColor3 = C.OffScreenArrows.OutlineColor
    ai.TextSize = C.OffScreenArrows.Size + 2
    ai.Font = Enum.Font.SourceSans
    ai.Size = UDim2.new(0, (C.OffScreenArrows.Size + 2) * 2, 0, (C.OffScreenArrows.Size + 2) * 2)
    ai.ZIndex = 99
    ai.Visible = false
    ai.Parent = q
    V.ArrowOutline = ai

    local function aj()
        local ak = Instance.new("TextLabel")
        ak.BackgroundTransparency = 1
        ak.Size = UDim2.new(0, 150, 0, 12)
        ak.TextStrokeTransparency = 1
        ak.ZIndex = 110
        ak.TextColor3 = Color3.fromRGB(255, 255, 255)
        ak.Visible = false
        ak.Parent = q
        local al = Instance.new("UIStroke")
        al.Parent = ak
        A[ak] = al
        return ak
    end
    V.ArrowName = aj()
    V.ArrowDist = aj()

    V.Adornments = {}
    V.Highlight = nil

    V.Destroy = function()
        W:Destroy()
        if V.Highlight then V.Highlight:Destroy() end
        if V.MeshShell then V.MeshShell:Destroy() end
        for ak, al in pairs(V.Adornments) do al:Destroy() end
        if V.ArrowInner then V.ArrowInner:Destroy() end
        if V.ArrowOutline then V.ArrowOutline:Destroy() end
        if V.ArrowName then V.ArrowName:Destroy() end
        if V.ArrowDist then V.ArrowDist:Destroy() end
    end

    return V
end



local function ab(ac)
    if not ac then return nil end
    local ad = ac:FindFirstChild("Health")
    if ad and ad:IsA("ValueBase") then
        return ad.Value, (ad:GetAttribute("MaxHealth") or 100)
    end
    return nil
end


local function ac(ad, ae, af, ag)
    if af == "Average" then
        local ah, ai, aj = 0, 0, 0
        for ak, al in ipairs(ad:GetChildren()) do
            if al:IsA("BasePart") then
                local U, V = ab(al)
                if U then
                    ah = ah + U
                    ai = ai + V
                    aj = aj + 1
                end
            end
        end
        if aj > 0 then return ah / aj, ai / aj end
    elseif af == "Part" then
        local ah, ai = ab(ad:FindFirstChild(ag))
        if ah then return ah, ai end
    end

    
    if ae then
        return ae.Health, ae.MaxHealth
    end
    return 100, 100
end

local ad = function(ad, ae, af, ag, ah, ai, aj, ak,
                                               al,
                                               U, V)
    LPH_ATTRIBUTES(VM(NONE))
    local W = {}
    local function X(Y)
        local Z = W[Y]
        if Z ~= nil then return Z end
        local _ = Y:split(".")
        local am = U
        local an = C

        local ao = true
        for ap, aq in ipairs(_) do
            if type(am) == "table" and am[aq] ~= nil then
                am = am[aq]
            else
                ao = false
                break
            end
        end

        if ao then
            W[Y] = am
            return am
        end

        local ap = an
        for aq, ar in ipairs(_) do
            ap = ap[ar]
        end
        W[Y] = ap
        return ap
    end

    local am = tick()
    local an = not ak and ai:FindFirstChild("Humanoid") or nil

    
    local ao = X("MaxDistance")
    if ao and ao > 0 and ah and ah > ao then
        ad.Container.Visible = false
        if ad.Highlight then ad.Highlight:Destroy() ad.Highlight = nil end
        if ad.MeshShell then ad.MeshShell:Destroy() ad.MeshShell = nil ad.MeshHighlight = nil end
        if ad.Adornments then for ap, aq in pairs(ad.Adornments) do aq.Visible = false end end
        if ad.ArrowInner then
            ad.ArrowInner.Visible = false
            ad.ArrowOutline.Visible = false
            ad.ArrowName.Visible = false
            ad.ArrowDist.Visible = false
        end
        if ad.Bones then for ap, aq in ipairs(ad.Bones) do aq.Visible = false end end
        if ad.BoneOutlines then for ap, aq in ipairs(ad.BoneOutlines) do aq.Visible = false end end
        return
    end

    
    local ap = (an and an.Health <= 0)
    local aq = X("Chams.Enabled")
    if aq and not ap then
        local ar = X("Chams.Type")
        if ar == "Highlight" and (ai:IsA("Model") or ai:IsA("BasePart")) then
            
            if ad.MeshShell then
                ad.MeshShell:Destroy()
                ad.MeshShell = nil
                ad.MeshHighlight = nil
            end
            if not ad.Highlight then
                ad.Highlight = Instance.new("Highlight")
            end
            local Y = ad.Highlight
            Y.Parent = o
            Y.Adornee = ai
            Y.FillColor = X("Chams.Highlight.FillColor")
            Y.FillTransparency = X("Chams.Highlight.FillTransparency")
            Y.OutlineColor = X("Chams.Highlight.OutlineColor")
            Y.OutlineTransparency = X("Chams.Highlight.OutlineTransparency")
            Y.DepthMode = X("Chams.Highlight.VisibleCheck") and Enum.HighlightDepthMode.Occluded or
                Enum.HighlightDepthMode.AlwaysOnTop
            Y.Enabled = true

            
            if ad.Adornments then
                for Z, _ in pairs(ad.Adornments) do _.Visible = false end
            end
        elseif ar == "Adornment" then
            if ad.Highlight then
                ad.Highlight:Destroy()
                ad.Highlight = nil
            end
            
            if ad.MeshShell then
                ad.MeshShell:Destroy()
                ad.MeshShell = nil
                ad.MeshHighlight = nil
            end

            local Y = ai:IsA("Model") and ai:GetChildren() or { ai }
            local Z = 0

            local _ = X("Chams.Adornment.VisibleCheck")
            local as = X("VisibilityCheckRate") or 0.1
            local at = am
            local au = ad.LastVisCheck or 0
            local av = (at - au) > as

            if _ and av then
                ad.LastVisCheck = at
                local aw = { l }
                if i.Character then table.insert(aw, i.Character) end
                if ai:IsA("Model") then
                    for ax, ay in ipairs(ai:GetDescendants()) do table.insert(aw, ay) end
                else
                    table.insert(aw, ai)
                end

                local ax = ai:IsA("Model") and
                    (ai.PrimaryPart or ai:FindFirstChild("HumanoidRootPart") or ai:FindFirstChildWhichIsA("BasePart")) or
                    ai
                if ax and ax:IsA("BasePart") then
                    local ay = j:GetPartsObscuringTarget({ ax.Position }, aw)
                    ad.CachedModelVisible = (#ay == 0)
                end
            end

            local aw = X("Chams.Adornment.Color")
            local ax = X("Chams.Adornment.VisibleColor")
            local ay = (_ and ad.CachedModelVisible) and ax or aw

            for az, aA in ipairs(Y) do
                if aA:IsA("BasePart") and aA.Name ~= "HumanoidRootPart" then
                    Z = Z + 1
                    local aB = ad.Adornments[Z]
                    if not aB then
                        aB = Instance.new("BoxHandleAdornment")
                        aB.Name = "Cham"
                        aB.Parent = o
                        ad.Adornments[Z] = aB
                    end

                    aB.Adornee = aA
                    aB.Size = aA.Size
                    aB.Color3 = ay
                    aB.Transparency = X("Chams.Adornment.Transparency")
                    aB.AlwaysOnTop = X("Chams.Adornment.AlwaysOnTop")
                    aB.ZIndex = 10
                    aB.Visible = true
                end
            end
            
            for az = Z + 1, #ad.Adornments do
                ad.Adornments[az].Visible = false
            end
        elseif ar == "MeshChams" then
            
            
            local as = e:GetPlayerFromCharacter(ai)
            if not as then
                if ad.MeshShell then
                    ad.MeshShell:Destroy()
                    ad.MeshShell = nil
                    ad.MeshHighlight = nil
                end
            else
                
                if ad.Highlight then
                    ad.Highlight:Destroy()
                    ad.Highlight = nil
                end
                if ad.Adornments then
                    for at, au in pairs(ad.Adornments) do au.Visible = false end
                end

                
                if not ad.MeshShell or not ad.MeshShell.Parent then
                    if ad.MeshShell then
                        ad.MeshShell:Destroy()
                        ad.MeshShell = nil
                        ad.MeshHighlight = nil
                    end

                    y(ai)

                    local at      = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }
                    local au     = {
                        "Head", "UpperTorso", "LowerTorso",
                        "LeftUpperArm", "LeftLowerArm", "LeftHand",
                        "RightUpperArm", "RightLowerArm", "RightHand",
                        "LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
                        "RightUpperLeg", "RightLowerLeg", "RightFoot",
                    }
                    local av = ai:FindFirstChild("Humanoid")
                    local aw        = av and (av.RigType == Enum.HumanoidRigType.R15)
                    local ax    = aw and au or at

                    local ay   = Instance.new("Model")
                    ay.Name    = "ChamShells"
                    ay:SetAttribute("SensoryESP_MeshCham", true)
                    ay:SetAttribute("SensoryESP_RunId", t)
                    ay.Parent = ai

                    for az, aA in ipairs(ax) do
                        local aB = ai:FindFirstChild(aA)
                        if aB and aB:IsA("BasePart") then
                            local Y = Instance.new("Part")
                            Y.Name  = "ChamShell_" .. aA
                            Y:SetAttribute("SensoryESP_MeshCham", true)
                            Y:SetAttribute("SensoryESP_RunId", t)
                            Y.Size         = aB.Size * 1.015
                            Y.Transparency = 0.9999999
                            Y.CastShadow   = false
                            Y.CanCollide   = false
                            Y.CanQuery     = false
                            Y.CanTouch     = false
                            Y.Anchored     = false
                            Y.Massless     = true
                            Y.CFrame       = aB.CFrame
                            Y.Parent       = ay

                            local Z         = Instance.new("Weld")
                            Z.Part0         = Y
                            Z.Part1         = aB
                            Z.C0            = CFrame.new()
                            Z.C1            = CFrame.new()
                            Z.Parent        = Y
                        end
                    end

                    
                    local az = Instance.new("Highlight")
                    az.Name  = "ChamShellHighlight"
                    az:SetAttribute("SensoryESP_MeshCham", true)
                    az:SetAttribute("SensoryESP_RunId", t)
                    az.Adornee           = ay
                    az.Parent            = ay
                    ad.MeshShell     = ay
                    ad.MeshHighlight = az
                end

                
                if ad.MeshHighlight then
                    local at               = ad.MeshHighlight
                    at.FillColor           = X("Chams.MeshChams.FillColor")
                    at.FillTransparency    = X("Chams.MeshChams.FillTransparency")
                    at.OutlineColor        = X("Chams.MeshChams.OutlineColor")
                    at.OutlineTransparency = X("Chams.MeshChams.OutlineTransparency")
                    at.DepthMode           = X("Chams.MeshChams.VisibleCheck")
                        and Enum.HighlightDepthMode.Occluded
                        or Enum.HighlightDepthMode.AlwaysOnTop
                    at.Enabled             = true
                end
            end
        end
    else
        
        if ad.Highlight then
            ad.Highlight:Destroy()
            ad.Highlight = nil
        end
        if ad.Adornments then
            for ar, as in pairs(ad.Adornments) do as.Visible = false end
        end
        if ad.MeshShell then
            ad.MeshShell:Destroy()
            ad.MeshShell = nil
            ad.MeshHighlight = nil
        end
    end

    local function ar(as, at, au)
        local av = A[as] or as:FindFirstChildOfClass("UIStroke")
        if not av then return end
        if at == "None" then
            av.Enabled = false
        elseif at == "Shadow" then
            av.Enabled = true
            av.Thickness = 1
            av.Color = au or Color3.fromRGB(0, 0, 0)
        else
            av.Enabled = true
            av.Thickness = 1
            av.Color = au or Color3.fromRGB(0, 0, 0)
        end
    end

    
    if ad.ArrowInner and X("OffScreenArrows.Enabled") and ai:IsA("Model") then
        local as = ai.PrimaryPart or ai:FindFirstChild("HumanoidRootPart") or ai:FindFirstChildWhichIsA("BasePart")
        if as then
            local at = j:WorldToViewportPoint(as.Position)
            local au = j.ViewportSize
            local av, aw = au.X / 2, au.Y / 2
            local ax = at.Z > 0 and at.X >= 0 and at.X <= au.X and at.Y >= 0 and at.Y <= au.Y
            if not ax then
                local ay = X("OffScreenArrows.OrbitRadius")
                local az, aA, aB
                if X("OffScreenArrows.ArrowMode") == "Compass" then
                    
                    local Y = i.Character and (
                        i.Character:FindFirstChild("HumanoidRootPart") or
                        i.Character:FindFirstChild("Torso") or
                        i.Character:FindFirstChildWhichIsA("BasePart")
                    )
                    local Z = Y and Y.Position or j.CFrame.Position
                    local _ = (Vector3.new(as.Position.X, 0, as.Position.Z) - Vector3.new(Z.X, 0, Z.Z)).Unit
                    local aC = Y and Y.CFrame:VectorToObjectSpace(_) or _
                    az, aA = aC.X, aC.Z
                    aB = math.deg(math.atan2(aC.Z, aC.X)) + 90
                else
                    
                    local aC = (as.Position - j.CFrame.Position).Unit
                    local Y = j.CFrame:VectorToObjectSpace(aC)
                    az, aA = Y.X, -Y.Y
                    aB = math.deg(math.atan2(-Y.Y, Y.X)) + 90
                end
                local aC = math.sqrt(az * az + aA * aA)
                if aC > 0.001 then
                    az, aA = az / aC, aA / aC
                else
                    az, aA = 0, -1
                end
                local Y, Z = av + az * ay, aw + aA * ay
                local _ = X("OffScreenArrows.Size")
                local aD = X("OffScreenArrows.Color")

                if X("OffScreenArrows.Outline") then
                    ad.ArrowOutline.TextSize = _ + 2
                    ad.ArrowOutline.TextColor3 = X("OffScreenArrows.OutlineColor")
                    ad.ArrowOutline.Position = UDim2.new(0, Y - _ - 2, 0, Z - _ - 2)
                    ad.ArrowOutline.Rotation = aB
                    ad.ArrowOutline.Visible = true
                else
                    ad.ArrowOutline.Visible = false
                end

                local aE = I[X("OffScreenArrows.Font")] or Enum.Font.SourceSans
                ad.ArrowInner.Text = "▲"
                ad.ArrowInner.Font = aE
                ad.ArrowInner.TextSize = _
                ad.ArrowInner.TextColor3 = aD
                ad.ArrowInner.Position = UDim2.new(0, Y - _, 0, Z - _)
                ad.ArrowInner.Size = UDim2.new(0, _ * 2, 0, _ * 2)
                ad.ArrowInner.Rotation = aB
                ad.ArrowInner.Visible = true

                
                local aF = Z + _ + 4

                if X("OffScreenArrows.Names.Enabled") and ag and ag ~= "" then
                    local aG = X("OffScreenArrows.Names.Font")
                    local aH = X("OffScreenArrows.Names.TextSize")
                    local aI = I[aG] or Enum.Font.Code
                    local aJ = K.Loaded[aG]
                    local aK = X("OffScreenArrows.Names.Side")
                    local aL = X("OffScreenArrows.Names.Gap") or 4
                    local aM = X("OffScreenArrows.Names.Color")
                    local aN = X("OffScreenArrows.Names.Outline")
                    local aO = X("OffScreenArrows.Names.OutlineColor")
                    ad.ArrowName.Font = aI
                    if aJ then ad.ArrowName.FontFace = aJ end
                    ad.ArrowName.TextSize = aH
                    ad.ArrowName.TextColor3 = aM
                    ad.ArrowName.Text = ag
                    if aK == "Top" then
                        ad.ArrowName.Position = UDim2.new(0, Y - 75, 0, Z - _ - aL - aH)
                    elseif aK == "Left" then
                        ad.ArrowName.Position = UDim2.new(0, Y - _ - aL - 150, 0, Z - 6)
                    elseif aK == "Right" then
                        ad.ArrowName.Position = UDim2.new(0, Y + _ + aL, 0, Z - 6)
                    else
                        ad.ArrowName.Position = UDim2.new(0, Y - 75, 0, aF)
                        aF = aF + aH + 1
                    end
                    ar(ad.ArrowName, aN and "Full" or "None", aO or Color3.fromRGB(0, 0, 0))
                    ad.ArrowName.Visible = true
                else
                    ad.ArrowName.Visible = false
                end

                if X("OffScreenArrows.Distance.Enabled") then
                    local aG = X("OffScreenArrows.Distance.Font")
                    local aH = X("OffScreenArrows.Distance.TextSize")
                    local aI = I[aG] or Enum.Font.Code
                    local aJ = K.Loaded[aG]
                    local aK = X("OffScreenArrows.Distance.Side")
                    local aL = X("OffScreenArrows.Distance.Gap") or 2
                    local aM = X("OffScreenArrows.Distance.Color")
                    local aN = X("OffScreenArrows.Distance.Outline")
                    local aO = X("OffScreenArrows.Distance.OutlineColor")
                    local aP = X("Distance.Unit")
                    local aQ
                    if aP == "Meters" then
                        aQ = math.floor(ah / X("Distance.StudsPerMeter"))
                    else
                        aQ = math.floor(ah)
                    end
                    ad.ArrowDist.Font = aI
                    if aJ then ad.ArrowDist.FontFace = aJ end
                    ad.ArrowDist.TextSize = aH
                    ad.ArrowDist.TextColor3 = aM
                    ad.ArrowDist.Text = aQ .. X("Distance.Ending")
                    if aK == "Top" then
                        ad.ArrowDist.Position = UDim2.new(0, Y - 75, 0, Z - _ - aL - aH)
                    elseif aK == "Left" then
                        ad.ArrowDist.Position = UDim2.new(0, Y - _ - aL - 150, 0, Z - 6)
                    elseif aK == "Right" then
                        ad.ArrowDist.Position = UDim2.new(0, Y + _ + aL, 0, Z - 6)
                    else
                        ad.ArrowDist.Position = UDim2.new(0, Y - 75, 0, aF)
                    end
                    ar(ad.ArrowDist, aN and "Full" or "None", aO or Color3.fromRGB(0, 0, 0))
                    ad.ArrowDist.Visible = true
                else
                    ad.ArrowDist.Visible = false
                end
            else
                ad.ArrowInner.Visible = false
                ad.ArrowOutline.Visible = false
                ad.ArrowName.Visible = false
                ad.ArrowDist.Visible = false
            end
        else
            ad.ArrowInner.Visible = false
            ad.ArrowOutline.Visible = false
            ad.ArrowName.Visible = false
            ad.ArrowDist.Visible = false
        end
    else
        if ad.ArrowInner then
            ad.ArrowInner.Visible = false
            ad.ArrowOutline.Visible = false
            ad.ArrowName.Visible = false
            ad.ArrowDist.Visible = false
        end
    end

    if not V or not ae or not af then
        ad.Container.Visible = false
        return
    end

    ad.Container.Visible = true
    ad.Container.ZIndex = ak and 1 or 10
    if X("Names") then
        ad.Text.Text = ag
    end

    local as = X("TextOutlineStyle")
    
    if X("TextOutline") == false then as = "None" end
    local at = X("TextOutlineColor") or X("Outlines.Color")

    local au = X("BoxThickness")
    local av = X("Outlines.Thickness")
    local aw = X("TextSize")
    local ax = X("TextColor")
    local ay = X("Font")
    local az = I[ay] or Enum.Font.Code
    local aA = K.Loaded[ay]
    local aB = X("BoxColor")
    
    ad.Text.TextSize = aw
    ad.Text.TextColor3 = ax
    ad.Text.Font = az
    if aA then
        ad.Text.FontFace = aA
    end
    ar(ad.Text, as, at)

    do
        local aC = X("Distance.Font")
        local aD = I[aC] or Enum.Font.Code
        ad.DistanceText.TextSize = X("Distance.TextSize") or aw
        ad.DistanceText.TextColor3 = X("Distance.Color")
        ad.DistanceText.Font = aD
        if K.Loaded[aC] then
            ad.DistanceText.FontFace = K.Loaded[aC]
        end
        ar(ad.DistanceText, X("Distance.OutlineStyle") or as, at)
    end

    do
        local aC = X("Weapon.Font")
        local aD = I[aC] or Enum.Font.Code
        ad.WeaponText.TextSize = X("Weapon.TextSize") or aw
        ad.WeaponText.TextColor3 = X("Weapon.Color")
        ad.WeaponText.Font = aD
        if K.Loaded[aC] then
            ad.WeaponText.FontFace = K.Loaded[aC]
        end
        ar(ad.WeaponText, X("Weapon.OutlineStyle") or as, at)
    end

    local aC, aD = math.floor(ae.X), math.floor(ae.Y)
    local aE, aF = math.floor(af.X), math.floor(af.Y)
    local aG, aH = math.floor(aC - aE / 2), math.floor(aD - aF / 2)

    
    local aI, aJ, aK = 100, 100, 1
    local aL = X("HealthBar.Source")
    local aM = ai:GetAttribute("HP")
    local aN = ai:GetAttribute("MaxHP")
    if type(aM) == "number" then
        aI = aM
        aJ = type(aN) == "number" and math.max(1, aN) or (an and math.max(1, an.MaxHealth) or 100)
        aK = math.clamp(aI / aJ, 0, 1)
    elseif aL and aL ~= "Humanoid" then
        aI, aJ = ac(ai, an, aL, X("HealthBar.Part"))
        aK = math.clamp(aI / (aJ > 0 and aJ or 1), 0, 1)
    elseif an then
        aI = an.Health
        aJ = an.MaxHealth
        aK = math.clamp(aI / math.max(1, aJ), 0, 1)
    end

    
    local aO = 0
    local aP = 0
    local aQ = 0
    local Y = 0
    if X("HealthBar.Enabled") and ai:IsA("Model") and an then
        local Z = X("HealthBar.Position")
        local _ = X("HealthBar.Width") + 2 + X("HealthBar.SideGap")
        local aR = X("Flags.Position") == "Right"
        local aS = (X("HealthBar.ShowText") and aI < aJ) and 20 or 0

        if Z == "Top" then
            aO = _
        elseif Z == "Bottom" then
            aP = _
        elseif Z == "Left" then
            aQ = _ + aS
        elseif Z == "Right" then
            Y = _ + aS
        end
    end

    if aj then
        for aR = 1, 4 do
            ad.Lines[aR].Visible = false
            ad.Outlines[aR].Visible = false
        end
        ad.HealthBarOutline.Visible = false
        ad.HealthText.Visible = false
        ad.WeaponText.Visible = false
        for aR, aS in ipairs(ad.FlagLabels) do aS.Visible = false end

        local aR = X("Distance.Unit")
        local aS = ah
        if aR == "Meters" then
            aS = math.floor(ah / X("Distance.StudsPerMeter"))
        else
            aS = math.floor(ah)
        end

        ad.Text.Text = ag .. " " .. aS .. X("Distance.Ending")
        ad.Text.Position = UDim2.new(0, aC - 50, 0, aD - (aw / 2))
        ad.Text.Visible = X("Names")
        ad.DistanceText.Visible = false
        return
    end

    
    ad.Lines[1].Position = UDim2.new(0, aG, 0, aH)
    ad.Lines[1].Size = UDim2.new(0, aE, 0, au)
    
    ad.Lines[2].Position = UDim2.new(0, aG, 0, aH + aF)
    ad.Lines[2].Size = UDim2.new(0, aE + au, 0, au)
    
    ad.Lines[3].Position = UDim2.new(0, aG, 0, aH)
    ad.Lines[3].Size = UDim2.new(0, au, 0, aF)
    
    ad.Lines[4].Position = UDim2.new(0, aG + aE, 0, aH)
    ad.Lines[4].Size = UDim2.new(0, au, 0, aF + au)

    local aR = X("Boxes")
    local aS = X("BoxType") or "Normal"
    local Z = aS == "Corner"

    local _ = X("Outlines.Style")
    local aT = X("Outlines.Color")
    local aU = X("Outlines.Thickness")
    
    if X("Outlines.Enabled") == false then _ = "None" end
    local aV = 0
    local aW = _ ~= "None"

    if Z then
        local aX = math.max(math.floor(aE * 0.25), au * 3)
        local aY = math.max(math.floor(aF * 0.25), au * 3)

        local aZ = {
            { aG,                        aH,                         aX, au },
            { aG,                        aH,                         au,           aY },
            { aG + aE - aX + au, aH,                         aX, au },
            { aG + aE,                   aH,                         au,           aY },
            { aG,                        aH + aF,                    aX, au },
            { aG,                        aH + aF - aY + au, au,           aY },
            { aG + aE - aX + au, aH + aF,                    aX, au },
            { aG + aE,                   aH + aF - aY + au, au,           aY },
        }

        for a_ = 1, 8 do
            local a0 = aZ[a_]
            ad.CornerLines[a_].Position = UDim2.new(0, a0[1], 0, a0[2])
            ad.CornerLines[a_].Size = UDim2.new(0, a0[3], 0, a0[4])
        end
    end

    for aX = 1, 4 do
        ad.Lines[aX].Visible = aR and not Z
        ad.Outlines[aX].Visible = aR and aW and not Z

        ad.Outlines[aX].Position = UDim2.new(0, -aU, 0, -aU)
        ad.Outlines[aX].Size = UDim2.new(1, aU * 2, 1, aU * 2)
        ad.Outlines[aX].BackgroundTransparency = aV
        ad.Lines[aX].BackgroundColor3 = aB
        ad.Outlines[aX].BackgroundColor3 = aT
    end

    for aX = 1, 8 do
        ad.CornerLines[aX].Visible = aR and Z
        ad.CornerOutlines[aX].Visible = aR and aW and Z

        ad.CornerOutlines[aX].Position = UDim2.new(0, -aU, 0, -aU)
        ad.CornerOutlines[aX].Size = UDim2.new(1, aU * 2, 1, aU * 2)
        ad.CornerOutlines[aX].BackgroundTransparency = aV
        ad.CornerLines[aX].BackgroundColor3 = aB
        ad.CornerOutlines[aX].BackgroundColor3 = aT
    end

    
    local aX = ad.BoxFill
    local aY = ad.BoxFillGradient
    if X("BoxFill.Enabled") and aR then
        aX.Visible = true
        aX.Position = UDim2.new(0, aG, 0, aH)
        aX.Size = UDim2.new(0, aE, 0, aF)
        aX.BackgroundTransparency = X("BoxFill.Transparency")

        if X("BoxFill.Gradient.Enabled") then
            aY.Enabled = true
            local aZ = X("BoxFill.Gradient.Color1")
            local a_ = X("BoxFill.Gradient.Color2")
            local a0 = X("BoxFill.Gradient.Color3")
            aY.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, aZ),
                ColorSequenceKeypoint.new(0.5, a_),
                ColorSequenceKeypoint.new(1, a0)
            })

            local a1 = X("BoxFill.Gradient.Rotation")
            if X("BoxFill.Gradient.Animated") then
                local a2 = X("BoxFill.Gradient.Speed")
                local a3 = X("BoxFill.Gradient.Direction") == "Left" and -1 or 1
                a1 = (a1 + (am * a2 * a3)) % 360
            end
            aY.Rotation = a1
            aX.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        else
            aY.Enabled = false
            aX.BackgroundColor3 = X("BoxFill.Color")
        end
    else
        aX.Visible = false
    end

    local aZ = aH - aw - (X("TextGap") or 0) - aO
    local a_ = ai:IsA("Model") and e:GetPlayerFromCharacter(ai) or nil
    local a0 = {}
    local a1 = {}

    if X("TeamIndicator.Enabled") and a_ and a_.Team then
        local a2 = X("TeamIndicator.UseTeamColor") and a_.TeamColor.Color or
        X("TeamIndicator.Color")
        local a3 = a_.Team.Name
        local a4 = X("TeamIndicator.Compact") and G(a3) or a3
        local a5 = string.format('<font color="%s">[%s]</font>', H(a2), a4)
        if X("TeamIndicator.Position") == "Left" then
            table.insert(a0, a5)
        else
            table.insert(a1, a5)
        end
    end

    local a2 = false
    if a_ and X("FriendlyIndicator.Enabled") then
        if X("FriendlyIndicator.CheckTeam") and i.Team ~= nil and a_.Team == i.Team then
            a2 = true
        end
        if not a2 and X("FriendlyIndicator.CheckFriends") then
            local a3, a4 = pcall(function()
                return i:IsFriendsWith(a_.UserId)
            end)
            if a3 and a4 then
                a2 = true
            end
        end
    end

    if a2 then
        local a3 = string.format('<font color="%s">%s</font>', H(X("FriendlyIndicator.Color")),
            X("FriendlyIndicator.Text"))
        if X("FriendlyIndicator.Position") == "Left" then
            table.insert(a0, a3)
        else
            table.insert(a1, a3)
        end
    end

    local a3 = ag
    if #a0 > 0 then
        a3 = table.concat(a0, " ") .. " " .. a3
    end
    if #a1 > 0 then
        a3 = a3 .. " " .. table.concat(a1, " ")
    end

    if X("Names") then
        ad.Text.Text = a3
        ad.Text.Position = UDim2.new(0, aC - 50, 0, aZ)
        ad.Text.Visible = true
    else
        ad.Text.Visible = false
    end

    local a4 = X("Distance.Gap") or 0
    local a5 = aH + aF + a4 + aP
    if X("Distance.Enabled") then
        ad.DistanceText.Visible = true
        ad.DistanceText.Position = UDim2.new(0, aC - 50, 0, a5)

        local a6 = X("Distance.Unit")
        local a7 = ah
        if a6 == "Meters" then
            a7 = math.floor(ah / X("Distance.StudsPerMeter"))
        else
            a7 = math.floor(ah)
        end
        ad.DistanceText.Text = a7 .. X("Distance.Ending")
        a5 = a5 + (X("Distance.TextSize") or aw) + (X("Weapon.Gap") or 0)
    else
        ad.DistanceText.Visible = false
    end

    
    if X("Weapon.Enabled") then
        local a6 = nil

        if typeof(a_) == "Instance" then
            local a7 = a_:GetAttribute("EquippedKnife")
            if type(a7) == "string" and a7 ~= "" then
                a6 = a7
            end
        end

        if not a6 then
            local a7 = ai:FindFirstChild("EquippedKnife")
            if a7 then
                a6 = a7:GetAttribute("KnifeId") or a7.Name
            end
        end

        
        if not a6 then
            local a7 = ai:FindFirstChild("Holding")
            if a7 then
                if a7:IsA("ValueBase") then
                    if a7.Value then
                        a6 = tostring(a7.Value)
                    end
                else
                    a6 = a7.Name
                end
            end
        end

        
        if (not a6 or a6 == "" or a6 == "nil") and X("Weapon.UseToolFallback") then
            local a7 = ai:FindFirstChildWhichIsA("Tool")
            if a7 then a6 = a7.Name end
        end

        
        if not a6 or a6 == "" or a6 == "nil" then
            a6 = "None"
        end

        ad.WeaponText.Visible = true
        ad.WeaponText.Text = a6
        ad.WeaponText.Position = UDim2.new(0, aC - 50, 0, a5)
    else
        ad.WeaponText.Visible = false
    end

    
    if X("HealthBar.Enabled") and ai:IsA("Model") and an then
        
        local a6 = X("HealthBar.Position")
        local a7 = (a6 == "Top" or a6 == "Bottom")
        local a8 = X("HealthBar.Width")
        local a9 = X("HealthBar.SideGap")
        local ba = X("HealthBar.TextFollowBar")

        local bb = X("HealthBar.Outline.Style")
        
        if X("HealthBar.Outline.Enabled") == false then bb = "None" end
        ad.HealthBarOutline.Visible = bb ~= "None"
        ad.HealthBarOutline.BackgroundTransparency = 0
        ad.HealthBarOutline.BackgroundColor3 = X("HealthBar.Outline.Color")
        local bc

        if a7 then
            bc = math.floor((aE + 1) * aK)
            ad.HealthBarOutline.Size = UDim2.new(0, aE + 3, 0, a8 + 2)

            if a6 == "Top" then
                ad.HealthBarOutline.Position = UDim2.new(0, aG - 1, 0,
                    aH - av - a9 - a8 - 1)
            else 
                ad.HealthBarOutline.Position = UDim2.new(0, aG - 1, 0, aH + aF + av + a9)
            end

            ad.HealthBarContainer.Size = UDim2.new(0, bc, 0, a8)
            ad.HealthBarContainer.Position = UDim2.new(0, 1, 0, 1)

            ad.HealthBar.Size = UDim2.new(0, aE + 1, 0, a8)
            ad.HealthBar.Position = UDim2.new(0, 0, 0, 0)
        else 
            local bd = math.floor((aF + 1) * aK)
            ad.HealthBarOutline.Size = UDim2.new(0, a8 + 2, 0, aF + 3)

            if a6 == "Left" then
                ad.HealthBarOutline.Position = UDim2.new(0,
                    aG - av - a9 - a8 - 1, 0, aH - 1)
            else 
                ad.HealthBarOutline.Position = UDim2.new(0, aG + aE + av + a9, 0, aH - 1)
            end

            ad.HealthBarContainer.Size = UDim2.new(0, a8, 0, bd)
            ad.HealthBarContainer.Position = UDim2.new(0, 1, 0, (aF + 1) - bd + 1)

            ad.HealthBar.Size = UDim2.new(0, a8, 0, aF + 1)
            ad.HealthBar.Position = UDim2.new(0, 0, 0, -(aF + 1 - bd))
        end

        
        local bd = X("HealthBar.Gradient.Enabled")
        local be = X("HealthBar.ShowText")
        if X("HealthBar.HideWhenFullHP") and aI >= aJ then
            be = false
        end
        local bf = be and X("HealthBar.FollowGradientColorText")
        local bg = Color3.fromHSV(aK * 0.3, 1, 1)

        if bd and not a7 then
            ad.HealthGradient.Rotation = 90
            ad.HealthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

            if bf then
                if aK > 0.5 then
                    local bh = (1 - aK) * 2
                    bg = X("HealthBar.Gradient.Color1"):Lerp(X("HealthBar.Gradient.Color2"), bh)
                else
                    local bh = (0.5 - aK) * 2
                    bg = X("HealthBar.Gradient.Color2"):Lerp(X("HealthBar.Gradient.Color3"), bh)
                end
            end
        else
            ad.HealthBar.BackgroundColor3 = bg
        end

        if be then
            ad.HealthText.Visible = true
            ad.HealthText.Text = math.floor(aI)
            ad.HealthText.TextSize = X("HealthBar.TextSize")
            local bh = X("HealthBar.Font")
            local bi = I[bh] or Enum.Font.Code
            ad.HealthText.Font = bi
            if K.Loaded[bh] then
                ad.HealthText.FontFace = K.Loaded[bh]
            end
            ad.HealthText.TextColor3 = bf and bg or X("TextColor")
            ar(ad.HealthText, bb, at)

            if a7 then
                bc = math.floor((aE + 1) * aK)
                local bj = aG + bc - 1
                local bk = ad.HealthBarOutline.Position.Y.Offset

                ad.HealthText.TextXAlignment = Enum.TextXAlignment.Center
                ad.HealthText.Size = UDim2.new(0, 0, 0, 0)

                if ba then
                    ad.HealthText.Position = UDim2.new(0, bj, 0, bk + (a8 / 2) + 1)
                else
                    ad.HealthText.Position = UDim2.new(0, aG + aE, 0, bk + (a8 / 2) + 1)
                end
            else
                local bj = math.floor((aF + 1) * aK)
                local bk = ad.HealthBarOutline.Position.X.Offset
                local bl = aH + (aF + 1) - bj

                ad.HealthText.TextXAlignment = a6 == "Left" and Enum.TextXAlignment.Right or
                    Enum.TextXAlignment.Left
                ad.HealthText.Size = UDim2.new(0, 0, 0, 0)

                local bm = a6 == "Left" and (bk - 2) or (bk + a8 + 4)
                local bn = ba and bl or aH
                ad.HealthText.Position = UDim2.new(0, bm, 0, bn)
            end
        else
            ad.HealthText.Visible = false
        end
    else
        ad.HealthBarOutline.Visible = false
        ad.HealthText.Visible = false
    end

    
    for a6, a7 in ipairs(ad.FlagLabels) do a7.Visible = false end
    if X("Flags.Enabled") and ai:IsA("Model") and not al and an then
            local a6 = an:GetState()
            local a7 = an.MoveDirection.Magnitude > 0
            local a8 = (a6 == Enum.HumanoidStateType.Jumping or a6 == Enum.HumanoidStateType.FallingDown or a6 == Enum.HumanoidStateType.Freefall)
            local a9 = a6 == Enum.HumanoidStateType.Swimming
            local ba = X("Flags.Options.Moving")
            local bb = X("Flags.Options.Jumping")
            local bc = X("Flags.Options.Swimming")
            local bd = X("Flags.Options.Idle")
            local be = X("Flags.Colors.Moving")
            local bf = X("Flags.Colors.Jumping")
            local bg = X("Flags.Colors.Swimming")
            local bh = X("Flags.Colors.Idle")
            local bi = X("Flags.Font")
            local bj = X("Flags.TextSize")
            local bk = X("Flags.TextGap")
            local bl = X("Flags.Gap") or 2
            local bm = X("Flags.SideGap")
            local bn = X("Flags.Position")
            local bo = {}

            if a7 and a8 and ba and bb then
                table.insert(bo, { text = "Moving & Jumping", color = be })
            elseif a8 and bb then
                table.insert(bo, { text = "Jumping", color = bf })
            elseif a7 and ba then
                table.insert(bo, { text = "Moving", color = be })
            elseif a9 and bc then
                table.insert(bo, { text = "Swimming", color = bg })
            elseif bd then
                table.insert(bo, { text = "Idle", color = bh })
            end

            local bp = C.FlagProvider
            if bp then
                local bq, br = pcall(bp, ai, e:GetPlayerFromCharacter(ai))
                if bq and type(br) == "table" then
                    for bs, bt in ipairs(br) do
                        if #bo >= #ad.FlagLabels then break end
                        bo[#bo + 1] = bt
                    end
                end
            end

            local bq = bn == "Right"
            local br = bq and (aG + aE + bm + Y) or
                (aG - 100 - bm - aQ)
            local bs = aH - bl

            if bi == "Smallest Pixel-7" then
                bs = bs - 3
            end

            local bt = I[bi] or Enum.Font.Code
            local bu = K.Loaded[bi]
            local bv = X("Flags.OutlineStyle") or as

            for bw, bx in ipairs(bo) do
                local by = ad.FlagLabels[bw]
                if by then
                    by.Visible = true
                    by.Text = bx.text
                    by.TextColor3 = bx.color
                    by.Font = bt
                    if bu then
                        by.FontFace = bu
                    end
                    by.TextSize = bj
                    by.TextXAlignment = bq and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
                    by.Position = UDim2.new(0, br, 0,
                        bs + (bw - 1) * (bj + bk))
                    ar(by, bv, at)
                end
        end
    end

    
    if X("Skeleton.Enabled") and ai:IsA("Model") then
        local a6 = X("Skeleton.Outline")
        local a7 = X("Skeleton.Color")
        local a8 = X("Skeleton.OutlineColor")

        local a9 = {}
        for ba, bb in ipairs(M) do
            for bc, bd in ipairs(bb) do
                if a9[bd] == nil then
                    local be = N(ai, bd)
                    local bf, bg = be and k(j, be)
                    a9[bd] = (be and bg) and Vector2.new(bf.X, bf.Y) or false
                end
            end
        end

        for ba, bb in ipairs(M) do
            local bc = a9[bb[1] ]
            local bd = a9[bb[2] ]

            if bc and bd then
                if a6 then
                    B(ad.BoneOutlines[ba], bc, bd, 3, a8)
                else
                    ad.BoneOutlines[ba].Visible = false
                end

                B(ad.Bones[ba], bc, bd, 1, a7)
            else
                ad.Bones[ba].Visible = false
                ad.BoneOutlines[ba].Visible = false
            end
        end
    else
        if ad.Bones then
            for a6, a7 in ipairs(ad.Bones) do a7.Visible = false end
            for a6, a7 in ipairs(ad.BoneOutlines) do a7.Visible = false end
        end
    end
end



local ae = function(ae)
    LPH_ATTRIBUTES(VM(NONE))
    local af
    if ae:IsA("Model") then
        af = ae:FindFirstChild("HumanoidRootPart") or ae:FindFirstChild("Torso") or
            ae.PrimaryPart or ae:FindFirstChildWhichIsA("BasePart")
    elseif ae:IsA("BasePart") then
        af = ae
    end

    if not af then return false, nil, nil end

    local ag, ah = j:WorldToViewportPoint(af.Position)
    if not ah then return false, nil, nil end

    if not C.DynamicBoxes then
        
        local ai = ae:IsA("Model") and ae:FindFirstChild("Humanoid")
        if ai then
            
            local aj = ai.RigType == Enum.HumanoidRigType.R6
            local ak = aj and 2.8 or 3.0
            local al = aj and 3.0 or 3.5

            local am = af.Position + Vector3.new(0, ak, 0)
            local an = af.Position - Vector3.new(0, al, 0)
            local ao = j:WorldToViewportPoint(am)
            local ap = j:WorldToViewportPoint(an)
            local aq = math.abs(ao.Y - ap.Y)
            return true, Vector2.new(ag.X, (ao.Y + ap.Y) / 2), Vector2.new(aq * 0.65, aq)
        end

        
        local aj, ak
        if ae:IsA("Model") then
            aj, ak = ae:GetBoundingBox()
        else
            aj, ak = ae.CFrame, ae.Size
        end

        local al, am, an, ao = math.huge, math.huge, -math.huge, -math.huge
        local ap = {
            aj * Vector3.new(ak.X / 2, ak.Y / 2, ak.Z / 2),
            aj * Vector3.new(-ak.X / 2, ak.Y / 2, ak.Z / 2),
            aj * Vector3.new(ak.X / 2, -ak.Y / 2, ak.Z / 2),
            aj * Vector3.new(-ak.X / 2, -ak.Y / 2, ak.Z / 2),
            aj * Vector3.new(ak.X / 2, ak.Y / 2, -ak.Z / 2),
            aj * Vector3.new(-ak.X / 2, ak.Y / 2, -ak.Z / 2),
            aj * Vector3.new(ak.X / 2, -ak.Y / 2, -ak.Z / 2),
            aj * Vector3.new(-ak.X / 2, -ak.Y / 2, -ak.Z / 2),
        }
        for aq, ar in ipairs(ap) do
            local as = j:WorldToViewportPoint(ar)
            if as.X < al then al = as.X end
            if as.X > an then an = as.X end
            if as.Y < am then am = as.Y end
            if as.Y > ao then ao = as.Y end
        end
        return true, Vector2.new((al + an) / 2, (am + ao) / 2), Vector2.new(an - al, ao - am)
    else
        
        local ai, aj, ak, al = math.huge, math.huge, -math.huge, -math.huge
        local am = {}
        if ae:IsA("Model") then
            local an = C.DynamicBoxesIncludeAll
            for ao, ap in ipairs(ae:GetChildren()) do
                if ap:IsA("BasePart") and (an or (ap.Name ~= "HumanoidRootPart" and ap.Transparency ~= 1)) then
                    table.insert(am, ap)
                end
            end
        else
            table.insert(am, ae)
        end

        if #am == 0 then return false, nil, nil end

        if C.DynamicBoxesCheap then
            for an, ao in ipairs(am) do
                local ap, aq = ao.CFrame, ao.Size
                local ar = aq / 2
                local as = ap * Vector3.new(ar.X, ar.Y, ar.Z)
                local at = ap * Vector3.new(-ar.X, -ar.Y, -ar.Z)
                local au = j:WorldToViewportPoint(as)
                local av = j:WorldToViewportPoint(at)
                if au.X < ai then ai = au.X end
                if au.X > ak then ak = au.X end
                if au.Y < aj then aj = au.Y end
                if au.Y > al then al = au.Y end
                if av.X < ai then ai = av.X end
                if av.X > ak then ak = av.X end
                if av.Y < aj then aj = av.Y end
                if av.Y > al then al = av.Y end
            end
        else
            for an, ao in ipairs(am) do
                local ap, aq = ao.CFrame, ao.Size
                local ar = {
                    ap * Vector3.new(aq.X / 2, aq.Y / 2, aq.Z / 2),
                    ap * Vector3.new(-aq.X / 2, aq.Y / 2, aq.Z / 2),
                    ap * Vector3.new(aq.X / 2, -aq.Y / 2, aq.Z / 2),
                    ap * Vector3.new(-aq.X / 2, -aq.Y / 2, aq.Z / 2),
                    ap * Vector3.new(aq.X / 2, aq.Y / 2, -aq.Z / 2),
                    ap * Vector3.new(-aq.X / 2, aq.Y / 2, -aq.Z / 2),
                    ap * Vector3.new(aq.X / 2, -aq.Y / 2, -aq.Z / 2),
                    ap * Vector3.new(-aq.X / 2, -aq.Y / 2, -aq.Z / 2),
                }
                for as, at in ipairs(ar) do
                    local au = j:WorldToViewportPoint(at)
                    if au.X < ai then ai = au.X end
                    if au.X > ak then ak = au.X end
                    if au.Y < aj then aj = au.Y end
                    if au.Y > al then al = au.Y end
                end
            end
        end
        return true, Vector2.new((ai + ak) / 2, (aj + al) / 2), Vector2.new(ak - ai, al - aj)
    end
end



local function af(ag, ah)
    if type(ah) ~= "table" or #ah == 0 then return true end
    if #ah == 1 and ah[1] == "" then return true end
    for ai, aj in ipairs(ah) do
        local ak = false
        for al, am in ipairs(ag:GetChildren()) do
            if am.Name == aj then
                ak = true
                break
            end
        end
        if not ak then return false end
    end
    return true
end

local function ag(ah, ai)
    if type(ai) ~= "table" or #ai == 0 then return true end
    if #ai == 1 and ai[1] == "" then return true end
    for aj, ak in ipairs(ai) do
        if ah.Name == ak then
            return true
        end
    end
    return false
end

local function ah(ai, aj)
    if not aj or #aj == 0 then return false end
    local ak = ai
    while ak and ak ~= game do
        for al, am in ipairs(aj) do
            if am ~= "" and ak.Name == am then
                return true
            end
        end
        ak = ak.Parent
    end
    return false
end

local ai = function()
    LPH_ATTRIBUTES(VM(NONE))
    local ai = {}

    if C.Players then
        for aj, ak in ipairs(e:GetPlayers()) do
            if not C.LocalPlayer and ak == i then continue end
            if ak.Character then
                local al = ak.Character:FindFirstChild("Humanoid")
                if al and al.Health > 0 and (not C.Filter or C.Filter(ak.Character, ak)) then
                    ai[ak.Character] = { name = ak.Name, Cheap = false }
                end
            end
        end
    end

    for aj, ak in pairs(C.Directories) do
        local al = nil
        if type(ak) == "table" and ak.DisplayName and ak.DisplayName ~= "" then
            al = ak.DisplayName
        elseif type(aj) == "string" then
            al = aj
        end

        if type(ak) == "string" then
            local am = S(ak)
            if am then
                ai[am] = { name = al or am.Name, Cheap = false }
            end
        elseif type(ak) == "table" then
            local am = ak.Path
            if not am then continue end
            local an = S(am)
            if not an then continue end

            local ao = ak.Cheap or false
            local ap = ak.NonHuman or false
            local aq = ak.NoStatus or false
            local ar = ak.Config or {}
            local as = ak.Recursive or false

            if ak.Multiple then
                local at = as and an:GetDescendants() or an:GetChildren()
                for au, av in ipairs(at) do
                    if (av:IsA("Model") or av:IsA("BasePart")) then
                        
                        local aw = false
                        local ax = av.Parent
                        while ax and ax ~= an and ax ~= game do
                            if ai[ax] then
                                aw = true
                                break
                            end
                            ax = ax.Parent
                        end

                        if not aw and ag(av, ak.Names) and af(av, ak.Contains) and not ah(av, ak.BlockNames) then
                            local ay = av:FindFirstChild("Humanoid")
                            if ap or (not ay or ay.Health > 0) then
                                local az = (al and al ~= "") and al or av.Name
                                ai[av] = {
                                    name = az,
                                    Cheap = ao,
                                    NonHuman = ap,
                                    NoStatus = aq,
                                    Config = ar
                                }
                            end
                        end
                    end
                end
            else
                if ag(an, ak.Names) and af(an, ak.Contains) and not ah(an, ak.BlockNames) then
                    local at = an:FindFirstChild("Humanoid")
                    if ap or (not at or at.Health > 0) then
                        local au = (al and al ~= "") and al or an.Name
                        ai[an] = {
                            name = au,
                            Cheap = ao,
                            NonHuman = ap,
                            NoStatus = aq,
                            Config = ar
                        }
                    end
                end
            end
        end
    end

    for aj, ak in pairs(ai) do
        if not R[aj] then
            R[aj] = {
                espObj = aa(ak.name),
                name = ak.name,
                Cheap = ak.Cheap,
                NonHuman = ak.NonHuman,
                NoStatus = ak.NoStatus,
                Config = ak.Config
            }
        else
            R[aj].name = ak.name
            R[aj].Cheap = ak.Cheap
            R[aj].NonHuman = ak.NonHuman
            R[aj].NoStatus = ak.NoStatus
            R[aj].Config = ak.Config
        end
    end

    for aj, ak in pairs(R) do
        if not ai[aj] or not aj.Parent then
            ak.espObj:Destroy()
            R[aj] = nil
        end
    end
end

local aj = 0
local ak = 0
local al = 0
local function am()
    if not C.Enabled then
        for an, ao in pairs(R) do
            if ao.espObj then
                local ap = D(ao.Config or {})
                ap.Chams = ap.Chams or {}
                ap.Chams.Enabled = false
                ad(ao.espObj, nil, nil, "", 0, an, ao.Cheap, ao.NonHuman, ao.NoStatus, ap,
                    false)
            end
        end
        return
    end

    local an = tick()

    if L and an - al > 5 then
        al = an
        Q()
    end

    if C.LimitFPS and C.LimitFPS > 0 then
        if an - ak < (1 / C.LimitFPS) then return end
        ak = an
    end

    if an - aj > 1 then
        aj = an
        ai()
    end

    for ao, ap in pairs(R) do
        if not ao or not ao.Parent then
            ap.espObj:Destroy()
            R[ao] = nil
            continue
        end

        local aq = not ap.NonHuman and ao:FindFirstChild("Humanoid") or nil
        if aq and aq.Health <= 0 then
            ap.espObj:Destroy()
            R[ao] = nil
            continue
        end

        local ar = ao:IsA("Model") and
            (ao.PrimaryPart or ao:FindFirstChild("HumanoidRootPart") or ao:FindFirstChildWhichIsA("BasePart")) or
            (ao:IsA("BasePart") and ao)

        if ar then
            local as, at, au = ae(ao)
            local av = (j.CFrame.Position - ar.Position).Magnitude
            ad(ap.espObj, at, au, ap.name, av, ao, ap.Cheap, ap.NonHuman,
                ap.NoStatus, ap.Config, as)
        else
            ad(ap.espObj, nil, nil, ap.name, 0, ao, ap.Cheap, ap.NonHuman, ap.NoStatus, ap
                .Config, false)
        end
    end
end

function n:Unload()
    for an, ao in pairs(R) do
        if ao.espObj then
            ao.espObj:Destroy()
        end
        R[an] = nil
    end

    if r then
        r:Disconnect()
        r = nil
    end
    if s then
        s:Disconnect()
        s = nil
    end
    if getgenv().SensoryESP_Loop then
        getgenv().SensoryESP_Loop:Disconnect()
        getgenv().SensoryESP_Loop = nil
    end
    if q then
        q:Destroy()
        q = nil
    end
    if o then
        o:Destroy()
        o = nil
    end
    if p then
        p:Destroy()
        p = nil
    end

    x(g)
    for an, ao in ipairs(m:GetPlayers()) do
        y(ao.Character)
    end

    getgenv().SensoryESP_UI = nil
end

function n:Load(an)
    self:Unload()

    C = E(D(F), an or {})
    z()
    t = h:GenerateGUID(false)
    aj = 0
    ak = 0

    r = e.PlayerRemoving:Connect(function(ao)
        for ap, aq in pairs(R) do
            if e:GetPlayerFromCharacter(ap) == ao then
                aq.espObj:Destroy()
                R[ap] = nil
            end
        end
    end)

    s = c.InputBegan:Connect(function(ao, ap)
        if not ap and C.Keybind.Enabled and ao.KeyCode == C.Keybind.Key then
            C.Enabled = not C.Enabled
        end
    end)

    getgenv().SensoryESP_Loop = d.RenderStepped:Connect(am)
    ai()
    return self
end

function n:GetConfig()
    return C
end

getgenv().SensoryESP_Unload = function()
    n:Unload()
end

return n
end function a.b()local aa=a.cache.b if not aa then aa={c=b()}a.cache.b=aa end return aa.c end end do local function aa()


local ab, ac

local function ad(ae, af)
	ab = ae
	ac = af
end

local function ae(af, ag)
	LPH_ATTRIBUTES(VM(NONE))
	local ah = ab or Toggles
	local ai = ah and ah[af]
	if ai then
		local aj = ai.Value
		if aj ~= nil then
			return aj
		end
	end
	return ag
end

local function af(ag, ah)
	LPH_ATTRIBUTES(VM(NONE))
	local ai = ac or Options
	local aj = ai and ai[ag]
	if aj then
		local ak = aj.Value
		if ak ~= nil then
			return ak
		end
	end
	return ah
end

local function ag(ah)
	local ai = ac or Options
	return ai and ai[ah]
end

return {
	bind = ad,
	tv = ae,
	ov = af,
	option = ag,
}
end function a.c()local ab=a.cache.c if not ab then ab={c=aa()}a.cache.c=ab end return ab.c end end do local function aa()
local function ab(ac)
	local ad = {}

	function ad.build(ae)
		local af = ae.Library
		local ag = af:CreateWindow({
			Title = ac.title,
			Center = true,
			AutoShow = true,
			TabPadding = 8,
			MenuFadeTime = 0.2,
		})
		ae.Window = ag
		ae.Tabs = {}
		for ah, ai in ac.tabs do
			ae.Tabs[ai] = ag:AddTab(ai)
		end
	end

	function ad.finish(ae)
		local af = getgenv().Toggles
		local ag = getgenv().Options
		local ah = ae.Tabs
		local ai = ae.Library
		local aj = ae.ThemeManager
		local ak = ae.SaveManager
		local al = ah.Settings or ah["UI Settings"]
		if not al then
			return
		end
		local am = ac.keybind or "menubind"
		local an = al:AddLeftGroupbox("Menu")
		an:AddButton({
			Text = "Unload",
			Func = function()
				ai:Unload()
			end,
		})
		an:AddLabel("Menu keybind"):AddKeyPicker(am, {
			Default = ac.keybindDefault or "RightShift",
			NoUI = true,
			Text = "Menu keybind",
		})
		ai.ToggleKeybind = ag[am]
		if not ac.hideKeybindList then
			an
				:AddToggle("ShowKeybindList", { Text = "Show Keybind List", Default = true })
				:OnChanged(function(ao)
					if ai and ai.KeybindFrame then
						ai.KeybindFrame.Visible = ao
					end
				end)
		end
		aj:SetLibrary(ai)
		ak:SetLibrary(ai)
		if ak.Parser and ak.Parser.Slider then
			local ao = ak.Parser.Slider.Load
			ak.Parser.Slider.Load = function(ap, aq)
				if ag[ap] then
					ag[ap]:SetValue(tonumber(aq.value) or aq.value)
				elseif ao then
					ao(ap, aq)
				end
			end
		end
		ak:IgnoreThemeSettings()
		ak:SetIgnoreIndexes(ac.ignore or { am })
		aj:SetFolder("VaultCC")
		ak:SetFolder(ac.folder)
		ak:BuildConfigSection(al)
		local ao = game:GetService("HttpService")
		local ap
		local function aq(ar)
			return ar == "VaultConfigCode" or ar:find("SaveManager_") or ar:find("ThemeManager_")
		end
		local function ar(as)
			if as and as.Changed then
				pcall(as.Changed, as.Value)
			end
		end
		local function as(at, au)
			if not at then
				return false
			end
			local av = false
			if at.SetValue then
				av = pcall(function()
					at:SetValue(au)
				end)
			end
			if not av then
				at.Value = au
			end
			ar(at)
			return true
		end
		local function at(au)
			local av = 0
			if type(au) ~= "table" then
				return 0
			end
			for aw, ax in au do
				if type(aw) ~= "string" or aq(aw) then
					continue
				end
				local ay = af[aw]
				if ay and type(ax) == "table" and ax.boolean ~= nil then
					if as(ay, ax.boolean == true) then
						av += 1
					end
					continue
				end
				local az = ag[aw]
				if not az then
					continue
				end
				if az.Type == "ColorPicker" and type(ax) == "table" and type(ax.color) == "string" then
					local aA, aB = pcall(Color3.fromHex, ax.color)
					if aA then
						if az.SetValueRGB then
							pcall(function()
								az:SetValueRGB(aB, ax.transparency)
							end)
						end
						az.Value = aB
						ar(az)
						av += 1
					end
				elseif az.Type == "KeyPicker" and type(ax) == "table" then
					if as(az, { ax.keycode or ax.key or az.Value, az.Mode }) then
						av += 1
					end
				elseif az.Type == "Slider" then
					if as(az, tonumber(ax) or ax) then
						av += 1
					end
				elseif as(az, ax) then
					av += 1
				end
			end
			return av
		end
		local function au(av)
			if type(av) ~= "table" or type(av.idx) ~= "string" or aq(av.idx) then
				return false
			end
			local aw = ak.Parser and ak.Parser[av.type]
			if aw and aw.Load then
				local ax = pcall(function()
					aw.Load(av.idx, av)
				end)
				if ax then
					return true
				end
			end
			if av.type == "Toggle" then
				return as(af[av.idx], av.value == true)
			end
			if av.type == "Slider" then
				return as(ag[av.idx], tonumber(av.value) or av.value)
			end
			if av.type == "Dropdown" then
				return as(ag[av.idx], av.value)
			end
			if av.type == "ColorPicker" then
				local ax = ag[av.idx]
				local ay, az = pcall(Color3.fromHex, av.value)
				if not ay or not ax then
					return false
				end
				if ax.SetValueRGB then
					pcall(function()
						ax:SetValueRGB(az, av.transparency)
					end)
				end
				ax.Value = az
				ar(ax)
				return true
			end
			if av.type == "KeyPicker" then
				return as(ag[av.idx], { av.key, av.mode })
			end
			if av.type == "Input" then
				return as(ag[av.idx], av.text)
			end
			return false
		end
		local function av()
			local aw = {}
			for ax, ay in af do
				if not aq(ax) then
					aw[#aw + 1] = { type = "Toggle", idx = ax, value = ay.Value == true }
				end
			end
			for ax, ay in ag do
				if aq(ax) then
					continue
				end
				if ay.Type == "Slider" then
					aw[#aw + 1] = { type = "Slider", idx = ax, value = tostring(ay.Value) }
				elseif ay.Type == "Dropdown" then
					aw[#aw + 1] = { type = "Dropdown", idx = ax, value = ay.Value, mutli = ay.Multi }
				elseif ay.Type == "ColorPicker" then
					local az = ay.Value
					aw[#aw + 1] = {
						type = "ColorPicker",
						idx = ax,
						value = typeof(az) == "Color3" and az:ToHex() or tostring(az),
						transparency = ay.Transparency,
					}
				elseif ay.Type == "KeyPicker" then
					aw[#aw + 1] = { type = "KeyPicker", idx = ax, mode = ay.Mode, key = ay.Value }
				elseif ay.Type == "Input" then
					aw[#aw + 1] = { type = "Input", idx = ax, text = tostring(ay.Value or "") }
				end
			end
			return ao:JSONEncode({ vault = 1, objects = aw })
		end
		local function aw(ax)
			if type(ax) ~= "string" then
				return false, "empty"
			end
			ax = ax:match("^%s*(.-)%s*$") or ""
			if ax == "" then
				return false, "empty"
			end
			local ay, az = pcall(function()
				return ao:JSONDecode(ax)
			end)
			if not ay or type(az) ~= "table" then
				return false, "invalid json"
			end
			local aA = 0
			if type(az.flagValues) == "table" then
				aA = at(az.flagValues)
			end
			local aB = az.objects or az
			if aA == 0 and type(aB) == "table" then
				for aC, aD in aB do
					if au(aD) then
						aA += 1
					end
				end
			end
			if aA == 0 then
				return false, "no settings in that code"
			end
			return true, aA
		end
		local ax = 0
		local function ay()
			local az = os.clock()
			if az - ax < 0.35 then
				return false
			end
			ax = az
			return true
		end
		local function az()
			if not ay() then
				return
			end
			local aA = av()
			if ap then
				ap.Text = aA
			end
			if ag.VaultConfigCode and ag.VaultConfigCode.SetValue then
				pcall(function()
					ag.VaultConfigCode:SetValue(aA)
				end)
			end
			local aB = false
			pcall(function()
				setclipboard(aA)
				aB = true
			end)
			ai:Notify(aB and "Config copied" or "Config ready, copy the box")
		end
		local function aA(aB)
			if not ay() then
				return
			end
			if type(aB) ~= "string" or aB:match("^%s*(.-)%s*$") == "" then
				local aC = ""
				pcall(function()
					aC = getclipboard()
				end)
				if aC == "" then
					pcall(function()
						aC = clipboard()
					end)
				end
				aB = aC
			end
			local aC, aD = aw(aB)
			if not aC then
				ai:Notify("Import failed: " .. tostring(aD))
				return
			end
			ai:Notify("Imported " .. tostring(aD) .. " settings")
		end
		local aB = al:AddLeftGroupbox("Import / Export")
		aB:AddInput("VaultConfigCode", {
			Text = "Config code",
			Placeholder = "Paste a config here",
			PlaceholderText = "Paste a config here",
		})
		aB:AddButton({
			Text = "Export",
			Func = az,
		})
		aB:AddButton({
			Text = "Import",
			Func = function()
				aA(ag.VaultConfigCode and ag.VaultConfigCode.Value or "")
			end,
		})
		pcall(function()
			ak:SetIgnoreIndexes({ "VaultConfigCode" })
		end)
		if ai.IsMobile then
			local aC = game:GetService("GuiService")
			local aD = game:GetService("UserInputService")
			local aE
			local aF = {}
			local function aG(aH)
				local aI = aH
				while aI and aI ~= game do
					if aI:IsA("GuiObject") and not aI.Visible then
						return false
					end
					aI = aI.Parent
				end
				return aH and aH.Parent ~= nil
			end
			local function aH(aI)
				local aJ, aK
				for aL, aM in aF do
					if aG(aL) then
						local aN, aO = aL.AbsolutePosition, aL.AbsoluteSize
						if aO.X > 0 and aO.Y > 0 and aI.X >= aN.X and aI.X <= aN.X + aO.X and aI.Y >= aN.Y and aI.Y <= aN.Y + aO.Y then
							local aP = aN + aO / 2
							local aQ = (Vector2.new(aP.X, aP.Y) - aI).Magnitude
							if not aK or aQ < aK then
								aJ, aK = aM, aQ
							end
						end
					end
				end
				return aJ
			end
			local function aI(aJ)
				if type(aJ) ~= "string" or aJ == "" or not isfolder("darius/VaultCC") then
					return nil
				end
				for aK, aL in listfiles("darius/VaultCC") do
					local aM, aN = pcall(function()
						return ao:JSONDecode(readfile(aL))
					end)
					if aM and type(aN) == "table" and aN.name == aJ then
						return aN
					end
				end
				return nil
			end
			local function aJ(aK)
				local aL = aI(aK)
				if not aL then
					ai:Notify("Config not found")
					return
				end
				local aM = getgenv and getgenv().dariusInstance
				if aM and aL.uid and aM.SetConfiguration then
					pcall(function()
						aM:SetConfiguration(aL.uid)
					end)
				end
				at(aL.flagValues)
				ai:Notify("Loaded " .. aK)
			end
			local function aK()
				local aL = game:GetService("CoreGui")
				for aM, aN in aL:GetDescendants() do
					if aN:IsA("TextLabel") then
						local aO = aN.Text:match("^Configs:%s*(.+)$")
						if aO and aO ~= "" then
							return aO
						end
					end
				end
				return nil
			end
			local function aL()
				if not ay() then
					return
				end
				local aM = aE or aK()
				if not aM or aM == "" then
					ai:Notify("Select a config first")
					return
				end
				aJ(aM)
			end
			if not ai._vaultCfgHook then
				ai._vaultCfgHook = true
				local aM
				aD.InputBegan:Connect(function(aN)
					local aO = aN.UserInputType
					if aO == Enum.UserInputType.Touch or aO == Enum.UserInputType.MouseButton1 then
						aM = aN.Position
					end
				end)
				aD.InputEnded:Connect(function(aN)
					local aO = aN.UserInputType
					if aO ~= Enum.UserInputType.Touch and aO ~= Enum.UserInputType.MouseButton1 then
						return
					end
					if not aM or (aN.Position - aM).Magnitude > 18 then
						return
					end
					local aP = Vector2.new(aN.Position.X, aN.Position.Y)
					local aQ = aC:GetGuiInset()
					local aR = aH(aP) or aH(aP - aQ) or aH(aP + aQ)
					if aR then
						aR()
					end
				end)
			end
			local function aM(aN, aO)
				if not aN or aF[aN] then
					return
				end
				aF[aN] = aO
			end
			local function aN()
				local aO = game:GetService("CoreGui")
				local aP = UDim2.new(1, 0, 0, 36)
				local function aQ(aR)
					if aR:IsA("TextButton") and aR.Text ~= "" then
						return aR.Text
					end
					local aS
					for aT, aU in aR:GetDescendants() do
						if aU:IsA("TextLabel") then
							local aV = aU.Text
							if aV == "Load" or aV == "Save" or aV == "Create" or aV == "Delete" or aV == "Export" or aV == "Import" then
								aS = aV
							end
						end
					end
					return aS
				end
				for aR, aS in aO:GetDescendants() do
					if aS:IsA("TextLabel") and aS.Text:sub(1, 7) == "Configs" then
						local aT = aS:FindFirstAncestorWhichIsA("TextButton")
						local aU = aT and aT.Parent
						local aV = aU and aU:FindFirstChildWhichIsA("ScrollingFrame")
						if aV and not aV:GetAttribute("vaultCfgWatch") then
							aV:SetAttribute("vaultCfgWatch", true)
							local function aW(aX)
								if not aX:IsA("TextButton") then
									return
								end
								aM(aX, function()
									aE = aX.Name
								end)
							end
							for aX, aY in aV:GetChildren() do
								aW(aY)
							end
							aV.ChildAdded:Connect(aW)
						end
					end
				end
				for aR, aS in aO:GetDescendants() do
					if aS:IsA("TextLabel") and aS.Text == "Load" then
						local aT = aS:FindFirstAncestorWhichIsA("TextButton")
						local aU = aT and aT.Parent
						if aU and aU:IsA("GuiObject") then
							local aV = aU:FindFirstChildOfClass("UIListLayout")
							if aV then
								aV.FillDirection = Enum.FillDirection.Vertical
								aV.HorizontalAlignment = Enum.HorizontalAlignment.Center
								aV.Padding = UDim.new(0, 4)
							end
							aU.AutomaticSize = Enum.AutomaticSize.Y
							aU.Size = UDim2.new(1, 0, 0, 0)
							if not aU:GetAttribute("vaultSizePin") then
								aU:SetAttribute("vaultSizePin", true)
								aU:GetPropertyChangedSignal("Size"):Connect(function()
									if aU.Parent and aU.Size ~= UDim2.new(1, 0, 0, 0) then
										aU.Size = UDim2.new(1, 0, 0, 0)
									end
								end)
								aU:GetPropertyChangedSignal("AutomaticSize"):Connect(function()
									if aU.Parent and aU.AutomaticSize ~= Enum.AutomaticSize.Y then
										aU.AutomaticSize = Enum.AutomaticSize.Y
									end
								end)
							end
							local aW
							for aX, aY in aU:GetChildren() do
								if aY:IsA("GuiButton") then
									aY.Size = aP
									if aQ(aY) == "Save" then
										aW = aY
									end
									if not aY:GetAttribute("vaultPinned") then
										aY:SetAttribute("vaultPinned", true)
										aY:GetPropertyChangedSignal("Size"):Connect(function()
											if aY.Parent and aY.Size ~= aP then
												aY.Size = aP
											end
										end)
									end
								end
							end
							aM(aT, aL)
							if aW and aT and not aT:GetAttribute("vaultLoadGuard") then
								aT:SetAttribute("vaultLoadGuard", true)
								aT.InputBegan:Connect(function(aX)
									local aY = aX.UserInputType
									if aY ~= Enum.UserInputType.Touch and aY ~= Enum.UserInputType.MouseButton1 then
										return
									end
									aW.Active = false
									task.delay(0.4, function()
										if aW.Parent then
											aW.Active = true
										end
									end)
								end)
							end
							if not aU:GetAttribute("vaultShare") then
								aU:SetAttribute("vaultShare", true)
								ap = Instance.new("TextBox")
								ap.Name = "VaultConfigCode"
								ap.Size = UDim2.new(1, 0, 0, 72)
								ap.BackgroundColor3 = aT.BackgroundColor3
								ap.TextColor3 = Color3.new(1, 1, 1)
								ap.PlaceholderText = "Paste config code"
								ap.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
								ap.Text = ""
								ap.ClearTextOnFocus = false
								ap.TextWrapped = true
								ap.MultiLine = true
								ap.TextXAlignment = Enum.TextXAlignment.Left
								ap.TextYAlignment = Enum.TextYAlignment.Top
								ap.Font = Enum.Font.Gotham
								ap.TextSize = 12
								ap.Parent = aU
								local aX = Instance.new("UICorner")
								aX.CornerRadius = UDim.new(0, 6)
								aX.Parent = ap
								local aY = Instance.new("UIPadding")
								aY.PaddingTop = UDim.new(0, 6)
								aY.PaddingLeft = UDim.new(0, 8)
								aY.PaddingRight = UDim.new(0, 8)
								aY.Parent = ap
								local function aZ(a_, a0)
									local a1 = Instance.new("TextButton")
									a1.Name = a_
									a1.Size = aP
									a1.BackgroundColor3 = aT.BackgroundColor3
									a1.Text = a_
									a1.TextColor3 = Color3.new(1, 1, 1)
									a1.Font = Enum.Font.GothamBold
									a1.TextSize = 14
									a1.AutoButtonColor = true
									a1.Parent = aU
									local a2 = Instance.new("UICorner")
									a2.CornerRadius = UDim.new(0, 6)
									a2.Parent = a1
									a1.Activated:Connect(a0)
									aM(a1, a0)
									return a1
								end
								aZ("Export", az)
								aZ("Import", function()
									aA(ap.Text)
								end)
							end
						end
						break
					end
				end
			end
			task.defer(aN)
			task.delay(0.6, aN)
			task.delay(1.5, aN)
		end
		aj:ApplyToTab(al)
		if ac.beforeLoad then
			ac.beforeLoad(ae, an)
		end
		ak:LoadAutoloadConfig()
		if ac.afterLoad then
			ac.afterLoad(ae)
		end
		if ai.KeybindFrame and not ac.hideKeybindList then
			ai.KeybindFrame.Visible = af.ShowKeybindList == nil or af.ShowKeybindList.Value ~= false
		end
	end

	function ad.step()
	end

	function ad.unload()
	end

	return ad
end

return {
	create = ab,
}
end function a.d()local ab=a.cache.d if not ab then ab={c=aa()}a.cache.d=ab end return ab.c end end do local function aa()
local ab = game:GetService("Players")
local ac = game:GetService("ReplicatedStorage")

local ad = {}

local ae = ab.LocalPlayer

local function af(ag)
	if not ag then
		return nil
	end
	local ah, ai = pcall(require, ag)
	if ah and type(ai) == "table" then
		return ai
	end
	return nil
end

local function ag()
	if ad._loaded then
		return
	end
	ad._loaded = true

	local ah = ae and ae:FindFirstChild("PlayerScripts")
	local ai = ah and ah:FindFirstChild("Controllers")
	if ai then
		local aj = ai:FindFirstChild("Combat")
		local ak = ai:FindFirstChild("Character")
		local al = ai:FindFirstChild("Match")
		local am = ai:FindFirstChild("Utils")
		local an = ai:FindFirstChild("Zombies")

		ad.KnifeController = af(aj and aj:FindFirstChild("KnifeController"))
		ad.HitboxController = af(aj and aj:FindFirstChild("HitboxController"))
		ad.AimAssistController = af(aj and aj:FindFirstChild("AimAssistController"))
		ad.CombatNetClient = af(aj and aj:FindFirstChild("CombatNetClient"))

		ad.MovementController = af(ak and ak:FindFirstChild("MovementController"))
		ad.MovementConfig = af(ak and ak:FindFirstChild("MovementController") and ak.MovementController:FindFirstChild("MovementConfig"))
		ad.CameraController = af(ak and ak:FindFirstChild("CameraController"))
		ad.CameraShakeController = af(ak and ak:FindFirstChild("CameraShakeController"))

		ad.MatchController = af(al and al:FindFirstChild("MatchController"))
		ad.BotDuelController = af(al and al:FindFirstChild("BotDuelController"))
		ad.TrainingController = af(al and al:FindFirstChild("TrainingController"))

		ad.HitDetectionUtils = af(am and am:FindFirstChild("HitDetectionUtils"))
		ad.SettingsState = af(am and am:FindFirstChild("SettingsState"))
		ad.ZombiesController = af(an and an:FindFirstChild("ZombiesController"))
	end

	local aj = ac:FindFirstChild("Shared")
	if aj then
		ad.KnifeConstantsConfig = af(aj:FindFirstChild("KnifeConstantsConfig"))
		ad.CombatHitFilters = af(aj:FindFirstChild("CombatHitFilters"))
		ad.MeleeLineOfSight = af(aj:FindFirstChild("MeleeLineOfSight"))
		ad.KnifeThrowTrajectory = af(aj:FindFirstChild("KnifeThrowTrajectory"))
	end
end

function ad.ensure()
	ag()
	return ad
end

local function ah(ai, aj)
	if type(ai) ~= "table" or aj == nil then
		return false
	end
	for ak, al in ipairs(ai) do
		if al == aj then
			return true
		end
	end
	return false
end

local function ai(aj, ak)
	if type(aj) ~= "table" or ak == nil then
		return false
	end
	local al
	if typeof(ak) == "Instance" then
		al = ak:IsA("Player") and ak.UserId or ak:GetAttribute("BotDuelBotUserId")
	elseif type(ak) == "table" then
		al = ak.UserId or ak.userId
	end
	if aj[ak] == true then
		return true
	end
	if al ~= nil then
		return aj[al] == true or aj[tostring(al)] == true
	end
	return false
end

local function aj(ak, al)
	if not ak or not al then
		return nil
	end
	if ah(ak.team1Players, al) then
		return 1
	end
	if ah(ak.team2Players, al) then
		return 2
	end
	return nil
end

function ad.characterOf(ak)
	LPH_ATTRIBUTES(VM(NONE))
	local al = ak and ak.Character
	if al and al.Parent then
		return al
	end
	return nil
end

function ad.humanoidOf(ak)
	LPH_ATTRIBUTES(VM(NONE))
	return ak and ak:FindFirstChildOfClass("Humanoid")
end

function ad.getHP(ak)
	LPH_ATTRIBUTES(VM(NONE))
	if not ak then
		return 0, 100
	end
	local al = ak:GetAttribute("HP")
	local am = ak:GetAttribute("MaxHP")
	local an = ak:FindFirstChildOfClass("Humanoid")
	local ao = type(al) == "number" and al or (an and an.Health or 0)
	local ap = type(am) == "number" and am or (an and an.MaxHealth or 100)
	return ao, math.max(1, ap)
end

function ad.isAlive(ak)
	LPH_ATTRIBUTES(VM(NONE))
	if not ak or not ak.Parent then
		return false
	end
	if ak:GetAttribute("Dead") == true then
		return false
	end
	if ak:GetAttribute("DuelEliminated") == true then
		return false
	end
	if ak:GetAttribute("Ragdolled") == true then
		return false
	end
	local al = ak:GetAttribute("HP")
	if type(al) == "number" and al <= 0 then
		return false
	end
	local am = ak:FindFirstChildOfClass("Humanoid")
	return am ~= nil and am.Health > 0
end

function ad.isSpawnProtected(ak)
	LPH_ATTRIBUTES(VM(NONE))
	if not ak then
		return false
	end
	local al = ak:GetAttribute("FfaProtectedUntil")
	if type(al) == "number" and workspace:GetServerTimeNow() < al then
		return true
	end
	return false
end

function ad.holdingKnife(ak)
	LPH_ATTRIBUTES(VM(NONE))
	return ak ~= nil and ak:FindFirstChild("EquippedKnife") ~= nil
end

function ad.isMatchEnemyPlayer(ak, al)
	LPH_ATTRIBUTES(VM(NONE))
	if not ak or ak == ae then
		return false
	end
	local am = ad.characterOf(ak)
	if not ad.isAlive(am) then
		return false
	end
	if am:GetAttribute("DuelCharacterInvisible") == true then
		return false
	end

	local an = ad.MatchController
	local ao = an and an.GetActiveMatchData and an:GetActiveMatchData() or nil
	if not ao then
		return al == true
	end
	if ao.state ~= "InProgress" and ao.state ~= "Waiting" and ao.state ~= "RoundEnded" then
		return false
	end
	local ap = ao.spectators
	if type(ap) == "table" and (ap[ak.UserId] or ap[tostring(ak.UserId)]) then
		return false
	end
	if ao.state == "InProgress" and ao.alivePlayers and not ai(ao.alivePlayers, ak) then
		return false
	end
	if al or ao.matchType == "FFA" or ao.isFfa == true then
		return true
	end
	local aq = aj(ao, ae)
	local ar = aj(ao, ak)
	if aq and ar then
		return aq ~= ar
	end
	return true
end

function ad.getActiveMatchBotModels()
	LPH_ATTRIBUTES(VM(NONE))
	local ak = {}
	local al = {}
	local am = ad.BotDuelController
	if am and am.state and am.state.state == "Active" and am.state.matchState == "InProgress" then
		if type(am.state.botModels) == "table" then
			for an, ao in ipairs(am.state.botModels) do
				if typeof(ao) == "Instance" and ao:IsA("Model") and not al[ao] then
					al[ao] = true
					ak[#ak + 1] = ao
				end
			end
		end
		if typeof(am.state.botModel) == "Instance" and am.state.botModel:IsA("Model") and not al[am.state.botModel] then
			al[am.state.botModel] = true
			ak[#ak + 1] = am.state.botModel
		end
	end

	local an = ad.MatchController
	local ao = an and an.GetActiveMatchData and an:GetActiveMatchData() or nil
	if ao and ao.state == "InProgress" and ao.isBotDuel ~= true then
		local ap = aj(ao, ae)
		local aq = ap == 1 and ao.team2Players or (ap == 2 and ao.team1Players or nil)
		if type(aq) == "table" then
			for ar, as in ipairs(aq) do
				local at = type(as) == "table" and (as.Model or as.model) or nil
				if typeof(at) == "Instance" and at:IsA("Model") and not al[at] then
					if not ao.alivePlayers or ai(ao.alivePlayers, as) then
						al[at] = true
						ak[#ak + 1] = at
					end
				end
			end
		end
	end
	return ak
end

function ad.getDummyModels()
	LPH_ATTRIBUTES(VM(NONE))
	local ak = {}
	local al = {}
	local am = ad.BotDuelController
	if am and am.IsInCourse and am:IsInCourse() and am.GetCourseDummies then
		for an, ao in ipairs(am:GetCourseDummies()) do
			if typeof(ao) == "Instance" and ao:IsA("Model") and not al[ao] then
				al[ao] = true
				ak[#ak + 1] = ao
			end
		end
	end
	local an = ad.TrainingController
	if an and an.IsTraining and an:IsTraining() then
		local ao = workspace:FindFirstChild("TrainingArea")
		local ap = ao and ao:FindFirstChild("Dummies")
		if ap then
			for aq, ar in ipairs(ap:GetChildren()) do
				if ar:IsA("Model") and not al[ar] and ar:GetAttribute("CombatTargetKind") == "Dummy" then
					al[ar] = true
					ak[#ak + 1] = ar
				end
			end
		end
	end
	return ak
end

function ad.collectTargets(ak)
	LPH_ATTRIBUTES(VM(NONE))
	local al = {}
	local am = {}
	local an = not ak or ak.players ~= false
	local ao = not ak or ak.bots ~= false
	local ap = ak and ak.dummies == true
	local aq = ak and ak.ignoreTeam == true
	local ar = not ak or ak.skipProtected ~= false

	if an then
		for as, at in ipairs(ab:GetPlayers()) do
			if ad.isMatchEnemyPlayer(at, aq) then
				local au = at.Character
				if au and not am[au] and (not ar or not ad.isSpawnProtected(au)) then
					am[au] = true
					al[#al + 1] = { model = au, player = at, kind = "Player" }
				end
			end
		end
	end

	if ao then
		for as, at in ipairs(ad.getActiveMatchBotModels()) do
			if not am[at] and ad.isAlive(at) and (not ar or not ad.isSpawnProtected(at)) then
				am[at] = true
				al[#al + 1] = { model = at, player = nil, kind = "Bot" }
			end
		end
	end

	if ap then
		for as, at in ipairs(ad.getDummyModels()) do
			if not am[at] and ad.isAlive(at) then
				am[at] = true
				al[#al + 1] = { model = at, player = nil, kind = "Dummy" }
			end
		end
	end

	return al
end


local ak = {}
local al = os.clock()
local am = {}
local an = {}
local ao = 0.15
local ap = {}

local function aq(ar)
	if not ak[ar] then
		ak[ar] = { at = os.clock(), before = os.clock() - al < 2 }
	end
end

function ad.sessionTime(ar)
	LPH_ATTRIBUTES(VM(NONE))
	local as = ak[ar]
	if not as then
		return 0, true
	end
	return os.clock() - as.at, as.before
end

function ad.formatTime(ar)
	ar = math.floor(ar)
	local as = ar // 3600
	local at = (ar % 3600) // 60
	if as > 0 then
		return string.format("%dh%02dm", as, at)
	end
	return string.format("%dm", at)
end

local function ar(as, at, au)
	local av = at and (at:FindFirstChild("HumanoidRootPart") or at.PrimaryPart)
	if not av then
		am[as] = nil
		an[as] = nil
		return
	end
	local aw = am[as]
	if not aw or aw.model ~= at then
		aw = { model = at, t = {}, p = {} }
		am[as] = aw
	end
	local ax = #aw.t
	local ay = av.Position
	if ax == 0 or aw.p[ax] ~= ay then
		ax += 1
		aw.t[ax] = au
		aw.p[ax] = ay
	end
	while ax > 2 and au - aw.t[1] > ao * 2 do
		table.remove(aw.t, 1)
		table.remove(aw.p, 1)
		ax -= 1
	end
	if ax >= 2 then
		local az = 1
		while az < ax - 1 and au - aw.t[az + 1] > ao do
			az += 1
		end
		local aA = aw.t[ax] - aw.t[az]
		local aB = aA > 0.02 and (aw.p[ax] - aw.p[az]) / aA or Vector3.zero
		if au - aw.t[ax] > 0.3 then
			aB = Vector3.zero
		end
		an[as] = aB
	end
end

function ad.track()
	LPH_ATTRIBUTES(VM(NONE))
	local as = os.clock()
	for at, au in ipairs(ab:GetPlayers()) do
		if au ~= ae then
			ar(au, au.Character, as)
		end
	end
	for at, au in ipairs(ad.getActiveMatchBotModels()) do
		ar(au, au, as)
	end
end

function ad.velocity(as)
	return an[as] or Vector3.zero
end

function ad.start()
	ag()
	for as, at in ipairs(ab:GetPlayers()) do
		aq(at)
	end
	ap[#ap + 1] = ab.PlayerAdded:Connect(aq)
	ap[#ap + 1] = ab.PlayerRemoving:Connect(function(as)
		ak[as] = nil
		am[as] = nil
		an[as] = nil
	end)
end

function ad.stop()
	for as, at in ipairs(ap) do
		at:Disconnect()
	end
	table.clear(ap)
	table.clear(am)
	table.clear(an)
end

ad.LocalPlayer = ae

return ad
end function a.e()local ab=a.cache.e if not ab then ab={c=aa()}a.cache.e=ab end return ab.c end end do local function aa()









local ab = {}

local ac = 25.0
local ad = ac * 0.5 
local ae = 0.008726646259971648 

local function af(ag)
	LPH_ATTRIBUTES(PRESET(FAST))
	if ag <= 0 then
		return 0
	elseif ag >= 1 then
		return 1
	end
	local ah = math.exp(-ad * ag)
	return 1 - ah * (1 + ad * ag)
end

local function ag(ah, ai)
	LPH_ATTRIBUTES(PRESET(FAST))
	if ah <= 0 then
		return 0
	end
	return ah * math.exp(-ai * ah)
end

local function ah(ai, aj)
	local ak = ai.Magnitude
	if ak > aj and ak > 1e-6 then
		return ai * (aj / ak)
	end
	return ai
end

local function ai(aj, ak)
	return aj < ak and aj or ak
end

function ab.create()
	local aj = {
		state = "idle", 
		
		humanVel = Vector2.zero,
		idleTime = 0,
		lastSynthetic = Vector2.zero,
		
		armedTargetModel = nil,
		targetAtA = Vector2.zero,
		radiusAtA = 16,
		flickMoved = 0,
		maxProgress = 0,
		lastProgress = 0,
		armedElapsed = 0,
		
		elapsed = 0,
		tau = 0.14,
		v0 = Vector2.zero,
		arcSign = 1,
		arcWeight = 0,
		
		remX = 0,
		remY = 0,
		noiseSeed = math.random() * 100,
	}

	function aj:reset()
		self.state = "idle"
		self.armedTargetModel = nil
		self.flickMoved = 0
		self.maxProgress = 0
		self.lastProgress = 0
		self.armedElapsed = 0
		self.elapsed = 0
		self.remX = 0
		self.remY = 0
	end

	function aj:toCounts(ak, al, am, an, ao)
		local ap = math.max(0.05, am) * math.max(0.05, an)
		local aq = ae * ap
		local ar = aq * 0.77 * (ao or 1)
		return Vector2.new(ak / aq, al / ar)
	end

	function aj:toRadians(ak, al, am, an)
		local ao = math.max(0.05, al) * math.max(0.05, am)
		local ap = ae * ao
		local aq = ap * 0.77 * (an or 1)
		return ak.X * ap, ak.Y * aq
	end

	
	function aj:step(ak, al, am, an)
		LPH_ATTRIBUTES(VM(NONE))
		ak = math.clamp(ak or (1 / 60), 1 / 480, 0.1)

		
		local ao = self.lastSynthetic.X
		local ap = self.lastSynthetic.Y
		local aq = al.X - ao
		local ar = al.Y - ap
		
		if ao ~= 0 and math.sign(al.X) ~= math.sign(ao) and math.abs(al.X) < math.abs(ao) then
			aq = al.X
		end
		if ap ~= 0 and math.sign(al.Y) ~= math.sign(ap) and math.abs(al.Y) < math.abs(ap) then
			ar = al.Y
		end
		self.lastSynthetic = Vector2.zero

		local as = Vector2.new(aq, ar)
		local at = as / ak
		local au = math.clamp(ak / 0.022, 0.15, 0.85)
		self.humanVel = self.humanVel:Lerp(at, au)

		local av = self.humanVel.Magnitude
		if as.Magnitude < 0.2 then
			self.idleTime += ak
		else
			self.idleTime = 0
		end

		if not am then
			self:reset()
			return nil
		end

		local aw = am.errCounts
		local ax = aw.Magnitude
		local ay = an.deadzoneCounts or 3

		if ax <= ay then
			if self.state == "finishing" then
				self:reset()
			end
			return nil
		end

		if self.armedTargetModel ~= am.model then
			self:reset()
			self.armedTargetModel = am.model
		end

		local az = an.mode or "Flick Assist"
		if az == "Track" then
			
			if self.state ~= "finishing" then
				self.state = "finishing"
				self.elapsed = 0
				self.tau = math.max(0.05, an.tauSec or 0.14)
				self.v0 = ah(self.humanVel, 1400)
				self.arcSign = (math.random(0, 1) == 0) and -1 or 1
				self.arcWeight = (an.humanize or 0.35) * 0.14
			end
		else
			
			local aA = aw / math.max(ax, 1e-6)
			local aB = self.humanVel.Magnitude > 1e-3 and (self.humanVel / self.humanVel.Magnitude) or Vector2.zero
			local aC = aB:Dot(aA)

			if self.state == "idle" then
				
				if av >= 18 and aC >= 0.25 then
					self.state = "armed"
					self.targetAtA = aw
					self.radiusAtA = math.max(8, am.radiusCounts or 16)
					self.flickMoved = math.max(0, as:Dot(aA))
					self.maxProgress = 0
					self.lastProgress = 0
					self.armedElapsed = 0
				end
				return nil
			elseif self.state == "armed" then
				self.armedElapsed += ak
				local aD = self.targetAtA.Magnitude > 1e-6 and (self.targetAtA / self.targetAtA.Magnitude) or aA
				self.flickMoved += as:Dot(aD)

				local aE = math.max(self.targetAtA.Magnitude - self.radiusAtA, 10)
				local aF = math.max(0, self.flickMoved / aE)
				self.lastProgress = aF
				if aF > self.maxProgress then
					self.maxProgress = aF
				elseif self.maxProgress - aF > 0.28 then
					
					self:reset()
					return nil
				end

				
				if self.armedElapsed > 0.55 or self.idleTime > 0.20 then
					self:reset()
					return nil
				end

				local aG = math.clamp(an.flickThreshold or 0.45, 0.10, 0.90)
				if aF >= aG or (aC < 0.18 and aF >= aG * 0.75) then
					
					self.state = "finishing"
					self.lastProgress = 1
					self.elapsed = 0
					local aH = math.max(0.05, an.tauSec or 0.135)
					self.tau = math.clamp(aH * math.clamp(ax / 85, 0.55, 1.35), 0.055, 0.40)
					self.v0 = ah(self.humanVel, 1800)
					
					local aI = Vector2.new(-aA.Y, aA.X)
					local aJ = self.v0:Dot(aI)
					self.arcSign = aJ >= 0 and 1 or -1
					self.arcWeight = (an.humanize or 0.35) * math.clamp(math.abs(aJ) / 350, 0.35, 1.2) * 0.16
				else
					return nil
				end
			end
		end

		
		local aA = self.tau
		local aB = self.elapsed
		local aC = aB + ak
		self.elapsed = aC

		local aD = math.clamp(aB / aA, 0, 1)
		local aE = math.clamp(aC / aA, 0, 1)
		local aF = af(aD)
		local aG = af(aE)

		
		local aH = math.max(1 - aF, 0.025)
		local aI = math.clamp((aG - aF) / aH, 0, 1)
		local aJ = aw * aI

		
		local aK = ad / aA
		local aL = ag(aC, aK) - ag(aB, aK)
		
		local aM = self.v0 * (aL * 0.35)

		
		local aN = Vector2.new(-aw.Y, aw.X)
		local aO = aN.Magnitude
		local aP = Vector2.zero
		if aO > 1e-3 and self.arcWeight > 0 then
			local aQ = math.sin(math.pi * aD) * (1 - aD)
			local aR = math.sin(math.pi * aE) * (1 - aE)
			aP = (aN / aO) * (self.arcSign * self.arcWeight * ax * (aR - aQ))
		end

		
		local aQ = an.humanize or 0.35
		local aR = Vector2.zero
		if aQ > 0.02 and ax > ay * 1.5 then
			local aS = aC * 48 + self.noiseSeed
			local aT = math.min(0.45, ai(ax * 0.015, 0.45)) * aQ
			aR = Vector2.new(math.sin(aS) * aT, math.cos(aS * 1.37) * aT)
		end

		local aS = aJ + aM + aP + aR

		
		local aT = ax * 1.25 + 3
		if aS.Magnitude > aT then
			aS = aS * (aT / aS.Magnitude)
		end

		
		if az == "Track" and aC >= aA then
			self.elapsed = aA * 0.25
			self.v0 = self.humanVel * 0.4
		elseif az ~= "Track" and aC >= aA and ax <= ay * 2.5 then
			self:reset()
		elseif az ~= "Track" and aC >= aA * 1.45 then
			self:reset()
		end

		return aS
	end

	function aj:quantizeCounts(ak)
		self.remX += ak.X
		self.remY += ak.Y
		local al = self.remX >= 0 and math.floor(self.remX + 0.5) or math.ceil(self.remX - 0.5)
		local am = self.remY >= 0 and math.floor(self.remY + 0.5) or math.ceil(self.remY - 0.5)
		self.remX -= al
		self.remY -= am
		self.lastSynthetic = Vector2.new(al, am)
		return al, am
	end

	return aj
end

return ab
end function a.f()local ab=a.cache.f if not ab then ab={c=aa()}a.cache.f=ab end return ab.c end end do local function aa()
local ab = a.e()
local ac = a.f()

local ad = {}

local ae = {
	Head = { "Head", "FakeHead" },
	Torso = { "UpperTorso", "Torso", "HumanoidRootPart" },
	Arms = { "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm" },
	Legs = { "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg" },
}

function ad.build(af)
	local ag = af.tv
	local ah = af.ov
	local ai = af.Tabs
	local aj = af.LocalPlayer
	local ak = af.UserInputService

	local al = ai.Combat:AddLeftGroupbox("Targeting")
	al:AddDropdown("silentpriority", {
		Text = "Priority",
		Values = { "Crosshair", "Distance", "Health" },
		Default = 1,
		Multi = false,
	})
	al:AddSlider("silentmaxdist", { Text = "Max distance", Default = 0, Min = 0, Max = 600, Rounding = 0, Suffix = " studs" })
	al:AddToggle("targetplayers", { Text = "Players", Default = true })
	al:AddToggle("targetbots", { Text = "Bots", Default = true })
	al:AddToggle("targetdummies", { Text = "Dummies", Default = false })
	al:AddToggle("ignoreteam", { Text = "Ignore team", Default = false })

	local am = ai.Combat:AddLeftGroupbox("Aimbot")
	am:AddToggle("abaim", { Text = "Enabled", Default = false }):AddKeyPicker("abaimbind", {
		Default = "MB2",
		SyncToggleState = false,
		Mode = "Always",
		Text = "Aimbot",
	})
	am:AddDropdown("abaimmode", {
		Text = "Mode",
		Values = { "Flick Assist", "Track" },
		Default = 1,
		Multi = false,
	})
	am:AddDropdown("abparts", {
		Text = "Target parts",
		Values = { "Head", "Torso", "Arms", "Legs" },
		Default = { "Head", "Torso" },
		Multi = true,
	})
	am:AddDropdown("aboutput", {
		Text = "Method",
		Values = { "Auto", "Mouse", "Camera" },
		Default = 1,
		Multi = false,
	})
	am:AddToggle("abvischeck", { Text = "Visible check", Default = true })
	am:AddToggle("abpredict", { Text = "Prediction", Default = true })
	am:AddSlider("abpredscale", { Text = "Prediction scale", Default = 100, Min = 0, Max = 150, Rounding = 0, Suffix = "%" })
	am:AddToggle("abfov", { Text = "FOV check", Default = true })
	am:AddSlider("abaimfov", { Text = "FOV size", Default = 260, Min = 20, Max = 700, Rounding = 0, Suffix = " px" })
	am:AddToggle("abdrawfov", { Text = "Draw FOV", Default = true })
	am:AddLabel("FOV color"):AddColorPicker("abfovcolor", { Default = Color3.fromRGB(110, 210, 255), Title = "Aimbot FOV color" })
	am:AddSlider("abfovthickness", { Text = "FOV thickness", Default = 1, Min = 1, Max = 6, Rounding = 0 })
	am:AddToggle("absnapline", { Text = "Snapline", Default = true })
	am:AddLabel("Snapline color"):AddColorPicker("absnapcolor", { Default = Color3.fromRGB(110, 210, 255), Title = "Aimbot snapline" })
	am:AddToggle("abhud", { Text = "Status overlay", Default = true })
	am:AddSlider("abflickpct", { Text = "Flick threshold", Default = 45, Min = 10, Max = 85, Rounding = 0, Suffix = "%" })
	am:AddSlider("abtau", { Text = "Smoothness", Default = 135, Min = 60, Max = 350, Rounding = 0, Suffix = " ms" })
	am:AddSlider("abhumanize", { Text = "Curve", Default = 35, Min = 0, Max = 100, Rounding = 0, Suffix = "%" })
	am:AddSlider("abdeadzone", { Text = "Deadzone", Default = 3, Min = 0, Max = 15, Rounding = 0, Suffix = " px" })

	local an = ai.Combat:AddRightGroupbox("Silent Aim")
	an:AddToggle("throwsilent", { Text = "Enabled", Default = false }):AddKeyPicker("throwsilentbind", {
		Default = "None",
		SyncToggleState = true,
		Mode = "Toggle",
		Text = "Silent Aim",
	})
	an:AddDropdown("silentparts", {
		Text = "Target parts",
		Values = { "Head", "Torso", "Arms", "Legs" },
		Default = { "Head" },
		Multi = true,
	})
	an:AddToggle("silentvischeck", { Text = "Visible check", Default = true })
	an:AddToggle("throwpred", { Text = "Prediction", Default = true })
	an:AddSlider("throwpredscale", { Text = "Prediction scale", Default = 100, Min = 0, Max = 150, Rounding = 0, Suffix = "%" })
	an:AddToggle("throwdrop", { Text = "Drop compensation", Default = true })
	an:AddToggle("silentfov", { Text = "FOV check", Default = true })
	an:AddSlider("silentfovsize", { Text = "FOV size", Default = 160, Min = 20, Max = 700, Rounding = 0, Suffix = " px" })
	an:AddToggle("silentfovdraw", { Text = "Draw FOV", Default = true })
	an:AddLabel("FOV color"):AddColorPicker("silentfovcolor", { Default = Color3.fromRGB(255, 255, 255), Title = "Silent FOV color" })
	an:AddSlider("silentfovthickness", { Text = "FOV thickness", Default = 1, Min = 1, Max = 6, Rounding = 0 })
	an:AddToggle("snaplines", { Text = "Snapline", Default = false })
	an:AddLabel("Snapline color"):AddColorPicker("snapcolor", { Default = Color3.fromRGB(255, 70, 70), Title = "Silent snapline" })

	local ao = ai.Combat:AddRightGroupbox("Triggerbot")
	ao:AddToggle("throwtrigger", { Text = "Enabled", Default = false }):AddKeyPicker("throwtriggerbind", {
		Default = "None",
		SyncToggleState = true,
		Mode = "Toggle",
		Text = "Triggerbot",
	})
	ao:AddToggle("throwtriggervis", { Text = "Visible check", Default = true })
	ao:AddSlider("throwtriggerfov", { Text = "FOV size", Default = 28, Min = 4, Max = 200, Rounding = 0, Suffix = " px" })
	ao:AddSlider("throwtriggerdelay", { Text = "Delay", Default = 40, Min = 0, Max = 400, Rounding = 0, Suffix = " ms" })

	local ap, aq, ar, as, at, au
	if Drawing then
		local av, aw = pcall(Drawing.new, "Circle")
		local ax, ay = pcall(Drawing.new, "Line")
		local az, aA = pcall(Drawing.new, "Circle")
		local aB, aC = pcall(Drawing.new, "Line")
		local aD, aE = pcall(Drawing.new, "Circle")
		local aF, aG = pcall(Drawing.new, "Text")
		ap = av and aw or nil
		aq = ax and ay or nil
		ar = az and aA or nil
		as = aB and aC or nil
		at = aD and aE or nil
		au = aF and aG or nil
	end
	if ap then
		ap.Filled = false
		ap.NumSides = 64
		ap.Visible = false
	end
	if aq then
		aq.Visible = false
		aq.Thickness = 1
	end
	if ar then
		ar.Filled = false
		ar.NumSides = 64
		ar.Visible = false
	end
	if as then
		as.Visible = false
		as.Thickness = 1.5
	end
	if at then
		at.Filled = true
		at.Radius = 4
		at.Visible = false
	end
	if au then
		au.Visible = false
		au.Center = true
		au.Outline = true
		au.Size = 14
	end

	local av = workspace.Raycast
	local aw = workspace.CurrentCamera and workspace.CurrentCamera.WorldToViewportPoint
	local ax = Vector2.new
	local ay = Vector3.new

	local az = RaycastParams.new()
	az.FilterType = Enum.RaycastFilterType.Exclude
	az.IgnoreWater = true
	local aA = {}

	local function aB(aC, aD)
		LPH_ATTRIBUTES(VM(NONE))
		if aC:IsDescendantOf(aD) then
			return false
		end
		local aE = ab.CombatHitFilters
		if aE then
			if aE.IsRagdollProxyInstance and aE.IsRagdollProxyInstance(aC) then
				return true
			end
			if aC:FindFirstAncestorOfClass("Accessory") or aC:FindFirstAncestorOfClass("Tool") or aC:FindFirstAncestor("EquippedKnife") then
				return true
			end
			local aF = aC:FindFirstAncestorOfClass("Model")
			if aF and aE.ShouldIgnoreCombatModel and aE.ShouldIgnoreCombatModel(aF) then
				return true
			end
			if aC.Name ~= "FakeHead" and aE.IsInvisiblePart and aE.IsInvisiblePart(aC) then
				return true
			end
		end
		return aC.CanQuery == false or aC.Transparency >= 1 and aC.Name ~= "FakeHead"
	end

	local function aC(aD, aE, aF, aG)
		LPH_ATTRIBUTES(VM(NONE))
		local aH = aE - aD
		local aI = aH.Magnitude
		if aI < 1e-3 or aI ~= aI then
			return false
		end
		table.clear(aA)
		aA[1] = aG
		local aJ = aj.Character
		if aJ then
			aA[#aA + 1] = aJ
		end
		for aK = 1, 12 do
			az.FilterDescendantsInstances = aA
			local aL = av(workspace, aD, aH, az)
			if not aL or not aL.Instance then
				return false
			end
			if aL.Instance:IsDescendantOf(aF) then
				return true
			end
			if aB(aL.Instance, aF) then
				aA[#aA + 1] = aL.Instance
			else
				return false
			end
		end
		return false
	end

	local function aD(aE, aF)
		local aG = {}
		local aH = { "Head", "Torso", "Arms", "Legs" }
		for aI, aJ in ipairs(aH) do
			if type(aF) == "table" and aF[aJ] then
				for aK, aL in ipairs(ae[aJ]) do
					local aM = aE:FindFirstChild(aL)
					if aM and aM:IsA("BasePart") then
						aG[#aG + 1] = aM
					end
				end
			end
		end
		if #aG == 0 then
			local aI = aE:FindFirstChild("Head") or aE.PrimaryPart
			if aI and aI:IsA("BasePart") then
				aG[1] = aI
			end
		end
		return aG
	end

	local function aE(aF)
		return aD(aF, ah("silentparts", { Head = true }))
	end

	local function aF(aG)
		local aH = aG.ViewportSize
		return ax(aH.X * 0.5, aH.Y * 0.5)
	end

	local function aG(aH)
		return aD(aH, ah("abparts", { Head = true, Torso = true }))
	end

	local function aH(aI, aJ, aK, aL, aM)
		LPH_ATTRIBUTES(VM(NONE))
		if not aI then
			return nil
		end
		local aN = aI.WorldToViewportPoint or aw
		local aO = aI.CFrame.Position
		local aP = aF(aI)
		local aQ = ab.KnifeConstantsConfig
		local aR = tonumber(ah("silentmaxdist", 0)) or 0
		if aR <= 0 then
			aR = (aQ and aQ.ThrowMaxRange) or 400
		end
		local aS = ah("silentpriority", "Crosshair")
		local aT = ab.collectTargets({
			players = ag("targetplayers", true),
			bots = ag("targetbots", true),
			dummies = ag("targetdummies", false),
			ignoreTeam = ag("ignoreteam", false),
		})

		local aU = math.huge
		local aV = nil

		for aW, aX in ipairs(aT) do
			local aY = aX.model
			if aM and aY ~= aM then
				continue
			end
			local aZ = aL(aY)
			for a_, a0 in ipairs(aZ) do
				local a1 = a0.Position
				local a2 = (a1 - aO).Magnitude
				if a2 > aR or a2 < 1 then
					continue
				end
				local a3, a4 = aN(aI, a1)
				if not a4 or a3.Z <= 0 then
					continue
				end
				local a5 = (ax(a3.X, a3.Y) - aP).Magnitude
				if not aM and aJ and a5 > aJ then
					continue
				end
				local a6
				if aS == "Distance" then
					a6 = a2
				elseif aS == "Health" then
					local a7 = ab.getHP(aY)
					a6 = a7 * 1000 + a5
				else
					a6 = a5
				end
				if a6 >= aU then
					continue
				end
				if aK and not aC(aO, a1, aY, aI) then
					continue
				end
				aU = a6
				aV = {
					model = aY,
					player = aX.player,
					part = a0,
					pos = a1,
					screenPos = ax(a3.X, a3.Y),
					dist = a2,
					screenDist = a5,
				}
			end
		end

		return aV
	end

	local function aI(aJ, aK, aL)
		return aH(aJ, aK, aL, aE, nil)
	end

	local function aJ(aK, aL, aM, aN)
		LPH_ATTRIBUTES(VM(NONE))
		local aO = aL.pos
		local aP = ab.KnifeConstantsConfig
		local aQ = (aP and aP.ThrowSpeed) or 3000
		local aR = (aP and aP.ThrowDropAcceleration) or 100
		local aS = math.max(0, (aP and aP.ThrowDragCoefficient) or 0)

		local aT = (aO - aK).Magnitude
		local aU = aT / aQ
		if aM then
			local aV = (tonumber(aN) or 100) / 100
			local aW = aL.player or aL.model
			local aX = ab.velocity(aW)
			if aX.Magnitude > 0.05 then
				aO = aO + aX * (aU * aV)
				aU = (aO - aK).Magnitude / aQ
			end
		end
		if ag("throwdrop", true) and aU > 0 and aR > 0 then
			local aV
			if aS > 0 then
				local aW = math.exp(-aS * aU)
				local aX = (1 - aW) / aS
				aV = aR * ((aU - aX) / aS)
			else
				aV = 0.5 * aR * aU * aU
			end
			aO = aO + ay(0, aV, 0)
		end
		return aO
	end

	
	local aK = ab.KnifeController
	local aL = aK and aK._GetThrowDirection
	local aM = false
	if aK and type(aL) == "function" then
		aK._GetThrowDirection = function(aN, aO)
			LPH_ATTRIBUTES(VM(NONE))
			if ag("throwsilent", false) then
				local aP = workspace.CurrentCamera
				local aQ = ag("silentfov", true) and (tonumber(ah("silentfovsize", 160)) or 160) or nil
				local aR = aI(aP, aQ, ag("silentvischeck", true))
				if aR and aP then
					local aS = aJ(aP.CFrame.Position, aR, ag("throwpred", true), ah("throwpredscale", 100))
					local aT = aS - aP.CFrame.Position
					if aT.Magnitude > 1e-3 and aT.Magnitude == aT.Magnitude then
						return aT.Unit
					end
				end
			end
			return aL(aN, aO)
		end
		aM = true
	end

	local aN = nil
	local aO = 0
	local aP = 0
	local aQ = ac.create()
	local aR = {}
	local aS
	pcall(function()
		aS = UserSettings():GetService("UserGameSettings")
	end)

	local function aT()
		local aU = getgenv().Options
		local aV = aU and aU.abaimbind
		if aV and aV.GetState then
			local aW, aX = pcall(aV.GetState, aV)
			if aW then
				return aX == true
			end
		end
		return false
	end

	local function aU()
		local aV = 1
		local aW = 1
		if aS then
			pcall(function()
				aV = aS.MouseSensitivity or 1
				aW = aS:GetCameraYInvertValue() or 1
			end)
		end
		local aX = ak.MouseDeltaSensitivity or 1
		return aV, aX, aW
	end

	local aV = nil
	local function aW(aX, aY)
		LPH_ATTRIBUTES(VM(NONE))
		if not aY or not ag("abaim", false) or ak:GetFocusedTextBox() then
			aQ:reset()
			aV = nil
			return
		end

		local aZ = ag("abfov", true) and (tonumber(ah("abaimfov", 260)) or 260) or nil
		local a_ = ag("abvischeck", true)
		local a0 = (aQ.state ~= "idle") and aQ.armedTargetModel or nil
		local a1 = aH(aY, aZ, a_, aG, a0)
		if not a1 and a0 then
			a1 = aH(aY, aZ, a_, aG, nil)
		end
		aV = a1

		local a2 = aT()
		local a3 = ak:GetMouseDelta()
		if not a2 then
			aQ:reset()
			aQ.humanVel = Vector2.zero
			return
		end

		local a4 = nil
		local a5, a6, a7 = aU()

		if a1 then
			local a8 = a1.pos
			if ag("abpredict", true) then
				a8 = aJ(aY.CFrame.Position, a1, true, ah("abpredscale", 100))
			end
			local a9 = aY.CFrame
			local b = a8 - a9.Position
			if b.Magnitude > 1e-3 and b.Magnitude == b.Magnitude then
				local ba = a9:VectorToObjectSpace(b.Unit)
				local bb = math.atan2(ba.X, -ba.Z)
				local bc = -math.atan2(ba.Y, math.sqrt(ba.X * ba.X + ba.Z * ba.Z))
				local bd = aQ:toCounts(bb, bc, a5, a6, a7)
				local be = math.atan2(2.2, math.max(a1.dist, 2))
				local bf = math.abs(aQ:toCounts(be, 0, a5, a6, a7).X)
				a4 = {
					model = a1.model,
					errCounts = bd,
					radiusCounts = math.clamp(bf, 8, 90),
				}
			end
		end

		aR.mode = ah("abaimmode", "Flick Assist")
		aR.flickThreshold = (tonumber(ah("abflickpct", 45)) or 45) / 100
		aR.tauSec = (tonumber(ah("abtau", 135)) or 135) / 1000
		aR.humanize = (tonumber(ah("abhumanize", 35)) or 35) / 100
		aR.deadzoneCounts = tonumber(ah("abdeadzone", 3)) or 3

		local a8 = aQ:step(aX, a3, a4, aR)
		if not a8 then
			return
		end

		local a9 = ah("aboutput", "Auto")
		local b = ak.MouseBehavior
		local ba = b == Enum.MouseBehavior.LockCenter or b == Enum.MouseBehavior.LockCurrentPosition
		if (a9 == "Mouse" or (a9 == "Auto" and ba)) and mousemoverel then
			local bb, bc = aQ:quantizeCounts(a8)
			if bb ~= 0 or bc ~= 0 then
				mousemoverel(bb, bc)
			end
		elseif a9 ~= "Mouse" then
			local bb, bc = aQ:toRadians(a8, a5, a6, a7)
			local bd = aY.CFrame
			local be = bd.RightVector
			local bf = (CFrame.fromAxisAngle(Vector3.yAxis, -bb) * CFrame.fromAxisAngle(be, -bc)):VectorToWorldSpace(bd.LookVector)
			aY.CFrame = CFrame.lookAt(bd.Position, bd.Position + bf)
		end
	end

	function ad.getABCurvesState()
		return aQ.state
	end

	function ad.getABCurvesInfo()
		return {
			state = aQ.state,
			progress = aQ.lastProgress,
			target = aV and aV.model.Name or nil,
			part = aV and aV.part.Name or nil,
		}
	end

	function ad.getCurrentTarget()
		return aN
	end

	function ad.isHooked()
		return aM
	end

	function ad.step(aX)
		LPH_ATTRIBUTES(VM(NONE))
		local aY = workspace.CurrentCamera
		if not aY then
			aN = nil
			return
		end

		local aZ = ag("throwsilent", false)
		local a_ = ag("silentfov", true) and (tonumber(ah("silentfovsize", 160)) or 160) or nil
		if aZ or ag("snaplines", false) then
			aN = aI(aY, a_, ag("silentvischeck", true))
		else
			aN = nil
		end

		if ag("throwtrigger", false) and aK and aK._CanAttemptThrow and aK.AttemptThrow and not ak:GetFocusedTextBox() then
			local a0 = aj.Character
			if ab.holdingKnife(a0) then
				local a1 = tonumber(ah("throwtriggerfov", 28)) or 28
				local a2 = aI(aY, a1, ag("throwtriggervis", true))
				local a3 = os.clock()
				if a2 and aK:_CanAttemptThrow() then
					if aP == 0 then
						aP = a3
					end
					local a4 = (tonumber(ah("throwtriggerdelay", 40)) or 40) / 1000
					if a3 - aP >= a4 and a3 - aO > 0.2 then
						aO = a3
						aP = 0
						task.spawn(pcall, aK.AttemptThrow, aK)
					end
				else
					aP = 0
				end
			else
				aP = 0
			end
		else
			aP = 0
		end
	end

	function ad.renderStep(aX)
		LPH_ATTRIBUTES(VM(NONE))
		local aY = workspace.CurrentCamera
		aW(aX, aY)
		local aZ = aY and aF(aY)
		if ap then
			local a_ = aY and ag("silentfovdraw", true) and ag("throwsilent", false) and ag("silentfov", true)
			ap.Visible = a_ == true
			if a_ and aZ then
				ap.Position = aZ
				ap.Radius = tonumber(ah("silentfovsize", 160)) or 160
				ap.Thickness = tonumber(ah("silentfovthickness", 1)) or 1
				ap.Color = ah("silentfovcolor", Color3.fromRGB(255, 255, 255))
			end
		end
		if ar then
			local a_ = aY and ag("abdrawfov", true) and ag("abaim", false) and ag("abfov", true)
			ar.Visible = a_ == true
			if a_ and aZ then
				ar.Position = aZ
				ar.Radius = tonumber(ah("abaimfov", 260)) or 260
				ar.Thickness = tonumber(ah("abfovthickness", 1)) or 1
				ar.Color = ah("abfovcolor", Color3.fromRGB(110, 210, 255))
			end
		end
		local a_ = aY and ag("abaim", false)
		local a0 = aQ.state
		local a1 = ah("absnapcolor", Color3.fromRGB(110, 210, 255))
		local a2 = a0 == "finishing" and Color3.fromRGB(80, 255, 140)
			or (a0 == "armed" and Color3.fromRGB(255, 200, 60))
			or a1
		if as then
			local a3 = a_ and ag("absnapline", true) and aV ~= nil and aV.screenPos ~= nil
			as.Visible = a3 == true
			if a3 and aZ then
				as.From = aZ
				as.To = aV.screenPos
				as.Color = a2
				as.Thickness = a0 == "finishing" and 2.5 or (a0 == "armed" and 2 or 1)
				as.Transparency = a0 == "idle" and 0.45 or 0.95
			end
		end
		if at then
			local a3 = a_ and ag("absnapline", true) and aV ~= nil and aV.screenPos ~= nil
			at.Visible = a3 == true
			if a3 then
				at.Position = aV.screenPos
				at.Color = a2
				at.Radius = a0 == "finishing" and 5 or 3
			end
		end
		if au then
			local a3 = a_ and ag("abhud", true) and aZ ~= nil
			au.Visible = a3 == true
			if a3 and aZ then
				local a4 = aV and (aV.model.Name .. " - " .. aV.part.Name) or "No target"
				local a5 = aT() and "" or " [Bind]"
				local a6
				if a0 == "finishing" then
					a6 = "Locked: " .. a4
				elseif a0 == "armed" then
					local a7 = math.min(100, math.floor((aQ.lastProgress or 0) * 100))
					a6 = string.format("Assisting (%d%%): %s", a7, a4)
				else
					a6 = "Target: " .. a4 .. a5
				end
				au.Position = ax(aZ.X, aZ.Y + 26)
				au.Color = a2
				au.Text = a6
			end
		end
		if aq then
			local a3 = aY and ag("snaplines", false) and aN ~= nil and aN.screenPos ~= nil
			aq.Visible = a3 == true
			if a3 and aZ then
				aq.From = aZ
				aq.To = aN.screenPos
				aq.Color = ah("snapcolor", Color3.fromRGB(255, 70, 70))
			end
		end
	end

	function ad.unload()
		aQ:reset()
		aV = nil
		if aM and aK and aL then
			aK._GetThrowDirection = aL
			aM = false
		end
		if ap then
			pcall(ap.Remove, ap)
			ap = nil
		end
		if ar then
			pcall(ar.Remove, ar)
			ar = nil
		end
		if as then
			pcall(as.Remove, as)
			as = nil
		end
		if at then
			pcall(at.Remove, at)
			at = nil
		end
		if au then
			pcall(au.Remove, au)
			au = nil
		end
		if aq then
			pcall(aq.Remove, aq)
			aq = nil
		end
	end
end

return ad
end function a.g()local ab=a.cache.g if not ab then ab={c=aa()}a.cache.g=ab end return ab.c end end do local function aa()
local ab = a.e()

local ac = {}

function ac.build(ad)
	local ae = ad.tv
	local af = ad.ov
	local ag = ad.Tabs
	local ah = ad.LocalPlayer
	local ai = ad.Players

	local aj = ag.Combat:AddLeftGroupbox("Melee")
	aj:AddToggle("meleereach", { Text = "Reach", Default = false })
	aj:AddSlider("meleereachmul", { Text = "Reach scale", Default = 1.8, Min = 1.0, Max = 3.5, Rounding = 1, Suffix = "x" })
	aj:AddToggle("melee360", { Text = "360 targeting", Default = false })
	aj:AddToggle("knifeaura", { Text = "Knife aura", Default = false }):AddKeyPicker("knifeaurabind", {
		Default = "None",
		SyncToggleState = true,
		Mode = "Toggle",
		Text = "Knife Aura",
	})
	aj:AddSlider("knifeauradist", { Text = "Aura range", Default = 9, Min = 4, Max = 18, Rounding = 1, Suffix = " studs" })
	aj:AddToggle("knifeauralos", { Text = "Visible check", Default = true })

	local ak = ag.Combat:AddRightGroupbox("Hitboxes")
	ak:AddToggle("hitboxexpand", { Text = "Head expander", Default = false })
	ak:AddSlider("hitboxsize", { Text = "Hitbox size", Default = 3.5, Min = 1.7, Max = 10, Rounding = 1, Suffix = " studs" })
	ak:AddToggle("hitboxshow", { Text = "Show hitboxes", Default = false })
	ak:AddSlider("hitboxtransp", { Text = "Transparency", Default = 0.65, Min = 0.1, Max = 0.95, Rounding = 2 })
	ak:AddToggle("hitboxdummies", { Text = "Include bots & dummies", Default = true })

	local al = ab.KnifeController
	local am = ab.HitDetectionUtils
	local an = ab.HitboxController
	local ao = ab.KnifeConstantsConfig
	local ap = ab.MeleeLineOfSight

	local aq = am and am.GetTargets
	local ar = false

	local function as(at, au, av)
		LPH_ATTRIBUTES(VM(NONE))
		local aw = at and (at:FindFirstChild("HumanoidRootPart") or at.PrimaryPart)
		if not aw then
			return {}
		end
		local ax = aw.Position
		local ay = ab.collectTargets({
			players = true,
			bots = true,
			dummies = ae("targetdummies", false),
			ignoreTeam = ae("ignoreteam", false),
		})
		local az = {}
		for aA, aB in ipairs(ay) do
			local aC = aB.model
			local aD = aC:FindFirstChild("HumanoidRootPart") or aC.PrimaryPart
			if aD then
				local aE = (aD.Position - ax).Magnitude
				if aE <= au then
					local aF = aC:FindFirstChild("UpperTorso") or aC:FindFirstChild("Torso") or aD
					local aG = aF.Position
					if not av or not ap or ap.HasClearMeleeLine(at, aC, { hitPosition = aG }) then
						az[#az + 1] = {
							model = aC,
							distance = aE,
							isHeadshot = false,
							hitPosition = aG,
						}
					end
				end
			end
		end
		table.sort(az, function(aA, aB)
			return aA.distance < aB.distance
		end)
		return az
	end

	if am and type(aq) == "function" then
		am.GetTargets = function(at, au)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("melee360", false) or ae("knifeaura", false) then
				local av = 5.5
				local aw = ae("meleereach", false) and (tonumber(af("meleereachmul", 1.8)) or 1.8) or 1
				local ax = math.max(
					av * aw,
					ae("knifeaura", false) and (tonumber(af("knifeauradist", 9)) or 9) or 0
				)
				return as(at, ax, ae("knifeauralos", true))
			elseif ae("meleereach", false) then
				local av = tonumber(af("meleereachmul", 1.8)) or 1.8
				return aq(at, (au or 1) * av)
			end
			return aq(at, au)
		end
		ar = true
	end

	
	local at = an and an._EnsureCombatHitboxes
	local au = ao and ao.ShowHitboxes
	local av = false

	local function aw(ax)
		if ae("hitboxexpand", false) then
			local ay = tonumber(af("hitboxsize", 3.5)) or 3.5
			return Vector3.new(ay, math.max(1.5, ay * 0.9), math.max(1.5, ay * 0.9))
		end
		return ax
	end

	local function ax(ay)
		if not ay then
			return
		end
		local az = ae("hitboxshow", false)
		ay.Transparency = az and (tonumber(af("hitboxtransp", 0.65)) or 0.65) or 1
		local aA = ay:FindFirstChild("FakeHeadOutline")
		if aA and aA:IsA("SelectionBox") then
			aA.Visible = az
		end
	end

	if an and type(at) == "function" then
		an._EnsureCombatHitboxes = function(ay, az, aA)
			LPH_ATTRIBUTES(VM(NONE))
			local aB = ae("hitboxexpand", false)
			local aC = ai:GetPlayerFromCharacter(az) ~= nil
			if not aB or (not aC and not ae("hitboxdummies", true)) then
				local aD = at(ay, az, aA)
				ax(az:FindFirstChild("FakeHead"))
				return aD
			end
			local aD = at(ay, az, aw(aA))
			ax(az:FindFirstChild("FakeHead"))
			return aD
		end
		av = true
	end

	local ay = 0
	local az = 0

	function ac.refreshHitboxes()
		if ao and au ~= nil then
			ao.ShowHitboxes = ae("hitboxshow", false) or au
		end
		if an and an.UpdateHitboxes then
			task.spawn(pcall, an.UpdateHitboxes, an)
		end
	end

	function ac.step(aA)
		LPH_ATTRIBUTES(VM(NONE))
		local aB = os.clock()
		if aB - az > 0.25 then
			az = aB
			if ao then
				local aC = ae("hitboxshow", false)
				if aC then
					ao.ShowHitboxes = true
					ao.HeadHitboxTransparency = tonumber(af("hitboxtransp", 0.65)) or 0.65
				elseif au ~= nil then
					ao.ShowHitboxes = au
				end
			end
			if an and an.UpdateHitboxes and (ae("hitboxexpand", false) or ae("hitboxshow", false)) then
				task.spawn(pcall, an.UpdateHitboxes, an)
			end
		end

		if ae("knifeaura", false) and al and al.AttemptKnife then
			local aC = ah.Character
			if ab.isAlive(aC) and ab.holdingKnife(aC) then
				local aD = aB >= (al.nextKnifeTime or 0) and aB >= (al.throwStabDebounceUntil or 0)
				if aD and aB - ay >= 0.08 then
					local aE = tonumber(af("knifeauradist", 9)) or 9
					local aF = as(aC, aE, ae("knifeauralos", true))
					if #aF > 0 then
						ay = aB
						task.spawn(pcall, al.AttemptKnife, al)
					end
				end
			end
		end
	end

	function ac.isHooked()
		return ar, av
	end

	function ac.unload()
		if ar and am and aq then
			am.GetTargets = aq
			ar = false
		end
		if av and an and at then
			an._EnsureCombatHitboxes = at
			av = false
		end
		if ao and au ~= nil then
			ao.ShowHitboxes = au
		end
		if an and an.UpdateHitboxes then
			task.spawn(pcall, an.UpdateHitboxes, an)
		end
	end
end

return ac
end function a.h()local ab=a.cache.h if not ab then ab={c=aa()}a.cache.h=ab end return ab.c end end do local function aa()
local ab = a.e()

local ac = {}

local ad = {
	"Spawn Safe",
	"Invisible",
	"Bot",
	"Session Time",
}

local ae = { "UIBlur" }

function ac.build(af)
	local ag = af.tv
	local ah = af.ov
	local ai = af.Tabs
	local aj = af.LocalPlayer
	local ak = af.Lighting
	local al = af.ESP
	local am

	if al and al.Load then
		pcall(function()
			al:Load({
				Enabled = false,
				Players = false,
				LocalPlayer = false,
			})
			am = al:GetConfig()
		end)
	end

	local an = ai.ESP:AddLeftGroupbox("Main")
	an:AddToggle("ESPMaster", { Text = "Enabled", Default = false })
	an:AddToggle("ESPBots", { Text = "Bots", Default = true })
	an:AddToggle("ESPDummies", { Text = "Dummies", Default = false })
	an:AddToggle("ESPIgnoreTeam", { Text = "Ignore team", Default = false })
	an:AddSlider("ESPMaxDistance", { Text = "Max distance", Default = 0, Min = 0, Max = 1500, Rounding = 0, Suffix = " studs" })

	local ao = ai.ESP:AddLeftGroupbox("Boxes")
	ao:AddToggle("ESPBoxes", { Text = "Boxes", Default = true })
	ao:AddDropdown("ESPBoxType", { Text = "Box type", Values = { "Normal", "Corner" }, Default = 1, Multi = false })
	ao:AddLabel("Box color"):AddColorPicker("ESPBoxColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Box color" })
	ao:AddSlider("ESPBoxThickness", { Text = "Box thickness", Default = 1, Min = 1, Max = 6, Rounding = 0 })
	ao:AddToggle("ESPBoxOutline", { Text = "Box outline", Default = true })
	ao:AddLabel("Outline color"):AddColorPicker("ESPBoxOutlineColor", { Default = Color3.fromRGB(0, 0, 0), Title = "Outline color" })
	ao:AddToggle("ESPBoxFill", { Text = "Box fill", Default = false })
	ao:AddLabel("Fill color"):AddColorPicker("ESPBoxFillColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Fill color" })
	ao:AddSlider("ESPBoxFillTransparency", { Text = "Fill transparency", Default = 0.9, Min = 0, Max = 1, Rounding = 2 })

	local ap = ai.ESP:AddLeftGroupbox("Chams")
	ap:AddToggle("ESPChams", { Text = "Chams", Default = false })
	ap:AddDropdown("ESPChamsType", { Text = "Chams type", Values = { "Highlight", "Adornment", "MeshChams" }, Default = 1, Multi = false })
	ap:AddLabel("Fill color"):AddColorPicker("ESPChamsFill", { Default = Color3.fromRGB(59, 144, 204), Title = "Cham fill" })
	ap:AddSlider("ESPChamsFillT", { Text = "Fill transparency", Default = 0.6, Min = 0, Max = 1, Rounding = 2 })
	ap:AddLabel("Outline color"):AddColorPicker("ESPChamsOutline", { Default = Color3.fromRGB(255, 255, 255), Title = "Cham outline" })
	ap:AddSlider("ESPChamsOutlineT", { Text = "Outline transparency", Default = 0, Min = 0, Max = 1, Rounding = 2 })
	ap:AddToggle("ESPChamsVisible", { Text = "Visible check", Default = false })

	local aq = ai.ESP:AddRightGroupbox("Names & Info")
	aq:AddToggle("ESPNames", { Text = "Names", Default = true })
	aq:AddLabel("Name color"):AddColorPicker("ESPNameColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Name color" })
	aq:AddSlider("ESPTextSize", { Text = "Text size", Default = 12, Min = 6, Max = 28, Rounding = 0 })
	aq:AddToggle("ESPTextOutline", { Text = "Text outline", Default = true })
	aq:AddToggle("ESPDistance", { Text = "Distance", Default = false })
	aq:AddLabel("Distance color"):AddColorPicker("ESPDistanceColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Distance color" })
	aq:AddToggle("ESPWeapon", { Text = "Knife skin", Default = false })
	aq:AddToggle("ESPHealth", { Text = "Health bar", Default = true })
	aq:AddToggle("ESPSkeleton", { Text = "Skeleton", Default = false })
	aq:AddLabel("Skeleton color"):AddColorPicker("ESPSkeletonColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Skeleton color" })

	local ar = ai.ESP:AddRightGroupbox("Flags")
	ar:AddToggle("ESPFlags", { Text = "Flags", Default = false })
	ar:AddDropdown("ESPFlagList", {
		Text = "Shown flags",
		Values = ad,
		Default = { "Spawn Safe", "Invisible", "Bot" },
		Multi = true,
	})
	ar:AddDropdown("ESPFlagSide", { Text = "Side", Values = { "Right", "Left" }, Default = 1, Multi = false })
	ar:AddLabel("Info color"):AddColorPicker("ESPFlagColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Info flags" })
	ar:AddLabel("Safe color"):AddColorPicker("ESPFlagSafe", { Default = Color3.fromRGB(90, 255, 120), Title = "Safe / protected" })

	local as = ai.ESP:AddRightGroupbox("Arrows")
	as:AddToggle("ESPArrows", { Text = "Off-screen arrows", Default = false })
	as:AddLabel("Arrow color"):AddColorPicker("ESPArrowColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Arrow color" })
	as:AddSlider("ESPArrowSize", { Text = "Arrow size", Default = 14, Min = 8, Max = 40, Rounding = 0 })

	local at = ai.Visuals:AddLeftGroupbox("World")
	at:AddToggle("fullbright", { Text = "Fullbright", Default = false })
	at:AddToggle("noshake", { Text = "No camera shake", Default = false })
	at:AddToggle("nofovoverride", { Text = "Custom FOV", Default = false })
	at:AddSlider("customfov", { Text = "FOV", Default = 95, Min = 65, Max = 120, Rounding = 0 })
	at:AddToggle("nosprintfov", { Text = "Disable zoom FOV", Default = false })
	at:AddToggle("unlockthirdperson", { Text = "Unlock third person", Default = false })

	local function au(av, aw)
		LPH_ATTRIBUTES(VM(NONE))
		local ax = ah("ESPFlagList", {})
		local ay = {}
		local az = ah("ESPFlagColor", Color3.fromRGB(255, 255, 255))
		local aA = ah("ESPFlagSafe", Color3.fromRGB(90, 255, 120))
		if ax["Spawn Safe"] and ab.isSpawnProtected(av) then
			ay[#ay + 1] = { text = "Protected", color = aA }
		end
		if ax.Invisible and av:GetAttribute("DuelCharacterInvisible") == true then
			ay[#ay + 1] = { text = "Invis", color = aA }
		end
		if ax.Bot and av:GetAttribute("CombatTargetKind") == "Bot" then
			ay[#ay + 1] = { text = "Bot", color = az }
		end
		if ax["Session Time"] and aw then
			local aB, aC = ab.sessionTime(aw)
			ay[#ay + 1] = { text = (aC and ">" or "") .. ab.formatTime(aB), color = az }
		end
		return ay
	end

	local av = ak.Ambient
	local aw = ak.OutdoorAmbient
	local ax = ak.Brightness
	local ay = false

	local az = ab.MovementConfig
	local aA = az and az.BASE_FOV
	local aB = az and az.SPRINT_FOV_INCREASE
	local aC = az and az.SLIDE_FOV_INCREASE
	local aD = ab.CameraShakeController
	local aE = aD and aD.isEnabled

	function ac.applyESP()
		if not am then
			return
		end
		local aF = ag("ESPMaster", false)
		am.Enabled = aF
		am.Players = aF
		am.LocalPlayer = false
		am.MaxDistance = tonumber(ah("ESPMaxDistance", 0)) or 0
		am.FlagProvider = ag("ESPFlags", false) and au or nil

		local aG = ag("ESPIgnoreTeam", false)
		am.Filter = function(aH, aI)
			if not aI or aI == aj then
				return false
			end
			return ab.isMatchEnemyPlayer(aI, aG)
		end

		local aH = {}
		if aF and ag("ESPDummies", false) then
			local aI = workspace:FindFirstChild("TrainingArea") and workspace.TrainingArea:FindFirstChild("Dummies")
			if aI then
				aH.Dummies = {
					Path = "Workspace.TrainingArea.Dummies",
					Multiple = true,
					Names = { "Dummy" },
					BlockNames = { aj.Name },
				}
			end
		end
		if aF and ag("ESPBots", true) then
			local aI = workspace:FindFirstChild("Arenas")
			if aI then
				local aJ = {}
				for aK, aL in ipairs(ab.getActiveMatchBotModels()) do
					aJ[aL.Name] = true
				end
				if next(aJ) then
					local aK = {}
					for aL in pairs(aJ) do
						aK[#aK + 1] = aL
					end
					aH.Bots = {
						Path = "Workspace.Arenas",
						Multiple = true,
						Recursive = true,
						Names = aK,
						BlockNames = { aj.Name, "_RagdollVisualProxy" },
					}
				end
			end
		end
		am.Directories = aH

		am.Boxes = ag("ESPBoxes", true)
		am.BoxType = ah("ESPBoxType", "Normal")
		am.BoxColor = ah("ESPBoxColor", Color3.fromRGB(255, 255, 255))
		am.BoxThickness = tonumber(ah("ESPBoxThickness", 1)) or 1
		am.Outlines.Style = ag("ESPBoxOutline", true) and "Full" or "None"
		am.Outlines.Color = ah("ESPBoxOutlineColor", Color3.fromRGB(0, 0, 0))
		am.BoxFill.Enabled = ag("ESPBoxFill", false)
		am.BoxFill.Color = ah("ESPBoxFillColor", Color3.fromRGB(255, 255, 255))
		am.BoxFill.Transparency = tonumber(ah("ESPBoxFillTransparency", 0.9)) or 0.9

		am.Chams.Enabled = ag("ESPChams", false)
		am.Chams.Type = ah("ESPChamsType", "Highlight")
		local aI = ah("ESPChamsFill", Color3.fromRGB(59, 144, 204))
		local aJ = tonumber(ah("ESPChamsFillT", 0.6)) or 0.6
		local aK = ah("ESPChamsOutline", Color3.fromRGB(255, 255, 255))
		local aL = tonumber(ah("ESPChamsOutlineT", 0)) or 0
		local aM = ag("ESPChamsVisible", false)
		am.Chams.Highlight.FillColor = aI
		am.Chams.Highlight.FillTransparency = aJ
		am.Chams.Highlight.OutlineColor = aK
		am.Chams.Highlight.OutlineTransparency = aL
		am.Chams.Highlight.VisibleCheck = aM
		am.Chams.MeshChams.FillColor = aI
		am.Chams.MeshChams.FillTransparency = aJ
		am.Chams.MeshChams.OutlineColor = aK
		am.Chams.MeshChams.OutlineTransparency = aL
		am.Chams.MeshChams.VisibleCheck = aM
		am.Chams.Adornment.Color = aI
		am.Chams.Adornment.Transparency = aJ
		am.Chams.Adornment.VisibleCheck = aM

		am.Names = ag("ESPNames", true)
		am.TextColor = ah("ESPNameColor", Color3.fromRGB(255, 255, 255))
		am.TextSize = tonumber(ah("ESPTextSize", 12)) or 12
		am.TextOutline = ag("ESPTextOutline", true)
		am.Distance.Enabled = ag("ESPDistance", false)
		am.Distance.Color = ah("ESPDistanceColor", Color3.fromRGB(255, 255, 255))
		am.Weapon.Enabled = ag("ESPWeapon", false)
		am.Weapon.UseToolFallback = true
		am.HealthBar.Enabled = ag("ESPHealth", true)
		am.HealthBar.ShowText = true
		am.Skeleton.Enabled = ag("ESPSkeleton", false)
		am.Skeleton.Color = ah("ESPSkeletonColor", Color3.fromRGB(255, 255, 255))
		am.Flags.Enabled = ag("ESPFlags", false)
		am.Flags.Position = ah("ESPFlagSide", "Right")
		am.OffScreenArrows.Enabled = ag("ESPArrows", false)
		am.OffScreenArrows.Color = ah("ESPArrowColor", Color3.fromRGB(255, 255, 255))
		am.OffScreenArrows.Size = tonumber(ah("ESPArrowSize", 14)) or 14
	end

	local aF = getgenv().Toggles
	local aG = getgenv().Options
	if aF then
		for aH, aI in aF do
			if string.sub(aH, 1, 3) == "ESP" and aI.OnChanged then
				aI:OnChanged(ac.applyESP)
			end
		end
	end
	if aG then
		for aH, aI in aG do
			if string.sub(aH, 1, 3) == "ESP" and aI.OnChanged then
				aI:OnChanged(ac.applyESP)
			end
		end
	end

	local aH = 0
	function ac.step(aI)
		LPH_ATTRIBUTES(VM(NONE))
		local aJ = os.clock()
		if aJ - aH >= 0.4 then
			aH = aJ
			ac.applyESP()

			if aD then
				if ag("noshake", false) then
					aD.isEnabled = false
				elseif aE ~= nil then
					aD.isEnabled = aE
				end
			end

			if az then
				if ag("nofovoverride", false) then
					az.BASE_FOV = tonumber(ah("customfov", 95)) or 95
				elseif aA ~= nil then
					az.BASE_FOV = aA
				end
				if ag("nosprintfov", false) then
					az.SPRINT_FOV_INCREASE = 0
					az.SLIDE_FOV_INCREASE = 0
				else
					if aB ~= nil then
						az.SPRINT_FOV_INCREASE = aB
					end
					if aC ~= nil then
						az.SLIDE_FOV_INCREASE = aC
					end
				end
			end

			if ag("unlockthirdperson", false) and aj then
				aj.CameraMaxZoomDistance = 20
				aj.CameraMinZoomDistance = 0.5
			end

			local aK = ag("fullbright", false)
			if aK then
				if not ay then
					av = ak.Ambient
					aw = ak.OutdoorAmbient
					ax = ak.Brightness
				end
				ak.Ambient = Color3.fromRGB(190, 190, 190)
				ak.OutdoorAmbient = Color3.fromRGB(190, 190, 190)
				ak.Brightness = 2.5
				ay = true
			elseif ay then
				ak.Ambient = av
				ak.OutdoorAmbient = aw
				ak.Brightness = ax
				ay = false
			end
		end
	end

	function ac.unload()
		if ay then
			ak.Ambient = av
			ak.OutdoorAmbient = aw
			ak.Brightness = ax
			ay = false
		end
		if aD and aE ~= nil then
			aD.isEnabled = aE
		end
		if az then
			if aA ~= nil then
				az.BASE_FOV = aA
			end
			if aB ~= nil then
				az.SPRINT_FOV_INCREASE = aB
			end
			if aC ~= nil then
				az.SLIDE_FOV_INCREASE = aC
			end
		end
	end
end

return ac
end function a.i()local ab=a.cache.i if not ab then ab={c=aa()}a.cache.i=ab end return ab.c end end do local function aa()
local ab = a.e()
local ac = a.a()

local ad = {}

function ad.build(ae)
	local af = ae.tv
	local ag = ae.ov
	local ah = ae.Tabs

	local ai = ah.Misc:AddLeftGroupbox("Movement")
	ai:AddToggle("speedmod", { Text = "Speed", Default = false })
	ai:AddSlider("walkspeed", { Text = "Walk speed", Default = 22, Min = 16, Max = 50, Rounding = 0 })
	ai:AddSlider("sprintspeed", { Text = "Sprint speed", Default = 34, Min = 26, Max = 65, Rounding = 0 })
	ai:AddToggle("jumpmod", { Text = "Jump height", Default = false })
	ai:AddSlider("jumpheight", { Text = "Height", Default = 8, Min = 4, Max = 20, Rounding = 1 })
	ai:AddToggle("slideboostmod", { Text = "Slide boost", Default = false })
	ai:AddSlider("slideboostval", { Text = "Boost speed", Default = 32, Min = 20, Max = 70, Rounding = 0 })
	ai:AddToggle("longslide", { Text = "Low slide friction", Default = false })

	local aj = ah.Misc:AddRightGroupbox("General")
	aj:AddToggle("autorespawnffa", { Text = "Auto respawn", Default = false })
	aj:AddToggle("alwaysautosprint", { Text = "Auto sprint", Default = false })
	aj:AddToggle("alwaysautoload", {
		Text = "Auto-load on join",
		Default = ac.isAlwaysAutoload(),
	}):OnChanged(function(ak)
		ac.setAlwaysAutoload(ak == true)
	end)
	aj:AddButton({
		Text = "Rejoin",
		Func = function()
			if ae.notify then
				ae.notify("Rejoining...")
			end
			ac.rejoinWithBypass()
		end,
	})

	local ak = ab.MovementConfig
	local al = ak and ak.BASE_WALK_SPEED
	local am = ak and ak.SPRINT_SPEED
	local an = ak and ak.MAX_MOMENTUM_SPEED
	local ao = ak and ak.BASE_JUMP_HEIGHT
	local ap = ak and ak.SLIDE_START_BOOST
	local aq = ak and ak.SLIDE_FLAT_DECELERATION
	local ar = ak and ak.SLIDE_START_BOOST_COOLDOWN

	local as = ab.MovementController
	local at = ab.MatchController
	local au = 0
	local av = 0

	function ad.apply()
		if ak then
			if af("speedmod", false) then
				local aw = tonumber(ag("walkspeed", 22)) or 22
				local ax = tonumber(ag("sprintspeed", 34)) or 34
				ak.BASE_WALK_SPEED = aw
				ak.SPRINT_SPEED = ax
				ak.MAX_MOMENTUM_SPEED = math.max(ax + 2, an or 28)
			else
				if al ~= nil then
					ak.BASE_WALK_SPEED = al
				end
				if am ~= nil then
					ak.SPRINT_SPEED = am
				end
				if an ~= nil then
					ak.MAX_MOMENTUM_SPEED = an
				end
			end

			if af("jumpmod", false) then
				ak.BASE_JUMP_HEIGHT = tonumber(ag("jumpheight", 8)) or 8
			elseif ao ~= nil then
				ak.BASE_JUMP_HEIGHT = ao
			end

			if af("slideboostmod", false) then
				ak.SLIDE_START_BOOST = tonumber(ag("slideboostval", 32)) or 32
				ak.SLIDE_START_BOOST_COOLDOWN = 0.2
			else
				if ap ~= nil then
					ak.SLIDE_START_BOOST = ap
				end
				if ar ~= nil then
					ak.SLIDE_START_BOOST_COOLDOWN = ar
				end
			end

			if af("longslide", false) then
				ak.SLIDE_FLAT_DECELERATION = 8
			elseif aq ~= nil then
				ak.SLIDE_FLAT_DECELERATION = aq
			end
		end

		if as and af("alwaysautosprint", false) then
			as.autoSprintSettingEnabled = true
		end
	end

	function ad.step(aw)
		LPH_ATTRIBUTES(VM(NONE))
		local ax = os.clock()
		if ax - av >= 0.25 then
			av = ax
			ad.apply()
		end

		if af("autorespawnffa", false) and at and at.FfaPresentation and ax - au > 0.35 then
			local ay = at.FfaPresentation
			if ay.GetDeathContext and ay.RequestRespawn then
				local az, aA = ay:GetDeathContext()
				if az and aA and workspace:GetServerTimeNow() >= (aA.readyAt or 0) then
					au = ax
					task.spawn(pcall, ay.RequestRespawn, ay)
				end
			end
		end
	end

	function ad.unload()
		if ak then
			if al ~= nil then
				ak.BASE_WALK_SPEED = al
			end
			if am ~= nil then
				ak.SPRINT_SPEED = am
			end
			if an ~= nil then
				ak.MAX_MOMENTUM_SPEED = an
			end
			if ao ~= nil then
				ak.BASE_JUMP_HEIGHT = ao
			end
			if ap ~= nil then
				ak.SLIDE_START_BOOST = ap
			end
			if aq ~= nil then
				ak.SLIDE_FLAT_DECELERATION = aq
			end
			if ar ~= nil then
				ak.SLIDE_START_BOOST_COOLDOWN = ar
			end
		end
	end
end

return ad
end function a.j()local ab=a.cache.j if not ab then ab={c=aa()}a.cache.j=ab end return ab.c end end end
if not LPH_OBFUSCATED then
	LPH_ATTRIBUTES = function(...) end
	OPTIMIZE = function(...)
		return ...
	end
	ERROR_HANDLING = function(...)
		return ...
	end
	ENCRYPT = function(...)
		return ...
	end
	PRESET = function(...)
		return ...
	end
	VM = function(...)
		return ...
	end
	FAST = "FAST"
	NONE = "NONE"
	NO_UPVALUES = "NO_UPVALUES"
	LPH_ENCSTR = function(aa)
		return aa
	end
	LPH_ENCNUM = function(aa)
		return aa
	end
	LPH_ENCBUF = function(aa)
		return aa
	end
	LPH_CRASH = function() end
	LPH_STACKALLOC = function(aa)
		return table.create(aa)
	end
	LPH_PRECHECK = function(...) end
	LPH_REWRITE = function(aa)
		return aa
	end
	LPH_LINE = 0
end

local aa = getgenv()
if aa.VaultKnifeDuels_Unload then
	pcall(aa.VaultKnifeDuels_Unload)
end

local ab = a.a()
if game.PlaceId == ab.PLACE_ID and not _G.__kd_skip_rejoin and not ab.isBypassClean() then
	ab.rejoinWithBypass()
	return
end

local ac = game:GetService("Players")
local ad = game:GetService("RunService")
local ae = game:GetService("UserInputService")
local af = game:GetService("Lighting")
local ag = game:GetService("ReplicatedStorage")
local ah = game:GetService("HttpService")
local ai = ac.LocalPlayer

local aj, ak, al = loadstring(game:HttpGet("https://raw.githubusercontent.com/ttokennxyz/vaultcc/refs/heads/main/uilib.lua"))()

local am, an = pcall(function()
	return a.b()
end)
if not am or type(an) ~= "table" then
	an = nil
end

local ao = a.c()

local ap = a.d().create({
	title = "Knife Duels - vault.cc",
	folder = "VaultCC/KnifeDuels",
	tabs = { "Combat", "ESP", "Visuals", "Misc", "Settings" },
	keybind = "menubind",
	ignore = { "menubind" },
	afterLoad = function(ap)
		if ap.visuals and ap.visuals.applyESP then
			ap.visuals.applyESP()
		end
		if ap.combat and ap.combat.refreshHitboxes then
			ap.combat.refreshHitboxes()
		end
		if ap.misc and ap.misc.apply then
			ap.misc.apply()
		end
	end,
})

local aq = a.e()
local ar = a.g()
local as = a.h()
local at = a.i()
local au = a.j()

local av = {
	Players = ac,
	RunService = ad,
	UserInputService = ae,
	Lighting = af,
	ReplicatedStorage = ag,
	LocalPlayer = ai,
	Camera = workspace.CurrentCamera,
	HttpService = ah,
	ESP = an,
	Library = aj,
	ThemeManager = ak,
	SaveManager = al,
	tv = ao.tv,
	ov = ao.ov,
	util = aq,
	aim = ar,
	combat = as,
	visuals = at,
	misc = au,
	notify = function(av, aw)
		if aj and aj.Notify then
			pcall(aj.Notify, aj, av, aw and 4 or 3)
		end
	end,
}

aq.start()
ap.build(av)
ar.build(av)
as.build(av)
at.build(av)
au.build(av)
ap.finish(av)

if av.visuals and av.visuals.applyESP then
	av.visuals.applyESP()
end

local aw = false
local ax
local function ay()
	if aw then
		return
	end
	aw = true
	aa.VaultKnifeDuels_Unload = nil
	aa.VaultKnifeDuels_Debug = nil
	if ax then
		ax:Disconnect()
		ax = nil
	end
	pcall(function()
		ad:UnbindFromRenderStep("vault_kd")
	end)
	for az, aA in { "aim", "combat", "visuals", "misc" } do
		local aB = av[aA]
		if aB and aB.unload then
			pcall(aB.unload)
		end
	end
	aq.stop()
	if an and an.Unload then
		pcall(function()
			an:Unload()
		end)
	end
end

ax = ad.Heartbeat:Connect(function(az)
	LPH_ATTRIBUTES(VM(NONE))
	av.Camera = workspace.CurrentCamera
	aq.track()
	if av.aim and av.aim.step then
		av.aim.step(az)
	end
	if av.combat and av.combat.step then
		av.combat.step(az)
	end
	if av.visuals and av.visuals.step then
		av.visuals.step(az)
	end
	if av.misc and av.misc.step then
		av.misc.step(az)
	end
end)

ad:BindToRenderStep("vault_kd", Enum.RenderPriority.Last.Value + 1, function(az)
	LPH_ATTRIBUTES(VM(NONE))
	if av.aim and av.aim.renderStep then
		av.aim.renderStep(az)
	end
end)

aj:OnUnload(ay)
aa.VaultKnifeDuels_Debug = { ctx = av, util = aq }
aa.VaultKnifeDuels_Unload = function()
	pcall(function()
		aj:Unload()
	end)
	ay()
end
if aj and aj.KeybindFrame then
	aj.KeybindFrame.Visible = ao.tv("ShowKeybindList", true)
end
aj:Notify("Knife Duels loaded.")
