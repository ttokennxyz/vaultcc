local a={cache={}}do do local function b()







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

    if p and p.Parent then
        p:Destroy()
        p = nil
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
    if P == "Head" then
        local Q = O:GetAttribute("HN")
        local R = (type(Q) == "string" and Q ~= "" and O:FindFirstChild(Q)) or O:FindFirstChild("Head")
        if R then return R.Position end
    end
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
                                               U, V, W)
    LPH_ATTRIBUTES(VM(NONE))
    local X = {}
    local function Y(Z)
        local _ = X[Z]
        if _ ~= nil then return _ end
        local am = Z:split(".")
        local an = U
        local ao = C

        local ap = true
        for aq, ar in ipairs(am) do
            if type(an) == "table" and an[ar] ~= nil then
                an = an[ar]
            else
                ap = false
                break
            end
        end

        if ap then
            X[Z] = an
            return an
        end

        local aq = ao
        for ar, as in ipairs(am) do
            aq = aq[as]
        end
        X[Z] = aq
        return aq
    end

    local am = tick()
    local an = not ak and ai:FindFirstChild("Humanoid") or nil

    
    local ao = Y("MaxDistance")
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
    local aq = Y("Chams.Enabled")
    if aq and not ap then
        local ar = Y("Chams.Type")
        if ar == "Highlight" and (ai:IsA("Model") or ai:IsA("BasePart")) then
            
            if ad.MeshShell then
                ad.MeshShell:Destroy()
                ad.MeshShell = nil
                ad.MeshHighlight = nil
            end
            if not ad.Highlight then
                ad.Highlight = Instance.new("Highlight")
            end
            local as = ad.Highlight
            as.Parent = o
            as.Adornee = ai
            as.FillColor = Y("Chams.Highlight.FillColor")
            as.FillTransparency = Y("Chams.Highlight.FillTransparency")
            as.OutlineColor = Y("Chams.Highlight.OutlineColor")
            as.OutlineTransparency = Y("Chams.Highlight.OutlineTransparency")
            as.DepthMode = Y("Chams.Highlight.VisibleCheck") and Enum.HighlightDepthMode.Occluded or
                Enum.HighlightDepthMode.AlwaysOnTop
            as.Enabled = true

            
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

            local as = ai:IsA("Model") and ai:GetChildren() or { ai }
            local Z = 0

            local _ = Y("Chams.Adornment.VisibleCheck")
            local at = Y("VisibilityCheckRate") or 0.1
            local au = am
            local av = ad.LastVisCheck or 0
            local aw = (au - av) > at

            if _ and aw then
                ad.LastVisCheck = au
                local ax = { l }
                if i.Character then table.insert(ax, i.Character) end
                if ai:IsA("Model") then
                    for ay, az in ipairs(ai:GetDescendants()) do table.insert(ax, az) end
                else
                    table.insert(ax, ai)
                end

                local ay = ai:IsA("Model") and
                    (ai.PrimaryPart or ai:FindFirstChild("HumanoidRootPart") or ai:FindFirstChildWhichIsA("BasePart")) or
                    ai
                if ay and ay:IsA("BasePart") then
                    local az = j:GetPartsObscuringTarget({ ay.Position }, ax)
                    ad.CachedModelVisible = (#az == 0)
                end
            end

            local ax = Y("Chams.Adornment.Color")
            local ay = Y("Chams.Adornment.VisibleColor")
            local az = (_ and ad.CachedModelVisible) and ay or ax

            for aA, aB in ipairs(as) do
                if aB:IsA("BasePart") and aB.Name ~= "HumanoidRootPart" then
                    Z = Z + 1
                    local aC = ad.Adornments[Z]
                    if not aC then
                        aC = Instance.new("BoxHandleAdornment")
                        aC.Name = "Cham"
                        aC.Parent = o
                        ad.Adornments[Z] = aC
                    end

                    aC.Adornee = aB
                    aC.Size = aB.Size
                    aC.Color3 = az
                    aC.Transparency = Y("Chams.Adornment.Transparency")
                    aC.AlwaysOnTop = Y("Chams.Adornment.AlwaysOnTop")
                    aC.ZIndex = 10
                    aC.Visible = true
                end
            end
            
            for aA = Z + 1, #ad.Adornments do
                ad.Adornments[aA].Visible = false
            end
        elseif ar == "MeshChams" then
            if ad.MeshShell then
                ad.MeshShell:Destroy()
                ad.MeshShell = nil
                ad.MeshHighlight = nil
            end
            if not ad.Highlight then
                ad.Highlight = Instance.new("Highlight")
            end
            local as = ad.Highlight
            as.Parent = o
            as.Adornee = ai
            as.FillColor = Y("Chams.Highlight.FillColor")
            as.FillTransparency = Y("Chams.Highlight.FillTransparency")
            as.OutlineColor = Y("Chams.Highlight.OutlineColor")
            as.OutlineTransparency = Y("Chams.Highlight.OutlineTransparency")
            as.DepthMode = Y("Chams.Highlight.VisibleCheck") and Enum.HighlightDepthMode.Occluded or
                Enum.HighlightDepthMode.AlwaysOnTop
            as.Enabled = true
            if ad.Adornments then
                for at, au in pairs(ad.Adornments) do au.Visible = false end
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

    
    if ad.ArrowInner and Y("OffScreenArrows.Enabled") and ai:IsA("Model") then
        local as = ai.PrimaryPart or ai:FindFirstChild("HumanoidRootPart") or ai:FindFirstChildWhichIsA("BasePart")
        if as then
            local at = j:WorldToViewportPoint(as.Position)
            local au = j.ViewportSize
            local av, aw = au.X / 2, au.Y / 2
            local ax = at.Z > 0 and at.X >= 0 and at.X <= au.X and at.Y >= 0 and at.Y <= au.Y
            if not ax then
                local ay = Y("OffScreenArrows.OrbitRadius")
                local az, aA, aB
                if Y("OffScreenArrows.ArrowMode") == "Compass" then
                    
                    local aC = i.Character and (
                        i.Character:FindFirstChild("HumanoidRootPart") or
                        i.Character:FindFirstChild("Torso") or
                        i.Character:FindFirstChildWhichIsA("BasePart")
                    )
                    local Z = aC and aC.Position or j.CFrame.Position
                    local _ = (Vector3.new(as.Position.X, 0, as.Position.Z) - Vector3.new(Z.X, 0, Z.Z)).Unit
                    local aD = aC and aC.CFrame:VectorToObjectSpace(_) or _
                    az, aA = aD.X, aD.Z
                    aB = math.deg(math.atan2(aD.Z, aD.X)) + 90
                else
                    
                    local aC = (as.Position - j.CFrame.Position).Unit
                    local aD = j.CFrame:VectorToObjectSpace(aC)
                    az, aA = aD.X, -aD.Y
                    aB = math.deg(math.atan2(-aD.Y, aD.X)) + 90
                end
                local aC = math.sqrt(az * az + aA * aA)
                if aC > 0.001 then
                    az, aA = az / aC, aA / aC
                else
                    az, aA = 0, -1
                end
                local aD, Z = av + az * ay, aw + aA * ay
                local _ = Y("OffScreenArrows.Size")
                local aE = Y("OffScreenArrows.Color")

                if Y("OffScreenArrows.Outline") then
                    ad.ArrowOutline.TextSize = _ + 2
                    ad.ArrowOutline.TextColor3 = Y("OffScreenArrows.OutlineColor")
                    ad.ArrowOutline.Position = UDim2.new(0, aD - _ - 2, 0, Z - _ - 2)
                    ad.ArrowOutline.Rotation = aB
                    ad.ArrowOutline.Visible = true
                else
                    ad.ArrowOutline.Visible = false
                end

                local aF = I[Y("OffScreenArrows.Font")] or Enum.Font.SourceSans
                ad.ArrowInner.Text = "▲"
                ad.ArrowInner.Font = aF
                ad.ArrowInner.TextSize = _
                ad.ArrowInner.TextColor3 = aE
                ad.ArrowInner.Position = UDim2.new(0, aD - _, 0, Z - _)
                ad.ArrowInner.Size = UDim2.new(0, _ * 2, 0, _ * 2)
                ad.ArrowInner.Rotation = aB
                ad.ArrowInner.Visible = true

                
                local aG = Z + _ + 4

                if Y("OffScreenArrows.Names.Enabled") and ag and ag ~= "" then
                    local aH = Y("OffScreenArrows.Names.Font")
                    local aI = Y("OffScreenArrows.Names.TextSize")
                    local aJ = I[aH] or Enum.Font.Code
                    local aK = K.Loaded[aH]
                    local aL = Y("OffScreenArrows.Names.Side")
                    local aM = Y("OffScreenArrows.Names.Gap") or 4
                    local aN = Y("OffScreenArrows.Names.Color")
                    local aO = Y("OffScreenArrows.Names.Outline")
                    local aP = Y("OffScreenArrows.Names.OutlineColor")
                    ad.ArrowName.Font = aJ
                    if aK then ad.ArrowName.FontFace = aK end
                    ad.ArrowName.TextSize = aI
                    ad.ArrowName.TextColor3 = aN
                    ad.ArrowName.Text = ag
                    if aL == "Top" then
                        ad.ArrowName.Position = UDim2.new(0, aD - 75, 0, Z - _ - aM - aI)
                    elseif aL == "Left" then
                        ad.ArrowName.Position = UDim2.new(0, aD - _ - aM - 150, 0, Z - 6)
                    elseif aL == "Right" then
                        ad.ArrowName.Position = UDim2.new(0, aD + _ + aM, 0, Z - 6)
                    else
                        ad.ArrowName.Position = UDim2.new(0, aD - 75, 0, aG)
                        aG = aG + aI + 1
                    end
                    ar(ad.ArrowName, aO and "Full" or "None", aP or Color3.fromRGB(0, 0, 0))
                    ad.ArrowName.Visible = true
                else
                    ad.ArrowName.Visible = false
                end

                if Y("OffScreenArrows.Distance.Enabled") then
                    local aH = Y("OffScreenArrows.Distance.Font")
                    local aI = Y("OffScreenArrows.Distance.TextSize")
                    local aJ = I[aH] or Enum.Font.Code
                    local aK = K.Loaded[aH]
                    local aL = Y("OffScreenArrows.Distance.Side")
                    local aM = Y("OffScreenArrows.Distance.Gap") or 2
                    local aN = Y("OffScreenArrows.Distance.Color")
                    local aO = Y("OffScreenArrows.Distance.Outline")
                    local aP = Y("OffScreenArrows.Distance.OutlineColor")
                    local aQ = Y("Distance.Unit")
                    local aR
                    if aQ == "Meters" then
                        aR = math.floor(ah / Y("Distance.StudsPerMeter"))
                    else
                        aR = math.floor(ah)
                    end
                    ad.ArrowDist.Font = aJ
                    if aK then ad.ArrowDist.FontFace = aK end
                    ad.ArrowDist.TextSize = aI
                    ad.ArrowDist.TextColor3 = aN
                    ad.ArrowDist.Text = aR .. Y("Distance.Ending")
                    if aL == "Top" then
                        ad.ArrowDist.Position = UDim2.new(0, aD - 75, 0, Z - _ - aM - aI)
                    elseif aL == "Left" then
                        ad.ArrowDist.Position = UDim2.new(0, aD - _ - aM - 150, 0, Z - 6)
                    elseif aL == "Right" then
                        ad.ArrowDist.Position = UDim2.new(0, aD + _ + aM, 0, Z - 6)
                    else
                        ad.ArrowDist.Position = UDim2.new(0, aD - 75, 0, aG)
                    end
                    ar(ad.ArrowDist, aO and "Full" or "None", aP or Color3.fromRGB(0, 0, 0))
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
    if Y("Names") then
        ad.Text.Text = ag
    end

    local as = Y("TextOutlineStyle")
    
    if Y("TextOutline") == false then as = "None" end
    local at = Y("TextOutlineColor") or Y("Outlines.Color")

    local au = Y("BoxThickness")
    local av = Y("Outlines.Thickness")
    local aw = Y("TextSize")
    local ax = Y("TextColor")
    local ay = Y("Font")
    local az = I[ay] or Enum.Font.Code
    local aA = K.Loaded[ay]
    local aB = Y("BoxColor")
    
    ad.Text.TextSize = aw
    ad.Text.TextColor3 = ax
    ad.Text.Font = az
    if aA then
        ad.Text.FontFace = aA
    end
    ar(ad.Text, as, at)

    do
        local aC = Y("Distance.Font")
        local aD = I[aC] or Enum.Font.Code
        ad.DistanceText.TextSize = Y("Distance.TextSize") or aw
        ad.DistanceText.TextColor3 = Y("Distance.Color")
        ad.DistanceText.Font = aD
        if K.Loaded[aC] then
            ad.DistanceText.FontFace = K.Loaded[aC]
        end
        ar(ad.DistanceText, Y("Distance.OutlineStyle") or as, at)
    end

    do
        local aC = Y("Weapon.Font")
        local aD = I[aC] or Enum.Font.Code
        ad.WeaponText.TextSize = Y("Weapon.TextSize") or aw
        ad.WeaponText.TextColor3 = Y("Weapon.Color")
        ad.WeaponText.Font = aD
        if K.Loaded[aC] then
            ad.WeaponText.FontFace = K.Loaded[aC]
        end
        ar(ad.WeaponText, Y("Weapon.OutlineStyle") or as, at)
    end

    local aC, aD = math.floor(ae.X), math.floor(ae.Y)
    local aE, aF = math.floor(af.X), math.floor(af.Y)
    local aG, aH = math.floor(aC - aE / 2), math.floor(aD - aF / 2)

    
    local aI, aJ, aK = 100, 100, 1
    local aL = Y("HealthBar.Source")
    local aM = ai:GetAttribute("HP")
    local aN = ai:GetAttribute("MaxHP")
    if type(aM) == "number" then
        aI = aM
        aJ = type(aN) == "number" and math.max(1, aN) or (an and math.max(1, an.MaxHealth) or 100)
        aK = math.clamp(aI / aJ, 0, 1)
    elseif aL and aL ~= "Humanoid" then
        aI, aJ = ac(ai, an, aL, Y("HealthBar.Part"))
        aK = math.clamp(aI / (aJ > 0 and aJ or 1), 0, 1)
    elseif an then
        aI = an.Health
        aJ = an.MaxHealth
        aK = math.clamp(aI / math.max(1, aJ), 0, 1)
    end

    
    local aO = 0
    local aP = 0
    local aQ = 0
    local aR = 0
    if Y("HealthBar.Enabled") and ai:IsA("Model") and an then
        local Z = Y("HealthBar.Position")
        local _ = Y("HealthBar.Width") + 2 + Y("HealthBar.SideGap")
        local aS = Y("Flags.Position") == "Right"
        local aT = (Y("HealthBar.ShowText") and aI < aJ) and 20 or 0

        if Z == "Top" then
            aO = _
        elseif Z == "Bottom" then
            aP = _
        elseif Z == "Left" then
            aQ = _ + aT
        elseif Z == "Right" then
            aR = _ + aT
        end
    end

    if aj then
        for aS = 1, 4 do
            ad.Lines[aS].Visible = false
            ad.Outlines[aS].Visible = false
        end
        ad.HealthBarOutline.Visible = false
        ad.HealthText.Visible = false
        ad.WeaponText.Visible = false
        for aS, aT in ipairs(ad.FlagLabels) do aT.Visible = false end

        local aS = Y("Distance.Unit")
        local aT = ah
        if aS == "Meters" then
            aT = math.floor(ah / Y("Distance.StudsPerMeter"))
        else
            aT = math.floor(ah)
        end

        ad.Text.Text = ag .. " " .. aT .. Y("Distance.Ending")
        ad.Text.Position = UDim2.new(0, aC - 50, 0, aD - (aw / 2))
        ad.Text.Visible = Y("Names")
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

    local aS = Y("Boxes")
    local aT = Y("BoxType") or "Normal"
    local Z = aT == "Corner"

    local _ = Y("Outlines.Style")
    local aU = Y("Outlines.Color")
    local aV = Y("Outlines.Thickness")
    
    if Y("Outlines.Enabled") == false then _ = "None" end
    local aW = 0
    local aX = _ ~= "None"

    if Z then
        local aY = math.max(math.floor(aE * 0.25), au * 3)
        local aZ = math.max(math.floor(aF * 0.25), au * 3)

        local a_ = {
            { aG,                        aH,                         aY, au },
            { aG,                        aH,                         au,           aZ },
            { aG + aE - aY + au, aH,                         aY, au },
            { aG + aE,                   aH,                         au,           aZ },
            { aG,                        aH + aF,                    aY, au },
            { aG,                        aH + aF - aZ + au, au,           aZ },
            { aG + aE - aY + au, aH + aF,                    aY, au },
            { aG + aE,                   aH + aF - aZ + au, au,           aZ },
        }

        for a0 = 1, 8 do
            local a1 = a_[a0]
            ad.CornerLines[a0].Position = UDim2.new(0, a1[1], 0, a1[2])
            ad.CornerLines[a0].Size = UDim2.new(0, a1[3], 0, a1[4])
        end
    end

    for aY = 1, 4 do
        ad.Lines[aY].Visible = aS and not Z
        ad.Outlines[aY].Visible = aS and aX and not Z

        ad.Outlines[aY].Position = UDim2.new(0, -aV, 0, -aV)
        ad.Outlines[aY].Size = UDim2.new(1, aV * 2, 1, aV * 2)
        ad.Outlines[aY].BackgroundTransparency = aW
        ad.Lines[aY].BackgroundColor3 = aB
        ad.Outlines[aY].BackgroundColor3 = aU
    end

    for aY = 1, 8 do
        ad.CornerLines[aY].Visible = aS and Z
        ad.CornerOutlines[aY].Visible = aS and aX and Z

        ad.CornerOutlines[aY].Position = UDim2.new(0, -aV, 0, -aV)
        ad.CornerOutlines[aY].Size = UDim2.new(1, aV * 2, 1, aV * 2)
        ad.CornerOutlines[aY].BackgroundTransparency = aW
        ad.CornerLines[aY].BackgroundColor3 = aB
        ad.CornerOutlines[aY].BackgroundColor3 = aU
    end

    
    local aY = ad.BoxFill
    local aZ = ad.BoxFillGradient
    if Y("BoxFill.Enabled") and aS then
        aY.Visible = true
        aY.Position = UDim2.new(0, aG, 0, aH)
        aY.Size = UDim2.new(0, aE, 0, aF)
        aY.BackgroundTransparency = Y("BoxFill.Transparency")

        if Y("BoxFill.Gradient.Enabled") then
            aZ.Enabled = true
            local a_ = Y("BoxFill.Gradient.Color1")
            local a0 = Y("BoxFill.Gradient.Color2")
            local a1 = Y("BoxFill.Gradient.Color3")
            aZ.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, a_),
                ColorSequenceKeypoint.new(0.5, a0),
                ColorSequenceKeypoint.new(1, a1)
            })

            local a2 = Y("BoxFill.Gradient.Rotation")
            if Y("BoxFill.Gradient.Animated") then
                local a3 = Y("BoxFill.Gradient.Speed")
                local a4 = Y("BoxFill.Gradient.Direction") == "Left" and -1 or 1
                a2 = (a2 + (am * a3 * a4)) % 360
            end
            aZ.Rotation = a2
            aY.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        else
            aZ.Enabled = false
            aY.BackgroundColor3 = Y("BoxFill.Color")
        end
    else
        aY.Visible = false
    end

    local a_ = aH - aw - (Y("TextGap") or 0) - aO
    local a0 = W or (ai:IsA("Model") and e:GetPlayerFromCharacter(ai) or nil)
    local a1 = {}
    local a2 = {}

    if Y("TeamIndicator.Enabled") and a0 and a0.Team then
        local a3 = Y("TeamIndicator.UseTeamColor") and a0.TeamColor.Color or
        Y("TeamIndicator.Color")
        local a4 = a0.Team.Name
        local a5 = Y("TeamIndicator.Compact") and G(a4) or a4
        local a6 = string.format('<font color="%s">[%s]</font>', H(a3), a5)
        if Y("TeamIndicator.Position") == "Left" then
            table.insert(a1, a6)
        else
            table.insert(a2, a6)
        end
    end

    local a3 = false
    if a0 and Y("FriendlyIndicator.Enabled") then
        if Y("FriendlyIndicator.CheckTeam") and i.Team ~= nil and a0.Team == i.Team then
            a3 = true
        end
        if not a3 and Y("FriendlyIndicator.CheckFriends") then
            local a4, a5 = pcall(function()
                return i:IsFriendsWith(a0.UserId)
            end)
            if a4 and a5 then
                a3 = true
            end
        end
    end

    if a3 then
        local a4 = string.format('<font color="%s">%s</font>', H(Y("FriendlyIndicator.Color")),
            Y("FriendlyIndicator.Text"))
        if Y("FriendlyIndicator.Position") == "Left" then
            table.insert(a1, a4)
        else
            table.insert(a2, a4)
        end
    end

    local a4 = ag
    if #a1 > 0 then
        a4 = table.concat(a1, " ") .. " " .. a4
    end
    if #a2 > 0 then
        a4 = a4 .. " " .. table.concat(a2, " ")
    end

    if Y("Names") then
        ad.Text.Text = a4
        ad.Text.Position = UDim2.new(0, aC - 50, 0, a_)
        ad.Text.Visible = true
    else
        ad.Text.Visible = false
    end

    local a5 = Y("Distance.Gap") or 0
    local a6 = aH + aF + a5 + aP
    if Y("Distance.Enabled") then
        ad.DistanceText.Visible = true
        ad.DistanceText.Position = UDim2.new(0, aC - 50, 0, a6)

        local a7 = Y("Distance.Unit")
        local a8 = ah
        if a7 == "Meters" then
            a8 = math.floor(ah / Y("Distance.StudsPerMeter"))
        else
            a8 = math.floor(ah)
        end
        ad.DistanceText.Text = a8 .. Y("Distance.Ending")
        a6 = a6 + (Y("Distance.TextSize") or aw) + (Y("Weapon.Gap") or 0)
    else
        ad.DistanceText.Visible = false
    end

    
    if Y("Weapon.Enabled") then
        local a7 = nil

        local a8 = ai:GetAttribute("Weapon3P")
        if type(a8) == "string" and a8 ~= "" then
            a7 = a8
        end

        
        if (not a7 or a7 == "" or a7 == "nil") and Y("Weapon.UseToolFallback") then
            local a9 = ai:FindFirstChildWhichIsA("Tool")
            if a9 then a7 = a9.Name end
        end

        
        if not a7 or a7 == "" or a7 == "nil" then
            a7 = "None"
        end

        ad.WeaponText.Visible = true
        ad.WeaponText.Text = a7
        ad.WeaponText.Position = UDim2.new(0, aC - 50, 0, a6)
    else
        ad.WeaponText.Visible = false
    end

    
    if Y("HealthBar.Enabled") and ai:IsA("Model") and an then
        
        local a7 = Y("HealthBar.Position")
        local a8 = (a7 == "Top" or a7 == "Bottom")
        local a9 = Y("HealthBar.Width")
        local ba = Y("HealthBar.SideGap")
        local bb = Y("HealthBar.TextFollowBar")

        local bc = Y("HealthBar.Outline.Style")
        
        if Y("HealthBar.Outline.Enabled") == false then bc = "None" end
        ad.HealthBarOutline.Visible = bc ~= "None"
        ad.HealthBarOutline.BackgroundTransparency = 0
        ad.HealthBarOutline.BackgroundColor3 = Y("HealthBar.Outline.Color")
        local bd

        if a8 then
            bd = math.floor((aE + 1) * aK)
            ad.HealthBarOutline.Size = UDim2.new(0, aE + 3, 0, a9 + 2)

            if a7 == "Top" then
                ad.HealthBarOutline.Position = UDim2.new(0, aG - 1, 0,
                    aH - av - ba - a9 - 1)
            else 
                ad.HealthBarOutline.Position = UDim2.new(0, aG - 1, 0, aH + aF + av + ba)
            end

            ad.HealthBarContainer.Size = UDim2.new(0, bd, 0, a9)
            ad.HealthBarContainer.Position = UDim2.new(0, 1, 0, 1)

            ad.HealthBar.Size = UDim2.new(0, aE + 1, 0, a9)
            ad.HealthBar.Position = UDim2.new(0, 0, 0, 0)
        else 
            local be = math.floor((aF + 1) * aK)
            ad.HealthBarOutline.Size = UDim2.new(0, a9 + 2, 0, aF + 3)

            if a7 == "Left" then
                ad.HealthBarOutline.Position = UDim2.new(0,
                    aG - av - ba - a9 - 1, 0, aH - 1)
            else 
                ad.HealthBarOutline.Position = UDim2.new(0, aG + aE + av + ba, 0, aH - 1)
            end

            ad.HealthBarContainer.Size = UDim2.new(0, a9, 0, be)
            ad.HealthBarContainer.Position = UDim2.new(0, 1, 0, (aF + 1) - be + 1)

            ad.HealthBar.Size = UDim2.new(0, a9, 0, aF + 1)
            ad.HealthBar.Position = UDim2.new(0, 0, 0, -(aF + 1 - be))
        end

        
        local be = Y("HealthBar.Gradient.Enabled")
        local bf = Y("HealthBar.ShowText")
        if Y("HealthBar.HideWhenFullHP") and aI >= aJ then
            bf = false
        end
        local bg = bf and Y("HealthBar.FollowGradientColorText")
        local bh = Color3.fromHSV(aK * 0.3, 1, 1)

        if be and not a8 then
            ad.HealthGradient.Rotation = 90
            ad.HealthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

            if bg then
                if aK > 0.5 then
                    local bi = (1 - aK) * 2
                    bh = Y("HealthBar.Gradient.Color1"):Lerp(Y("HealthBar.Gradient.Color2"), bi)
                else
                    local bi = (0.5 - aK) * 2
                    bh = Y("HealthBar.Gradient.Color2"):Lerp(Y("HealthBar.Gradient.Color3"), bi)
                end
            end
        else
            ad.HealthBar.BackgroundColor3 = bh
        end

        if bf then
            ad.HealthText.Visible = true
            ad.HealthText.Text = math.floor(aI)
            ad.HealthText.TextSize = Y("HealthBar.TextSize")
            local bi = Y("HealthBar.Font")
            local bj = I[bi] or Enum.Font.Code
            ad.HealthText.Font = bj
            if K.Loaded[bi] then
                ad.HealthText.FontFace = K.Loaded[bi]
            end
            ad.HealthText.TextColor3 = bg and bh or Y("TextColor")
            ar(ad.HealthText, bc, at)

            if a8 then
                bd = math.floor((aE + 1) * aK)
                local bk = aG + bd - 1
                local bl = ad.HealthBarOutline.Position.Y.Offset

                ad.HealthText.TextXAlignment = Enum.TextXAlignment.Center
                ad.HealthText.Size = UDim2.new(0, 0, 0, 0)

                if bb then
                    ad.HealthText.Position = UDim2.new(0, bk, 0, bl + (a9 / 2) + 1)
                else
                    ad.HealthText.Position = UDim2.new(0, aG + aE, 0, bl + (a9 / 2) + 1)
                end
            else
                local bk = math.floor((aF + 1) * aK)
                local bl = ad.HealthBarOutline.Position.X.Offset
                local bm = aH + (aF + 1) - bk

                ad.HealthText.TextXAlignment = a7 == "Left" and Enum.TextXAlignment.Right or
                    Enum.TextXAlignment.Left
                ad.HealthText.Size = UDim2.new(0, 0, 0, 0)

                local bn = a7 == "Left" and (bl - 2) or (bl + a9 + 4)
                local bo = bb and bm or aH
                ad.HealthText.Position = UDim2.new(0, bn, 0, bo)
            end
        else
            ad.HealthText.Visible = false
        end
    else
        ad.HealthBarOutline.Visible = false
        ad.HealthText.Visible = false
    end

    
    for a7, a8 in ipairs(ad.FlagLabels) do a8.Visible = false end
    if Y("Flags.Enabled") and ai:IsA("Model") and not al and an then
            local a7 = an:GetState()
            local a8 = an.MoveDirection.Magnitude > 0
            local a9 = (a7 == Enum.HumanoidStateType.Jumping or a7 == Enum.HumanoidStateType.FallingDown or a7 == Enum.HumanoidStateType.Freefall)
            local ba = a7 == Enum.HumanoidStateType.Swimming
            local bb = Y("Flags.Options.Moving")
            local bc = Y("Flags.Options.Jumping")
            local bd = Y("Flags.Options.Swimming")
            local be = Y("Flags.Options.Idle")
            local bf = Y("Flags.Colors.Moving")
            local bg = Y("Flags.Colors.Jumping")
            local bh = Y("Flags.Colors.Swimming")
            local bi = Y("Flags.Colors.Idle")
            local bj = Y("Flags.Font")
            local bk = Y("Flags.TextSize")
            local bl = Y("Flags.TextGap")
            local bm = Y("Flags.Gap") or 2
            local bn = Y("Flags.SideGap")
            local bo = Y("Flags.Position")
            local bp = {}

            if a8 and a9 and bb and bc then
                table.insert(bp, { text = "Moving & Jumping", color = bf })
            elseif a9 and bc then
                table.insert(bp, { text = "Jumping", color = bg })
            elseif a8 and bb then
                table.insert(bp, { text = "Moving", color = bf })
            elseif ba and bd then
                table.insert(bp, { text = "Swimming", color = bh })
            elseif be then
                table.insert(bp, { text = "Idle", color = bi })
            end

            local bq = C.FlagProvider
            if bq then
                local br, bs = pcall(bq, ai, e:GetPlayerFromCharacter(ai))
                if br and type(bs) == "table" then
                    for bt, bu in ipairs(bs) do
                        if #bp >= #ad.FlagLabels then break end
                        bp[#bp + 1] = bu
                    end
                end
            end

            local br = bo == "Right"
            local bs = br and (aG + aE + bn + aR) or
                (aG - 100 - bn - aQ)
            local bt = aH - bm

            if bj == "Smallest Pixel-7" then
                bt = bt - 3
            end

            local bu = I[bj] or Enum.Font.Code
            local bv = K.Loaded[bj]
            local bw = Y("Flags.OutlineStyle") or as

            for bx, by in ipairs(bp) do
                local bz = ad.FlagLabels[bx]
                if bz then
                    bz.Visible = true
                    bz.Text = by.text
                    bz.TextColor3 = by.color
                    bz.Font = bu
                    if bv then
                        bz.FontFace = bv
                    end
                    bz.TextSize = bk
                    bz.TextXAlignment = br and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
                    bz.Position = UDim2.new(0, bs, 0,
                        bt + (bx - 1) * (bk + bl))
                    ar(bz, bw, at)
                end
        end
    end

    
    if Y("Skeleton.Enabled") and ai:IsA("Model") then
        local a7 = Y("Skeleton.Outline")
        local a8 = Y("Skeleton.Color")
        local a9 = Y("Skeleton.OutlineColor")

        local ba = {}
        for bb, bc in ipairs(M) do
            for bd, be in ipairs(bc) do
                if ba[be] == nil then
                    local bf = N(ai, be)
                    local bg, bh = bf and k(j, bf)
                    ba[be] = (bf and bh) and Vector2.new(bg.X, bg.Y) or false
                end
            end
        end

        for bb, bc in ipairs(M) do
            local bd = ba[bc[1] ]
            local be = ba[bc[2] ]

            if bd and be then
                if a7 then
                    B(ad.BoneOutlines[bb], bd, be, 3, a9)
                else
                    ad.BoneOutlines[bb].Visible = false
                end

                B(ad.Bones[bb], bd, be, 1, a8)
            else
                ad.Bones[bb].Visible = false
                ad.BoneOutlines[bb].Visible = false
            end
        end
    else
        if ad.Bones then
            for a7, a8 in ipairs(ad.Bones) do a8.Visible = false end
            for a7, a8 in ipairs(ad.BoneOutlines) do a8.Visible = false end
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

    if type(C.CollectTargets) == "function" then
        pcall(C.CollectTargets, ai)
    end

    for aj, ak in pairs(ai) do
        if not R[aj] then
            R[aj] = {
                espObj = aa(ak.name),
                name = ak.name,
                owner = ak.owner,
                Cheap = ak.Cheap,
                NonHuman = ak.NonHuman,
                NoStatus = ak.NoStatus,
                Config = ak.Config
            }
        else
            R[aj].name = ak.name
            R[aj].owner = ak.owner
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
                ap.NoStatus, ap.Config, as, ap.owner)
        else
            ad(ap.espObj, nil, nil, ap.name, 0, ao, ap.Cheap, ap.NonHuman, ap.NoStatus, ap
                .Config, false, ap.owner)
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
end function a.a()local aa=a.cache.a if not aa then aa={c=b()}a.cache.a=aa end return aa.c end end do local function aa()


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
end function a.b()local ab=a.cache.b if not ab then ab={c=aa()}a.cache.b=ab end return ab.c end end do local function aa()
local function ab(ac)
	return clonefunction and clonefunction(ac) or ac
end

local function ac(ad)
	return ad
end


local ad = {}

local function ae(af, ag)
	if type(af) ~= "function" or not hookfunction then
		return nil
	end
	local ah = hookfunction(af, ag)
	ad[#ad + 1] = { target = af, original = ah }
	return ah
end

local function af()
	for ag = #ad, 1, -1 do
		local ah = ad[ag]
		pcall(function()
			if restorefunction then
				restorefunction(ah.target)
			else
				hookfunction(ah.target, ah.original)
			end
		end)
		ad[ag] = nil
	end
end

local function ag(ah, ai)
	local aj
	if filtergc then
		local ak = filtergc("function", { Name = ah, IgnoreExecutor = true }, false)
		if type(ak) == "table" then
			for al, am in ak do
				if type(am) == "function" then
					local an = debug.info(am, "s")
					if not ai or (an and string.find(an, ai, 1, true)) then
						return am
					end
				end
			end
		elseif type(ak) == "function" then
			return ak
		end
	end
	for ak, al in getgc(false) do
		if type(al) == "function" and islclosure(al) and not (isexecutorclosure and isexecutorclosure(al)) and debug.info(al, "n") == ah then
			local am = debug.info(al, "s")
			if not ai or (am and string.find(am, ai, 1, true)) then
				aj = al
				break
			end
		end
	end
	return aj
end


local function ah(ai)
	local aj = {}
	local ak = 0
	for al in ai do
		ak += 1
	end
	for al, am in getgc(false) do
		if ak == 0 then
			break
		end
		if type(am) == "function" and islclosure(am) then
			local an = debug.info(am, "n")
			local ao = an and ai[an]
			if ao and not aj[an] and not (isexecutorclosure and isexecutorclosure(am)) then
				local ap = debug.info(am, "s")
				if ap and string.find(ap, ao, 1, true) then
					aj[an] = am
					ak -= 1
				end
			end
		end
	end
	return aj
end

return {
	cloneOriginal = ab,
	wrap = ac,
	hook = ae,
	restoreAll = af,
	findGcFunction = ag,
	findGcFunctions = ah,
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
local ad = ab.LocalPlayer

local ae = {}

local function af(ag)
	if not ag then
		return nil
	end
	local ah, ai = pcall(require, ag)
	return ah and ai or nil
end

local ag = ac:FindFirstChild("Combat")
local ah = ac:FindFirstChild("FirstPerson")
local ai = ac:FindFirstChild("Lobby")

ae.Combat = ag
ae.FirstPerson = ah
ae.Rules = af(ag and ag:FindFirstChild("Rules"))
ae.Bullet = af(ag and ag:FindFirstChild("Bullet"))
ae.BodyIndex = af(ag and ag:FindFirstChild("BodyIndex"))
ae.CrosshairView = af(ah and ah:FindFirstChild("CrosshairView"))
ae.LookInput = af(ah and ah:FindFirstChild("LookInput"))
ae.BodyViewR6 = af(ah and ah:FindFirstChild("BodyViewR6"))
ae.ViewR6 = af(ah and ah:FindFirstChild("ViewR6"))
ae.WalkView = af(ah and ah:FindFirstChild("WalkView"))
ae.SprintView = af(ah and ah:FindFirstChild("SprintView"))
ae.Loadout = af(ai and ai:FindFirstChild("Loadout"))
ae.SightMount = af(ac:FindFirstChild("SightMount"))

ae.FireRemote = ag and ag:FindFirstChild("AY2vn2ESa4")
ae.GunFxRemote = ag and ag:FindFirstChild("Xjsfx8xZe4")
ae.FogNoiseRemote = ag and ag:FindFirstChild("FogNoise")
ae.FogShotRemote = ag and ag:FindFirstChild("FogShot")

local aj = setmetatable({}, { __mode = "k" })
local ak = setmetatable({}, { __mode = "k" })
local al = os.clock()
local am = nil

function ae.start()
	for an, ao in ipairs(ab:GetPlayers()) do
		if ao ~= ad and not aj[ao] then
			aj[ao] = al
			ak[ao] = true
		end
	end
	if not am then
		am = ab.PlayerAdded:Connect(function(an)
			if an ~= ad and not aj[an] then
				aj[an] = os.clock()
				ak[an] = false
			end
		end)
	end
end

function ae.stop()
	if am then
		am:Disconnect()
		am = nil
	end
end

function ae.track()
	for an, ao in ipairs(ab:GetPlayers()) do
		if ao ~= ad and not aj[ao] then
			aj[ao] = os.clock()
			ak[ao] = false
		end
	end
end

function ae.sessionTime(an)
	local ao = aj[an]
	if not ao then
		return 0, false
	end
	return math.max(0, os.clock() - ao), ak[an] == true
end

function ae.formatTime(an)
	an = math.floor(an)
	local ao = math.floor(an / 60)
	local ap = an % 60
	return string.format("%d:%02d", ao, ap)
end

function ae.inMatch()
	return ad:GetAttribute("LobbyState") == "Match"
end

function ae.getHead(an)
	if not an then
		return nil
	end
	if ae.Rules and ae.Rules.Head then
		local ao, ap = pcall(ae.Rules.Head, an)
		if ao and typeof(ap) == "Instance" then
			return ap
		end
	end
	local ao = an:GetAttribute("HN")
	if type(ao) == "string" and ao ~= "" then
		local ap = an:FindFirstChild(ao)
		if ap then
			return ap
		end
	end
	return an:FindFirstChild("Head")
end

function ae.getOwner(an)
	if not an then
		return nil
	end
	local ao = ab:GetPlayerFromCharacter(an)
	if ao then
		return ao
	end
	if ae.BodyIndex and ae.BodyIndex.ownerOf then
		local ap, aq = pcall(ae.BodyIndex.ownerOf, an)
		if ap and typeof(aq) == "Instance" then
			return aq
		end
	end
	local ap = ae.BodyIndex and ae.BodyIndex.idOf and ae.BodyIndex.idOf(an)
	if type(ap) == "number" and ap > 0 then
		return ab:GetPlayerByUserId(ap)
	end
	return nil
end

function ae.isEnemy(an, ao, ap)
	if ao == ad or (ad.Character and an == ad.Character) then
		return false
	end
	if ap then
		return true
	end
	local aq = ad:GetAttribute("TeamId")
	if aq == nil then
		return true
	end
	local ar = (typeof(ao) == "Instance" and ao:GetAttribute("TeamId")) or an:GetAttribute("TeamId")
	if ar == nil then
		return true
	end
	return ar ~= aq
end

function ae.isAlive(an)
	if not an or not an.Parent then
		return false
	end
	if an:GetAttribute("Dead") == true then
		return false
	end
	local ao = an:FindFirstChildOfClass("Humanoid")
	return ao ~= nil and ao.Health > 0
end

function ae.isSpawnProtected(an)
	if not an then
		return false
	end
	if an:GetAttribute("InSpawn") == true or an:GetAttribute("Protected") == true then
		return true
	end
	if an:FindFirstChild("SpawnShieldGlow") ~= nil then
		return true
	end
	local ao = an:FindFirstChildOfClass("Humanoid")
	return ao ~= nil and ao:GetAttribute("Protected") == true
end

function ae.getHP(an)
	local ao = an and an:FindFirstChildOfClass("Humanoid")
	if ao then
		return ao.Health, ao.MaxHealth
	end
	return 0, 100
end

function ae.getBodyFolder()
	if ae.BodyIndex and ae.BodyIndex.folder then
		local an, ao = pcall(ae.BodyIndex.folder)
		if an and typeof(ao) == "Instance" and ao.Parent then
			return ao
		end
	end
	return nil
end

function ae.collectTargets(an)
	LPH_ATTRIBUTES(VM(NONE))
	local ao = an.players ~= false
	local ap = an.dummies == true
	local aq = an.ignoreTeam == true

	local ar = {}
	local as = {}
	local at = {}

	
	local au = ae.getBodyFolder()
	if ao and au then
		for av, aw in ipairs(au:GetChildren()) do
			if aw:IsA("Model") and not as[aw] and ae.isAlive(aw) then
				local ax = ae.BodyIndex and ae.BodyIndex.idOf and ae.BodyIndex.idOf(aw)
				local ay = ae.getOwner(aw)
				if ay ~= ad and (ax or ay) and ae.isEnemy(aw, ay, aq) then
					as[aw] = true
					if ay then
						at[ay] = true
					end
					ar[#ar + 1] = {
						model = aw,
						player = ay,
						bodyId = ax,
						isFogBody = true,
						kind = "Player",
					}
				end
			end
		end
	end

	
	if ao then
		for av, aw in ipairs(ab:GetPlayers()) do
			if aw ~= ad and not at[aw] then
				local ax = aw.Character
				if ax and not as[ax] and ax:IsDescendantOf(workspace) and ae.isAlive(ax) then
					if ae.isEnemy(ax, aw, aq) then
						as[ax] = true
						at[aw] = true
						ar[#ar + 1] = {
							model = ax,
							player = aw,
							bodyId = nil,
							isFogBody = false,
							kind = "Player",
						}
					end
				end
			end
		end
	end

	
	if ap then
		local av = workspace:FindFirstChild("Dummies")
		if av then
			for aw, ax in ipairs(av:GetChildren()) do
				if ax:IsA("Model") and not as[ax] and ae.isAlive(ax) and ae.isEnemy(ax, nil, aq) then
					as[ax] = true
					ar[#ar + 1] = {
						model = ax,
						player = nil,
						bodyId = nil,
						isFogBody = false,
						kind = "Dummy",
					}
				end
			end
		end
	end

	return ar
end

function ae.currentWeaponName()
	local an = ad:GetAttribute("HudAmmo")
	if type(an) == "string" and an ~= "" then
		local ao = string.match(an, "^([^:]+):")
		if ao and ao ~= "" then
			return ao
		end
	end
	local ao = ad.Character
	local ap = ao and ao:GetAttribute("Weapon3P")
	if type(ap) == "string" and ap ~= "" then
		return ap
	end
	return nil
end

function ae.currentWeaponStats()
	local an = ae.currentWeaponName()
	if not an or not ae.Rules or not ae.Rules.Weapons then
		return nil, an
	end
	return ae.Rules.Weapons[an], an
end

local an = setmetatable({}, { __mode = "k" })

function ae.velocity(ao, ap)
	local aq = ap and (ap:FindFirstChild("HumanoidRootPart") or ap:FindFirstChild("Torso") or ap.PrimaryPart)
	if not aq then
		return Vector3.zero
	end
	local ar = aq.AssemblyLinearVelocity
	local as = os.clock()
	local at = an[ao]
	local au = aq.Position
	if at then
		local av = as - at.t
		if av > 0.005 and av < 0.25 then
			local aw = (au - at.p) / av
			if ar.Magnitude < 0.5 and aw.Magnitude > 0.5 and aw.Magnitude < 80 then
				ar = aw
			end
		end
	end
	an[ao] = { p = au, t = as }
	return ar
end

return ae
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

	function aj:toCounts(ak, al, am, an)
		am = math.max(1e-5, am or ae)
		an = an or am
		return Vector2.new(ak / am, al / an)
	end

	function aj:toRadians(ak, al, am)
		al = math.max(1e-5, al or ae)
		am = am or al
		return ak.X * al, ak.Y * am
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
local ab = debug.profilebegin or function() end
local ac = debug.profileend or function() end

local function ad(ae, af, ag)
	return function(...)
		ab(ae)
		if ag == 2 then
			local ah, ai = af(...)
			ac()
			return ah, ai
		end
		local ah = af(...)
		ac()
		return ah
	end
end

return {
	begin = ab,
	stop = ac,
	wrap = ad,
}
end function a.g()local ab=a.cache.g if not ab then ab={c=aa()}a.cache.g=ab end return ab.c end end do local function aa()
local ab = workspace.Raycast
local ac = a.g()

local ad = {
	Vector3.new(1, 0, 0),
	Vector3.new(-1, 0, 0),
	Vector3.new(0, 0, 1),
	Vector3.new(0, 0, -1),
	Vector3.new(0, 1, 0),
	Vector3.new(0, -1, 0),
}
local ae = {
	Vector3.new(0.5, 0, 0),
	Vector3.new(-0.5, 0, 0),
	Vector3.new(0, 0, 0.5),
	Vector3.new(0, 0, -0.5),
	Vector3.new(0, 0.5, 0),
	Vector3.new(0, -0.5, 0),
}
local af = {
	Vector3.new(0.5, 0, 0.5),
	Vector3.new(0.5, 0, -0.5),
	Vector3.new(-0.5, 0, 0.5),
	Vector3.new(-0.5, 0, -0.5),
	Vector3.new(0.5, 0.5, 0),
	Vector3.new(0.5, -0.5, 0),
	Vector3.new(-0.5, 0.5, 0),
	Vector3.new(-0.5, -0.5, 0),
	Vector3.new(0, 0.5, 0.5),
	Vector3.new(0, -0.5, 0.5),
	Vector3.new(0, 0.5, -0.5),
	Vector3.new(0, -0.5, -0.5),
}

local function ag(...)
	local ah = {}
	for ai = 1, select("#", ...) do
		local aj = select(ai, ...)
		for ak = 1, #aj do
			ah[#ah + 1] = aj[ak]
		end
	end
	return ah
end

local ah = {
	Low = ad,
	Medium = ag(ae, ad),
	High = ag(ae, af, ad),
}

local ai = RaycastParams.new()
ai.FilterType = Enum.RaycastFilterType.Exclude
ai.IgnoreWater = true

local function aj(ak, al, am, an, ao, ap, aq)
	LPH_ATTRIBUTES(VM(NONE))
	if typeof(ak) ~= "Vector3" or typeof(al) ~= "Vector3" then
		return nil
	end
	if ao(ak, al) then
		return ak
	end
	am = tonumber(am) or 0
	if am <= 0 then
		return nil
	end
	aq = tonumber(aq)
	local ar = ah[an] or ah.High
	ai.FilterDescendantsInstances = ap or {}
	for as = 1, #ar do
		local at = ar[as] * am
		if aq and math.abs(at.Y) > aq then
			at = Vector3.new(at.X, math.sign(at.Y) * aq, at.Z)
		end
		local au = ak + at
		if not ab(workspace, ak, au - ak, ai) and ao(au, al) then
			return au
		end
	end
	return nil
end

return {
	solve = ac.wrap("manip.solve", aj, 1),
}
end function a.h()local ab=a.cache.h if not ab then ab={c=aa()}a.cache.h=ab end return ab.c end end do local function aa()
local ab = a.e()
local ac = a.f()
local ad = a.h()

local ae = {}

local af = { "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart" }
local ag = { "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "Left Arm", "Right Arm" }
local ah = { "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg", "Left Leg", "Right Leg" }

local ai = {
	{ "Head" }, 
	{ "UpperTorso", "Torso" },
	{ "RightUpperArm", "Right Arm" },
	{ "LeftUpperArm", "Left Arm" },
	{ "RightUpperLeg", "Right Leg" },
	{ "LeftUpperLeg", "Left Leg" },
}

local aj = {
	Vector3.zero,
	Vector3.new(0, -1, 0),
	Vector3.new(0, 1, 0),
	Vector3.new(1, 0, 0),
	Vector3.new(-1, 0, 0),
	Vector3.new(0, 0, 1),
	Vector3.new(0, 0, -1),
}

local ak = {
	{
		Vector3.new(1, 0, 0),
		Vector3.new(-1, 0, 0),
	},
	{
		Vector3.new(1, 1, 0),
		Vector3.new(1, -1, 0),
		Vector3.new(-1, 1, 0),
		Vector3.new(-1, -1, 0),
	},
	{
		Vector3.new(1, 1, 1),
		Vector3.new(1, 1, -1),
		Vector3.new(1, -1, 1),
		Vector3.new(1, -1, -1),
		Vector3.new(-1, 1, 1),
		Vector3.new(-1, 1, -1),
		Vector3.new(-1, -1, 1),
		Vector3.new(-1, -1, -1),
	},
}

function ae.build(al)
	local am = al.tv
	local an = al.ov
	local ao = al.Tabs
	local ap = al.LocalPlayer
	local aq = al.UserInputService

	local ar = ao.Combat:AddLeftGroupbox("Targeting")
	ar:AddDropdown("silentparts", {
		Text = "Target parts",
		Values = { "Head", "Body", "Arms", "Legs" },
		Default = { "Head" },
		Multi = true,
	})
	ar:AddDropdown("silentpriority", {
		Text = "Priority",
		Values = { "Crosshair", "Distance", "Health" },
		Default = 1,
		Multi = false,
	})
	ar:AddToggle("spawnprotcheck", { Text = "Spawn protection check", Default = true })
	ar:AddToggle("silentvischeck", { Text = "Visible check", Default = true })
	ar:AddToggle("ragebotwallbang", { Text = "Penetrate soft walls", Default = true })
	ar:AddToggle("silentdistancecheck", { Text = "Distance check", Default = false })
	ar:AddSlider("silentmaxdist", { Text = "Max distance", Default = 500, Min = 10, Max = 2000, Rounding = 0, Suffix = " studs" })
	ar:AddToggle("silentfov", { Text = "FOV check", Default = true })
	ar:AddSlider("silentfovsize", { Text = "FOV size", Default = 140, Min = 3, Max = 1000, Rounding = 0, Suffix = " px" })
	ar:AddToggle("multipoints", { Text = "Multipoints", Default = false })
	ar:AddDropdown("multipointcount", {
		Text = "Point count",
		Values = { "2^1", "2^2", "2^3" },
		Default = 3,
		Multi = false,
	})
	ar:AddSlider("multipointscale", { Text = "Point scale", Default = 0.8, Min = 0.1, Max = 1, Rounding = 2, Suffix = "x" })
	ar:AddToggle("targetplayers", { Text = "Players", Default = true })
	ar:AddToggle("targetdummies", { Text = "Dummies", Default = true })
	ar:AddToggle("ignoreteam", { Text = "Ignore team", Default = false })

	local as = ao.Combat:AddLeftGroupbox("Ragebot")
	as:AddToggle("ragebot", { Text = "Enabled", Default = false }):AddKeyPicker("ragebotbind", {
		Default = "None",
		SyncToggleState = true,
		Mode = "Toggle",
		Text = "Ragebot",
	})
	as:AddToggle("rageautoshoot", { Text = "Auto shoot", Default = true })
	as:AddToggle("rageallparts", { Text = "Check all parts", Default = false })
	as:AddToggle("rageignorefov", { Text = "Ignore FOV", Default = true })
	as:AddToggle("rageautoreload", { Text = "Auto reload", Default = true })
	as:AddToggle("manipulation", { Text = "Manipulation", Default = false })
	as:AddSlider("manipulationdistance", { Text = "Max distance", Default = 1.5, Min = 0, Max = 6, Rounding = 2, Suffix = " studs" })
	as:AddDropdown("manipulationdepth", {
		Text = "Scan depth",
		Values = { "Low", "Medium", "High" },
		Default = 1,
		Multi = false,
	})

	local at = ao.Combat:AddRightGroupbox("Silent Aim")
	at:AddToggle("throwsilent", { Text = "Enabled", Default = false }):AddKeyPicker("throwsilentbind", {
		Default = "None",
		SyncToggleState = true,
		Mode = "Toggle",
		Text = "Silent Aim",
	})
	at:AddSlider("silenthitchance", { Text = "Hit chance", Default = 100, Min = 10, Max = 100, Rounding = 0, Suffix = "%" })
	at:AddToggle("silentpredict", { Text = "Prediction", Default = false })
	at:AddSlider("silentpredscale", { Text = "Prediction scale", Default = 100, Min = 0, Max = 150, Rounding = 0, Suffix = "%" })
	at:AddToggle("silentfovdraw", { Text = "Draw FOV", Default = true })
	at:AddLabel("FOV color"):AddColorPicker("silentfovcolor", { Default = Color3.fromRGB(255, 255, 255), Title = "Silent FOV color" })
	at:AddSlider("silentfovthickness", { Text = "FOV thickness", Default = 1, Min = 1, Max = 6, Rounding = 0 })
	at:AddToggle("snaplines", { Text = "Snapline", Default = false })
	at:AddLabel("Snapline color"):AddColorPicker("snapcolor", { Default = Color3.fromRGB(255, 70, 70), Title = "Silent snapline" })

	local au = ao.Combat:AddRightGroupbox("Aimbot")
	au:AddToggle("abaim", { Text = "Enabled", Default = false }):AddKeyPicker("abaimbind", {
		Default = "MB2",
		SyncToggleState = false,
		Mode = "Hold",
		Text = "Aimbot",
	})
	au:AddDropdown("abaimmode", {
		Text = "Mode",
		Values = { "Flick Assist", "Track" },
		Default = 1,
		Multi = false,
	})
	au:AddDropdown("abparts", {
		Text = "Target parts",
		Values = { "Head", "Body", "Arms", "Legs" },
		Default = { "Head", "Body" },
		Multi = true,
	})
	au:AddToggle("abvischeck", { Text = "Visible check", Default = true })
	au:AddToggle("abpredict", { Text = "Prediction", Default = false })
	au:AddSlider("abpredscale", { Text = "Prediction scale", Default = 100, Min = 0, Max = 150, Rounding = 0, Suffix = "%" })
	au:AddToggle("abfov", { Text = "FOV check", Default = true })
	au:AddSlider("abaimfov", { Text = "FOV size", Default = 220, Min = 20, Max = 700, Rounding = 0, Suffix = " px" })
	au:AddToggle("abdrawfov", { Text = "Draw FOV", Default = true })
	au:AddLabel("FOV color"):AddColorPicker("abfovcolor", { Default = Color3.fromRGB(110, 210, 255), Title = "Aimbot FOV color" })
	au:AddSlider("abfovthickness", { Text = "FOV thickness", Default = 1, Min = 1, Max = 6, Rounding = 0 })
	au:AddToggle("absnapline", { Text = "Snapline", Default = true })
	au:AddLabel("Snapline color"):AddColorPicker("absnapcolor", { Default = Color3.fromRGB(110, 210, 255), Title = "Aimbot snapline" })
	au:AddToggle("abhud", { Text = "Status overlay", Default = false })
	au:AddSlider("abflickpct", { Text = "Flick threshold", Default = 45, Min = 10, Max = 85, Rounding = 0, Suffix = "%" })
	au:AddSlider("abtau", { Text = "Smoothness", Default = 135, Min = 60, Max = 350, Rounding = 0, Suffix = " ms" })
	au:AddSlider("abhumanize", { Text = "Curve", Default = 35, Min = 0, Max = 100, Rounding = 0, Suffix = "%" })
	au:AddSlider("abdeadzone", { Text = "Deadzone", Default = 3, Min = 0, Max = 15, Rounding = 0, Suffix = " px" })

	local av = ao.Combat:AddRightGroupbox("Triggerbot")
	av:AddToggle("throwtrigger", { Text = "Enabled", Default = false }):AddKeyPicker("throwtriggerbind", {
		Default = "None",
		SyncToggleState = true,
		Mode = "Toggle",
		Text = "Triggerbot",
	})
	av:AddToggle("throwtriggervis", { Text = "Visible check", Default = true })
	av:AddSlider("throwtriggerfov", { Text = "FOV size", Default = 24, Min = 4, Max = 150, Rounding = 0, Suffix = " px" })
	av:AddSlider("throwtriggerdelay", { Text = "Delay", Default = 35, Min = 0, Max = 400, Rounding = 0, Suffix = " ms" })

	local aw, ax, ay, az, aA, aB
	if Drawing then
		local aC, aD = pcall(Drawing.new, "Circle")
		local aE, aF = pcall(Drawing.new, "Line")
		local aG, aH = pcall(Drawing.new, "Circle")
		local aI, aJ = pcall(Drawing.new, "Line")
		local aK, aL = pcall(Drawing.new, "Circle")
		local aM, aN = pcall(Drawing.new, "Text")
		aw = aC and aD or nil
		ax = aE and aF or nil
		ay = aG and aH or nil
		az = aI and aJ or nil
		aA = aK and aL or nil
		aB = aM and aN or nil
	end
	if aw then
		aw.Filled = false
		aw.NumSides = 64
		aw.Visible = false
	end
	if ax then
		ax.Visible = false
		ax.Thickness = 1
	end
	if ay then
		ay.Filled = false
		ay.NumSides = 64
		ay.Visible = false
	end
	if az then
		az.Visible = false
		az.Thickness = 1.5
	end
	if aA then
		aA.Filled = true
		aA.Radius = 4
		aA.Visible = false
	end
	if aB then
		aB.Visible = false
		aB.Center = true
		aB.Outline = true
		aB.Size = 14
	end

	local aC = Vector2.new
	local aD = ab.Rules
	local aE = ab.Bullet

	local aF = RaycastParams.new()
	aF.FilterType = Enum.RaycastFilterType.Exclude
	aF.IgnoreWater = true

	local aG = {}
	local function aH()
		table.clear(aG)
		if workspace.CurrentCamera then
			aG[#aG + 1] = workspace.CurrentCamera
		end
		if ap.Character then
			aG[#aG + 1] = ap.Character
		end
		local aI = workspace:FindFirstChild("FirstPersonMarks")
		if aI then
			aG[#aG + 1] = aI
		end
		return aG
	end

	local function aI(aJ, aK, aL, aM, aN)
		LPH_ATTRIBUTES(VM(NONE))
		local aO = aK - aJ
		local aP = aO.Magnitude
		if aP < 1e-3 or aP ~= aP then
			return false
		end
		if aE and aE.originClear and not aE.originClear(aJ, aM) then
			return false
		end
		local aQ = aO / aP
		if aN and aE and aE.trace then
			local aR = aE.trace(aJ, aQ, aP + 1, aM, true)
			if aR and aR.Instance then
				if aR.Instance:IsDescendantOf(aL) then
					return true
				end
				if aD and aD.CharacterOf and aD.CharacterOf(aR.Instance) == aL then
					return true
				end
			end
			return false
		end
		local aR = table.clone(aM)
		aF.FilterDescendantsInstances = aR
		for aS = 1, 8 do
			local aT = workspace:Raycast(aJ, aO, aF)
			if not aT or not aT.Instance then
				return false
			end
			if aT.Instance:IsDescendantOf(aL) then
				return true
			end
			if aT.Instance.Transparency >= 1 and not aT.Instance.CanCollide then
				aR[#aR + 1] = aT.Instance
				aF.FilterDescendantsInstances = aR
			else
				return false
			end
		end
		return false
	end

	
	local aJ, aK, aL, aM, aN = -1, 0, 0, 0, 0
	local function aO(aP, aQ)
		local aR = al.frame or 0
		if aR ~= aJ then
			aJ = aR
			local aS = aP.ViewportSize
			aK, aL = aS.X, aS.Y
			aM, aN = aK * 0.5, aL * 0.5
		end
		local aS, aT = aP:WorldToViewportPoint(aQ)
		local aU, aV = aS.X, aS.Y
		if not aT or aS.Z <= 0 or aU < 0 or aV < 0 or aU > aK or aV > aL then
			return false, aS, math.huge
		end
		local aW, aX = aU - aM, aV - aN
		return true, aS, math.sqrt(aW * aW + aX * aX)
	end

	local function aP(aQ, aR)
		local aS = {}
		if type(aR) ~= "table" or aR.Head then
			local aT = ab.getHead(aQ)
			if aT and aT:IsA("BasePart") then
				aS[#aS + 1] = aT
			end
		end
		if type(aR) == "table" and aR.Body then
			for aT, aU in ipairs(af) do
				local aV = aQ:FindFirstChild(aU)
				if aV and aV:IsA("BasePart") then
					aS[#aS + 1] = aV
					break
				end
			end
		end
		if type(aR) == "table" and aR.Arms then
			for aT, aU in ipairs(ag) do
				local aV = aQ:FindFirstChild(aU)
				if aV and aV:IsA("BasePart") then
					aS[#aS + 1] = aV
				end
			end
		end
		if type(aR) == "table" and aR.Legs then
			for aT, aU in ipairs(ah) do
				local aV = aQ:FindFirstChild(aU)
				if aV and aV:IsA("BasePart") then
					aS[#aS + 1] = aV
				end
			end
		end
		if #aS == 0 then
			local aT = ab.getHead(aQ) or aQ:FindFirstChild("HumanoidRootPart") or aQ.PrimaryPart
			if aT and aT:IsA("BasePart") then
				aS[1] = aT
			end
		end
		return aS
	end

	local function aQ()
		local aR = an("multipointcount", "2^3")
		local aS = tonumber(aR) or tonumber(string.match(tostring(aR), "%d+$"))
		return math.clamp(aS or 3, 1, 3)
	end

	local function aR(aS, aT, aU, aV, aW, aX)
		LPH_ATTRIBUTES(VM(NONE))
		local aY = aT and aT.part
		if not aY or not aY.Parent then
			return
		end
		aT.aimPoint = aY.Position
		if not am("multipoints", false) then
			return
		end
		local aZ = math.clamp(tonumber(an("multipointscale", 0.8)) or 0.8, 0.1, 1)
		local a_ = ak[aQ()]
		local a0 = aY.Size * 0.5 * aZ
		local a1 = aY.CFrame
		local a2 = aY.Position
		local a3 = math.huge
		local a4 = false

		local function a5(a6)
			local a7, a8, a9 = aO(aS, a6)
			if not a7 then
				a9 = (aU - a6).Magnitude + 100000
			end
			if aW then
				if not aI(aU, a6, aT.model, aV, aX) then
					return
				end
				a4 = true
			end
			if a9 < a3 then
				a3 = a9
				a2 = a6
			end
		end

		a5(aY.Position)
		for a6 = 1, #a_ do
			local a7 = a_[a6]
			a5(a1:PointToWorldSpace(Vector3.new(a0.X * a7.X, a0.Y * a7.Y, a0.Z * a7.Z)))
		end
		if aW and not a4 then
			return
		end
		aT.aimPoint = a2
		if a4 then
			aT.visible = true
		end
	end

	
	local aS, aT, aU, aV, aW = 0, nil, nil, nil, false
	local function aX(aY, aZ, a_, a0, a1)
		LPH_ATTRIBUTES(VM(NONE))
		local a2 = os.clock()
		if a2 - aS < 1 / 60 and aT == aY and aU == aZ then
			return aW and aV or nil
		end
		aS = a2
		aT = aY
		aU = aZ
		aW = false
		aV = nil
		local a3 = (am("manipulation", false) and (tonumber(an("manipulationdistance", 1.5)) or 0)) or 0
		local a4 = an("manipulationdepth", "Low")
		local a5 = ad.solve(aY, aZ, a3, a4, function(a5, a6)
			return aI(a5, a6, a_, a0, a1)
		end, a0, 3)
		if a5 then
			aV = a5
			aW = true
		end
		return a5
	end

	local function aY(aZ, a_, a0, a1)
		LPH_ATTRIBUTES(VM(NONE))
		for a2 = 1, #ai do
			local a3
			if a2 == 1 then
				a3 = ab.getHead(aZ)
			else
				for a4, a5 in ipairs(ai[a2]) do
					local a6 = aZ:FindFirstChild(a5)
					if a6 and a6:IsA("BasePart") then
						a3 = a6
						break
					end
				end
			end
			if a3 then
				local a4 = a3.Size * 0.45
				local a5 = a3.CFrame
				for a6 = 1, #aj do
					local a7 = aj[a6]
					local a8 = a3.Position
					if a7.X ~= 0 or a7.Y ~= 0 or a7.Z ~= 0 then
						a8 = a5:PointToWorldSpace(Vector3.new(a4.X * a7.X, a4.Y * a7.Y, a4.Z * a7.Z))
					end
					if aI(a_, a8, aZ, a0, a1) then
						return a3, a8
					end
				end
			end
		end
		return nil, nil
	end

	local function aZ(a_, a0, a1, a2)
		if a2 >= a0[3] then
			return
		end
		local a3 = 3
		if a2 < a0[1] then
			a3 = 1
		elseif a2 < a0[2] then
			a3 = 2
		end
		for a4 = 3, a3 + 1, -1 do
			a_[a4] = a_[a4 - 1]
			a0[a4] = a0[a4 - 1]
		end
		a_[a3] = a1
		a0[a3] = a2
	end

	local function a_(a0, a1, a2, a3, a4, a5, a6)
		LPH_ATTRIBUTES(VM(NONE))
		if not a0 then
			return nil
		end
		local a7 = a0.CFrame.Position
		local a8 = aH()
		local a9 = math.huge
		if am("silentdistancecheck", false) then
			local b = tonumber(an("silentmaxdist", 500)) or 500
			if b > 0 then
				a9 = b
			end
		end
		local b = an("silentpriority", "Crosshair")
		local ba = am("spawnprotcheck", true)
		local bb = ab.collectTargets({
			players = am("targetplayers", true),
			dummies = am("targetdummies", true),
			ignoreTeam = am("ignoreteam", false),
		})

		local bc = math.huge
		local bd = nil

		for be, bf in ipairs(bb) do
			local bg = bf.model
			if a5 and bg ~= a5 then
				continue
			end
			if ba and ab.isSpawnProtected(bg) then
				continue
			end
			local bh = aP(bg, a4)
			for bi, bj in ipairs(bh) do
				local bk = bj.Position
				local bl = (bk - a7).Magnitude
				if bl > a9 or bl < 1 then
					continue
				end
				local bm, bn, bo = aO(a0, bk)
				if not a6 and not bm then
					continue
				end
				if not a5 and a1 and (not bm or bo > a1) then
					continue
				end
				local bp
				if b == "Distance" then
					bp = bl
				elseif b == "Health" then
					local bq = ab.getHP(bg)
					bp = bq * 1000 + bo
				else
					bp = bm and bo or (bl + 100000)
				end
				if bp >= bc then
					continue
				end
				if a2 and not aI(a7, bk, bg, a8, a3) then
					continue
				end
				bc = bp
				bd = {
					model = bg,
					player = bf.player,
					bodyId = bf.bodyId,
					isFogBody = bf.isFogBody,
					part = bj,
					pos = bk,
					aimPoint = bk,
					screenPos = aC(bn.X, bn.Y),
					onScreen = bm,
					dist = bl,
					screenDist = bo,
					visible = a2 == true,
				}
			end
		end

		return bd
	end

	
	local a0 = { direct = 0, hidden = 0, peeked = 0 }
	local function a1(a2)
		LPH_ATTRIBUTES(VM(NONE))
		if not a2 then
			return nil
		end
		local a3 = a2.CFrame.Position
		local a4 = aH()
		local a5 = am("ragebotwallbang", true)
		local a6 = am("manipulation", false) and (tonumber(an("manipulationdistance", 1.5)) or 0) > 0
		local a7 = am("rageallparts", false)
		local a8 = am("rageignorefov", true)
		local a9 = (not a8 and am("silentfov", true)) and (tonumber(an("silentfovsize", 140)) or 140) or nil
		local b = math.huge
		if am("silentdistancecheck", false) then
			local ba = tonumber(an("silentmaxdist", 500)) or 500
			if ba > 0 then
				b = ba
			end
		end
		local ba = am("spawnprotcheck", true)
		local bb = an("silentparts", { Head = true })
		local bc = ab.collectTargets({
			players = am("targetplayers", true),
			dummies = am("targetdummies", true),
			ignoreTeam = am("ignoreteam", false),
		})

		local bd = {}
		local be = {}
		local bf, bg
		if a7 then
			bf = { nil, nil, nil }
			bg = { math.huge, math.huge, math.huge }
		end

		for bh, bi in ipairs(bc) do
			local bj = bi.model
			if ba and ab.isSpawnProtected(bj) then
				continue
			end
			local bk = ab.getHead(bj)
			local bl = bk or bj:FindFirstChild("HumanoidRootPart") or bj.PrimaryPart
			if not bl then
				continue
			end
			local bm = (bl.Position - a3).Magnitude
			if bm > b or bm < 1 then
				continue
			end
			if a9 then
				local bn, bo, bp = aO(a2, bl.Position)
				if not bn or bp > a9 then
					continue
				end
			end

			if a7 then
				aZ(bf, bg, bi, bm)
				continue
			end

			local bn = aP(bj, bb)
			local bo = bn[1]
			if not bo then
				continue
			end
			local bp = bo.Position
			local bq = {
				model = bj,
				player = bi.player,
				bodyId = bi.bodyId,
				isFogBody = bi.isFogBody,
				part = bo,
				pos = bp,
				aimPoint = bp,
				dist = bm,
				visible = false,
				peekOrigin = nil,
			}
			aR(a2, bq, a3, a4, true, a5)
			if bq.visible or aI(a3, bq.aimPoint, bj, a4, a5) then
				bq.visible = true
				bd[#bd + 1] = bq
			elseif a6 then
				be[#be + 1] = bq
			end
		end

		if a7 then
			for bh = 1, 3 do
				local bi = bf[bh]
				if not bi then
					break
				end
				local bj, bk = aY(bi.model, a3, a4, a5)
				if bj and bk then
					return {
						model = bi.model,
						player = bi.player,
						bodyId = bi.bodyId,
						isFogBody = bi.isFogBody,
						part = bj,
						pos = bk,
						aimPoint = bk,
						dist = (bk - a3).Magnitude,
						visible = true,
						peekOrigin = nil,
					}
				elseif a6 then
					local bl = ab.getHead(bi.model)
					if bl then
						local bm = aX(a3, bl.Position, bi.model, a4, a5)
						if bm then
							return {
								model = bi.model,
								player = bi.player,
								bodyId = bi.bodyId,
								isFogBody = bi.isFogBody,
								part = bl,
								pos = bl.Position,
								aimPoint = bl.Position,
								dist = (bl.Position - a3).Magnitude,
								visible = true,
								peekOrigin = bm,
							}
						end
					end
				end
			end
			return nil
		end

		table.sort(bd, function(bh, bi)
			return bh.dist < bi.dist
		end)
		a0.direct, a0.hidden, a0.peeked = #bd, #be, 0
		if #bd > 0 then
			return bd[1]
		end

		if a6 and #be > 0 then
			table.sort(be, function(bh, bi)
				return bh.dist < bi.dist
			end)
			for bh = 1, math.min(#be, 3) do
				local bi = be[bh]
				local bj = aX(a3, bi.aimPoint, bi.model, a4, a5)
				if bj then
					bi.peekOrigin = bj
					bi.visible = true
					a0.peeked += 1
					return bi
				end
			end
		end

		return nil
	end

	local function a2(a3, a4, a5, a6)
		if not a5 then
			return a4
		end
		local a7 = (tonumber(a6) or 100) / 100
		local a8 = ab.velocity(a3.player or a3.model, a3.model)
		if a8.Magnitude > 0.05 then
			local a9 = math.clamp(a3.dist / 1200, 0.015, 0.14) * a7
			return a4 + a8 * a9
		end
		return a4
	end

	local a3 = nil
	local a4 = nil
	local a5 = nil
	local a6 = {}
	local a7 = false

	local a8 = ab.FireRemote
	local a9 = false
	local b

	local function ba(bb, bc, bd, be)
		local bf = bd and be and math.floor((bd - be).Magnitude * 10) / 10 or 0
		local bg = {
			t = os.clock(),
			target = bb.player and bb.player.Name or bb.model.Name,
			hit = bc,
			shift = bf,
			dmg = 0,
		}
		a6[#a6 + 1] = bg
		if #a6 > 40 then
			table.remove(a6, 1)
		end
		local bh = bb.model and bb.model:FindFirstChildOfClass("Humanoid")
		if bh then
			local bi = bh.Health
			local bj
			bj = bh.HealthChanged:Connect(function(bk)
				if bk < bi then
					bg.dmg += bi - bk
				end
				bi = bk
			end)
			task.delay(0.6, function()
				bj:Disconnect()
			end)
		end
	end

	if hookmetamethod and newcclosure and a8 then
		local bb = pcall(function()
			b = hookmetamethod(game, "__namecall", newcclosure(function(bb, ...)
				if a7 or checkcaller() then
					return b(bb, ...)
				end
				if bb == a8 then
					local bc = getnamecallmethod()
					if bc == "FireServer" then
						local bd, be, bf, bg, bh, bi, bj, bk, bl = ...
						local bm = (am("ragebot", false) and a4)
							or (am("throwsilent", false) and a3)
						if bm and bm.part and bm.part.Parent then
							local bn = bm
							local bo = bn.part
							local bp = (bn == a4)
							local bq = bn.aimPoint or bo.Position
							local br = bp and bq or a2(bn, bq, am("silentpredict", false), an("silentpredscale", 100))

							if bd == "AimIntent" and typeof(be) == "Vector3" then
								local bs = workspace.CurrentCamera
								local bt = bn.peekOrigin or (bs and bs.CFrame.Position)
								if bt then
									local bu = br - bt
									if bu.Magnitude > 1e-3 and bu.Magnitude == bu.Magnitude then
										be = bu.Unit
									end
								end
								setnamecallmethod(bc)
								return b(bb, bd, be, bf, bg, bh, bi, bj, bk, bl)
							elseif bd == "Shot" and typeof(be) == "Vector3" then
								local bs = bp and 100 or (tonumber(an("silenthitchance", 100)) or 100)
								if bs >= 100 or math.random(1, 100) <= bs then
									local bt = be
									local bu = bn.peekOrigin or be
									local bv = br - bu
									if bv.Magnitude > 1e-3 and bv.Magnitude == bv.Magnitude then
										local bw = bv.Unit
										local bx = bo.Name
										local by = bo.CFrame:PointToObjectSpace(br)
										local bz = bk
										if bn.isFogBody or (ab.BodyIndex and ab.BodyIndex.folder and ab.BodyIndex.folder() and bn.model:IsDescendantOf(ab.BodyIndex.folder())) then
											local c = bn.bodyId or (ab.BodyIndex and ab.BodyIndex.idOf and ab.BodyIndex.idOf(bn.model))
											if c then
												bx = bo.Name .. "@" .. tostring(c)
											end
											local d = bn.model:FindFirstChild("HumanoidRootPart")
											if d then
												by = d.CFrame:PointToObjectSpace(br)
											end
											bz = bn.model:GetAttribute("FogDrawT")
										end
										be = bu
										bf = bw
										bg = bx
										bh = by
										bk = bz
										if type(bi) == "table" then
											for c, d in ipairs(bi) do
												if type(d) == "table" then
													d[1] = bw
													d[2] = bx
													d[3] = by
													d[4] = bz
												end
											end
										end
										task.defer(function()
											ba(bn, bx, bu, bt)
											if al.combat and al.combat.spawnTracer then
												al.combat.spawnTracer(bu, br)
											end
										end)
									end
								end
								setnamecallmethod(bc)
								return b(bb, bd, be, bf, bg, bh, bi, bj, bk, bl)
							end
						elseif bd == "Shot" and typeof(be) == "Vector3" and typeof(bf) == "Vector3" then
							task.defer(function()
								if al.combat and al.combat.spawnTracer then
									al.combat.spawnTracer(be, be + bf * 250)
								end
							end)
						end
					end
				end
				return b(bb, ...)
			end))
		end)
		a9 = bb == true and b ~= nil
	end

	local bb = ac.create()
	local bc = {}

	local function bd()
		local be = getgenv().Options
		local bf = be and be.abaimbind
		if bf and bf.GetState then
			local bg, bh = pcall(bf.GetState, bf)
			if bg then
				return bh == true
			end
		end
		return false
	end

	local function be(bf)
		local bg = tonumber(ap:GetAttribute("MouseSens")) or 50
		local bh = math.clamp(tonumber(ap:GetAttribute("FieldOfView")) or 70, 60, 90)
		local bi = bf and bf.FieldOfView or bh
		local bj = math.clamp(bi / math.max(bh, 1), 0.25, 1.2)
		local bk = math.rad(0.005 * math.max(1, bg)) * bj
		local bl = (ap:GetAttribute("MouseInvertY") == true) and -1 or 1
		return bk, bk * bl
	end

	local function bf(bg, bh)
		LPH_ATTRIBUTES(VM(NONE))
		if not bh or not am("abaim", false) or aq:GetFocusedTextBox() then
			bb:reset()
			a5 = nil
			return
		end
		if ap:GetAttribute("LobbyState") ~= "Match" and workspace:FindFirstChild("Dummies") == nil then
			bb:reset()
			a5 = nil
			return
		end

		local bi = am("abfov", true) and (tonumber(an("abaimfov", 220)) or 220) or nil
		local bj = am("abvischeck", true)
		local bk = am("ragebotwallbang", true)
		local bl = (bb.state ~= "idle") and bb.armedTargetModel or nil
		local bm = a_(bh, bi, bj, bk, an("abparts", { Head = true, Body = true }), bl, false)
		if not bm and bl then
			bm = a_(bh, bi, bj, bk, an("abparts", { Head = true, Body = true }), nil, false)
		end
		a5 = bm

		local bn = bd()
		local bo = aq:GetMouseDelta()
		if not bn then
			bb:reset()
			bb.humanVel = Vector2.zero
			return
		end

		local bp = nil
		local bq, br = be(bh)

		if bm then
			local bs = a2(bm, bm.pos, am("abpredict", false), an("abpredscale", 100))
			local bt = bh.CFrame
			local bu = bs - bt.Position
			if bu.Magnitude > 1e-3 and bu.Magnitude == bu.Magnitude then
				local bv = bt:VectorToObjectSpace(bu.Unit)
				local bw = math.atan2(bv.X, -bv.Z)
				local bx = -math.atan2(bv.Y, math.sqrt(bv.X * bv.X + bv.Z * bv.Z))
				local by = bb:toCounts(bw, bx, bq, br)
				local bz = math.atan2(1.8, math.max(bm.dist, 2))
				local c = math.abs(bb:toCounts(bz, 0, bq, br).X)
				bp = {
					model = bm.model,
					errCounts = by,
					radiusCounts = math.clamp(c, 8, 90),
				}
			end
		end

		bc.mode = an("abaimmode", "Flick Assist")
		bc.flickThreshold = (tonumber(an("abflickpct", 45)) or 45) / 100
		bc.tauSec = (tonumber(an("abtau", 135)) or 135) / 1000
		bc.humanize = (tonumber(an("abhumanize", 35)) or 35) / 100
		bc.deadzoneCounts = tonumber(an("abdeadzone", 3)) or 3

		local bs = bb:step(bg, bo, bp, bc)
		if not bs then
			return
		end

		local bt = aq.MouseBehavior
		if (bt == Enum.MouseBehavior.LockCenter or bt == Enum.MouseBehavior.LockCurrentPosition) and mousemoverel then
			local bu, bv = bb:quantizeCounts(bs)
			if bu ~= 0 or bv ~= 0 then
				mousemoverel(bu, bv)
			end
		end
	end

	local bg = 0
	local bh = 0
	local bi = false
	local bj = 0
	local bk = 0
	local bl = 0

	local function bm()
		if bi then
			bi = false
			if mouse1release then
				pcall(mouse1release)
			end
		end
	end

	local function bn()
		local bo = ap:GetAttribute("HudAmmo")
		if type(bo) ~= "string" then
			return nil, nil
		end
		local bp, bq = string.match(bo, "^([^:]+):(-?%d+)")
		return bp, tonumber(bq)
	end

	local function bo(bp)
		LPH_ATTRIBUTES(VM(NONE))
		if not am("ragebot", false) or not bp then
			bm()
			a4 = nil
			return
		end

		local bq = a1(bp)
		a4 = bq

		if not am("rageautoshoot", true) or not ab.inMatch() then
			bm()
			return
		end
		if aq:GetFocusedTextBox()
			or ap:GetAttribute("KillCamOn") == true
			or ap:GetAttribute("InGameMenu") == true
			or ap:GetAttribute("PreRoundOn") == true
		then
			bm()
			return
		end

		local br = ap.Character
		if br and (br:GetAttribute("InSpawn") == true or br:GetAttribute("RoundFreeze") == true) then
			bm()
			return
		end

		local bs, bt = bn()
		local bu = os.clock()
		if am("rageautoreload", true) and bt ~= nil and bt <= 0 then
			bm()
			if bu - bk > 0.6 and ap:GetAttribute("AutoReload") == false then
				bk = bu
				if keypress and keyrelease then
					task.spawn(function()
						keypress(0x52)
						task.wait(0.03)
						keyrelease(0x52)
					end)
				end
			end
			return
		end

		if not bq or (bt ~= nil and bt <= 0) then
			bm()
			return
		end

		local bv = bs and ab.Rules and ab.Rules.Weapons and ab.Rules.Weapons[bs]
		local bw = (bv and bv.Interval) or 0.08
		local bx = bw >= 0.12

		if bx then
			bm()
			if bu - bj >= bw + 0.015 and mouse1press and mouse1release then
				bj = bu
				task.spawn(function()
					mouse1press()
					task.wait(0.025)
					mouse1release()
				end)
			end
		else
			if not bi and mouse1press then
				bi = true
				pcall(mouse1press)
			end
		end
	end

	function ae.step(bp)
		LPH_ATTRIBUTES(VM(NONE))
		local bq = workspace.CurrentCamera
		if not bq then
			a3 = nil
			a4 = nil
			bm()
			return
		end

		local br = os.clock()
		if br - bl >= 1 / 60 then
			bl = br
			local bs = am("throwsilent", false)
			if bs or am("snaplines", false) then
				local bt = am("silentfov", true) and (tonumber(an("silentfovsize", 140)) or 140) or nil
				local bu = am("silentvischeck", true) and not am("manipulation", false)
				local bv = am("ragebotwallbang", true)
				local bw = a_(
					bq,
					bt,
					bu,
					bv,
					an("silentparts", { Head = true }),
					nil,
					false
				)
				if bw then
					local bx = bq.CFrame.Position
					local by = aH()
					aR(bq, bw, bx, by, am("silentvischeck", true), bv)
					if am("manipulation", false) and not aI(bx, bw.aimPoint, bw.model, by, bv) then
						local bz = aX(bx, bw.aimPoint, bw.model, by, bv)
						if bz then
							bw.peekOrigin = bz
							bw.visible = true
						elseif am("silentvischeck", true) then
							bw = nil
						end
					end
				end
				a3 = bw
			else
				a3 = nil
			end

			bo(bq)
		end

		if am("throwtrigger", false) and not aq:GetFocusedTextBox() and ab.inMatch() then
			local bs = tonumber(an("throwtriggerfov", 24)) or 24
			local bt = a_(
				bq,
				bs,
				am("throwtriggervis", true),
				am("ragebotwallbang", true),
				an("silentparts", { Head = true }),
				nil,
				false
			)
			if bt and ap:GetAttribute("KillCamOn") ~= true and ap:GetAttribute("InGameMenu") ~= true then
				if bg == 0 then
					bg = br
				end
				local bu = (tonumber(an("throwtriggerdelay", 35)) or 35) / 1000
				if br - bg >= bu and br - bh > 0.08 then
					bh = br
					if mouse1press and mouse1release then
						task.spawn(function()
							mouse1press()
							task.wait(0.03)
							mouse1release()
						end)
					end
				end
			else
				bg = 0
			end
		else
			bg = 0
		end
	end

	function ae.preCamStep(bp)
		LPH_ATTRIBUTES(VM(NONE))
		bf(bp, workspace.CurrentCamera)
	end

	function ae.renderStep(bp)
		LPH_ATTRIBUTES(VM(NONE))
		local bq = workspace.CurrentCamera
		local br = bq and bq.ViewportSize
		local bs = br and aC(br.X * 0.5, br.Y * 0.5) or nil
		if aw then
			local bt = bq and am("silentfovdraw", true) and am("throwsilent", false) and am("silentfov", true)
			aw.Visible = bt == true
			if bt and bs then
				aw.Position = bs
				aw.Radius = tonumber(an("silentfovsize", 140)) or 140
				aw.Thickness = tonumber(an("silentfovthickness", 1)) or 1
				aw.Color = an("silentfovcolor", Color3.fromRGB(255, 255, 255))
			end
		end
		if ay then
			local bt = bq and am("abdrawfov", true) and am("abaim", false) and am("abfov", true)
			ay.Visible = bt == true
			if bt and bs then
				ay.Position = bs
				ay.Radius = tonumber(an("abaimfov", 220)) or 220
				ay.Thickness = tonumber(an("abfovthickness", 1)) or 1
				ay.Color = an("abfovcolor", Color3.fromRGB(110, 210, 255))
			end
		end
		local bt = bq and am("abaim", false)
		local bu = bb.state
		local bv = an("absnapcolor", Color3.fromRGB(110, 210, 255))
		local bw = bu == "finishing" and Color3.fromRGB(80, 255, 140)
			or (bu == "armed" and Color3.fromRGB(255, 200, 60))
			or bv
		if az then
			local bx = bt and am("absnapline", true) and a5 ~= nil and a5.screenPos ~= nil
			az.Visible = bx == true
			if bx and bs then
				az.From = bs
				az.To = a5.screenPos
				az.Color = bw
				az.Thickness = bu == "finishing" and 2.5 or (bu == "armed" and 2 or 1)
				az.Transparency = bu == "idle" and 0.45 or 0.95
			end
		end
		if aA then
			local bx = bt and am("absnapline", true) and a5 ~= nil and a5.screenPos ~= nil
			aA.Visible = bx == true
			if bx then
				aA.Position = a5.screenPos
				aA.Color = bw
				aA.Radius = bu == "finishing" and 5 or 3
			end
		end
		if aB then
			local bx = bt and am("abhud", false) and bs ~= nil
			aB.Visible = bx == true
			if bx and bs then
				local by = a5 and (a5.model.Name .. " - " .. a5.part.Name) or "No target"
				local bz = bd() and "" or " [Bind]"
				local c
				if bu == "finishing" then
					c = "Locked: " .. by
				elseif bu == "armed" then
					local d = math.min(100, math.floor((bb.lastProgress or 0) * 100))
					c = string.format("Assisting (%d%%): %s", d, by)
				else
					c = "Target: " .. by .. bz
				end
				aB.Position = aC(bs.X, bs.Y + 26)
				aB.Color = bw
				aB.Text = c
			end
		end
		if ax then
			local bx = a4 or a3
			local by = bx and bx.screenPos
			if bx and not by and bq and bx.part and bx.part.Parent then
				local bz, c = bq:WorldToViewportPoint(bx.aimPoint or bx.part.Position)
				if c and bz.Z > 0 then
					by = aC(bz.X, bz.Y)
				end
			end
			local bz = bq and am("snaplines", false) and by ~= nil
			ax.Visible = bz == true
			if bz and bs then
				ax.From = bs
				ax.To = by
				ax.Color = an("snapcolor", Color3.fromRGB(255, 70, 70))
			end
		end
	end

	function ae.getSilentTarget()
		return a3
	end

	function ae.getRageTarget()
		return a4
	end

	function ae.getRageStats()
		return a0
	end

	function ae.getAimState()
		return bb.state
	end

	function ae.isHooked()
		return a9
	end

	function ae.getShotLog()
		return a6
	end

	function ae.solveManipulationTest(bp, bq, br, bs)
		return aX(bp, bq, br, aH(), bs)
	end

	function ae.unload()
		a7 = true
		bm()
		bb:reset()
		a5 = nil
		a3 = nil
		a4 = nil
		if a9 and b and hookmetamethod then
			pcall(hookmetamethod, game, "__namecall", b)
			a9 = false
		end
		if aw then
			pcall(aw.Remove, aw)
			aw = nil
		end
		if ay then
			pcall(ay.Remove, ay)
			ay = nil
		end
		if az then
			pcall(az.Remove, az)
			az = nil
		end
		if aA then
			pcall(aA.Remove, aA)
			aA = nil
		end
		if aB then
			pcall(aB.Remove, aB)
			aB = nil
		end
		if ax then
			pcall(ax.Remove, ax)
			ax = nil
		end
	end
end

return ae
end function a.i()local ab=a.cache.i if not ab then ab={c=aa()}a.cache.i=ab end return ab.c end end do local function aa()
local ab = a.e()

local ac = {}

function ac.build(ad)
	local ae = ad.tv
	local af = ad.ov
	local ag = ad.Tabs
	local ah = ad.LocalPlayer
	local ai = ad.UserInputService

	local aj = ag.Combat:AddLeftGroupbox("Gun Mods")
	aj:AddToggle("norecoil", { Text = "Custom recoil", Default = false })
	aj:AddSlider("recoilside", { Text = "Recoil X", Default = 0, Min = 0, Max = 1, Rounding = 2 })
	aj:AddSlider("recoilup", { Text = "Recoil Y", Default = 0, Min = 0, Max = 1, Rounding = 2 })
	aj:AddToggle("nospread", { Text = "Custom spread", Default = false })
	aj:AddSlider("spreadscale", { Text = "Spread multiplier", Default = 0, Min = 0, Max = 1, Rounding = 2 })
	aj:AddToggle("fullaccuracy", { Text = "Force accuracy", Default = false })
	aj:AddToggle("firerateenabled", { Text = "Custom firerate", Default = false })
	aj:AddSlider("fireratemult", { Text = "Firerate", Default = 1.25, Min = 0.5, Max = 3, Rounding = 2, Suffix = "x" })
	aj:AddToggle("forceauto", { Text = "Force auto", Default = false })
	aj:AddToggle("instantreload", { Text = "Instant reload", Default = false })
	aj:AddSlider("reloadmult", { Text = "Reload speed", Default = 1, Min = 1, Max = 5, Rounding = 1, Suffix = "x" })
	aj:AddSlider("adsmult", { Text = "ADS speed", Default = 1, Min = 1, Max = 4, Rounding = 1, Suffix = "x" })
	aj:AddToggle("nokickback", { Text = "No kickback", Default = false })
	aj:AddToggle("noviewbob", { Text = "No viewbob", Default = false })
	aj:AddToggle("shootwhilerunning", { Text = "Run shoot", Default = false })

	local ak = ag.Combat:AddLeftGroupbox("Hitboxes")
	ak:AddToggle("hitboxexpand", { Text = "Head expander", Default = false })
	ak:AddSlider("hitboxsize", { Text = "Hitbox size", Default = 2.2, Min = 1.2, Max = 5, Rounding = 1, Suffix = " studs" })
	ak:AddToggle("hitboxdummies", { Text = "Include dummies", Default = true })

	local al = ag.Visuals:AddLeftGroupbox("Tracers")
	al:AddToggle("tracersenabled", { Text = "Tracers", Default = false })
	al:AddLabel("Color"):AddColorPicker("tracercolor", { Default = Color3.fromRGB(255, 255, 255), Title = "Tracer" })
	al:AddDropdown("tracermaterial", {
		Text = "Material",
		Values = { "Neon", "ForceField", "SmoothPlastic", "Plastic", "Glass", "Metal" },
		Default = 1,
		Multi = false,
	})
	al:AddDropdown("tracertexture", {
		Text = "Texture",
		Values = { "None", "Glow", "Lightning" },
		Default = 1,
		Multi = false,
	})
	al:AddSlider("tracersize", { Text = "Thickness", Default = 0.12, Min = 0.02, Max = 1, Rounding = 2 })
	al:AddSlider("tracertransparency", { Text = "Transparency", Default = 0.25, Min = 0, Max = 1, Rounding = 2 })
	al:AddSlider("tracerlifetime", { Text = "Lifetime", Default = 1, Min = 0.1, Max = 5, Rounding = 1, Suffix = "s" })

	
	local am = nil
	local an = 0
	local ao = setmetatable({}, { __mode = "k" })

	local function ap()
		local aq = os.clock()
		if am and rawget(am, "weapon") ~= nil and rawget(am, "data") ~= nil then
			local ar = ab.currentWeaponName()
			if not ar or ar == am.weapon or aq - an < 0.25 then
				return am
			end
		end
		if aq - an < 0.35 then
			return am
		end
		an = aq
		am = nil
		if filtergc then
			local ar = filtergc("table", { Keys = { "weapon", "data", "time", "side" } }, true)
			if type(ar) == "table" and rawget(ar, "data") and type(ar.data) == "table" and ar.data.Fire then
				am = ar
				return ar
			end
		end
		if getgc then
			for ar, as in ipairs(getgc(true)) do
				if type(as) == "table" and rawget(as, "weapon") ~= nil and rawget(as, "side") ~= nil and rawget(as, "time") ~= nil then
					local at = rawget(as, "data")
					if type(at) == "table" and rawget(at, "Fire") ~= nil then
						am = as
						return as
					end
				end
			end
		end
		return nil
	end

	local function aq(ar)
		local as = ao[ar]
		if not as then
			return
		end
		if as.origData and rawget(ar, "data") ~= as.origData then
			ar.data = as.origData
		end
		if as.origReloadRate ~= nil then
			ar.reloadRate = as.origReloadRate
		end
		if as.origAimRate ~= nil then
			ar.aimRate = as.origAimRate
		end
		ao[ar] = nil
	end

	local function ar()
		LPH_ATTRIBUTES(VM(NONE))
		if not ab.inMatch() then
			if am then
				aq(am)
				am = nil
			end
			return
		end
		local as = ap()
		if not as then
			return
		end

		local at = ao[as]
		if not at then
			at = {
				origData = as.data,
				origReloadRate = rawget(as, "reloadRate") or 1,
				origAimRate = rawget(as, "aimRate") or 1,
				clonedData = nil,
				lastRpm = nil,
				lastMode = nil,
			}
			ao[as] = at
		end

		
		local au = ae("firerateenabled", false)
		local av = ae("forceauto", false)
		local aw = at.origData and at.origData.Fire
		if aw then
			if au or av then
				local ax = au and math.clamp(tonumber(af("fireratemult", 1.25)) or 1.25, 0.5, 3) or 1
				local ay = (aw.RPM or 600) * ax
				local az = av and "Auto" or aw.Mode
				if not at.clonedData or at.lastRpm ~= ay or at.lastMode ~= az then
					local aA = table.clone(at.origData)
					local aB = table.clone(aw)
					aB.RPM = ay
					aB.Mode = az
					aA.Fire = aB
					at.clonedData = aA
					at.lastRpm = ay
					at.lastMode = az
				end
				if rawget(as, "data") ~= at.clonedData then
					as.data = at.clonedData
				end
			elseif at.clonedData then
				as.data = at.origData
				at.clonedData = nil
				at.lastRpm = nil
				at.lastMode = nil
			end
		end

		
		local ax = ae("instantreload", false) and 15 or math.clamp(tonumber(af("reloadmult", 1)) or 1, 1, 5)
		as.reloadRate = at.origReloadRate * ax
		if ae("instantreload", false) and type(as.reload) == "table" and as.reload.rate then
			as.reload.rate = math.max(as.reload.rate, 25)
		end

		
		local ay = math.clamp(tonumber(af("adsmult", 1)) or 1, 1, 4)
		as.aimRate = at.origAimRate * ay

		
		if ae("fullaccuracy", false) and type(as.cross) == "table" then
			as.cross.fire = 0
			as.cross.move = 0
		end

		
		if (ae("shootwhilerunning", false) or ae("ragebot", false))
			and (ai:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or ae("ragebot", false))
		then
			if rawget(as, "sprintOn") ~= nil then
				as.sprintOn = false
				as.sprintOff = -10
			end
		end

		
		if ae("noviewbob", false) and rawget(as, "shakeGo") ~= nil then
			as.shakeGo = 0
			as.shakeP = nil
		end
		if ae("nokickback", false) and rawget(as, "jolt") ~= nil then
			as.jolt = nil
		end
	end

	
	local as = false
	local at = ab.CrosshairView
	if at and type(at.spread) == "function" then
		local au
		au = ad.hook(at.spread, function(av, aw)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("fullaccuracy", false) then
				return 0
			end
			local ax = au(av, aw)
			if ae("nospread", false) then
				local ay = math.clamp(tonumber(af("spreadscale", 0)) or 0, 0, 1)
				return ax * ay
			end
			return ax
		end)
		as = true
	end

	local au = ab.SprintView
	if au and type(au.busy) == "function" then
		local av
		av = ad.hook(au.busy, function(aw)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("shootwhilerunning", false) or ae("ragebot", false) then
				return false
			end
			return av(aw)
		end)
	end
	if au and type(au.tilt) == "function" then
		local av
		av = ad.hook(au.tilt, function(aw)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("noviewbob", false) then
				return 0
			end
			return av(aw)
		end)
	end

	local av = ab.WalkView
	if av and type(av.apply) == "function" then
		local aw
		aw = ad.hook(av.apply, function(ax, ay, az, aA)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("noviewbob", false) then
				return ax
			end
			return aw(ax, ay, az, aA)
		end)
	end

	local aw = ab.ViewR6
	if aw and type(aw.Kick) == "function" then
		local ax
		ax = ad.hook(aw.Kick, function(ay, az)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("nokickback", false) then
				return
			end
			return ax(ay, az)
		end)
	end

	
	local ax = nil
	local ay, az = 0, 0
	local aA, aB = 0, 0

	function ac.recordPreRecoil()
		local aC = workspace.CurrentCamera
		if aC then
			ax = aC.CFrame.LookVector
		end
	end

	function ac.sampleRecoilAndCompensate(aC)
		LPH_ATTRIBUTES(VM(NONE))
		local aD = workspace.CurrentCamera
		if not aD or not ae("norecoil", false) or ai:GetFocusedTextBox() then
			ax = nil
			ay, az = 0, 0
			aA, aB = 0, 0
			return
		end
		if ah:GetAttribute("LobbyState") ~= "Match" or ah:GetAttribute("KillCamOn") == true then
			ax = nil
			ay, az = 0, 0
			return
		end

		local aE = aD.CFrame.LookVector
		local aF = ai.MouseBehavior
		local aG = aF == Enum.MouseBehavior.LockCenter or aF == Enum.MouseBehavior.LockCurrentPosition

		if aG and ax and mousemoverel then
			local aH = math.asin(math.clamp(aE.Y, -1, 1))
			local aI = math.asin(math.clamp(ax.Y, -1, 1))
			local aJ = aH - aI

			local aK = math.atan2(aE.X, -aE.Z)
			local aL = math.atan2(ax.X, -ax.Z)
			local aM = aK - aL
			if aM > math.pi then
				aM -= 2 * math.pi
			elseif aM < -math.pi then
				aM += 2 * math.pi
			end

			local aN = aJ - ay
			local aO = aM - az
			if aO > math.pi then
				aO -= 2 * math.pi
			elseif aO < -math.pi then
				aO += 2 * math.pi
			end
			ay = aJ
			az = aM

			local aP = 1 - math.clamp(tonumber(af("recoilside", 0)) or 0, 0, 1)
			local aQ = 1 - math.clamp(tonumber(af("recoilup", 0)) or 0, 0, 1)
			if (aP > 0.01 or aQ > 0.01) and (math.abs(aN) > 1e-4 or math.abs(aO) > 1e-4) and math.abs(aN) < 0.25 and math.abs(aO) < 0.25 then
				local aR = tonumber(ah:GetAttribute("MouseSens")) or 50
				local aS = math.clamp(tonumber(ah:GetAttribute("FieldOfView")) or 70, 60, 90)
				local aT = math.clamp(aD.FieldOfView / math.max(aS, 1), 0.25, 1.2)
				local aU = math.rad(0.005 * math.max(1, aR)) * aT
				local aV = (ah:GetAttribute("MouseInvertY") == true) and -1 or 1

				aA += (-aO * aP) / aU
				aB += (aN * aQ) / (aU * aV)

				local aW = aA >= 0 and math.floor(aA + 0.5) or math.ceil(aA - 0.5)
				local aX = aB >= 0 and math.floor(aB + 0.5) or math.ceil(aB - 0.5)
				if aW ~= 0 or aX ~= 0 then
					aA -= aW
					aB -= aX
					mousemoverel(aW, aX)
				end
			end
		else
			ay, az = 0, 0
			aA, aB = 0, 0
		end
	end

	
	local aC = {}
	local function aD()
		local aE = workspace.CurrentCamera
		if not aE then
			return nil
		end
		local aF = aE:FindFirstChild("VaultTracers")
		if not aF then
			aF = Instance.new("Folder")
			aF.Name = "VaultTracers"
			aF.Parent = aE
		end
		return aF
	end

	function ac.spawnTracer(aE, aF)
		LPH_ATTRIBUTES(VM(NONE))
		if not ae("tracersenabled", false) then
			return
		end
		if typeof(aE) ~= "Vector3" or typeof(aF) ~= "Vector3" then
			return
		end
		local aG = (aE - aF).Magnitude
		if aG <= 0.1 or aG > 5000 then
			return
		end
		local aH = aD()
		if not aH then
			return
		end

		local aI = tonumber(af("tracersize", 0.12)) or 0.12
		local aJ = af("tracermaterial", "Neon")
		local aK = Instance.new("Part")
		aK.Anchored = true
		aK.CanCollide = false
		aK.CanQuery = false
		aK.CanTouch = false
		aK.CastShadow = false
		aK.Material = Enum.Material[aJ] or Enum.Material.Neon
		aK.Color = af("tracercolor", Color3.fromRGB(255, 255, 255))
		aK.Transparency = tonumber(af("tracertransparency", 0.25)) or 0.25
		aK.Size = Vector3.new(aI, aI, aG)
		aK.CFrame = CFrame.lookAt((aE + aF) * 0.5, aF)

		local aL = af("tracertexture", "None")
		if aL == "Glow" then
			local aM = Instance.new("PointLight")
			aM.Brightness = 2
			aM.Range = 10
			aM.Color = aK.Color
			aM.Parent = aK
		elseif aL == "Lightning" then
			local aM = Instance.new("Texture")
			aM.Texture = "rbxassetid://10850031522"
			aM.Face = Enum.NormalId.Front
			aM.StudsPerTileU = 2
			aM.StudsPerTileV = 2
			aM.Parent = aK
		end

		aK.Parent = aH
		aC[#aC + 1] = {
			part = aK,
			t0 = os.clock(),
			life = math.max(0.05, tonumber(af("tracerlifetime", 1)) or 1),
			baseT = aK.Transparency,
		}
	end

	local function aE()
		for aF, aG in ipairs(aC) do
			if aG.part and aG.part.Parent then
				aG.part:Destroy()
			end
		end
		table.clear(aC)
	end

	function ac.updateTracers()
		LPH_ATTRIBUTES(VM(NONE))
		if not ae("tracersenabled", false) then
			if #aC > 0 then
				aE()
			end
			return
		end
		local aF = os.clock()
		for aG = #aC, 1, -1 do
			local aH = aC[aG]
			if not aH.part or not aH.part.Parent or aF - aH.t0 >= aH.life then
				if aH.part and aH.part.Parent then
					aH.part:Destroy()
				end
				table.remove(aC, aG)
			else
				local aI = (aF - aH.t0) / aH.life
				aH.part.Transparency = aH.baseT + (1 - aH.baseT) * aI
			end
		end
	end

	
	local aF = setmetatable({}, { __mode = "k" })

	local function aG()
		for aH, aI in pairs(aF) do
			if typeof(aH) == "Instance" and aH.Parent then
				pcall(function()
					aH.Size = aI
				end)
			end
		end
		table.clear(aF)
	end

	function ac.refreshHitboxes()
		LPH_ATTRIBUTES(VM(NONE))
		if not ae("hitboxexpand", false) then
			aG()
			return
		end
		local aH = math.clamp(tonumber(af("hitboxsize", 2.2)) or 2.2, 1.2, 5)
		local aI = Vector3.new(aH, aH, aH)
		local aJ = {}
		local aK = ab.collectTargets({
			players = true,
			dummies = ae("hitboxdummies", true),
			ignoreTeam = ae("ignoreteam", false),
		})
		for aL, aM in ipairs(aK) do
			local aN = ab.getHead(aM.model)
			if aN and aN:IsA("BasePart") then
				aJ[aN] = true
				if not aF[aN] then
					aF[aN] = aN.Size
				end
				if (aN.Size - aI).Magnitude > 0.01 then
					aN.Size = aI
				end
			end
		end
		for aL, aM in pairs(aF) do
			if not aJ[aL] then
				if typeof(aL) == "Instance" and aL.Parent then
					pcall(function()
						aL.Size = aM
					end)
				end
				aF[aL] = nil
			end
		end
	end

	local aH = 0
	function ac.step()
		ar()
		ac.updateTracers()
		local aI = os.clock()
		if aI - aH >= 0.15 then
			aH = aI
			ac.refreshHitboxes()
		end
	end

	function ac.isSpreadHooked()
		return as
	end

	function ac.unload()
		for aI in pairs(ao) do
			aq(aI)
		end
		aE()
		local aI = workspace.CurrentCamera
		local aJ = aI and aI:FindFirstChild("VaultTracers")
		if aJ then
			aJ:Destroy()
		end
		aG()
	end
end

return ac
end function a.j()local ab=a.cache.j if not ab then ab={c=aa()}a.cache.j=ab end return ab.c end end do local function aa()
local ab = a.e()

local ac = {}

local ad = {
	"Aiming",
	"Reloading",
	"Crouched",
	"Shield",
	"Session Time",
}

local ae = { "ForceField", "Neon", "SmoothPlastic", "Plastic", "Glass", "Metal" }
local af = {
	Default = nil,
	Night = "rbxassetid://12064107",
	Nebula = "rbxassetid://159454286",
	Sunset = "rbxassetid://151165214",
}

local ag = {
	["Left Arm"] = true,
	["Right Arm"] = true,
	FP_ArmL = true,
	FP_ArmR = true,
	FP_HandL = true,
	FP_HandR = true,
	LeftUpperArm = true,
	LeftLowerArm = true,
	LeftHand = true,
	RightUpperArm = true,
	RightLowerArm = true,
	RightHand = true,
}

local ah = {
	HumanoidRootPart = true,
	Muzzle = true,
	Holo_Glass = true,
	Holo_Reticle = true,
	Scope15_Glass = true,
	Scope15_Reticle = true,
	Acog_Glass = true,
	Acog_Reticle = true,
	Scope3_Glass = true,
	Scope3_Reticle = true,
	Scope4_Glass = true,
	Scope4_Reticle = true,
}

function ac.build(ai)
	local aj = ai.tv
	local ak = ai.ov
	local al = ai.Tabs
	local am = ai.LocalPlayer
	local an = ai.Lighting
	local ao = ai.ESP
	local ap

	if ao and ao.Load then
		pcall(function()
			ao:Load({
				Enabled = false,
				Players = false,
				LocalPlayer = false,
			})
			ap = ao:GetConfig()
		end)
	end

	local aq = al.ESP:AddLeftGroupbox("Main")
	aq:AddToggle("ESPMaster", { Text = "Enabled", Default = false })
	aq:AddToggle("ESPDummies", { Text = "Dummies", Default = true })
	aq:AddToggle("ESPIgnoreTeam", { Text = "Ignore team", Default = false })
	aq:AddSlider("ESPMaxDistance", { Text = "Max distance", Default = 0, Min = 0, Max = 1500, Rounding = 0, Suffix = " studs" })
	aq:AddToggle("ESPSoundAlerts", { Text = "Gunshot alerts", Default = false })

	local ar = al.ESP:AddLeftGroupbox("Boxes")
	ar:AddToggle("ESPBoxes", { Text = "Boxes", Default = true })
	ar:AddDropdown("ESPBoxType", { Text = "Box type", Values = { "Normal", "Corner" }, Default = 1, Multi = false })
	ar:AddLabel("Box color"):AddColorPicker("ESPBoxColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Box color" })
	ar:AddSlider("ESPBoxThickness", { Text = "Box thickness", Default = 1, Min = 1, Max = 6, Rounding = 0 })
	ar:AddToggle("ESPBoxOutline", { Text = "Box outline", Default = true })
	ar:AddLabel("Outline color"):AddColorPicker("ESPBoxOutlineColor", { Default = Color3.fromRGB(0, 0, 0), Title = "Outline color" })
	ar:AddToggle("ESPBoxFill", { Text = "Box fill", Default = false })
	ar:AddLabel("Fill color"):AddColorPicker("ESPBoxFillColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Fill color" })
	ar:AddSlider("ESPBoxFillTransparency", { Text = "Fill transparency", Default = 0.9, Min = 0, Max = 1, Rounding = 2 })

	local as = al.ESP:AddLeftGroupbox("Chams")
	as:AddToggle("ESPChams", { Text = "Chams", Default = false })
	as:AddDropdown("ESPChamsType", { Text = "Chams type", Values = { "Highlight", "Adornment" }, Default = 1, Multi = false })
	as:AddLabel("Fill color"):AddColorPicker("ESPChamsFill", { Default = Color3.fromRGB(59, 144, 204), Title = "Cham fill" })
	as:AddSlider("ESPChamsFillT", { Text = "Fill transparency", Default = 0.6, Min = 0, Max = 1, Rounding = 2 })
	as:AddLabel("Outline color"):AddColorPicker("ESPChamsOutline", { Default = Color3.fromRGB(255, 255, 255), Title = "Cham outline" })
	as:AddSlider("ESPChamsOutlineT", { Text = "Outline transparency", Default = 0, Min = 0, Max = 1, Rounding = 2 })
	as:AddToggle("ESPChamsVisible", { Text = "Visible check", Default = false })

	local at = al.ESP:AddRightGroupbox("Names & Info")
	at:AddToggle("ESPNames", { Text = "Names", Default = true })
	at:AddLabel("Name color"):AddColorPicker("ESPNameColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Name color" })
	at:AddSlider("ESPTextSize", { Text = "Text size", Default = 12, Min = 6, Max = 28, Rounding = 0 })
	at:AddToggle("ESPTextOutline", { Text = "Text outline", Default = true })
	at:AddToggle("ESPDistance", { Text = "Distance", Default = false })
	at:AddLabel("Distance color"):AddColorPicker("ESPDistanceColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Distance color" })
	at:AddToggle("ESPWeapon", { Text = "Weapon", Default = false })
	at:AddToggle("ESPHealth", { Text = "Health bar", Default = true })
	at:AddToggle("ESPSkeleton", { Text = "Skeleton", Default = false })
	at:AddLabel("Skeleton color"):AddColorPicker("ESPSkeletonColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Skeleton color" })

	local au = al.ESP:AddRightGroupbox("Flags")
	au:AddToggle("ESPFlags", { Text = "Flags", Default = false })
	au:AddDropdown("ESPFlagList", {
		Text = "Shown flags",
		Values = ad,
		Default = { "Aiming", "Reloading", "Shield" },
		Multi = true,
	})
	au:AddDropdown("ESPFlagSide", { Text = "Side", Values = { "Right", "Left" }, Default = 1, Multi = false })
	au:AddLabel("Info color"):AddColorPicker("ESPFlagColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Info flags" })
	au:AddLabel("State color"):AddColorPicker("ESPFlagState", { Default = Color3.fromRGB(255, 200, 90), Title = "State flags" })

	local av = al.ESP:AddRightGroupbox("Arrows")
	av:AddToggle("ESPArrows", { Text = "Off-screen arrows", Default = false })
	av:AddLabel("Arrow color"):AddColorPicker("ESPArrowColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Arrow color" })
	av:AddSlider("ESPArrowSize", { Text = "Arrow size", Default = 14, Min = 8, Max = 40, Rounding = 0 })

	
	local aw = al.Visuals:AddLeftGroupbox("Lighting")
	aw:AddToggle("fullbright", { Text = "Fullbright", Default = false })
	aw:AddToggle("customlighting", { Text = "Custom lighting", Default = false })
	aw:AddToggle("worldshadows", { Text = "Global shadows", Default = false })
	aw:AddSlider("worldbrightness", { Text = "Brightness", Default = 3, Min = 0, Max = 10, Rounding = 1 })
	aw:AddSlider("worldexposure", { Text = "Exposure", Default = 0.2, Min = -2, Max = 3, Rounding = 2 })
	aw:AddSlider("worldclock", { Text = "Clock time", Default = 12, Min = 0, Max = 24, Rounding = 1 })
	aw:AddLabel("Ambient"):AddColorPicker("worldambient", { Default = Color3.fromRGB(255, 255, 255), Title = "Ambient" })
	aw:AddLabel("Outdoor ambient"):AddColorPicker("worldoutdoor", { Default = Color3.fromRGB(255, 255, 255), Title = "Outdoor ambient" })
	aw:AddLabel("Color shift"):AddColorPicker("worldcolorshift", { Default = Color3.fromRGB(255, 255, 255), Title = "Color shift" })
	aw:AddToggle("noatmohaze", { Text = "Remove haze & night tint", Default = false })
	aw:AddToggle("customsky", { Text = "Custom sky", Default = false })
	aw:AddDropdown("skybox", {
		Text = "Skybox",
		Values = { "Default", "Night", "Nebula", "Sunset" },
		Default = 1,
		Multi = false,
	})

	local ax = al.Visuals:AddLeftGroupbox("Camera")
	ax:AddToggle("nofovoverride", { Text = "Custom FOV", Default = false })
	ax:AddSlider("customfov", { Text = "FOV", Default = 90, Min = 60, Max = 120, Rounding = 0 })
	ax:AddToggle("nozoomfov", { Text = "Disable zoom FOV", Default = false })

	local ay = al.Visuals:AddRightGroupbox("Gun Chams")
	ay:AddToggle("wepchams", { Text = "Enabled", Default = false })
	ay:AddDropdown("wepmaterial", { Text = "Material", Values = ae, Default = 1, Multi = false })
	ay:AddLabel("Color"):AddColorPicker("wepchamcolor", { Default = Color3.fromRGB(165, 210, 255), Title = "Gun chams" })
	ay:AddSlider("weptransparency", { Text = "Transparency", Default = 0.25, Min = 0, Max = 0.95, Rounding = 2 })
	ay:AddToggle("wepnotex", { Text = "Override weapon skin", Default = true })

	local az = al.Visuals:AddRightGroupbox("Arms & Body Chams")
	az:AddToggle("vmchams", { Text = "Arms chams", Default = false })
	az:AddDropdown("vmmaterial", { Text = "Arms material", Values = ae, Default = 1, Multi = false })
	az:AddLabel("Arms color"):AddColorPicker("vmchamcolor", { Default = Color3.fromRGB(95, 165, 255), Title = "Arms chams" })
	az:AddSlider("vmtransparency", { Text = "Arms transparency", Default = 0.3, Min = 0, Max = 0.95, Rounding = 2 })
	az:AddToggle("bodychams", { Text = "Character body chams", Default = false })
	az:AddDropdown("bodymaterial", { Text = "Body material", Values = ae, Default = 1, Multi = false })
	az:AddLabel("Body color"):AddColorPicker("bodychamcolor", { Default = Color3.fromRGB(95, 165, 255), Title = "Body chams" })
	az:AddSlider("bodytransparency", { Text = "Body transparency", Default = 0.3, Min = 0, Max = 0.95, Rounding = 2 })

	local function aA(aB, aC)
		LPH_ATTRIBUTES(VM(NONE))
		local aD = ak("ESPFlagList", {})
		if type(aD) ~= "table" then
			return {}
		end
		local aE = {}
		local aF = ak("ESPFlagColor", Color3.fromRGB(255, 255, 255))
		local aG = ak("ESPFlagState", Color3.fromRGB(255, 200, 90))
		if aD.Aiming and aB:GetAttribute("Aim3P") == true then
			aE[#aE + 1] = { text = "ADS", color = aG }
		end
		if aD.Reloading and aB:GetAttribute("Reload3P") == true then
			aE[#aE + 1] = { text = "Reload", color = aG }
		end
		if aD.Crouched and aB:GetAttribute("Crouch3P") == true then
			aE[#aE + 1] = { text = "Crouch", color = aF }
		end
		if aD.Shield and aB:GetAttribute("Weapon3P") == "SHIELD" then
			aE[#aE + 1] = { text = "Shield", color = aG }
		end
		if aD["Session Time"] and aC then
			local aH, aI = ab.sessionTime(aC)
			aE[#aE + 1] = { text = (aI and ">" or "") .. ab.formatTime(aH), color = aF }
		end
		return aE
	end

	
	local aB = nil
	local function aC()
		if aB then
			return
		end
		aB = {
			Brightness = an.Brightness,
			ClockTime = an.ClockTime,
			GlobalShadows = an.GlobalShadows,
			Ambient = an.Ambient,
			OutdoorAmbient = an.OutdoorAmbient,
			ColorShift_Top = an.ColorShift_Top,
			ExposureCompensation = an.ExposureCompensation,
		}
	end
	local function aD()
		if not aB then
			return
		end
		an.Brightness = aB.Brightness
		an.ClockTime = aB.ClockTime
		an.GlobalShadows = aB.GlobalShadows
		an.Ambient = aB.Ambient
		an.OutdoorAmbient = aB.OutdoorAmbient
		an.ColorShift_Top = aB.ColorShift_Top
		an.ExposureCompensation = aB.ExposureCompensation
		aB = nil
	end

	local aE = nil
	local function aF()
		if not aE then
			return
		end
		local aG = an:FindFirstChildOfClass("Sky")
		if aG then
			aG.SkyboxBk = aE.Bk
			aG.SkyboxDn = aE.Dn
			aG.SkyboxFt = aE.Ft
			aG.SkyboxLf = aE.Lf
			aG.SkyboxRt = aE.Rt
			aG.SkyboxUp = aE.Up
		end
		aE = nil
	end

	local aG = an:FindFirstChildOfClass("Atmosphere")
	local aH = aG and aG.Density
	local aI = aG and aG.Haze
	local aJ = an:FindFirstChild("SiegeGrade")
	local aK = aJ and aJ.Enabled
	local aL = false
	local aM = false
	local aN = nil

	
	local aO = setmetatable({}, { __mode = "k" })
	local aP = setmetatable({}, { __mode = "k" })

	local function aQ(aR)
		if ah[aR.Name] then
			return true
		end
		if string.find(aR.Name, "Reticle", 1, true) or string.find(aR.Name, "Glass", 1, true) then
			return true
		end
		return false
	end

	local function aR(aS, aT, aU, aV, aW, aX)
		if aQ(aS) then
			return
		end
		local aY = aO[aS]
		if not aY then
			if aS.Transparency >= 0.99 then
				return
			end
			aO[aS] = {
				Material = aS.Material,
				Color = aS.Color,
				Transparency = aS.Transparency,
				LocalTransparencyModifier = aS.LocalTransparencyModifier,
				TextureID = aS:IsA("MeshPart") and aS.TextureID or nil,
				useLocal = aX == true,
			}
		end
		if aW then
			for aZ, a_ in ipairs(aS:GetChildren()) do
				if a_:IsA("SurfaceAppearance") then
					aP[a_] = aS
					a_.Parent = nil
				end
			end
			if aS:IsA("MeshPart") and aS.TextureID ~= "" then
				aS.TextureID = ""
			end
		end
		if aS.Material ~= aT then
			aS.Material = aT
		end
		if aS.Color ~= aU then
			aS.Color = aU
		end
		if aX then
			if aS.LocalTransparencyModifier ~= aV then
				aS.LocalTransparencyModifier = aV
			end
		else
			if aS.Transparency ~= aV then
				aS.Transparency = aV
			end
		end
	end

	local function aS(aT)
		local aU = aO[aT]
		if not aU then
			return
		end
		aO[aT] = nil
		if typeof(aT) == "Instance" and aT.Parent then
			aT.Material = aU.Material
			aT.Color = aU.Color
			if aU.useLocal then
				aT.LocalTransparencyModifier = aU.LocalTransparencyModifier
			else
				aT.Transparency = aU.Transparency
			end
			if aU.TextureID ~= nil and aT:IsA("MeshPart") then
				aT.TextureID = aU.TextureID
			end
		end
	end

	local function aT(aU)
		for aV, aW in ipairs(aU) do
			aS(aW)
		end
	end

	local function aU()
		local aV, aW = {}, {}
		local aX = am:FindFirstChildOfClass("PlayerGui")
		if not aX then
			return aV, aW
		end

		
		local aY = aX:FindFirstChild("FirstPersonView")
		local aZ = aY and aY:FindFirstChild("View") and aY.View:FindFirstChildOfClass("WorldModel")
		if aZ then
			local a_ = aZ:FindFirstChild("Arms")
			if a_ then
				for a0, a1 in ipairs(a_:GetDescendants()) do
					if a1:IsA("BasePart") then
						aW[#aW + 1] = a1
					end
				end
			end
			local a0 = aZ:FindFirstChild("Gun")
			if a0 then
				for a1, a2 in ipairs(a0:GetDescendants()) do
					if a2:IsA("BasePart") then
						aV[#aV + 1] = a2
					end
				end
			end
		end

		
		local a_ = aX:FindFirstChild("FirstPersonViewR6")
		local a0 = a_ and a_:FindFirstChild("View") and a_.View:FindFirstChildOfClass("WorldModel")
		local a1 = a0 and a0:FindFirstChild("ViewmodelR6")
		if a1 then
			for a2, a3 in ipairs(a1:GetChildren()) do
				if a3:IsA("BasePart") then
					if ag[a3.Name] then
						aW[#aW + 1] = a3
					else
						aV[#aV + 1] = a3
					end
				elseif a3:IsA("Model") then
					local a4 = (a3.Name == "Arms" or a3.Name == "AvatarArms") and aW or aV
					for a5, a6 in ipairs(a3:GetDescendants()) do
						if a6:IsA("BasePart") then
							a4[#a4 + 1] = a6
						end
					end
				end
			end
		end

		return aV, aW
	end

	local function aV()
		local aW = {}
		local aX = am.Character
		if aX then
			for aY, aZ in ipairs(aX:GetDescendants()) do
				if aZ:IsA("BasePart") and not aZ:IsDescendantOf(aX:FindFirstChild("Head") or aX) then
					aW[#aW + 1] = aZ
				elseif aZ:IsA("BasePart") and aZ.Parent == aX then
					aW[#aW + 1] = aZ
				end
			end
		end
		return aW
	end

	local function aW()
		for aX, aY in pairs(aP) do
			if typeof(aX) == "Instance" and typeof(aY) == "Instance" and aY.Parent then
				aX.Parent = aY
			end
		end
		table.clear(aP)
	end

	local function aX()
		local aY = {}
		for aZ in pairs(aO) do
			aY[#aY + 1] = aZ
		end
		for aZ, a_ in ipairs(aY) do
			aS(a_)
		end
		aW()
	end

	local function aY()
		LPH_ATTRIBUTES(VM(NONE))
		local aZ = aj("wepchams", false)
		local a_ = aj("vmchams", false)
		local a0 = aj("bodychams", false)

		if not aZ and not a_ and not a0 then
			if next(aO) ~= nil or next(aP) ~= nil then
				aX()
			end
			return
		end

		local a1, a2 = aU()
		local a3 = aV()

		if aZ then
			local a4 = Enum.Material[ak("wepmaterial", "ForceField")] or Enum.Material.ForceField
			local a5 = ak("wepchamcolor", Color3.fromRGB(165, 210, 255))
			local a6 = tonumber(ak("weptransparency", 0.25)) or 0.25
			local a7 = aj("wepnotex", true)
			for a8, a9 in ipairs(a1) do
				aR(a9, a4, a5, a6, a7, false)
			end
		else
			aT(a1)
			for a4, a5 in pairs(aP) do
				local a6 = false
				for a7, a8 in ipairs(a1) do
					if a8 == a5 then
						a6 = true
						break
					end
				end
				if a6 then
					if typeof(a5) == "Instance" and a5.Parent then
						a4.Parent = a5
					end
					aP[a4] = nil
				end
			end
		end

		if a_ then
			local a4 = Enum.Material[ak("vmmaterial", "ForceField")] or Enum.Material.ForceField
			local a5 = ak("vmchamcolor", Color3.fromRGB(95, 165, 255))
			local a6 = tonumber(ak("vmtransparency", 0.3)) or 0.3
			for a7, a8 in ipairs(a2) do
				aR(a8, a4, a5, a6, true, false)
			end
		else
			aT(a2)
		end

		if a0 then
			local a4 = Enum.Material[ak("bodymaterial", "ForceField")] or Enum.Material.ForceField
			local a5 = ak("bodychamcolor", Color3.fromRGB(95, 165, 255))
			local a6 = tonumber(ak("bodytransparency", 0.3)) or 0.3
			for a7, a8 in ipairs(a3) do
				aR(a8, a4, a5, a6, false, true)
			end
		else
			aT(a3)
		end
	end

	
	local aZ = {}
	local a_ = {}
	local a0 = nil
	if ab.GunFxRemote and ab.GunFxRemote:IsA("RemoteEvent") then
		a0 = ab.GunFxRemote.OnClientEvent:Connect(function(a1, a2)
			if a1 and a1 == am.Character then
				return
			end
			if typeof(a2) == "Vector3" then
				aZ[#aZ + 1] = { pos = a2, t = os.clock() }
				if #aZ > 12 then
					table.remove(aZ, 1)
				end
			end
		end)
	end

	function ac.applyESP()
		if not ap then
			return
		end
		local a1 = aj("ESPMaster", false)
		ap.Enabled = a1
		ap.Players = false
		ap.LocalPlayer = false
		ap.MaxDistance = tonumber(ak("ESPMaxDistance", 0)) or 0
		ap.FlagProvider = aj("ESPFlags", false) and aA or nil

		local a2 = aj("ESPIgnoreTeam", false)
		local a3 = aj("ESPDummies", true)
		ap.CollectTargets = function(a4)
			if not a1 then
				return
			end
			local a5 = ab.collectTargets({
				players = true,
				dummies = a3,
				ignoreTeam = a2,
			})
			for a6, a7 in ipairs(a5) do
				local a8 = a7.model
				local a9 = a7.player and a7.player.DisplayName or a8.Name
				a4[a8] = {
					name = a9,
					owner = a7.player,
					Cheap = false,
				}
			end
		end

		ap.Boxes = aj("ESPBoxes", true)
		ap.BoxType = ak("ESPBoxType", "Normal")
		ap.BoxColor = ak("ESPBoxColor", Color3.fromRGB(255, 255, 255))
		ap.BoxThickness = tonumber(ak("ESPBoxThickness", 1)) or 1
		if ap.Outlines then
			ap.Outlines.Style = aj("ESPBoxOutline", true) and "Full" or "None"
			ap.Outlines.Color = ak("ESPBoxOutlineColor", Color3.fromRGB(0, 0, 0))
		end
		if ap.BoxFill then
			ap.BoxFill.Enabled = aj("ESPBoxFill", false)
			ap.BoxFill.Color = ak("ESPBoxFillColor", Color3.fromRGB(255, 255, 255))
			ap.BoxFill.Transparency = tonumber(ak("ESPBoxFillTransparency", 0.9)) or 0.9
		end
		if ap.Chams then
			ap.Chams.Enabled = aj("ESPChams", false)
			ap.Chams.Type = ak("ESPChamsType", "Highlight")
			ap.Chams.Highlight.FillColor = ak("ESPChamsFill", Color3.fromRGB(59, 144, 204))
			ap.Chams.Highlight.FillTransparency = tonumber(ak("ESPChamsFillT", 0.6)) or 0.6
			ap.Chams.Highlight.OutlineColor = ak("ESPChamsOutline", Color3.fromRGB(255, 255, 255))
			ap.Chams.Highlight.OutlineTransparency = tonumber(ak("ESPChamsOutlineT", 0)) or 0
			ap.Chams.Highlight.VisibleCheck = aj("ESPChamsVisible", false)
		end

		ap.Names = aj("ESPNames", true)
		ap.TextColor = ak("ESPNameColor", Color3.fromRGB(255, 255, 255))
		ap.TextSize = tonumber(ak("ESPTextSize", 12)) or 12
		ap.TextOutline = aj("ESPTextOutline", true)
		if ap.Distance then
			ap.Distance.Enabled = aj("ESPDistance", false)
			ap.Distance.Color = ak("ESPDistanceColor", Color3.fromRGB(255, 255, 255))
			ap.Distance.TextSize = ap.TextSize
		end
		if ap.Weapon then
			ap.Weapon.Enabled = aj("ESPWeapon", false)
			ap.Weapon.TextSize = ap.TextSize
			ap.Weapon.UseToolFallback = true
		end
		if ap.HealthBar then
			ap.HealthBar.Enabled = aj("ESPHealth", true)
			ap.HealthBar.Source = "Humanoid"
		end
		if ap.Skeleton then
			ap.Skeleton.Enabled = aj("ESPSkeleton", false)
			ap.Skeleton.Color = ak("ESPSkeletonColor", Color3.fromRGB(255, 255, 255))
		end
		if ap.Flags then
			ap.Flags.Enabled = aj("ESPFlags", false)
			ap.Flags.Position = ak("ESPFlagSide", "Right")
		end
		if ap.OffScreenArrows then
			ap.OffScreenArrows.Enabled = aj("ESPArrows", false)
			ap.OffScreenArrows.Color = ak("ESPArrowColor", Color3.fromRGB(255, 255, 255))
			ap.OffScreenArrows.Size = tonumber(ak("ESPArrowSize", 14)) or 14
		end
	end

	local a1 = 0
	function ac.step()
		LPH_ATTRIBUTES(VM(NONE))
		local a2 = os.clock()
		if a2 - a1 >= 0.2 then
			a1 = a2
			ac.applyESP()
			aY()
		end

		local a3 = aj("fullbright", false)
		local a4 = aj("customlighting", false)
		if a3 or a4 then
			aC()
			if a4 then
				an.Brightness = tonumber(ak("worldbrightness", 3)) or 3
				an.ClockTime = tonumber(ak("worldclock", 12)) or 12
				an.GlobalShadows = aj("worldshadows", false)
				an.Ambient = ak("worldambient", Color3.fromRGB(255, 255, 255))
				an.OutdoorAmbient = ak("worldoutdoor", Color3.fromRGB(255, 255, 255))
				an.ColorShift_Top = ak("worldcolorshift", Color3.fromRGB(255, 255, 255))
				an.ExposureCompensation = tonumber(ak("worldexposure", 0.2)) or 0.2
			end
			if a3 then
				an.Ambient = Color3.fromRGB(220, 220, 220)
				an.OutdoorAmbient = Color3.fromRGB(220, 220, 220)
				an.Brightness = math.max(3.5, an.Brightness)
				an.ExposureCompensation = math.max(0.4, an.ExposureCompensation)
				an.GlobalShadows = false
			end
		elseif aB then
			aD()
		end

		if aj("noatmohaze", false) then
			if not aL then
				aG = an:FindFirstChildOfClass("Atmosphere")
				aH = aG and aG.Density
				aI = aG and aG.Haze
				aJ = an:FindFirstChild("SiegeGrade")
				aK = aJ and aJ.Enabled
				aL = true
			end
			if aG and aG.Parent then
				aG.Density = 0
				aG.Haze = 0
			end
			if aJ and aJ.Parent then
				aJ.Enabled = false
			end
		elseif aL then
			aL = false
			if aG and aG.Parent and aH then
				aG.Density = aH
				aG.Haze = aI or 0
			end
			if aJ and aJ.Parent and aK ~= nil then
				aJ.Enabled = aK
			end
		end

		if aj("customsky", false) then
			local a5 = af[ak("skybox", "Default")]
			local a6 = an:FindFirstChildOfClass("Sky")
			if a6 and a5 then
				if not aE then
					aE = {
						Bk = a6.SkyboxBk,
						Dn = a6.SkyboxDn,
						Ft = a6.SkyboxFt,
						Lf = a6.SkyboxLf,
						Rt = a6.SkyboxRt,
						Up = a6.SkyboxUp,
					}
				end
				a6.SkyboxBk, a6.SkyboxDn, a6.SkyboxFt, a6.SkyboxLf, a6.SkyboxRt, a6.SkyboxUp = a5, a5, a5, a5, a5, a5
			elseif not a5 then
				aF()
			end
		elseif aE then
			aF()
		end
	end

	function ac.postCamStep()
		LPH_ATTRIBUTES(VM(NONE))
		local a2 = workspace.CurrentCamera
		if a2 then
			local a3 = aj("nofovoverride", false)
			if a3 then
				if not aM then
					aN = a2.FieldOfView
					aM = true
				end
				local a4 = math.clamp(tonumber(ak("customfov", 90)) or 90, 60, 120)
				if aj("nozoomfov", false) or am:GetAttribute("FPAimK") == nil or am:GetAttribute("FPAimK") < 0.05 then
					a2.FieldOfView = a4
				end
			elseif aM then
				aM = false
				if aN then
					a2.FieldOfView = aN
					aN = nil
				end
			end
		end

		local a3 = aj("ESPSoundAlerts", false) and Drawing and a2
		local a4 = os.clock()
		for a5 = #aZ, 1, -1 do
			if a4 - aZ[a5].t > 2.0 then
				table.remove(aZ, a5)
			end
		end
		if a3 then
			for a5, a6 in ipairs(aZ) do
				local a7, a8 = a2:WorldToViewportPoint(a6.pos)
				local a9 = a_[a5]
				if not a9 then
					local b, ba = pcall(Drawing.new, "Circle")
					if b then
						ba.Filled = false
						ba.Thickness = 1.5
						ba.Color = Color3.fromRGB(255, 190, 75)
						a_[a5] = ba
						a9 = ba
					end
				end
				if a9 then
					if a8 and a7.Z > 0 then
						local b = (a4 - a6.t) / 2.0
						a9.Position = Vector2.new(a7.X, a7.Y)
						a9.Radius = 6 + b * 14
						a9.Transparency = math.clamp(1 - b, 0, 1)
						a9.Visible = true
					else
						a9.Visible = false
					end
				end
			end
			for a5 = #aZ + 1, #a_ do
				a_[a5].Visible = false
			end
		else
			for a5, a6 in ipairs(a_) do
				a6.Visible = false
			end
		end
	end

	function ac.applyChams()
		aY()
	end

	function ac.unload()
		if a0 then
			a0:Disconnect()
			a0 = nil
		end
		for a2, a3 in ipairs(a_) do
			pcall(a3.Remove, a3)
		end
		table.clear(a_)
		aX()
		aD()
		aF()
		if aL then
			if aG and aG.Parent and aH then
				aG.Density = aH
				aG.Haze = aI or 0
			end
			if aJ and aJ.Parent and aK ~= nil then
				aJ.Enabled = aK
			end
		end
		if aM and aN and workspace.CurrentCamera then
			workspace.CurrentCamera.FieldOfView = aN
		end
	end
end

return ac
end function a.k()local ab=a.cache.k if not ab then ab={c=aa()}a.cache.k=ab end return ab.c end end do local function aa()
local ab = game:GetService("Players")
local ac = game:GetService("TeleportService")
local ad = game:GetService("UserInputService")
local ae = game:GetService("VirtualUser")

local af = {}

function af.build(ag)
	local ah = ag.tv
	local ai = ag.ov
	local aj = ag.Tabs
	local ak = ag.LocalPlayer

	local al = aj.Misc:AddLeftGroupbox("Movement")
	al:AddToggle("speedmod", { Text = "Speed", Default = false })
	al:AddSlider("walkspeed", { Text = "Walk speed", Default = 20, Min = 12, Max = 36, Rounding = 1 })
	al:AddToggle("bhop", { Text = "Bunnyhop", Default = false })
	al:AddToggle("jumpmod", { Text = "Jump power", Default = false })
	al:AddSlider("jumppower", { Text = "Power", Default = 50, Min = 35, Max = 85, Rounding = 0 })

	local am = aj.Misc:AddRightGroupbox("General")
	am:AddToggle("antiafk", { Text = "Anti-AFK", Default = true })
	am:AddButton({
		Text = "Rejoin",
		Func = function()
			if ag.notify then
				ag.notify("Rejoining...")
			end
			if #game.JobId > 0 then
				pcall(ac.TeleportToPlaceInstance, ac, game.PlaceId, game.JobId, ak)
			else
				pcall(ac.Teleport, ac, game.PlaceId, ak)
			end
		end,
	})

	local an = ak.Idled:Connect(function()
		if ah("antiafk", true) and ae then
			pcall(function()
				ae:CaptureController()
				ae:ClickButton2(Vector2.new())
			end)
		end
	end)

	local ao = nil
	local ap = false

	function af.postCamStep()
		LPH_ATTRIBUTES(VM(NONE))
		local aq = ak.Character
		local ar = aq and aq:FindFirstChildOfClass("Humanoid")
		if not ar or ar.Health <= 0 then
			return
		end

		if ah("speedmod", false) and not aq:GetAttribute("RoundFreeze") then
			local as = math.clamp(tonumber(ai("walkspeed", 20)) or 20, 12, 36)
			if math.abs(ar.WalkSpeed - as) > 0.05 then
				ar.WalkSpeed = as
			end
		end

		if ah("jumpmod", false) then
			if not ap then
				ao = ar.UseJumpPower and ar.JumpPower or ar.JumpHeight
				ap = true
			end
			local as = math.clamp(tonumber(ai("jumppower", 50)) or 50, 35, 85)
			if ar.UseJumpPower then
				ar.JumpPower = as
			else
				ar.JumpHeight = as * 0.145
			end
		elseif ap then
			ap = false
			if ao then
				if ar.UseJumpPower then
					ar.JumpPower = ao
				else
					ar.JumpHeight = ao
				end
				ao = nil
			end
		end

		if ah("bhop", false) and ad:IsKeyDown(Enum.KeyCode.Space) and not ad:GetFocusedTextBox() then
			if ar.FloorMaterial ~= Enum.Material.Air then
				ar.Jump = true
			end
		end
	end

	function af.unload()
		if an then
			an:Disconnect()
			an = nil
		end
		local aq = ak.Character and ak.Character:FindFirstChildOfClass("Humanoid")
		if aq and ap and ao then
			pcall(function()
				if aq.UseJumpPower then
					aq.JumpPower = ao
				else
					aq.JumpHeight = ao
				end
			end)
		end
	end
end

return af
end function a.l()local ab=a.cache.l if not ab then ab={c=aa()}a.cache.l=ab end return ab.c end end end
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
if aa.VaultRoSiege_Unload then
	pcall(aa.VaultRoSiege_Unload)
end

local ab = game:GetService("Players")
local ac = game:GetService("RunService")
local ad = game:GetService("UserInputService")
local ae = game:GetService("Lighting")
local af = game:GetService("ReplicatedStorage")
local ag = game:GetService("HttpService")
local ah = ab.LocalPlayer

local ai, aj, ak = loadstring(game:HttpGet("https://raw.githubusercontent.com/ttokennxyz/vaultcc/refs/heads/main/uilib.lua"))()

local al, am = pcall(function()
	return a.a()
end)
if not al or type(am) ~= "table" then
	am = nil
end

local an = a.b()
local ao = a.c()

local ap = a.d().create({
	title = "RoSiege - vault.cc",
	folder = "VaultCC/RoSiege",
	tabs = { "Combat", "ESP", "Visuals", "Misc", "Settings" },
	keybind = "menubind",
	ignore = { "menubind" },
	afterLoad = function(ap)
		if ap.visuals and ap.visuals.applyESP then
			ap.visuals.applyESP()
		end
		if ap.visuals and ap.visuals.applyChams then
			ap.visuals.applyChams()
		end
		if ap.combat and ap.combat.refreshHitboxes then
			ap.combat.refreshHitboxes()
		end
	end,
})

local aq = a.e()
local ar = a.i()
local as = a.j()
local at = a.k()
local au = a.l()

local av = {
	Players = ab,
	RunService = ac,
	UserInputService = ad,
	Lighting = ae,
	ReplicatedStorage = af,
	LocalPlayer = ah,
	Camera = workspace.CurrentCamera,
	HttpService = ag,
	ESP = am,
	Library = ai,
	ThemeManager = aj,
	SaveManager = ak,
	tv = an.tv,
	ov = an.ov,
	hook = ao.hook,
	util = aq,
	aim = ar,
	combat = as,
	visuals = at,
	misc = au,
	notify = function(av, aw)
		if ai and ai.Notify then
			pcall(ai.Notify, ai, av, aw and 4 or 3)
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
	aa.VaultRoSiege_Unload = nil
	aa.VaultRoSiege_Debug = nil
	if ax then
		ax:Disconnect()
		ax = nil
	end
	for az, aA in { "vault_rs_pre", "vault_rs_rec0", "vault_rs_post" } do
		pcall(ac.UnbindFromRenderStep, ac, aA)
	end
	ao.restoreAll()
	for az, aA in { "aim", "combat", "visuals", "misc" } do
		local aB = av[aA]
		if aB and aB.unload then
			pcall(aB.unload)
		end
	end
	aq.stop()
	if am and am.Unload then
		pcall(am.Unload, am)
	end
end

ax = ac.Heartbeat:Connect(function(az)
	LPH_ATTRIBUTES(VM(NONE))
	av.Camera = workspace.CurrentCamera
	aq.track()
	if ar and ar.step then
		ar.step(az)
	end
	if as and as.step then
		as.step(az)
	end
	if at and at.step then
		at.step(az)
	end
end)


ac:BindToRenderStep("vault_rs_pre", Enum.RenderPriority.Camera.Value - 2, function(az)
	LPH_ATTRIBUTES(VM(NONE))
	if ar and ar.preCamStep then
		ar.preCamStep(az)
	end
end)


ac:BindToRenderStep("vault_rs_rec0", Enum.RenderPriority.Camera.Value, function()
	LPH_ATTRIBUTES(VM(NONE))
	if as and as.recordPreRecoil then
		as.recordPreRecoil()
	end
end)


ac:BindToRenderStep("vault_rs_post", Enum.RenderPriority.Last.Value + 2, function(az)
	LPH_ATTRIBUTES(VM(NONE))
	if as and as.sampleRecoilAndCompensate then
		as.sampleRecoilAndCompensate(az)
	end
	if ar and ar.renderStep then
		ar.renderStep(az)
	end
	if at and at.postCamStep then
		at.postCamStep(az)
	end
	if au and au.postCamStep then
		au.postCamStep(az)
	end
end)

ai:OnUnload(ay)
aa.VaultRoSiege_Debug = { ctx = av, util = aq }
aa.VaultRoSiege_Unload = function()
	pcall(function()
		ai:Unload()
	end)
	ay()
end
if ai and ai.KeybindFrame then
	ai.KeybindFrame.Visible = an.tv("ShowKeybindList", true)
end
