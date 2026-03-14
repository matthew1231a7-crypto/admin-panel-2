--[[
    Orb Hub | Admin Panel v2
    Key: toxkeyonly
    Rewritten for Xeno executor
]]--

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local MarketplaceService = game:GetService("MarketplaceService")

local lp = Players.LocalPlayer

-- Clean up old instances
pcall(function()
    local old = CoreGui:FindFirstChild("OrbAdmin_GUI")
    if old then old:Destroy() end
end)

-------------------------------------------------------------------------
-- KEY SYSTEM
-------------------------------------------------------------------------
local VALID_KEY = "toxkeyonly"

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "OrbAdmin_GUI"
KeyGui.ResetOnSpawn = false
KeyGui.IgnoreGuiInset = true
KeyGui.DisplayOrder = 999
KeyGui.Parent = CoreGui

-- Dark overlay
local Overlay = Instance.new("Frame")
Overlay.Size = UDim2.new(1,0,1,0)
Overlay.BackgroundColor3 = Color3.fromRGB(0,0,0)
Overlay.BackgroundTransparency = 0.4
Overlay.BorderSizePixel = 0
Overlay.Parent = KeyGui

-- Card
local KC = Instance.new("Frame")
KC.Size = UDim2.new(0,360,0,280)
KC.Position = UDim2.new(0.5,-180,0.5,-140)
KC.BackgroundColor3 = Color3.fromRGB(12,10,6)
KC.BorderSizePixel = 0
KC.Parent = KeyGui

local KCCorner = Instance.new("UICorner")
KCCorner.CornerRadius = UDim.new(0,14)
KCCorner.Parent = KC

local KCStroke = Instance.new("UIStroke")
KCStroke.Color = Color3.fromRGB(255,215,0)
KCStroke.Thickness = 2
KCStroke.Parent = KC

-- Top gold bar
local KBar = Instance.new("Frame")
KBar.Size = UDim2.new(1,0,0,4)
KBar.BackgroundColor3 = Color3.fromRGB(255,215,0)
KBar.BorderSizePixel = 0
KBar.Parent = KC
local KBarCorner = Instance.new("UICorner")
KBarCorner.CornerRadius = UDim.new(0,14)
KBarCorner.Parent = KBar

-- Title
local KTitle = Instance.new("TextLabel")
KTitle.Size = UDim2.new(1,0,0,44)
KTitle.Position = UDim2.new(0,0,0,14)
KTitle.BackgroundTransparency = 1
KTitle.Text = "👑  Admin Panel"
KTitle.TextColor3 = Color3.fromRGB(255,215,0)
KTitle.Font = Enum.Font.GothamBold
KTitle.TextSize = 24
KTitle.Parent = KC

local KSub = Instance.new("TextLabel")
KSub.Size = UDim2.new(1,0,0,18)
KSub.Position = UDim2.new(0,0,0,58)
KSub.BackgroundTransparency = 1
KSub.Text = "Orb Hub  •  Admin Only"
KSub.TextColor3 = Color3.fromRGB(100,80,20)
KSub.Font = Enum.Font.Gotham
KSub.TextSize = 11
KSub.Parent = KC

-- Divider
local KDiv = Instance.new("Frame")
KDiv.Size = UDim2.new(0.88,0,0,1)
KDiv.Position = UDim2.new(0.06,0,0,82)
KDiv.BackgroundColor3 = Color3.fromRGB(255,215,0)
KDiv.BackgroundTransparency = 0.7
KDiv.BorderSizePixel = 0
KDiv.Parent = KC

-- Key label
local KLbl = Instance.new("TextLabel")
KLbl.Size = UDim2.new(0.88,0,0,18)
KLbl.Position = UDim2.new(0.06,0,0,92)
KLbl.BackgroundTransparency = 1
KLbl.Text = "ADMIN KEY"
KLbl.TextColor3 = Color3.fromRGB(255,215,0)
KLbl.Font = Enum.Font.GothamBold
KLbl.TextSize = 10
KLbl.TextXAlignment = Enum.TextXAlignment.Left
KLbl.Parent = KC

-- Key input
local KBox = Instance.new("TextBox")
KBox.Size = UDim2.new(0.88,0,0,42)
KBox.Position = UDim2.new(0.06,0,0,112)
KBox.BackgroundColor3 = Color3.fromRGB(20,16,6)
KBox.TextColor3 = Color3.fromRGB(255,215,0)
KBox.PlaceholderText = "Enter admin key..."
KBox.PlaceholderColor3 = Color3.fromRGB(70,55,15)
KBox.Text = ""
KBox.Font = Enum.Font.GothamBold
KBox.TextSize = 14
KBox.ClearTextOnFocus = false
KBox.BorderSizePixel = 0
KBox.Parent = KC
local KBoxCorner = Instance.new("UICorner")
KBoxCorner.CornerRadius = UDim.new(0,8)
KBoxCorner.Parent = KBox
local KBoxStroke = Instance.new("UIStroke")
KBoxStroke.Color = Color3.fromRGB(255,215,0)
KBoxStroke.Thickness = 1.5
KBoxStroke.Transparency = 0.5
KBoxStroke.Parent = KBox

-- Status
local KStatus = Instance.new("TextLabel")
KStatus.Size = UDim2.new(0.88,0,0,20)
KStatus.Position = UDim2.new(0.06,0,0,160)
KStatus.BackgroundTransparency = 1
KStatus.Text = ""
KStatus.TextColor3 = Color3.fromRGB(239,68,68)
KStatus.Font = Enum.Font.GothamBold
KStatus.TextSize = 11
KStatus.TextXAlignment = Enum.TextXAlignment.Left
KStatus.Parent = KC

-- Submit
local KSubmit = Instance.new("TextButton")
KSubmit.Size = UDim2.new(0.88,0,0,44)
KSubmit.Position = UDim2.new(0.06,0,0,184)
KSubmit.BackgroundColor3 = Color3.fromRGB(255,215,0)
KSubmit.TextColor3 = Color3.fromRGB(0,0,0)
KSubmit.Text = "👑  Access Admin Panel"
KSubmit.Font = Enum.Font.GothamBold
KSubmit.TextSize = 14
KSubmit.BorderSizePixel = 0
KSubmit.Parent = KC
local KSubmitCorner = Instance.new("UICorner")
KSubmitCorner.CornerRadius = UDim.new(0,9)
KSubmitCorner.Parent = KSubmit

-- Credits
local KCredits = Instance.new("TextLabel")
KCredits.Size = UDim2.new(1,0,0,16)
KCredits.Position = UDim2.new(0,0,0,244)
KCredits.BackgroundTransparency = 1
KCredits.Text = "Made by Tox  •  Testers: TTV & Satoru"
KCredits.TextColor3 = Color3.fromRGB(50,40,10)
KCredits.Font = Enum.Font.GothamBold
KCredits.TextSize = 10
KCredits.Parent = KC

local keyPassed = false

local function shakeKC()
    local orig = KC.Position
    for i = 1, 8 do
        KC.Position = orig + UDim2.new(0, (i%2==0 and 7 or -7), 0, 0)
        task.wait(0.04)
    end
    KC.Position = orig
end

local function checkKey()
    local entered = KBox.Text:lower():gsub("%s+","")
    if entered == VALID_KEY then
        keyPassed = true
        KStatus.TextColor3 = Color3.fromRGB(34,197,94)
        KStatus.Text = "✅  Access granted!"
        KSubmit.Text = "✅  Verified"
        KSubmit.BackgroundColor3 = Color3.fromRGB(34,197,94)
        task.wait(0.8)
        KeyGui:Destroy()
        -- Build admin panel
        task.spawn(buildAdminPanel)
    else
        shakeKC()
        KStatus.TextColor3 = Color3.fromRGB(239,68,68)
        KStatus.Text = "❌  Wrong key!"
        KCStroke.Color = Color3.fromRGB(239,68,68)
        task.wait(0.5)
        KCStroke.Color = Color3.fromRGB(255,215,0)
    end
end

KSubmit.MouseButton1Click:Connect(checkKey)
KBox.FocusLost:Connect(function(enter) if enter then checkKey() end end)

-------------------------------------------------------------------------
-- ADMIN PANEL BUILDER
-------------------------------------------------------------------------
function buildAdminPanel()

    local AdminGui = Instance.new("ScreenGui")
    AdminGui.Name = "OrbAdmin_Panel"
    AdminGui.ResetOnSpawn = false
    AdminGui.IgnoreGuiInset = true
    AdminGui.DisplayOrder = 100
    AdminGui.Parent = CoreGui

    -- Helper functions
    local function new(class, props)
        local obj = Instance.new(class)
        for k,v in pairs(props) do
            if k ~= "Parent" then pcall(function() obj[k] = v end) end
        end
        if props.Parent then obj.Parent = props.Parent end
        return obj
    end

    local function drag(frame, handle)
        handle = handle or frame
        local d, ds, sp
        handle.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch then
                d=true; ds=i.Position; sp=frame.Position
                i.Changed:Connect(function()
                    if i.UserInputState == Enum.UserInputState.End then d=false end
                end)
            end
        end)
        UserInputService.InputChanged:Connect(function(i)
            if d and (i.UserInputType == Enum.UserInputType.MouseMovement
            or i.UserInputType == Enum.UserInputType.Touch) then
                local dt = i.Position - ds
                frame.Position = UDim2.new(sp.X.Scale, sp.X.Offset+dt.X, sp.Y.Scale, sp.Y.Offset+dt.Y)
            end
        end)
    end

    -- Toggle button
    local TogBtn = new("TextButton",{
        Size=UDim2.new(0,46,0,46),
        Position=UDim2.new(0,14,0.5,-23),
        BackgroundColor3=Color3.fromRGB(12,10,6),
        Text="👑", TextSize=20,
        BorderSizePixel=0, Parent=AdminGui,
    })
    new("UICorner",{CornerRadius=UDim.new(0,10),Parent=TogBtn})
    new("UIStroke",{Color=Color3.fromRGB(255,215,0),Thickness=2,Parent=TogBtn})
    drag(TogBtn)

    -- Main window
    local Win = new("Frame",{
        Size=UDim2.new(0,720,0,540),
        Position=UDim2.new(0.5,-360,0.5,-270),
        BackgroundColor3=Color3.fromRGB(9,8,4),
        BorderSizePixel=0, Visible=true,
        Parent=AdminGui,
    })
    new("UICorner",{CornerRadius=UDim.new(0,14),Parent=Win})
    new("UIStroke",{Color=Color3.fromRGB(255,215,0),Thickness=1.5,Transparency=0.4,Parent=Win})

    -- Gold top bar
    local WBar = new("Frame",{Size=UDim2.new(1,0,0,4),BorderSizePixel=0,Parent=Win})
    new("UICorner",{CornerRadius=UDim.new(0,14),Parent=WBar})
    local wG = Instance.new("UIGradient",WBar)
    wG.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255,215,0)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,140,0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255,215,0)),
    })
    task.spawn(function()
        local t=0
        while AdminGui.Parent do
            t=t+0.01; wG.Offset=Vector2.new(math.sin(t)*0.5,0); task.wait(0.03)
        end
    end)

    -- Header
    local Header = new("Frame",{Size=UDim2.new(1,0,0,52),BackgroundTransparency=1,Parent=Win})
    drag(Win, Header)

    new("TextLabel",{
        Size=UDim2.new(0,280,0,32),Position=UDim2.new(0,16,0,10),
        BackgroundTransparency=1,Text="👑  Orb Hub Admin Panel",
        TextColor3=Color3.fromRGB(255,215,0),Font=Enum.Font.GothamBold,TextSize=20,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=Header,
    })
    new("TextLabel",{
        Size=UDim2.new(0,260,0,14),Position=UDim2.new(0,18,0,36),
        BackgroundTransparency=1,Text="Made by Tox  •  Testers: TTV & Satoru",
        TextColor3=Color3.fromRGB(70,55,15),Font=Enum.Font.GothamBold,TextSize=10,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=Header,
    })

    -- Online count
    local CountBadge = new("Frame",{
        Size=UDim2.new(0,90,0,24),Position=UDim2.new(1,-200,0.5,-12),
        BackgroundColor3=Color3.fromRGB(255,215,0),BackgroundTransparency=0.8,Parent=Header,
    })
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=CountBadge})
    local CountLbl = new("TextLabel",{
        Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,
        Text="0 online",TextColor3=Color3.fromRGB(255,215,0),
        Font=Enum.Font.GothamBold,TextSize=11,Parent=CountBadge,
    })

    -- Close
    local CloseBtn = new("TextButton",{
        Size=UDim2.new(0,28,0,28),Position=UDim2.new(1,-42,0.5,-14),
        BackgroundColor3=Color3.fromRGB(239,68,68),BackgroundTransparency=0.7,
        TextColor3=Color3.fromRGB(239,68,68),Text="✕",
        Font=Enum.Font.GothamBold,TextSize=13,BorderSizePixel=0,Parent=Header,
    })
    new("UICorner",{CornerRadius=UDim.new(0,7),Parent=CloseBtn})

    new("Frame",{
        Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,0,52),
        BackgroundColor3=Color3.fromRGB(255,215,0),BackgroundTransparency=0.85,
        BorderSizePixel=0,Parent=Win,
    })

    -- Left: player list
    local LeftPanel = new("Frame",{
        Size=UDim2.new(0,200,1,-58),Position=UDim2.new(0,4,0,54),
        BackgroundColor3=Color3.fromRGB(10,8,3),BorderSizePixel=0,Parent=Win,
    })
    new("UICorner",{CornerRadius=UDim.new(0,10),Parent=LeftPanel})
    new("UIStroke",{Color=Color3.fromRGB(255,215,0),Thickness=1,Transparency=0.85,Parent=LeftPanel})

    new("TextLabel",{
        Size=UDim2.new(1,0,0,28),Position=UDim2.new(0,0,0,4),
        BackgroundTransparency=1,Text="👥  Players",
        TextColor3=Color3.fromRGB(255,215,0),Font=Enum.Font.GothamBold,TextSize=12,
        Parent=LeftPanel,
    })

    local PlayerList = new("ScrollingFrame",{
        Size=UDim2.new(1,-6,1,-36),Position=UDim2.new(0,3,0,34),
        BackgroundTransparency=1,BorderSizePixel=0,
        ScrollBarThickness=2,ScrollBarImageColor3=Color3.fromRGB(255,215,0),
        AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),
        Parent=LeftPanel,
    })
    new("UIListLayout",{Padding=UDim.new(0,3),Parent=PlayerList})
    new("UIPadding",{PaddingTop=UDim.new(0,2),PaddingLeft=UDim.new(0,2),PaddingRight=UDim.new(0,2),Parent=PlayerList})

    -- Right: info + actions
    local RightPanel = new("Frame",{
        Size=UDim2.new(1,-212,1,-58),Position=UDim2.new(0,210,0,54),
        BackgroundTransparency=1,Parent=Win,
    })

    -- Info card
    local InfoCard = new("Frame",{
        Size=UDim2.new(1,0,0,170),
        BackgroundColor3=Color3.fromRGB(14,11,4),BorderSizePixel=0,Parent=RightPanel,
    })
    new("UICorner",{CornerRadius=UDim.new(0,10),Parent=InfoCard})
    new("UIStroke",{Color=Color3.fromRGB(255,215,0),Thickness=1,Transparency=0.75,Parent=InfoCard})

    -- Avatar placeholder
    local AvatarBox = new("Frame",{
        Size=UDim2.new(0,60,0,60),Position=UDim2.new(0,10,0,10),
        BackgroundColor3=Color3.fromRGB(20,16,5),BorderSizePixel=0,Parent=InfoCard,
    })
    new("UICorner",{CornerRadius=UDim.new(0,8),Parent=AvatarBox})
    new("UIStroke",{Color=Color3.fromRGB(255,215,0),Thickness=1,Transparency=0.6,Parent=AvatarBox})
    new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="👤",TextSize=28,Parent=AvatarBox})

    -- Details
    local DisplayNameLbl = new("TextLabel",{
        Size=UDim2.new(0.75,0,0,22),Position=UDim2.new(0,80,0,8),
        BackgroundTransparency=1,Text="Select a player →",
        TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=15,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=InfoCard,
    })
    local UsernameLbl = new("TextLabel",{
        Size=UDim2.new(0.75,0,0,14),Position=UDim2.new(0,80,0,32),
        BackgroundTransparency=1,Text="@—",
        TextColor3=Color3.fromRGB(100,80,30),Font=Enum.Font.Gotham,TextSize=11,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=InfoCard,
    })
    local UserIdLbl = new("TextLabel",{
        Size=UDim2.new(0.75,0,0,12),Position=UDim2.new(0,80,0,48),
        BackgroundTransparency=1,Text="ID: —",
        TextColor3=Color3.fromRGB(70,55,20),Font=Enum.Font.Gotham,TextSize=10,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=InfoCard,
    })
    local AgeLbl = new("TextLabel",{
        Size=UDim2.new(0.75,0,0,12),Position=UDim2.new(0,80,0,62),
        BackgroundTransparency=1,Text="Age: —  |  Friends: —  |  Premium: —",
        TextColor3=Color3.fromRGB(70,55,20),Font=Enum.Font.Gotham,TextSize=10,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=InfoCard,
    })

    -- Game row
    local GameRow = new("Frame",{
        Size=UDim2.new(1,-20,0,36),Position=UDim2.new(0,10,0,80),
        BackgroundColor3=Color3.fromRGB(20,16,5),BorderSizePixel=0,Parent=InfoCard,
    })
    new("UICorner",{CornerRadius=UDim.new(0,7),Parent=GameRow})
    local GameLbl = new("TextLabel",{
        Size=UDim2.new(0.65,0,1,0),Position=UDim2.new(0,10,0,0),
        BackgroundTransparency=1,Text="🎮  —",
        TextColor3=Color3.fromRGB(200,180,80),Font=Enum.Font.GothamBold,TextSize=11,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=GameRow,
    })
    local JoinBtn = new("TextButton",{
        Size=UDim2.new(0,80,0,26),Position=UDim2.new(1,-86,0.5,-13),
        BackgroundColor3=Color3.fromRGB(34,197,94),BackgroundTransparency=0.1,
        TextColor3=Color3.new(1,1,1),Text="🔗 Copy Join",
        Font=Enum.Font.GothamBold,TextSize=10,BorderSizePixel=0,Parent=GameRow,
    })
    new("UICorner",{CornerRadius=UDim.new(0,6),Parent=JoinBtn})

    local JobLbl = new("TextLabel",{
        Size=UDim2.new(1,-20,0,18),Position=UDim2.new(0,10,0,122),
        BackgroundTransparency=1,Text="Job ID: —",
        TextColor3=Color3.fromRGB(50,40,15),Font=Enum.Font.Gotham,TextSize=9,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=InfoCard,
    })

    -- Actions label
    new("TextLabel",{
        Size=UDim2.new(1,0,0,18),Position=UDim2.new(0,2,0,176),
        BackgroundTransparency=1,Text="  ⚡ ACTIONS",
        TextColor3=Color3.fromRGB(70,55,20),Font=Enum.Font.GothamBold,TextSize=10,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=RightPanel,
    })

    -- Actions grid
    local ActGrid = new("ScrollingFrame",{
        Size=UDim2.new(1,0,1,-198),Position=UDim2.new(0,0,0,196),
        BackgroundTransparency=1,BorderSizePixel=0,
        ScrollBarThickness=2,ScrollBarImageColor3=Color3.fromRGB(255,215,0),
        AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),
        Parent=RightPanel,
    })
    local GL = Instance.new("UIGridLayout",ActGrid)
    GL.CellSize = UDim2.new(0.31,0,0,34)
    GL.CellPadding = UDim2.new(0.01,0,0,5)
    GL.HorizontalAlignment = Enum.HorizontalAlignment.Center
    new("UIPadding",{PaddingTop=UDim.new(0,4),Parent=ActGrid})

    local selectedPlayer = nil

    local function addBtn(label, color, cb)
        local B = new("TextButton",{
            BackgroundColor3=color,BackgroundTransparency=0.25,
            TextColor3=Color3.new(1,1,1),Text=label,
            Font=Enum.Font.GothamBold,TextSize=10,
            BorderSizePixel=0,Parent=ActGrid,
        })
        new("UICorner",{CornerRadius=UDim.new(0,7),Parent=B})
        B.MouseButton1Click:Connect(function()
            if cb then pcall(cb) end
        end)
        return B
    end

    -- All 30 actions
    addBtn("📍 TP to Me",     Color3.fromRGB(41,128,255), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local mHRP = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        local tHRP = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        if mHRP and tHRP then tHRP.CFrame = mHRP.CFrame * CFrame.new(4,0,0) end
    end)

    addBtn("🚀 TP to Them",   Color3.fromRGB(41,128,255), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local mHRP = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        local tHRP = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        if mHRP and tHRP then mHRP.CFrame = tHRP.CFrame * CFrame.new(4,0,0) end
    end)

    addBtn("👁️ Spectate",      Color3.fromRGB(168,85,247), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hum = selectedPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then workspace.CurrentCamera.CameraSubject = hum end
    end)

    addBtn("📷 Reset Cam",    Color3.fromRGB(107,114,128), function()
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
        local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
        if hum then workspace.CurrentCamera.CameraSubject = hum end
    end)

    addBtn("💀 Kill",          Color3.fromRGB(239,68,68), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hum = selectedPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = 0 end
    end)

    addBtn("❤️ Heal",           Color3.fromRGB(34,197,94), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hum = selectedPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = hum.MaxHealth end
    end)

    addBtn("⚡ Speed x3",      Color3.fromRGB(251,191,36), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hum = selectedPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 48 end
    end)

    addBtn("🐢 Slow",          Color3.fromRGB(251,146,60), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hum = selectedPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 4 end
    end)

    addBtn("🚶 Normal Spd",   Color3.fromRGB(107,114,128), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hum = selectedPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end)

    addBtn("🦘 High Jump",     Color3.fromRGB(6,182,212), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hum = selectedPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = 150 end
    end)

    addBtn("🔒 Freeze",        Color3.fromRGB(45,55,72), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hrp = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.Anchored = true end
    end)

    addBtn("🔓 Unfreeze",      Color3.fromRGB(34,197,94), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hrp = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.Anchored = false end
    end)

    addBtn("👻 Invisible",     Color3.fromRGB(168,85,247), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        for _, p in pairs(selectedPlayer.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.Transparency = 1 end
        end
    end)

    addBtn("👀 Visible",       Color3.fromRGB(52,211,153), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        for _, p in pairs(selectedPlayer.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.Transparency = 0 end
        end
    end)

    addBtn("🎯 ESP On/Off",    Color3.fromRGB(41,128,255), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local ex = selectedPlayer.Character:FindFirstChild("AdminESP")
        if ex then ex:Destroy() return end
        local h = Instance.new("Highlight")
        h.Name = "AdminESP"
        h.Adornee = selectedPlayer.Character
        h.FillColor = Color3.fromRGB(255,215,0)
        h.FillTransparency = 0.4
        h.OutlineColor = Color3.fromRGB(255,215,0)
        h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        h.Parent = selectedPlayer.Character
    end)

    addBtn("🎆 Launch Up",     Color3.fromRGB(236,72,153), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hrp = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then hrp.AssemblyLinearVelocity = Vector3.new(0,250,0) end
    end)

    addBtn("💥 Explode",       Color3.fromRGB(239,68,68), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hrp = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local e = Instance.new("Explosion")
            e.Position = hrp.Position
            e.BlastRadius = 12
            e.BlastPressure = 500000
            e.Parent = workspace
        end
    end)

    addBtn("🔄 Respawn",       Color3.fromRGB(251,146,60), function()
        if not selectedPlayer then return end
        selectedPlayer:LoadCharacter()
    end)

    addBtn("🎨 Random Clr",   Color3.fromRGB(168,85,247), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        for _, p in pairs(selectedPlayer.Character:GetDescendants()) do
            if p:IsA("BasePart") then
                p.Color = Color3.fromRGB(math.random(0,255),math.random(0,255),math.random(0,255))
            end
        end
    end)

    addBtn("📋 Copy Name",     Color3.fromRGB(99,102,241), function()
        if not selectedPlayer then return end
        pcall(function() setclipboard(selectedPlayer.Name) end)
    end)

    addBtn("🆔 Copy ID",       Color3.fromRGB(99,102,241), function()
        if not selectedPlayer then return end
        pcall(function() setclipboard(tostring(selectedPlayer.UserId)) end)
    end)

    addBtn("🌐 Profile URL",   Color3.fromRGB(59,130,246), function()
        if not selectedPlayer then return end
        pcall(function() setclipboard("https://www.roblox.com/users/"..selectedPlayer.UserId.."/profile") end)
    end)

    addBtn("📍 Get Position",  Color3.fromRGB(34,197,94), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hrp = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local p = hrp.Position
            pcall(function() setclipboard(string.format("%.1f, %.1f, %.1f",p.X,p.Y,p.Z)) end)
        end
    end)

    addBtn("🌍 TP Spawn",      Color3.fromRGB(34,197,94), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        local hrp = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        local spawn = workspace:FindFirstChildWhichIsA("SpawnLocation",true)
        if hrp and spawn then hrp.CFrame = spawn.CFrame + Vector3.new(0,5,0) end
    end)

    addBtn("📏 Size x2",       Color3.fromRGB(6,182,212), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        for _, p in pairs(selectedPlayer.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.Size = p.Size * 2 end
        end
    end)

    addBtn("📏 Size Reset",    Color3.fromRGB(107,114,128), function()
        if not selectedPlayer then return end
        selectedPlayer:LoadCharacter()
    end)

    addBtn("🎭 Noclip",        Color3.fromRGB(45,55,72), function()
        if not selectedPlayer or not selectedPlayer.Character then return end
        task.spawn(function()
            for i=1,60 do
                if selectedPlayer and selectedPlayer.Character then
                    for _, p in pairs(selectedPlayer.Character:GetDescendants()) do
                        if p:IsA("BasePart") then p.CanCollide = false end
                    end
                end
                task.wait(0.1)
            end
        end)
    end)

    addBtn("📊 Print Stats",   Color3.fromRGB(99,102,241), function()
        if not selectedPlayer then return end
        print("=== ADMIN PANEL: "..selectedPlayer.Name.." ===")
        print("Display Name: "..selectedPlayer.DisplayName)
        print("User ID: "..selectedPlayer.UserId)
        print("Account Age: "..selectedPlayer.AccountAge.." days")
        print("Premium: "..tostring(selectedPlayer.MembershipType==Enum.MembershipType.Premium))
        print("Game ID: "..game.PlaceId)
        print("Job ID: "..game.JobId)
    end)

    addBtn("ℹ️ Full Info Copy", Color3.fromRGB(99,102,241), function()
        if not selectedPlayer then return end
        local info = string.format(
            "Name: %s | Display: %s | ID: %d | Age: %d days | Premium: %s | Game: %d | Job: %s",
            selectedPlayer.Name, selectedPlayer.DisplayName, selectedPlayer.UserId,
            selectedPlayer.AccountAge,
            tostring(selectedPlayer.MembershipType==Enum.MembershipType.Premium),
            game.PlaceId, game.JobId
        )
        pcall(function() setclipboard(info) end)
    end)

    addBtn("🔫 All ESP On",    Color3.fromRGB(255,80,80), function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= lp and p.Character then
                local ex = p.Character:FindFirstChild("AdminESP")
                if not ex then
                    local h = Instance.new("Highlight")
                    h.Name = "AdminESP"
                    h.Adornee = p.Character
                    h.FillColor = Color3.fromRGB(255,80,80)
                    h.FillTransparency = 0.4
                    h.OutlineColor = Color3.fromRGB(255,80,80)
                    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    h.Parent = p.Character
                end
            end
        end
    end)

    addBtn("❌ All ESP Off",    Color3.fromRGB(107,114,128), function()
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character then
                local ex = p.Character:FindFirstChild("AdminESP")
                if ex then ex:Destroy() end
            end
        end
    end)

    -----------------------------------------------------------------------
    -- PLAYER LIST BUILDER
    -----------------------------------------------------------------------
    local function getGameName()
        local ok, info = pcall(function()
            return MarketplaceService:GetProductInfo(game.PlaceId).Name
        end)
        return ok and info or "Place "..game.PlaceId
    end

    local function refreshList()
        for _, c in pairs(PlayerList:GetChildren()) do
            if c:IsA("GuiObject") then c:Destroy() end
        end
        local count = 0
        for _, p in pairs(Players:GetPlayers()) do
            count = count + 1
            local isSelected = selectedPlayer == p

            local Card = new("TextButton",{
                Size=UDim2.new(1,0,0,50),
                BackgroundColor3=isSelected and Color3.fromRGB(22,18,5) or Color3.fromRGB(15,12,4),
                BorderSizePixel=0,Text="",Parent=PlayerList,
            })
            new("UICorner",{CornerRadius=UDim.new(0,8),Parent=Card})
            if isSelected then
                new("UIStroke",{Color=Color3.fromRGB(255,215,0),Thickness=1,Transparency=0.3,Parent=Card})
            end

            -- Green dot
            new("Frame",{
                Size=UDim2.new(0,3,0.55,0),Position=UDim2.new(0,0,0.225,0),
                BackgroundColor3=Color3.fromRGB(34,197,94),BorderSizePixel=0,Parent=Card,
            })

            new("TextLabel",{
                Size=UDim2.new(1,-12,0,18),Position=UDim2.new(0,8,0,7),
                BackgroundTransparency=1,Text=p.DisplayName,
                TextColor3=isSelected and Color3.fromRGB(255,215,0) or Color3.fromRGB(220,215,190),
                Font=Enum.Font.GothamBold,TextSize=12,
                TextXAlignment=Enum.TextXAlignment.Left,Parent=Card,
            })
            new("TextLabel",{
                Size=UDim2.new(1,-12,0,14),Position=UDim2.new(0,8,0,27),
                BackgroundTransparency=1,Text="@"..p.Name,
                TextColor3=Color3.fromRGB(60,50,15),Font=Enum.Font.Gotham,TextSize=10,
                TextXAlignment=Enum.TextXAlignment.Left,Parent=Card,
            })

            Card.MouseButton1Click:Connect(function()
                selectedPlayer = p

                -- Update info panel
                DisplayNameLbl.Text = p.DisplayName
                UsernameLbl.Text    = "@"..p.Name
                UserIdLbl.Text      = "ID: "..p.UserId
                AgeLbl.Text         = "Age: "..p.AccountAge.."d  |  Friends: "..p:GetFriendCount().."  |  Premium: "..tostring(p.MembershipType==Enum.MembershipType.Premium)
                GameLbl.Text        = "🎮  "..getGameName()
                JobLbl.Text         = "Job ID: "..game.JobId

                refreshList()
            end)
        end
        CountLbl.Text = count.." online"
    end

    -- Join button
    JoinBtn.MouseButton1Click:Connect(function()
        local link = "roblox://experiences/start?placeId="..game.PlaceId.."&gameInstanceId="..game.JobId
        pcall(function() setclipboard(link) end)
        JoinBtn.Text = "✅ Copied!"
        task.wait(2); JoinBtn.Text = "🔗 Copy Join"
    end)

    refreshList()
    Players.PlayerAdded:Connect(function() task.wait(0.5); refreshList() end)
    Players.PlayerRemoving:Connect(function(p)
        if selectedPlayer == p then
            selectedPlayer = nil
            DisplayNameLbl.Text = "Select a player →"
            UsernameLbl.Text = "@—"
            UserIdLbl.Text = "ID: —"
            AgeLbl.Text = "Age: —"
            GameLbl.Text = "🎮  —"
            JobLbl.Text = "Job ID: —"
        end
        task.wait(0.1); refreshList()
    end)

    task.spawn(function()
        while AdminGui.Parent do task.wait(15); refreshList() end
    end)

    -- Toggle
    local isOpen = true
    TogBtn.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        Win.Visible = isOpen
        if isOpen then
            Win.Size = UDim2.new(0,720,0,0)
            Win.Position = UDim2.new(0.5,-360,0.5,0)
            TweenService:Create(Win,TweenInfo.new(0.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
                Size=UDim2.new(0,720,0,540),
                Position=UDim2.new(0.5,-360,0.5,-270),
            }):Play()
            refreshList()
        end
    end)

    CloseBtn.MouseButton1Click:Connect(function()
        isOpen = false
        TweenService:Create(Win,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{
            Size=UDim2.new(0,720,0,0),
            Position=UDim2.new(0.5,-360,0.5,0),
        }):Play()
        task.wait(0.2); Win.Visible = false
    end)

    -- Open animation
    Win.Size = UDim2.new(0,720,0,0)
    Win.Position = UDim2.new(0.5,-360,0.5,0)
    TweenService:Create(Win,TweenInfo.new(0.4,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
        Size=UDim2.new(0,720,0,540),
        Position=UDim2.new(0.5,-360,0.5,-270),
    }):Play()

    print("👑 Admin Panel loaded! Key: toxkeyonly")
end
