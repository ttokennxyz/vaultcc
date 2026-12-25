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
ae.EyeTape = af(ah and ah:FindFirstChild("EyeTape"))
ae.WalkView = af(ah and ah:FindFirstChild("WalkView"))
ae.SprintView = af(ah and ah:FindFirstChild("SprintView"))
ae.Loadout = af(ai and ai:FindFirstChild("Loadout"))
ae.SightMount = af(ac:FindFirstChild("SightMount"))

ae.FireRemote = ag and ag:FindFirstChild("AY2vn2ESa4")
ae.GunFxRemote = ag and ag:FindFirstChild("Xjsfx8xZe4")
ae.FogNoiseRemote = ag and ag:FindFirstChild("FogNoise")
ae.FogShotRemote = ag and ag:FindFirstChild("FogShot")
ae.FogCtlRemote = ag and ag:FindFirstChild("FogCtl")
ae.WallReplayRemote = ag and ag:FindFirstChild("riMsARAjH3")

local aj, ak = {}, -1
function ae.findActiveViewmodels()
	local al = os.clock()
	if al - ak < 0.5 then
		return aj
	end
	ak = al
	local am = {}
	local an = nil
	if filtergc then
		local ao, ap = pcall(filtergc, "table", { Keys = { "weapon", "data", "time", "side" } }, false)
		if ao and type(ap) == "table" then
			an = ap
		end
	end
	if not an and getgc then
		local ao, ap = pcall(getgc, true)
		if ao and type(ap) == "table" then
			an = ap
		end
	end
	if type(an) == "table" then
		for ao, ap in ipairs(an) do
			if type(ap) == "table" and rawget(ap, "weapon") ~= nil and rawget(ap, "side") ~= nil and rawget(ap, "time") ~= nil then
				local aq = rawget(ap, "data")
				local ar = rawget(ap, "conn")
				if type(aq) == "table" and rawget(aq, "Fire") ~= nil and ar ~= nil then
					local as = rawget(ap, "vm")
					if as == nil or (type(as) == "table" and typeof(as.gui) == "Instance" and as.gui.Parent ~= nil) then
						am[#am + 1] = ap
					end
				end
			end
		end
	end
	aj = am
	return aj
end

local al, am = {}, -1
function ae.findActiveRecoils()
	local an = os.clock()
	if an - am < 0.5 then
		return al
	end
	am = an
	local ao = {}
	local ap = nil
	if filtergc then
		local aq, ar = pcall(filtergc, "table", { Keys = { "baseUp", "baseRight", "kicks", "cfg" } }, false)
		if aq and type(ar) == "table" then
			ap = ar
		end
	end
	if not ap and getgc then
		local aq, ar = pcall(getgc, true)
		if aq and type(ar) == "table" then
			ap = ar
		end
	end
	if type(ap) == "table" then
		for aq, ar in ipairs(ap) do
			if type(ar) == "table" and rawget(ar, "kicks") ~= nil and rawget(ar, "cfg") ~= nil then
				local as = rawget(ar, "weapon")
				if type(as) == "string" and as ~= "" then
					ao[#ao + 1] = ar
				end
			end
		end
	end
	al = ao
	return al
end

local an = setmetatable({}, { __mode = "k" })
local ao = setmetatable({}, { __mode = "k" })
local ap = os.clock()
local aq = nil

function ae.start()
	for ar, as in ipairs(ab:GetPlayers()) do
		if as ~= ad and not an[as] then
			an[as] = ap
			ao[as] = true
		end
	end
	if not aq then
		aq = ab.PlayerAdded:Connect(function(ar)
			if ar ~= ad and not an[ar] then
				an[ar] = os.clock()
				ao[ar] = false
			end
		end)
	end
end

function ae.stop()
	if aq then
		aq:Disconnect()
		aq = nil
	end
end

function ae.track()
	for ar, as in ipairs(ab:GetPlayers()) do
		if as ~= ad and not an[as] then
			an[as] = os.clock()
			ao[as] = false
		end
	end
end

function ae.sessionTime(ar)
	local as = an[ar]
	if not as then
		return 0, false
	end
	return math.max(0, os.clock() - as), ao[ar] == true
end

function ae.formatTime(ar)
	ar = math.floor(ar)
	local as = math.floor(ar / 60)
	local at = ar % 60
	return string.format("%d:%02d", as, at)
end

function ae.inMatch()
	return ad:GetAttribute("LobbyState") == "Match"
end

function ae.getHead(ar)
	if not ar then
		return nil
	end
	if ae.Rules and ae.Rules.Head then
		local as, at = pcall(ae.Rules.Head, ar)
		if as and typeof(at) == "Instance" then
			return at
		end
	end
	local as = ar:GetAttribute("HN")
	if type(as) == "string" and as ~= "" then
		local at = ar:FindFirstChild(as)
		if at then
			return at
		end
	end
	return ar:FindFirstChild("Head")
end

function ae.getOwner(ar)
	if not ar then
		return nil
	end
	local as = ab:GetPlayerFromCharacter(ar)
	if as then
		return as
	end
	if ae.BodyIndex and ae.BodyIndex.ownerOf then
		local at, au = pcall(ae.BodyIndex.ownerOf, ar)
		if at and typeof(au) == "Instance" then
			return au
		end
	end
	local at = ae.BodyIndex and ae.BodyIndex.idOf and ae.BodyIndex.idOf(ar)
	if type(at) == "number" and at > 0 then
		return ab:GetPlayerByUserId(at)
	end
	return nil
end

function ae.isEnemy(ar, as, at)
	if as == ad or (ad.Character and ar == ad.Character) then
		return false
	end
	if at then
		return true
	end
	local au = ad:GetAttribute("TeamId")
	if au == nil then
		return true
	end
	local av = (typeof(as) == "Instance" and as:GetAttribute("TeamId")) or ar:GetAttribute("TeamId")
	if av == nil then
		return true
	end
	return av ~= au
end

function ae.isAlive(ar)
	if not ar or not ar.Parent then
		return false
	end
	if ar:GetAttribute("Dead") == true then
		return false
	end
	local as = ar:FindFirstChildOfClass("Humanoid")
	return as ~= nil and as.Health > 0
end

function ae.isSpawnProtected(ar)
	if not ar then
		return false
	end
	if ar:GetAttribute("InSpawn") == true or ar:GetAttribute("Protected") == true then
		return true
	end
	if ar:FindFirstChild("SpawnShieldGlow") ~= nil then
		return true
	end
	local as = ar:FindFirstChildOfClass("Humanoid")
	return as ~= nil and as:GetAttribute("Protected") == true
end

function ae.getHP(ar)
	local as = ar and ar:FindFirstChildOfClass("Humanoid")
	if as then
		return as.Health, as.MaxHealth
	end
	return 0, 100
end

function ae.getBodyFolder()
	if ae.BodyIndex and ae.BodyIndex.folder then
		local ar, as = pcall(ae.BodyIndex.folder)
		if ar and typeof(as) == "Instance" and as.Parent then
			return as
		end
	end
	return nil
end

function ae.collectTargets(ar)
	LPH_ATTRIBUTES(VM(NONE))
	local as = ar.players ~= false
	local at = ar.dummies == true
	local au = ar.ignoreTeam == true

	local av = {}
	local aw = {}
	local ax = {}

	
	local ay = ae.getBodyFolder()
	if as and ay then
		for az, aA in ipairs(ay:GetChildren()) do
			if aA:IsA("Model") and not aw[aA] and ae.isAlive(aA) then
				local aB = ae.BodyIndex and ae.BodyIndex.idOf and ae.BodyIndex.idOf(aA)
				local aC = ae.getOwner(aA)
				if aC ~= ad and (aB or aC) and ae.isEnemy(aA, aC, au) then
					aw[aA] = true
					if aC then
						ax[aC] = true
					end
					av[#av + 1] = {
						model = aA,
						player = aC,
						bodyId = aB,
						isFogBody = true,
						kind = "Player",
					}
				end
			end
		end
	end

	
	if as then
		for az, aA in ipairs(ab:GetPlayers()) do
			if aA ~= ad and not ax[aA] then
				local aB = aA.Character
				if aB and not aw[aB] and aB:IsDescendantOf(workspace) and ae.isAlive(aB) then
					if ae.isEnemy(aB, aA, au) then
						aw[aB] = true
						ax[aA] = true
						av[#av + 1] = {
							model = aB,
							player = aA,
							bodyId = nil,
							isFogBody = false,
							kind = "Player",
						}
					end
				end
			end
		end
	end

	
	if at then
		local az = workspace:FindFirstChild("Dummies")
		if az then
			for aA, aB in ipairs(az:GetChildren()) do
				if aB:IsA("Model") and not aw[aB] and ae.isAlive(aB) and ae.isEnemy(aB, nil, au) then
					aw[aB] = true
					av[#av + 1] = {
						model = aB,
						player = nil,
						bodyId = nil,
						isFogBody = false,
						kind = "Dummy",
					}
				end
			end
		end
	end

	return av
end

function ae.currentWeaponName()
	local ar = ad:GetAttribute("HudAmmo")
	if type(ar) == "string" and ar ~= "" then
		local as = string.match(ar, "^([^:]+):")
		if as and as ~= "" then
			return as
		end
	end
	local as = ad.Character
	local at = as and as:GetAttribute("Weapon3P")
	if type(at) == "string" and at ~= "" then
		return at
	end
	return nil
end

function ae.currentWeaponStats()
	local ar = ae.currentWeaponName()
	if not ar or not ae.Rules or not ae.Rules.Weapons then
		return nil, ar
	end
	return ae.Rules.Weapons[ar], ar
end

local ar = setmetatable({}, { __mode = "k" })

function ae.velocity(as, at)
	local au = at and (at:FindFirstChild("HumanoidRootPart") or at:FindFirstChild("Torso") or at.PrimaryPart)
	if not au then
		return Vector3.zero
	end
	local av = au.AssemblyLinearVelocity
	local aw = os.clock()
	local ax = ar[as]
	local ay = au.Position
	if ax then
		local az = aw - ax.t
		if az > 0.005 and az < 0.25 then
			local aA = (ay - ax.p) / az
			if av.Magnitude < 0.5 and aA.Magnitude > 0.5 and aA.Magnitude < 80 then
				av = aA
			end
		end
	end
	ar[as] = { p = ay, t = aw }
	return av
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
	as:AddSlider("manipulationdistance", { Text = "Max distance", Default = 3, Min = 0.5, Max = 6, Rounding = 2, Suffix = " studs" })
	as:AddDropdown("manipulationdepth", {
		Text = "Scan depth",
		Values = { "Low", "Medium", "High" },
		Default = 3,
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
	at:AddToggle("silentfov", { Text = "FOV check", Default = true })
	at:AddSlider("silentfovsize", { Text = "FOV size", Default = 140, Min = 3, Max = 1000, Rounding = 0, Suffix = " px" })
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

	
	local aS, aT, aU, aV, aW, aX, aY = 0, nil, nil, 0, "", nil, false
	local aZ = { 0.4, 0.75, 1.0 }
	local function a_(a0, a1, a2, a3, a4)
		LPH_ATTRIBUTES(VM(NONE))
		local a5 = (am("manipulation", false) and (tonumber(an("manipulationdistance", 3)) or 0)) or 0
		if a5 <= 0 then
			return nil
		end
		local a6 = an("manipulationdepth", "High")
		local a7 = os.clock()
		if a7 - aS < 1 / 60 and aT == a0 and aU == a1 and aV == a5 and aW == a6 then
			return aY and aX or nil
		end
		aS = a7
		aT = a0
		aU = a1
		aV = a5
		aW = a6
		aY = false
		aX = nil
		local function a8(a9, b)
			return aI(a9, b, a2, a3, a4)
		end
		for a9, b in ipairs(aZ) do
			local ba = a5 * b
			if ba >= 0.25 then
				local bb = ad.solve(a0, a1, ba, a6, a8, a3, 3)
				if bb then
					aX = bb
					aY = true
					return bb
				end
			end
		end
		return nil
	end

	local function a0(a1, a2, a3, a4)
		LPH_ATTRIBUTES(VM(NONE))
		for a5 = 1, #ai do
			local a6
			if a5 == 1 then
				a6 = ab.getHead(a1)
			else
				for a7, a8 in ipairs(ai[a5]) do
					local a9 = a1:FindFirstChild(a8)
					if a9 and a9:IsA("BasePart") then
						a6 = a9
						break
					end
				end
			end
			if a6 then
				local a7 = a6.Size * 0.45
				local a8 = a6.CFrame
				for a9 = 1, #aj do
					local b = aj[a9]
					local ba = a6.Position
					if b.X ~= 0 or b.Y ~= 0 or b.Z ~= 0 then
						ba = a8:PointToWorldSpace(Vector3.new(a7.X * b.X, a7.Y * b.Y, a7.Z * b.Z))
					end
					if aI(a2, ba, a1, a3, a4) then
						return a6, ba
					end
				end
			end
		end
		return nil, nil
	end

	local function a1(a2, a3, a4, a5)
		if a5 >= a3[3] then
			return
		end
		local a6 = 3
		if a5 < a3[1] then
			a6 = 1
		elseif a5 < a3[2] then
			a6 = 2
		end
		for a7 = 3, a6 + 1, -1 do
			a2[a7] = a2[a7 - 1]
			a3[a7] = a3[a7 - 1]
		end
		a2[a6] = a4
		a3[a6] = a5
	end

	local function a2(a3, a4, a5, a6, a7, a8, a9)
		LPH_ATTRIBUTES(VM(NONE))
		if not a3 then
			return nil
		end
		local b = a3.CFrame.Position
		local ba = aH()
		local bb = math.huge
		if am("silentdistancecheck", false) then
			local bc = tonumber(an("silentmaxdist", 500)) or 500
			if bc > 0 then
				bb = bc
			end
		end
		local bc = an("silentpriority", "Crosshair")
		local bd = am("spawnprotcheck", true)
		local be = ab.collectTargets({
			players = am("targetplayers", true),
			dummies = am("targetdummies", true),
			ignoreTeam = am("ignoreteam", false),
		})

		local bf = math.huge
		local bg = nil

		for bh, bi in ipairs(be) do
			local bj = bi.model
			if a8 and bj ~= a8 then
				continue
			end
			if bd and ab.isSpawnProtected(bj) then
				continue
			end
			local bk = aP(bj, a7)
			for bl, bm in ipairs(bk) do
				local bn = bm.Position
				local bo = (bn - b).Magnitude
				if bo > bb or bo < 1 then
					continue
				end
				local bp, bq, br = aO(a3, bn)
				if not a9 and not bp then
					continue
				end
				if not a8 and a4 and (not bp or br > a4) then
					continue
				end
				local bs
				if bc == "Distance" then
					bs = bo
				elseif bc == "Health" then
					local bt = ab.getHP(bj)
					bs = bt * 1000 + br
				else
					bs = bp and br or (bo + 100000)
				end
				if bs >= bf then
					continue
				end
				if a5 and not aI(b, bn, bj, ba, a6) then
					continue
				end
				bf = bs
				bg = {
					model = bj,
					player = bi.player,
					bodyId = bi.bodyId,
					isFogBody = bi.isFogBody,
					part = bm,
					pos = bn,
					aimPoint = bn,
					screenPos = aC(bq.X, bq.Y),
					onScreen = bp,
					dist = bo,
					screenDist = br,
					visible = a5 == true,
				}
			end
		end

		return bg
	end

	
	local a3 = { direct = 0, hidden = 0, peeked = 0 }
	local function a4(a5)
		LPH_ATTRIBUTES(VM(NONE))
		if not a5 then
			return nil
		end
		local a6 = a5.CFrame.Position
		local a7 = aH()
		local a8 = am("ragebotwallbang", true)
		local a9 = am("manipulation", false) and (tonumber(an("manipulationdistance", 1.5)) or 0) > 0
		local b = am("rageallparts", false)
		local ba = am("rageignorefov", true)
		local bb = (not ba and am("silentfov", true)) and (tonumber(an("silentfovsize", 140)) or 140) or nil
		local bc = math.huge
		if am("silentdistancecheck", false) then
			local bd = tonumber(an("silentmaxdist", 500)) or 500
			if bd > 0 then
				bc = bd
			end
		end
		local bd = am("spawnprotcheck", true)
		local be = an("silentparts", { Head = true })
		local bf = ab.collectTargets({
			players = am("targetplayers", true),
			dummies = am("targetdummies", true),
			ignoreTeam = am("ignoreteam", false),
		})

		local bg = {}
		local bh = {}
		local bi, bj
		if b then
			bi = { nil, nil, nil }
			bj = { math.huge, math.huge, math.huge }
		end

		for bk, bl in ipairs(bf) do
			local bm = bl.model
			if bd and ab.isSpawnProtected(bm) then
				continue
			end
			local bn = ab.getHead(bm)
			local bo = bn or bm:FindFirstChild("HumanoidRootPart") or bm.PrimaryPart
			if not bo then
				continue
			end
			local bp = (bo.Position - a6).Magnitude
			if bp > bc or bp < 1 then
				continue
			end
			if bb then
				local bq, br, bs = aO(a5, bo.Position)
				if not bq or bs > bb then
					continue
				end
			end

			if b then
				a1(bi, bj, bl, bp)
				continue
			end

			local bq = aP(bm, be)
			local br = bq[1]
			if not br then
				continue
			end
			local bs = br.Position
			local bt = {
				model = bm,
				player = bl.player,
				bodyId = bl.bodyId,
				isFogBody = bl.isFogBody,
				part = br,
				pos = bs,
				aimPoint = bs,
				dist = bp,
				visible = false,
				peekOrigin = nil,
			}
			aR(a5, bt, a6, a7, true, a8)
			if bt.visible or aI(a6, bt.aimPoint, bm, a7, a8) then
				bt.visible = true
				bg[#bg + 1] = bt
			elseif a9 then
				bh[#bh + 1] = bt
			end
		end

		if b then
			for bk = 1, 3 do
				local bl = bi[bk]
				if not bl then
					break
				end
				local bm, bn = a0(bl.model, a6, a7, a8)
				if bm and bn then
					return {
						model = bl.model,
						player = bl.player,
						bodyId = bl.bodyId,
						isFogBody = bl.isFogBody,
						part = bm,
						pos = bn,
						aimPoint = bn,
						dist = (bn - a6).Magnitude,
						visible = true,
						peekOrigin = nil,
					}
				elseif a9 then
					local bo = {
						ab.getHead(bl.model),
						bl.model:FindFirstChild("UpperTorso") or bl.model:FindFirstChild("Torso") or bl.model:FindFirstChild("HumanoidRootPart"),
					}
					for bp, bq in ipairs(bo) do
						if bq and bq:IsA("BasePart") then
							local br = a_(a6, bq.Position, bl.model, a7, a8)
							if br then
								return {
									model = bl.model,
									player = bl.player,
									bodyId = bl.bodyId,
									isFogBody = bl.isFogBody,
									part = bq,
									pos = bq.Position,
									aimPoint = bq.Position,
									dist = (bq.Position - a6).Magnitude,
									visible = true,
									peekOrigin = br,
								}
							end
						end
					end
				end
			end
			return nil
		end

		table.sort(bg, function(bk, bl)
			return bk.dist < bl.dist
		end)
		a3.direct, a3.hidden, a3.peeked = #bg, #bh, 0
		if #bg > 0 then
			return bg[1]
		end

		if a9 and #bh > 0 then
			table.sort(bh, function(bk, bl)
				return bk.dist < bl.dist
			end)
			for bk = 1, math.min(#bh, 3) do
				local bl = bh[bk]
				local bm = a_(a6, bl.aimPoint, bl.model, a7, a8)
				if bm then
					bl.peekOrigin = bm
					bl.visible = true
					a3.peeked += 1
					return bl
				end
				local bn = bl.model:FindFirstChild("UpperTorso") or bl.model:FindFirstChild("Torso") or bl.model:FindFirstChild("HumanoidRootPart")
				if bn and bn:IsA("BasePart") and bn ~= bl.part then
					local bo = a_(a6, bn.Position, bl.model, a7, a8)
					if bo then
						bl.part = bn
						bl.pos = bn.Position
						bl.aimPoint = bn.Position
						bl.peekOrigin = bo
						bl.visible = true
						a3.peeked += 1
						return bl
					end
				end
			end
		end

		return nil
	end

	local function a5(a6, a7, a8, a9)
		if not a8 then
			return a7
		end
		local b = (tonumber(a9) or 100) / 100
		local ba = ab.velocity(a6.player or a6.model, a6.model)
		if ba.Magnitude > 0.05 then
			local bb = math.clamp(a6.dist / 1200, 0.015, 0.14) * b
			return a7 + ba * bb
		end
		return a7
	end

	local a6 = nil
	local a7 = nil
	local a8 = nil
	local a9 = {}
	local b = false

	local ba = ab.FireRemote
	local bb = false
	local bc

	local function bd(be, bf, bg, bh)
		local bi = bg and bh and math.floor((bg - bh).Magnitude * 10) / 10 or 0
		local bj = {
			t = os.clock(),
			target = be.player and be.player.Name or be.model.Name,
			hit = bf,
			shift = bi,
			dmg = 0,
		}
		a9[#a9 + 1] = bj
		if #a9 > 40 then
			table.remove(a9, 1)
		end
		local bk = be.model and be.model:FindFirstChildOfClass("Humanoid")
		if bk then
			local bl = bk.Health
			local bm
			bm = bk.HealthChanged:Connect(function(bn)
				if bn < bl then
					bj.dmg += bl - bn
				end
				bl = bn
			end)
			task.delay(0.6, function()
				bm:Disconnect()
			end)
		end
	end

	if hookmetamethod and newcclosure and ba then
		local be = pcall(function()
			bc = hookmetamethod(game, "__namecall", newcclosure(function(be, ...)
				if b or checkcaller() then
					return bc(be, ...)
				end
				if be == ba then
					local bf = getnamecallmethod()
					if bf == "FireServer" then
						local bg, bh, bi, bj, bk, bl, bm, bn, bo = ...
						local bp = (am("ragebot", false) and a7)
							or (am("throwsilent", false) and a6)
						if bp and bp.part and bp.part.Parent then
							local bq = bp
							local br = bq.part
							local bs = (bq == a7)
							local bt = bq.aimPoint or br.Position
							local bu = bs and bt or a5(bq, bt, am("silentpredict", false), an("silentpredscale", 100))

							if bg == "AimSample" and typeof(bh) == "Vector3" then
								local bv = workspace.CurrentCamera
								local bw = bq.peekOrigin or (typeof(bi) == "Vector3" and bi) or (bv and bv.CFrame.Position)
								if bw then
									local bx = bu - bw
									if bx.Magnitude > 1e-3 and bx.Magnitude == bx.Magnitude then
										bh = bx.Unit
										bi = bw
									end
								end
								setnamecallmethod(bf)
								return bc(be, bg, bh, bi, bj, bk, bl, bm, bn, bo)
							elseif bg == "AimIntent" and typeof(bh) == "Vector3" then
								local bv = workspace.CurrentCamera
								local bw = bq.peekOrigin or (bv and bv.CFrame.Position)
								if bw then
									local bx = bu - bw
									if bx.Magnitude > 1e-3 and bx.Magnitude == bx.Magnitude then
										bh = bx.Unit
									end
								end
								setnamecallmethod(bf)
								return bc(be, bg, bh, bi, bj, bk, bl, bm, bn, bo)
							elseif bg == "Shot" and typeof(bh) == "Vector3" then
								local bv = bs and 100 or (tonumber(an("silenthitchance", 100)) or 100)
								if bv >= 100 or math.random(1, 100) <= bv then
									local bw = bh
									local bx = bq.peekOrigin or bh
									local by = bu - bx
									if by.Magnitude > 1e-3 and by.Magnitude == by.Magnitude then
										local bz = by.Unit
										local c = br.Name
										local d = br.CFrame:PointToObjectSpace(bu)
										local e = bn
										if bq.isFogBody or (ab.BodyIndex and ab.BodyIndex.folder and ab.BodyIndex.folder() and bq.model:IsDescendantOf(ab.BodyIndex.folder())) then
											local f = bq.bodyId or (ab.BodyIndex and ab.BodyIndex.idOf and ab.BodyIndex.idOf(bq.model))
											if f then
												c = br.Name .. "@" .. tostring(f)
											end
											local g = bq.model:FindFirstChild("HumanoidRootPart")
											if g then
												d = g.CFrame:PointToObjectSpace(bu)
											end
											e = bq.model:GetAttribute("FogDrawT")
										end
										bh = bx
										bi = bz
										bj = c
										bk = d
										bn = e
										if type(bl) == "table" then
											for f, g in ipairs(bl) do
												if type(g) == "table" then
													g[1] = bz
													g[2] = c
													g[3] = d
													g[4] = e
												end
											end
										end
										task.defer(function()
											bd(bq, c, bx, bw)
											if al.combat and al.combat.spawnTracer then
												al.combat.spawnTracer(bx, bu)
											end
										end)
									end
								end
								setnamecallmethod(bf)
								return bc(be, bg, bh, bi, bj, bk, bl, bm, bn, bo)
							end
						elseif bg == "Shot" and typeof(bh) == "Vector3" and typeof(bi) == "Vector3" then
							task.defer(function()
								if al.combat and al.combat.spawnTracer then
									al.combat.spawnTracer(bh, bh + bi * 250)
								end
							end)
						end
					end
				end
				return bc(be, ...)
			end))
		end)
		bb = be == true and bc ~= nil
	end

	local be = ac.create()
	local bf = {}

	local function bg()
		local bh = getgenv().Options
		local bi = bh and bh.abaimbind
		if bi and bi.GetState then
			local bj, bk = pcall(bi.GetState, bi)
			if bj then
				return bk == true
			end
		end
		return false
	end

	local function bh(bi)
		local bj = tonumber(ap:GetAttribute("MouseSens")) or 50
		local bk = math.clamp(tonumber(ap:GetAttribute("FieldOfView")) or 70, 60, 90)
		local bl = bi and bi.FieldOfView or bk
		local bm = math.clamp(bl / math.max(bk, 1), 0.25, 1.2)
		local bn = math.rad(0.005 * math.max(1, bj)) * bm
		local bo = (ap:GetAttribute("MouseInvertY") == true) and -1 or 1
		return bn, bn * bo
	end

	local function bi(bj, bk)
		LPH_ATTRIBUTES(VM(NONE))
		if not bk or not am("abaim", false) or aq:GetFocusedTextBox() then
			be:reset()
			a8 = nil
			return
		end
		if ap:GetAttribute("LobbyState") ~= "Match" and workspace:FindFirstChild("Dummies") == nil then
			be:reset()
			a8 = nil
			return
		end

		local bl = am("abfov", true) and (tonumber(an("abaimfov", 220)) or 220) or nil
		local bm = am("abvischeck", true)
		local bn = am("ragebotwallbang", true)
		local bo = (be.state ~= "idle") and be.armedTargetModel or nil
		local bp = a2(bk, bl, bm, bn, an("abparts", { Head = true, Body = true }), bo, false)
		if not bp and bo then
			bp = a2(bk, bl, bm, bn, an("abparts", { Head = true, Body = true }), nil, false)
		end
		a8 = bp

		local bq = bg()
		local br = aq:GetMouseDelta()
		if not bq then
			be:reset()
			be.humanVel = Vector2.zero
			return
		end

		local bs = nil
		local bt, bu = bh(bk)

		if bp then
			local bv = a5(bp, bp.pos, am("abpredict", false), an("abpredscale", 100))
			local bw = bk.CFrame
			local bx = bv - bw.Position
			if bx.Magnitude > 1e-3 and bx.Magnitude == bx.Magnitude then
				local by = bw:VectorToObjectSpace(bx.Unit)
				local bz = math.atan2(by.X, -by.Z)
				local c = -math.atan2(by.Y, math.sqrt(by.X * by.X + by.Z * by.Z))
				local d = be:toCounts(bz, c, bt, bu)
				local e = math.atan2(1.8, math.max(bp.dist, 2))
				local f = math.abs(be:toCounts(e, 0, bt, bu).X)
				bs = {
					model = bp.model,
					errCounts = d,
					radiusCounts = math.clamp(f, 8, 90),
				}
			end
		end

		bf.mode = an("abaimmode", "Flick Assist")
		bf.flickThreshold = (tonumber(an("abflickpct", 45)) or 45) / 100
		bf.tauSec = (tonumber(an("abtau", 135)) or 135) / 1000
		bf.humanize = (tonumber(an("abhumanize", 35)) or 35) / 100
		bf.deadzoneCounts = tonumber(an("abdeadzone", 3)) or 3

		local bv = be:step(bj, br, bs, bf)
		if not bv then
			return
		end

		local bw = aq.MouseBehavior
		if (bw == Enum.MouseBehavior.LockCenter or bw == Enum.MouseBehavior.LockCurrentPosition) and mousemoverel then
			local bx, by = be:quantizeCounts(bv)
			if bx ~= 0 or by ~= 0 then
				mousemoverel(bx, by)
			end
		end
	end

	local bj = 0
	local bk = 0
	local bl = false
	local bm = 0
	local bn = 0
	local bo = 0

	local function bp()
		if bl then
			bl = false
			if mouse1release then
				pcall(mouse1release)
			end
		end
	end

	local function bq()
		local br = ap:GetAttribute("HudAmmo")
		if type(br) ~= "string" then
			return nil, nil
		end
		local bs, bt = string.match(br, "^([^:]+):(-?%d+)")
		return bs, tonumber(bt)
	end

	local br = 0
	local function bs(bt, bu)
		if not ba or not bu or not bu.part or not bu.part.Parent or not bt then
			return
		end
		local bv = os.clock()
		if bv - br < 0.016 then
			return
		end
		br = bv
		local bw = bu.peekOrigin or bt.CFrame.Position
		local bx = bu.aimPoint or bu.part.Position
		local by = bx - bw
		if by.Magnitude > 1e-3 and by.Magnitude == by.Magnitude then
			pcall(ba.FireServer, ba, "AimSample", by.Unit, bw, 2, bv)
		end
	end

	local function bt(bu)
		LPH_ATTRIBUTES(VM(NONE))
		if not am("ragebot", false) or not bu then
			bp()
			a7 = nil
			return
		end

		local bv = a4(bu)
		a7 = bv

		if bv then
			bs(bu, bv)
		end

		if not am("rageautoshoot", true) or not ab.inMatch() then
			bp()
			return
		end
		if aq:GetFocusedTextBox()
			or ap:GetAttribute("KillCamOn") == true
			or ap:GetAttribute("InGameMenu") == true
			or ap:GetAttribute("PreRoundOn") == true
		then
			bp()
			return
		end

		local bw = ap.Character
		if bw and (bw:GetAttribute("InSpawn") == true or bw:GetAttribute("RoundFreeze") == true) then
			bp()
			return
		end

		local bx, by = bq()
		local bz = os.clock()
		if am("rageautoreload", true) and by ~= nil and by <= 0 then
			bp()
			if bz - bn > 0.6 and ap:GetAttribute("AutoReload") == false then
				bn = bz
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

		if not bv or (by ~= nil and by <= 0) then
			bp()
			return
		end

		local c = bx and ab.Rules and ab.Rules.Weapons and ab.Rules.Weapons[bx]
		local d = (c and c.Interval) or 0.08
		local e = d >= 0.12

		if e then
			bp()
			if bz - bm >= d + 0.015 and mouse1press and mouse1release then
				bm = bz
				task.spawn(function()
					mouse1press()
					task.wait(0.025)
					mouse1release()
				end)
			end
		else
			if not bl and mouse1press then
				bl = true
				pcall(mouse1press)
			end
		end
	end

	function ae.step(bu)
		LPH_ATTRIBUTES(VM(NONE))
		local bv = workspace.CurrentCamera
		if not bv then
			a6 = nil
			a7 = nil
			bp()
			return
		end

		local bw = os.clock()
		if bw - bo >= 1 / 60 then
			bo = bw
			local bx = am("throwsilent", false)
			if bx or am("snaplines", false) then
				local by = am("silentfov", true) and (tonumber(an("silentfovsize", 140)) or 140) or nil
				local bz = am("silentvischeck", true) and not am("manipulation", false)
				local c = am("ragebotwallbang", true)
				local d = a2(
					bv,
					by,
					bz,
					c,
					an("silentparts", { Head = true }),
					nil,
					false
				)
				if d then
					local e = bv.CFrame.Position
					local f = aH()
					aR(bv, d, e, f, am("silentvischeck", true), c)
					if am("manipulation", false) and not aI(e, d.aimPoint, d.model, f, c) then
						local g = a_(e, d.aimPoint, d.model, f, c)
						if g then
							d.peekOrigin = g
							d.visible = true
						elseif am("silentvischeck", true) then
							d = nil
						end
					end
				end
				a6 = d
			else
				a6 = nil
			end

			bt(bv)
		end

		if am("throwtrigger", false) and not aq:GetFocusedTextBox() and ab.inMatch() then
			local bx = tonumber(an("throwtriggerfov", 24)) or 24
			local by = a2(
				bv,
				bx,
				am("throwtriggervis", true),
				am("ragebotwallbang", true),
				an("silentparts", { Head = true }),
				nil,
				false
			)
			if by and ap:GetAttribute("KillCamOn") ~= true and ap:GetAttribute("InGameMenu") ~= true then
				if bj == 0 then
					bj = bw
				end
				local bz = (tonumber(an("throwtriggerdelay", 35)) or 35) / 1000
				if bw - bj >= bz and bw - bk > 0.08 then
					bk = bw
					if mouse1press and mouse1release then
						task.spawn(function()
							mouse1press()
							task.wait(0.03)
							mouse1release()
						end)
					end
				end
			else
				bj = 0
			end
		else
			bj = 0
		end
	end

	function ae.preCamStep(bu)
		LPH_ATTRIBUTES(VM(NONE))
		bi(bu, workspace.CurrentCamera)
	end

	function ae.renderStep(bu)
		LPH_ATTRIBUTES(VM(NONE))
		local bv = workspace.CurrentCamera
		local bw = bv and bv.ViewportSize
		local bx = bw and aC(bw.X * 0.5, bw.Y * 0.5) or nil
		if aw then
			local by = bv and am("silentfovdraw", true) and am("throwsilent", false) and am("silentfov", true)
			aw.Visible = by == true
			if by and bx then
				aw.Position = bx
				aw.Radius = tonumber(an("silentfovsize", 140)) or 140
				aw.Thickness = tonumber(an("silentfovthickness", 1)) or 1
				aw.Color = an("silentfovcolor", Color3.fromRGB(255, 255, 255))
			end
		end
		if ay then
			local by = bv and am("abdrawfov", true) and am("abaim", false) and am("abfov", true)
			ay.Visible = by == true
			if by and bx then
				ay.Position = bx
				ay.Radius = tonumber(an("abaimfov", 220)) or 220
				ay.Thickness = tonumber(an("abfovthickness", 1)) or 1
				ay.Color = an("abfovcolor", Color3.fromRGB(110, 210, 255))
			end
		end
		local by = bv and am("abaim", false)
		local bz = be.state
		local c = an("absnapcolor", Color3.fromRGB(110, 210, 255))
		local d = bz == "finishing" and Color3.fromRGB(80, 255, 140)
			or (bz == "armed" and Color3.fromRGB(255, 200, 60))
			or c
		if az then
			local e = by and am("absnapline", true) and a8 ~= nil and a8.screenPos ~= nil
			az.Visible = e == true
			if e and bx then
				az.From = bx
				az.To = a8.screenPos
				az.Color = d
				az.Thickness = bz == "finishing" and 2.5 or (bz == "armed" and 2 or 1)
				az.Transparency = bz == "idle" and 0.45 or 0.95
			end
		end
		if aA then
			local e = by and am("absnapline", true) and a8 ~= nil and a8.screenPos ~= nil
			aA.Visible = e == true
			if e then
				aA.Position = a8.screenPos
				aA.Color = d
				aA.Radius = bz == "finishing" and 5 or 3
			end
		end
		if aB then
			local e = by and am("abhud", false) and bx ~= nil
			aB.Visible = e == true
			if e and bx then
				local f = a8 and (a8.model.Name .. " - " .. a8.part.Name) or "No target"
				local g = bg() and "" or " [Bind]"
				local h
				if bz == "finishing" then
					h = "Locked: " .. f
				elseif bz == "armed" then
					local i = math.min(100, math.floor((be.lastProgress or 0) * 100))
					h = string.format("Assisting (%d%%): %s", i, f)
				else
					h = "Target: " .. f .. g
				end
				aB.Position = aC(bx.X, bx.Y + 26)
				aB.Color = d
				aB.Text = h
			end
		end
		if ax then
			local e = a7 or a6
			local f = e and e.screenPos
			if e and not f and bv and e.part and e.part.Parent then
				local g, h = bv:WorldToViewportPoint(e.aimPoint or e.part.Position)
				if h and g.Z > 0 then
					f = aC(g.X, g.Y)
				end
			end
			local g = bv and (am("snaplines", false) or (am("ragebot", false) and e and e.peekOrigin ~= nil)) and f ~= nil
			ax.Visible = g == true
			if g and bx then
				ax.From = bx
				ax.To = f
				ax.Color = (e and e.peekOrigin) and Color3.fromRGB(255, 80, 220) or an("snapcolor", Color3.fromRGB(255, 70, 70))
			end
		end
	end

	function ae.getSilentTarget()
		return a6
	end

	function ae.getRageTarget()
		return a7
	end

	function ae.getRageStats()
		return a3
	end

	function ae.getAimState()
		return be.state
	end

	function ae.isHooked()
		return bb
	end

	function ae.getShotLog()
		return a9
	end

	function ae.solveManipulationTest(bu, bv, bw, bx)
		return a_(bu, bv, bw, aH(), bx)
	end

	function ae.unload()
		b = true
		bp()
		be:reset()
		a8 = nil
		a6 = nil
		a7 = nil
		if bb and bc and hookmetamethod then
			pcall(hookmetamethod, game, "__namecall", bc)
			bb = false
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
	aj:AddToggle("bgreload", { Text = "Background reload", Default = false })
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

	
	local am = {}
	local an = {}
	local ao = 0
	local ap = 0
	local aq = setmetatable({}, { __mode = "k" })
	local ar = setmetatable({}, { __mode = "k" })
	local as = setmetatable({}, { __mode = "k" })

	local function at()
		local au = os.clock()
		local av = false
		for aw, ax in ipairs(am) do
			if rawget(ax, "conn") ~= nil and rawget(ax, "data") ~= nil then
				av = true
				break
			end
		end
		if not av or au - ao >= 0.35 then
			ao = au
			am = ab.findActiveViewmodels()
		end
		return am
	end

	local function au()
		local av = os.clock()
		if #an == 0 or av - ap >= 0.35 then
			ap = av
			an = ab.findActiveRecoils()
		end
		return an
	end

	local function av(aw)
		local ax = aq[aw]
		if not ax then
			return
		end
		if ax.origData and rawget(aw, "data") ~= ax.origData then
			aw.data = ax.origData
		end
		if ax.origAimRate ~= nil then
			aw.aimRate = ax.origAimRate
		end
		aq[aw] = nil
	end

	local function aw(ax)
		local ay = ar[ax]
		if not ay then
			return
		end
		if ay.origCfg and rawget(ax, "cfg") ~= ay.origCfg then
			ax.cfg = ay.origCfg
		end
		ar[ax] = nil
	end

	local function ax()
		LPH_ATTRIBUTES(VM(NONE))
		local ay = ae("norecoil", false)
		local az = au()
		for aA, aB in ipairs(az) do
			if type(rawget(aB, "cfg")) ~= "table" then
				continue
			end
			local aC = ar[aB]
			if not aC then
				aC = { origCfg = aB.cfg, rx = nil, ry = nil, clonedCfg = nil }
				ar[aB] = aC
			end
			if ay then
				local aD = math.clamp(tonumber(af("recoilside", 0)) or 0, 0, 1)
				local aE = math.clamp(tonumber(af("recoilup", 0)) or 0, 0, 1)
				local aF = math.max(aD, aE)
				if not aC.clonedCfg or aC.rx ~= aD or aC.ry ~= aE then
					local aG = aC.origCfg
					local aH = table.clone(aG)
					for aI, aJ in ipairs({ "First", "FirstSpread", "Later", "LaterSpread", "Cap", "CapDrift" }) do
						if type(aG[aJ]) == "number" then
							aH[aJ] = aG[aJ] * aE
						end
					end
					for aI, aJ in ipairs({ "YawMean", "YawSpread", "FirstYawMean", "FirstYawSpread" }) do
						if type(aG[aJ]) == "number" then
							aH[aJ] = aG[aJ] * aD
						end
					end
					if type(aG.RollJolt) == "table" then
						aH.RollJolt = { (aG.RollJolt[1] or 0) * aF, (aG.RollJolt[2] or 0) * aF }
					end
					if type(aG.Zoom) == "number" then
						aH.Zoom = aG.Zoom * aF
					end
					aC.clonedCfg = aH
					aC.rx = aD
					aC.ry = aE
				end
				if rawget(aB, "cfg") ~= aC.clonedCfg then
					aB.cfg = aC.clonedCfg
				end
				if aD == 0 and aE == 0 then
					if rawget(aB, "baseUp") ~= 0 then
						aB.baseUp = 0
					end
					if rawget(aB, "baseRight") ~= 0 then
						aB.baseRight = 0
					end
					if rawget(aB, "roll") ~= 0 then
						aB.roll = 0
					end
					local aG = rawget(aB, "kicks")
					if type(aG) == "table" and #aG > 0 then
						table.clear(aG)
					end
				else
					local aG = rawget(aB, "kicks")
					if type(aG) == "table" then
						for aH, aI in ipairs(aG) do
							if type(aI) == "table" and not as[aI] then
								as[aI] = true
								if type(aI[2]) == "number" then
									aI[2] *= aE
								end
								if type(aI[3]) == "number" then
									aI[3] *= aD
								end
							end
						end
					end
				end
			elseif aC.clonedCfg then
				aB.cfg = aC.origCfg
				aC.clonedCfg = nil
				aC.rx = nil
				aC.ry = nil
			end
		end
	end

	local function ay()
		LPH_ATTRIBUTES(VM(NONE))
		ax()
		if not ab.inMatch() then
			for az in pairs(aq) do
				av(az)
			end
			table.clear(am)
			return
		end
		local az = at()
		if #az == 0 then
			return
		end

		local aA = ae("firerateenabled", false)
		local aB = ae("forceauto", false)
		local aC = ae("nokickback", false)
		local aD = math.clamp(tonumber(af("adsmult", 1)) or 1, 1, 4)
		local aE = aA and math.clamp(tonumber(af("fireratemult", 1.25)) or 1.25, 0.5, 3) or 1
		local aF = aD > 1.01
		local aG = (ae("shootwhilerunning", false) or ae("ragebot", false))
			and (ai:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or ae("ragebot", false))
		local aH = ae("noviewbob", false)

		for aI, aJ in ipairs(az) do
			local aK = aq[aJ]
			if not aK then
				aK = {
					origData = aJ.data,
					origAimRate = rawget(aJ, "aimRate") or 1,
					clonedData = nil,
					lastRpm = nil,
					lastMode = nil,
					lastAds = nil,
					lastJolt = nil,
				}
				aq[aJ] = aK
			end

			local aL = aK.origData
			local aM = aL and aL.Fire
			if aM then
				if aA or aB or aC or aF then
					local aN = (aM.RPM or 600) * aE
					local aO = aB and "Auto" or aM.Mode
					local aP = aC and 0 or aM.Jolt
					if not aK.clonedData
						or aK.lastRpm ~= aN
						or aK.lastMode ~= aO
						or aK.lastAds ~= aD
						or aK.lastJolt ~= aP
					then
						local aQ = table.clone(aL)
						local aR = table.clone(aM)
						aR.RPM = aN
						aR.Mode = aO
						aR.Jolt = aP
						aQ.Fire = aR
						if aF then
							aQ.AimIn = (aL.AimIn or 0.46) / aD
							aQ.AimOut = (aL.AimOut or 0.46) / aD
						end
						aK.clonedData = aQ
						aK.lastRpm = aN
						aK.lastMode = aO
						aK.lastAds = aD
						aK.lastJolt = aP
					end
					if rawget(aJ, "data") ~= aK.clonedData then
						aJ.data = aK.clonedData
					end
				elseif aK.clonedData then
					aJ.data = aK.origData
					aK.clonedData = nil
					aK.lastRpm = nil
					aK.lastMode = nil
					aK.lastAds = nil
					aK.lastJolt = nil
				end
			end

			
			if ae("fullaccuracy", false) and type(aJ.cross) == "table" then
				aJ.cross.fire = 0
				aJ.cross.move = 0
			end

			
			if aG then
				if rawget(aJ, "sprintOn") ~= nil then
					aJ.sprintOn = false
					aJ.sprintOff = -100
				end
			end

			
			if aH then
				if rawget(aJ, "shakeGo") ~= nil then
					aJ.shakeGo = 0
					aJ.shakeP = nil
				end
				local aN = rawget(aJ, "vm")
				if type(aN) == "table" and rawget(aN, "walkW") ~= nil then
					aN.walkW = 0
				end
			end
			if aC then
				if rawget(aJ, "jolt") ~= nil then
					aJ.jolt = nil
				end
				local aN = rawget(aJ, "vm")
				if type(aN) == "table" and rawget(aN, "kickAmt") ~= nil then
					aN.kickAmt = 0
					aN.kickBase = 0
				end
			end
		end
	end

	
	local az = false
	local aA = ab.CrosshairView
	if aA and type(aA.spread) == "function" then
		local aB
		aB = ad.hook(aA.spread, function(aC, aD)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("fullaccuracy", false) then
				return 0
			end
			local aE = aB(aC, aD)
			if ae("nospread", false) then
				local aF = math.clamp(tonumber(af("spreadscale", 0)) or 0, 0, 1)
				return aE * aF
			end
			return aE
		end)
		az = true
	end

	local aB = ab.SprintView
	if aB and type(aB.busy) == "function" then
		local aC
		aC = ad.hook(aB.busy, function(aD)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("shootwhilerunning", false) or ae("ragebot", false) then
				return false
			end
			return aC(aD)
		end)
	end
	if aB and type(aB.tilt) == "function" then
		local aC
		aC = ad.hook(aB.tilt, function(aD)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("noviewbob", false) then
				return 0
			end
			return aC(aD)
		end)
	end

	local aC = ab.BodyViewR6
	if aC then
		if type(aC.SprintBusy) == "function" then
			local aD
			aD = ad.hook(aC.SprintBusy, function(aE)
				LPH_ATTRIBUTES(VM(NONE))
				if ae("shootwhilerunning", false) or ae("ragebot", false) then
					return false
				end
				return aD(aE)
			end)
		end
		if type(aC.SprintTilt) == "function" then
			local aD
			aD = ad.hook(aC.SprintTilt, function(aE)
				LPH_ATTRIBUTES(VM(NONE))
				if ae("noviewbob", false) then
					return 0, 0, 0
				end
				return aD(aE)
			end)
		end
	end

	local aD = ab.WalkView
	if aD and type(aD.apply) == "function" then
		local aE
		aE = ad.hook(aD.apply, function(aF, aG, aH, aI)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("noviewbob", false) then
				return aF
			end
			return aE(aF, aG, aH, aI)
		end)
	end

	local aE = ab.ViewR6
	if aE then
		if type(aE.Kick) == "function" then
			local aF
			aF = ad.hook(aE.Kick, function(aG, aH)
				LPH_ATTRIBUTES(VM(NONE))
				if ae("nokickback", false) then
					return
				end
				return aF(aG, aH)
			end)
		end
		if type(aE.kickNow) == "function" then
			local aF
			aF = ad.hook(aE.kickNow, function(aG)
				LPH_ATTRIBUTES(VM(NONE))
				if ae("nokickback", false) then
					return 0
				end
				return aF(aG)
			end)
		end
		if type(aE.Step) == "function" then
			local aF
			aF = ad.hook(aE.Step, function(aG, aH, aI)
				LPH_ATTRIBUTES(VM(NONE))
				if ae("noviewbob", false) and type(aI) == "table" then
					aI.moving = 0
					aI.pace = 0
					aI.go = 0
					if type(aG) == "table" then
						aG.walkW = 0
					end
				end
				return aF(aG, aH, aI)
			end)
		end
	end

	local aF = ab.EyeTape
	if aF and type(aF.kick) == "function" then
		local aG
		aG = ad.hook(aF.kick, function(aH)
			LPH_ATTRIBUTES(VM(NONE))
			if ae("nokickback", false) then
				return
			end
			return aG(aH)
		end)
	end

	function ac.recordPreRecoil()
	end

	function ac.sampleRecoilAndCompensate(aG)
	end

	function ac.preCamStep()
		ay()
	end

	
	local aG = {}
	local function aH()
		local aI = workspace.CurrentCamera
		if not aI then
			return nil
		end
		local aJ = aI:FindFirstChild("VaultTracers")
		if not aJ then
			aJ = Instance.new("Folder")
			aJ.Name = "VaultTracers"
			aJ.Parent = aI
		end
		return aJ
	end

	function ac.spawnTracer(aI, aJ)
		LPH_ATTRIBUTES(VM(NONE))
		if not ae("tracersenabled", false) then
			return
		end
		if typeof(aI) ~= "Vector3" or typeof(aJ) ~= "Vector3" then
			return
		end
		local aK = (aI - aJ).Magnitude
		if aK <= 0.1 or aK > 5000 then
			return
		end
		local aL = aH()
		if not aL then
			return
		end

		local aM = tonumber(af("tracersize", 0.12)) or 0.12
		local aN = af("tracermaterial", "Neon")
		local aO = Instance.new("Part")
		aO.Anchored = true
		aO.CanCollide = false
		aO.CanQuery = false
		aO.CanTouch = false
		aO.CastShadow = false
		aO.Material = Enum.Material[aN] or Enum.Material.Neon
		aO.Color = af("tracercolor", Color3.fromRGB(255, 255, 255))
		aO.Transparency = tonumber(af("tracertransparency", 0.25)) or 0.25
		aO.Size = Vector3.new(aM, aM, aK)
		aO.CFrame = CFrame.lookAt((aI + aJ) * 0.5, aJ)

		local aP = af("tracertexture", "None")
		if aP == "Glow" then
			local aQ = Instance.new("PointLight")
			aQ.Brightness = 2
			aQ.Range = 10
			aQ.Color = aO.Color
			aQ.Parent = aO
		elseif aP == "Lightning" then
			local aQ = Instance.new("Texture")
			aQ.Texture = "rbxassetid://10850031522"
			aQ.Face = Enum.NormalId.Front
			aQ.StudsPerTileU = 2
			aQ.StudsPerTileV = 2
			aQ.Parent = aO
		end

		aO.Parent = aL
		aG[#aG + 1] = {
			part = aO,
			t0 = os.clock(),
			life = math.max(0.05, tonumber(af("tracerlifetime", 1)) or 1),
			baseT = aO.Transparency,
		}
	end

	local function aI()
		for aJ, aK in ipairs(aG) do
			if aK.part and aK.part.Parent then
				aK.part:Destroy()
			end
		end
		table.clear(aG)
	end

	function ac.updateTracers()
		LPH_ATTRIBUTES(VM(NONE))
		if not ae("tracersenabled", false) then
			if #aG > 0 then
				aI()
			end
			return
		end
		local aJ = os.clock()
		for aK = #aG, 1, -1 do
			local aL = aG[aK]
			if not aL.part or not aL.part.Parent or aJ - aL.t0 >= aL.life then
				if aL.part and aL.part.Parent then
					aL.part:Destroy()
				end
				table.remove(aG, aK)
			else
				local aM = (aJ - aL.t0) / aL.life
				aL.part.Transparency = aL.baseT + (1 - aL.baseT) * aM
			end
		end
	end

	
	local aJ = setmetatable({}, { __mode = "k" })

	local function aK()
		for aL, aM in pairs(aJ) do
			if typeof(aL) == "Instance" and aL.Parent then
				pcall(function()
					aL.Size = aM
				end)
			end
		end
		table.clear(aJ)
	end

	function ac.refreshHitboxes()
		LPH_ATTRIBUTES(VM(NONE))
		if not ae("hitboxexpand", false) then
			aK()
			return
		end
		local aL = math.clamp(tonumber(af("hitboxsize", 2.2)) or 2.2, 1.2, 5)
		local aM = Vector3.new(aL, aL, aL)
		local aN = {}
		local aO = ab.collectTargets({
			players = true,
			dummies = ae("hitboxdummies", true),
			ignoreTeam = ae("ignoreteam", false),
		})
		for aP, aQ in ipairs(aO) do
			local aR = ab.getHead(aQ.model)
			if aR and aR:IsA("BasePart") then
				aN[aR] = true
				if not aJ[aR] then
					aJ[aR] = aR.Size
				end
				if (aR.Size - aM).Magnitude > 0.01 then
					aR.Size = aM
				end
			end
		end
		for aP, aQ in pairs(aJ) do
			if not aN[aP] then
				if typeof(aP) == "Instance" and aP.Parent then
					pcall(function()
						aP.Size = aQ
					end)
				end
				aJ[aP] = nil
			end
		end
	end

	local aL = 0
	local aM = {}
	local function aN()
		LPH_ATTRIBUTES(VM(NONE))
		if not ae("bgreload", false) or not ab.inMatch() then
			return
		end
		local aO = ab.FireRemote
		if not aO or ah:GetAttribute("KillCamOn") == true then
			return
		end
		local aP = ah:GetAttribute("HudAmmo")
		if type(aP) ~= "string" then
			return
		end
		local aQ, aR, aS = string.match(aP, "^([^:]+):(-?%d+)/(-?%d+)")
		if not aQ then
			aQ, aR = string.match(aP, "^([^:]+):(-?%d+)")
		end
		local aT = tonumber(aR)
		local aU = tonumber(aS)
		if not aQ or not aT then
			return
		end
		if aU ~= nil and aU <= 0 then
			return
		end
		local aV = aM[aQ]
		local aW = ab.BodyViewR6 and ab.BodyViewR6.GUNS and ab.BodyViewR6.GUNS[aQ]
		if aW and aW.Fire and type(aW.Fire.Magazine) == "number" then
			aV = aW.Fire.Magazine
		elseif not aV or aT > aV then
			aV = aT
			aM[aQ] = aT
		end
		if aV and aT < aV then
			local aX = os.clock()
			if aX - aL >= 0.4 then
				aL = aX
				pcall(aO.FireServer, aO, "Reload")
			end
		end
	end

	local aO = 0
	function ac.step()
		ay()
		aN()
		ac.updateTracers()
		local aP = os.clock()
		if aP - aO >= 0.15 then
			aO = aP
			ac.refreshHitboxes()
		end
	end

	function ac.isSpreadHooked()
		return az
	end

	function ac.unload()
		for aP in pairs(aq) do
			av(aP)
		end
		for aP in pairs(ar) do
			aw(aP)
		end
		table.clear(am)
		table.clear(an)
		aI()
		local aP = workspace.CurrentCamera
		local aQ = aP and aP:FindFirstChild("VaultTracers")
		if aQ then
			aQ:Destroy()
		end
		aK()
	end
end

return ac
end function a.j()local ab=a.cache.j if not ab then ab={c=aa()}a.cache.j=ab end return ab.c end end do local function aa()
local ab = game:GetService("Players")
local ac = game:GetService("RunService")
local ad = a.e()

local ae = {}

local af = {
	"Aiming",
	"Reloading",
	"Crouched",
	"Shield",
	"Session Time",
}

local ag = { "ForceField", "Neon", "SmoothPlastic", "Plastic", "Glass", "Metal" }
local ah = {
	Default = nil,
	Night = "rbxassetid://12064107",
	Nebula = "rbxassetid://159454286",
	Sunset = "rbxassetid://151165214",
}

local ai = {
	["Left Arm"] = true,
	["Right Arm"] = true,
	FP_ArmL = true,
	FP_ArmR = true,
	FP_HandL = true,
	FP_HandR = true,
	R15ArmL = true,
	R15ArmR = true,
	LeftUpperArm = true,
	LeftLowerArm = true,
	LeftHand = true,
	RightUpperArm = true,
	RightLowerArm = true,
	RightHand = true,
}

local function aj(ak)
	if ai[ak] then
		return true
	end
	return string.find(ak, "Arm", 1, true) ~= nil
		or string.find(ak, "Hand", 1, true) ~= nil
		or string.find(ak, "Sleeve", 1, true) ~= nil
		or string.find(ak, "Glove", 1, true) ~= nil
end

local ak = {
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

function ae.build(al)
	local am = al.tv
	local an = al.ov
	local ao = al.Tabs
	local ap = al.LocalPlayer
	local aq = al.Lighting
	local ar = al.ESP
	local as

	if ar and ar.Load then
		pcall(function()
			ar:Load({
				Enabled = false,
				Players = false,
				LocalPlayer = false,
			})
			as = ar:GetConfig()
		end)
	end

	local at = ao.ESP:AddLeftGroupbox("Main")
	at:AddToggle("ESPMaster", { Text = "Enabled", Default = false })
	at:AddToggle("ESPDummies", { Text = "Dummies", Default = true })
	at:AddToggle("ESPIgnoreTeam", { Text = "Ignore team", Default = false })
	at:AddSlider("ESPMaxDistance", { Text = "Max distance", Default = 0, Min = 0, Max = 1500, Rounding = 0, Suffix = " studs" })
	at:AddToggle("ESPFogAudio", { Text = "Track hidden (footsteps)", Default = false })
	at:AddToggle("ESPFogGuess", { Text = "Guess hidden names", Default = true })
	at:AddSlider("ESPFogDuration", { Text = "Hidden timeout", Default = 5, Min = 1, Max = 15, Rounding = 1, Suffix = "s" })
	at:AddToggle("ESPSoundAlerts", { Text = "Gunshot alerts", Default = false })

	local au = ao.ESP:AddLeftGroupbox("Boxes")
	au:AddToggle("ESPBoxes", { Text = "Boxes", Default = true })
	au:AddDropdown("ESPBoxType", { Text = "Box type", Values = { "Normal", "Corner" }, Default = 1, Multi = false })
	au:AddLabel("Box color"):AddColorPicker("ESPBoxColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Box color" })
	au:AddSlider("ESPBoxThickness", { Text = "Box thickness", Default = 1, Min = 1, Max = 6, Rounding = 0 })
	au:AddToggle("ESPBoxOutline", { Text = "Box outline", Default = true })
	au:AddLabel("Outline color"):AddColorPicker("ESPBoxOutlineColor", { Default = Color3.fromRGB(0, 0, 0), Title = "Outline color" })
	au:AddToggle("ESPBoxFill", { Text = "Box fill", Default = false })
	au:AddLabel("Fill color"):AddColorPicker("ESPBoxFillColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Fill color" })
	au:AddSlider("ESPBoxFillTransparency", { Text = "Fill transparency", Default = 0.9, Min = 0, Max = 1, Rounding = 2 })

	local av = ao.ESP:AddLeftGroupbox("Chams")
	av:AddToggle("ESPChams", { Text = "Chams", Default = false })
	av:AddDropdown("ESPChamsType", { Text = "Chams type", Values = { "Highlight", "Adornment" }, Default = 1, Multi = false })
	av:AddLabel("Fill color"):AddColorPicker("ESPChamsFill", { Default = Color3.fromRGB(59, 144, 204), Title = "Cham fill" })
	av:AddSlider("ESPChamsFillT", { Text = "Fill transparency", Default = 0.6, Min = 0, Max = 1, Rounding = 2 })
	av:AddLabel("Outline color"):AddColorPicker("ESPChamsOutline", { Default = Color3.fromRGB(255, 255, 255), Title = "Cham outline" })
	av:AddSlider("ESPChamsOutlineT", { Text = "Outline transparency", Default = 0, Min = 0, Max = 1, Rounding = 2 })
	av:AddToggle("ESPChamsVisible", { Text = "Visible check", Default = false })

	local aw = ao.ESP:AddRightGroupbox("Names & Info")
	aw:AddToggle("ESPNames", { Text = "Names", Default = true })
	aw:AddLabel("Name color"):AddColorPicker("ESPNameColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Name color" })
	aw:AddSlider("ESPTextSize", { Text = "Text size", Default = 12, Min = 6, Max = 28, Rounding = 0 })
	aw:AddToggle("ESPTextOutline", { Text = "Text outline", Default = true })
	aw:AddToggle("ESPDistance", { Text = "Distance", Default = false })
	aw:AddLabel("Distance color"):AddColorPicker("ESPDistanceColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Distance color" })
	aw:AddToggle("ESPWeapon", { Text = "Weapon", Default = false })
	aw:AddToggle("ESPHealth", { Text = "Health bar", Default = true })
	aw:AddToggle("ESPSkeleton", { Text = "Skeleton", Default = false })
	aw:AddLabel("Skeleton color"):AddColorPicker("ESPSkeletonColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Skeleton color" })

	local ax = ao.ESP:AddRightGroupbox("Flags")
	ax:AddToggle("ESPFlags", { Text = "Flags", Default = false })
	ax:AddDropdown("ESPFlagList", {
		Text = "Shown flags",
		Values = af,
		Default = { "Aiming", "Reloading", "Shield" },
		Multi = true,
	})
	ax:AddDropdown("ESPFlagSide", { Text = "Side", Values = { "Right", "Left" }, Default = 1, Multi = false })
	ax:AddLabel("Info color"):AddColorPicker("ESPFlagColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Info flags" })
	ax:AddLabel("State color"):AddColorPicker("ESPFlagState", { Default = Color3.fromRGB(255, 200, 90), Title = "State flags" })

	local ay = ao.ESP:AddRightGroupbox("Arrows")
	ay:AddToggle("ESPArrows", { Text = "Off-screen arrows", Default = false })
	ay:AddLabel("Arrow color"):AddColorPicker("ESPArrowColor", { Default = Color3.fromRGB(255, 255, 255), Title = "Arrow color" })
	ay:AddSlider("ESPArrowSize", { Text = "Arrow size", Default = 14, Min = 8, Max = 40, Rounding = 0 })

	
	local az = ao.Visuals:AddLeftGroupbox("Lighting")
	az:AddToggle("fullbright", { Text = "Fullbright", Default = false })
	az:AddToggle("customlighting", { Text = "Custom lighting", Default = false })
	az:AddToggle("worldshadows", { Text = "Global shadows", Default = false })
	az:AddSlider("worldbrightness", { Text = "Brightness", Default = 3, Min = 0, Max = 10, Rounding = 1 })
	az:AddSlider("worldexposure", { Text = "Exposure", Default = 0.2, Min = -2, Max = 3, Rounding = 2 })
	az:AddSlider("worldclock", { Text = "Clock time", Default = 12, Min = 0, Max = 24, Rounding = 1 })
	az:AddLabel("Ambient"):AddColorPicker("worldambient", { Default = Color3.fromRGB(255, 255, 255), Title = "Ambient" })
	az:AddLabel("Outdoor ambient"):AddColorPicker("worldoutdoor", { Default = Color3.fromRGB(255, 255, 255), Title = "Outdoor ambient" })
	az:AddLabel("Color shift"):AddColorPicker("worldcolorshift", { Default = Color3.fromRGB(255, 255, 255), Title = "Color shift" })
	az:AddToggle("noatmohaze", { Text = "Remove haze & night tint", Default = false })
	az:AddToggle("customsky", { Text = "Custom sky", Default = false })
	az:AddDropdown("skybox", {
		Text = "Skybox",
		Values = { "Default", "Night", "Nebula", "Sunset" },
		Default = 1,
		Multi = false,
	})

	local aA = ao.Visuals:AddLeftGroupbox("Camera")
	aA:AddToggle("nofovoverride", { Text = "Custom FOV", Default = false })
	aA:AddSlider("customfov", { Text = "FOV", Default = 90, Min = 60, Max = 120, Rounding = 0 })
	aA:AddToggle("nozoomfov", { Text = "Disable zoom FOV", Default = false })

	local aB = ao.Visuals:AddRightGroupbox("Gun Chams")
	aB:AddToggle("wepchams", { Text = "Enabled", Default = false })
	aB:AddDropdown("wepmaterial", { Text = "Material", Values = ag, Default = 1, Multi = false })
	aB:AddLabel("Color"):AddColorPicker("wepchamcolor", { Default = Color3.fromRGB(165, 210, 255), Title = "Gun chams" })
	aB:AddSlider("weptransparency", { Text = "Transparency", Default = 0.25, Min = 0, Max = 0.95, Rounding = 2 })
	aB:AddToggle("wepnotex", { Text = "Override weapon skin", Default = true })

	local aC = ao.Visuals:AddRightGroupbox("Arms & Body Chams")
	aC:AddToggle("vmchams", { Text = "Arms chams", Default = false })
	aC:AddDropdown("vmmaterial", { Text = "Arms material", Values = ag, Default = 1, Multi = false })
	aC:AddLabel("Arms color"):AddColorPicker("vmchamcolor", { Default = Color3.fromRGB(95, 165, 255), Title = "Arms chams" })
	aC:AddSlider("vmtransparency", { Text = "Arms transparency", Default = 0.3, Min = 0, Max = 0.95, Rounding = 2 })
	aC:AddToggle("bodychams", { Text = "Character body chams", Default = false })
	aC:AddDropdown("bodymaterial", { Text = "Body material", Values = ag, Default = 1, Multi = false })
	aC:AddLabel("Body color"):AddColorPicker("bodychamcolor", { Default = Color3.fromRGB(95, 165, 255), Title = "Body chams" })
	aC:AddSlider("bodytransparency", { Text = "Body transparency", Default = 0.3, Min = 0, Max = 0.95, Rounding = 2 })

	local function aD(aE, aF)
		LPH_ATTRIBUTES(VM(NONE))
		local aG = an("ESPFlagList", {})
		if type(aG) ~= "table" then
			return {}
		end
		local aH = {}
		local aI = an("ESPFlagColor", Color3.fromRGB(255, 255, 255))
		local aJ = an("ESPFlagState", Color3.fromRGB(255, 200, 90))
		if aG.Aiming and aE:GetAttribute("Aim3P") == true then
			aH[#aH + 1] = { text = "ADS", color = aJ }
		end
		if aG.Reloading and aE:GetAttribute("Reload3P") == true then
			aH[#aH + 1] = { text = "Reload", color = aJ }
		end
		if aG.Crouched and aE:GetAttribute("Crouch3P") == true then
			aH[#aH + 1] = { text = "Crouch", color = aI }
		end
		if aG.Shield and aE:GetAttribute("Weapon3P") == "SHIELD" then
			aH[#aH + 1] = { text = "Shield", color = aJ }
		end
		if aG["Session Time"] and aF then
			local aK, aL = ad.sessionTime(aF)
			aH[#aH + 1] = { text = (aL and ">" or "") .. ad.formatTime(aK), color = aI }
		end
		return aH
	end

	
	local aE = nil
	local function aF()
		if aE then
			return
		end
		aE = {
			Brightness = aq.Brightness,
			ClockTime = aq.ClockTime,
			GlobalShadows = aq.GlobalShadows,
			Ambient = aq.Ambient,
			OutdoorAmbient = aq.OutdoorAmbient,
			ColorShift_Top = aq.ColorShift_Top,
			ExposureCompensation = aq.ExposureCompensation,
		}
	end
	local function aG()
		if not aE then
			return
		end
		aq.Brightness = aE.Brightness
		aq.ClockTime = aE.ClockTime
		aq.GlobalShadows = aE.GlobalShadows
		aq.Ambient = aE.Ambient
		aq.OutdoorAmbient = aE.OutdoorAmbient
		aq.ColorShift_Top = aE.ColorShift_Top
		aq.ExposureCompensation = aE.ExposureCompensation
		aE = nil
	end

	local aH = nil
	local function aI()
		if not aH then
			return
		end
		local aJ = aq:FindFirstChildOfClass("Sky")
		if aJ then
			aJ.SkyboxBk = aH.Bk
			aJ.SkyboxDn = aH.Dn
			aJ.SkyboxFt = aH.Ft
			aJ.SkyboxLf = aH.Lf
			aJ.SkyboxRt = aH.Rt
			aJ.SkyboxUp = aH.Up
		end
		aH = nil
	end

	local aJ = aq:FindFirstChildOfClass("Atmosphere")
	local aK = aJ and aJ.Density
	local aL = aJ and aJ.Haze
	local aM = aq:FindFirstChild("SiegeGrade")
	local aN = aM and aM.Enabled
	local aO = false
	local aP = false
	local aQ = nil

	
	local aR = setmetatable({}, { __mode = "k" })
	local aS = setmetatable({}, { __mode = "k" })
	local aT = setmetatable({}, { __mode = "k" })

	local function aU(aV)
		if ak[aV.Name] then
			return true
		end
		if string.find(aV.Name, "Reticle", 1, true) or string.find(aV.Name, "Glass", 1, true) then
			return true
		end
		return false
	end

	local function aV(aW, aX, aY, aZ, a_, a0)
		if aU(aW) then
			return
		end
		local a1 = aR[aW]
		if not a1 then
			if aW.Transparency >= 0.99 then
				return
			end
			aR[aW] = {
				Material = aW.Material,
				Color = aW.Color,
				Transparency = aW.Transparency,
				LocalTransparencyModifier = aW.LocalTransparencyModifier,
				TextureID = aW:IsA("MeshPart") and aW.TextureID or nil,
				useLocal = a0 == true,
			}
		end
		if a_ then
			for a2, a3 in ipairs(aW:GetChildren()) do
				if a3:IsA("SurfaceAppearance") then
					aS[a3] = aW
					a3.Parent = nil
				end
			end
			if aW:IsA("MeshPart") and aW.TextureID ~= "" then
				aW.TextureID = ""
			end
		end
		if aW.Material ~= aX then
			aW.Material = aX
		end
		if aW.Color ~= aY then
			aW.Color = aY
		end
		if a0 then
			if aW.LocalTransparencyModifier ~= aZ then
				aW.LocalTransparencyModifier = aZ
			end
		else
			if aW.Transparency ~= aZ then
				aW.Transparency = aZ
			end
		end
	end

	local function aW(aX)
		local aY = aR[aX]
		if not aY then
			return
		end
		aR[aX] = nil
		if typeof(aX) == "Instance" and aX.Parent then
			aX.Material = aY.Material
			aX.Color = aY.Color
			if aY.useLocal then
				aX.LocalTransparencyModifier = aY.LocalTransparencyModifier
			else
				aX.Transparency = aY.Transparency
			end
			if aY.TextureID ~= nil and aX:IsA("MeshPart") then
				aX.TextureID = aY.TextureID
			end
		end
	end

	local function aX(aY)
		for aZ, a_ in ipairs(aY) do
			aW(a_)
		end
	end

	local function aY()
		local aZ, a_ = {}, {}
		local a0 = ap:FindFirstChildOfClass("PlayerGui")
		if not a0 then
			return aZ, a_
		end

		
		local a1 = a0:FindFirstChild("FirstPersonView")
		local a2 = a1 and a1:FindFirstChild("View") and a1.View:FindFirstChildOfClass("WorldModel")
		if a2 then
			local a3 = a2:FindFirstChild("Arms")
			if a3 then
				for a4, a5 in ipairs(a3:GetDescendants()) do
					if a5:IsA("BasePart") then
						a_[#a_ + 1] = a5
					end
				end
			end
			local a4 = a2:FindFirstChild("Gun")
			if a4 then
				for a5, a6 in ipairs(a4:GetDescendants()) do
					if a6:IsA("BasePart") then
						aZ[#aZ + 1] = a6
					end
				end
			end
		end

		
		local a3 = a0:FindFirstChild("FirstPersonViewR6")
		local a4 = a3 and a3:FindFirstChild("View") and a3.View:FindFirstChildOfClass("WorldModel")
		local a5 = a4 and a4:FindFirstChild("ViewmodelR6")
		if a5 then
			for a6, a7 in ipairs(a5:GetChildren()) do
				if a7:IsA("BasePart") then
					if aj(a7.Name) then
						a_[#a_ + 1] = a7
					else
						aZ[#aZ + 1] = a7
					end
				elseif a7:IsA("Model") then
					local a8 = (a7.Name == "Arms" or a7.Name == "AvatarArms" or aj(a7.Name))
					for a9, b in ipairs(a7:GetDescendants()) do
						if b:IsA("BasePart") then
							if a8 or aj(b.Name) then
								a_[#a_ + 1] = b
							else
								aZ[#aZ + 1] = b
							end
						end
					end
				end
			end
		end

		return aZ, a_, a5
	end

	local function aZ()
		local a_ = {}
		local a0 = ap.Character
		if a0 then
			for a1, a2 in ipairs(a0:GetDescendants()) do
				if a2:IsA("BasePart") and not a2:IsDescendantOf(a0:FindFirstChild("Head") or a0) then
					a_[#a_ + 1] = a2
				elseif a2:IsA("BasePart") and a2.Parent == a0 then
					a_[#a_ + 1] = a2
				end
			end
		end
		return a_
	end

	local function a_()
		for a0, a1 in pairs(aS) do
			if typeof(a0) == "Instance" and typeof(a1) == "Instance" and a1.Parent then
				a0.Parent = a1
			end
		end
		table.clear(aS)
	end

	local function a0()
		for a1, a2 in pairs(aT) do
			if typeof(a1) == "Instance" and typeof(a2) == "Instance" and a2.Parent then
				a1.Parent = a2
			end
		end
		table.clear(aT)
	end

	local function a1()
		local a2 = {}
		for a3 in pairs(aR) do
			a2[#a2 + 1] = a3
		end
		for a3, a4 in ipairs(a2) do
			aW(a4)
		end
		a_()
		a0()
	end

	local function a2()
		LPH_ATTRIBUTES(VM(NONE))
		local a3 = am("wepchams", false)
		local a4 = am("vmchams", false)
		local a5 = am("bodychams", false)

		if not a3 and not a4 and not a5 then
			if next(aR) ~= nil or next(aS) ~= nil or next(aT) ~= nil then
				a1()
			end
			return
		end

		local a6, a7, a8 = aY()
		local a9 = aZ()

		if a3 then
			local b = Enum.Material[an("wepmaterial", "ForceField")] or Enum.Material.ForceField
			local ba = an("wepchamcolor", Color3.fromRGB(165, 210, 255))
			local bb = tonumber(an("weptransparency", 0.25)) or 0.25
			local bc = am("wepnotex", true)
			for bd, be in ipairs(a6) do
				aV(be, b, ba, bb, bc, false)
			end
		else
			aX(a6)
			for b, ba in pairs(aS) do
				local bb = false
				for bc, bd in ipairs(a6) do
					if bd == ba then
						bb = true
						break
					end
				end
				if bb then
					if typeof(ba) == "Instance" and ba.Parent then
						b.Parent = ba
					end
					aS[b] = nil
				end
			end
		end

		if a4 then
			local b = Enum.Material[an("vmmaterial", "ForceField")] or Enum.Material.ForceField
			local ba = an("vmchamcolor", Color3.fromRGB(95, 165, 255))
			local bb = tonumber(an("vmtransparency", 0.3)) or 0.3
			if a8 then
				local bc = a8:FindFirstChildOfClass("Shirt")
				if bc then
					aT[bc] = a8
					bc.Parent = nil
				end
			end
			for bc, bd in ipairs(a7) do
				aV(bd, b, ba, bb, true, false)
			end
		else
			aX(a7)
			a0()
		end

		if a5 then
			local b = Enum.Material[an("bodymaterial", "ForceField")] or Enum.Material.ForceField
			local ba = an("bodychamcolor", Color3.fromRGB(95, 165, 255))
			local bb = tonumber(an("bodytransparency", 0.3)) or 0.3
			for bc, bd in ipairs(a9) do
				aV(bd, b, ba, bb, false, true)
			end
		else
			aX(a9)
		end
	end

	
	local a3 = {}
	local a4 = {}
	local a5 = {}
	local a6 = {}
	local a7 = {}
	local a8 = setmetatable({}, { __mode = "k" })
	local a9 = 16
	local b = { Chams = { Enabled = false }, HealthBar = { Enabled = false }, Skeleton = { Enabled = false } }

	local function ba()
		local bb = workspace.CurrentCamera
		if not bb then
			return nil
		end
		local bc = bb:FindFirstChild("VaultAudioProxies")
		if not bc then
			bc = Instance.new("Folder")
			bc.Name = "VaultAudioProxies"
			bc.Parent = bb
		end
		return bc
	end

	local function bb()
		local bc = Instance.new("Model")
		bc.Name = "FogAudioProxy"
		local bd = Instance.new("Part")
		bd.Name = "Torso"
		bd.Anchored = true
		bd.CanCollide = false
		bd.CanQuery = false
		bd.CanTouch = false
		bd.CastShadow = false
		bd.Transparency = 0.99
		bd.Size = Vector3.new(2.2, 5.2, 1.5)
		bd.Parent = bc
		bc.PrimaryPart = bd
		local be = ba()
		if be then
			bc.Parent = be
		end
		return bc
	end

	local function bc(bd)
		local be = ba()
		if not bd.proxy or not bd.proxy.Parent then
			bd.proxy = bb()
		elseif be and bd.proxy.Parent ~= be then
			bd.proxy.Parent = be
		end
		local bf = bd.kind == "Step" and (bd.pos + Vector3.new(0, 2.7, 0)) or bd.pos
		if bd.proxy and bd.proxy.PrimaryPart then
			bd.proxy.PrimaryPart.CFrame = CFrame.new(bf)
		end
	end

	local function bd(be)
		if be.proxy then
			pcall(be.proxy.Destroy, be.proxy)
			be.proxy = nil
		end
	end

	local function be(bf)
		local bg = bf and bf.Parent
		if not bg then
			return nil
		end
		if bg:IsA("Attachment") then
			return bg.WorldPosition
		elseif bg:IsA("BasePart") then
			return bg.Position
		elseif bg:IsA("Model") then
			local bh, bi = pcall(bg.GetPivot, bg)
			if bh then
				return bi.Position
			end
		end
		return nil
	end

	local function bf(bg, bh)
		local bi = ap.Character
		local bj = bi and (bi:FindFirstChild("HumanoidRootPart") or bi.PrimaryPart)
		if bj and (bg - bj.Position).Magnitude < 5.5 then
			return true
		end
		local bk = ap:GetAttribute("TeamId")
		for bl, bm in ipairs(ab:GetPlayers()) do
			if bm ~= ap and bm.Character then
				local bn = bm.Character:FindFirstChild("HumanoidRootPart") or bm.Character.PrimaryPart
				if bn and (bg - bn.Position).Magnitude < 7.0 then
					local bo = (bk ~= nil and bm:GetAttribute("TeamId") == bk)
					if bo or not bh then
						return true
					end
				end
			end
		end
		if not bh then
			local bl = ad.getBodyFolder()
			if bl then
				for bm, bn in ipairs(bl:GetChildren()) do
					local bo = bn:FindFirstChild("HumanoidRootPart") or bn.PrimaryPart
					if bo and (bg - bo.Position).Magnitude < 7.0 then
						return true
					end
				end
			end
		end
		return false
	end

	local function bg(bh, bi, bj)
		if bj and typeof(bj) == "Instance" and bj:IsA("Player") then
			return "~" .. bj.DisplayName .. " (?)"
		end
		if not am("ESPFogGuess", true) then
			return "?"
		end
		local bk = math.huge
		local bl = nil
		for bm, bn in pairs(a6) do
			local bo = bi - bn.t
			if bo >= 0 and bo <= 15 then
				local bp = (bh - bn.pos).Magnitude
				local bq = 12 + bo * 24
				if bp <= bq then
					local br = bp + bo * 4
					if br < bk then
						bk = br
						bl = bn
					end
				end
			else
				a6[bm] = nil
			end
		end
		if bl then
			return "~" .. bl.name .. " (?)"
		end
		return "?"
	end

	local function bh(bi, bj, bk, bl)
		if typeof(bi) ~= "Vector3" then
			return
		end
		if not am("ESPFogAudio", false) then
			return
		end
		if bf(bi, bl) then
			return
		end
		local bm = os.clock()
		local bn = bg(bi, bm, bk)
		local bo = nil
		local bp = 9.0
		for bq, br in ipairs(a5) do
			local bs = (br.pos - bi).Magnitude
			if bs < bp then
				bp = bs
				bo = br
			end
		end
		if bo then
			bo.pos = bi
			bo.t = bm
			bo.kind = bj or bo.kind
			if bn ~= "?" or not bo.label or bo.label == "?" then
				bo.label = bn
			end
			bc(bo)
		else
			local bq = {
				pos = bi,
				t = bm,
				kind = bj or "Step",
				label = bn,
				proxy = nil,
			}
			bc(bq)
			a5[#a5 + 1] = bq
			if #a5 > a9 then
				local br = table.remove(a5, 1)
				if br then
					bd(br)
				end
			end
		end
	end

	local function bi(bj)
		if not bj or not bj:IsA("Sound") or a8[bj] or bj.Looped then
			return
		end
		a8[bj] = true
		local bk = 0
		local function bl()
			if not am("ESPFogAudio", false) or bj.Looped then
				return
			end
			local bm = os.clock()
			if bm - bk < 0.12 then
				return
			end
			local bn = be(bj)
			if not bn then
				return
			end
			bk = bm
			local bo = bj.Parent and bj.Parent.Name or ""
			local bp = bj.SoundGroup and bj.SoundGroup.Name or ""
			local bq = "Sound"
			if bo == "FootstepEmitter" or bp == "Footsteps" then
				bq = "Step"
			elseif bp == "Weapons" then
				bq = "Shot"
			end
			local br = nil
			local bs = bj.Parent
			while bs and bs ~= workspace do
				if bs:IsA("Model") then
					br = ad.getOwner(bs)
					if br and not ad.isEnemy(bs, br, am("ESPIgnoreTeam", false)) then
						return
					end
					break
				end
				bs = bs.Parent
			end
			bh(bn, bq, br, false)
		end
		a7[#a7 + 1] = bj.Played:Connect(bl)
		a7[#a7 + 1] = bj:GetPropertyChangedSignal("IsPlaying"):Connect(function()
			if bj.IsPlaying then
				bl()
			end
		end)
	end

	for bj, bk in ipairs(workspace:GetDescendants()) do
		if bk:IsA("Sound") then
			bi(bk)
		end
	end
	a7[#a7 + 1] = workspace.DescendantAdded:Connect(function(bj)
		if bj:IsA("Sound") then
			bi(bj)
		end
	end)

	local function bj(bk, bl)
		if bk and bk:IsA("BaseRemoteEvent") then
			a7[#a7 + 1] = bk.OnClientEvent:Connect(bl)
		end
	end

	bj(ad.GunFxRemote, function(bk, bl)
		if bk and bk == ap.Character then
			return
		end
		if typeof(bl) == "Vector3" then
			a3[#a3 + 1] = { pos = bl, t = os.clock() }
			if #a3 > 12 then
				table.remove(a3, 1)
			end
			local bm = typeof(bk) == "Instance" and ad.getOwner(bk) or nil
			if not bm or ad.isEnemy(bk, bm, am("ESPIgnoreTeam", false)) then
				bh(bl, "Shot", bm, true)
			end
		end
	end)

	
	bj(ad.FogNoiseRemote, function(bk, bl, bm, bn)
		local bo = (typeof(bk) == "Vector3" and bk)
			or (typeof(bl) == "Vector3" and bl)
			or (typeof(bm) == "Vector3" and bm)
			or (typeof(bn) == "Vector3" and bn)
		if not bo then
			return
		end
		local bp = (type(bk) == "number" and bk > 1000 and bk)
			or (type(bl) == "number" and bl > 1000 and bl)
			or (type(bm) == "number" and bm > 1000 and bm)
			or (type(bn) == "number" and bn > 1000 and bn)
		local bq = bp and ab:GetPlayerByUserId(bp) or nil
		bh(bo, "Step", bq, false)
	end)

	bj(ad.FogShotRemote, function(bk, bl, bm)
		local bn = (type(bk) == "number" and bk) or (type(bl) == "number" and bl) or nil
		local bo = (typeof(bl) == "Vector3" and bl) or (typeof(bk) == "Vector3" and bk) or (typeof(bm) == "Vector3" and bm) or nil
		if not bo and type(bl) == "table" then
			bo = bl.origin or bl.pos
		end
		local bp = bn and ab:GetPlayerByUserId(bn) or nil
		if bo then
			bh(bo, "Shot", bp, true)
		end
	end)

	bj(ad.FogCtlRemote, function(bk, bl, bm, bn)
		if bk == "ghost" then
			local bo = (typeof(bl) == "Vector3" and bl) or (typeof(bm) == "Vector3" and bm) or (typeof(bn) == "Vector3" and bn)
			local bp = (type(bl) == "number" and bl) or (type(bm) == "number" and bm)
			local bq = bp and ab:GetPlayerByUserId(bp) or nil
			if bo then
				bh(bo, "Step", bq, true)
			end
		end
	end)

	bj(ad.WallReplayRemote, function(bk, bl, bm)
		if typeof(bm) == "Vector3" then
			bh(bm, "Impact", nil, false)
		end
	end)

	
	local bk = setmetatable({}, { __mode = "k" })
	local function bl()
		local bm = ad.getBodyFolder()
		if bm and not bk[bm] then
			bk[bm] = true
			a7[#a7 + 1] = bm.ChildRemoved:Connect(function(bn)
				if not bn:IsA("Model") or not am("ESPFogAudio", false) then
					return
				end
				local bo = ad.getOwner(bn)
				if not ad.isEnemy(bn, bo, am("ESPIgnoreTeam", false)) then
					return
				end
				local bp = bn:FindFirstChild("HumanoidRootPart") or bn:FindFirstChild("Torso") or bn.PrimaryPart
				if bp then
					local bq = bo and bo.DisplayName or bn.Name
					a6[bo or bn] = { name = bq, pos = bp.Position, t = os.clock() }
					bh(bp.Position, "Lost", bo, true)
				end
			end)
		end
	end

	function ae.applyESP()
		if not as then
			return
		end
		local bm = am("ESPMaster", false)
		as.Enabled = bm
		as.Players = false
		as.LocalPlayer = false
		as.MaxDistance = tonumber(an("ESPMaxDistance", 0)) or 0
		as.FlagProvider = am("ESPFlags", false) and aD or nil

		local bn = am("ESPIgnoreTeam", false)
		local bo = am("ESPDummies", true)
		as.CollectTargets = function(bp)
			if not bm then
				return
			end
			local bq = os.clock()
			local br = ad.collectTargets({
				players = true,
				dummies = bo,
				ignoreTeam = bn,
			})
			for bs, bt in ipairs(br) do
				local bu = bt.model
				local bv = bt.player and bt.player.DisplayName or bu.Name
				bp[bu] = {
					name = bv,
					owner = bt.player,
					Cheap = false,
				}
				local bw = bu:FindFirstChild("HumanoidRootPart") or bu:FindFirstChild("Torso") or bu.PrimaryPart
				if bw then
					a6[bt.player or bt.bodyId or bu] = {
						name = bv,
						pos = bw.Position,
						t = bq,
					}
				end
			end

			local bs = math.clamp(tonumber(an("ESPFogDuration", 5)) or 5, 1, 15)
			if am("ESPFogAudio", false) then
				for bt = #a5, 1, -1 do
					local bu = a5[bt]
					if bq - bu.t > bs then
						bd(bu)
						table.remove(a5, bt)
					else
						bc(bu)
						if bu.proxy and bu.proxy.Parent then
							bp[bu.proxy] = {
								name = string.format("%s [%s]", bu.label or "?", bu.kind or "Step"),
								Cheap = false,
								NonHuman = true,
								NoStatus = true,
								Config = b,
							}
						end
					end
				end
			elseif #a5 > 0 then
				for bt, bu in ipairs(a5) do
					bd(bu)
				end
				table.clear(a5)
			end
		end

		as.Boxes = am("ESPBoxes", true)
		as.BoxType = an("ESPBoxType", "Normal")
		as.BoxColor = an("ESPBoxColor", Color3.fromRGB(255, 255, 255))
		as.BoxThickness = tonumber(an("ESPBoxThickness", 1)) or 1
		if as.Outlines then
			as.Outlines.Style = am("ESPBoxOutline", true) and "Full" or "None"
			as.Outlines.Color = an("ESPBoxOutlineColor", Color3.fromRGB(0, 0, 0))
		end
		if as.BoxFill then
			as.BoxFill.Enabled = am("ESPBoxFill", false)
			as.BoxFill.Color = an("ESPBoxFillColor", Color3.fromRGB(255, 255, 255))
			as.BoxFill.Transparency = tonumber(an("ESPBoxFillTransparency", 0.9)) or 0.9
		end
		if as.Chams then
			as.Chams.Enabled = am("ESPChams", false)
			as.Chams.Type = an("ESPChamsType", "Highlight")
			as.Chams.Highlight.FillColor = an("ESPChamsFill", Color3.fromRGB(59, 144, 204))
			as.Chams.Highlight.FillTransparency = tonumber(an("ESPChamsFillT", 0.6)) or 0.6
			as.Chams.Highlight.OutlineColor = an("ESPChamsOutline", Color3.fromRGB(255, 255, 255))
			as.Chams.Highlight.OutlineTransparency = tonumber(an("ESPChamsOutlineT", 0)) or 0
			as.Chams.Highlight.VisibleCheck = am("ESPChamsVisible", false)
		end

		as.Names = am("ESPNames", true)
		as.TextColor = an("ESPNameColor", Color3.fromRGB(255, 255, 255))
		as.TextSize = tonumber(an("ESPTextSize", 12)) or 12
		as.TextOutline = am("ESPTextOutline", true)
		if as.Distance then
			as.Distance.Enabled = am("ESPDistance", false)
			as.Distance.Color = an("ESPDistanceColor", Color3.fromRGB(255, 255, 255))
			as.Distance.TextSize = as.TextSize
		end
		if as.Weapon then
			as.Weapon.Enabled = am("ESPWeapon", false)
			as.Weapon.TextSize = as.TextSize
			as.Weapon.UseToolFallback = true
		end
		if as.HealthBar then
			as.HealthBar.Enabled = am("ESPHealth", true)
			as.HealthBar.Source = "Humanoid"
		end
		if as.Skeleton then
			as.Skeleton.Enabled = am("ESPSkeleton", false)
			as.Skeleton.Color = an("ESPSkeletonColor", Color3.fromRGB(255, 255, 255))
		end
		if as.Flags then
			as.Flags.Enabled = am("ESPFlags", false)
			as.Flags.Position = an("ESPFlagSide", "Right")
		end
		if as.OffScreenArrows then
			as.OffScreenArrows.Enabled = am("ESPArrows", false)
			as.OffScreenArrows.Color = an("ESPArrowColor", Color3.fromRGB(255, 255, 255))
			as.OffScreenArrows.Size = tonumber(an("ESPArrowSize", 14)) or 14
		end
	end

	local bm = 0
	function ae.step()
		LPH_ATTRIBUTES(VM(NONE))
		local bn = os.clock()
		if bn - bm >= 0.15 then
			bm = bn
			bl()
			ae.applyESP()
			a2()

			
			local bo = ad.collectTargets({
				players = true,
				dummies = am("ESPDummies", true),
				ignoreTeam = am("ESPIgnoreTeam", false),
			})
			for bp, bq in ipairs(bo) do
				local br = bq.model
				local bs = br:FindFirstChild("HumanoidRootPart") or br:FindFirstChild("Torso") or br.PrimaryPart
				if bs then
					local bt = bq.player or bq.bodyId or br
					local bu = bq.player and bq.player.DisplayName or br.Name
					a6[bt] = {
						name = bu,
						pos = bs.Position,
						t = bn,
					}
				end
			end
		end

		local bo = am("fullbright", false)
		local bp = am("customlighting", false)
		if bo or bp then
			aF()
			if bp then
				aq.Brightness = tonumber(an("worldbrightness", 3)) or 3
				aq.ClockTime = tonumber(an("worldclock", 12)) or 12
				aq.GlobalShadows = am("worldshadows", false)
				aq.Ambient = an("worldambient", Color3.fromRGB(255, 255, 255))
				aq.OutdoorAmbient = an("worldoutdoor", Color3.fromRGB(255, 255, 255))
				aq.ColorShift_Top = an("worldcolorshift", Color3.fromRGB(255, 255, 255))
				aq.ExposureCompensation = tonumber(an("worldexposure", 0.2)) or 0.2
			end
			if bo then
				aq.Ambient = Color3.fromRGB(220, 220, 220)
				aq.OutdoorAmbient = Color3.fromRGB(220, 220, 220)
				aq.Brightness = math.max(3.5, aq.Brightness)
				aq.ExposureCompensation = math.max(0.4, aq.ExposureCompensation)
				aq.GlobalShadows = false
			end
		elseif aE then
			aG()
		end

		if am("noatmohaze", false) then
			if not aO then
				aJ = aq:FindFirstChildOfClass("Atmosphere")
				aK = aJ and aJ.Density
				aL = aJ and aJ.Haze
				aM = aq:FindFirstChild("SiegeGrade")
				aN = aM and aM.Enabled
				aO = true
			end
			if aJ and aJ.Parent then
				aJ.Density = 0
				aJ.Haze = 0
			end
			if aM and aM.Parent then
				aM.Enabled = false
			end
		elseif aO then
			aO = false
			if aJ and aJ.Parent and aK then
				aJ.Density = aK
				aJ.Haze = aL or 0
			end
			if aM and aM.Parent and aN ~= nil then
				aM.Enabled = aN
			end
		end

		if am("customsky", false) then
			local bq = ah[an("skybox", "Default")]
			local br = aq:FindFirstChildOfClass("Sky")
			if br and bq then
				if not aH then
					aH = {
						Bk = br.SkyboxBk,
						Dn = br.SkyboxDn,
						Ft = br.SkyboxFt,
						Lf = br.SkyboxLf,
						Rt = br.SkyboxRt,
						Up = br.SkyboxUp,
					}
				end
				br.SkyboxBk, br.SkyboxDn, br.SkyboxFt, br.SkyboxLf, br.SkyboxRt, br.SkyboxUp = bq, bq, bq, bq, bq, bq
			elseif not bq then
				aI()
			end
		elseif aH then
			aI()
		end
	end

	local function bn()
		local bo = workspace.CurrentCamera
		if not bo then
			return
		end
		local bp = am("nofovoverride", false)
		if bp then
			if not aP then
				aQ = bo.FieldOfView
				aP = true
			end
			if ap:GetAttribute("KillCamOn") == true or ap:GetAttribute("InGameMenu") == true then
				return
			end
			local bq = math.clamp(tonumber(an("customfov", 90)) or 90, 60, 120)
			local br = bq
			local bs = ap:GetAttribute("FPAimK")
			if not am("nozoomfov", false) and type(bs) == "number" and bs > 0.02 then
				local bt = 1 + 0.15 * math.clamp(bs, 0, 1)
				br = math.deg(math.atan(math.tan(math.rad(bq) * 0.5) / bt) * 2)
			end
			if math.abs(bo.FieldOfView - br) > 0.01 then
				bo.FieldOfView = br
			end
		elseif aP then
			aP = false
			if aQ then
				bo.FieldOfView = aQ
				aQ = nil
			end
		end
	end

	
	local bo = ac.RenderStepped:Connect(bn)

	function ae.postCamStep()
		LPH_ATTRIBUTES(VM(NONE))
		bn()
		local bp = workspace.CurrentCamera
		local bq = os.clock()

		local br = am("ESPSoundAlerts", false) and Drawing and bp
		for bs = #a3, 1, -1 do
			if bq - a3[bs].t > 2.0 then
				table.remove(a3, bs)
			end
		end
		if br then
			for bs, bt in ipairs(a3) do
				local bu, bv = bp:WorldToViewportPoint(bt.pos)
				local bw = a4[bs]
				if not bw then
					local bx, by = pcall(Drawing.new, "Circle")
					if bx then
						by.Filled = false
						by.Thickness = 1.5
						by.Color = Color3.fromRGB(255, 190, 75)
						a4[bs] = by
						bw = by
					end
				end
				if bw then
					if bv and bu.Z > 0 then
						local bx = (bq - bt.t) / 2.0
						bw.Position = Vector2.new(bu.X, bu.Y)
						bw.Radius = 6 + bx * 14
						bw.Transparency = math.clamp(1 - bx, 0, 1)
						bw.Visible = true
					else
						bw.Visible = false
					end
				end
			end
			for bs = #a3 + 1, #a4 do
				a4[bs].Visible = false
			end
		else
			for bs, bt in ipairs(a4) do
				bt.Visible = false
			end
		end
	end

	function ae.applyChams()
		a2()
	end

	function ae.recordAudioTest(bp, bq, br)
		bh(bp, bq, br, true)
	end

	function ae.unload()
		if bo then
			bo:Disconnect()
			bo = nil
		end
		for bp, bq in ipairs(a7) do
			pcall(bq.Disconnect, bq)
		end
		table.clear(a7)
		for bp, bq in ipairs(a4) do
			pcall(bq.Remove, bq)
		end
		table.clear(a4)
		for bp, bq in ipairs(a5) do
			bd(bq)
		end
		table.clear(a5)
		table.clear(a6)
		local bp = workspace.CurrentCamera
		local bq = bp and bp:FindFirstChild("VaultAudioProxies")
		if bq then
			pcall(bq.Destroy, bq)
		end
		a1()
		aG()
		aI()
		if aO then
			if aJ and aJ.Parent and aK then
				aJ.Density = aK
				aJ.Haze = aL or 0
			end
			if aM and aM.Parent and aN ~= nil then
				aM.Enabled = aN
			end
		end
		if aP and aQ and workspace.CurrentCamera then
			workspace.CurrentCamera.FieldOfView = aQ
		end
	end
end

return ae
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
	al:AddSlider("walkspeed", { Text = "Walk speed", Default = 16, Min = 12, Max = 25, Rounding = 1 })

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

	function af.postCamStep()
		LPH_ATTRIBUTES(VM(NONE))
		local ao = ak.Character
		local ap = ao and ao:FindFirstChildOfClass("Humanoid")
		if not ap or ap.Health <= 0 then
			return
		end

		if ah("speedmod", false) and not ao:GetAttribute("RoundFreeze") then
			local aq = math.clamp(tonumber(ai("walkspeed", 16)) or 16, 12, 25)
			if math.abs(ap.WalkSpeed - aq) > 0.05 then
				ap.WalkSpeed = aq
			end
		end
	end

	function af.unload()
		if an then
			an:Disconnect()
			an = nil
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
	if as and as.preCamStep then
		as.preCamStep()
	end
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
