do
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Event:connect(function() -- line: 3
        game:GetService("ReplicatedStorage").MainEvent:FireServer("Reset")
    end)
    task.spawn(function() -- line: 7
        -- upvalues:
        --  [1] BindableEvent (copy)

        repeat
            local Success = pcall(function() -- line: 9
                -- upvalues:
                --  [1] BindableEvent (ref)

                game:GetService("StarterGui"):SetCore("ResetButtonCallback", BindableEvent)
            end)

            if not Success then
                task.wait(0.1)
            end
        until Success
    end)
end
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
game:GetService("Lighting")
local Debris = game:GetService("Debris")
local TextChatService = game:GetService("TextChatService")
local Satchel_m = require(Players.LocalPlayer.PlayerScripts:WaitForChild("Satchel").Satchel)
local t = {}
local LocalPlayer = Players.LocalPlayer
local v2 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
Satchel_m:SetBackpackEnabled(false)
local CurrentCamera = workspace.CurrentCamera
local mouse = LocalPlayer:GetMouse()
v2:WaitForChild("Humanoid")
v2:WaitForChild("FULLY_LOADED_CHAR", 20)
local DataFolder = LocalPlayer:WaitForChild("DataFolder")
local v3 = nil
local BodyEffects = v2.BodyEffects
local MainScreenGui = LocalPlayer.PlayerGui:WaitForChild("MainScreenGui")
local AnimationPacks = LocalPlayer.PlayerGui:WaitForChild("AnimationPacks")
local WeaponSkinsGUI = MainScreenGui:FindFirstChild("WeaponSkinsGUI")
local Wrapper = WeaponSkinsGUI.Body.Wrapper
local CrateOpening = Wrapper.CrateOpening
local SkinView = Wrapper.SkinView
local Guns = SkinView.Guns
local Skins = SkinView.Skins
local Crew = MainScreenGui.Crew
local CrateOpening_1 = WeaponSkinsGUI.Body.CrateOpening
local Humanoid = v2.Humanoid
Wrapper = ReplicatedStorage.ClientAnimations
Humanoid:LoadAnimation(Wrapper.Sprint)
local animationTrack_1 = Humanoid:LoadAnimation(Wrapper.SmallGunAim)
local animationTrack_2 = Humanoid:LoadAnimation(Wrapper.SmallGunAimShot)
local animationTrack_3 = Humanoid:LoadAnimation(Wrapper.SmallGunShot)
local animationTrack_4 = Humanoid:LoadAnimation(Wrapper.Stomp)
local animationTrack_5 = Humanoid:LoadAnimation(Wrapper.Crouching)
local MainModule_m = require(ReplicatedStorage.MainModule)
local StompModule = ReplicatedStorage.StompModule
local v4 = require(StompModule)
local MainEvent = ReplicatedStorage.MainEvent
local Crying = ReplicatedStorage.crying
local Justrelax = ReplicatedStorage.justrelax
local Embrace = ReplicatedStorage.embrace
local v5 = true
local t_1 = { All = false, Pending = 0 }

function t_1.Wait(arg1) -- line: 86
    -- upvalues:
    --  [1] t_1 (copy)

    local v6 = 0

    while arg1 > v6 do
        if t_1.All then
            break
        end

        v6 += task.wait()
    end
end

function t_1.ResetGui() -- line: 93
    -- upvalues:
    --  [1] CrateOpening_1 (copy)
    --  [2] SkinView (copy)
    --  [3] WeaponSkinsGUI (copy)

    if CrateOpening_1.Visible then
        for _, val in ipairs(CrateOpening_1.Entries.Container.Contents:GetChildren()) do
            if val:GetAttribute("CrateEntry") then
                val:Destroy()
            end
        end

        CrateOpening_1.Visible = false
        CrateOpening_1.Unboxed.SkinEntryTemplate.Visible = false
        CrateOpening_1.Skip.Text = "SKIP"
        CrateOpening_1.ATitle.Text = "Unboxing Crate Skins"
        CrateOpening_1.ATitle.TextColor3 = Color3.new(1, 1, 1)
        CrateOpening_1.Entries.Size = UDim2.new(1, 0, 0.474, 0)
        CrateOpening_1.Crate.Size = UDim2.new(1, 0, 0.348, 0)
        CrateOpening_1.Entries.Visible = true
        CrateOpening_1.Entries.Container.Contents.Position = UDim2.new(0, 0, 0, 0)
        SkinView.Visible = true
        WeaponSkinsGUI.Visible = false
    end
end

t_1.ResetGui()
local v8 = false
local v9 = true
local v10 = false
_G.WalletDropConnections = false
MainScreenGui.Enabled = true
AnimationPacks.Enabled = true
CurrentCamera.CameraType = Enum.CameraType.Custom
local t_2 = setmetatable({}, { __mode = "k" })

local function AddEligibilityBillboard(arg2) -- line: 129
    -- upvalues:
    --  [1] v9 (ref)
    --  [2] t_2 (copy)
    --  [3] AddEligibilityBillboard (copy)
    --  [4] ReplicatedStorage (copy)

    if not v9 then
        return
    end

    local v11 = script.ChatEligibility:Clone()
    local Head = (arg2.Character or arg2.CharacterAdded:Wait()):WaitForChild("Head")

    if not Head or Head:FindFirstChild("ChatEligibility") then
        return
    end

    if not t_2[Head] then
        t_2[Head] = true
        Head.AncestryChanged:Connect(function() -- line: 139
            -- upvalues:
            --  [1] Head (copy)
            --  [2] AddEligibilityBillboard (ref)
            --  [3] arg2 (copy)

            if not Head:IsDescendantOf(workspace) then
                task.wait(0.8)
                AddEligibilityBillboard(arg2)
            end
        end)
    end

    v11.Parent = Head
    v11.Adornee = Head
    v11:WaitForChild("Textas", math.huge).Text = if ReplicatedStorage.Remotes.CanUsersChat:InvokeServer(
        arg2.UserId
    ) then "\240\159\146\172\226\156\133" else "\240\159\146\172\226\157\140"
end

function Wrapper(arg3) --[[ OnPlayerAdded ]] -- line: 155
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] AddEligibilityBillboard (copy)

    if arg3 == LocalPlayer then
        return
    end

    task.spawn(AddEligibilityBillboard, arg3)
    arg3.CharacterAdded:Connect(function(_: userdata) -- line: 158
        -- upvalues:
        --  [1] AddEligibilityBillboard (ref)
        --  [2] arg3 (copy)

        AddEligibilityBillboard(arg3)
    end)
end

task.defer(function() -- line: 163
    -- upvalues:
    --  [1] Players (copy)
    --  [2] LocalPlayer (copy)
    --  [3] AddEligibilityBillboard (copy)

    for _, val_1 in next, Players:GetPlayers() do
        if val_1 ~= LocalPlayer then
            task.spawn(AddEligibilityBillboard, val_1)
            val_1.CharacterAdded:Connect(function(_: userdata) -- line: 158
                -- upvalues:
                --  [1] AddEligibilityBillboard (ref)
                --  [2] val_1 (copy)

                AddEligibilityBillboard(val_1)
            end)
        end
    end
end)
Players.PlayerAdded:Connect(Wrapper)
task.spawn(function() -- line: 171
    -- upvalues:
    --  [1] v2 (copy)
    --  [2] CurrentCamera (copy)

    repeat
    until not task.wait() or v2:FindFirstChild("Humanoid")

    CurrentCamera.CameraSubject = v2.Humanoid
end)

function changefunc() -- line: 181
    local t_3 = { functions = {} }

    function t_3.connect(_, arg5) -- line: 185
        -- upvalues:
        --  [1] t_3 (copy)

        table.insert(t_3.functions, arg5)
    end

    local Time = nil

    function t_3.updatechanges(_, arg7) -- line: 189
        -- upvalues:
        --  [1] t_3 (copy)
        --  [2] Time (ref)

        for _, val_2 in pairs(t_3.functions) do
            task.spawn(function() -- line: 191
                -- upvalues:
                --  [1] val_2 (copy)
                --  [2] arg7 (copy)
                --  [3] Time (ref)

                val_2(arg7.Press, arg7.Time, Time)
            end)
        end

        Time = arg7.Time
    end

    return t_3
end

do
    local t_4 = {}

    function t_4.__index(_, arg9) -- line: 203
        -- upvalues:
        --  [1] t_4 (copy)
        --  [2] t (copy)

        if t_4[arg9] == nil then
            t[arg9] = {}
        end

        return t_4[arg9]
    end

    function t_4.__newindex(_, arg11, arg12) -- line: 209
        -- upvalues:
        --  [1] t_4 (copy)

        if t_4[arg11] == nil then
            t_4[arg11] = { val = arg12, changed = changefunc() }

            return
        end

        t_4[arg11].val = arg12
        t_4[arg11].changed:updatechanges(arg12)
    end

    setmetatable(t, t_4)
end
UserInputService.InputBegan:connect(function(input_6: InputObject, gameProcessedEvent: boolean) -- line: 221
    -- upvalues:
    --  [1] t (copy)

    if not gameProcessedEvent then
        if
            input_6.UserInputType ~= Enum.UserInputType.Keyboard
            and input_6.UserInputType ~= Enum.UserInputType.Gamepad1
        then
            if input_6.UserInputType == Enum.UserInputType.MouseButton2 then
                t[Enum.UserInputType.MouseButton2.Name] = { Press = true, Time = tick() }
            end

            return
        end
    else
        return
    end

    t[input_6.KeyCode.Name] = { Press = true, Time = tick() }
end)
UserInputService.InputEnded:connect(function(input_7: InputObject, gameProcessedEvent_1: boolean) -- line: 240
    -- upvalues:
    --  [1] t (copy)

    if not gameProcessedEvent_1 then
        if
            input_7.UserInputType ~= Enum.UserInputType.Keyboard
            and input_7.UserInputType ~= Enum.UserInputType.Gamepad1
        then
            if input_7.UserInputType == Enum.UserInputType.MouseButton2 then
                t[Enum.UserInputType.MouseButton2.Name] = { Press = false, Time = tick() }
            end

            return
        end
    else
        return
    end

    t[input_7.KeyCode.Name] = { Press = false, Time = tick() }
end)
local animationTrack_6 = v2.Humanoid:LoadAnimation(ReplicatedStorage.ClientAnimations.Block)
local v21 = false
t.F.changed:connect(function(arg17, _, _) -- line: 261
    -- upvalues:
    --  [1] LocalPlayer (copy)
    --  [2] MainEvent (copy)

    local Value = LocalPlayer:WaitForChild("DataFolder").Information.MacroKeybindSettings.Value

    if Value and Value:find("=F") then
        return
    end

    MainEvent:FireServer("Block", arg17)
end)
t.ButtonY.changed:connect(function(value) -- line: 266
    -- upvalues:
    --  [1] MainEvent (copy)

    MainEvent:FireServer("Block", value)
end)

local function RegisterMobileActionButtonWithHudEditor(arg21) -- line: 269
    -- upvalues:
    --  [1] ContextActionService (copy)
    --  [2] LocalPlayer (copy)

    task.spawn(function() -- line: 270
        -- upvalues:
        --  [1] ContextActionService (ref)
        --  [2] arg21 (copy)
        --  [3] LocalPlayer (ref)

        local v22 = nil

        for _ = 1, 300 do
            v22 = ContextActionService:GetButton(arg21)

            if v22 then
                break
            end

            task.wait()
        end

        if not v22 then
            return
        end

        while true do
            if _G.HudEditor_RegisterRoot then
                break
            end

            task.wait()
        end

        v22:SetAttribute("HudEditorSelectWholeRoot", true)
        _G.HudEditor_RegisterRoot(arg21 .. "Button", v22)
        LocalPlayer.PlayerGui:GetAttributeChangedSignal("HudEditMode"):Connect(function() --[[ ApplyEditMode ]] -- line: 286
            -- upvalues:
            --  [1] v22 (ref)
            --  [2] LocalPlayer (ref)

            v22.Active = if LocalPlayer.PlayerGui:GetAttribute("HudEditMode") == true then false else true
        end)
        v22.Active = if LocalPlayer.PlayerGui:GetAttribute("HudEditMode") == true then false else true
    end)
end

ContextActionService:BindAction("Block", function(arg22, arg23) -- line: 294
    -- upvalues:
    --  [1] v21 (ref)
    --  [2] MainEvent (copy)

    if arg23 then
        if arg23 == Enum.UserInputState.Begin then
            v21 = not v21
            arg22 = v21
        else
            arg22 = v21
        end
    end

    MainEvent:FireServer("Block", arg22)
end, true, "Block")
ContextActionService:SetImage("Block", "rbxassetid://5500315691")
ContextActionService:SetPosition("Block", UDim2.new(0.65, 0, 0, -140))
do
    local v26 = "Block"
    task.spawn(function() -- line: 270
        -- upvalues:
        --  [1] ContextActionService (copy)
        --  [2] v26 (copy)
        --  [3] LocalPlayer (copy)

        local v27 = nil

        for _ = 1, 300 do
            v27 = ContextActionService:GetButton(v26)

            if v27 then
                break
            end

            task.wait()
        end

        if not v27 then
            return
        end

        while true do
            if _G.HudEditor_RegisterRoot then
                break
            end

            task.wait()
        end

        v27:SetAttribute("HudEditorSelectWholeRoot", true)
        _G.HudEditor_RegisterRoot(v26 .. "Button", v27)
        LocalPlayer.PlayerGui:GetAttributeChangedSignal("HudEditMode"):Connect(function() --[[ ApplyEditMode ]] -- line: 286
            -- upvalues:
            --  [1] v27 (ref)
            --  [2] LocalPlayer (ref)

            v27.Active = if LocalPlayer.PlayerGui:GetAttribute("HudEditMode") == true then false else true
        end)
        v27.Active = if LocalPlayer.PlayerGui:GetAttribute("HudEditMode") == true then false else true
    end)
end

function BlockingFNC(arg24) -- line: 308
    -- upvalues:
    --  [1] animationTrack_6 (copy)

    if arg24 then
        animationTrack_6:Play()

        return
    end

    animationTrack_6:Stop()
end

MainScreenGui:FindFirstChild("LeaderboardNew")

if _G.LeaderBoardVisible == nil then
    local IsMobile = MainModule_m.IsMobile
    local v32 = _G
    IsMobile = IsMobile()
    v32.LeaderBoardVisible = not IsMobile
end

DataFolder.Information:WaitForChild("LeaderboardModeSave")
local LeaderboardNew = MainScreenGui.LeaderboardNew
local v34 = _G.LeaderBoardVisible

if v34 then
    v34 = DataFolder.Information.LeaderboardModeSave.Value ~= 1
end

LeaderboardNew.Visible = v34
local RobloxLeaderboard = MainScreenGui.RobloxLeaderboard
v34 = DataFolder.Information.LeaderboardModeSave.Value == 1
RobloxLeaderboard.Visible = v34
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)

function RobloxLeaderboard() --[[ ToggleLeaderboard ]] -- line: 326
    -- upvalues:
    --  [1] DataFolder (copy)
    --  [2] MainScreenGui (copy)

    if DataFolder.Information.LeaderboardModeSave.Value == 1 then
        MainScreenGui.RobloxLeaderboard.Visible = not MainScreenGui.RobloxLeaderboard.Visible

        return
    end

    _G.LeaderBoardVisible = not _G.LeaderBoardVisible
    MainScreenGui.LeaderboardNew.Visible = _G.LeaderBoardVisible
end

do
    local v35 = _G
    v35.ToggleLeaderboard = RobloxLeaderboard
end
t.Tab.changed:connect(function(value_1) -- line: 335
    if value_1 then
        _G.ToggleLeaderboard()
    end
end)
do
    local v37 = 0
    local v38 = 0
    UserInputService.InputBegan:Connect(function(input_8: InputObject) -- line: 344
        -- upvalues:
        --  [1] UserInputService (copy)
        --  [2] v37 (ref)
        --  [3] v38 (ref)
        --  [4] DataFolder (copy)
        --  [5] MainEvent (copy)
        --  [6] MainScreenGui (copy)

        if input_8.KeyCode ~= Enum.KeyCode.Tab or UserInputService:GetFocusedTextBox() then
            return
        end

        local clockTime = os.clock()
        v37 = clockTime - v38 <= 0.5 and v37 + 1 or 1
        v38 = clockTime

        if v37 < 3 then
            return
        end

        v37 = 0
        task.defer(function() -- line: 355
            -- upvalues:
            --  [1] DataFolder (ref)
            --  [2] MainEvent (ref)
            --  [3] MainScreenGui (ref)

            local LeaderboardModeSave = DataFolder.Information.LeaderboardModeSave
            local v40 = if LeaderboardModeSave.Value == 1 then 0 else 1
            LeaderboardModeSave.Value = v40
            MainEvent:FireServer("UpdateLeaderboardMode", v40)
            MainScreenGui.RobloxLeaderboard.Visible = if v40 ~= 1 then false else true

            if v40 == 0 then
                _G.LeaderBoardVisible = true
            end

            local LeaderboardNew_1 = MainScreenGui.LeaderboardNew
            LeaderboardNew_1.Visible = v40 == 0
        end)
    end)
end
local v42 = false
t.LeftShift.changed:connect(function(arg27, _, _) -- line: 369
    -- upvalues:
    --  [1] v8 (ref)
    --  [2] v42 (ref)

    if v8 then
        return
    end

    if arg27 then
        v42 = true

        return
    end

    v42 = false
end)
t.ButtonL3.changed:connect(function(value_2) -- line: 380
    -- upvalues:
    --  [1] v8 (ref)
    --  [2] v42 (ref)

    if v8 then
        return
    end

    if value_2 then
        v42 = true

        return
    end

    v42 = false
end)
do
    local v43 = false
    ContextActionService:BindAction("Sprint", function(_, arg32) -- line: 392
        -- upvalues:
        --  [1] v8 (ref)
        --  [2] v43 (ref)
        --  [3] v42 (ref)

        if v8 then
            return
        end

        if arg32 and arg32 == Enum.UserInputState.Begin then
            v43 = not v43
            v42 = v43
        end
    end, true, "Sprint")
end
ContextActionService:SetImage("Sprint", "rbxassetid://5500316788")
ContextActionService:SetPosition("Sprint", UDim2.new(0.65, 0, 0, 0))
RobloxLeaderboard = task.spawn
do
    local v44 = "Sprint"
    RobloxLeaderboard(function() -- line: 270
        -- upvalues:
        --  [1] ContextActionService (copy)
        --  [2] v44 (copy)
        --  [3] LocalPlayer (copy)

        local v45 = nil

        for _ = 1, 300 do
            v45 = ContextActionService:GetButton(v44)

            if v45 then
                break
            end

            task.wait()
        end

        if not v45 then
            return
        end

        while true do
            if _G.HudEditor_RegisterRoot then
                break
            end

            task.wait()
        end

        v45:SetAttribute("HudEditorSelectWholeRoot", true)
        _G.HudEditor_RegisterRoot(v44 .. "Button", v45)
        LocalPlayer.PlayerGui:GetAttributeChangedSignal("HudEditMode"):Connect(function() --[[ ApplyEditMode ]] -- line: 286
            -- upvalues:
            --  [1] v45 (ref)
            --  [2] LocalPlayer (ref)

            v45.Active = if LocalPlayer.PlayerGui:GetAttribute("HudEditMode") == true then false else true
        end)
        v45.Active = if LocalPlayer.PlayerGui:GetAttribute("HudEditMode") == true then false else true
    end)
end
local v49 = true
local v50 = false
t.MouseButton2.changed:connect(function(arg33, _, _) -- line: 407
    -- upvalues:
    --  [1] v50 (ref)

    v50 = arg33
end)
t.ButtonL2.changed:connect(function(value_3) -- line: 410
    -- upvalues:
    --  [1] v49 (ref)
    --  [2] v50 (ref)

    if v49 == false then
        return
    end

    v50 = value_3

    if v50 == false then
        v49 = false
        wait(0.1)
        v49 = true
    end
end)
local v51 = false

local function FindStompTarget() -- line: 423
    -- upvalues:
    --  [1] v2 (copy)
    --  [2] MainModule_m (copy)

    local Position = v2.LowerTorso.Position
    local vec3 = Vector3.new(0, -v2.UpperTorso.Size.Y * 4.5, 0)
    local v52 = RaycastParams.new()
    v52.FilterDescendantsInstances = { v2, unpack(MainModule_m.Ignored) }
    v52.FilterType = Enum.RaycastFilterType.Exclude
    local raycastResult = workspace:Raycast(Position, vec3, v52)

    for _ = 1, 4 do
        local v55 = raycastResult

        if v55 then
            v55 = raycastResult.Instance:FindFirstAncestor("SpecialParts")
        end

        if not v55 then
            break
        end

        v52:AddToFilter(v55)
        raycastResult = workspace:Raycast(Position, vec3, v52)
    end

    v52 = nil

    if raycastResult and raycastResult.Instance:IsDescendantOf(workspace.Players) then
        local Model = raycastResult.Instance:FindFirstAncestorWhichIsA("Model")

        if Model then
            local Humanoid_1 = Model:FindFirstChildOfClass("Humanoid")

            if Humanoid_1 and Model:FindFirstChild("BodyEffects") and Model.BodyEffects["K.O"].Value then
                v52 = Humanoid_1
            end
        end
    end

    return v52
end

local v56 = false
local v57 = false
local v58 = 0
local EquippedFinisher = DataFolder:WaitForChild("Information"):WaitForChild("EquippedFinisher")
local Value_1 = EquippedFinisher.Value
EquippedFinisher.Changed:Connect(function() -- line: 463
    -- upvalues:
    --  [1] Value_1 (ref)
    --  [2] EquippedFinisher (copy)

    Value_1 = EquippedFinisher.Value
end)
local t_11 = {
    Impaler = true,
    Skybreaker = true,
    Judgment = true,
    Severance = true,
    Flinger = true,
    KittyKaboom = true,
    Suplex = true,
    Earthshatter = true,
    Bloodlust = true,
    Haymaker = true,
    Voidpierce = true,
    GravityCollapse = true,
    ChainReaction = true,
    ["Black Flash"] = true,
    ["Abyssal Grasp"] = true,
    ["Last Word"] = true,
    Purrfection = true,
    ["Cold Blooded"] = true,
    Savage = true,
    Cutesy = true,
    ["Teddy Bonk"] = true,
    ["Bubble Pop"] = true
}

local _ = function() --[[ IsImpalerEquipped ]] -- line: 468
    -- upvalues:
    --  [1] t_11 (copy)
    --  [2] Value_1 (ref)

    return t_11[Value_1] == true
end

local function TryStomp() -- line: 472
    -- upvalues:
    --  [1] v51 (ref)
    --  [2] MainModule_m (copy)
    --  [3] BodyEffects (copy)
    --  [4] v58 (ref)
    --  [5] FindStompTarget (copy)
    --  [6] animationTrack_4 (copy)
    --  [7] v2 (copy)
    --  [8] Justrelax (copy)

    if v51 == false and MainModule_m.Activate(BodyEffects) then
        v51 = true
        v58 += 1
        local v60 = v58
        local v61 = FindStompTarget()

        if v61 ~= nil then
            if not animationTrack_4.IsPlaying then
                animationTrack_4:Play(0.1, 1, 1.5)
            end

            task.wait(0.75)

            if v60 ~= v58 then
                return
            end

            local v62 = v61.Parent

            if v62 then
                v62 = v61.Parent:FindFirstChild("LowerTorso")
            end

            if v62 and (v62.Position - v2.LowerTorso.Position).Magnitude <= 8 then
                Justrelax:FireServer(
                    "Stomp",
                    MainModule_m,
                    animationTrack_4,
                    BodyEffects,
                    v61
                )
            end

            task.wait(0.4)
        end

        if v60 == v58 then
            v51 = false
        end
    end
end

local v63 = nil
ContextActionService:BindAction("Stomp", function(_, arg38) -- line: 503
    -- upvalues:
    --  [1] v63 (ref)

    if v63 then
        if arg38 == Enum.UserInputState.Begin then
            v63(true)
        elseif arg38 == Enum.UserInputState.End or arg38 == Enum.UserInputState.Cancel then
            v63(false)
        end
    end

    return Enum.ContextActionResult.Sink
end, true, "Stomp")
ContextActionService:SetImage("Stomp", "rbxassetid://5500317148")
ContextActionService:SetPosition("Stomp", UDim2.new(0.65, 0, 0, -35))
do
    local v64 = "Stomp"
    task.spawn(function() -- line: 270
        -- upvalues:
        --  [1] ContextActionService (copy)
        --  [2] v64 (copy)
        --  [3] LocalPlayer (copy)

        local v65 = nil

        for _ = 1, 300 do
            v65 = ContextActionService:GetButton(v64)

            if v65 then
                break
            end

            task.wait()
        end

        if not v65 then
            return
        end

        while true do
            if _G.HudEditor_RegisterRoot then
                break
            end

            task.wait()
        end

        v65:SetAttribute("HudEditorSelectWholeRoot", true)
        _G.HudEditor_RegisterRoot(v64 .. "Button", v65)
        LocalPlayer.PlayerGui:GetAttributeChangedSignal("HudEditMode"):Connect(function() --[[ ApplyEditMode ]] -- line: 286
            -- upvalues:
            --  [1] v65 (ref)
            --  [2] LocalPlayer (ref)

            v65.Active = if LocalPlayer.PlayerGui:GetAttribute("HudEditMode") == true then false else true
        end)
        v65.Active = if LocalPlayer.PlayerGui:GetAttribute("HudEditMode") == true then false else true
    end)
end
local v69 = nil
local v70 = nil
local v71 = false
local v72 = false
local v73 = false
local v74 = nil
local t_12 = {}
local v75 = nil
script.Destroying:Connect(function() -- line: 528
    -- upvalues:
    --  [1] t_12 (copy)

    for _, val_3 in pairs(table.clone(t_12)) do
        val_3()
    end
end)
local t_13 = {
    Root = "LowerTorso",
    Waist = "UpperTorso",
    Neck = "Head",
    RightShoulder = "RightUpperArm",
    RightElbow = "RightLowerArm",
    RightWrist = "RightHand",
    LeftShoulder = "LeftUpperArm",
    LeftElbow = "LeftLowerArm",
    RightHip = "RightUpperLeg",
    RightKnee = "RightLowerLeg",
    RightAnkle = "RightFoot",
    LeftHip = "LeftUpperLeg",
    LeftKnee = "LeftLowerLeg"
}

local function ImpalerJoint(
    arg39,
    arg40,
    arg41,
    arg42,
    arg43
) -- line: 550
    return CFrame.new(0, arg42 or 0, arg43 or 0) * CFrame.Angles(
        math.rad(arg39),
        math.rad(arg40 or 0),
        (math.rad(arg41 or 0))
    )
end

local function ImpalerPose(arg44, arg45) -- line: 554
    if arg45 then
        local v77 = arg45[1]
        local v78 = arg45[2]
        local v79 = arg45[3]
        arg44.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v77),
            math.rad(v78 or 0),
            (math.rad(v79 or 0))
        )
        local v80 = arg45[4]
        arg44.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v80), 0, 0)
        local v81 = arg45[5]
        local v82 = arg45[6]
        arg44.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v81), math.rad(v82 or 0), 0)
    end

    return arg44
end

local t_14 = { 114, -52, -16, 2, -82, -22 }
local t_15 = {
    Neutral = {},
    Ready = nil,
    KickWindup = nil,
    KickStrike = nil,
    Draw = nil,
    Windup = nil,
    Thrust = nil,
    Hold = nil,
    Swing = nil,
    Follow = nil
}
do
    local t_16 = {
        Root = CFrame.new(0, -0.15, 0) * CFrame.Angles(-0.06981317007977318, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.06981317007977318, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.17453292519943295,
            0,
            -0.13962634015954636
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.3490658503988659, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.24434609527920614, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3839724354387525, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.24434609527920614, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3839724354387525, 0, 0)
    }
    local t_17 = { 10, 0, 8, 20, 0, 0 }

    if t_17 then
        local v83 = t_17[1]
        local v84 = t_17[2]
        local v85 = t_17[3]
        t_16.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v83),
            math.rad(v84 or 0),
            (math.rad(v85 or 0))
        )
        local v86 = t_17[4]
        t_16.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v86), 0, 0)
        local v87 = t_17[5]
        local v88 = t_17[6]
        t_16.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v87), math.rad(v88 or 0), 0)
    end

    t_15.Ready = t_16
end
do
    local t_18 = {
        Root = CFrame.new(0, -0.1, 0) * CFrame.Angles(0.10471975511965978, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.13962634015954636, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3141592653589793, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.6108652381980153,
            0,
            -0.5235987755982988
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.6981317007977318, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6981317007977318, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.4835298641951802, 0, 0),
        RightAnkle = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.3141592653589793, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4886921905584123, 0, 0)
    }
    local t_19 = { -25, 0, 30, 30, 0, 0 }

    if t_19 then
        local v89 = t_19[1]
        local v90 = t_19[2]
        local v91 = t_19[3]
        t_18.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v89),
            math.rad(v90 or 0),
            (math.rad(v91 or 0))
        )
        local v92 = t_19[4]
        t_18.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v92), 0, 0)
        local v93 = t_19[5]
        local v94 = t_19[6]
        t_18.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v93), math.rad(v94 or 0), 0)
    end

    t_15.KickWindup = t_18
end
do
    local t_20 = {
        Root = CFrame.new(0, -0.2, 0) * CFrame.Angles(0.24434609527920614, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.5235987755982988, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.7853981633974483,
            0,
            -0.6108652381980153
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.6108652381980153, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(1.0471975511965976, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.2617993877991494, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.3839724354387525, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.5235987755982988, 0, 0)
    }
    local t_21 = { -35, 0, 35, 25, 0, 0 }

    if t_21 then
        local v95 = t_21[1]
        local v96 = t_21[2]
        local v97 = t_21[3]
        t_20.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v95),
            math.rad(v96 or 0),
            (math.rad(v97 or 0))
        )
        local v98 = t_21[4]
        t_20.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v98), 0, 0)
        local v99 = t_21[5]
        local v100 = t_21[6]
        t_20.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v99), math.rad(v100 or 0), 0)
    end

    t_15.KickStrike = t_20
end
do
    local t_22 = {
        Root = CFrame.new(0, -0.1, 0) * CFrame.Angles(-0.03490658503988659, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0, -0.17453292519943295, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.2617993877991494,
            0,
            -0.17453292519943295
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.2617993877991494, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.2617993877991494, 0, 0)
    }
    local t_23 = { -13, -11, 12, 36, -24, 16 }

    if t_23 then
        local v101 = t_23[1]
        local v102 = t_23[2]
        local v103 = t_23[3]
        t_22.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v101),
            math.rad(v102 or 0),
            (math.rad(v103 or 0))
        )
        local v104 = t_23[4]
        t_22.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v104), 0, 0)
        local v105 = t_23[5]
        local v106 = t_23[6]
        t_22.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v105),
            math.rad(v106 or 0),
            0
        )
    end

    t_15.Draw = t_22
end
do
    local t_24 = {
        Root = CFrame.new(0, -0.35, 0.7) * CFrame.Angles(0.10471975511965978, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.06981317007977318, -0.6981317007977318, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.08726646259971647, 0.5235987755982988, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.5235987755982988,
            0,
            -0.4363323129985824
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.6981317007977318, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6981317007977318, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.6981317007977318, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.8726646259971648, 0, 0)
    }
    local t_25 = { 44, -38, -2, 0, -95, 60 }

    if t_25 then
        local v107 = t_25[1]
        local v108 = t_25[2]
        local v109 = t_25[3]
        t_24.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v107),
            math.rad(v108 or 0),
            (math.rad(v109 or 0))
        )
        local v110 = t_25[4]
        t_24.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v110), 0, 0)
        local v111 = t_25[5]
        local v112 = t_25[6]
        t_24.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v111),
            math.rad(v112 or 0),
            0
        )
    end

    t_15.Windup = t_24
end
do
    local t_26 = {
        Root = CFrame.new(0, -0.3, -0.4) * CFrame.Angles(-0.20943951023931956, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.10471975511965978, 0.2617993877991494, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.13962634015954636, -0.2617993877991494, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.6981317007977318,
            0,
            -0.5235987755982988
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.2617993877991494, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.5235987755982988, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3490658503988659, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.9599310885968813, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.1344640137963142, 0, 0)
    }
    local t_27 = { 110, -42, -16, 2, -80, -25 }

    if t_27 then
        local v113 = t_27[1]
        local v114 = t_27[2]
        local v115 = t_27[3]
        t_26.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v113),
            math.rad(v114 or 0),
            (math.rad(v115 or 0))
        )
        local v116 = t_27[4]
        t_26.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v116), 0, 0)
        local v117 = t_27[5]
        local v118 = t_27[6]
        t_26.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v117),
            math.rad(v118 or 0),
            0
        )
    end

    t_15.Thrust = t_26
end
do
    local t_28 = {
        Root = CFrame.new(0, -0.2, -0.3) * CFrame.Angles(-0.13962634015954636, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.06981317007977318, 0.20943951023931956, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.2617993877991494, -0.17453292519943295, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.5235987755982988,
            0,
            -0.5235987755982988
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.3490658503988659, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3490658503988659, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3490658503988659, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.7853981633974483, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.9599310885968813, 0, 0)
    }

    if t_14 then
        local v119 = t_14[1]
        local v120 = t_14[2]
        local v121 = t_14[3]
        t_28.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v119),
            math.rad(v120 or 0),
            (math.rad(v121 or 0))
        )
        local v122 = t_14[4]
        t_28.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v122), 0, 0)
        local v123 = t_14[5]
        local v124 = t_14[6]
        t_28.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v123),
            math.rad(v124 or 0),
            0
        )
    end

    t_15.Hold = t_28
end
do
    local t_29 = {
        Root = CFrame.new(0, -0.25, -0.2) * CFrame.Angles(
            -0.10471975511965978,
            -0.6108652381980153,
            0
        ),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.06981317007977318, -0.9599310885968813, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, 0.6981317007977318, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.3490658503988659,
            0,
            -0.7853981633974483
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, 0.6108652381980153, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.5235987755982988, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0.6108652381980153, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.7853981633974483, 0, 0)
    }

    if t_14 then
        local v125 = t_14[1]
        local v126 = t_14[2]
        local v127 = t_14[3]
        t_29.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v125),
            math.rad(v126 or 0),
            (math.rad(v127 or 0))
        )
        local v128 = t_14[4]
        t_29.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v128), 0, 0)
        local v129 = t_14[5]
        local v130 = t_14[6]
        t_29.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v129),
            math.rad(v130 or 0),
            0
        )
    end

    t_15.Swing = t_29
end
local t_30 = {
    Root = CFrame.new(0, -0.2, 0) * CFrame.Angles(-0.06981317007977318, -0.8726646259971648, 0),
    Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.03490658503988659, -1.2217304763960306, 0),
    Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0.7853981633974483, 0),
    LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, -0.6108652381980153),
    LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
    RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0.8726646259971648, 0),
    RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0),
    LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0.8726646259971648, 0),
    LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6981317007977318, 0, 0)
}
local t_31 = { 90, -45, -16, 10, -75, -20 }
local Angles_30, cframe_112, radians_31
local v136

if t_31 then
    local v131 = t_31[1]
    local v132 = t_31[2]
    local v133 = t_31[3]
    t_30.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
        math.rad(v131),
        math.rad(v132 or 0),
        (math.rad(v133 or 0))
    )
    local v134 = t_31[4]
    t_30.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v134), 0, 0)
    local v135 = t_31[5]
    v136 = t_31[6]
    cframe_112 = CFrame.new(0, 0, 0)
    Angles_30 = CFrame.Angles
    radians_31 = math.rad(v135)
    t_30.RightWrist = cframe_112 * Angles_30(radians_31, math.rad(v136 or 0), 0)
end

t_15.Follow = t_30
t_15.ThrustMid = {}
local _ = cframe_112 * Angles_30(radians_31, math.rad(v136 or 0), 0)

for key_4, val_4 in pairs(t_15.Thrust) do
    local v138 = t_15.Windup[key_4]
    local ThrustMid = t_15.ThrustMid
    v138 = v138 or CFrame.identity
    ThrustMid[key_4] = v138:Lerp(val_4, 0.5)
end

do
    local ThrustMid_1 = t_15.ThrustMid
    local t_32 = { 60, -55, -18, 0, -81, 28 }

    if t_32 then
        local v139 = t_32[1]
        local v140 = t_32[2]
        local v141 = t_32[3]
        ThrustMid_1.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v139),
            math.rad(v140 or 0),
            (math.rad(v141 or 0))
        )
        local v142 = t_32[4]
        ThrustMid_1.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v142), 0, 0)
        local v143 = t_32[5]
        local v144 = t_32[6]
        ThrustMid_1.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v143),
            math.rad(v144 or 0),
            0
        )
    end
end
t_15.KickCharge = table.clone(t_15.KickWindup)
t_15.KickCharge.Root = CFrame.new(0, -0.15, 0) * CFrame.Angles(0.15707963267948966, 0, 0)
t_15.KickCharge.RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.9075712110370514, 0, 0)
t_15.KickCharge.RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.6580627893946132, 0, 0)
t_15.HoldHigh = table.clone(t_15.Hold)
t_15.HoldHigh.Root = CFrame.new(0, -0.15, -0.3) * CFrame.Angles(-0.10471975511965978, 0, 0)
do
    local HoldHigh_1 = t_15.HoldHigh
    local t_33 = { 121, -52, -16, 2, -88, -22 }

    if t_33 then
        local v145 = t_33[1]
        local v146 = t_33[2]
        local v147 = t_33[3]
        HoldHigh_1.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v145),
            math.rad(v146 or 0),
            (math.rad(v147 or 0))
        )
        local v148 = t_33[4]
        HoldHigh_1.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v148), 0, 0)
        local v149 = t_33[5]
        local v150 = t_33[6]
        HoldHigh_1.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v149),
            math.rad(v150 or 0),
            0
        )
    end
end
do
    local t_34 = {
        Root = CFrame.new(0, -0.25, -0.2) * CFrame.Angles(
            -0.13962634015954636,
            0.5235987755982988,
            0
        ),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.10471975511965978, 0.8726646259971648, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, -0.6108652381980153, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.4363323129985824,
            0,
            -0.3490658503988659
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.2617993877991494, -0.5235987755982988, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, -0.5235987755982988, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0)
    }

    if t_14 then
        local v151 = t_14[1]
        local v152 = t_14[2]
        local v153 = t_14[3]
        t_34.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v151),
            math.rad(v152 or 0),
            (math.rad(v153 or 0))
        )
        local v154 = t_14[4]
        t_34.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v154), 0, 0)
        local v155 = t_14[5]
        local v156 = t_14[6]
        t_34.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v155),
            math.rad(v156 or 0),
            0
        )
    end

    t_15.PullLeft = t_34
end
do
    local t_35 = {
        Root = CFrame.new(0, -0.2, 0) * CFrame.Angles(-0.10471975511965978, 0.6981317007977318, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.06981317007977318, 1.0821041362364843, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0, -0.6981317007977318, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.2617993877991494,
            0,
            -0.4363323129985824
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, -0.6981317007977318, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, -0.6981317007977318, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0)
    }
    local t_36 = { 90, -45, -16, 10, -75, -20 }

    if t_36 then
        local v157 = t_36[1]
        local v158 = t_36[2]
        local v159 = t_36[3]
        t_35.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v157),
            math.rad(v158 or 0),
            (math.rad(v159 or 0))
        )
        local v160 = t_36[4]
        t_35.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v160), 0, 0)
        local v161 = t_36[5]
        local v162 = t_36[6]
        t_35.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v161),
            math.rad(v162 or 0),
            0
        )
    end

    t_15.PullFollow = t_35
end
local cframe_147 = CFrame.fromMatrix(
    Vector3.new(0, 0, 0),
    Vector3.new(0, 0, 1),
    Vector3.new(0, 1, 0)
)

local function GetImpalerGrip(arg46) -- line: 710
    -- upvalues:
    --  [1] cframe_147 (copy)

    local v163 = arg46:FindFirstChild("RightHand")
    local v164 = v163

    if v164 then
        v164 = v163:FindFirstChild("RightGripAttachment")
    end

    v163 = v164 and v164.Position or Vector3.new(0, -0.158, 0)

    return CFrame.new(v163) * cframe_147 * CFrame.new(Vector3.new(-3.4, -0, -0))
end

local ImpalerBloodVFX = ReplicatedStorage.MainModule:FindFirstChild("ImpalerBloodVFX")
local EasingStyle_Quad = Enum.EasingStyle.Quad
local EasingStyle_Sine = Enum.EasingStyle.Sine
local EasingDirection_In = Enum.EasingDirection.In
local EasingDirection_Out = Enum.EasingDirection.Out
local EasingDirection_InOut = Enum.EasingDirection.InOut
local t_37 = {
    KickStart = 0.75,
    KickSound = 0.62,
    Kick = 0.82,
    KickEnd = 0.92,
    Appear = 1.04,
    Contact = 1.54,
    Impact = 1.62,
    Release = 4,
    SpillEnd = 4.3,
    Vanish = 4.5,
    Finish = 5,
    Keys = {
        { 0, t_15.Neutral },
        { 0.06, t_15.Ready, EasingStyle_Sine, EasingDirection_Out },
        { 0.35, t_15.KickWindup, EasingStyle_Quad, EasingDirection_Out },
        { 0.75, t_15.KickCharge, EasingStyle_Sine, EasingDirection_InOut },
        { 0.82, t_15.KickStrike, EasingStyle_Quad, EasingDirection_In },
        { 0.9, t_15.KickStrike },
        { 1.1, t_15.Draw, EasingStyle_Sine, EasingDirection_InOut },
        { 1.28, t_15.Windup, EasingStyle_Quad, EasingDirection_Out },
        { 1.4, t_15.Windup },
        { 1.493, t_15.ThrustMid, EasingStyle_Quad, EasingDirection_In },
        { 1.54, t_15.Thrust },
        { 1.76, t_15.Hold, EasingStyle_Sine, EasingDirection_Out },
        { 2.62, t_15.HoldHigh, EasingStyle_Sine, EasingDirection_InOut },
        { 3.53, t_15.Hold, EasingStyle_Sine, EasingDirection_InOut },
        { 3.56, t_15.Swing, EasingStyle_Sine, EasingDirection_InOut },
        { 3.74, t_15.PullLeft, EasingStyle_Quad, EasingDirection_In },
        { 4, t_15.PullFollow, EasingStyle_Quad, EasingDirection_Out },
        { 5, t_15.Neutral, EasingStyle_Sine, EasingDirection_InOut }
    }
}

local function ImpalerBloodBurst(arg47, arg48) -- line: 756
    -- upvalues:
    --  [1] ImpalerBloodVFX (copy)
    --  [2] Debris (copy)

    if not ImpalerBloodVFX then
        return
    end

    local v166 = ImpalerBloodVFX:Clone()
    v166.CFrame = CFrame.new(arg47)
    v166.Parent = workspace.Ignored

    for _, val_5 in ipairs(v166:GetChildren()) do
        if val_5:IsA("ParticleEmitter") then
            local randomValue = math.random(-25, 25)
            val_5.Acceleration = Vector3.new(
                randomValue,
                math.random(-100, -50),
                math.random(-25, 25)
            )
            val_5:Emit(arg48)
        end
    end

    Debris:AddItem(v166, 1.5)
end

local function ImpalerEase(arg49, arg50, arg51) -- line: 772
    -- upvalues:
    --  [1] TweenService (copy)

    return TweenService:GetValue(math.clamp(arg49, 0, 1), arg50, arg51)
end

local function SampleImpalerPose(arg52, arg53) -- line: 776
    -- upvalues:
    --  [1] t_37 (copy)
    --  [2] TweenService (copy)

    arg53 = arg53 or t_37.Keys

    for index_5 = 2, #arg53 do
        local v170 = arg53[index_5]

        if arg52 <= v170[1] then
            local v171 = arg53[index_5 - 1]
            local v172 = math.clamp((arg52 - v171[1]) / (v170[1] - v171[1]), 0, 1)

            if v170[3] then
                v172 = TweenService:GetValue(v172, v170[3], v170[4])
            end

            return v171[2], v170[2], v172
        end
    end

    local v173 = arg53[#arg53][2]

    return v173, v173, 0
end

local function GetImpalerRig(arg54) -- line: 793
    -- upvalues:
    --  [1] t_13 (copy)

    local t_57 = {}

    for key_6, val_6 in pairs(t_13) do
        local v174 = arg54:FindFirstChild(val_6)
        local v175 = v174

        if v175 then
            v175 = v174:FindFirstChild(key_6)
        end

        if not v175 or not v175:IsA("Motor6D") then
            return nil
        end

        t_57[key_6] = v175
    end

    return t_57
end

local _ = function(arg55, arg56) --[[ ImpalerLink ]] -- line: 806
    return arg55.C0 * (arg56 or CFrame.identity) * arg55.C1:Inverse()
end

local function ImpalerSword(arg57, arg58, arg59) -- line: 810
    local Root = arg57.Root
    local v178 = arg58.Root
    local C0_1 = Root.C0
    v178 = v178 or CFrame.identity
    local v180 = C0_1 * v178 * Root.C1:Inverse()
    local Waist = arg57.Waist
    local v181 = arg58.Waist
    local C0_2 = Waist.C0

    if not v181 then
        v181 = CFrame.identity
    end

    local v183 = v180 * (C0_2 * v181 * Waist.C1:Inverse())
    local RightShoulder = arg57.RightShoulder
    local v184 = arg58.RightShoulder
    local C0_3 = RightShoulder.C0

    if not v184 then
        v184 = CFrame.identity
    end

    local v186 = v183 * (C0_3 * v184 * RightShoulder.C1:Inverse())
    local RightElbow = arg57.RightElbow
    local v187 = arg58.RightElbow
    local C0_4 = RightElbow.C0

    if not v187 then
        v187 = CFrame.identity
    end

    local v189 = v186 * (C0_4 * v187 * RightElbow.C1:Inverse())
    local RightWrist = arg57.RightWrist
    local v190 = arg58.RightWrist
    local C0_5 = RightWrist.C0

    if not v190 then
        v190 = CFrame.identity
    end

    return v189 * (C0_5 * v190 * RightWrist.C1:Inverse()) * arg59
end

local function SolveImpalerLeg(arg60, arg61, arg62, arg63) -- line: 819
    local Root_1 = arg60.Root
    local v194 = Root_1.C0 * (arg61 or CFrame.identity) * Root_1.C1:Inverse() * arg60.RightHip.C0
    local Position_1 = (arg60.RightHip.C1:Inverse() * arg60.RightKnee.C0).Position
    local Position_2 = (arg60.RightKnee.C1:Inverse() * arg60.RightAnkle.C0).Position
    local v199 = v194:PointToObjectSpace(
        arg62 - (arg60.RightAnkle.C1:Inverse() * CFrame.new(0, -arg63 / 2, 0)).Position
    )
    local squareRoot = math.sqrt(v199.Y * v199.Y + v199.Z * v199.Z)

    local _ = function(arg64) --[[ Reach ]] -- line: 827
        -- upvalues:
        --  [1] Position_2 (copy)
        --  [2] Position_1 (copy)

        local v200 = CFrame.Angles(arg64, 0, 0) * Position_2

        return Vector2.new(Position_1.Y + v200.Y, Position_1.Z + v200.Z)
    end

    local v201 = -2.6
    local v202 = 0

    for _ = 1, 16 do
        local v203 = (v201 + v202) / 2
        local v204 = CFrame.Angles(v203, 0, 0) * Position_2

        if squareRoot < Vector2.new(Position_1.Y + v204.Y, Position_1.Z + v204.Z).Magnitude then
            v202 = v203
        else
            v201 = v203
        end
    end

    local v205 = (v201 + v202) / 2
    v201 = CFrame.Angles(v205, 0, 0) * Position_2
    v202 = Vector2.new(Position_1.Y + v201.Y, Position_1.Z + v201.Z)
    local angle = math.atan2(v199.Z, v199.Y)

    return CFrame.Angles(
        (angle - math.atan2(v202.Y, v202.X) + 3.141592653589793) % 6.283185307179586 - 3.141592653589793,
        0,
        0
    ), CFrame.Angles(v205, 0, 0)
end

local function PlayImpalerVisuals(arg65, arg66, arg67, arg68) -- line: 848
    -- upvalues:
    --  [1] t_12 (copy)
    --  [2] GetImpalerRig (copy)
    --  [3] t_37 (copy)
    --  [4] GetImpalerGrip (copy)
    --  [5] v2 (copy)
    --  [6] ImpalerSword (copy)
    --  [7] t_15 (copy)
    --  [8] RunService (copy)
    --  [9] SampleImpalerPose (copy)
    --  [10] EasingStyle_Quad (copy)
    --  [11] EasingDirection_In (copy)
    --  [12] TweenService (copy)
    --  [13] EasingStyle_Sine (copy)
    --  [14] EasingDirection_InOut (copy)
    --  [15] EasingDirection_Out (copy)
    --  [16] SolveImpalerLeg (copy)
    --  [17] ImpalerBloodBurst (copy)
    --  [18] ImpalerBloodVFX (copy)
    --  [19] Debris (copy)
    --  [20] ImpalerEase (copy)

    if t_12[arg65] then
        t_12[arg65]()
    end

    local v206 = GetImpalerRig(arg65)
    local HumanoidRootPart = arg65:FindFirstChild("HumanoidRootPart")
    local RightFoot = arg65:FindFirstChild("RightFoot")
    local v207 = arg66

    if v207 then
        v207 = arg66:FindFirstChild("UpperTorso")
    end

    if not v206 or not HumanoidRootPart or not RightFoot or not v207 then
        return
    end

    local t_58 = {}

    for key_7, val_7 in pairs(v206) do
        t_58[key_7] = val_7.Transform
    end

    local v208 = t_37
    local v209 = GetImpalerGrip(arg65)
    local LookVector = arg67.LookVector
    local RightVector = arg67.RightVector
    local v210 = arg65 == v2
    local v212 = CFrame.new(arg67 * ImpalerSword(v206, t_15.Thrust, v209) * Vector3.new(-3.2, 0, 0)) * CFrame.lookAt(
        Vector3.new(0, 0, 0),
        LookVector
    ) * CFrame.Angles(-0.20943951023931956, 0, 0)
    local v213 = v207.CFrame
    local v214 = nil
    local v215 = nil
    local SteppedConnection = nil

    local function Stop() -- line: 885
        -- upvalues:
        --  [1] t_12 (ref)
        --  [2] arg65 (copy)
        --  [3] Stop (copy)
        --  [4] SteppedConnection (ref)
        --  [5] v206 (copy)
        --  [6] t_58 (copy)
        --  [7] v215 (ref)

        if t_12[arg65] ~= Stop then
            return
        end

        t_12[arg65] = nil
        SteppedConnection:Disconnect()

        for key_8, val_8 in pairs(v206) do
            local v217 = t_58[key_8] or CFrame.identity
            val_8.Transform = v217
        end

        if v215 then
            v215:Destroy()
        end
    end

    local v218 = v213.Position - LookVector * 0.55 + Vector3.new(0, 0.15, 0)
    local v219 = v212.Position + Vector3.new(0, 16, 0) - LookVector
    t_12[arg65] = Stop
    local v220 = false
    local v221 = false
    local v222 = nil
    local v223 = nil
    local v224 = nil
    local v225 = nil
    local v226 = false
    SteppedConnection = RunService.Stepped:Connect(function() -- line: 900
        -- upvalues:
        --  [1] arg68 (copy)
        --  [2] v208 (copy)
        --  [3] arg65 (copy)
        --  [4] HumanoidRootPart (copy)
        --  [5] Stop (copy)
        --  [6] arg67 (copy)
        --  [7] LookVector (copy)
        --  [8] RightVector (copy)
        --  [9] v213 (copy)
        --  [10] v212 (copy)
        --  [11] v218 (copy)
        --  [12] v219 (copy)
        --  [13] v214 (ref)
        --  [14] SampleImpalerPose (ref)
        --  [15] v206 (copy)
        --  [16] EasingStyle_Quad (ref)
        --  [17] EasingDirection_In (ref)
        --  [18] TweenService (ref)
        --  [19] EasingStyle_Sine (ref)
        --  [20] EasingDirection_InOut (ref)
        --  [21] EasingDirection_Out (ref)
        --  [22] SolveImpalerLeg (ref)
        --  [23] RightFoot (copy)
        --  [24] ImpalerSword (ref)
        --  [25] v209 (copy)
        --  [26] v220 (ref)
        --  [27] ImpalerBloodBurst (ref)
        --  [28] ImpalerBloodVFX (ref)
        --  [29] v207 (copy)
        --  [30] v215 (ref)
        --  [31] Debris (ref)
        --  [32] v210 (copy)
        --  [33] v221 (ref)
        --  [34] ImpalerEase (ref)
        --  [35] v222 (ref)
        --  [36] v223 (ref)
        --  [37] v224 (ref)
        --  [38] arg66 (copy)
        --  [39] v225 (ref)
        --  [40] v226 (ref)

        local v227 = workspace:GetServerTimeNow() - arg68

        if v227 >= v208.Finish or not arg65.Parent or not HumanoidRootPart.Parent then
            Stop()

            return
        end

        if v227 < 0 then
            return
        end

        local v228 = HumanoidRootPart.CFrame
        local v229 = v228 * arg67:Inverse()
        local v230 = v229:VectorToWorldSpace(LookVector)
        local v231 = v229:VectorToWorldSpace(RightVector)
        local v232 = v229 * v213
        local v233 = v229 * v212
        local v234 = v229:PointToWorldSpace(v218)
        local v235 = v229:PointToWorldSpace(v219)
        local ImpalerFinisher = HumanoidRootPart:FindFirstChild("ImpalerFinisher")
        local v236 = v214 or ImpalerFinisher and ImpalerFinisher:FindFirstChild("Impaler")
        v214 = v236
        local v237, v238
        v236, v237, v238 = SampleImpalerPose(v227)
        local t_59 = {}

        for key_9, _ in pairs(v206) do
            local v239 = v236[key_9] or CFrame.identity
            local v240 = v237[key_9] or CFrame.identity
            t_59[key_9] = v239:Lerp(v240, v238)
        end

        if v227 > v208.KickStart and v227 < v208.KickEnd + 0.06 then
            local v245

            if v227 < v208.Kick then
                local v242 = EasingStyle_Quad
                local v243 = EasingDirection_In
                v245 = TweenService:GetValue(
                    math.clamp((v227 - v208.KickStart) / (v208.Kick - v208.KickStart), 0, 1),
                    v242,
                    v243
                )
            else
                local v246 = EasingStyle_Sine
                local v247 = EasingDirection_InOut
                v245 = 1 - TweenService:GetValue(
                    math.clamp((v227 - v208.KickEnd + 0.04) / 0.1, 0, 1),
                    v246,
                    v247
                )
            end

            local v249 = EasingStyle_Quad
            local v250 = EasingDirection_Out
            local v252 = TweenService:GetValue(
                math.clamp((v227 - v208.Kick) / 0.06, 0, 1),
                v249,
                v250
            )
            local v256, v257 = SolveImpalerLeg(
                v206,
                t_59.Root,
                v228:PointToObjectSpace(v234 + Vector3.new(0, 1.7, 0) * v252 + v230 * 0.3 * v252),
                RightFoot.Size.Y
            )
            t_59.RightHip = t_59.RightHip:Lerp(v256, v245)
            t_59.RightKnee = t_59.RightKnee:Lerp(v257, v245)
        end

        local clampedValue_4 = math.clamp(math.min(v227 / 0.06, (v208.Finish - v227) / 0.3), 0, 1)

        for key_10, val_10 in pairs(v206) do
            val_10.Transform = val_10.Transform:Lerp(t_59[key_10], clampedValue_4)
        end

        if v214 then
            local v261

            if v227 < v208.Appear then
                v261 = 0
            elseif v227 < v208.Vanish then
                local v262 = EasingStyle_Quad
                local v263 = EasingDirection_Out
                v261 = TweenService:GetValue(
                    math.clamp((v227 - v208.Appear) / 0.08, 0, 1),
                    v262,
                    v263
                )
            else
                local v265 = EasingStyle_Quad
                local v266 = EasingDirection_In
                v261 = 1 - TweenService:GetValue(
                    math.clamp((v227 - v208.Vanish) / 0.16, 0, 1),
                    v265,
                    v266
                )
            end

            v214.Transparency = 1 - v261
        end

        local v268 = v228 * ImpalerSword(v206, t_59, v209)
        local v269 = v268 * Vector3.new(-3.2, 0, 0)

        if not v220 and v227 >= v208.Contact then
            v220 = true
            local v270 = v233.Position - v230 * 0.45
            ImpalerBloodBurst(v270, 18)

            if ImpalerBloodVFX and v207.Parent then
                v215 = Instance.new("Attachment")
                v215.Name = "ImpalerWound"
                v215.Position = v207.CFrame:PointToObjectSpace(v270)
                v215.Parent = v207

                for key_11, val_11 in ipairs(ImpalerBloodVFX:GetChildren()) do
                    if val_11:IsA("ParticleEmitter") then
                        local v273 = val_11:Clone()
                        v273.Rate = ({ 18, 12, 8 })[key_11] or 8
                        v273.Acceleration = Vector3.new(0, -70, 0)
                        v273.Enabled = true
                        v273.Parent = v215
                    end
                end
            end
        end

        if v215 and v227 >= v208.SpillEnd then
            for _, val_12 in ipairs(v215:GetChildren()) do
                if val_12:IsA("ParticleEmitter") then
                    val_12.Enabled = false
                end
            end

            Debris:AddItem(v215, 1.5)
            v215 = nil
        end

        if v210 and ImpalerFinisher and not v221 then
            local ImpalerPosition = ImpalerFinisher:FindFirstChild("ImpalerPosition")
            local ImpalerOrientation = ImpalerFinisher:FindFirstChild("ImpalerOrientation")

            if ImpalerPosition and ImpalerOrientation then
                local v275

                if v227 < v208.Kick then
                    v275 = v232
                elseif v227 < v208.Contact then
                    local v276 = EasingStyle_Quad
                    local v277 = EasingDirection_Out
                    local v279 = TweenService:GetValue(
                        math.clamp((v227 - v208.Kick) / (v208.Contact - v208.Kick), 0, 1),
                        v276,
                        v277
                    )
                    local v280 = 1 - v279
                    local cframe_150 = CFrame.new(
                        v232.Position * (v280 * v280) + v235 * (2 * v279 * v280) + v233.Position * (v279 * v279)
                    )
                    v275 = cframe_150 * v232.Rotation:Lerp(
                        v233.Rotation,
                        ImpalerEase(v279 * 1.15, EasingStyle_Sine, EasingDirection_InOut)
                    )
                elseif v227 < v208.Impact then
                    v275 = v233
                else
                    v222 = v222 or v268:ToObjectSpace(v233)
                    v275 = v268 * v222
                end

                local v283

                if v227 >= v208.Release then
                    v221 = true
                    ImpalerPosition.Enabled = false
                    ImpalerOrientation.Enabled = false
                    v283 = v223 and (v269 - v223) / math.max(v227 - v224, 0.008333333333333333) or Vector3.new(0, 0, 0)
                    local v282 = v283 * 0.55 - v231 * 18 + Vector3.new(0, 14, 0)
                    v282 = if not (v282.Magnitude > 85) then v282 else v282.Unit * 85

                    for _, val_13 in ipairs(arg66:GetChildren()) do
                        if val_13:IsA("BasePart") and not val_13.Anchored then
                            val_13.AssemblyLinearVelocity = v282
                        end
                    end

                    v207.AssemblyAngularVelocity = Vector3.new(0, 8, 0) + v230 * 6
                else
                    v283 = if v225 and v227 >= v208.Impact then CFrame.new(
                        v275.Position * 2 - v225.Position
                    ) * (v275.Rotation * v225.Rotation:Inverse()) * v275.Rotation else v275
                    v225 = v275
                    ImpalerPosition.Position = v283.Position
                    ImpalerOrientation.CFrame = v283.Rotation
                end
            end
        end

        if not v226 and v227 >= v208.Release then
            v226 = true
            ImpalerBloodBurst(v269, 12)
        end

        v223 = v269
        v224 = v227
    end)
end

local FinisherVFX = ReplicatedStorage:WaitForChild("FinisherVFX", 10)
local Lighting_1 = game:GetService("Lighting")

local function FinisherSound(arg69, arg70, arg71, arg72) -- line: 1049
    -- upvalues:
    --  [1] FinisherVFX (copy)
    --  [2] ReplicatedStorage (copy)
    --  [3] Debris (copy)

    local v285 = FinisherVFX and FinisherVFX.Sounds:FindFirstChild(arg69) or ReplicatedStorage.MainModule:FindFirstChild(
        arg69
    )

    if not v285 or not v285:IsA("Sound") then
        return
    end

    local Attachment = Instance.new("Attachment")
    Attachment.WorldPosition = arg70
    Attachment.Parent = workspace.Terrain
    local v286 = v285:Clone()
    v286.RollOffMode = Enum.RollOffMode.InverseTapered
    v286.RollOffMinDistance = 10
    v286.RollOffMaxDistance = 80
    v286.PlaybackSpeed = arg71 or 1
    v286.Parent = Attachment
    v286:Play()
    v286.Ended:Once(function() -- line: 1064
        -- upvalues:
        --  [1] Attachment (copy)

        Attachment:Destroy()
    end)
    Debris:AddItem(Attachment, 8)

    if arg72 and arg72.Cleanups then
        table.insert(arg72.Cleanups, function() -- line: 1070
            -- upvalues:
            --  [1] arg72 (copy)
            --  [2] Attachment (copy)

            if not arg72.Completed then
                Attachment:Destroy()
            end
        end)
    end

    return v286
end

local function FinisherEmit(
    arg73,
    arg74,
    arg75,
    arg76,
    arg77
) -- line: 1079
    -- upvalues:
    --  [1] FinisherVFX (copy)
    --  [2] Debris (copy)

    local v287 = FinisherVFX

    if v287 then
        v287 = FinisherVFX:FindFirstChild(arg73)
    end

    if not v287 then
        return
    end

    local v288 = v287:Clone()
    v288.CFrame = arg74
    v288.Parent = workspace.Ignored

    if arg76 and arg77 then
        arg77[v288] = { arg76, arg76.CFrame:ToObjectSpace(arg74) }
    end

    v287 = 0

    for _, val_14 in ipairs(v288:GetDescendants()) do
        if val_14:IsA("ParticleEmitter") then
            v287 = math.max(v287, val_14.Lifetime.Max)

            if arg75 and val_14:GetAttribute("WasEnabled") then
                val_14.Enabled = true
                task.delay(arg75, function() -- line: 1096
                    -- upvalues:
                    --  [1] val_14 (copy)

                    val_14.Enabled = false
                end)
            end

            task.delay(val_14:GetAttribute("EmitDelay") or 0, function() -- line: 1100
                -- upvalues:
                --  [1] val_14 (copy)

                val_14:Emit(val_14:GetAttribute("EmitCount") or 6)
            end)
        end
    end

    Debris:AddItem(v288, (arg75 or 0) + math.min(v287, 4) + 0.6)

    return v288
end

local function FinisherShake(arg78, arg79, arg80) -- line: 1109
    -- upvalues:
    --  [1] DataFolder (copy)
    --  [2] RunService (copy)

    local CurrentCamera_1 = workspace.CurrentCamera

    if not CurrentCamera_1 then
        return
    end

    local ShakeEffect = DataFolder.Information:FindFirstChild("ShakeEffect")

    if ShakeEffect and ShakeEffect.Value ~= 1 then
        return
    end

    local v293 = math.clamp(1 - (CurrentCamera_1.Focus.Position - arg78).Magnitude / 70, 0, 1) * arg79

    if v293 <= 0 then
        return
    end

    local v294 = "FinisherShake" .. tostring(os.clock())
    local clockTime_1 = os.clock()
    RunService:BindToRenderStep(v294, Enum.RenderPriority.Camera.Value + 1, function() -- line: 1124
        -- upvalues:
        --  [1] clockTime_1 (copy)
        --  [2] arg80 (copy)
        --  [3] RunService (ref)
        --  [4] v294 (copy)
        --  [5] v293 (copy)
        --  [6] CurrentCamera_1 (copy)

        local v296 = (os.clock() - clockTime_1) / arg80

        if v296 >= 1 then
            RunService:UnbindFromRenderStep(v294)

            return
        end

        local v297 = v293 * (1 - v296) ^ 2
        local v298 = CurrentCamera_1
        local v299 = v298.CFrame
        local Angles_43 = CFrame.Angles
        local radians_44 = math.rad((math.random() - 0.5) * v297)
        v298.CFrame = v299 * Angles_43(
            radians_44,
            math.rad((math.random() - 0.5) * v297),
            (math.rad((math.random() - 0.5) * v297 * 0.5))
        )
    end)
end

local function FinisherFlash(arg81, arg82, arg83) -- line: 1135
    -- upvalues:
    --  [1] Lighting_1 (copy)
    --  [2] TweenService (copy)
    --  [3] EasingStyle_Quad (copy)
    --  [4] EasingDirection_Out (copy)
    --  [5] Debris (copy)

    local CurrentCamera_2 = workspace.CurrentCamera

    if not CurrentCamera_2 or (CurrentCamera_2.Focus.Position - arg81).Magnitude > 40 then
        return
    end

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
    ColorCorrectionEffect.Brightness = arg82
    ColorCorrectionEffect.Contrast = 0.35
    local v300 = arg83 or Color3.fromRGB(205, 228, 255)
    ColorCorrectionEffect.TintColor = v300
    ColorCorrectionEffect.Parent = Lighting_1
    TweenService:Create(
        ColorCorrectionEffect,
        TweenInfo.new(0.45, EasingStyle_Quad, EasingDirection_Out),
        { Brightness = 0, Contrast = 0, TintColor = Color3.new(1, 1, 1) }
    ):Play()
    Debris:AddItem(ColorCorrectionEffect, 0.5)
end

local _ = function(arg84, arg85, arg86, arg87) --[[ FinisherNeon ]] -- line: 1149
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Neon
    Part.Color = arg86
    Part.Size = arg84
    Part.CFrame = arg85
    Part.Transparency = arg87 or 0
    Part.Parent = workspace.Ignored

    return Part
end

local function FinisherBolt(arg88, arg89, arg90, arg91) -- line: 1165
    -- upvalues:
    --  [1] TweenService (copy)
    --  [2] EasingStyle_Quad (copy)
    --  [3] EasingDirection_In (copy)
    --  [4] Debris (copy)

    local t_63 = { arg88 }

    for index_7 = 1, 9 do
        local v302 = math.sin(3.141592653589793 * index_7 / 10) * 2.6
        local v304 = arg88:Lerp(arg89, index_7 / 10)
        local v305 = (math.random() - 0.5) * v302 * 2
        table.insert(t_63, v304 + Vector3.new(v305, 0, (math.random() - 0.5) * v302 * 2))
    end

    table.insert(t_63, arg89)

    for index_8 = 1, #t_63 - 1 do
        local v306 = t_63[index_8]
        local v307 = t_63[index_8 + 1]
        local Magnitude = (v307 - v306).Magnitude
        local vec3_1 = Vector3.new(arg90, arg90, Magnitude)
        local cframe_152 = CFrame.lookAt((v306 + v307) / 2, v307)
        local Part_1 = Instance.new("Part")
        Part_1.Anchored = true
        Part_1.CanCollide = false
        Part_1.CanQuery = false
        Part_1.CanTouch = false
        Part_1.CastShadow = false
        Part_1.Material = Enum.Material.Neon
        Part_1.Color = arg91
        Part_1.Size = vec3_1
        Part_1.CFrame = cframe_152
        Part_1.Transparency = 0.4
        Part_1.Parent = workspace.Ignored
        local vec3_2 = Vector3.new(arg90 * 0.35, arg90 * 0.35, Magnitude)
        local v308 = Part_1.CFrame
        local color, color_ret2 = Color3.new(1, 1, 1)
        local Part_2 = Instance.new("Part")
        Part_2.Anchored = true
        Part_2.CanCollide = false
        Part_2.CanQuery = false
        Part_2.CanTouch = false
        Part_2.CastShadow = false
        Part_2.Material = Enum.Material.Neon
        Part_2.Color = color
        Part_2.Size = vec3_2
        Part_2.CFrame = v308
        Part_2.Transparency = color_ret2 or 0
        Part_2.Parent = workspace.Ignored

        for _, val_15 in ipairs({ Part_1, Part_2 }) do
            TweenService:Create(
                val_15,
                TweenInfo.new(0.32, EasingStyle_Quad, EasingDirection_In),
                { Transparency = 1, Size = val_15.Size * Vector3.new(0.15, 0.15, 1) }
            ):Play()
            Debris:AddItem(val_15, 0.35)
        end
    end
end

local function FinisherAfterimage(arg92, arg93) -- line: 1185
    -- upvalues:
    --  [1] TweenService (copy)
    --  [2] EasingStyle_Quad (copy)
    --  [3] EasingDirection_Out (copy)
    --  [4] Debris (copy)

    for _, child in ipairs(arg92:GetChildren()) do
        if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" and child.Transparency < 1 then
            local v311 = child:Clone()

            if v311 then
                v311:ClearAllChildren()
                v311.Anchored = true
                v311.CanCollide = false
                v311.CanQuery = false
                v311.CanTouch = false
                v311.CastShadow = false
                v311.Material = Enum.Material.Neon
                v311.Color = arg93
                v311.Transparency = 0.5
                v311.CFrame = child.CFrame
                v311.Parent = workspace.Ignored
                TweenService:Create(
                    v311,
                    TweenInfo.new(0.45, EasingStyle_Quad, EasingDirection_Out),
                    { Transparency = 1 }
                ):Play()
                Debris:AddItem(v311, 0.5)
            end
        end
    end
end

local function FinisherRing(
    arg94,
    arg95,
    arg96,
    arg97,
    arg98,
    arg99
) -- line: 1210
    -- upvalues:
    --  [1] TweenService (copy)
    --  [2] EasingStyle_Quad (copy)
    --  [3] EasingDirection_Out (copy)
    --  [4] Debris (copy)

    for index_9 = 1, 18 do
        local v313 = arg94 * CFrame.Angles(0, 0, index_9 / 18 * 3.141592653589793 * 2)
        local vec3_3 = Vector3.new(arg95 * 0.4, arg99, arg99)
        local v314 = v313 * CFrame.new(0, arg95, 0)
        local Part_3 = Instance.new("Part")
        Part_3.Anchored = true
        Part_3.CanCollide = false
        Part_3.CanQuery = false
        Part_3.CanTouch = false
        Part_3.CastShadow = false
        Part_3.Material = Enum.Material.Neon
        Part_3.Color = arg98
        Part_3.Size = vec3_3
        Part_3.CFrame = v314
        Part_3.Transparency = 0.1
        Part_3.Parent = workspace.Ignored
        TweenService:Create(
            Part_3,
            TweenInfo.new(arg97, EasingStyle_Quad, EasingDirection_Out),
            {
                CFrame = v313 * CFrame.new(0, arg96, 0),
                Size = Vector3.new(arg96 * 0.4, arg99 * 0.3, arg99 * 0.3),
                Transparency = 1
            }
        ):Play()
        Debris:AddItem(Part_3, arg97 + 0.05)
    end
end

local function FinisherDarken(arg100, arg101) -- line: 1220
    -- upvalues:
    --  [1] Lighting_1 (copy)
    --  [2] TweenService (copy)
    --  [3] EasingStyle_Quad (copy)
    --  [4] EasingDirection_Out (copy)
    --  [5] EasingDirection_In (copy)
    --  [6] Debris (copy)

    local CurrentCamera_3 = workspace.CurrentCamera

    if not CurrentCamera_3 or (CurrentCamera_3.Focus.Position - arg100).Magnitude > 120 then
        return
    end

    local ColorCorrectionEffect_1 = Instance.new("ColorCorrectionEffect")
    ColorCorrectionEffect_1.Parent = Lighting_1
    local v317 = TweenService
    local tweenInfo_4 = TweenInfo.new(0.2, EasingStyle_Quad, EasingDirection_Out)
    v317:Create(
        ColorCorrectionEffect_1,
        tweenInfo_4,
        { Brightness = -0.18, Saturation = -0.7, Contrast = 0.2 }
    ):Play()
    task.delay(arg101, function() -- line: 1228
        -- upvalues:
        --  [1] TweenService (ref)
        --  [2] ColorCorrectionEffect_1 (copy)
        --  [3] EasingStyle_Quad (ref)
        --  [4] EasingDirection_In (ref)
        --  [5] Debris (ref)

        TweenService:Create(
            ColorCorrectionEffect_1,
            TweenInfo.new(0.15, EasingStyle_Quad, EasingDirection_In),
            { Brightness = 0, Saturation = 0, Contrast = 0 }
        ):Play()
        Debris:AddItem(ColorCorrectionEffect_1, 0.2)
    end)
end

local function FinisherSpike(
    arg102,
    arg103,
    arg104,
    arg105,
    arg106,
    arg107
) -- line: 1234
    -- upvalues:
    --  [1] TweenService (copy)
    --  [2] EasingDirection_Out (copy)
    --  [3] EasingStyle_Quad (copy)
    --  [4] EasingDirection_In (copy)
    --  [5] Debris (copy)

    local Angles_44 = CFrame.Angles
    local radians_46 = math.rad(arg105)
    local randomValue_2 = math.random(0, 90)
    local radians_47 = math.rad(randomValue_2)
    local randomValue_3 = math.random(-8, 8)
    local v321 = arg102 * Angles_44(radians_46, radians_47, (math.rad(randomValue_3))) * CFrame.new(
        0,
        arg103 / 2 - 0.5,
        0
    )
    local Part_4 = Instance.new("Part")
    Part_4.Anchored = true
    Part_4.CanCollide = false
    Part_4.CanQuery = false
    Part_4.CanTouch = false
    Part_4.Material = Enum.Material.Slate
    Part_4.Color = Color3.fromRGB(105, 96, 88)
    Part_4.Size = Vector3.new(arg104, arg103, arg104)
    Part_4.CFrame = v321 * CFrame.new(0, -arg103, 0)
    Part_4.Parent = workspace.Ignored
    local v322 = TweenService
    local tweenInfo_6 = TweenInfo.new(arg106, Enum.EasingStyle.Back, EasingDirection_Out)
    v322:Create(Part_4, tweenInfo_6, { CFrame = v321 }):Play()
    task.delay(arg107, function() -- line: 1247
        -- upvalues:
        --  [1] Part_4 (copy)
        --  [2] TweenService (ref)
        --  [3] EasingStyle_Quad (ref)
        --  [4] EasingDirection_In (ref)
        --  [5] v321 (copy)
        --  [6] arg103 (copy)

        if Part_4.Parent then
            local v323 = TweenService
            local v324 = Part_4
            local tweenInfo_7 = TweenInfo.new(0.35, EasingStyle_Quad, EasingDirection_In)
            v323:Create(v324, tweenInfo_7, { CFrame = v321 * CFrame.new(0, -arg103, 0) }):Play()
        end
    end)
    Debris:AddItem(Part_4, arg107 + 0.4)
end

local function FinisherTrail(arg108, arg109, arg110) -- line: 1255
    -- upvalues:
    --  [1] Debris (copy)

    local Attachment_1 = Instance.new("Attachment")
    Attachment_1.Position = Vector3.new(0, 0.8, 0)
    Attachment_1.Parent = arg108
    local Attachment_2 = Instance.new("Attachment")
    Attachment_2.Position = Vector3.new(0, -0.8, 0)
    Attachment_2.Parent = arg108
    local Trail = Instance.new("Trail")
    Trail.Attachment0 = Attachment_1
    Trail.Attachment1 = Attachment_2
    Trail.Lifetime = 0.3
    Trail.LightEmission = 1
    Trail.FaceCamera = true
    local New = ColorSequence.new
    local v327 = arg110 or Color3.new(1, 1, 1)
    Trail.Color = New(v327)
    Trail.Transparency = NumberSequence.new(0.2, 1)
    Trail.WidthScale = NumberSequence.new(1, 0)
    Trail.Parent = arg108
    Debris:AddItem(Trail, arg109)
    Debris:AddItem(Attachment_1, arg109)
    Debris:AddItem(Attachment_2, arg109)
end

local function QuickRelease(arg111, arg112, arg113) -- line: 1277
    if not arg111.IsAttacker then
        return
    end

    local QuickFinisher = arg111.Root:FindFirstChild("QuickFinisher")

    for _, val_16 in ipairs({ "ImpalerPosition", "ImpalerOrientation" }) do
        local v328 = QuickFinisher

        if v328 then
            v328 = QuickFinisher:FindFirstChild(val_16)
        end

        if v328 then
            v328.Enabled = false
        end
    end

    for _, val_17 in ipairs(arg111.Target:GetChildren()) do
        if val_17:IsA("BasePart") and not val_17.Anchored then
            val_17.AssemblyLinearVelocity = arg112
        end
    end

    if arg113 then
        arg111.Torso.AssemblyAngularVelocity = arg113
    end
end

local function FinisherOrb(arg114, arg115, arg116) -- line: 1298
    -- upvalues:
    --  [1] RunService (copy)
    --  [2] EasingStyle_Quad (copy)
    --  [3] EasingDirection_In (copy)
    --  [4] TweenService (copy)

    local cframe_153 = CFrame.new(arg114)
    local Part_5 = Instance.new("Part")
    Part_5.Anchored = true
    Part_5.CanCollide = false
    Part_5.CanQuery = false
    Part_5.CanTouch = false
    Part_5.CastShadow = false
    Part_5.Material = Enum.Material.Neon
    Part_5.Color = arg116
    Part_5.Size = Vector3.new(0.35, 0.35, 0.35)
    Part_5.CFrame = cframe_153
    Part_5.Transparency = 0
    Part_5.Parent = workspace.Ignored
    Part_5.Shape = Enum.PartType.Ball
    local clockTime_2 = os.clock()
    local HeartbeatConnection = nil
    HeartbeatConnection = RunService.Heartbeat:Connect(function() -- line: 1303
        -- upvalues:
        --  [1] clockTime_2 (copy)
        --  [2] arg115 (copy)
        --  [3] HeartbeatConnection (ref)
        --  [4] Part_5 (copy)
        --  [5] EasingStyle_Quad (ref)
        --  [6] EasingDirection_In (ref)
        --  [7] TweenService (ref)
        --  [8] arg114 (copy)

        local minimum_1 = math.min((os.clock() - clockTime_2) / 0.3, 1)

        if minimum_1 >= 1 or not arg115.Parent then
            HeartbeatConnection:Disconnect()
            Part_5:Destroy()

            return
        end

        local v331 = EasingStyle_Quad
        local v332 = EasingDirection_In
        local v335 = TweenService:GetValue(math.clamp(minimum_1, 0, 1), v331, v332)
        Part_5.CFrame = CFrame.new(
            arg114:Lerp(arg115.Position, v335) + Vector3.new(
                0,
                math.sin(minimum_1 * 3.141592653589793) * 0.8,
                0
            )
        )
        Part_5.Transparency = minimum_1 * 0.6
    end)
end

local _ = function(arg117, arg118) --[[ QuickRise ]] -- line: 1316
    return CFrame.new(arg117.Front.Position + Vector3.new(0, arg118, 0)) * arg117.Front.Rotation
end

local _ = function(arg119, arg120) --[[ QuickGroundHit ]] -- line: 1320
    local v339 = arg119.Motion * arg119.Ground(arg120)

    return v339.Position, v339.Position - Vector3.new(0, 0.55, 0)
end

local t_70 = {
    Crouch = nil,
    Uppercut = nil,
    AxeRaise = nil,
    Smash = nil,
    Tuck = nil,
    CheekHands = nil,
    Kiss = nil,
    BlowKiss = nil,
    Cheer = nil,
    Grab = nil,
    Squat = nil,
    Bridge = nil,
    KneeUp = nil,
    StompDown = nil,
    EarthRise = nil,
    NeckReach = nil,
    Choke = nil,
    Crush = nil,
    Toss = nil,
    Guard = nil,
    PunchWindup = nil,
    PunchOut = nil,
    SkyPoint = nil,
    SkyPointHigh = nil,
    Verdict = nil,
    Iai = nil,
    DashCut = nil,
    Sheathe = nil
}
do
    local t_71 = {
        Root = CFrame.new(0, -0.6, 0) * CFrame.Angles(-0.13962634015954636, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0.4363323129985824, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, -0.3490658503988659, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.6981317007977318,
            0,
            -0.2617993877991494
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.0471975511965976, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.6108652381980153, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.0471975511965976, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.7853981633974483, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.0471975511965976, 0, 0)
    }
    local t_72 = { -20, 0, 15, 100, 0, 0 }

    if t_72 then
        local v340 = t_72[1]
        local v341 = t_72[2]
        local v342 = t_72[3]
        t_71.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v340),
            math.rad(v341 or 0),
            (math.rad(v342 or 0))
        )
        local v343 = t_72[4]
        t_71.RightElbow = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(v343), 0, 0)
        local v344 = t_72[6]
        local v345 = t_72[5]
        t_71.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v345),
            math.rad(v344 or 0),
            0
        )
    end

    t_70.Crouch = t_71
end
do
    local t_73 = {
        Root = CFrame.new(0, 0.15, 0) * CFrame.Angles(0.06981317007977318, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.10471975511965978, -0.5235987755982988, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.3490658503988659, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.3490658503988659,
            0,
            -0.3490658503988659
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.6981317007977318, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.5235987755982988, 0, 0)
    }
    local t_74 = { 165, 0, 10, 25, 0, 0 }

    if t_74 then
        local v365 = t_74[2]
        local v366 = t_74[1]
        local v367 = t_74[3]
        t_73.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v366),
            math.rad(v365 or 0),
            (math.rad(v367 or 0))
        )
        local New_3 = CFrame.new
        local v368 = t_74[4]
        New_3 = New_3(0, 0, 0)
        t_73.RightElbow = New_3 * CFrame.Angles(math.rad(v368), 0, 0)
        local v369 = t_74[6]
        local v370 = t_74[5]
        t_73.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v370),
            math.rad(v369 or 0),
            0
        )
    end

    t_70.Uppercut = t_73
end
do
    local t_75 = {
        Root = CFrame.new(0, 0, 0) * CFrame.Angles(0.10471975511965978, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(2.792526803190927, 0, 0.2617993877991494),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.6981317007977318, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.2617993877991494, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.2617993877991494, 0, 0)
    }
    local t_76 = { 160, 0, -15, 40, 0, 0 }

    if t_76 then
        local v390 = t_76[2]
        local v391 = t_76[1]
        local v392 = t_76[3]
        t_75.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v391),
            math.rad(v390 or 0),
            (math.rad(v392 or 0))
        )
        local New_4 = CFrame.new
        local v393 = t_76[4]
        New_4 = New_4(0, 0, 0)
        t_75.RightElbow = New_4 * CFrame.Angles(math.rad(v393), 0, 0)
        local v394 = t_76[6]
        local v395 = t_76[5]
        t_75.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v395),
            math.rad(v394 or 0),
            0
        )
    end

    t_70.AxeRaise = t_75
end
do
    local t_77 = {
        Root = CFrame.new(0, -0.9, -0.4) * CFrame.Angles(-0.4363323129985824, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3490658503988659, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.2617993877991494, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.6108652381980153,
            0,
            0.17453292519943295
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.2617993877991494, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.3490658503988659, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.8726646259971648, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(1.3962634015954636, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.6580627893946132, 0, 0)
    }
    local t_78 = { 35, 0, -10, 15, 0, 0 }

    if t_78 then
        local v415 = t_78[2]
        local v416 = t_78[1]
        local v417 = t_78[3]
        t_77.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v416),
            math.rad(v415 or 0),
            (math.rad(v417 or 0))
        )
        local New_5 = CFrame.new
        local v418 = t_78[4]
        New_5 = New_5(0, 0, 0)
        t_77.RightElbow = New_5 * CFrame.Angles(math.rad(v418), 0, 0)
        local v419 = t_78[6]
        local v420 = t_78[5]
        t_77.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v420),
            math.rad(v419 or 0),
            0
        )
    end

    t_70.Smash = t_77
end
do
    local t_79 = {
        Root = CFrame.new(0, 0.2, 0) * CFrame.Angles(0, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3490658503988659, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            1.0471975511965976,
            0,
            -0.17453292519943295
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-2.0943951023931953, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-2.0943951023931953, 0, 0)
    }
    local t_80 = { 60, 0, 10, 90, 0, 0 }

    if t_80 then
        local v440 = t_80[2]
        local v441 = t_80[1]
        local v442 = t_80[3]
        t_79.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v441),
            math.rad(v440 or 0),
            (math.rad(v442 or 0))
        )
        local New_6 = CFrame.new
        local v443 = t_80[4]
        New_6 = New_6(0, 0, 0)
        t_79.RightElbow = New_6 * CFrame.Angles(math.rad(v443), 0, 0)
        local v444 = t_80[6]
        local v445 = t_80[5]
        t_79.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v445),
            math.rad(v444 or 0),
            0
        )
    end

    t_70.Tuck = t_79
end
do
    local t_81 = {
        Root = CFrame.new(0, 0.05, 0) * CFrame.Angles(0, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -0.10471975511965978),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.08726646259971647, 0, 0.24434609527920614),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(2.181661564992912, 0, 0.4363323129985824),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(2.181661564992912, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0.06981317007977318),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -0.06981317007977318)
    }
    local t_82 = { 125, 0, -25, 125, 0, 0 }

    if t_82 then
        local v461 = t_82[2]
        local v462 = t_82[1]
        local v463 = t_82[3]
        t_81.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v462),
            math.rad(v461 or 0),
            (math.rad(v463 or 0))
        )
        local New_7 = CFrame.new
        local v464 = t_82[4]
        New_7 = New_7(0, 0, 0)
        t_81.RightElbow = New_7 * CFrame.Angles(math.rad(v464), 0, 0)
        local v465 = t_82[6]
        local v466 = t_82[5]
        t_81.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v466),
            math.rad(v465 or 0),
            0
        )
    end

    t_70.CheekHands = t_81
end
do
    local t_83 = {
        Root = CFrame.new(0, 0, 0) * CFrame.Angles(0.03490658503988659, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0, -0.17453292519943295, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.08726646259971647,
            0.17453292519943295,
            0.13962634015954636
        ),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.08726646259971647,
            0,
            -0.5235987755982988
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.3962634015954636, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, 0, 0)
    }
    local t_84 = { 130, 0, -40, 145, 0, 0 }

    if t_84 then
        local v482 = t_84[2]
        local v483 = t_84[1]
        local v484 = t_84[3]
        t_83.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v483),
            math.rad(v482 or 0),
            (math.rad(v484 or 0))
        )
        local New_8 = CFrame.new
        local v485 = t_84[4]
        New_8 = New_8(0, 0, 0)
        t_83.RightElbow = New_8 * CFrame.Angles(math.rad(v485), 0, 0)
        local v486 = t_84[6]
        local v487 = t_84[5]
        t_83.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v487),
            math.rad(v486 or 0),
            0
        )
    end

    t_70.Kiss = t_83
end
do
    local t_85 = {
        Root = CFrame.new(0, 0.05, 0) * CFrame.Angles(-0.10471975511965978, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.06981317007977318, 0.3490658503988659, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0, -0.17453292519943295, 0.13962634015954636),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.17453292519943295,
            0,
            -0.6108652381980153
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.0471975511965976, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.6580627893946132, 0, 0)
    }
    local t_86 = { 92, 0, 8, 8, 0, 0 }

    if t_86 then
        local v507 = t_86[2]
        local v508 = t_86[1]
        local v509 = t_86[3]
        t_85.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v508),
            math.rad(v507 or 0),
            (math.rad(v509 or 0))
        )
        local New_9 = CFrame.new
        local v510 = t_86[4]
        New_9 = New_9(0, 0, 0)
        t_85.RightElbow = New_9 * CFrame.Angles(math.rad(v510), 0, 0)
        local v511 = t_86[6]
        local v512 = t_86[5]
        t_85.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v512),
            math.rad(v511 or 0),
            0
        )
    end

    t_70.BlowKiss = t_85
end
do
    local t_87 = {
        Root = CFrame.new(0, 0.35, 0) * CFrame.Angles(0.06981317007977318, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.10471975511965978, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.2617993877991494, 0, -0.17453292519943295),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            2.8797932657906435,
            0,
            -0.5235987755982988
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.2617993877991494, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0.17453292519943295),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -0.17453292519943295),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0)
    }
    local t_88 = { 165, 0, 30, 15, 0, 0 }

    if t_88 then
        local v532 = t_88[2]
        local v533 = t_88[1]
        local v534 = t_88[3]
        t_87.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v533),
            math.rad(v532 or 0),
            (math.rad(v534 or 0))
        )
        local New_10 = CFrame.new
        local v535 = t_88[4]
        New_10 = New_10(0, 0, 0)
        t_87.RightElbow = New_10 * CFrame.Angles(math.rad(v535), 0, 0)
        local v536 = t_88[6]
        local v537 = t_88[5]
        t_87.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v537),
            math.rad(v536 or 0),
            0
        )
    end

    t_70.Cheer = t_87
end
do
    local t_89 = {
        Root = CFrame.new(0, -0.35, 0) * CFrame.Angles(-0.20943951023931956, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.13962634015954636, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.08726646259971647, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            1.3962634015954636,
            0,
            0.6108652381980153
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.2217304763960306, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.7853981633974483, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.7853981633974483, 0, 0)
    }
    local t_90 = { 80, 0, -35, 70, 0, 0 }

    if t_90 then
        local v557 = t_90[2]
        local v558 = t_90[1]
        local v559 = t_90[3]
        t_89.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v558),
            math.rad(v557 or 0),
            (math.rad(v559 or 0))
        )
        local New_11 = CFrame.new
        local v560 = t_90[4]
        New_11 = New_11(0, 0, 0)
        t_89.RightElbow = New_11 * CFrame.Angles(math.rad(v560), 0, 0)
        local v561 = t_90[6]
        local v562 = t_90[5]
        t_89.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v562),
            math.rad(v561 or 0),
            0
        )
    end

    t_70.Grab = t_89
end
do
    local t_91 = {
        Root = CFrame.new(0, -0.9, 0) * CFrame.Angles(-0.06981317007977318, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.06981317007977318, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            1.3089969389957472,
            0,
            0.6108652381980153
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.3089969389957472, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(1.0471975511965976, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.6580627893946132, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(1.0471975511965976, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.6580627893946132, 0, 0)
    }
    local t_92 = { 75, 0, -35, 75, 0, 0 }

    if t_92 then
        local v582 = t_92[2]
        local v583 = t_92[1]
        local v584 = t_92[3]
        t_91.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v583),
            math.rad(v582 or 0),
            (math.rad(v584 or 0))
        )
        local New_12 = CFrame.new
        local v585 = t_92[4]
        New_12 = New_12(0, 0, 0)
        t_91.RightElbow = New_12 * CFrame.Angles(math.rad(v585), 0, 0)
        local v586 = t_92[6]
        local v587 = t_92[5]
        t_91.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v587),
            math.rad(v586 or 0),
            0
        )
    end

    t_70.Squat = t_91
end
do
    local t_93 = {
        Root = CFrame.new(0, -1.3, 0.9) * CFrame.Angles(2.007128639793479, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.6108652381980153, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            2.6179938779914944,
            0,
            0.4363323129985824
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.6981317007977318, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(-1.4835298641951802, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.2217304763960306, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(-1.4835298641951802, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.2217304763960306, 0, 0)
    }
    local t_94 = { 150, 0, -25, 40, 0, 0 }

    if t_94 then
        local v607 = t_94[2]
        local v608 = t_94[1]
        local v609 = t_94[3]
        t_93.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v608),
            math.rad(v607 or 0),
            (math.rad(v609 or 0))
        )
        local New_13 = CFrame.new
        local v610 = t_94[4]
        New_13 = New_13(0, 0, 0)
        t_93.RightElbow = New_13 * CFrame.Angles(math.rad(v610), 0, 0)
        local v611 = t_94[6]
        local v612 = t_94[5]
        t_93.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v612),
            math.rad(v611 or 0),
            0
        )
    end

    t_70.Bridge = t_93
end
do
    local t_95 = {
        Root = CFrame.new(0, 0.1, 0) * CFrame.Angles(0.10471975511965978, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.13962634015954636, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            2.443460952792061,
            0,
            -0.4363323129985824
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(1.6580627893946132, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.7453292519943295, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.13962634015954636, 0, 0)
    }
    local t_96 = { 140, 0, 25, 30, 0, 0 }

    if t_96 then
        local v632 = t_96[2]
        local v633 = t_96[1]
        local v634 = t_96[3]
        t_95.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v633),
            math.rad(v632 or 0),
            (math.rad(v634 or 0))
        )
        local New_14 = CFrame.new
        local v635 = t_96[4]
        New_14 = New_14(0, 0, 0)
        t_95.RightElbow = New_14 * CFrame.Angles(math.rad(v635), 0, 0)
        local v636 = t_96[6]
        local v637 = t_96[5]
        t_95.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v637),
            math.rad(v636 or 0),
            0
        )
    end

    t_70.KneeUp = t_95
end
do
    local t_97 = {
        Root = CFrame.new(0, -0.7, 0) * CFrame.Angles(-0.24434609527920614, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.4363323129985824,
            0,
            -0.5235987755982988
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.6981317007977318, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.6108652381980153, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.2217304763960306, 0, 0)
    }
    local t_98 = { -25, 0, 30, 40, 0, 0 }

    if t_98 then
        local v657 = t_98[2]
        local v658 = t_98[1]
        local v659 = t_98[3]
        t_97.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v658),
            math.rad(v657 or 0),
            (math.rad(v659 or 0))
        )
        local New_15 = CFrame.new
        local v660 = t_98[4]
        New_15 = New_15(0, 0, 0)
        t_97.RightElbow = New_15 * CFrame.Angles(math.rad(v660), 0, 0)
        local v661 = t_98[6]
        local v662 = t_98[5]
        t_97.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v662),
            math.rad(v661 or 0),
            0
        )
    end

    t_70.StompDown = t_97
end
do
    local t_99 = {
        Root = CFrame.new(0, -0.2, 0) * CFrame.Angles(0.03490658503988659, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.06981317007977318, -0.2617993877991494, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.17453292519943295,
            0,
            -0.3490658503988659
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.3490658503988659, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.3490658503988659, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.5235987755982988, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.2617993877991494, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0)
    }
    local t_100 = { 150, 0, 10, 5, 0, 0 }

    if t_100 then
        local v682 = t_100[2]
        local v683 = t_100[1]
        local v684 = t_100[3]
        t_99.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v683),
            math.rad(v682 or 0),
            (math.rad(v684 or 0))
        )
        local New_16 = CFrame.new
        local v685 = t_100[4]
        New_16 = New_16(0, 0, 0)
        t_99.RightElbow = New_16 * CFrame.Angles(math.rad(v685), 0, 0)
        local v686 = t_100[6]
        local v687 = t_100[5]
        t_99.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v687),
            math.rad(v686 or 0),
            0
        )
    end

    t_70.EarthRise = t_99
end
do
    local t_101 = {
        Root = CFrame.new(0, -0.1, 0) * CFrame.Angles(-0.10471975511965978, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.10471975511965978, -0.17453292519943295, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.08726646259971647, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.08726646259971647,
            0,
            -0.17453292519943295
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.2617993877991494, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.3490658503988659, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3490658503988659, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.08726646259971647, 0, 0)
    }
    local t_102 = { 95, 0, 0, 10, 0, 0 }

    if t_102 then
        local v707 = t_102[2]
        local v708 = t_102[1]
        local v709 = t_102[3]
        t_101.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v708),
            math.rad(v707 or 0),
            (math.rad(v709 or 0))
        )
        local New_17 = CFrame.new
        local v710 = t_102[4]
        New_17 = New_17(0, 0, 0)
        t_101.RightElbow = New_17 * CFrame.Angles(math.rad(v710), 0, 0)
        local v711 = t_102[6]
        local v712 = t_102[5]
        t_101.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v712),
            math.rad(v711 or 0),
            0
        )
    end

    t_70.NeckReach = t_101
end
do
    local t_103 = {
        Root = CFrame.new(0, 0.05, 0) * CFrame.Angles(0.10471975511965978, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.10471975511965978, -0.17453292519943295, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.3141592653589793, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -0.20943951023931956),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0.10471975511965978),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -0.10471975511965978)
    }
    local t_104 = { 150, 0, 6, 12, 0, 0 }

    if t_104 then
        local v728 = t_104[2]
        local v729 = t_104[1]
        local v730 = t_104[3]
        t_103.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v729),
            math.rad(v728 or 0),
            (math.rad(v730 or 0))
        )
        local New_18 = CFrame.new
        local v731 = t_104[4]
        New_18 = New_18(0, 0, 0)
        t_103.RightElbow = New_18 * CFrame.Angles(math.rad(v731), 0, 0)
        local v732 = t_104[6]
        local v733 = t_104[5]
        t_103.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v733),
            math.rad(v732 or 0),
            0
        )
    end

    t_70.Choke = t_103
end
do
    local t_105 = {
        Root = CFrame.new(0, 0, 0) * CFrame.Angles(0.06981317007977318, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.06981317007977318, -0.24434609527920614, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.17453292519943295,
            0,
            -0.4363323129985824
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.6981317007977318, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0.10471975511965978),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -0.10471975511965978)
    }
    local t_106 = { 145, 0, 6, 35, 0, 0 }

    if t_106 then
        local v749 = t_106[2]
        local v750 = t_106[1]
        local v751 = t_106[3]
        t_105.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v750),
            math.rad(v749 or 0),
            (math.rad(v751 or 0))
        )
        local New_19 = CFrame.new
        local v752 = t_106[4]
        New_19 = New_19(0, 0, 0)
        t_105.RightElbow = New_19 * CFrame.Angles(math.rad(v752), 0, 0)
        local v753 = t_106[6]
        local v754 = t_106[5]
        t_105.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v754),
            math.rad(v753 or 0),
            0
        )
    end

    t_70.Crush = t_105
end
do
    local t_107 = {
        Root = CFrame.new(0, -0.2, 0) * CFrame.Angles(-0.13962634015954636, -0.4363323129985824, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.10471975511965978, -0.7853981633974483, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0.5235987755982988, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.17453292519943295,
            0,
            -0.6108652381980153
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.3490658503988659, 0.4363323129985824, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0.4363323129985824, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.2617993877991494, 0, 0)
    }
    local t_108 = { 70, 0, -60, 10, 0, 0 }

    if t_108 then
        local v774 = t_108[2]
        local v775 = t_108[1]
        local v776 = t_108[3]
        t_107.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v775),
            math.rad(v774 or 0),
            (math.rad(v776 or 0))
        )
        local New_20 = CFrame.new
        local v777 = t_108[4]
        New_20 = New_20(0, 0, 0)
        t_107.RightElbow = New_20 * CFrame.Angles(math.rad(v777), 0, 0)
        local v778 = t_108[6]
        local v779 = t_108[5]
        t_107.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v779),
            math.rad(v778 or 0),
            0
        )
    end

    t_70.Toss = t_107
end
do
    local t_109 = {
        Root = CFrame.new(0, -0.3, 0) * CFrame.Angles(-0.06981317007977318, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.06981317007977318, 0.3490658503988659, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.08726646259971647, -0.2617993877991494, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            1.2217304763960306,
            0,
            -0.17453292519943295
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.7453292519943295, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.4363323129985824, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.3490658503988659, 0, 0)
    }
    local t_110 = { 60, 0, 10, 110, 0, 0 }

    if t_110 then
        local v799 = t_110[2]
        local v800 = t_110[1]
        local v801 = t_110[3]
        t_109.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v800),
            math.rad(v799 or 0),
            (math.rad(v801 or 0))
        )
        local New_21 = CFrame.new
        local v802 = t_110[4]
        New_21 = New_21(0, 0, 0)
        t_109.RightElbow = New_21 * CFrame.Angles(math.rad(v802), 0, 0)
        local v803 = t_110[6]
        local v804 = t_110[5]
        t_109.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v804),
            math.rad(v803 or 0),
            0
        )
    end

    t_70.Guard = t_109
end
do
    local t_111 = {
        Root = CFrame.new(0, -0.5, 0.3) * CFrame.Angles(-0.03490658503988659, 0.6108652381980153, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.06981317007977318, 0.9599310885968813, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0, -1.0471975511965976, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            1.4835298641951802,
            0,
            -0.2617993877991494
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.7853981633974483, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.8726646259971648, 0, 0)
    }
    local t_112 = { -35, 0, 25, 120, 0, 0 }

    if t_112 then
        local v824 = t_112[2]
        local v825 = t_112[1]
        local v826 = t_112[3]
        t_111.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v825),
            math.rad(v824 or 0),
            (math.rad(v826 or 0))
        )
        local New_22 = CFrame.new
        local v827 = t_112[4]
        New_22 = New_22(0, 0, 0)
        t_111.RightElbow = New_22 * CFrame.Angles(math.rad(v827), 0, 0)
        local v828 = t_112[6]
        local v829 = t_112[5]
        t_111.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v829),
            math.rad(v828 or 0),
            0
        )
    end

    t_70.PunchWindup = t_111
end
do
    local t_113 = {
        Root = CFrame.new(0, -0.55, -0.7) * CFrame.Angles(
            -0.20943951023931956,
            -0.4363323129985824,
            0
        ),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.13962634015954636, -0.7853981633974483, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.08726646259971647, 0.6981317007977318, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.4363323129985824,
            0,
            -0.4363323129985824
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.7453292519943295, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.5235987755982988, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(1.0471975511965976, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.0471975511965976, 0, 0)
    }
    local t_114 = { 92, 0, 0, 0, 0, 0 }

    if t_114 then
        local v849 = t_114[2]
        local v850 = t_114[1]
        local v851 = t_114[3]
        t_113.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v850),
            math.rad(v849 or 0),
            (math.rad(v851 or 0))
        )
        local New_23 = CFrame.new
        local v852 = t_114[4]
        New_23 = New_23(0, 0, 0)
        t_113.RightElbow = New_23 * CFrame.Angles(math.rad(v852), 0, 0)
        local v853 = t_114[6]
        local v854 = t_114[5]
        t_113.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v854),
            math.rad(v853 or 0),
            0
        )
    end

    t_70.PunchOut = t_113
end
do
    local t_115 = {
        Root = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.17453292519943295,
            0,
            -0.4886921905584123
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0.17453292519943295),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -0.17453292519943295)
    }
    local t_116 = { 176, 0, 6, 0, 0, 0 }

    if t_116 then
        local v870 = t_116[2]
        local v871 = t_116[1]
        local v872 = t_116[3]
        t_115.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v871),
            math.rad(v870 or 0),
            (math.rad(v872 or 0))
        )
        local New_24 = CFrame.new
        local v873 = t_116[4]
        New_24 = New_24(0, 0, 0)
        t_115.RightElbow = New_24 * CFrame.Angles(math.rad(v873), 0, 0)
        local v874 = t_116[6]
        local v875 = t_116[5]
        t_115.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v875),
            math.rad(v874 or 0),
            0
        )
    end

    t_70.SkyPoint = t_115
end
do
    local t_117 = {
        Root = CFrame.new(0, 0.12, 0) * CFrame.Angles(0.15707963267948966, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(0.20943951023931956, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.6632251157578453, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.2617993877991494,
            0,
            -0.6981317007977318
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.2617993877991494, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0.20943951023931956),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, -0.20943951023931956)
    }
    local t_118 = { 180, 0, 8, 0, 0, 0 }

    if t_118 then
        local v891 = t_118[2]
        local v892 = t_118[1]
        local v893 = t_118[3]
        t_117.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v892),
            math.rad(v891 or 0),
            (math.rad(v893 or 0))
        )
        local New_25 = CFrame.new
        local v894 = t_118[4]
        New_25 = New_25(0, 0, 0)
        t_117.RightElbow = New_25 * CFrame.Angles(math.rad(v894), 0, 0)
        local v895 = t_118[6]
        local v896 = t_118[5]
        t_117.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v896),
            math.rad(v895 or 0),
            0
        )
    end

    t_70.SkyPointHigh = t_117
end
do
    local t_119 = {
        Root = CFrame.new(0, -0.3, 0) * CFrame.Angles(-0.20943951023931956, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.20943951023931956, 0, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(-0.08726646259971647, 0, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.5235987755982988,
            0,
            -0.4363323129985824
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.5235987755982988, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6981317007977318, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.2617993877991494, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0)
    }
    local t_120 = { 100, 0, 4, 0, 0, 0 }

    if t_120 then
        local v916 = t_120[2]
        local v917 = t_120[1]
        local v918 = t_120[3]
        t_119.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v917),
            math.rad(v916 or 0),
            (math.rad(v918 or 0))
        )
        local New_26 = CFrame.new
        local v919 = t_120[4]
        New_26 = New_26(0, 0, 0)
        t_119.RightElbow = New_26 * CFrame.Angles(math.rad(v919), 0, 0)
        local v920 = t_120[6]
        local v921 = t_120[5]
        t_119.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v921),
            math.rad(v920 or 0),
            0
        )
    end

    t_70.Verdict = t_119
end
do
    local t_121 = {
        Root = CFrame.new(0, -0.75, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.13962634015954636, 0.7853981633974483, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0, -0.6981317007977318, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.4363323129985824,
            0,
            -0.17453292519943295
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.2217304763960306, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.8726646259971648, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-1.3089969389957472, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0)
    }
    local t_122 = { 25, 45, -40, 80, 0, 0 }

    if t_122 then
        local v941 = t_122[2]
        local v942 = t_122[1]
        local v943 = t_122[3]
        t_121.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v942),
            math.rad(v941 or 0),
            (math.rad(v943 or 0))
        )
        local New_27 = CFrame.new
        local v944 = t_122[4]
        New_27 = New_27(0, 0, 0)
        t_121.RightElbow = New_27 * CFrame.Angles(math.rad(v944), 0, 0)
        local v945 = t_122[6]
        local v946 = t_122[5]
        t_121.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v946),
            math.rad(v945 or 0),
            0
        )
    end

    t_70.Iai = t_121
end
do
    local t_123 = {
        Root = CFrame.new(0, -0.65, -7.4) * CFrame.Angles(-0.2617993877991494, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.10471975511965978, -0.8726646259971648, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0, 0.6981317007977318, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            -0.3490658503988659,
            0,
            -0.5235987755982988
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(0.6981317007977318, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(1.0471975511965976, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.8726646259971648, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0)
    }
    local t_124 = { 40, 0, 95, 0, 0, 0 }

    if t_124 then
        local v966 = t_124[2]
        local v967 = t_124[1]
        local v968 = t_124[3]
        t_123.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v967),
            math.rad(v966 or 0),
            (math.rad(v968 or 0))
        )
        local New_28 = CFrame.new
        local v969 = t_124[4]
        New_28 = New_28(0, 0, 0)
        t_123.RightElbow = New_28 * CFrame.Angles(math.rad(v969), 0, 0)
        local v970 = t_124[6]
        local v971 = t_124[5]
        t_123.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v971),
            math.rad(v970 or 0),
            0
        )
    end

    t_70.DashCut = t_123
end
do
    local t_125 = {
        Root = CFrame.new(0, -0.2, 0) * CFrame.Angles(-0.06981317007977318, 0, 0),
        Waist = CFrame.new(0, 0, 0) * CFrame.Angles(-0.03490658503988659, 0.4363323129985824, 0),
        Neck = CFrame.new(0, 0, 0) * CFrame.Angles(0.08726646259971647, -0.3490658503988659, 0),
        LeftShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            0.4363323129985824,
            0,
            -0.17453292519943295
        ),
        LeftElbow = CFrame.new(0, 0, 0) * CFrame.Angles(1.2217304763960306, 0, 0),
        RightHip = CFrame.new(0, 0, 0) * CFrame.Angles(0.3490658503988659, 0, 0),
        RightKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, 0),
        LeftHip = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0),
        LeftKnee = CFrame.new(0, 0, 0) * CFrame.Angles(-0.17453292519943295, 0, 0)
    }
    local t_126 = { 25, 45, -40, 80, 0, 0 }

    if t_126 then
        local v991 = t_126[2]
        local v992 = t_126[1]
        local v993 = t_126[3]
        t_125.RightShoulder = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v992),
            math.rad(v991 or 0),
            (math.rad(v993 or 0))
        )
        local New_29 = CFrame.new
        local v994 = t_126[4]
        New_29 = New_29(0, 0, 0)
        t_125.RightElbow = New_29 * CFrame.Angles(math.rad(v994), 0, 0)
        local v995 = t_126[6]
        local v996 = t_126[5]
        t_125.RightWrist = CFrame.new(0, 0, 0) * CFrame.Angles(
            math.rad(v996),
            math.rad(v995 or 0),
            0
        )
    end

    t_70.Sheathe = t_125
end
t_70.DashLand = table.clone(t_70.DashCut)
t_70.DashLand.Root = CFrame.new(0, -0.65, 0) * CFrame.Angles(-0.2617993877991494, 0, 0)
local color_1 = Color3.fromRGB(150, 70, 255)
local v999 = FinisherVFX

if v999 then
    v999 = FinisherVFX:FindFirstChild("VoidBlade")
end

local v1001 = v999 and v999:GetAttribute("GripPoint") or Vector3.new(0, 0, 0)
local v1002 = v999 and v999:GetAttribute("TipPoint") or Vector3.new(0, 0, -4)
local Unit = (v1002 - v1001).Unit
local Unit_1 = (Vector3.new(0, 0, 1) - Unit * Unit.Z).Unit
local v1004 = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit_1, Unit_1:Cross(Unit), -Unit):Inverse()

local function GetVoidGrip(arg121) -- line: 1638
    -- upvalues:
    --  [1] v1004 (ref)
    --  [2] v1001 (copy)

    local v1005 = arg121:FindFirstChild("RightHand")
    local v1006 = v1005

    if v1006 then
        v1006 = v1005:FindFirstChild("RightGripAttachment")
    end

    v1005 = v1006 and v1006.Position or Vector3.new(0, -0.158, 0)

    return CFrame.new(v1005) * v1004 * CFrame.new(-v1001)
end

local function VoidImpale(arg122) -- line: 1646
    -- upvalues:
    --  [1] GetVoidGrip (copy)
    --  [2] ImpalerSword (copy)
    --  [3] t_15 (copy)
    --  [4] v1001 (copy)
    --  [5] v1002 (copy)

    if not arg122.VoidImpale then
        local v1008 = arg122.VoidGrip or GetVoidGrip(arg122.Attacker)
        arg122.VoidGrip = v1008
        v1008 = arg122.Stand * ImpalerSword(arg122.Motors, t_15.Thrust, arg122.VoidGrip)
        local v1011 = CFrame.new(v1008 * v1001:Lerp(v1002, 0.5)) * arg122.Front.Rotation * CFrame.Angles(
            0.17453292519943295,
            0,
            0
        )
        arg122.VoidImpale = v1011
        arg122.VoidRelative = v1008:ToObjectSpace(v1011)
        arg122.VoidPushed = v1008:ToObjectSpace(v1011 * CFrame.new(0, 0, 0.3))
    end

    return arg122.VoidImpale
end

local function VoidLiveSword(arg123) -- line: 1658
    -- upvalues:
    --  [1] ImpalerSword (copy)

    local t_127 = {}

    for key_19, val_18 in pairs(arg123.Motors) do
        t_127[key_19] = val_18.Transform
    end

    return arg123.Stand * ImpalerSword(arg123.Motors, t_127, arg123.VoidGrip)
end

local function VoidEmitOn(arg124, arg125) -- line: 1666
    -- upvalues:
    --  [1] FinisherVFX (copy)
    --  [2] Debris (copy)

    local v1013 = FinisherVFX

    if v1013 then
        v1013 = FinisherVFX:FindFirstChild("VoidDust")
    end

    if not v1013 or not arg124.Parent then
        return
    end

    for _, child_1 in ipairs(v1013:GetChildren()) do
        if child_1:IsA("ParticleEmitter") then
            local v1015 = child_1:Clone()
            v1015.Parent = arg124
            v1015:Emit(
                (math.max(1, (math.floor((child_1:GetAttribute("EmitCount") or 8) * arg125))))
            )
            Debris:AddItem(v1015, child_1.Lifetime.Max + 0.1)
        end
    end
end

local function VoidCorrupt(arg126, arg127, arg128) -- line: 1682
    -- upvalues:
    --  [1] TweenService (copy)
    --  [2] EasingStyle_Quad (copy)
    --  [3] EasingDirection_Out (copy)
    --  [4] Debris (copy)
    --  [5] color_1 (copy)
    --  [6] EasingDirection_In (copy)
    --  [7] VoidEmitOn (copy)

    local Highlight = Instance.new("Highlight")
    Highlight.Adornee = arg126.Target
    Highlight.FillColor = Color3.fromRGB(110, 30, 210)
    Highlight.OutlineColor = Color3.fromRGB(205, 160, 255)
    Highlight.FillTransparency = 1
    Highlight.OutlineTransparency = 1
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Parent = workspace.Ignored
    TweenService:Create(
        Highlight,
        TweenInfo.new(0.45, EasingStyle_Quad, EasingDirection_Out),
        { FillTransparency = 0.45, OutlineTransparency = 0.2 }
    ):Play()
    Debris:AddItem(Highlight, 1.6)
    arg126.VoidHighlight = Highlight
    local Torso = arg126.Torso
    local vec3_5

    for _, val_19 in ipairs({ -1, 1 }) do
        for index_10 = 1, 6 do
            local v1018 = index_10 / 6 * 3.141592653589793 * 2 + val_19 * 0.3
            local vec3_4 = Vector3.new(math.cos(v1018), math.sin(v1018) * 1.2, 0)
            local v1018 = index_10 % 3 * 0.25 + 0.55
            local vec3_5 = Vector3.new(0, 0.1, 0.56 * val_19)
            local v1022 = Torso.CFrame * CFrame.new(vec3_5)
            local v1023 = index_10 % 2 == 0 and color_1 or Color3.fromRGB(205, 160, 255)
            local Part_6 = Instance.new("Part")
            Part_6.Anchored = true
            Part_6.CanCollide = false
            Part_6.CanQuery = false
            Part_6.CanTouch = false
            Part_6.CastShadow = false
            Part_6.Material = Enum.Material.Neon
            Part_6.Color = v1023
            Part_6.Size = Vector3.new(0.07, 0.07, 0.05)
            Part_6.CFrame = v1022
            Part_6.Transparency = 0
            Part_6.Parent = workspace.Ignored
            local NumberValue = Instance.new("NumberValue")
            NumberValue.Changed:Connect(function(arg129) -- line: 1704
                -- upvalues:
                --  [1] Part_6 (copy)
                --  [2] arg128 (copy)
                --  [3] v1018 (copy)
                --  [4] vec3_5 (copy)
                --  [5] vec3_4 (copy)

                if not Part_6.Parent or not arg128[Part_6] then
                    return
                end

                local v1025 = v1018 * arg129
                local v1026 = vec3_5 + vec3_4.Unit * v1025 / 2
                local v1027 = Part_6
                local maximum_1 = math.max(v1025, 0.05)
                v1027.Size = Vector3.new(0.07, 0.07, maximum_1)
                arg128[Part_6][2] = CFrame.lookAt(v1026, v1026 + vec3_4)
            end)
            arg128[Part_6] = { Torso, CFrame.new(vec3_5) }
            TweenService:Create(
                NumberValue,
                TweenInfo.new(index_10 * 0.03 + 0.35, EasingStyle_Quad, EasingDirection_Out),
                { Value = 1 }
            ):Play()
            Debris:AddItem(NumberValue, 0.6)
            task.delay(0.95, function() -- line: 1716
                -- upvalues:
                --  [1] Part_6 (copy)
                --  [2] TweenService (ref)
                --  [3] EasingStyle_Quad (ref)
                --  [4] EasingDirection_In (ref)

                if Part_6.Parent then
                    TweenService:Create(
                        Part_6,
                        TweenInfo.new(0.3, EasingStyle_Quad, EasingDirection_In),
                        { Transparency = 1 }
                    ):Play()
                end
            end)
            Debris:AddItem(Part_6, 1.3)
        end
    end

    for _, child_2 in ipairs(arg126.Target:GetChildren()) do
        if child_2:IsA("BasePart") and child_2.Name ~= "HumanoidRootPart" then
            task.delay(math.min((child_2.Position - arg127).Magnitude * 0.06, 0.35), function() -- line: 1727
                -- upvalues:
                --  [1] VoidEmitOn (ref)
                --  [2] child_2 (copy)

                VoidEmitOn(child_2, 0.35)
            end)
        end
    end
end

local function VoidVanish(arg130, arg131) -- line: 1736
    -- upvalues:
    --  [1] VoidEmitOn (copy)
    --  [2] TweenService (copy)
    --  [3] EasingStyle_Quad (copy)
    --  [4] EasingDirection_In (copy)
    --  [5] Debris (copy)

    local v1033 = arg130.Target
    local t_130 = {}

    for _, descendant in ipairs(v1033:GetDescendants()) do
        if if not descendant:IsA("BasePart") then descendant:IsA("Decal") else descendant.Name ~= "HumanoidRootPart" or descendant:IsA(
            "Decal"
        ) then
            table.insert(t_130, descendant)
        end
    end

    for _, val_20 in ipairs(t_130) do
        local v1035 = val_20:IsA("Decal") and val_20.Parent or val_20
        local v1036 = v1035:IsA("BasePart") and (v1035.Position - arg131).Magnitude or 0
        task.delay(math.min(v1036 * 0.08, 0.45), function() -- line: 1747
            -- upvalues:
            --  [1] val_20 (copy)
            --  [2] VoidEmitOn (ref)
            --  [3] TweenService (ref)
            --  [4] EasingStyle_Quad (ref)
            --  [5] EasingDirection_In (ref)
            --  [6] Debris (ref)

            if not val_20.Parent then
                return
            end

            if val_20:IsA("BasePart") then
                VoidEmitOn(val_20, (math.clamp(val_20.Size.Magnitude / 2, 0.4, 1.4)))
            end

            local NumberValue_1 = Instance.new("NumberValue")
            NumberValue_1.Changed:Connect(function(arg132) -- line: 1755
                -- upvalues:
                --  [1] val_20 (ref)

                if val_20.Parent then
                    val_20.LocalTransparencyModifier = arg132
                end
            end)
            TweenService:Create(
                NumberValue_1,
                TweenInfo.new(0.22, EasingStyle_Quad, EasingDirection_In),
                { Value = 1 }
            ):Play()
            Debris:AddItem(NumberValue_1, 0.3)
        end)
    end

    if arg130.VoidHighlight and arg130.VoidHighlight.Parent then
        TweenService:Create(
            arg130.VoidHighlight,
            TweenInfo.new(0.5, EasingStyle_Quad, EasingDirection_In),
            { FillTransparency = 1, OutlineTransparency = 1 }
        ):Play()
    end

    local BodyEffects_1 = v1033:FindFirstChild("BodyEffects")
    v1033 = BodyEffects_1

    if v1033 then
        v1033 = BodyEffects_1:FindFirstChild("Dead")
    end

    if v1033 then
        local ChangedConnection = nil
        ChangedConnection = v1033.Changed:Connect(function(arg133) -- line: 1772
            -- upvalues:
            --  [1] ChangedConnection (ref)
            --  [2] t_130 (copy)

            if arg133 == false then
                ChangedConnection:Disconnect()

                for _, val_21 in ipairs(t_130) do
                    if val_21.Parent then
                        val_21.LocalTransparencyModifier = 0
                    end
                end
            end
        end)
    end
end

local t_131 = {
    Draw = ImpalerPose(
        {
            Root = ImpalerJoint(-2, 0, 0, -0.1),
            Waist = ImpalerJoint(0, -10, 0),
            Neck = ImpalerJoint(-5, 10, 0),
            LeftShoulder = ImpalerJoint(10, 0, -10),
            LeftElbow = ImpalerJoint(15),
            RightHip = ImpalerJoint(10),
            RightKnee = ImpalerJoint(-15),
            LeftHip = ImpalerJoint(5),
            LeftKnee = ImpalerJoint(-10)
        },
        { 15, 0, 20, 15, 0, 0 }
    ),
    Raise = ImpalerPose(
        {
            Root = ImpalerJoint(4),
            Waist = ImpalerJoint(6, 10, 0),
            Neck = ImpalerJoint(12, -5, 0),
            LeftShoulder = ImpalerJoint(85, 0, -5),
            LeftElbow = ImpalerJoint(10),
            RightHip = ImpalerJoint(5),
            RightKnee = ImpalerJoint(-10),
            LeftHip = ImpalerJoint(15),
            LeftKnee = ImpalerJoint(-20)
        },
        { 118, 0, 12, 12, -10, 0 }
    ),
    Pull = ImpalerPose(
        {
            Root = ImpalerJoint(8, 0, 0, 0.05),
            Waist = ImpalerJoint(8, 15, 0),
            Neck = ImpalerJoint(16, -10, 0),
            LeftShoulder = ImpalerJoint(135, 0, -20),
            LeftElbow = ImpalerJoint(75),
            RightHip = ImpalerJoint(5),
            RightKnee = ImpalerJoint(-12),
            LeftHip = ImpalerJoint(18),
            LeftKnee = ImpalerJoint(-25)
        },
        { 126, 0, 14, 18, -10, 0 }
    )
}
t_131.PullHigh = table.clone(t_131.Pull)
t_131.PullHigh.Root = ImpalerJoint(10, 0, 0, 0.08)
t_131.PullHigh.LeftShoulder = ImpalerJoint(150, 0, -15)
t_131.PullHigh.LeftElbow = ImpalerJoint(95)
local t_138 = { Reach = nil, Lift = nil, Clench = nil, Crush = nil }
Unit = {
    Root = ImpalerJoint(-4, 5, 0, -0.1),
    Waist = ImpalerJoint(0, 5, 0),
    Neck = ImpalerJoint(-5, -20, 0),
    LeftShoulder = ImpalerJoint(15, 0, -12),
    LeftElbow = ImpalerJoint(30),
    RightHip = ImpalerJoint(-10),
    RightKnee = ImpalerJoint(-10),
    LeftHip = ImpalerJoint(25),
    LeftKnee = ImpalerJoint(-35)
}
Unit_1 = { 90, 0, 5, 10, 0, 0 }
t_138.Reach = ImpalerPose(Unit, Unit_1)
Unit = {
    Root = nil,
    Waist = nil,
    Neck = nil,
    LeftShoulder = nil,
    LeftElbow = nil,
    RightHip = nil,
    RightKnee = nil,
    LeftHip = nil,
    LeftKnee = nil
}
Unit_1 = ImpalerJoint(2, 5, 0, 0.05)
Unit.Root = Unit_1
Unit_1 = ImpalerJoint(4, 5, 0)
Unit.Waist = Unit_1
Unit_1 = ImpalerJoint(12, -20, 0)
Unit.Neck = Unit_1
Unit_1 = ImpalerJoint(20, 0, -18)
Unit.LeftShoulder = Unit_1
Unit_1 = ImpalerJoint(35)
Unit.LeftElbow = Unit_1
Unit_1 = ImpalerJoint(-8)
Unit.RightHip = Unit_1
Unit_1 = ImpalerJoint(-8)
Unit.RightKnee = Unit_1
Unit_1 = ImpalerJoint(20)
Unit.LeftHip = Unit_1
Unit_1 = ImpalerJoint(-30)
Unit.LeftKnee = Unit_1
Unit_1 = { 122, 0, 5, 15, -15, 0 }
t_138.Lift = ImpalerPose(Unit, Unit_1)
Unit = {
    Root = nil,
    Waist = nil,
    Neck = nil,
    LeftShoulder = nil,
    LeftElbow = nil,
    RightHip = nil,
    RightKnee = nil,
    LeftHip = nil,
    LeftKnee = nil
}
Unit_1 = ImpalerJoint(-6, 8, 0, -0.25)
Unit.Root = Unit_1
Unit_1 = ImpalerJoint(4, 10, 0)
Unit.Waist = Unit_1
Unit_1 = ImpalerJoint(8, -25, 0)
Unit.Neck = Unit_1
Unit_1 = ImpalerJoint(30, 0, -30)
Unit.LeftShoulder = Unit_1
Unit_1 = ImpalerJoint(70)
Unit.LeftElbow = Unit_1
Unit_1 = ImpalerJoint(10)
Unit.RightHip = Unit_1
Unit_1 = ImpalerJoint(-25)
Unit.RightKnee = Unit_1
Unit_1 = ImpalerJoint(30)
Unit.LeftHip = Unit_1
Unit_1 = ImpalerJoint(-45)
Unit.LeftKnee = Unit_1
Unit_1 = { 108, 0, 10, 45, -40, 0 }
t_138.Clench = ImpalerPose(Unit, Unit_1)
Unit = {
    Root = nil,
    Waist = nil,
    Neck = nil,
    LeftShoulder = nil,
    LeftElbow = nil,
    RightHip = nil,
    RightKnee = nil,
    LeftHip = nil,
    LeftKnee = nil
}
Unit_1 = ImpalerJoint(-12, 10, 0, -0.45)
Unit.Root = Unit_1
Unit_1 = ImpalerJoint(-12, 12, 0)
Unit.Waist = Unit_1
Unit_1 = ImpalerJoint(-15, -25, 0)
Unit.Neck = Unit_1
Unit_1 = ImpalerJoint(-15, 0, -35)
Unit.LeftShoulder = Unit_1
Unit_1 = ImpalerJoint(40)
Unit.LeftElbow = Unit_1
Unit_1 = ImpalerJoint(25)
Unit.RightHip = Unit_1
Unit_1 = ImpalerJoint(-45)
Unit.RightKnee = Unit_1
Unit_1 = ImpalerJoint(40)
Unit.LeftHip = Unit_1
Unit_1 = ImpalerJoint(-60)
Unit.LeftKnee = Unit_1
Unit_1 = { 62, 0, 15, 80, -50, 0 }
t_138.Crush = ImpalerPose(Unit, Unit_1)
local t_147 = { Summon = nil, Raise = nil, Grip = nil, Rip = nil }
Unit = ImpalerPose(
    {
        Root = ImpalerJoint(-10, 0, 0, -0.35),
        Waist = ImpalerJoint(-12),
        Neck = ImpalerJoint(-8),
        LeftShoulder = ImpalerJoint(-15, 0, -35),
        LeftElbow = ImpalerJoint(20),
        RightHip = ImpalerJoint(25),
        RightKnee = ImpalerJoint(-45),
        LeftHip = ImpalerJoint(30),
        LeftKnee = ImpalerJoint(-50)
    },
    { 35, 0, 35, 15, 0, 0 }
)
t_147.Summon = Unit
Unit = {
    Root = nil,
    Waist = nil,
    Neck = nil,
    LeftShoulder = nil,
    LeftElbow = nil,
    RightHip = nil,
    RightKnee = nil,
    LeftHip = nil,
    LeftKnee = nil
}
Unit_1 = ImpalerJoint(4, 0, 0, 0.05)
Unit.Root = Unit_1
Unit_1 = ImpalerJoint(8)
Unit.Waist = Unit_1
Unit_1 = ImpalerJoint(25)
Unit.Neck = Unit_1
Unit_1 = ImpalerJoint(165, 0, -20)
Unit.LeftShoulder = Unit_1
Unit_1 = ImpalerJoint(15)
Unit.LeftElbow = Unit_1
Unit_1 = ImpalerJoint(5)
Unit.RightHip = Unit_1
Unit_1 = ImpalerJoint(-8)
Unit.RightKnee = Unit_1
Unit_1 = ImpalerJoint(5)
Unit.LeftHip = Unit_1
Unit_1 = ImpalerJoint(-8)
Unit.LeftKnee = Unit_1
Unit_1 = ImpalerPose(Unit, { 165, 0, 20, 15, 0, 0 })
t_147.Raise = Unit_1
Unit = {
    Root = nil,
    Waist = nil,
    Neck = nil,
    LeftShoulder = nil,
    LeftElbow = nil,
    RightHip = nil,
    RightKnee = nil,
    LeftHip = nil,
    LeftKnee = nil
}
Unit_1 = ImpalerJoint(-4, 0, 0, -0.25)
Unit.Root = Unit_1
Unit_1 = ImpalerJoint(2)
Unit.Waist = Unit_1
Unit_1 = ImpalerJoint(18)
Unit.Neck = Unit_1
Unit_1 = ImpalerJoint(140, 0, -60)
Unit.LeftShoulder = Unit_1
Unit_1 = ImpalerJoint(50)
Unit.LeftElbow = Unit_1
Unit_1 = ImpalerJoint(18)
Unit.RightHip = Unit_1
Unit_1 = ImpalerJoint(-30)
Unit.RightKnee = Unit_1
Unit_1 = ImpalerJoint(18)
Unit.LeftHip = Unit_1
Unit_1 = ImpalerJoint(-30)
Unit.LeftKnee = Unit_1
Unit_1 = ImpalerPose(Unit, { 140, 0, 60, 50, 0, 0 })
t_147.Grip = Unit_1
Unit = {
    Root = nil,
    Waist = nil,
    Neck = nil,
    LeftShoulder = nil,
    LeftElbow = nil,
    RightHip = nil,
    RightKnee = nil,
    LeftHip = nil,
    LeftKnee = nil
}
Unit_1 = ImpalerJoint(-14, 0, 0, -0.6)
Unit.Root = Unit_1
Unit_1 = ImpalerJoint(-18)
Unit.Waist = Unit_1
Unit_1 = ImpalerJoint(-12)
Unit.Neck = Unit_1
Unit_1 = ImpalerJoint(35, 0, -70)
Unit.LeftShoulder = Unit_1
Unit_1 = ImpalerJoint(80)
Unit.LeftElbow = Unit_1
Unit_1 = ImpalerJoint(35)
Unit.RightHip = Unit_1
Unit_1 = ImpalerJoint(-60)
Unit.RightKnee = Unit_1
Unit_1 = ImpalerJoint(35)
Unit.LeftHip = Unit_1
Unit_1 = ImpalerJoint(-60)
Unit.LeftKnee = Unit_1
local v1090 = ImpalerPose(Unit, { 35, 0, 70, 80, 0, 0 })
t_147.Rip = v1090
v1090 = FinisherVFX

if v1090 then
    v1090 = FinisherVFX:FindFirstChild("ChainLink")
end

local v1101 = v1090 and v1090:GetAttribute("Pitch") or 0.5
local New_31 = CFrame.new(0, -1000, 0)
local color_2 = Color3.fromRGB(95, 55, 150)

local function FinisherFolder(arg134, arg135) -- line: 1928
    -- upvalues:
    --  [1] Debris (copy)

    local Folder = Instance.new("Folder")
    Folder.Name = arg135
    Folder.Parent = workspace.Ignored
    Debris:AddItem(Folder, 10)
    arg134.Cleanups = arg134.Cleanups or {}
    table.insert(arg134.Cleanups, function() -- line: 1934
        -- upvalues:
        --  [1] Folder (copy)

        Folder:Destroy()
    end)

    return Folder
end

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.RespectCanCollide = true

local function FinisherFloor(arg136) -- line: 1944
    -- upvalues:
    --  [1] raycastParams (copy)

    raycastParams.FilterDescendantsInstances = { workspace.Players, workspace.Ignored }
    local raycastResult_1 = workspace:Raycast(
        arg136 + Vector3.new(0, 3, 0),
        Vector3.new(0, -7, 0),
        raycastParams
    )

    return raycastResult_1 and raycastResult_1.Normal.Y > 0.6 and raycastResult_1.Position or nil
end

local function FinisherGround(arg137, arg138, arg139) -- line: 1951
    -- upvalues:
    --  [1] FinisherFloor (copy)

    local v1105 = arg137.GroundAt(arg138, arg139)
    local v1106 = FinisherFloor(v1105.Position)

    if v1106 and v1106.Y + 0.55 > v1105.Y then
        v1105 += Vector3.new(0, v1106.Y + 0.55 - v1105.Y, 0)
    end

    return v1105
end

local _ = function(arg140, arg141, arg142) --[[ FinisherPiece ]] -- line: 1960
    -- upvalues:
    --  [1] New_31 (copy)

    local v1107 = arg140:Clone()
    v1107.Anchored = true
    v1107.CanCollide = false
    v1107.CanQuery = false
    v1107.CanTouch = false

    if arg142 then
        v1107.Size = arg142
    end

    v1107.CFrame = New_31
    v1107.Parent = arg141

    return v1107
end

_ = function(arg143, arg144, arg145, arg146) --[[ FinisherBall ]] -- line: 1974
    -- upvalues:
    --  [1] New_31 (copy)

    local Part_7 = Instance.new("Part")
    Part_7.Shape = Enum.PartType.Ball
    Part_7.Material = arg144
    Part_7.Color = arg145
    Part_7.Transparency = arg146
    Part_7.CastShadow = false
    local v1108 = Part_7:Clone()
    v1108.Anchored = true
    v1108.CanCollide = false
    v1108.CanQuery = false
    v1108.CanTouch = false
    v1108.Size = Vector3.new(0.1, 0.1, 0.1)
    v1108.CFrame = New_31
    v1108.Parent = arg143

    return v1108
end

local function FinisherVictimParts(arg147) -- line: 1984
    if not arg147.VictimParts then
        arg147.VictimParts = {}

        for _, val_22 in ipairs(arg147.Target:GetDescendants()) do
            if if not val_22:IsA("BasePart") then val_22:IsA("Decal") else val_22.Name ~= "HumanoidRootPart" or val_22:IsA(
                "Decal"
            ) then
                table.insert(arg147.VictimParts, val_22)
            end
        end
    end

    return arg147.VictimParts
end

local function FinisherVeil(arg148, arg149) -- line: 1997
    -- upvalues:
    --  [1] FinisherVeil (copy)
    --  [2] FinisherVictimParts (copy)

    if arg148.Consumed then
        return
    end

    if not arg148.Veiled then
        arg148.Veiled = true
        table.insert(arg148.Cleanups, function() -- line: 2003
            -- upvalues:
            --  [1] arg148 (copy)
            --  [2] FinisherVeil (ref)

            if not arg148.Consumed then
                FinisherVeil(arg148, 0)
            end
        end)
    end

    if math.abs(arg149 - (arg148.VeilAmount or 0)) < 0.02 and arg149 ~= 0 then
        return
    end

    for _, val_23 in ipairs((FinisherVictimParts(arg148))) do
        if val_23.Parent then
            val_23.LocalTransparencyModifier = arg149
        end
    end

    arg148.VeilAmount = arg149
end

local function FinisherConsume(arg150, arg151) -- line: 2021
    -- upvalues:
    --  [1] FinisherVictimParts (copy)
    --  [2] TweenService (copy)
    --  [3] EasingStyle_Quad (copy)
    --  [4] EasingDirection_In (copy)
    --  [5] Debris (copy)

    local BodyEffects_2 = arg150.Target:FindFirstChild("BodyEffects")
    local v1111 = BodyEffects_2

    if v1111 then
        v1111 = BodyEffects_2:FindFirstChild("Dead")
    end

    if not v1111 or not v1111.Value then
        return false
    end

    arg150.Consumed = true
    local v1112 = FinisherVictimParts(arg150)
    local NumberValue_2 = Instance.new("NumberValue")
    NumberValue_2.Value = arg150.VeilAmount or 0
    NumberValue_2.Changed:Connect(function(arg152) -- line: 2031
        -- upvalues:
        --  [1] v1112 (copy)

        for _, val_24 in ipairs(v1112) do
            if val_24.Parent then
                val_24.LocalTransparencyModifier = arg152
            end
        end
    end)
    local v1113 = TweenService
    local tweenInfo_13 = TweenInfo.new(arg151, EasingStyle_Quad, EasingDirection_In)
    v1113:Create(NumberValue_2, tweenInfo_13, { Value = 1 }):Play()
    Debris:AddItem(NumberValue_2, arg151 + 0.1)
    local ChangedConnection_1 = nil
    ChangedConnection_1 = v1111.Changed:Connect(function(arg153) -- line: 2041
        -- upvalues:
        --  [1] ChangedConnection_1 (ref)
        --  [2] NumberValue_2 (copy)
        --  [3] v1112 (copy)

        if arg153 == false then
            ChangedConnection_1:Disconnect()
            NumberValue_2:Destroy()

            for _, val_25 in ipairs(v1112) do
                if val_25.Parent then
                    val_25.LocalTransparencyModifier = 0
                end
            end
        end
    end)

    return true
end

local function ChainNew(arg154, arg155) -- line: 2055
    -- upvalues:
    --  [1] v1090 (copy)
    --  [2] New_31 (copy)

    local t_157 = {}

    for index_11 = 1, arg155 do
        local v1116 = v1090:Clone()
        v1116.Anchored = true
        v1116.CanCollide = false
        v1116.CanQuery = false
        v1116.CanTouch = false
        v1116.CFrame = New_31
        v1116.Parent = arg154
        t_157[index_11] = v1116
    end

    return t_157
end

local function ChainLook(arg156, arg157, arg158) -- line: 2063
    local v1117 = arg157.Magnitude > 0.001 and arg157.Unit or Vector3.new(0, 1, 0)
    local v1118 = if math.abs(v1117.Y) > 0.97 then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0)

    return CFrame.lookAt(arg156, arg156 + v1117, v1118) * CFrame.Angles(
        0,
        0,
        arg158 % 2 * 3.141592653589793 / 2
    )
end

local function ChainPose(
    arg159,
    arg160,
    arg161,
    arg162,
    arg163,
    arg164,
    arg165,
    arg166
) -- line: 2070
    -- upvalues:
    --  [1] v1101 (copy)
    --  [2] ChainLook (copy)
    --  [3] New_31 (copy)

    local v1120 = (arg160 + arg161) / 2 - Vector3.new(0, arg162, 0) + arg163
    local v1121 = (arg161 - arg160).Magnitude + arg162 * 0.6
    local v1125

    for key_30, val_26 in ipairs(arg159) do
        local v1122 = v1121 - (key_30 - 1) * v1101

        if v1122 >= 0 and v1121 > 0.05 then
            local v1123 = v1122 / v1121
            local v1124 = 1 - v1123
            v1125 = ChainLook(
                arg160 * (v1124 * v1124) + v1120 * (2 * v1124 * v1123) + arg161 * (v1123 * v1123),
                (v1120 - arg160) * (2 * v1124) + (arg161 - v1120) * (2 * v1123),
                key_30
            )
        else
            v1125 = if arg164 and v1122 > -1.2 then ChainLook(
                arg160 + Vector3.new(0, v1122, 0),
                Vector3.new(0, 1, 0),
                key_30
            ) else New_31
        end

        table.insert(arg165, val_26)
        table.insert(arg166, v1125)
    end
end

local function GravitySetup(arg167) -- line: 2092
    -- upvalues:
    --  [1] FinisherFolder (copy)
    --  [2] FinisherFloor (copy)
    --  [3] FinisherVFX (copy)
    --  [4] New_31 (copy)

    if arg167.Gravity then
        return arg167.Gravity
    end

    local v1128 = CFrame.new(arg167.Front.Position + Vector3.new(0, 3.2, 0)) * arg167.Front.Rotation * CFrame.Angles(
        -0.20943951023931956,
        0,
        0
    )
    local t_158 = {
        Hover = v1128,
        Center = v1128.Position + Vector3.new(0, 0.45, 0),
        Rocks = {},
        Sizes = {}
    }
    arg167.Gravity = t_158
    t_158.Folder = FinisherFolder(arg167, "GravityCollapse")
    local v1129 = arg167.GroundAt(v1128.Position, nil)
    local v1130 = FinisherFloor(v1129.Position)

    if v1130 and v1130.Y + 0.55 > v1129.Y then
        v1129 += Vector3.new(0, v1130.Y + 0.55 - v1129.Y, 0)
    end

    t_158.Ground = v1129
    local v1131 = t_158.Ground.Position - Vector3.new(0, 0.55, 0)
    local v1132 = FinisherVFX

    if v1132 then
        v1132 = FinisherVFX:FindFirstChild("GravityRock")
    end

    local v1133 = FinisherVFX

    if v1133 then
        v1133 = FinisherVFX:FindFirstChild("GravityBoulder")
    end

    local t_159 = { v1132, v1133 }
    v1132 = if not _G.Reduce_Lag then 11 else 7

    for index_12 = 1, v1132 do
        local v1134 = t_159[index_12 % 2 + 1]
        local v1136 = index_12 / v1132 * 3.141592653589793 * 2 + math.random() * 0.4
        local v1137 = 2.4 + math.random() * 2.6
        local v1139 = v1131 + Vector3.new(math.cos(v1136) * v1137, 0, math.sin(v1136) * v1137)
        local v1141 = if ((v1139 - arg167.Stand.Position) * Vector3.new(1, 0, 1)).Magnitude > 3 then FinisherFloor(
            v1139
        ) else false

        if v1134 and v1141 then
            local v1143 = 1 + math.random() * (if index_12 % 3 ~= 0 then 0.6 else 1.2)
            local v1144 = v1134.Size * v1143
            local Folder_1 = t_158.Folder
            local v1145 = v1134:Clone()
            v1145.Anchored = true
            v1145.CanCollide = false
            v1145.CanQuery = false
            v1145.CanTouch = false

            if v1144 then
                v1145.Size = v1144
            end

            v1145.CFrame = New_31
            v1145.Parent = Folder_1
            local t_160 = {
                Part = v1145,
                Size = v1145.Size,
                Angle = v1136,
                Radius = v1137,
                Base = v1141.Y - v1143 * 0.3,
                Height = 3 + math.random() * 2.5,
                Start = 0.3 + math.random() * 0.35,
                Spin = nil,
                Tilt = nil
            }
            local Rocks = t_158.Rocks
            local v1146 = math.random() - 0.5
            t_160.Spin = Vector3.new(v1146, math.random() - 0.5, math.random() - 0.5) * 2.4
            t_160.Tilt = CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6)
            table.insert(Rocks, t_160)
        end
    end

    local Folder_2 = t_158.Folder
    local Material_ForceField = Enum.Material.ForceField
    local color_3 = Color3.fromRGB(90, 60, 140)
    v1132 = Instance.new("Part")
    v1132.Shape = Enum.PartType.Ball
    v1132.Material = Material_ForceField
    v1132.Color = color_3
    v1132.Transparency = 0
    v1132.CastShadow = false
    local v1150 = v1132:Clone()
    v1150.Anchored = true
    v1150.CanCollide = false
    v1150.CanQuery = false
    v1150.CanTouch = false
    v1150.Size = Vector3.new(0.1, 0.1, 0.1)
    v1150.CFrame = New_31
    v1150.Parent = Folder_2
    t_158.Lens = v1150
    local Folder_3 = t_158.Folder
    local Material_ForceField_1 = Enum.Material.ForceField
    local color_4 = Color3.fromRGB(175, 115, 255)
    local Part_8 = Instance.new("Part")
    Part_8.Shape = Enum.PartType.Ball
    Part_8.Material = Material_ForceField_1
    Part_8.Color = color_4
    Part_8.Transparency = 0
    Part_8.CastShadow = false
    local v1151 = Part_8:Clone()
    v1151.Anchored = true
    v1151.CanCollide = false
    v1151.CanQuery = false
    v1151.CanTouch = false
    v1151.Size = Vector3.new(0.1, 0.1, 0.1)
    v1151.CFrame = New_31
    v1151.Parent = Folder_3
    t_158.Shell = v1151
    local Folder_4 = t_158.Folder
    local Material_SmoothPlastic = Enum.Material.SmoothPlastic
    local color_5 = Color3.fromRGB(6, 4, 9)
    local Part_9 = Instance.new("Part")
    Part_9.Shape = Enum.PartType.Ball
    Part_9.Material = Material_SmoothPlastic
    Part_9.Color = color_5
    Part_9.Transparency = 0
    Part_9.CastShadow = false
    local v1152 = Part_9:Clone()
    v1152.Anchored = true
    v1152.CanCollide = false
    v1152.CanQuery = false
    v1152.CanTouch = false
    v1152.Size = Vector3.new(0.1, 0.1, 0.1)
    v1152.CFrame = New_31
    v1152.Parent = Folder_4
    t_158.Core = v1152

    return t_158
end

local t_161 = {
    {
        Part = "Head",
        Group = "Head",
        Offset = Vector3.new(0, 0.6, 0),
        Rest = Vector3.new(0, 2.3, 0),
        Anchor = Vector3.new(0, 7, -0.6),
        Start = 1,
        Sky = true
    },
    {
        Part = "LeftHand",
        Group = "LeftArm",
        Offset = Vector3.new(0, 0, 0),
        Rest = Vector3.new(-2.4, 0.9, 0),
        Anchor = Vector3.new(-6.5, 5, 0),
        Start = 1.07,
        Sky = true,
        Pull = Vector3.new(-2.4, 1.1, 0)
    },
    {
        Part = "RightHand",
        Group = "RightArm",
        Offset = Vector3.new(0, 0, 0),
        Rest = Vector3.new(2.4, 0.9, 0),
        Anchor = Vector3.new(6.5, 5, 0),
        Start = 1.12,
        Sky = true,
        Pull = Vector3.new(2.4, 1.1, 0)
    },
    {
        Part = "LeftFoot",
        Group = "LeftLeg",
        Offset = Vector3.new(0, 0, 0),
        Rest = Vector3.new(-1, -3.3, 0),
        Anchor = Vector3.new(-3.8, -7.2, 0.4),
        Start = 1.18,
        Pull = Vector3.new(-1.1, -2.9, 0)
    },
    {
        Part = "RightFoot",
        Group = "RightLeg",
        Offset = Vector3.new(0, 0, 0),
        Rest = Vector3.new(1, -3.3, 0),
        Anchor = Vector3.new(3.8, -7.2, 0.4),
        Start = 1.24,
        Pull = Vector3.new(1.1, -2.9, 0)
    }
}

local function ChainSetup(arg168) -- line: 2152
    -- upvalues:
    --  [1] FinisherFloor (copy)
    --  [2] FinisherFolder (copy)
    --  [3] v1090 (copy)
    --  [4] t_161 (copy)
    --  [5] ChainNew (copy)
    --  [6] v1101 (copy)

    if arg168.Chains then
        return arg168.Chains
    end

    local v1153 = CFrame.new(arg168.Front.Position + Vector3.new(0, 7.2, 0)) * arg168.Front.Rotation
    local t_162 = { Sky = v1153, Ground = nil, Chains = nil, Pieces = nil }
    local v1154 = arg168.GroundAt(v1153.Position, nil)
    local v1155 = FinisherFloor(v1154.Position)

    if v1155 and v1155.Y + 0.55 > v1154.Y then
        v1154 += Vector3.new(0, v1155.Y + 0.55 - v1154.Y, 0)
    end

    t_162.Ground = v1154
    t_162.Chains = {}
    t_162.Pieces = {}
    arg168.Chains = t_162
    t_162.Folder = FinisherFolder(arg168, "ChainReaction")

    if not v1090 then
        return t_162
    end

    local v1156 = if not _G.Reduce_Lag then 1 else 0.8
    Vector3.new(0, v1155.Y + 0.55 - v1154.Y, 0)

    for _, val_27 in ipairs(t_161) do
        local v1159 = v1153:PointToWorldSpace(val_27.Anchor * (val_27.Sky and v1156 or 1))

        if not val_27.Sky then
            v1159 = FinisherFloor((Vector3.new(v1159.X, t_162.Ground.Y, v1159.Z))) or Vector3.new(
                v1159.X,
                t_162.Ground.Y - 0.55,
                v1159.Z
            )
        end

        local t_163 = { Limb = val_27, Anchor = v1159, Links = nil }
        local Chains = t_162.Chains
        t_163.Links = ChainNew(
            t_162.Folder,
            math.ceil((v1159 - v1153:PointToWorldSpace(val_27.Rest)).Magnitude / v1101) + 1
        )
        table.insert(Chains, t_163)
    end

    return t_162
end

local t_164 = {
    Head = "Head",
    LeftUpperArm = "LeftArm",
    LeftLowerArm = "LeftArm",
    LeftHand = "LeftArm",
    RightUpperArm = "RightArm",
    RightLowerArm = "RightArm",
    RightHand = "RightArm",
    LeftUpperLeg = "LeftLeg",
    LeftLowerLeg = "LeftLeg",
    LeftFoot = "LeftLeg",
    RightUpperLeg = "RightLeg",
    RightLowerLeg = "RightLeg",
    RightFoot = "RightLeg"
}
local t_165 = {
    Head = "Head",
    LeftArm = "LeftUpperArm",
    RightArm = "RightUpperArm",
    LeftLeg = "LeftUpperLeg",
    RightLeg = "RightUpperLeg",
    Torso = "UpperTorso"
}

local function ChainDismember(arg169, arg170) -- line: 2176
    -- upvalues:
    --  [1] t_164 (copy)
    --  [2] t_165 (copy)
    --  [3] ImpalerBloodBurst (copy)

    local v1163 = arg169.Target

    if not v1163.Parent then
        return
    end

    local Archivable = v1163.Archivable
    v1163.Archivable = true
    local v1164 = v1163:Clone()
    v1163.Archivable = Archivable

    if not v1164 then
        return
    end

    local t_166 = {}

    for _, val_28 in ipairs(v1164:GetChildren()) do
        v1163 = val_28:IsA("Accoutrement")

        if v1163 then
            v1163 = val_28:FindFirstChild("Handle")
        end

        local v1166 = v1163

        if v1166 then
            v1166 = v1163:FindFirstChildWhichIsA("JointInstance")
        end

        local v1167 = v1166 and (if v1166.Part0 ~= v1163 then v1166.Part0 else v1166.Part1 or v1166.Part0)

        if v1163 and v1167 then
            t_166[v1163] = t_164[v1167.Name] or "Torso"
        end
    end

    for _, val_29 in ipairs(v1164:GetDescendants()) do
        if
            val_29:IsA("LuaSourceContainer")
            or val_29:IsA("Sound")
            or val_29:IsA("JointInstance")
            or val_29:IsA("Constraint")
            or val_29:IsA("BillboardGui")
            or val_29:IsA("ParticleEmitter")
            or val_29:IsA("Highlight")
            or val_29:IsA("ForceField")
            or val_29:IsA("Folder") and val_29.Name == "BodyEffects"
        then
            val_29:Destroy()
        end
    end

    local Humanoid_2 = v1164:FindFirstChildOfClass("Humanoid")

    if Humanoid_2 then
        Humanoid_2.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid_2.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    end

    for key_34, val_30 in pairs(t_165) do
        local v1169 = v1164:FindFirstChild(val_30)

        if v1169 then
            local t_167 = {
                Frame = v1169.CFrame,
                Parts = {},
                Offsets = {},
                Base = {},
                Decals = {},
                Velocity = Vector3.new(0, 0, 0),
                Spin = CFrame.identity
            }
            arg170.Pieces[key_34] = t_167
        end
    end

    for _, val_31 in ipairs(v1164:GetDescendants()) do
        if val_31:IsA("BasePart") then
            val_31.Anchored = true
            val_31.CanCollide = false
            val_31.CanQuery = false
            val_31.CanTouch = false
            local v1172 = arg170.Pieces[t_166[val_31] or t_164[val_31.Name] or "Torso"] or arg170.Pieces.Torso

            if v1172 then
                table.insert(v1172.Parts, val_31)
                table.insert(v1172.Offsets, v1172.Frame:ToObjectSpace(val_31.CFrame))
                table.insert(v1172.Base, val_31.Transparency)

                for _, val_32 in ipairs(val_31:GetChildren()) do
                    if val_32:IsA("Decal") then
                        table.insert(v1172.Decals, val_32)
                    end
                end
            end
        end
    end

    for _, val_33 in ipairs(arg170.Chains) do
        local v1174 = arg170.Pieces[val_33.Limb.Group]
        local v1175 = v1164:FindFirstChild(val_33.Limb.Part)

        if v1174 and v1175 then
            local v1176 = v1175.CFrame:PointToWorldSpace(val_33.Limb.Offset)
            v1174.Grip = v1174.Frame:PointToObjectSpace(v1176)
            v1174.Velocity = (val_33.Anchor - v1176).Unit * 38
            v1174.Spin = CFrame.Angles(
                (math.random() - 0.5) * 0.5,
                (math.random() - 0.5) * 0.5,
                (math.random() - 0.5) * 0.5
            )
            ImpalerBloodBurst(
                v1176:Lerp(v1174.Frame.Position, 0.8),
                if _G.Reduce_Lag then 8 else 14
            )
        end
    end

    if arg170.Pieces.Torso then
        arg170.Pieces.Torso.Torso = true
        arg170.Pieces.Torso.StartY = arg170.Pieces.Torso.Frame.Y
        arg170.Pieces.Torso.Spin = CFrame.Angles(0.06, 0, 0.03)
    end

    v1164.Parent = arg170.Folder
    arg170.Body = v1164
    arg170.RipTime = arg170.Last or 2
end

_ = function(arg171) --[[ ChainUndismember ]] -- line: 2258
    if arg171.Body then
        arg171.Body:Destroy()
        arg171.Body = nil
    end

    table.clear(arg171.Pieces)
end

local color_6 = Color3.fromRGB(255, 30, 58)
local color_7 = Color3.fromRGB(255, 18, 36)
local color_8 = Color3.fromRGB(205, 8, 30)
local color_9 = Color3.fromRGB(255, 42, 52)
local color_10 = Color3.fromRGB(165, 6, 26)
local color_11 = Color3.fromRGB(240, 28, 44)
local t_168 = { color_7, color_8, color_9, color_10, color_11, Color3.fromRGB(190, 10, 34) }
local v1182 = { Brace = nil, Dash = nil, Arrive = nil, Side = nil, Chamber = nil, Strike = nil }
color_7 = ImpalerPose(
    {
        Root = ImpalerJoint(-10, 0, 0, -0.35),
        Waist = ImpalerJoint(-14),
        Neck = ImpalerJoint(-20),
        LeftShoulder = ImpalerJoint(20, 0, -20),
        LeftElbow = ImpalerJoint(95),
        RightHip = ImpalerJoint(25),
        RightKnee = ImpalerJoint(-40),
        LeftHip = ImpalerJoint(5),
        LeftKnee = ImpalerJoint(-30)
    },
    { 15, 0, 25, 100, 0, 0 }
)
v1182.Brace = color_7
color_7 = ImpalerPose(
    {
        Root = ImpalerJoint(
            -38,
            0,
            0,
            -0.55,
            -1.4
        ),
        Waist = ImpalerJoint(-10),
        Neck = ImpalerJoint(25),
        LeftShoulder = ImpalerJoint(-70, 0, -20),
        LeftElbow = ImpalerJoint(10),
        RightHip = ImpalerJoint(70),
        RightKnee = ImpalerJoint(-60),
        LeftHip = ImpalerJoint(-40),
        LeftKnee = ImpalerJoint(-20)
    },
    { -70, 0, 20, 10, 0, 0 }
)
v1182.Dash = color_7
color_7 = ImpalerPose(
    {
        Root = ImpalerJoint(-16, 0, 0, -0.75),
        Waist = ImpalerJoint(-8),
        Neck = ImpalerJoint(14),
        LeftShoulder = ImpalerJoint(-55, 0, -35),
        LeftElbow = ImpalerJoint(15),
        RightHip = ImpalerJoint(60),
        RightKnee = ImpalerJoint(-95),
        LeftHip = ImpalerJoint(-15),
        LeftKnee = ImpalerJoint(-75)
    },
    { -45, 0, 40, 20, 0, 0 }
)
v1182.Arrive = color_7
color_7 = ImpalerPose(
    {
        Root = ImpalerJoint(-20, 0, 0, -1),
        Waist = ImpalerJoint(-10, 15, 0),
        Neck = ImpalerJoint(20, -15, 0),
        LeftShoulder = ImpalerJoint(-10, 0, -60),
        LeftElbow = ImpalerJoint(10),
        RightHip = ImpalerJoint(70),
        RightKnee = ImpalerJoint(-110),
        LeftHip = ImpalerJoint(-10),
        LeftKnee = ImpalerJoint(-80)
    },
    { -30, 0, 35, 30, 0, 0 }
)
v1182.Side = color_7
color_7 = ImpalerPose(
    {
        Root = ImpalerJoint(
            -8,
            40,
            0,
            -0.7,
            0.3
        ),
        Waist = ImpalerJoint(-6, 35, 0),
        Neck = ImpalerJoint(0, -65, 0),
        LeftShoulder = ImpalerJoint(80, 0, -10),
        LeftElbow = ImpalerJoint(15),
        RightHip = ImpalerJoint(-20),
        RightKnee = ImpalerJoint(-45),
        LeftHip = ImpalerJoint(55),
        LeftKnee = ImpalerJoint(-65)
    },
    { -55, 0, 30, 135, 0, 0 }
)
v1182.Chamber = color_7
color_7 = ImpalerPose(
    {
        Root = ImpalerJoint(
            -16,
            -30,
            0,
            -0.6,
            -1.1
        ),
        Waist = ImpalerJoint(-10, -50, 0),
        Neck = ImpalerJoint(-6, 45, 0),
        LeftShoulder = ImpalerJoint(-40, 0, -35),
        LeftElbow = ImpalerJoint(110),
        RightHip = ImpalerJoint(-35),
        RightKnee = ImpalerJoint(-8),
        LeftHip = ImpalerJoint(70),
        LeftKnee = ImpalerJoint(-70)
    },
    { 95, 0, -5, 0, -10, 0 }
)
v1182.Strike = color_7
do
    local function BlackFlashSnapshot(arg172, arg173) -- line: 2346
        local t_181 = {}
        arg173 = arg173 or arg172.Root.CFrame

        for _, descendant_1 in ipairs(arg172.Attacker:GetDescendants()) do
            if
                descendant_1:IsA("BasePart")
                and descendant_1.Name ~= "HumanoidRootPart"
                and descendant_1.Transparency < 0.9
                and descendant_1.Size.Magnitude < 8
            then
                table.insert(t_181, { descendant_1, arg173:ToObjectSpace(descendant_1.CFrame) })
            end
        end

        return t_181
    end

    local function BlackFlashGhost(
        arg174,
        arg175,
        arg176,
        arg177,
        arg178,
        arg179,
        arg180
    ) -- line: 2357
        -- upvalues:
        --  [1] TweenService (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_In (copy)
        --  [4] Debris (copy)

        local Model_1 = Instance.new("Model")
        Model_1.Name = "BlackFlashGhost"

        for _, val_34 in ipairs(arg175) do
            local v1251 = val_34[1].Parent

            if v1251 then
                v1251 = val_34[1]:Clone()
            end

            if v1251 then
                for _, val_35 in ipairs(v1251:GetChildren()) do
                    if val_35:IsA("SpecialMesh") then
                        val_35.TextureId = ""
                    elseif not val_35:IsA("DataModelMesh") then
                        val_35:Destroy()
                    end
                end

                if v1251:IsA("MeshPart") then
                    v1251.TextureID = ""
                end

                v1251.Anchored = true
                v1251.CanCollide = false
                v1251.CanQuery = false
                v1251.CanTouch = false
                v1251.CastShadow = false
                v1251.Material = Enum.Material.Neon
                v1251.Color = arg177
                v1251.Transparency = arg178
                v1251.CFrame = arg176 * val_34[2]
                v1251.Parent = Model_1
                TweenService:Create(
                    v1251,
                    TweenInfo.new(
                        arg180,
                        EasingStyle_Quad,
                        EasingDirection_In,
                        0,
                        false,
                        arg179
                    ),
                    { Transparency = 1 }
                ):Play()
            end
        end

        if not _G.Reduce_Lag then
            local Highlight_1 = Instance.new("Highlight")
            Highlight_1.FillColor = arg177
            Highlight_1.FillTransparency = 0.5
            Highlight_1.OutlineColor = Color3.fromRGB(255, 70, 70)
            Highlight_1.OutlineTransparency = 0.1
            Highlight_1.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight_1.Parent = Model_1
            TweenService:Create(
                Highlight_1,
                TweenInfo.new(
                    arg180,
                    EasingStyle_Quad,
                    EasingDirection_In,
                    0,
                    false,
                    arg179
                ),
                { FillTransparency = 1, OutlineTransparency = 1 }
            ):Play()
        end

        Model_1.Parent = arg174
        Debris:AddItem(Model_1, arg179 + arg180 + 0.1)
    end

    local function BlackFlashGrade(arg181) -- line: 2401
        -- upvalues:
        --  [1] Lighting_1 (copy)
        --  [2] TweenService (copy)
        --  [3] EasingStyle_Quad (copy)
        --  [4] EasingDirection_Out (copy)
        --  [5] Debris (copy)

        local ColorCorrectionEffect_2 = Instance.new("ColorCorrectionEffect")
        ColorCorrectionEffect_2.Name = "BlackFlashGrade"
        ColorCorrectionEffect_2.Brightness = 0.18
        ColorCorrectionEffect_2.Contrast = 0.5
        ColorCorrectionEffect_2.Saturation = -0.1
        ColorCorrectionEffect_2.TintColor = Color3.fromRGB(255, 120, 135)
        ColorCorrectionEffect_2.Parent = Lighting_1
        local v1256 = TweenService
        local tweenInfo_16 = TweenInfo.new(0.35, EasingStyle_Quad, EasingDirection_Out)
        v1256:Create(
            ColorCorrectionEffect_2,
            tweenInfo_16,
            {
                Brightness = -0.08,
                Contrast = 0.35,
                Saturation = -0.5,
                TintColor = Color3.fromRGB(255, 210, 210)
            }
        ):Play()
        local BlurEffect = Instance.new("BlurEffect")
        BlurEffect.Size = 16
        BlurEffect.Parent = Lighting_1
        local v1257 = TweenService
        local tweenInfo_17 = TweenInfo.new(0.3, EasingStyle_Quad, EasingDirection_Out)
        v1257:Create(BlurEffect, tweenInfo_17, { Size = 0 }):Play()
        Debris:AddItem(ColorCorrectionEffect_2, 2.6)
        Debris:AddItem(BlurEffect, 0.35)
        table.insert(arg181.Cleanups, function() -- line: 2416
            -- upvalues:
            --  [1] ColorCorrectionEffect_2 (copy)
            --  [2] BlurEffect (copy)

            ColorCorrectionEffect_2:Destroy()
            BlurEffect:Destroy()
        end)

        return ColorCorrectionEffect_2
    end

    local function BlackFlashOverlay(arg182, arg183, arg184) -- line: 2424
        -- upvalues:
        --  [1] LocalPlayer (copy)
        --  [2] color_6 (copy)
        --  [3] Debris (copy)
        --  [4] RunService (copy)

        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if not PlayerGui then
            return
        end

        local New_32 = Instance.new("ScreenGui")
        New_32.Name = "BlackFlashGlitch"
        New_32.IgnoreGuiInset = true
        New_32.DisplayOrder = 40
        local New_33 = Instance.new("Frame")
        local FromScale = UDim2.fromScale(1, 1)
        New_33.Size = FromScale
        New_33.BorderSizePixel = 0
        New_33.BackgroundColor3 = color_6
        New_33.BackgroundTransparency = 1
        New_33.Parent = New_32
        local t_184 = {}
        local v1267 = ipairs
        local t_185 = { Color3.fromRGB(255, 0, 40), Color3.fromRGB(0, 230, 255) }

        for key_41, val_36 in v1267(t_185) do
            local Frame = Instance.new("Frame")
            Frame.Size = UDim2.fromScale(1, 1)
            Frame.BorderSizePixel = 0
            Frame.BackgroundColor3 = val_36
            Frame.BackgroundTransparency = 1
            local UIGradient = Instance.new("UIGradient")
            UIGradient.Transparency = NumberSequence.new(
                {
                    NumberSequenceKeypoint.new(0, 0.4),
                    NumberSequenceKeypoint.new(0.1, 1),
                    NumberSequenceKeypoint.new(0.9, 1),
                    NumberSequenceKeypoint.new(1, 0.4)
                }
            )
            UIGradient.Parent = Frame
            Frame.Parent = New_32
            t_184[key_41] = Frame
        end

        local t_187 = {}
        local v1269 = if _G.Reduce_Lag then 5 else 9

        for index_13 = 1, v1269, 1 do
            local Frame_1 = Instance.new("Frame")
            Frame_1.BorderSizePixel = 0
            Frame_1.BackgroundTransparency = 1
            Frame_1.Parent = New_32
            t_187[index_13] = Frame_1
        end

        New_32.Parent = PlayerGui
        Debris:AddItem(New_32, arg183 + 0.1)
        table.insert(arg182.Cleanups, function() -- line: 2467
            -- upvalues:
            --  [1] New_32 (copy)

            New_32:Destroy()
        end)
        local clockTime_3 = os.clock()
        local v1273 = 0
        local RenderSteppedConnection = nil
        RenderSteppedConnection = RunService.RenderStepped:Connect(function() -- line: 2474
            -- upvalues:
            --  [1] clockTime_3 (copy)
            --  [2] arg183 (copy)
            --  [3] New_32 (copy)
            --  [4] RenderSteppedConnection (ref)
            --  [5] arg184 (copy)
            --  [6] New_33 (copy)
            --  [7] t_184 (copy)
            --  [8] v1273 (ref)
            --  [9] t_187 (copy)
            --  [10] color_6 (ref)

            local v1275 = (os.clock() - clockTime_3) / arg183

            if v1275 >= 1 or not New_32.Parent then
                RenderSteppedConnection:Disconnect()
                New_32:Destroy()

                return
            end

            local v1276 = arg184 * (1 - v1275) ^ 1.5
            New_33.BackgroundTransparency = 1 - 0.26 * v1276
            local floorValue_1 = math.floor(14 * v1276)
            t_184[1].Position = UDim2.fromOffset(-floorValue_1, 0)
            t_184[2].Position = UDim2.fromOffset(floorValue_1, 0)
            t_184[1].BackgroundTransparency = 1 - 0.85 * v1276
            t_184[2].BackgroundTransparency = 1 - 0.5 * v1276

            if os.clock() >= v1273 then
                v1273 = os.clock() + 0.035

                for _, val_37 in ipairs(t_187) do
                    val_37.Size = UDim2.fromScale(1.2, 0.006 + math.random() * 0.05)
                    val_37.Position = UDim2.fromScale(
                        -0.1 + (math.random() - 0.5) * 0.12 * v1276,
                        math.random()
                    )
                    local randomValue_5 = math.random()
                    local v1280 = randomValue_5 < 0.6 and color_6 or randomValue_5 < 0.85 and Color3.new(
                        1,
                        1,
                        1
                    ) or Color3.fromRGB(0, 230, 255)
                    val_37.BackgroundColor3 = v1280
                    val_37.BackgroundTransparency = 1 - (0.25 + math.random() * 0.5) * v1276
                end
            end
        end)
    end

    local function BlackFlashBody(arg185, arg186) -- line: 2502
        -- upvalues:
        --  [1] ImpalerEase (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_Out (copy)

        local v1281 = arg185.Motion * arg185.Stand
        local Position_4 = (v1281 * CFrame.new(0, 0, -arg185.Distance)).Position
        local Position_5 = (v1281 * CFrame.new(2.6, 0, -arg185.Distance + 0.4)).Position
        local cframe_455 = CFrame.lookAt(
            Position_5,
            (Vector3.new(Position_4.X, Position_5.Y, Position_4.Z))
        )
        local v1284 = v1281 * CFrame.new(0, 0, -arg185.Reach) * CFrame.Angles(
            0,
            3.141592653589793,
            0
        )

        if arg186 < 0.3 then
            return v1281, cframe_455, v1284
        end

        if arg186 < 0.36 then
            return v1281:Lerp(
                cframe_455,
                ImpalerEase((arg186 - 0.3) / 0.06, EasingStyle_Quad, EasingDirection_Out)
            ), cframe_455, v1284
        end

        if arg186 < 0.56 then
            return cframe_455, cframe_455, v1284
        end

        if arg186 < 0.62 then
            return cframe_455:Lerp(
                v1284,
                ImpalerEase((arg186 - 0.56) / 0.06, EasingStyle_Quad, EasingDirection_Out)
            ), cframe_455, v1284
        end

        return v1284, cframe_455, v1284
    end

    local function BlackFlashTrail(
        arg187,
        arg188,
        arg189,
        arg190,
        arg191,
        arg192
    ) -- line: 2521
        -- upvalues:
        --  [1] t_168 (copy)
        --  [2] BlackFlashGhost (copy)
        --  [3] FinisherEmit (copy)

        local BlackFlashFolder = arg187.BlackFlashFolder

        if not BlackFlashFolder then
            return
        end

        for index_14 = 0, arg191 - 1 do
            local v1285 = index_14 / arg191
            local v1286 = t_168[(index_14 + arg192) % #t_168 + 1]
            BlackFlashGhost(
                BlackFlashFolder,
                arg188,
                arg189:Lerp(arg190, v1285),
                v1286,
                index_14 * 0.07 + 0.08,
                index_14 * 0.05 + 0.04,
                0.38
            )
        end

        local v1290 = FinisherEmit(
            "BlackFlashStreak",
            CFrame.lookAt((arg189.Position + arg190.Position) / 2, arg190.Position)
        )

        if v1290 then
            v1290.Size = Vector3.new(1.4, 4, (arg190.Position - arg189.Position).Magnitude + 1)
            v1290.Parent = BlackFlashFolder
        end
    end

    local function BlackFlashPulse(arg193, arg194) -- line: 2538
        -- upvalues:
        --  [1] color_6 (copy)
        --  [2] TweenService (copy)
        --  [3] EasingStyle_Quad (copy)
        --  [4] EasingDirection_Out (copy)
        --  [5] Debris (copy)

        local BlackFlashFolder_1 = arg193.BlackFlashFolder

        if not BlackFlashFolder_1 then
            return
        end

        for key_43, val_38 in ipairs({ 34, 22 }) do
            local cframe_456 = CFrame.new(arg194)
            local v1291 = if key_43 ~= 1 then Color3.fromRGB(150, 0, 20) else color_6 or Color3.fromRGB(
                150,
                0,
                20
            )
            local Part_10 = Instance.new("Part")
            Part_10.Anchored = true
            Part_10.CanCollide = false
            Part_10.CanQuery = false
            Part_10.CanTouch = false
            Part_10.CastShadow = false
            Part_10.Material = Enum.Material.Neon
            Part_10.Color = v1291
            Part_10.Size = Vector3.new(2, 2, 2)
            Part_10.CFrame = cframe_456
            Part_10.Transparency = 0.1
            Part_10.Parent = workspace.Ignored
            Part_10.Shape = Enum.PartType.Ball
            Part_10.Material = Enum.Material.ForceField
            Part_10.Parent = BlackFlashFolder_1
            TweenService:Create(
                Part_10,
                TweenInfo.new(0.55 + key_43 * 0.1, EasingStyle_Quad, EasingDirection_Out),
                { Size = Vector3.new(1, 1, 1) * val_38, Transparency = 1 }
            ):Play()
            Debris:AddItem(Part_10, 0.8)
        end
    end

    local function BlackFlashImpactFrame(arg195) -- line: 2554
        -- upvalues:
        --  [1] Lighting_1 (copy)
        --  [2] Debris (copy)

        local ColorCorrectionEffect_3 = Instance.new("ColorCorrectionEffect")
        ColorCorrectionEffect_3.Brightness = -0.15
        ColorCorrectionEffect_3.Contrast = 2.5
        ColorCorrectionEffect_3.Saturation = -0.6
        ColorCorrectionEffect_3.TintColor = Color3.fromRGB(255, 70, 90)
        ColorCorrectionEffect_3.Parent = Lighting_1
        Debris:AddItem(ColorCorrectionEffect_3, 0.07)
        table.insert(arg195.Cleanups, function() -- line: 2562
            -- upvalues:
            --  [1] ColorCorrectionEffect_3 (copy)

            ColorCorrectionEffect_3:Destroy()
        end)
    end

    color_7 = {}
    color_8 = {
        Finish = 2.4,
        Distance = 2.6,
        Keys = {
            { 0, t_15.Neutral },
            { 0.08, t_15.Ready, EasingStyle_Sine, EasingDirection_Out },
            { 0.38, t_70.Crouch, EasingStyle_Quad, EasingDirection_Out },
            { 0.46, t_70.Crouch },
            { 0.54, t_70.Uppercut, EasingStyle_Quad, EasingDirection_Out },
            { 0.6, t_70.Uppercut },
            { 0.72, t_70.Tuck, EasingStyle_Quad, EasingDirection_Out },
            { 0.98, t_70.Tuck },
            { 1.08, t_70.AxeRaise, EasingStyle_Sine, EasingDirection_Out },
            { 1.16, t_70.Smash, EasingStyle_Quad, EasingDirection_In },
            { 1.45, t_70.Smash },
            { 1.62, t_70.Crouch, EasingStyle_Quad, EasingDirection_Out },
            { 2.4, t_15.Neutral, EasingStyle_Sine, EasingDirection_InOut }
        },
        Modify = function(arg196, arg197, _) --[[ Modify ]] -- line: 2586
            -- upvalues:
            --  [1] EasingStyle_Quad (copy)
            --  [2] EasingDirection_Out (copy)
            --  [3] TweenService (copy)
            --  [4] EasingDirection_In (copy)
            --  [5] EasingStyle_Sine (copy)
            --  [6] EasingDirection_InOut (copy)

            if arg196 < 0.62 then
                return
            end

            local v1296

            if arg196 < 0.98 then
                local v1293 = EasingStyle_Quad
                local v1294 = EasingDirection_Out
                v1296 = 10.5 * TweenService:GetValue(
                    math.clamp((arg196 - 0.62) / 0.36, 0, 1),
                    v1293,
                    v1294
                )
            elseif arg196 < 1.16 then
                v1296 = math.sin((arg196 - 0.98) / 0.18 * 3.141592653589793) * 0.3 + 10.5
            elseif arg196 < 1.45 then
                local v1297 = EasingStyle_Quad
                local v1298 = EasingDirection_In
                v1296 = 10.5 * (1 - TweenService:GetValue(
                    math.clamp((arg196 - 1.16) / 0.29, 0, 1),
                    v1297,
                    v1298
                ))
            else
                return
            end

            local v1303

            if arg196 < 1.05 then
                local v1300 = EasingStyle_Sine
                local v1301 = EasingDirection_InOut
                v1303 = -360 * TweenService:GetValue(
                    math.clamp((arg196 - 0.62) / 0.43, 0, 1),
                    v1300,
                    v1301
                ) or 0
            else
                v1303 = 0
            end

            arg197.Root = CFrame.new(0, v1296, -1.8 * v1296 / 10.5) * CFrame.Angles(
                math.rad(v1303),
                0,
                0
            ) * arg197.Root
        end,
        Path = function(arg199, arg200) --[[ Path ]] -- line: 2602
            -- upvalues:
            --  [1] ImpalerEase (copy)
            --  [2] EasingStyle_Quad (copy)
            --  [3] EasingDirection_Out (copy)
            --  [4] TweenService (copy)
            --  [5] EasingStyle_Sine (copy)
            --  [6] EasingDirection_In (copy)

            if arg199 < 0.35 then
                return arg200.Launch:Lerp(
                    arg200.Front,
                    ImpalerEase(arg199 / 0.35, EasingStyle_Quad, EasingDirection_Out)
                )
            end

            if arg199 < 0.52 then
                return arg200.Front
            end

            if arg199 < 0.95 then
                local v1304 = (arg199 - 0.52) / 0.43
                local v1305 = EasingStyle_Quad
                local v1306 = EasingDirection_Out
                local v1307 = TweenService
                local clampedValue_12 = math.clamp(v1304, 0, 1)
                local v1309 = CFrame.new(
                    arg200.Front.Position + Vector3.new(
                        0,
                        8 * v1307:GetValue(clampedValue_12, v1305, v1306),
                        0
                    )
                ) * arg200.Front.Rotation
                local Angles_132 = CFrame.Angles
                local v1310 = EasingStyle_Sine
                local v1311 = EasingDirection_Out

                return v1309 * Angles_132(
                    math.rad(-200 * TweenService:GetValue(math.clamp(v1304, 0, 1), v1310, v1311)),
                    0,
                    0
                )
            end

            if arg199 < 1.16 then
                local v1314 = CFrame.new(
                    arg200.Front.Position + Vector3.new(0, 8 + (arg199 - 0.95) * 0.8, 0)
                ) * arg200.Front.Rotation

                return v1314 * CFrame.Angles(math.rad(-200 - (arg199 - 0.95) * 40), 0, 0)
            end

            if arg199 < 1.35 then
                local v1315 = EasingStyle_Quad
                local v1316 = EasingDirection_In
                local v1318 = TweenService:GetValue(
                    math.clamp((arg199 - 1.16) / 0.19, 0, 1),
                    v1315,
                    v1316
                )
                local v1321 = CFrame.new(
                    (arg200.Front.Position + Vector3.new(0, 8.17, 0)):Lerp(
                        arg200.Ground(2.9).Position,
                        v1318
                    )
                ) * arg200.Front.Rotation

                return v1321 * CFrame.Angles(math.rad(-208 - 62 * v1318), 0, 0)
            end

            local cframe_458 = CFrame.new(
                0,
                math.sin(3.141592653589793 * math.clamp((arg199 - 1.35) / 0.25, 0, 1)) * 0.7,
                0
            )

            return cframe_458 * arg200.Ground(2.9)
        end,
        Events = nil
    }

    function color_9(arg201) -- line: 2621
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherShake (copy)

        local Position_8 = arg201.Torso.Position
        FinisherEmit("Hit", CFrame.new(Position_8))
        FinisherSound("Punch", Position_8)
        FinisherSound("Slash", Position_8, 0.75)
        FinisherShake(Position_8, 1.5, 0.2)
    end

    color_10 = { 0.52, color_9 }

    function color_9(arg202) -- line: 2628
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)
        --  [3] Debris (copy)

        local v1326 = arg202.Root.Position - Vector3.new(0, 2.8, 0)
        FinisherEmit("Hit", CFrame.new(v1326))
        FinisherSound("Dash", v1326, 0.8)
        FinisherSound("Whoosh", v1326, 1.25)
        local UpperTorso = arg202.Attacker:FindFirstChild("UpperTorso")

        if UpperTorso then
            local Attachment_3 = Instance.new("Attachment")
            Attachment_3.Position = Vector3.new(0, 0.9, 0)
            Attachment_3.Parent = UpperTorso
            local Attachment_4 = Instance.new("Attachment")
            Attachment_4.Position = Vector3.new(0, -0.9, 0)
            Attachment_4.Parent = UpperTorso
            local Trail_1 = Instance.new("Trail")
            Trail_1.Attachment0 = Attachment_3
            Trail_1.Attachment1 = Attachment_4
            Trail_1.Lifetime = 0.25
            Trail_1.LightEmission = 1
            Trail_1.FaceCamera = true
            Trail_1.Transparency = NumberSequence.new(0.3, 1)
            Trail_1.WidthScale = NumberSequence.new(1, 0)
            Trail_1.Parent = UpperTorso
            Debris:AddItem(Trail_1, 0.85)
            Debris:AddItem(Attachment_3, 0.85)
            Debris:AddItem(Attachment_4, 0.85)
        end
    end

    color_11 = { 0.64, color_9 }

    function color_9(arg203) -- line: 2655
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherShake (copy)

        local Position_9 = arg203.Torso.Position
        FinisherEmit("JudgmentBurst", CFrame.new(Position_9))
        FinisherSound("Punch", Position_9, 0.9)
        FinisherSound("Slam", Position_9, 1.35)
        FinisherShake(Position_9, 2.5, 0.25)
    end

    local t_209 = { 1.16, color_9 }
    color_9 = {
        1.35,
        function(arg204) -- line: 2662
            -- upvalues:
            --  [1] FinisherEmit (copy)
            --  [2] FinisherSound (copy)
            --  [3] FinisherShake (copy)

            local v1333 = arg204.Motion * arg204.Ground(2.9)
            local v1334 = v1333.Position - Vector3.new(0, 0.55, 0)
            local Position_10 = v1333.Position
            FinisherEmit("Root", CFrame.new(v1334))
            FinisherSound("Slam", v1334)
            FinisherSound("Punch", Position_10, 0.75)
            FinisherShake(v1334, 4, 0.45)
        end
    }

    local function v1338(arg205) -- line: 2669
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherShake (copy)

        local v1336 = arg205.Root.Position - Vector3.new(0, 2.8, 0)
        FinisherEmit("Hit", CFrame.new(v1336))
        FinisherSound("Punch", v1336, 0.6)
        FinisherShake(v1336, 1.2, 0.15)
    end

    color_8.Events = { color_10, color_11, t_209, color_9, { 1.45, v1338 } }
    color_7.Skybreaker = color_8
    color_8 = { Finish = 2.6, Distance = 6, Keys = nil, Path = nil, Events = nil }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_70.SkyPoint
    color_11 = EasingStyle_Quad
    t_209 = { 0.4, color_9, color_11, EasingDirection_Out }
    color_9 = t_70.SkyPointHigh
    color_11 = EasingDirection_InOut
    v1338 = { 1.45, color_9, EasingStyle_Sine, color_11 }
    color_9 = EasingStyle_Quad
    color_11 = EasingDirection_In
    local t_217 = { 1.55, t_70.Verdict, color_9, color_11 }
    color_9 = t_70.Verdict
    color_11 = { 1.95, color_9 }
    color_9 = t_15.Neutral
    local v1348 = EasingStyle_Sine
    local v1349 = EasingDirection_InOut
    color_8.Keys = { color_10, t_209, v1338, t_217, color_11, { 2.6, color_9, v1348, v1349 } }

    function color_8.Path(arg206, arg207) -- line: 2688
        -- upvalues:
        --  [1] ImpalerEase (copy)
        --  [2] EasingStyle_Sine (copy)
        --  [3] EasingDirection_InOut (copy)
        --  [4] EasingStyle_Quad (copy)
        --  [5] EasingDirection_Out (copy)
        --  [6] TweenService (copy)
        --  [7] EasingDirection_In (copy)

        local v1351 = CFrame.new(arg207.Launch.Position + Vector3.new(0, 4.5, 0)) * arg207.Front.Rotation * CFrame.Angles(
            0.2617993877991494,
            0,
            0
        )

        if arg206 < 0.4 then
            return arg207.Launch
        end

        if arg206 < 1.3 then
            return arg207.Launch:Lerp(
                v1351,
                ImpalerEase((arg206 - 0.4) / 0.9, EasingStyle_Sine, EasingDirection_InOut)
            )
        end

        if arg206 < 1.55 then
            local randomValue_6 = math.random()

            return CFrame.new(
                (Vector3.new(randomValue_6, math.random(), math.random()) - Vector3.new(0.5, 0.5, 0.5)) * 0.18
            ) * v1351
        end

        if arg206 < 1.62 then
            local Angles_135 = CFrame.Angles
            local v1352 = EasingStyle_Quad
            local v1353 = EasingDirection_Out
            local v1354 = TweenService
            local clampedValue_15 = math.clamp((arg206 - 1.55) / 0.07, 0, 1)

            return v1351 * Angles_135(
                math.rad(30 * v1354:GetValue(clampedValue_15, v1352, v1353)),
                0,
                0
            )
        end

        if arg206 < 1.76 then
            local v1355 = EasingStyle_Quad
            local v1356 = EasingDirection_In
            local v1358 = TweenService:GetValue(
                math.clamp((arg206 - 1.62) / 0.14, 0, 1),
                v1355,
                v1356
            )

            return (v1351 * CFrame.Angles(0.5235987755982988, 0, 0)):Lerp(
                arg207.GroundAt(arg207.Launch.Position),
                v1358
            )
        end

        return arg207.GroundAt(arg207.Launch.Position)
    end

    function color_9(arg208, arg209) -- line: 2707
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)

        FinisherEmit(
            "divine",
            arg208.Torso.CFrame,
            1.15,
            arg208.Torso,
            arg209
        )
        local RightHand = arg208.Attacker:FindFirstChild("RightHand")

        if RightHand then
            FinisherEmit(
                "hope",
                RightHand.CFrame,
                1.15,
                RightHand,
                arg209
            )
        end

        FinisherSound("Whoosh", arg208.Torso.Position, 0.55)
    end

    color_10 = { 0.4, color_9 }

    function color_9(arg210) -- line: 2715
        -- upvalues:
        --  [1] FinisherBolt (copy)

        local Position_11 = arg210.Torso.Position
        FinisherBolt(
            Position_11 + Vector3.new(4, 45, -3),
            Position_11 + Vector3.new(0, 2, 0),
            0.25,
            Color3.fromRGB(150, 200, 255)
        )
    end

    color_11 = { 1.42, color_9 }

    function color_9(arg211) -- line: 2719
        -- upvalues:
        --  [1] FinisherBolt (copy)
        --  [2] FinisherFlash (copy)
        --  [3] FinisherEmit (copy)
        --  [4] FinisherSound (copy)
        --  [5] FinisherShake (copy)

        local Position_12 = arg211.Torso.Position
        FinisherBolt(
            Position_12 + Vector3.new(0, 70, 0),
            Position_12,
            0.9,
            Color3.fromRGB(140, 190, 255)
        )
        FinisherBolt(
            Position_12 + Vector3.new(-3, 70, 2),
            Position_12,
            0.5,
            Color3.fromRGB(190, 220, 255)
        )
        FinisherFlash(Position_12, 0.55)
        FinisherEmit("electric", CFrame.new(Position_12), 0.5)
        FinisherEmit("JudgmentBurst", CFrame.new(Position_12))
        FinisherSound("Thunder", Position_12)
        FinisherShake(Position_12, 3, 0.35)
    end

    t_209 = { 1.55, color_9 }
    color_8.Events = {
        color_10,
        color_11,
        t_209,
        {
            1.76,
            function(arg212) -- line: 2729
                -- upvalues:
                --  [1] FinisherBolt (copy)
                --  [2] FinisherEmit (copy)
                --  [3] FinisherSound (copy)
                --  [4] FinisherShake (copy)

                local v1378 = arg212.Motion * arg212.GroundAt(arg212.Launch.Position)
                local v1379 = v1378.Position - Vector3.new(0, 0.55, 0)
                FinisherBolt(
                    v1378.Position + Vector3.new(0, 70, 0),
                    v1379,
                    0.6,
                    Color3.fromRGB(140, 190, 255)
                )
                FinisherEmit("Root", CFrame.new(v1379))
                FinisherEmit("Hit", CFrame.new(v1378.Position))
                FinisherSound("Slam", v1379, 1.05)
                FinisherShake(v1379, 4, 0.45)
            end
        }
    }
    color_7.Judgment = color_8
    color_8 = {
        Finish = 2.4,
        Distance = 3.2,
        Reach = 7.4,
        FixedMotion = true,
        Keys = nil,
        Modify = nil,
        Path = nil,
        Events = nil
    }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_70.Iai
    color_11 = EasingStyle_Quad
    t_209 = { 0.3, color_9, color_11, EasingDirection_Out }
    color_9 = t_70.Iai
    color_11 = { 0.46, color_9 }
    color_9 = EasingStyle_Quad
    v1338 = EasingDirection_Out
    t_217 = { 0.58, t_70.DashCut, color_9, v1338 }
    color_9 = t_70.DashLand
    v1338 = { 0.581, color_9 }
    color_9 = t_70.DashLand
    v1348 = t_70.Sheathe
    v1349 = EasingStyle_Quad
    local v1394 = EasingDirection_InOut
    local t_233 = { 1.3, v1348, v1349, v1394 }
    v1348 = t_70.Sheathe
    v1349 = { 1.7, v1348 }
    v1348 = t_15.Neutral
    v1394 = EasingStyle_Sine
    local v1398 = EasingDirection_InOut
    color_8.Keys = {
        color_10,
        t_209,
        color_11,
        t_217,
        v1338,
        { 1.1, color_9 },
        t_233,
        v1349,
        { 2.4, v1348, v1394, v1398 }
    }

    function color_8.Modify(arg213, arg214, arg215) -- line: 2756
        if arg213 >= 0.58 then
            local New_38 = CFrame.new
            local v1399 = New_38(
                0,
                0,
                -math.max(
                    arg215.Reach - -(arg215.Motion * arg215.Stand):PointToObjectSpace(
                        arg215.Root.Position
                    ).Z,
                    0
                )
            )
            arg214.Root = v1399 * arg214.Root
        end
    end

    function color_8.Path(arg216, arg217) -- line: 2762
        -- upvalues:
        --  [1] ImpalerEase (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_Out (copy)
        --  [4] EasingDirection_In (copy)
        --  [5] TweenService (copy)

        local v1400 = arg217.Front * CFrame.new(0, -0.9, 0)

        if arg216 < 0.3 then
            return arg217.Launch:Lerp(
                v1400,
                ImpalerEase(arg216 / 0.3, EasingStyle_Quad, EasingDirection_Out)
            )
        end

        if arg216 < 1.45 then
            local v1401 = arg216 > 0.53 and math.sin(
                math.clamp((arg216 - 0.53) / 0.25, 0, 1) * 3.141592653589793
            ) * 12 or 0

            return v1400 * CFrame.Angles(math.rad(v1401), 0, 0)
        end

        if arg216 < 1.95 then
            local v1402 = EasingStyle_Quad
            local v1403 = EasingDirection_In
            local v1405 = TweenService:GetValue(
                math.clamp((arg216 - 1.45) / 0.5, 0, 1),
                v1402,
                v1403
            )
            local v1407 = CFrame.new(
                v1400.Position:Lerp(arg217.Ground(arg217.Distance - 1.4, -90).Position, v1405)
            ) * arg217.Front.Rotation

            return v1407 * CFrame.Angles(math.rad(-90 * v1405), 0, 0)
        end

        return arg217.Ground(arg217.Distance - 1.4, -90)
    end

    function color_9(arg218) -- line: 2776
        -- upvalues:
        --  [1] FinisherSound (copy)
        --  [2] FinisherAfterimage (copy)

        FinisherSound("Dash", arg218.Root.Position)
        FinisherAfterimage(arg218.Attacker, Color3.fromRGB(255, 70, 70))
    end

    color_10 = { 0.46, color_9 }

    function color_9(arg219) -- line: 2780
        -- upvalues:
        --  [1] FinisherAfterimage (copy)

        FinisherAfterimage(arg219.Attacker, Color3.fromRGB(255, 110, 110))
    end

    color_11 = { 0.5, color_9 }

    function color_9(arg220, arg221) -- line: 2783
        -- upvalues:
        --  [1] FinisherAfterimage (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherEmit (copy)
        --  [4] FinisherShake (copy)

        FinisherAfterimage(arg220.Attacker, Color3.fromRGB(255, 160, 160))
        FinisherSound("Slash", arg220.Torso.Position, 1.1)
        FinisherEmit("Slice", arg220.Torso.CFrame, 0.08)
        local v1416 = CFrame.new(0, 0, -0.55) * CFrame.Angles(0, 0, -0.3141592653589793)
        local v1417 = arg220.Torso.CFrame * v1416
        local color_13, color_ret2_1 = Color3.new(1, 1, 1)
        local Part_11 = Instance.new("Part")
        Part_11.Anchored = true
        Part_11.CanCollide = false
        Part_11.CanQuery = false
        Part_11.CanTouch = false
        Part_11.CastShadow = false
        Part_11.Material = Enum.Material.Neon
        Part_11.Color = color_13
        Part_11.Size = Vector3.new(2.8, 0.07, 0.07)
        Part_11.CFrame = v1417
        Part_11.Transparency = color_ret2_1 or 0
        Part_11.Parent = workspace.Ignored
        arg221[Part_11] = { arg220.Torso, v1416 }
        arg220.Cut = Part_11
        arg220.Cleanups = arg220.Cleanups or {}
        table.insert(arg220.Cleanups, function() -- line: 2792
            -- upvalues:
            --  [1] Part_11 (copy)

            if Part_11.Parent then
                Part_11:Destroy()
            end
        end)
        FinisherShake(arg220.Torso.Position, 1.5, 0.15)
    end

    t_209 = { 0.53, color_9 }
    color_9 = {
        0.58,
        function(arg222) -- line: 2799
            -- upvalues:
            --  [1] FinisherEmit (copy)

            if arg222.IsAttacker then
                arg222.Root.CFrame = arg222.Motion * arg222.Stand * CFrame.new(0, 0, -arg222.Reach)
            end

            FinisherEmit("Crescent", arg222.Torso.CFrame)
        end
    }

    function v1338(arg223) -- line: 2805
        -- upvalues:
        --  [1] FinisherSound (copy)

        FinisherSound("Sheathe", arg223.Root.Position)
    end

    t_217 = { 1.2, v1338 }

    function v1338(arg224, arg225) -- line: 2808
        -- upvalues:
        --  [1] TweenService (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_Out (copy)
        --  [4] Debris (copy)
        --  [5] FinisherEmit (copy)
        --  [6] ImpalerBloodBurst (copy)
        --  [7] FinisherSound (copy)
        --  [8] FinisherShake (copy)

        local Position_14 = arg224.Torso.Position

        if arg224.Cut then
            arg224.Cut.Color = Color3.fromRGB(255, 40, 40)
            TweenService:Create(
                arg224.Cut,
                TweenInfo.new(0.5, EasingStyle_Quad, EasingDirection_Out),
                { Size = Vector3.new(4.5, 0.25, 0.25), Transparency = 1 }
            ):Play()
            Debris:AddItem(arg224.Cut, 0.55)
        end

        FinisherEmit("Nightmare", arg224.Torso.CFrame, 0.15)
        FinisherEmit(
            "wound",
            arg224.Torso.CFrame,
            0.7,
            arg224.Torso,
            arg225
        )
        ImpalerBloodBurst(Position_14, 26)
        FinisherSound("Impale", Position_14)
        FinisherShake(Position_14, 2.5, 0.3)
    end

    color_8.Events = { color_10, color_11, t_209, color_9, t_217, { 1.45, v1338 } }
    color_7.Severance = color_8
    color_8 = { Finish = 2.5, Distance = 4.5, Keys = nil, Path = nil, Events = nil }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_70.CheekHands
    color_11 = EasingStyle_Quad
    t_209 = { 0.25, color_9, color_11, EasingDirection_Out }
    color_9 = t_70.CheekHands
    color_11 = { 0.45, color_9 }
    color_9 = EasingStyle_Sine
    v1338 = EasingDirection_Out
    t_217 = { 0.6, t_70.Kiss, color_9, v1338 }
    color_9 = t_70.Kiss
    v1338 = { 0.72, color_9 }
    color_9 = t_70.BlowKiss
    v1348 = EasingStyle_Quad
    v1349 = EasingDirection_Out
    v1394 = t_70.BlowKiss
    t_233 = { 1.35, v1394 }
    v1394 = t_70.Cheer
    v1398 = EasingStyle_Quad
    local v1439 = EasingDirection_Out
    local t_253 = { 1.55, v1394, v1398, v1439 }
    v1394 = t_70.CheekHands
    v1398 = EasingStyle_Sine
    v1439 = EasingDirection_InOut
    local t_254 = { 1.75, v1394, v1398, v1439 }
    v1394 = t_70.Cheer
    v1398 = EasingStyle_Sine
    v1439 = { 1.95, v1394, v1398, EasingDirection_InOut }
    v1394 = t_15.Neutral
    color_8.Keys = {
        color_10,
        t_209,
        color_11,
        t_217,
        v1338,
        { 0.82, color_9, v1348, v1349 },
        t_233,
        t_253,
        t_254,
        v1439,
        { 2.5, v1394, EasingStyle_Sine, EasingDirection_InOut }
    }

    function color_8.Path(arg226, arg227) -- line: 2839
        -- upvalues:
        --  [1] EasingStyle_Sine (copy)
        --  [2] EasingDirection_Out (copy)
        --  [3] TweenService (copy)
        --  [4] ImpalerEase (copy)
        --  [5] EasingStyle_Quad (copy)
        --  [6] EasingDirection_In (copy)

        local v1446 = arg227.Launch.Position + Vector3.new(0, 3.2, 0)
        local v1447 = CFrame.new(v1446) * arg227.Front.Rotation

        if arg226 < 1 then
            return arg227.Launch
        end

        if arg226 < 1.5 then
            local v1448 = EasingStyle_Sine
            local v1449 = EasingDirection_Out
            local v1451 = TweenService:GetValue(math.clamp((arg226 - 1) / 0.5, 0, 1), v1448, v1449)
            local vec3_7 = Vector3.new(0, math.sin(arg226 * 14) * 0.12 * v1451, 0)
            local Launch_3 = arg227.Launch

            return Launch_3:Lerp(
                CFrame.new(arg227.Launch.Position:Lerp(v1446, v1451) + vec3_7) * arg227.Front.Rotation * CFrame.Angles(
                    0,
                    math.rad(720 * v1451),
                    0
                ),
                v1451
            )
        end

        if arg226 < 1.55 then
            return v1447 * CFrame.Angles(math.rad(math.sin((arg226 - 1.5) * 60) * 8), 0, 0)
        end

        if arg226 < 1.85 then
            return v1447:Lerp(
                arg227.GroundAt(arg227.Launch.Position),
                ImpalerEase((arg226 - 1.55) / 0.3, EasingStyle_Quad, EasingDirection_In)
            )
        end

        local cframe_462 = CFrame.new(
            0,
            math.sin(3.141592653589793 * math.clamp((arg226 - 1.85) / 0.2, 0, 1)) * 0.4,
            0
        )

        return cframe_462 * arg227.GroundAt(arg227.Launch.Position)
    end

    function color_9(arg228) -- line: 2856
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)

        local Head_1 = arg228.Attacker:FindFirstChild("Head")

        if Head_1 then
            FinisherEmit("love", Head_1.CFrame * CFrame.new(0, 1, 0), 0.25)
        end

        FinisherSound("CutePop", arg228.Root.Position, 1.6)
    end

    color_10 = { 0.25, color_9 }

    function color_9(arg229) -- line: 2863
        -- upvalues:
        --  [1] FinisherSound (copy)

        FinisherSound("CutePop", arg229.Root.Position, 1.9)
    end

    color_11 = { 0.62, color_9 }

    function color_9(arg230, arg231) -- line: 2866
        -- upvalues:
        --  [1] FinisherTrail (copy)
        --  [2] FinisherEmit (copy)
        --  [3] TweenService (copy)
        --  [4] EasingStyle_Sine (copy)
        --  [5] EasingDirection_InOut (copy)
        --  [6] Debris (copy)
        --  [7] FinisherSound (copy)

        local RightHand_1 = arg230.Attacker:FindFirstChild("RightHand")
        local v1464 = RightHand_1 and RightHand_1.Position or arg230.Root.Position
        local cframe_463 = CFrame.new(v1464)
        local color_14, color_ret2_2 = Color3.fromRGB(255, 120, 190)
        local Part_12 = Instance.new("Part")
        Part_12.Anchored = true
        Part_12.CanCollide = false
        Part_12.CanQuery = false
        Part_12.CanTouch = false
        Part_12.CastShadow = false
        Part_12.Material = Enum.Material.Neon
        Part_12.Color = color_14
        Part_12.Size = Vector3.new(0.6, 0.6, 0.6)
        Part_12.CFrame = cframe_463
        Part_12.Transparency = color_ret2_2 or 0
        Part_12.Parent = workspace.Ignored
        Part_12.Shape = Enum.PartType.Ball
        FinisherTrail(Part_12, 0.5, Color3.fromRGB(255, 150, 210))
        FinisherEmit(
            "love",
            Part_12.CFrame,
            0.3,
            Part_12,
            arg231
        )
        TweenService:Create(
            Part_12,
            TweenInfo.new(0.22, EasingStyle_Sine, EasingDirection_InOut),
            { CFrame = arg230.Torso.CFrame }
        ):Play()
        Debris:AddItem(Part_12, 0.25)
        FinisherSound("Whoosh", v1464, 1.8)
    end

    t_209 = { 0.82, color_9 }
    color_9 = {
        1.05,
        function(arg232, arg233) -- line: 2877
            -- upvalues:
            --  [1] FinisherEmit (copy)
            --  [2] FinisherSound (copy)

            FinisherEmit(
                "love",
                arg232.Torso.CFrame,
                0.5,
                arg232.Torso,
                arg233
            )
            FinisherSound("CutePop", arg232.Torso.Position, 1.2)
        end
    }

    function v1338(arg234) -- line: 2881
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherRing (copy)
        --  [3] FinisherFlash (copy)
        --  [4] FinisherSound (copy)
        --  [5] FinisherShake (copy)

        local Position_15 = arg234.Torso.Position
        local cframe_464 = CFrame.lookAt(Position_15, Position_15 + arg234.Stand.LookVector)
        FinisherEmit("HelloKitty", CFrame.new(Position_15))
        FinisherRing(
            cframe_464,
            0.5,
            6.5,
            0.35,
            Color3.fromRGB(255, 140, 200),
            0.3
        )
        FinisherRing(
            cframe_464 * CFrame.Angles(1.5707963267948966, 0, 0),
            0.5,
            5,
            0.4,
            Color3.new(1, 1, 1),
            0.2
        )
        FinisherFlash(Position_15, 0.35, Color3.fromRGB(255, 190, 225))
        FinisherSound("CutePop", Position_15, 1)
        FinisherSound("Punch", Position_15, 1.5)
        FinisherSound("Slam", Position_15, 1.8)
        FinisherShake(Position_15, 1.5, 0.25)
    end

    t_217 = { 1.55, v1338 }

    function v1338(arg235) -- line: 2893
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)

        local v1476 = arg235.Motion * arg235.GroundAt(arg235.Launch.Position)
        FinisherEmit("love", v1476, 0.2)
        FinisherSound("CutePop", v1476.Position, 0.8)
    end

    color_8.Events = { color_10, color_11, t_209, color_9, t_217, { 1.85, v1338 } }
    color_7.KittyKaboom = color_8
    color_8 = { Finish = 2.3, Distance = 1.6, Keys = nil, Path = nil, Events = nil }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_70.Grab
    color_11 = EasingStyle_Quad
    t_209 = { 0.3, color_9, color_11, EasingDirection_Out }
    color_9 = t_70.Grab
    color_11 = { 0.45, color_9 }
    color_9 = EasingStyle_Sine
    v1338 = EasingDirection_InOut
    t_217 = { 0.62, t_70.Squat, color_9, v1338 }
    color_9 = t_70.Bridge
    v1338 = EasingStyle_Sine
    v1348 = EasingDirection_In
    v1349 = { 1.18, color_9, v1338, v1348 }
    color_9 = t_70.Bridge
    v1338 = t_15.Neutral
    v1348 = EasingStyle_Sine
    v1394 = EasingDirection_InOut
    color_8.Keys = {
        color_10,
        t_209,
        color_11,
        t_217,
        v1349,
        { 1.65, color_9 },
        { 2.3, v1338, v1348, v1394 }
    }

    function color_8.Path(arg236, arg237) -- line: 2912
        -- upvalues:
        --  [1] ImpalerEase (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_Out (copy)
        --  [4] EasingStyle_Sine (copy)
        --  [5] EasingDirection_InOut (copy)
        --  [6] EasingDirection_In (copy)
        --  [7] TweenService (copy)

        local v1491 = arg237.Front * CFrame.Angles(0, 3.141592653589793, 0)
        local v1492 = arg237.Stand * CFrame.new(0, -0.8, 0)
        local v1493 = v1491 * CFrame.new(0, -0.3, 0)
        local v1495 = v1492 * CFrame.Angles(3.141592653589793, 0, 0) * v1492:ToObjectSpace(v1493)

        if arg236 < 0.3 then
            return arg237.Launch:Lerp(
                v1491,
                ImpalerEase(arg236 / 0.3, EasingStyle_Quad, EasingDirection_Out)
            )
        end

        if arg236 < 0.62 then
            return v1491:Lerp(
                v1493,
                ImpalerEase((arg236 - 0.3) / 0.32, EasingStyle_Sine, EasingDirection_InOut)
            )
        end

        if arg236 < 1.2 then
            local v1496 = EasingStyle_Sine
            local v1497 = EasingDirection_In
            local v1499 = TweenService:GetValue(
                math.clamp((arg236 - 0.62) / 0.58, 0, 1),
                v1496,
                v1497
            )

            return v1492 * CFrame.Angles(math.rad(180 * v1499), 0, 0) * v1492:ToObjectSpace(v1493)
        end

        if arg236 < 1.45 then
            return v1495 * CFrame.Angles(0, 0, (math.rad(math.sin((arg236 - 1.2) * 40) * 3)))
        end

        if arg236 < 1.8 then
            return v1495:Lerp(
                arg237.GroundAt((arg237.Stand * CFrame.new(0, 0, 2.8)).Position),
                ImpalerEase((arg236 - 1.45) / 0.35, EasingStyle_Quad, EasingDirection_In)
            )
        end

        return arg237.GroundAt((arg237.Stand * CFrame.new(0, 0, 2.8)).Position)
    end

    function color_9(arg238) -- line: 2932
        -- upvalues:
        --  [1] FinisherSound (copy)
        --  [2] FinisherShake (copy)

        FinisherSound("Punch", arg238.Torso.Position, 0.55)
        FinisherShake(arg238.Torso.Position, 0.8, 0.12)
    end

    color_10 = { 0.3, color_9 }

    function color_9(arg239) -- line: 2936
        -- upvalues:
        --  [1] FinisherSound (copy)

        FinisherSound("Whoosh", arg239.Torso.Position, 0.8)
    end

    color_11 = { 0.62, color_9 }

    function color_9(arg240) -- line: 2939
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherRing (copy)
        --  [3] FinisherSound (copy)
        --  [4] FinisherShake (copy)

        local Position_16 = (arg240.Motion * arg240.Floor(-1.6)).Position
        FinisherEmit("Root", CFrame.new(Position_16))
        FinisherEmit("Hit", CFrame.new(Position_16 + Vector3.new(0, 0.5, 0)))
        FinisherRing(
            CFrame.new(Position_16 + Vector3.new(0, 0.2, 0)) * CFrame.Angles(
                1.5707963267948966,
                0,
                0
            ),
            1,
            9,
            0.45,
            Color3.fromRGB(235, 225, 210),
            0.25
        )
        FinisherSound("Slam", Position_16)
        FinisherSound("RockBreak", Position_16)
        FinisherSound("Punch", Position_16, 0.7)
        FinisherShake(Position_16, 4.5, 0.45)
    end

    t_209 = { 1.2, color_9 }
    color_8.Events = {
        color_10,
        color_11,
        t_209,
        {
            1.45,
            function(arg241) -- line: 2949
                -- upvalues:
                --  [1] FinisherSound (copy)
                --  [2] FinisherEmit (copy)

                FinisherSound("RockHit", arg241.Torso.Position, 1.1)
                FinisherEmit("Hit", CFrame.new(arg241.Torso.Position))
            end
        }
    }
    color_7.Suplex = color_8
    color_8 = { Finish = 2.3, Distance = 7, Keys = nil, Path = nil, Events = nil }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_70.KneeUp
    color_11 = EasingStyle_Quad
    t_209 = { 0.38, color_9, color_11, EasingDirection_Out }
    color_9 = t_70.KneeUp
    color_11 = { 0.46, color_9 }
    color_9 = EasingStyle_Quad
    v1338 = EasingDirection_In
    t_217 = { 0.52, t_70.StompDown, color_9, v1338 }
    color_9 = t_70.StompDown
    v1338 = { 0.85, color_9 }
    color_9 = t_70.EarthRise
    v1348 = EasingStyle_Quad
    v1349 = EasingDirection_Out
    v1394 = t_70.EarthRise
    t_233 = { 1.5, v1394 }
    v1394 = t_15.Neutral
    v1398 = EasingStyle_Sine
    v1439 = EasingDirection_InOut
    color_8.Keys = {
        color_10,
        t_209,
        color_11,
        t_217,
        v1338,
        { 0.98, color_9, v1348, v1349 },
        t_233,
        { 2.3, v1394, v1398, v1439 }
    }

    function color_8.Path(arg242, arg243) -- line: 2968
        -- upvalues:
        --  [1] ImpalerEase (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_Out (copy)
        --  [4] EasingDirection_In (copy)

        local v1530 = arg243.GroundAt(arg243.Launch.Position) * CFrame.new(0, 0, -5.9) * CFrame.Angles(
            0,
            0.3490658503988659,
            0
        )

        if arg242 < 1 then
            return arg243.Launch
        end

        if arg242 < 1.1 then
            return arg243.Launch:Lerp(
                v1530,
                ImpalerEase((arg242 - 1) / 0.1, EasingStyle_Quad, EasingDirection_Out)
            )
        end

        if arg242 < 1.95 then
            return v1530 * CFrame.new(0, 0, (arg242 - 1.1) * 0.25)
        end

        if arg242 < 2.2 then
            return (v1530 * CFrame.new(0, 0, 0.21)):Lerp(
                arg243.GroundAt(arg243.Launch.Position),
                ImpalerEase((arg242 - 1.95) / 0.25, EasingStyle_Quad, EasingDirection_In)
            )
        end

        return arg243.GroundAt(arg243.Launch.Position)
    end

    function color_9(arg244) -- line: 2982
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherRing (copy)
        --  [3] FinisherSound (copy)
        --  [4] FinisherShake (copy)
        --  [5] FinisherSpike (copy)

        local Position_17 = (arg244.Motion * arg244.Floor(-0.6)).Position
        FinisherEmit("Root", CFrame.new(Position_17))
        FinisherRing(
            CFrame.new(Position_17 + Vector3.new(0, 0.2, 0)) * CFrame.Angles(
                1.5707963267948966,
                0,
                0
            ),
            1,
            8,
            0.4,
            Color3.fromRGB(220, 205, 185),
            0.25
        )
        FinisherSound("Slam", Position_17, 0.9)
        FinisherSound("RockBreak", Position_17)
        FinisherShake(Position_17, 3, 0.3)

        for index_15 = 1, 7 do
            task.delay(index_15 * 0.055, function() -- line: 2990
                -- upvalues:
                --  [1] index_15 (copy)
                --  [2] arg244 (copy)
                --  [3] FinisherSpike (ref)
                --  [4] FinisherSound (ref)

                local v1537 = 1.4 + index_15 * (arg244.Distance - 2.2) / 7
                local v1540 = arg244.Motion * arg244.Floor(
                    v1537,
                    (if index_15 % 2 == 0 then 1 else -1) * math.random(4, 9) / 10
                )
                FinisherSpike(
                    v1540,
                    index_15 * 0.45 + 2,
                    index_15 * 0.08 + 1,
                    -25,
                    0.12,
                    1.2 - index_15 * 0.05
                )

                if index_15 % 2 == 1 then
                    FinisherSound("RockHit", v1540.Position, index_15 * 0.05 + 0.9)
                end
            end)
        end
    end

    color_10 = { 0.52, color_9 }

    function color_9(arg245) -- line: 3001
        -- upvalues:
        --  [1] FinisherSpike (copy)
        --  [2] FinisherEmit (copy)
        --  [3] ImpalerBloodBurst (copy)
        --  [4] FinisherSound (copy)
        --  [5] FinisherShake (copy)

        local v1543 = arg245.Motion * arg245.Floor(arg245.Distance)
        local Position_18 = arg245.Torso.Position
        FinisherSpike(
            CFrame.new(v1543.Position) * arg245.Stand.Rotation,
            7.2,
            2.4,
            0,
            0.1,
            0.95
        )
        FinisherEmit("Root", v1543)
        ImpalerBloodBurst(Position_18 + Vector3.new(0, 1.5, 0), 22)
        FinisherSound("RockBreak", v1543.Position, 0.85)
        FinisherSound("Impale", Position_18)
        FinisherShake(Position_18, 3.5, 0.35)
    end

    color_11 = { 1, color_9 }

    function color_9(arg246) -- line: 3011
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)

        local v1547 = arg246.Motion * arg246.Floor(arg246.Distance)
        FinisherEmit("Hit", v1547 * CFrame.new(0, 2, 0))
        FinisherSound("RockHit", v1547.Position, 0.8)
    end

    t_209 = { 1.95, color_9 }
    color_8.Events = {
        color_10,
        color_11,
        t_209,
        {
            2.2,
            function(arg247) -- line: 3016
                -- upvalues:
                --  [1] FinisherSound (copy)
                --  [2] FinisherShake (copy)

                local v1551 = arg247.Motion * arg247.GroundAt(arg247.Launch.Position)
                FinisherSound("Punch", v1551.Position, 0.6)
                FinisherShake(v1551.Position, 1, 0.15)
            end
        }
    }
    color_7.Earthshatter = color_8
    color_8 = { Finish = 2.4, Distance = 2.2, Keys = nil, Modify = nil, Path = nil, Events = nil }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_70.NeckReach
    color_11 = EasingStyle_Quad
    t_209 = { 0.3, color_9, color_11, EasingDirection_Out }
    color_9 = t_70.Choke
    color_11 = EasingDirection_Out
    v1338 = { 0.55, color_9, EasingStyle_Quad, color_11 }
    color_9 = { 1.5, t_70.Choke }
    color_11 = t_70.Crush
    t_217 = EasingStyle_Quad
    v1348 = EasingDirection_Out
    v1349 = { 1.6, color_11, t_217, v1348 }
    color_11 = t_70.Crush
    t_217 = t_70.Toss
    v1348 = EasingStyle_Quad
    v1394 = EasingDirection_In
    t_233 = { 1.82, t_217, v1348, v1394 }
    t_217 = t_70.Toss
    v1348 = { 2, t_217 }
    t_217 = t_15.Neutral
    v1394 = EasingStyle_Sine
    v1398 = EasingDirection_InOut
    color_8.Keys = {
        color_10,
        t_209,
        v1338,
        color_9,
        v1349,
        { 1.68, color_11 },
        t_233,
        v1348,
        { 2.4, t_217, v1394, v1398 }
    }

    function color_8.Modify(arg248, arg249) -- line: 3037
        if arg248 > 0.6 and arg248 < 1.5 then
            arg249.RightShoulder = arg249.RightShoulder * CFrame.Angles(
                (math.random() - 0.5) * 0.025,
                0,
                (math.random() - 0.5) * 0.025
            )
        end
    end

    function color_8.Path(arg250, arg251) -- line: 3043
        -- upvalues:
        --  [1] ImpalerEase (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_Out (copy)
        --  [4] EasingDirection_In (copy)
        --  [5] TweenService (copy)

        local v1571 = arg251.Stand * CFrame.new(0.15, 1.7, -1.5) * CFrame.Angles(
            0,
            3.141592653589793,
            0
        ) * CFrame.Angles(0.3141592653589793, 0, 0)
        local v1572 = arg251.GroundAt((arg251.Stand * CFrame.new(-3.8, 0, -1.8)).Position, -90)

        if arg250 < 0.3 then
            return arg251.Launch:Lerp(
                arg251.Front,
                ImpalerEase(arg250 / 0.3, EasingStyle_Quad, EasingDirection_Out)
            )
        end

        if arg250 < 0.55 then
            return arg251.Front:Lerp(
                v1571,
                ImpalerEase((arg250 - 0.3) / 0.25, EasingStyle_Quad, EasingDirection_Out)
            )
        end

        if arg250 < 1.6 then
            return v1571 * CFrame.Angles(
                0,
                0,
                (math.rad(math.sin(arg250 * 20) * 6 * (1 - (arg250 - 0.55) / 1.05)))
            )
        end

        if arg250 < 1.68 then
            return v1571 * CFrame.Angles(-0.20943951023931956, 0, 0)
        end

        if arg250 < 2 then
            local v1573 = EasingStyle_Quad
            local v1574 = EasingDirection_In
            local v1576 = TweenService:GetValue(
                math.clamp((arg250 - 1.68) / 0.32, 0, 1),
                v1573,
                v1574
            )

            return CFrame.new(
                v1571.Position:Lerp(v1572.Position, v1576) + Vector3.new(
                    0,
                    math.sin(v1576 * 3.141592653589793) * 1.2,
                    0
                )
            ) * v1571.Rotation:Lerp(v1572.Rotation, v1576)
        end

        return v1572
    end

    function color_9(arg252) -- line: 3063
        -- upvalues:
        --  [1] FinisherSound (copy)

        FinisherSound("Punch", arg252.Torso.Position, 0.5)
    end

    color_10 = { 0.3, color_9 }

    function color_9(arg253, arg254) -- line: 3066
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherOrb (copy)

        local UpperTorso_1 = arg253.Attacker:FindFirstChild("UpperTorso")

        if UpperTorso_1 then
            FinisherEmit(
                "AtomicAura",
                UpperTorso_1.CFrame,
                1,
                UpperTorso_1,
                arg254
            )
        end

        FinisherEmit(
            "wound",
            arg253.Torso.CFrame * CFrame.new(0, 0.9, 0),
            1,
            arg253.Torso,
            arg254
        )
        FinisherSound("Charge", arg253.Torso.Position, 0.55)
        FinisherSound("Whoosh", arg253.Torso.Position, 0.5)

        if UpperTorso_1 then
            for index_16 = 0, 11 do
                task.delay(index_16 * 0.075 + 0.05, function() -- line: 3076
                    -- upvalues:
                    --  [1] arg253 (copy)
                    --  [2] FinisherOrb (ref)
                    --  [3] UpperTorso_1 (copy)

                    if arg253.Torso.Parent then
                        FinisherOrb(
                            arg253.Torso.Position,
                            UpperTorso_1,
                            Color3.fromRGB(200, 15, 30)
                        )
                    end
                end)
            end
        end
    end

    color_11 = { 0.55, color_9 }

    function color_9(arg255) -- line: 3084
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] ImpalerBloodBurst (copy)
        --  [3] FinisherFlash (copy)
        --  [4] FinisherSound (copy)
        --  [5] FinisherShake (copy)

        local v1587 = arg255.Torso.Position + Vector3.new(0, 0.8, 0)
        FinisherEmit("Blood", CFrame.new(v1587), 0.25)
        FinisherEmit("Nightmare", CFrame.new(v1587), 0.12)
        ImpalerBloodBurst(v1587, 18)
        FinisherFlash(v1587, 0.25, Color3.fromRGB(255, 120, 120))
        FinisherSound("HEADBREAK", v1587)
        FinisherShake(v1587, 2.5, 0.25)
    end

    t_209 = { 1.6, color_9 }
    color_9 = {
        1.82,
        function(arg256) -- line: 3093
            -- upvalues:
            --  [1] FinisherSound (copy)

            FinisherSound("Whoosh", arg256.Torso.Position, 0.9)
        end
    }

    function v1338(arg257) -- line: 3096
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherShake (copy)

        local v1593 = arg257.Motion * arg257.GroundAt(
            (arg257.Stand * CFrame.new(-3.8, 0, -1.8)).Position,
            -90
        )
        FinisherEmit("Hit", v1593)
        FinisherSound("Punch", v1593.Position, 0.6)
        FinisherShake(v1593.Position, 1, 0.15)
    end

    color_8.Events = { color_10, color_11, t_209, color_9, { 2, v1338 } }
    color_7.Bloodlust = color_8
    color_8 = { Finish = 2.2, Distance = 2.4, Keys = nil, Modify = nil, Path = nil, Events = nil }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_70.Guard
    color_11 = EasingStyle_Quad
    t_209 = { 0.3, color_9, color_11, EasingDirection_Out }
    color_9 = t_70.Guard
    color_11 = { 0.42, color_9 }
    color_9 = EasingStyle_Quad
    v1338 = EasingDirection_Out
    t_217 = { 0.7, t_70.PunchWindup, color_9, v1338 }
    color_9 = t_70.PunchWindup
    v1338 = { 1.18, color_9 }
    color_9 = t_70.PunchOut
    v1348 = EasingStyle_Quad
    v1349 = EasingDirection_In
    v1394 = t_70.PunchOut
    t_233 = { 1.65, v1394 }
    v1394 = t_15.Neutral
    v1398 = EasingStyle_Sine
    v1439 = EasingDirection_InOut
    color_8.Keys = {
        color_10,
        t_209,
        color_11,
        t_217,
        v1338,
        { 1.3, color_9, v1348, v1349 },
        t_233,
        { 2.2, v1394, v1398, v1439 }
    }

    function color_8.Modify(arg258, arg259) -- line: 3117
        if arg258 > 0.7 and arg258 < 1.18 then
            local v1609 = 0.012 + (arg258 - 0.7) * 0.05
            arg259.Waist = arg259.Waist * CFrame.Angles(
                (math.random() - 0.5) * v1609,
                (math.random() - 0.5) * v1609,
                0
            )
            arg259.RightShoulder = arg259.RightShoulder * CFrame.Angles(
                (math.random() - 0.5) * v1609,
                0,
                (math.random() - 0.5) * v1609
            )
        end
    end

    function color_8.Path(arg260, arg261) -- line: 3124
        -- upvalues:
        --  [1] ImpalerEase (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_Out (copy)

        if arg260 < 0.35 then
            return arg261.Launch:Lerp(
                arg261.Front,
                ImpalerEase(arg260 / 0.35, EasingStyle_Quad, EasingDirection_Out)
            )
        end

        if arg260 < 1.3 then
            return arg261.Front * CFrame.Angles(0, 0, (math.rad(math.sin(arg260 * 7) * 5)))
        end
    end

    function color_9(arg262, arg263) -- line: 3132
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] v2 (copy)
        --  [3] FinisherDarken (copy)
        --  [4] FinisherSound (copy)

        local RightHand_2 = arg262.Attacker:FindFirstChild("RightHand")

        if RightHand_2 then
            FinisherEmit(
                "electric",
                RightHand_2.CFrame,
                0.85,
                RightHand_2,
                arg263
            )
            FinisherEmit(
                "AtomicAura",
                RightHand_2.CFrame,
                0.85,
                RightHand_2,
                arg263
            )
        end

        if arg262.IsAttacker or arg262.Target == v2 then
            FinisherDarken(arg262.Root.Position, 0.85)
        end

        FinisherSound("Charge", arg262.Root.Position)
    end

    color_10 = { 0.42, color_9 }

    function color_9(arg264) -- line: 3143
        -- upvalues:
        --  [1] QuickRelease (copy)
        --  [2] FinisherTrail (copy)
        --  [3] FinisherAfterimage (copy)
        --  [4] FinisherEmit (copy)
        --  [5] FinisherRing (copy)
        --  [6] FinisherFlash (copy)
        --  [7] FinisherSound (copy)
        --  [8] FinisherShake (copy)

        local Position_20 = arg264.Torso.Position
        local LookVector_1 = (arg264.Motion * arg264.Stand).LookVector
        local cframe_469 = CFrame.lookAt(Position_20, Position_20 + LookVector_1)
        QuickRelease(
            arg264,
            LookVector_1 * 170 + Vector3.new(0, 18, 0),
            arg264.Stand.RightVector * 20
        )
        FinisherTrail(arg264.Torso, 1.4)
        FinisherAfterimage(arg264.Attacker, Color3.new(1, 1, 1))
        FinisherEmit("JudgmentBurst", CFrame.new(Position_20))
        FinisherRing(
            cframe_469,
            0.5,
            7,
            0.3,
            Color3.new(1, 1, 1),
            0.3
        )
        FinisherRing(
            cframe_469 * CFrame.new(0, 0, -3),
            0.5,
            10,
            0.45,
            Color3.fromRGB(190, 220, 255),
            0.22
        )
        FinisherRing(
            cframe_469 * CFrame.new(0, 0, -7),
            0.5,
            13,
            0.6,
            Color3.fromRGB(160, 200, 255),
            0.15
        )
        FinisherFlash(Position_20, 0.6)
        FinisherSound("Punch", Position_20, 0.7)
        FinisherSound("Slam", Position_20)
        FinisherSound("Thunder", Position_20, 0.7)
        FinisherSound("Whoosh", Position_20)
        FinisherShake(Position_20, 4.5, 0.4)
    end

    color_8.Events = { color_10, { 1.3, color_9 } }
    color_7.Haymaker = color_8
    color_8 = { Finish = 2, Distance = 2.3, Keys = nil, Modify = nil, Path = nil, Events = nil }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_15.Ready
    color_11 = EasingStyle_Sine
    t_209 = { 0.06, color_9, color_11, EasingDirection_Out }
    color_9 = t_15.KickWindup
    color_11 = EasingDirection_Out
    v1338 = { 0.35, color_9, EasingStyle_Quad, color_11 }
    color_9 = EasingStyle_Sine
    color_11 = EasingDirection_InOut
    t_217 = { 0.75, t_15.KickCharge, color_9, color_11 }
    color_9 = t_15.KickStrike
    color_11 = EasingStyle_Quad
    v1348 = EasingDirection_In
    v1349 = { 0.82, color_9, color_11, v1348 }
    color_9 = t_15.KickStrike
    color_11 = t_15.Ready
    v1348 = EasingStyle_Sine
    v1394 = EasingDirection_InOut
    t_233 = { 1.35, color_11, v1348, v1394 }
    color_11 = t_15.Neutral
    v1348 = EasingStyle_Sine
    v1394 = EasingDirection_InOut
    color_8.Keys = {
        color_10,
        t_209,
        v1338,
        t_217,
        v1349,
        { 1, color_9 },
        t_233,
        { 2, color_11, v1348, v1394 }
    }

    function color_8.Modify(arg265, arg266, arg267) -- line: 3176
        -- upvalues:
        --  [1] EasingStyle_Quad (copy)
        --  [2] EasingDirection_In (copy)
        --  [3] TweenService (copy)
        --  [4] EasingStyle_Sine (copy)
        --  [5] EasingDirection_InOut (copy)
        --  [6] EasingDirection_Out (copy)
        --  [7] SolveImpalerLeg (copy)

        if arg265 > 0.75 and arg265 < 0.98 then
            local v1643

            if arg265 < 0.82 then
                local v1640 = EasingStyle_Quad
                local v1641 = EasingDirection_In
                v1643 = TweenService:GetValue(
                    math.clamp((arg265 - 0.75) / 0.07, 0, 1),
                    v1640,
                    v1641
                )
            else
                local v1644 = EasingStyle_Sine
                local v1645 = EasingDirection_InOut
                v1643 = 1 - TweenService:GetValue(
                    math.clamp((arg265 - 0.88) / 0.1, 0, 1),
                    v1644,
                    v1645
                )
            end

            local v1647 = EasingStyle_Quad
            local v1648 = EasingDirection_Out
            local v1650 = TweenService:GetValue(
                math.clamp((arg265 - 0.82) / 0.06, 0, 1),
                v1647,
                v1648
            )
            local v1651 = arg267.Root.CFrame
            local v1654 = arg267.Motion:PointToWorldSpace(
                arg267.Start.Position - arg267.Stand.LookVector * 0.55 + Vector3.new(0, 0.15, 0)
            ) + Vector3.new(0, 1.7, 0) * v1650 + v1651.LookVector * 0.6 * v1650
            local v1657, v1658 = SolveImpalerLeg(
                arg267.Motors,
                arg266.Root,
                v1651:PointToObjectSpace(v1654),
                arg267.Foot.Size.Y
            )
            arg266.RightHip = arg266.RightHip:Lerp(v1657, v1643)
            arg266.RightKnee = arg266.RightKnee:Lerp(v1658, v1643)
        end
    end

    function color_8.Path(arg268, arg269) -- line: 3193
        if arg268 < 0.82 then
            return arg269.Launch
        end
    end

    function color_9(arg270) -- line: 3199
        -- upvalues:
        --  [1] FinisherSound (copy)

        FinisherSound("Kick", arg270.Torso.Position)
    end

    color_10 = { 0.62, color_9 }

    function color_9(arg271) -- line: 3202
        -- upvalues:
        --  [1] Debris (copy)
        --  [2] FinisherEmit (copy)
        --  [3] FinisherSound (copy)
        --  [4] FinisherShake (copy)

        local Position_21 = arg271.Torso.Position
        local LookVector_2 = (arg271.Motion * arg271.Stand).LookVector

        if arg271.IsAttacker then
            local QuickFinisher_1 = arg271.Root:FindFirstChild("QuickFinisher")

            for _, val_39 in ipairs({ "ImpalerPosition", "ImpalerOrientation" }) do
                local v1664 = QuickFinisher_1

                if v1664 then
                    v1664 = QuickFinisher_1:FindFirstChild(val_39)
                end

                if v1664 then
                    v1664.Enabled = false
                end
            end

            local v1665 = LookVector_2 * 135 + Vector3.new(0, 50, 0)

            for _, val_40 in ipairs(arg271.Target:GetChildren()) do
                if val_40:IsA("BasePart") and not val_40.Anchored then
                    val_40.AssemblyLinearVelocity = v1665
                end
            end

            arg271.Torso.AssemblyAngularVelocity = arg271.Stand.RightVector * -25
        end

        local Attachment_5 = Instance.new("Attachment")
        Attachment_5.Position = Vector3.new(0, 0.8, 0)
        Attachment_5.Parent = arg271.Torso
        local Attachment_6 = Instance.new("Attachment")
        Attachment_6.Position = Vector3.new(0, -0.8, 0)
        Attachment_6.Parent = arg271.Torso
        local Trail_2 = Instance.new("Trail")
        Trail_2.Attachment0 = Attachment_5
        Trail_2.Attachment1 = Attachment_6
        Trail_2.Lifetime = 0.35
        Trail_2.LightEmission = 1
        Trail_2.FaceCamera = true
        Trail_2.Color = ColorSequence.new(Color3.new(1, 1, 1))
        Trail_2.Transparency = NumberSequence.new(0.2, 1)
        Trail_2.WidthScale = NumberSequence.new(1, 0)
        Trail_2.Parent = arg271.Torso
        Debris:AddItem(Trail_2, 1.6)
        Debris:AddItem(Attachment_5, 1.6)
        Debris:AddItem(Attachment_6, 1.6)
        FinisherEmit("Hit", CFrame.new(Position_21))
        FinisherSound("Punch", Position_21, 0.85)
        FinisherSound("Slam", Position_21, 1.3)
        FinisherSound("Whoosh", Position_21, 1.1)
        FinisherShake(Position_21, 3, 0.3)
    end

    color_8.Events = { color_10, { 0.82, color_9 } }
    color_7.Flinger = color_8
    color_8 = { Finish = 3.3, Distance = 3, Keys = nil, Modify = nil, Path = nil, Events = nil }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_15.Ready
    color_11 = EasingStyle_Sine
    t_209 = { 0.12, color_9, color_11, EasingDirection_Out }
    color_9 = t_131.Draw
    color_11 = EasingDirection_Out
    v1338 = { 0.32, color_9, EasingStyle_Quad, color_11 }
    color_9 = EasingStyle_Quad
    color_11 = EasingDirection_Out
    t_217 = { 0.62, t_131.Raise, color_9, color_11 }
    color_9 = t_131.Pull
    color_11 = EasingStyle_Sine
    v1348 = EasingDirection_InOut
    v1349 = { 0.95, color_9, color_11, v1348 }
    color_9 = t_131.PullHigh
    color_11 = EasingStyle_Sine
    v1348 = EasingDirection_InOut
    v1394 = t_15.Windup
    t_233 = EasingStyle_Quad
    v1398 = EasingDirection_Out
    v1439 = { 1.6, v1394, t_233, v1398 }
    v1394 = t_15.Windup
    t_233 = { 1.68, v1394 }
    v1394 = t_15.ThrustMid
    v1398 = EasingStyle_Quad
    t_253 = EasingDirection_In
    t_254 = { 1.773, v1394, v1398, t_253 }
    v1394 = t_15.Thrust
    v1398 = { 1.82, v1394 }
    v1394 = t_15.Hold
    t_253 = { 2.02, v1394, EasingStyle_Sine, EasingDirection_Out }
    color_8.Keys = {
        color_10,
        t_209,
        v1338,
        t_217,
        v1349,
        { 1.42, color_9, color_11, v1348 },
        v1439,
        t_233,
        t_254,
        v1398,
        t_253,
        { 2.55, t_15.HoldHigh, EasingStyle_Sine, EasingDirection_InOut },
        { 2.85, t_15.HoldHigh },
        { 3.3, t_15.Neutral, EasingStyle_Sine, EasingDirection_InOut }
    }

    function color_8.Modify(arg272, arg273) -- line: 3267
        if arg272 > 0.95 and arg272 < 1.5 then
            local v1692 = 0.02 + (arg272 - 0.95) * 0.05
            arg273.LeftShoulder = arg273.LeftShoulder * CFrame.Angles(
                (math.random() - 0.5) * v1692,
                0,
                (math.random() - 0.5) * v1692
            )
        end
    end

    function color_8.Path(arg274, arg275) -- line: 3273
        -- upvalues:
        --  [1] VoidImpale (copy)
        --  [2] EasingStyle_Sine (copy)
        --  [3] EasingDirection_InOut (copy)
        --  [4] TweenService (copy)
        --  [5] ImpalerEase (copy)
        --  [6] EasingStyle_Quad (copy)
        --  [7] EasingDirection_In (copy)
        --  [8] VoidLiveSword (copy)

        local v1694 = VoidImpale(arg275)
        local v1696 = CFrame.new(
            v1694.Position + Vector3.new(0, 1.7, 0) + arg275.Stand.LookVector * 0.7
        ) * arg275.Front.Rotation * CFrame.Angles(0.4363323129985824, 0, 0)
        local cframe_471 = CFrame.new(0, -0.35, 0)

        if arg274 < 0.45 then
            return arg275.Launch
        end

        if arg274 < 1.35 then
            local v1697 = EasingStyle_Sine
            local v1698 = EasingDirection_InOut
            local v1700 = TweenService:GetValue(
                math.clamp((arg274 - 0.45) / 0.9, 0, 1),
                v1697,
                v1698
            )
            local v1701 = math.sin(arg274 * 6) * 0.06 * v1700
            local v1702 = arg275.Start.Position:Lerp(v1696.Position, v1700)
            local cframe_472 = CFrame.new(
                v1702 + Vector3.new(v1701, math.sin(v1700 * 3.141592653589793) * 0.5, 0)
            )

            return cframe_472 * arg275.Start.Rotation:Lerp(v1696.Rotation, v1700) * cframe_471
        end

        if arg274 < 1.62 then
            return (v1696 + Vector3.new(0, math.sin((arg274 - 1.35) * 9) * 0.08, 0)) * cframe_471
        end

        if arg274 < 1.82 then
            return (v1696 + Vector3.new(0, 0.05224326, 0)):Lerp(
                v1694,
                ImpalerEase((arg274 - 1.62) / 0.2, EasingStyle_Quad, EasingDirection_In)
            ) * cframe_471
        end

        local v1705 = 1 - math.exp(-(arg274 - 1.82) / 0.04)
        local v1706 = VoidLiveSword(arg275)

        return (v1706 * arg275.VoidRelative):Lerp(v1706 * arg275.VoidPushed, v1705) * cframe_471
    end

    function color_9(arg276) -- line: 3295
        -- upvalues:
        --  [1] v999 (copy)
        --  [2] GetVoidGrip (copy)
        --  [3] Debris (copy)
        --  [4] TweenService (copy)
        --  [5] EasingStyle_Quad (copy)
        --  [6] EasingDirection_Out (copy)
        --  [7] VoidEmitOn (copy)
        --  [8] FinisherEmit (copy)
        --  [9] FinisherSound (copy)

        local RightHand_3 = arg276.Attacker:FindFirstChild("RightHand")

        if not RightHand_3 or not v999 then
            return
        end

        local v1710 = GetVoidGrip(arg276.Attacker)
        local v1711 = v999:Clone()
        v1711.Transparency = 1
        v1711.CFrame = RightHand_3.CFrame * v1710
        local Weld = Instance.new("Weld")
        Weld.Part0 = RightHand_3
        Weld.Part1 = v1711
        Weld.C0 = v1710
        Weld.Parent = v1711
        v1711.Parent = workspace.Ignored
        Debris:AddItem(v1711, 3.2)
        arg276.VoidBlade = v1711
        arg276.Cleanups = arg276.Cleanups or {}
        table.insert(arg276.Cleanups, function() -- line: 3313
            -- upvalues:
            --  [1] v1711 (copy)

            if v1711.Parent then
                v1711:Destroy()
            end
        end)
        local v1713 = TweenService
        local tweenInfo_21 = TweenInfo.new(0.3, EasingStyle_Quad, EasingDirection_Out)
        v1713:Create(v1711, tweenInfo_21, { Transparency = 0 }):Play()
        VoidEmitOn(v1711, 0.6)
        FinisherEmit("VoidCore", RightHand_3.CFrame)
        FinisherSound("VoidDraw", RightHand_3.Position)
    end

    color_10 = { 0.12, color_9 }

    function color_9(arg277, arg278) -- line: 3323
        -- upvalues:
        --  [1] FinisherSound (copy)
        --  [2] FinisherEmit (copy)
        --  [3] v2 (copy)
        --  [4] FinisherDarken (copy)
        --  [5] color_1 (copy)
        --  [6] RunService (copy)

        FinisherSound("VoidPull", arg277.Torso.Position)
        FinisherEmit(
            "VoidAura",
            arg277.Torso.CFrame,
            1.35,
            arg277.Torso,
            arg278
        )

        if arg277.IsAttacker or arg277.Target == v2 then
            FinisherDarken(arg277.Root.Position, 2.4)
        end

        local LeftHand = arg277.Attacker:FindFirstChild("LeftHand")

        if not LeftHand then
            return
        end

        local New_43 = Instance.new("Attachment")
        New_43.Parent = LeftHand
        local Attachment_7 = Instance.new("Attachment")
        Attachment_7.Parent = arg277.Torso
        local t_357 = {}
        local t_358 = { 0.55, 0.3, 0.1 }

        for key_46, val_41 in ipairs(t_358) do
            local Beam = Instance.new("Beam")
            Beam.Attachment0 = New_43
            Beam.Attachment1 = Attachment_7
            local New_45 = ColorSequence.new
            local v1718 = if key_46 ~= 3 then color_1 else Color3.fromRGB(235, 215, 255) or color_1
            Beam.Color = New_45(v1718)
            Beam.LightEmission = 1
            Beam.LightInfluence = 0
            Beam.FaceCamera = true
            Beam.Segments = 24
            Beam.Width0 = val_41
            Beam.Width1 = val_41 * 0.6
            Beam.Transparency = NumberSequence.new(
                {
                    NumberSequenceKeypoint.new(0, 0.25),
                    NumberSequenceKeypoint.new(0.5, 0.05),
                    NumberSequenceKeypoint.new(1, 0.35)
                }
            )
            Beam.Parent = New_43
            t_357[key_46] = Beam
        end

        local clockTime_4 = os.clock()
        local HeartbeatConnection_1 = nil
        HeartbeatConnection_1 = RunService.Heartbeat:Connect(function() -- line: 3355
            -- upvalues:
            --  [1] clockTime_4 (copy)
            --  [2] New_43 (copy)
            --  [3] Attachment_7 (copy)
            --  [4] HeartbeatConnection_1 (ref)
            --  [5] t_357 (copy)

            local v1720 = os.clock() - clockTime_4

            if v1720 > 1.37 or not New_43.Parent or not Attachment_7.Parent then
                HeartbeatConnection_1:Disconnect()
                New_43:Destroy()
                Attachment_7:Destroy()

                return
            end

            for key_47, val_42 in ipairs(t_357) do
                local v1721 = v1720 * (7 + key_47 * 2) + key_47
                local v1722 = if key_47 ~= 3 then 1.6 else 0.5
                val_42.CurveSize0 = math.sin(v1721) * v1722
                val_42.CurveSize1 = math.cos(v1721 * 1.3) * v1722
            end
        end)
    end

    color_11 = { 0.45, color_9 }

    function color_9(arg279) -- line: 3371
        -- upvalues:
        --  [1] FinisherSound (copy)

        FinisherSound("Whoosh", arg279.Torso.Position, 0.75)
    end

    t_209 = { 1.55, color_9 }
    color_9 = {
        1.66,
        function(arg280) -- line: 3374
            -- upvalues:
            --  [1] v1001 (copy)
            --  [2] v1002 (copy)
            --  [3] color_1 (copy)
            --  [4] Debris (copy)

            local VoidBlade = arg280.VoidBlade

            if not VoidBlade or not VoidBlade.Parent then
                return
            end

            local Attachment_8 = Instance.new("Attachment")
            Attachment_8.Position = v1001:Lerp(v1002, 0.25)
            Attachment_8.Parent = VoidBlade
            local Attachment_9 = Instance.new("Attachment")
            Attachment_9.Position = v1002
            Attachment_9.Parent = VoidBlade
            local Trail_3 = Instance.new("Trail")
            Trail_3.Attachment0 = Attachment_8
            Trail_3.Attachment1 = Attachment_9
            Trail_3.Lifetime = 0.18
            Trail_3.LightEmission = 1
            Trail_3.Color = ColorSequence.new(Color3.fromRGB(215, 175, 255), color_1)
            Trail_3.Transparency = NumberSequence.new(0.2, 1)
            Trail_3.Parent = VoidBlade
            Debris:AddItem(Trail_3, 0.45)
        end
    }

    function v1338(arg281, arg282) -- line: 3395
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherRing (copy)
        --  [3] color_1 (copy)
        --  [4] FinisherFlash (copy)
        --  [5] FinisherSound (copy)
        --  [6] FinisherShake (copy)
        --  [7] VoidCorrupt (copy)

        local v1728 = arg281.Torso.CFrame * CFrame.new(0, 0.1, -0.55)
        local Position_22 = v1728.Position
        local cframe_473 = CFrame.lookAt(
            Position_22,
            Position_22 + (arg281.Motion * arg281.Stand).LookVector
        )
        FinisherEmit(
            "VoidCore",
            v1728,
            nil,
            arg281.Torso,
            arg282
        )
        FinisherRing(
            cframe_473,
            0.5,
            6,
            0.35,
            color_1,
            0.25
        )
        FinisherRing(
            cframe_473 * CFrame.new(0, 0, -1.5),
            0.5,
            8,
            0.45,
            Color3.fromRGB(215, 175, 255),
            0.15
        )
        FinisherFlash(Position_22, 0.3, Color3.fromRGB(205, 165, 255))
        FinisherSound("VoidStab", Position_22)
        FinisherSound("VoidBurst", Position_22)
        FinisherSound("Slam", Position_22, 0.6)
        FinisherShake(Position_22, 3, 0.3)
        VoidCorrupt(arg281, Position_22, arg282)
    end

    t_217 = { 1.82, v1338 }

    function v1338(arg283) -- line: 3409
        -- upvalues:
        --  [1] FinisherSound (copy)
        --  [2] FinisherEmit (copy)
        --  [3] VoidVanish (copy)

        local Position_23 = arg283.Torso.Position
        FinisherSound("VoidDissolve", Position_23)
        FinisherEmit("VoidCore", CFrame.new(Position_23))
        VoidVanish(arg283, Position_23)
    end

    function v1348(arg284) -- line: 3415
        -- upvalues:
        --  [1] VoidEmitOn (copy)
        --  [2] TweenService (copy)
        --  [3] EasingStyle_Quad (copy)
        --  [4] EasingDirection_In (copy)
        --  [5] FinisherSound (copy)

        local VoidBlade_1 = arg284.VoidBlade

        if not VoidBlade_1 or not VoidBlade_1.Parent then
            return
        end

        VoidEmitOn(VoidBlade_1, 0.8)
        TweenService:Create(
            VoidBlade_1,
            TweenInfo.new(0.25, EasingStyle_Quad, EasingDirection_In),
            { Transparency = 1 }
        ):Play()
        local PointLight = VoidBlade_1:FindFirstChildOfClass("PointLight")

        if PointLight then
            TweenService:Create(
                PointLight,
                TweenInfo.new(0.25, EasingStyle_Quad, EasingDirection_In),
                { Brightness = 0 }
            ):Play()
        end

        FinisherSound("VoidDissolve", VoidBlade_1.Position, 1.5)
    end

    color_8.Events = { color_10, color_11, t_209, color_9, t_217, { 2.32, v1338 }, { 2.9, v1348 } }
    color_7.Voidpierce = color_8
    color_8 = {
        Finish = 3.1,
        Distance = 3.5,
        FixedMotion = true,
        Keys = nil,
        Modify = nil,
        Path = nil,
        Update = nil,
        Events = nil
    }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_15.Ready
    color_11 = EasingStyle_Sine
    t_209 = { 0.08, color_9, color_11, EasingDirection_Out }
    color_9 = t_138.Reach
    color_11 = EasingDirection_Out
    v1338 = { 0.35, color_9, EasingStyle_Quad, color_11 }
    color_9 = EasingStyle_Sine
    color_11 = EasingDirection_InOut
    t_217 = { 1.15, t_138.Lift, color_9, color_11 }
    color_9 = t_138.Lift
    color_11 = { 1.6, color_9 }
    color_9 = t_138.Clench
    v1348 = EasingStyle_Quad
    v1349 = EasingDirection_Out
    v1394 = t_138.Clench
    t_233 = { 2.08, v1394 }
    v1394 = t_138.Crush
    v1398 = EasingStyle_Quad
    v1439 = EasingDirection_In
    t_253 = { 2.15, v1394, v1398, v1439 }
    v1394 = t_138.Crush
    v1398 = { 2.55, v1394 }
    v1394 = t_15.Neutral
    v1439 = EasingStyle_Sine
    t_254 = EasingDirection_InOut
    color_8.Keys = {
        color_10,
        t_209,
        v1338,
        t_217,
        color_11,
        { 1.75, color_9, v1348, v1349 },
        t_233,
        t_253,
        v1398,
        { 3.1, v1394, v1439, t_254 }
    }

    function color_8.Modify(arg285, arg286) -- line: 3446
        if arg285 > 1.75 and arg285 < 2.13 then
            local v1759 = 0.015 + (arg285 - 1.75) * 0.09
            arg286.RightShoulder = arg286.RightShoulder * CFrame.Angles(
                (math.random() - 0.5) * v1759,
                0,
                (math.random() - 0.5) * v1759
            )
            arg286.RightElbow = arg286.RightElbow * CFrame.Angles(
                (math.random() - 0.5) * v1759,
                0,
                0
            )
        end
    end

    function color_8.Path(arg287, arg288) -- line: 3453
        -- upvalues:
        --  [1] GravitySetup (copy)
        --  [2] EasingStyle_Sine (copy)
        --  [3] EasingDirection_InOut (copy)
        --  [4] TweenService (copy)
        --  [5] ImpalerEase (copy)
        --  [6] EasingStyle_Quad (copy)
        --  [7] EasingDirection_In (copy)

        local Hover = GravitySetup(arg288).Hover

        if arg287 < 0.3 then
            return arg288.Launch
        end

        if arg287 < 1.45 then
            local v1761 = EasingStyle_Sine
            local v1762 = EasingDirection_InOut
            local v1764 = TweenService:GetValue(
                math.clamp((arg287 - 0.3) / 1.15, 0, 1),
                v1761,
                v1762
            )
            local cframe_474 = CFrame.new(
                arg288.Launch.Position:Lerp(Hover.Position, v1764) + Vector3.new(
                    0,
                    math.sin(v1764 * 3.141592653589793) * 0.25,
                    0
                )
            )

            return cframe_474 * arg288.Launch.Rotation:Lerp(
                Hover.Rotation,
                ImpalerEase((arg287 - 0.3) / 0.9, EasingStyle_Sine, EasingDirection_InOut)
            )
        end

        if arg287 < 1.75 then
            return Hover + Vector3.new(0, math.sin((arg287 - 1.45) * 6) * 0.08, 0)
        end

        if arg287 < 2.15 then
            local v1766 = (arg287 - 1.75) / 0.4
            local randomValue_8 = math.random()
            local v1767 = Hover * CFrame.new(
                (Vector3.new(randomValue_8, math.random(), math.random()) - Vector3.new(0.5, 0.5, 0.5)) * 0.14 * v1766
            )
            local Angles_150 = CFrame.Angles
            local v1768 = EasingStyle_Quad
            local v1769 = EasingDirection_In

            return v1767 * Angles_150(
                math.rad(-10 * TweenService:GetValue(math.clamp(v1766, 0, 1), v1768, v1769)),
                0,
                0
            )
        end

        if not arg288.ConsumedClock then
            return Hover
        end

        return Hover:Lerp(
            GravitySetup(arg288).Ground,
            ImpalerEase(
                (os.clock() - arg288.ConsumedClock - 0.1) / 0.35,
                EasingStyle_Quad,
                EasingDirection_In
            )
        )
    end

    function color_8.Update(arg289, arg290) -- line: 3474
        -- upvalues:
        --  [1] GravitySetup (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_In (copy)
        --  [4] TweenService (copy)
        --  [5] New_31 (copy)
        --  [6] FinisherEmit (copy)
        --  [7] EasingStyle_Sine (copy)
        --  [8] EasingDirection_Out (copy)
        --  [9] FinisherVeil (copy)
        --  [10] EasingDirection_InOut (copy)

        local v1772 = GravitySetup(arg290)
        local v1773 = arg290.Motion:PointToWorldSpace(v1772.Center)
        local v1777

        if arg289 > 1.75 then
            local v1774 = EasingStyle_Quad
            local v1775 = EasingDirection_In
            v1777 = TweenService:GetValue(math.clamp((arg289 - 1.75) / 0.35, 0, 1), v1774, v1775) or 0
        else
            v1777 = 0
        end

        local v1778 = v1772.Parts or {}
        local v1779 = v1772.Frames or {}
        v1772.Parts = v1778
        v1772.Frames = v1779
        table.clear(v1778)
        table.clear(v1779)

        for key_48, val_43 in ipairs(v1772.Rocks) do
            local v1780 = New_31

            if arg289 >= val_43.Start and arg289 < 2.12 then
                if not val_43.Popped then
                    val_43.Popped = true

                    if key_48 % 2 == 1 then
                        FinisherEmit(
                            "GroundBurst",
                            CFrame.new(
                                v1773.X + math.cos(val_43.Angle) * val_43.Radius,
                                val_43.Base,
                                v1773.Z + math.sin(val_43.Angle) * val_43.Radius
                            )
                        )
                    end
                end

                local v1783 = EasingStyle_Sine
                local v1784 = EasingDirection_Out
                local v1786 = TweenService:GetValue(
                    math.clamp((arg289 - val_43.Start) / 1.1, 0, 1),
                    v1783,
                    v1784
                )
                local v1787 = val_43.Angle + (arg289 - val_43.Start) * 0.35
                local v1788 = val_43.Radius * (1 - 0.18 * v1786)
                local v1789 = v1773.X + math.cos(v1787) * v1788
                local v1791 = val_43.Base + val_43.Height * v1786 + math.sin(
                    arg289 * 2.2 + val_43.Angle
                ) * 0.12 * v1786
                local v1792 = Vector3.new(v1789, v1791, v1773.Z + math.sin(v1787) * v1788)
                v1788 = val_43.Tilt * CFrame.Angles(
                    val_43.Spin.X * arg289,
                    val_43.Spin.Y * arg289,
                    val_43.Spin.Z * arg289
                )

                if v1777 > 0 then
                    v1792 = v1792:Lerp(v1773, v1777)
                    v1788 *= CFrame.Angles(v1777 * 6, v1777 * 4, 0)
                    local v1793 = 1 - 0.8 * v1777

                    if math.abs(v1793 - (val_43.Shrink or 1)) > 0.03 then
                        val_43.Shrink = v1793
                        val_43.Part.Size = val_43.Size * v1793
                    end
                end

                v1780 = CFrame.new(v1792) * v1788
            end

            table.insert(v1778, val_43.Part)
            table.insert(v1779, v1780)
        end

        local v1794 = 0
        local v1795 = 0

        if arg289 > 0.35 and arg289 < 1.6 then
            local v1796 = EasingStyle_Sine
            local v1797 = EasingDirection_Out
            v1794 = 5.5 * TweenService:GetValue(math.clamp((arg289 - 0.35) / 1, 0, 1), v1796, v1797)
        elseif arg289 >= 1.6 and arg289 < 2.1 then
            local v1799 = EasingStyle_Quad
            local v1800 = EasingDirection_In
            v1794 = 5.5 - 1.3 * TweenService:GetValue(
                math.clamp((arg289 - 1.6) / 0.5, 0, 1),
                v1799,
                v1800
            )
        end

        local v1811

        if arg289 > 1.72 and arg289 < 2.04 then
            local v1802 = EasingStyle_Quad
            local v1803 = EasingDirection_Out
            v1795 = 3.6 * TweenService:GetValue(
                math.clamp((arg289 - 1.72) / 0.32, 0, 1),
                v1802,
                v1803
            )
        elseif arg289 >= 2.04 and arg289 < 2.1 then
            local v1805 = EasingStyle_Sine
            local v1806 = EasingDirection_Out
            local v1808 = 3.6 * (1 + 0.15 * TweenService:GetValue(
                math.clamp((arg289 - 2.04) / 0.06, 0, 1),
                v1805,
                v1806
            ))
            v1795 = v1808 + (math.random() - 0.5) * 0.12
        elseif arg289 >= 2.1 and arg289 < 2.2 then
            local EasingStyle_Quint = Enum.EasingStyle.Quint
            local v1809 = EasingDirection_In
            v1811 = 1 - TweenService:GetValue(
                math.clamp((arg289 - 2.1) / 0.1, 0, 1),
                EasingStyle_Quint,
                v1809
            )
            v1795 = 4.14 * v1811
            v1794 = 4.2 * v1811
        end

        v1811 = if arg290.Torso.Parent and arg289 < 1.8 then arg290.Torso.Position:Lerp(
            v1773,
            (math.clamp((arg289 - 1.65) / 0.15, 0, 1))
        ) else v1773
        local v1812 = CFrame.new(v1811) * CFrame.Angles(0, arg289 * 2, 0)

        if v1772.Pull and v1772.Pull.Parent then
            v1772.Pull.CFrame = CFrame.new(v1811)
        end

        local t_376 = { Lens = v1794, Shell = nil, Core = nil }
        t_376.Shell, t_376.Core = v1795 * 1.25, v1795

        for key_49, val_44 in pairs(t_376) do
            local v1813 = v1772[key_49]
            table.insert(v1778, v1813)

            if val_44 > 0.05 then
                if math.abs(val_44 - (v1772.Sizes[v1813] or 0)) > 0.02 then
                    v1772.Sizes[v1813] = val_44
                    v1813.Size = Vector3.new(1, 1, 1) * val_44
                end

                table.insert(v1779, v1812)
            else
                table.insert(v1779, New_31)
            end
        end

        if arg289 > 1.72 and arg289 < 2.2 and not _G.Reduce_Lag then
            if not v1772.Halo then
                v1772.Halo = Instance.new("Highlight")
                v1772.Halo.Adornee = v1772.Core
                v1772.Halo.FillTransparency = 1
                v1772.Halo.OutlineColor = Color3.fromRGB(170, 110, 255)
                v1772.Halo.OutlineTransparency = 0.1
                v1772.Halo.DepthMode = Enum.HighlightDepthMode.Occluded
                v1772.Halo.Parent = v1772.Folder
            end
        elseif v1772.Halo then
            v1772.Halo:Destroy()
            v1772.Halo = nil
        end

        if arg289 > 1.75 and arg289 < 2.12 then
            local v1815 = FinisherVeil
            local v1816 = EasingStyle_Sine
            local v1817 = EasingDirection_InOut
            v1815(
                arg290,
                0.85 * TweenService:GetValue(math.clamp((arg289 - 1.75) / 0.35, 0, 1), v1816, v1817)
            )
        end

        if v1772.Pull and v1772.Pull.Parent and v1777 > 0 then
            v1811 = 4.5 - 2.6 * v1777
            v1772.Pull.Size = Vector3.new(1, 1, 1) * v1811 * 2

            for key_50, val_45 in pairs(v1772.PullEmitters) do
                key_50.Lifetime = NumberRange.new(v1811 / val_45)
            end
        end

        workspace:BulkMoveTo(v1778, v1779, Enum.BulkMoveMode.FireCFrameChanged)
    end

    function color_9(arg291) -- line: 3585
        -- upvalues:
        --  [1] FinisherSound (copy)
        --  [2] GravitySetup (copy)

        FinisherSound(
            "GravityBuild",
            arg291.Motion:PointToWorldSpace(GravitySetup(arg291).Center),
            nil,
            arg291
        )
    end

    color_10 = { 0.15, color_9 }

    function color_9(arg292) -- line: 3588
        -- upvalues:
        --  [1] GravitySetup (copy)
        --  [2] FinisherSound (copy)

        local v1823 = GravitySetup(arg292)
        v1823.Drone = FinisherSound(
            "GravityDrone",
            arg292.Motion:PointToWorldSpace(v1823.Center),
            nil,
            arg292
        )

        if v1823.Drone then
            v1823.Drone.TimePosition = 0.75
        end
    end

    color_11 = { 0.25, color_9 }

    function color_9(arg293) -- line: 3595
        -- upvalues:
        --  [1] FinisherSound (copy)
        --  [2] GravitySetup (copy)

        FinisherSound(
            "RockBreak",
            (arg293.Motion * GravitySetup(arg293).Ground).Position,
            1.2,
            arg293
        )
    end

    t_209 = { 0.32, color_9 }
    _ = {}
    color_9 = {
        0.35,
        function(arg294) -- line: 3598
            -- upvalues:
            --  [1] GravitySetup (copy)
            --  [2] FinisherEmit (copy)

            local v1830 = GravitySetup(arg294)
            local v1832 = FinisherEmit(
                "GravityPull",
                CFrame.new(arg294.Motion:PointToWorldSpace(v1830.Center)),
                1.8
            )

            if not v1832 then
                return
            end

            v1830.Pull = v1832
            v1830.PullEmitters = {}

            for _, val_46 in ipairs(v1832:GetChildren()) do
                if val_46:IsA("ParticleEmitter") then
                    v1830.PullEmitters[val_46] = (val_46.Speed.Min + val_46.Speed.Max) / 2
                end
            end

            table.insert(arg294.Cleanups, function() -- line: 3611
                -- upvalues:
                --  [1] v1832 (copy)

                v1832:Destroy()
            end)
        end
    }

    function v1338(arg295) -- line: 3615
        -- upvalues:
        --  [1] v2 (copy)
        --  [2] FinisherDarken (copy)

        if arg295.IsAttacker or arg295.Target == v2 then
            FinisherDarken(arg295.Root.Position, 0.6)
        end
    end

    t_217 = { 1.6, v1338 }

    function v1338(arg296) -- line: 3620
        -- upvalues:
        --  [1] GravitySetup (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherShake (copy)

        local v1836 = arg296.Motion:PointToWorldSpace(GravitySetup(arg296).Center)
        FinisherSound("GravityCrush", v1836, 0.8, arg296)
        FinisherShake(v1836, 0.8, 0.35)
    end

    function v1348(arg297) -- line: 3625
        -- upvalues:
        --  [1] GravitySetup (copy)
        --  [2] FinisherEmit (copy)

        local v1840 = arg297.Motion:PointToWorldSpace(GravitySetup(arg297).Center)
        FinisherEmit("GravityImplode", CFrame.new(v1840))
    end

    v1349 = { 2.02, v1348 }

    function v1348(arg298) -- line: 3629
        -- upvalues:
        --  [1] GravitySetup (copy)
        --  [2] FinisherRing (copy)
        --  [3] color_2 (copy)

        local v1845 = arg298.Motion:PointToWorldSpace(GravitySetup(arg298).Center)
        FinisherRing(
            CFrame.new(v1845) * CFrame.Angles(1.5707963267948966, 0, 0),
            3.8,
            0.2,
            0.14,
            color_2,
            0.18
        )
    end

    v1394 = { 2.06, v1348 }

    function v1348(arg299) -- line: 3633
        -- upvalues:
        --  [1] FinisherVeil (copy)
        --  [2] FinisherConsume (copy)

        FinisherVeil(arg299, 1)

        for _ = 1, 30 do
            if arg299.Stopped then
                return
            end

            if FinisherConsume(arg299, 0.01) then
                arg299.ConsumedClock = os.clock()

                return
            end

            task.wait(0.03)
        end

        FinisherVeil(arg299, 0)
    end

    t_233 = { 2.14, v1348 }

    function v1348(arg300) -- line: 3648
        -- upvalues:
        --  [1] GravitySetup (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherShake (copy)
        --  [4] FinisherFlash (copy)
        --  [5] FinisherEmit (copy)
        --  [6] TweenService (copy)
        --  [7] EasingStyle_Sine (copy)
        --  [8] EasingDirection_Out (copy)

        local v1851 = GravitySetup(arg300)
        local v1852 = arg300.Motion:PointToWorldSpace(v1851.Center)
        FinisherSound("SubImpact", v1852, nil, arg300)
        FinisherSound("Slam", v1852, 0.55, arg300)
        FinisherShake(v1852, 2.5, 0.35)
        FinisherFlash(v1852, 0.22, Color3.fromRGB(200, 170, 255))
        FinisherEmit("GravityResidue", CFrame.new(v1852))

        if v1851.Drone then
            TweenService:Create(
                v1851.Drone,
                TweenInfo.new(0.9, EasingStyle_Sine, EasingDirection_Out),
                { Volume = 0 }
            ):Play()
        end
    end

    color_8.Events = {
        color_10,
        color_11,
        t_209,
        color_9,
        t_217,
        { 1.72, v1338 },
        v1349,
        v1394,
        t_233,
        { 2.19, v1348 }
    }
    color_7.GravityCollapse = color_8
    color_8 = {
        Finish = 3,
        Distance = 4,
        FixedMotion = true,
        Keys = nil,
        Modify = nil,
        Path = nil,
        Update = nil,
        Events = nil
    }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = t_15.Ready
    color_11 = EasingStyle_Sine
    t_209 = { 0.08, color_9, color_11, EasingDirection_Out }
    color_9 = t_147.Summon
    color_11 = EasingDirection_Out
    v1338 = { 0.3, color_9, EasingStyle_Quad, color_11 }
    color_9 = { 0.42, t_147.Summon }
    color_11 = t_147.Raise
    t_217 = EasingStyle_Sine
    v1348 = EasingDirection_InOut
    v1349 = { 1.05, color_11, t_217, v1348 }
    color_11 = t_147.Raise
    t_217 = t_147.Grip
    v1348 = EasingStyle_Quad
    v1394 = EasingDirection_Out
    t_233 = { 1.42, t_217, v1348, v1394 }
    t_217 = t_147.Grip
    v1348 = { 1.92, t_217 }
    t_217 = t_147.Rip
    v1394 = EasingStyle_Quad
    v1398 = EasingDirection_In
    v1439 = { 2, t_217, v1394, v1398 }
    t_217 = t_147.Rip
    v1394 = { 2.45, t_217 }
    t_217 = t_15.Neutral
    v1398 = EasingStyle_Sine
    color_8.Keys = {
        color_10,
        t_209,
        v1338,
        color_9,
        v1349,
        { 1.25, color_11 },
        t_233,
        v1348,
        v1439,
        v1394,
        { 3, t_217, v1398, EasingDirection_InOut }
    }

    function color_8.Modify(arg301, arg302) -- line: 3679
        if arg301 > 1.42 and arg301 < 1.95 then
            local v1876 = 0.015 + (arg301 - 1.42) * 0.07
            arg302.RightShoulder = arg302.RightShoulder * CFrame.Angles(
                (math.random() - 0.5) * v1876,
                0,
                (math.random() - 0.5) * v1876
            )
            arg302.LeftShoulder = arg302.LeftShoulder * CFrame.Angles(
                (math.random() - 0.5) * v1876,
                0,
                (math.random() - 0.5) * v1876
            )
        end
    end

    function color_8.Path(arg303, arg304) -- line: 3686
        -- upvalues:
        --  [1] ChainSetup (copy)
        --  [2] EasingStyle_Sine (copy)
        --  [3] EasingDirection_InOut (copy)
        --  [4] TweenService (copy)
        --  [5] ImpalerEase (copy)
        --  [6] EasingStyle_Quad (copy)
        --  [7] EasingDirection_In (copy)

        local v1879 = ChainSetup(arg304)
        local Sky = v1879.Sky

        if arg303 < 0.3 then
            return arg304.Launch
        end

        if arg303 < 1.25 then
            local v1880 = EasingStyle_Sine
            local v1881 = EasingDirection_InOut
            local v1884 = TweenService:GetValue(
                math.clamp((arg303 - 0.3) / 0.95, 0, 1),
                v1880,
                v1881
            )

            return CFrame.new(arg304.Launch.Position:Lerp(Sky.Position, v1884)) * arg304.Launch.Rotation:Lerp(
                Sky.Rotation,
                ImpalerEase((arg303 - 0.3) / 0.7, EasingStyle_Sine, EasingDirection_InOut)
            )
        end

        if arg303 < 2 then
            local clampedValue_36 = math.clamp((arg303 - 1.3) / 0.65, 0, 1)
            local randomValue_10 = math.random()
            local v1886 = (Vector3.new(randomValue_10, math.random(), math.random()) - Vector3.new(0.5, 0.5, 0.5)) * 0.12 * clampedValue_36

            return Sky * CFrame.new(v1886 + Vector3.new(0, math.sin((arg303 - 1.25) * 5) * 0.06, 0))
        end

        if not arg304.ConsumedClock then
            return Sky
        end

        return Sky:Lerp(
            v1879.Ground,
            ImpalerEase(
                (os.clock() - arg304.ConsumedClock) / 0.4,
                EasingStyle_Quad,
                EasingDirection_In
            )
        )
    end

    function color_8.Update(arg305, arg306) -- line: 3704
        -- upvalues:
        --  [1] ChainSetup (copy)
        --  [2] t_161 (copy)
        --  [3] FinisherEmit (copy)
        --  [4] ImpalerBloodBurst (copy)
        --  [5] New_31 (copy)
        --  [6] FinisherSound (copy)
        --  [7] EasingStyle_Quad (copy)
        --  [8] EasingDirection_Out (copy)
        --  [9] TweenService (copy)
        --  [10] ChainPose (copy)

        local v1888 = ChainSetup(arg306)
        local v1889 = math.clamp(arg305 - (v1888.Last or arg305), 0, 0.1)
        v1888.Last = arg305
        local v1890 = v1888.Parts or {}
        local v1891 = v1888.Frames or {}
        v1888.Parts = v1890
        v1888.Frames = v1891
        table.clear(v1890)
        table.clear(v1891)
        local v1892 = arg306.Torso.Parent and arg306.Torso.CFrame or v1888.LastTorso or arg306.Motion * v1888.Sky
        v1888.LastTorso = v1892
        local v1893 = v1888.Ground.Y - 0.55

        if arg306.IsAttacker and arg305 >= 1.2 and arg305 < 2 and not v1888.Pulls then
            v1888.Pulls = {}

            for _, val_47 in ipairs(t_161) do
                local v1894 = val_47.Pull

                if v1894 then
                    v1894 = arg306.Target:FindFirstChild(val_47.Part)
                end

                if v1894 and v1894:IsA("BasePart") and not v1894.Anchored then
                    local Attachment_10 = Instance.new("Attachment")
                    Attachment_10.Name = "ChainPull"
                    Attachment_10.Parent = v1894
                    local AlignPosition = Instance.new("AlignPosition")
                    AlignPosition.Mode = Enum.PositionAlignmentMode.OneAttachment
                    AlignPosition.Attachment0 = Attachment_10
                    AlignPosition.MaxForce = 600
                    AlignPosition.Responsiveness = 30
                    AlignPosition.Position = v1894.Position
                    AlignPosition.Parent = v1888.Folder
                    table.insert(
                        v1888.Pulls,
                        { Align = AlignPosition, Attachment = Attachment_10, Offset = val_47.Pull }
                    )
                end
            end

            table.insert(arg306.Cleanups, function() -- line: 3735
                -- upvalues:
                --  [1] v1888 (copy)

                for _, val_48 in ipairs(v1888.Pulls) do
                    val_48.Attachment:Destroy()
                end
            end)
        end

        if v1888.Pulls and not v1888.PullsGone then
            if arg305 < 2 then
                for _, val_49 in ipairs(v1888.Pulls) do
                    val_49.Align.Position = v1892:PointToWorldSpace(val_49.Offset)
                end
            else
                v1888.PullsGone = true

                for _, val_50 in ipairs(v1888.Pulls) do
                    val_50.Align:Destroy()
                    val_50.Attachment:Destroy()
                end
            end
        end

        local v1896

        if v1888.Body then
            local v1895 = arg305 - v1888.RipTime
            local clampedValue_37 = math.clamp((arg305 - 2.65) / 0.3, 0, 1)
            v1896 = math.abs(clampedValue_37 - (v1888.PieceFade or -1)) > 0.04 and true

            if v1896 then
                v1888.PieceFade = clampedValue_37
            end

            for _, val_51 in pairs(v1888.Pieces) do
                local v1897 = val_51.Frame.Position

                if val_51.Torso then
                    val_51.Velocity += Vector3.new(0, -80, 0) * v1889
                    v1897 += val_51.Velocity * v1889
                    local clampedValue_38 = math.clamp(
                        (val_51.StartY - v1897.Y) / math.max(val_51.StartY - v1893 - 0.5, 0.1),
                        0,
                        1
                    )
                    local v1899 = val_51.Frame.Rotation * val_51.Spin

                    if v1897.Y <= v1893 + 0.5 then
                        v1897 = Vector3.new(v1897.X, v1893 + 0.5, v1897.Z)
                        val_51.Velocity = Vector3.new(0, 0, 0)
                        v1899 = val_51.Frame.Rotation:Lerp(v1888.Ground.Rotation, 0.35)

                        if not v1888.Landed then
                            v1888.Landed = true
                            local vec3_8 = Vector3.new(v1897.X, v1893, v1897.Z)
                            FinisherEmit("ChainImpact", CFrame.new(vec3_8))
                            ImpalerBloodBurst(
                                vec3_8 + Vector3.new(0, 0.6, 0),
                                if _G.Reduce_Lag then 6 else 12
                            )
                        end
                    else
                        v1899 = v1899:Lerp(v1888.Ground.Rotation, clampedValue_38 * 0.15)
                    end

                    val_51.Frame = CFrame.new(v1897) * v1899
                else
                    val_51.Velocity = val_51.Velocity * math.max(0, 1 - v1889 * 3)

                    if v1895 > 0.15 then
                        val_51.Velocity += Vector3.new(0, -50, 0) * v1889
                    end

                    v1897 += val_51.Velocity * v1889

                    if v1897.Y < v1893 + 0.3 then
                        v1897 = Vector3.new(v1897.X, v1893 + 0.3, v1897.Z)
                        val_51.Velocity = Vector3.new(0, 0, 0)
                    end

                    val_51.Frame = CFrame.new(v1897) * val_51.Frame.Rotation * val_51.Spin
                end

                for key_57, val_52 in ipairs(val_51.Parts) do
                    table.insert(v1890, val_52)
                    local v1904 = clampedValue_37 < 1 and val_51.Frame * val_51.Offsets[key_57] or New_31
                    table.insert(v1891, v1904)

                    if v1896 then
                        val_52.Transparency = math.max(val_51.Base[key_57], clampedValue_37)
                    end
                end

                if v1896 then
                    for _, val_53 in ipairs(val_51.Decals) do
                        val_53.Transparency = clampedValue_37
                    end
                end
            end
        end

        v1893 = Vector3.new(0, 0, 0)

        if arg305 > 1.35 and arg305 < 2 then
            v1896 = math.random()
            v1893 = (Vector3.new(v1896, math.random(), math.random()) - Vector3.new(0.5, 0.5, 0.5)) * 0.1
        end

        v1889 = arg305 > 2.15 and math.clamp((arg305 - 2.15) / 0.3, 0, 1) or 0
        local v1905 = math.abs(v1889 - (v1888.ChainFade or 0)) > 0.04 and true

        if v1905 then
            v1888.ChainFade = v1889
        end

        local v1908, v1921

        for _, val_54 in ipairs(v1888.Chains) do
            local Limb = val_54.Limb
            local v1906 = arg306.Motion:PointToWorldSpace(val_54.Anchor)

            if arg305 < Limb.Start or v1889 >= 1 then
                for _, val_55 in ipairs(val_54.Links) do
                    table.insert(v1890, val_55)
                    table.insert(v1891, New_31)
                end
            else
                local v1907 = v1888.Pieces[Limb.Group]

                if v1907 and v1907.Grip then
                    v1908 = v1907.Frame:PointToWorldSpace(v1907.Grip)
                else
                    local v1909 = arg306.Target:FindFirstChild(Limb.Part)
                    local v1910 = v1909 and v1909:IsA("BasePart") and v1909.CFrame:PointToWorldSpace(
                        Limb.Offset
                    ) or v1892:PointToWorldSpace(Limb.Rest)
                    v1908 = v1910
                end

                if not val_54.Erupted then
                    val_54.Erupted = true
                    FinisherEmit("ChainSparks", CFrame.new(v1908))
                    FinisherSound("ChainClank", v1908, 0.8 + math.random() * 0.4, arg306)
                end

                local v1913 = EasingStyle_Quad
                local v1914 = EasingDirection_Out
                local v1916 = TweenService:GetValue(
                    math.clamp((arg305 - Limb.Start) / 0.22, 0, 1),
                    v1913,
                    v1914
                )

                if v1916 >= 1 and not val_54.Landed and not Limb.Sky then
                    val_54.Landed = true
                    FinisherEmit("GroundBurst", CFrame.new(v1906))
                end

                if arg305 < 1.4 then
                    local v1918 = EasingStyle_Quad
                    local v1919 = EasingDirection_Out
                    v1921 = 0.5 * (1 - TweenService:GetValue(
                        math.clamp((arg305 - Limb.Start) / 0.35, 0, 1),
                        v1918,
                        v1919
                    )) or 0
                else
                    v1921 = 0
                end

                ChainPose(
                    val_54.Links,
                    v1908,
                    v1908:Lerp(v1906, v1916),
                    v1921,
                    v1893,
                    false,
                    v1890,
                    v1891
                )

                if v1905 then
                    for _, val_56 in ipairs(val_54.Links) do
                        val_56.Transparency = v1889
                    end
                end
            end
        end

        workspace:BulkMoveTo(v1890, v1891, Enum.BulkMoveMode.FireCFrameChanged)
    end

    function color_9(arg307) -- line: 3860
        -- upvalues:
        --  [1] FinisherSound (copy)

        FinisherSound("Charge", arg307.Torso.Position, 0.6, arg307)
    end

    color_10 = { 0.35, color_9 }

    function color_9(arg308) -- line: 3863
        -- upvalues:
        --  [1] FinisherSound (copy)
        --  [2] ChainSetup (copy)

        local v1927 = FinisherSound(
            "ChainErupt",
            arg308.Motion:PointToWorldSpace(ChainSetup(arg308).Sky.Position),
            nil,
            arg308
        )

        if v1927 then
            v1927.TimePosition = 0.4
        end
    end

    color_11 = { 1, color_9 }

    function color_9(arg309) -- line: 3869
        -- upvalues:
        --  [1] ChainSetup (copy)
        --  [2] FinisherSound (copy)

        ChainSetup(arg309).Tension = FinisherSound(
            "ChainTension",
            arg309.Torso.Position,
            nil,
            arg309
        )
    end

    t_209 = { 1.3, color_9 }
    color_9 = {
        1.6,
        function(arg310) -- line: 3872
            -- upvalues:
            --  [1] ChainSetup (copy)
            --  [2] FinisherSound (copy)

            ChainSetup(arg310).Rattle = FinisherSound(
                "ChainRattle",
                arg310.Torso.Position,
                1.1,
                arg310
            )
        end
    }

    function v1338(arg311) -- line: 3875
        -- upvalues:
        --  [1] FinisherSound (copy)

        FinisherSound("Whoosh", arg311.Torso.Position, 0.7, arg311)
    end

    t_217 = { 1.92, v1338 }

    function v1338(arg312) -- line: 3878
        -- upvalues:
        --  [1] ChainSetup (copy)
        --  [2] TweenService (copy)
        --  [3] EasingStyle_Quad (copy)
        --  [4] EasingDirection_Out (copy)
        --  [5] FinisherSound (copy)
        --  [6] FinisherShake (copy)
        --  [7] FinisherVeil (copy)
        --  [8] ChainDismember (copy)
        --  [9] FinisherConsume (copy)

        local v1936 = ChainSetup(arg312)
        local Position_25 = arg312.Torso.Position

        for _, val_57 in ipairs({ v1936.Tension, v1936.Rattle }) do
            TweenService:Create(
                val_57,
                TweenInfo.new(0.3, EasingStyle_Quad, EasingDirection_Out),
                { Volume = 0 }
            ):Play()
        end

        FinisherSound("ChainBreak", Position_25, nil, arg312)
        FinisherSound("HEADBREAK", Position_25, nil, arg312)
        FinisherShake(Position_25, 2, 0.25)
        FinisherVeil(arg312, 1)
        ChainDismember(arg312, v1936)

        for _ = 1, 30 do
            if arg312.Stopped then
                return
            end

            if FinisherConsume(arg312, 0.01) then
                arg312.ConsumedClock = os.clock()

                return
            end

            task.wait(0.03)
        end

        if v1936.Body then
            v1936.Body:Destroy()
            v1936.Body = nil
        end

        table.clear(v1936.Pieces)
        FinisherVeil(arg312, 0)
    end

    color_8.Events = { color_10, color_11, t_209, color_9, t_217, { 2, v1338 } }
    color_7.ChainReaction = color_8
    color_8 = {
        Finish = 2.4,
        Distance = 2.6,
        Reach = 5.4,
        FixedMotion = true,
        Keys = nil,
        Modify = nil,
        Path = nil,
        Events = nil
    }
    color_9 = t_15.Neutral
    color_10 = { 0, color_9 }
    color_9 = v1182.Brace
    color_11 = EasingStyle_Quad
    t_209 = { 0.1, color_9, color_11, EasingDirection_Out }
    color_9 = v1182.Brace
    color_11 = { 0.26, color_9 }
    color_9 = EasingStyle_Quad
    v1338 = EasingDirection_In
    t_217 = { 0.3, v1182.Dash, color_9, v1338 }
    color_9 = v1182.Side
    v1338 = EasingStyle_Quad
    v1348 = EasingDirection_Out
    v1349 = { 0.36, color_9, v1338, v1348 }
    color_9 = v1182.Side
    v1338 = v1182.Dash
    v1348 = EasingStyle_Quad
    v1394 = EasingDirection_In
    t_233 = { 0.58, v1338, v1348, v1394 }
    v1338 = v1182.Arrive
    v1348 = EasingStyle_Quad
    v1394 = EasingDirection_Out
    v1398 = { 0.62, v1338, v1348, v1394 }
    v1338 = v1182.Arrive
    v1348 = { 0.8, v1338 }
    v1338 = v1182.Chamber
    v1394 = EasingStyle_Sine
    v1439 = EasingDirection_InOut
    t_253 = { 1.05, v1338, v1394, v1439 }
    v1338 = v1182.Chamber
    v1394 = { 1.38, v1338 }
    v1338 = v1182.Strike
    v1439 = { 1.45, v1338, EasingStyle_Quad, EasingDirection_In }
    color_8.Keys = {
        color_10,
        t_209,
        color_11,
        t_217,
        v1349,
        { 0.54, color_9 },
        t_233,
        v1398,
        v1348,
        t_253,
        v1394,
        v1439,
        { 1.8, v1182.Strike },
        { 2.4, t_15.Neutral, EasingStyle_Sine, EasingDirection_InOut }
    }

    function color_8.Modify(arg313, arg314, arg315) -- line: 3926
        -- upvalues:
        --  [1] BlackFlashBody (copy)

        if arg313 > 0.08 and arg313 < 0.3 then
            arg314.Waist = arg314.Waist * CFrame.Angles(
                (math.random() - 0.5) * 0.025,
                (math.random() - 0.5) * 0.025,
                0
            )
            arg314.Neck = arg314.Neck * CFrame.Angles(
                (math.random() - 0.5) * 0.025 * 2,
                (math.random() - 0.5) * 0.025 * 2,
                0
            )
        elseif arg313 > 1.05 and arg313 < 1.38 then
            local v1964 = 0.02 + (arg313 - 1.05) * 0.08
            arg314.RightShoulder = arg314.RightShoulder * CFrame.Angles(
                (math.random() - 0.5) * v1964,
                0,
                (math.random() - 0.5) * v1964
            )
        end

        if arg313 >= 0.3 and arg313 < 1 then
            local v1968 = arg315.Root.CFrame:ToObjectSpace((BlackFlashBody(arg315, arg313)))

            if v1968.Position.Magnitude > 0.05 or v1968.LookVector.Z > -0.999 then
                local C0_7 = arg315.Motors.Root.C0
                arg314.Root = C0_7:Inverse() * v1968 * C0_7 * arg314.Root
            end
        end
    end

    function color_8.Path(arg316, arg317) -- line: 3944
        -- upvalues:
        --  [1] ImpalerEase (copy)
        --  [2] EasingStyle_Quad (copy)
        --  [3] EasingDirection_Out (copy)
        --  [4] EasingStyle_Sine (copy)
        --  [5] TweenService (copy)

        local v1969 = arg317.Front * CFrame.new(0, -0.9, 0)

        if arg316 < 0.3 then
            return arg317.Launch:Lerp(
                v1969,
                ImpalerEase(arg316 / 0.3, EasingStyle_Quad, EasingDirection_Out)
            )
        end

        if arg316 < 1.45 then
            local v1970 = EasingStyle_Sine
            local v1971 = EasingDirection_Out
            local v1973 = TweenService:GetValue(
                math.clamp((arg316 - 0.3) / 0.25, 0, 1),
                v1970,
                v1971
            )

            return v1969 * CFrame.new(0, 0.15 * v1973, 0) * CFrame.Angles(
                math.rad(-8 * v1973),
                0,
                0
            )
        end
    end

    function color_9(arg318, arg319) -- line: 3955
        -- upvalues:
        --  [1] FinisherFolder (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherEmit (copy)
        --  [4] color_6 (copy)
        --  [5] BlackFlashPulse (copy)
        --  [6] v2 (copy)
        --  [7] BlackFlashGrade (copy)
        --  [8] BlackFlashOverlay (copy)
        --  [9] FinisherShake (copy)

        local v1976 = FinisherFolder(arg318, "BlackFlash")
        arg318.BlackFlashFolder = v1976
        local Position_26 = arg318.Root.Position
        FinisherSound("BlackFlashOn", Position_26, 1, arg318)
        FinisherSound("BlackFlashSlow", Position_26, 1.15, arg318)
        FinisherSound("BlackFlashGlitch", Position_26, 1, arg318)
        local UpperTorso_2 = arg318.Attacker:FindFirstChild("UpperTorso")

        if UpperTorso_2 then
            local v1977 = FinisherEmit(
                "BlackFlashAura",
                UpperTorso_2.CFrame,
                1.45,
                UpperTorso_2,
                arg319
            )

            if v1977 then
                v1977.Parent = v1976
            end

            local cframe_478 = CFrame.new(0, 0.05, 0.55)
            local v1978 = UpperTorso_2.CFrame * cframe_478
            local v1979 = color_6
            local Part_13 = Instance.new("Part")
            Part_13.Anchored = true
            Part_13.CanCollide = false
            Part_13.CanQuery = false
            Part_13.CanTouch = false
            Part_13.CastShadow = false
            Part_13.Material = Enum.Material.Neon
            Part_13.Color = v1979
            Part_13.Size = Vector3.new(0.14, 1.5, 0.08)
            Part_13.CFrame = v1978
            Part_13.Transparency = 0.15
            Part_13.Parent = workspace.Ignored
            local PointLight_1 = Instance.new("PointLight")
            PointLight_1.Color = color_6
            PointLight_1.Range = 7
            PointLight_1.Brightness = 2.5
            PointLight_1.Parent = Part_13
            Part_13.Parent = v1976
            arg319[Part_13] = { UpperTorso_2, cframe_478 }
            arg318.BlackFlashSpine = Part_13
        end

        BlackFlashPulse(arg318, Position_26)

        if arg318.IsAttacker or arg318.Target == v2 then
            arg318.BlackFlashGrade = BlackFlashGrade(arg318)
            BlackFlashOverlay(arg318, 0.35, 1)
        end

        FinisherShake(Position_26, 1, 0.2)
    end

    color_10 = { 0, color_9 }

    function color_9(arg320) -- line: 3986
        -- upvalues:
        --  [1] FinisherSound (copy)

        FinisherSound("BlackFlashDash", arg320.Root.Position, 1, arg320)
    end

    color_11 = { 0.26, color_9 }

    function color_9(arg321, _) -- line: 3989
        -- upvalues:
        --  [1] BlackFlashBody (copy)
        --  [2] BlackFlashSnapshot (copy)
        --  [3] BlackFlashTrail (copy)
        --  [4] FinisherTrail (copy)
        --  [5] color_6 (copy)
        --  [6] FinisherSound (copy)
        --  [7] v2 (copy)
        --  [8] BlackFlashOverlay (copy)

        local v1984, v1985 = BlackFlashBody(arg321, 0)
        local v1986 = BlackFlashSnapshot(arg321)
        BlackFlashTrail(
            arg321,
            v1986,
            v1984,
            v1985,
            if not _G.Reduce_Lag then 4 else 2,
            0
        )
        local UpperTorso_3 = arg321.Attacker:FindFirstChild("UpperTorso")

        if UpperTorso_3 then
            FinisherTrail(UpperTorso_3, 0.75, color_6)
        end

        FinisherSound("Whoosh", v1985.Position, 1.8, arg321)

        if arg321.IsAttacker or arg321.Target == v2 then
            BlackFlashOverlay(arg321, 0.14, 0.6)
        end
    end

    t_209 = { 0.3, color_9 }
    color_9 = {
        0.56,
        function(arg323) -- line: 4002
            -- upvalues:
            --  [1] BlackFlashBody (copy)
            --  [2] BlackFlashSnapshot (copy)
            --  [3] BlackFlashTrail (copy)
            --  [4] FinisherSound (copy)
            --  [5] v2 (copy)
            --  [6] BlackFlashOverlay (copy)

            local _, v1993, v1994 = BlackFlashBody(arg323, 0)
            local v1995 = BlackFlashSnapshot(arg323, v1993)
            BlackFlashTrail(
                arg323,
                v1995,
                v1993,
                v1994,
                if not _G.Reduce_Lag then 4 else 2,
                3
            )
            FinisherSound("BlackFlashDash", v1994.Position, 1.15, arg323)
            FinisherSound("BlackFlashGlitch", v1994.Position, 1.35, arg323)

            if arg323.IsAttacker or arg323.Target == v2 then
                BlackFlashOverlay(arg323, 0.14, 0.6)
            end
        end
    }

    function v1338(arg324) -- line: 4012
        -- upvalues:
        --  [1] BlackFlashBody (copy)
        --  [2] FinisherSound (copy)
        --  [3] FinisherShake (copy)

        local _, _, v2000 = BlackFlashBody(arg324, 0)

        if arg324.IsAttacker then
            arg324.Root.CFrame = v2000
            arg324.Root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        end

        local v2001 = v2000.Position - Vector3.new(0, 2.8, 0)
        FinisherSound("SubImpact", v2001, 1.7, arg324)
        FinisherShake(v2001, 1.2, 0.15)
    end

    t_217 = { 0.62, v1338 }

    function v1338(arg325, arg326) -- line: 4022
        -- upvalues:
        --  [1] FinisherEmit (copy)
        --  [2] FinisherTrail (copy)
        --  [3] color_6 (copy)
        --  [4] FinisherSound (copy)

        local RightHand_4 = arg325.Attacker:FindFirstChild("RightHand")

        if RightHand_4 then
            local v2004 = FinisherEmit(
                "BlackFlashCharge",
                RightHand_4.CFrame,
                0.5,
                RightHand_4,
                arg326
            )

            if v2004 and arg325.BlackFlashFolder then
                v2004.Parent = arg325.BlackFlashFolder
            end

            FinisherTrail(RightHand_4, 0.85, color_6)
        end

        FinisherSound("Charge", arg325.Root.Position, 2, arg325)
        FinisherSound("BlackFlashGlitch", arg325.Root.Position, 0.9, arg325)
    end

    function v1348(arg327) -- line: 4034
        -- upvalues:
        --  [1] BlackFlashSnapshot (copy)
        --  [2] BlackFlashGhost (copy)
        --  [3] t_168 (copy)

        if not _G.Reduce_Lag and arg327.BlackFlashFolder then
            local v2007 = BlackFlashSnapshot(arg327)
            local v2008 = -arg327.Root.CFrame.LookVector
            BlackFlashGhost(
                arg327.BlackFlashFolder,
                v2007,
                arg327.Root.CFrame + v2008 * 0.7,
                t_168[2],
                0.4,
                0,
                0.25
            )
            BlackFlashGhost(
                arg327.BlackFlashFolder,
                v2007,
                arg327.Root.CFrame + v2008 * 1.4,
                t_168[3],
                0.55,
                0,
                0.25
            )
        end
    end

    v1349 = { 1.41, v1348 }

    function v1348(arg328) -- line: 4044
        -- upvalues:
        --  [1] QuickRelease (copy)
        --  [2] FinisherEmit (copy)
        --  [3] ImpalerBloodBurst (copy)
        --  [4] FinisherSound (copy)
        --  [5] FinisherShake (copy)
        --  [6] TweenService (copy)
        --  [7] EasingStyle_Quad (copy)
        --  [8] EasingDirection_In (copy)
        --  [9] v2 (copy)
        --  [10] FinisherFlash (copy)
        --  [11] BlackFlashImpactFrame (copy)
        --  [12] BlackFlashOverlay (copy)
        --  [13] EasingDirection_Out (copy)

        local Position_27 = arg328.Torso.Position
        local v2011 = arg328.Motion * arg328.Stand
        local v2012 = -v2011.LookVector
        QuickRelease(arg328, v2012 * 110 + Vector3.new(0, 26, 0), v2011.RightVector * 18)
        FinisherEmit("BlackFlashImpact", CFrame.lookAt(Position_27, Position_27 + v2012))
        ImpalerBloodBurst(Position_27, 16)
        FinisherSound("BlackFlashBody", Position_27, 1, arg328)
        FinisherSound("BlackFlashCrack", Position_27, 0.9, arg328)
        FinisherSound("Punch", Position_27, 0.8, arg328)
        FinisherSound("BlackFlashBoom", Position_27, 1, arg328)
        FinisherSound("BlackFlashOff", Position_27, 1, arg328)
        FinisherShake(Position_27, 4.5, 0.4)

        if arg328.BlackFlashSpine then
            TweenService:Create(
                arg328.BlackFlashSpine,
                TweenInfo.new(0.5, EasingStyle_Quad, EasingDirection_In),
                { Transparency = 1 }
            ):Play()
        end

        if not arg328.IsAttacker and arg328.Target ~= v2 then
            FinisherFlash(Position_27, 0.45, Color3.fromRGB(255, 130, 140))

            return
        end

        BlackFlashImpactFrame(arg328)
        BlackFlashOverlay(arg328, 0.24, 0.7)
        local BlackFlashGrade_1 = arg328.BlackFlashGrade

        if BlackFlashGrade_1 and BlackFlashGrade_1.Parent then
            BlackFlashGrade_1.Brightness = 0.2
            BlackFlashGrade_1.Contrast = 0.5
            BlackFlashGrade_1.Saturation = 0.1
            BlackFlashGrade_1.TintColor = Color3.fromRGB(255, 150, 160)
            TweenService:Create(
                BlackFlashGrade_1,
                TweenInfo.new(0.6, EasingStyle_Quad, EasingDirection_Out),
                { Brightness = 0, Contrast = 0, Saturation = 0, TintColor = Color3.new(1, 1, 1) }
            ):Play()
        end
    end

    color_8.Events = {
        color_10,
        color_11,
        t_209,
        color_9,
        t_217,
        { 1, v1338 },
        v1349,
        { 1.45, v1348 }
    }
end
color_7["Black Flash"] = color_8
do
    local v2018 = color_7
    v1182 = FinisherVFX

    if v1182 then
        v1182 = FinisherVFX:FindFirstChild("ColdBlooded")
    end

    if v1182 then
        local g_require_1 = require(v1182)(
            {
                Folder = FinisherFolder,
                Ground = FinisherGround,
                Veil = FinisherVeil,
                Sound = FinisherSound,
                Emit = FinisherEmit,
                Shake = FinisherShake,
                Character = v2
            }
        )
        v2018["Cold Blooded"] = g_require_1
    end

    v1182 = FinisherVFX

    if v1182 then
        v1182 = FinisherVFX:FindFirstChild("Purrfection")
    end

    if v1182 then
        local g_require_2 = require(v1182)(
            {
                Folder = FinisherFolder,
                Veil = FinisherVeil,
                Consume = FinisherConsume,
                Sound = FinisherSound,
                Character = v2
            }
        )
        v2018.Purrfection = g_require_2
    end

    v1182 = FinisherVFX

    if v1182 then
        v1182 = FinisherVFX:FindFirstChild("LastWord")
    end

    if v1182 then
        local g_require_3 = require(v1182)(
            {
                Folder = FinisherFolder,
                Ground = FinisherGround,
                Veil = FinisherVeil,
                Sound = FinisherSound,
                Emit = FinisherEmit,
                Shake = FinisherShake,
                Flash = FinisherFlash,
                Darken = FinisherDarken,
                Trail = FinisherTrail,
                Blood = ImpalerBloodBurst,
                Character = v2
            }
        )
        v2018["Last Word"] = g_require_3
    end

    v1182 = FinisherVFX

    if v1182 then
        v1182 = FinisherVFX:FindFirstChild("AbyssalGrasp")
    end

    if v1182 then
        local g_require_4 = require(v1182)
        local t_441 = {
            Folder = FinisherFolder,
            Ground = FinisherGround,
            Veil = FinisherVeil,
            Consume = FinisherConsume,
            Sound = FinisherSound,
            Emit = FinisherEmit,
            Shake = FinisherShake,
            Flash = FinisherFlash,
            Darken = FinisherDarken,
            Ring = FinisherRing,
            Character = v2,
            Keys = nil
        }
        local t_443 = { 0, t_15.Neutral }
        local _ = {}
        local t_445 = { 0.08, t_15.Ready, EasingStyle_Sine, EasingDirection_Out }
        local _ = {}
        local t_447 = { 0.28, t_147.Summon, EasingStyle_Quad, EasingDirection_Out }
        local _ = {}
        local t_449 = { 0.42, t_147.Summon }
        local t_450 = { 0.72, t_147.Raise, EasingStyle_Sine, EasingDirection_InOut }
        local t_451 = { 1.02, t_147.Raise }
        local t_452 = { 1.14, t_147.Grip, EasingStyle_Quad, EasingDirection_Out }
        local t_453 = { 1.66, t_147.Grip }
        local t_454 = { 1.76, t_147.Rip, EasingStyle_Quad, EasingDirection_In }
        local t_455 = { 2.14, t_147.Rip }
        local _ = {}
        t_441.Keys = {
            t_443,
            t_445,
            t_447,
            t_449,
            t_450,
            t_451,
            t_452,
            t_453,
            t_454,
            t_455,
            { 2.5, t_15.Neutral, EasingStyle_Sine, EasingDirection_InOut }
        }
        g_require_4 = g_require_4(t_441)
        v2018["Abyssal Grasp"] = g_require_4
    end

    v1182 = FinisherVFX

    if v1182 then
        v1182 = FinisherVFX:FindFirstChild("BubblePop")
    end

    if v1182 then
        local g_require_5 = require(v1182)(
            {
                Folder = FinisherFolder,
                Veil = FinisherVeil,
                Consume = FinisherConsume,
                Sound = FinisherSound,
                Shake = FinisherShake,
                Character = v2
            }
        )
        v2018["Bubble Pop"] = g_require_5
    end

    v1182 = FinisherVFX

    if v1182 then
        v1182 = FinisherVFX:FindFirstChild("TeddyBonk")
    end

    if v1182 then
        local g_require_6 = require(v1182)(
            {
                Folder = FinisherFolder,
                Veil = FinisherVeil,
                Consume = FinisherConsume,
                Sound = FinisherSound,
                Shake = FinisherShake,
                Character = v2
            }
        )
        v2018["Teddy Bonk"] = g_require_6
    end

    v1182 = FinisherVFX

    if v1182 then
        v1182 = FinisherVFX:FindFirstChild("Cutesy")
    end

    if v1182 then
        local g_require_7 = require(v1182)(
            {
                Folder = FinisherFolder,
                Veil = FinisherVeil,
                Consume = FinisherConsume,
                Sound = FinisherSound,
                Character = v2
            }
        )
        v2018.Cutesy = g_require_7
    end

    v1182 = FinisherVFX

    if v1182 then
        v1182 = FinisherVFX:FindFirstChild("Savage")
    end

    if v1182 then
        local g_require_8 = require(v1182)(
            {
                Folder = FinisherFolder,
                Ground = FinisherGround,
                Veil = FinisherVeil,
                Sound = FinisherSound,
                Emit = FinisherEmit,
                Shake = FinisherShake,
                Flash = FinisherFlash,
                Trail = FinisherTrail,
                Character = v2
            }
        )
        v2018.Savage = g_require_8
    end

    local function PlayQuickFinisherVisuals(
        arg329,
        arg330,
        arg331,
        arg332,
        arg333,
        arg334
    ) -- line: 4194
        -- upvalues:
        --  [1] t_12 (copy)
        --  [2] v2018 (ref)
        --  [3] GetImpalerRig (copy)
        --  [4] v2 (copy)
        --  [5] RunService (copy)
        --  [6] SampleImpalerPose (copy)

        if t_12[arg330] then
            t_12[arg330]()
        end

        local v2046 = v2018[arg329]
        local v2047 = GetImpalerRig(arg330)
        local HumanoidRootPart_1 = arg330:FindFirstChild("HumanoidRootPart")
        local RightFoot_1 = arg330:FindFirstChild("RightFoot")
        local v2048 = arg331

        if v2048 then
            v2048 = arg331:FindFirstChild("UpperTorso")
        end

        if not v2046 or not v2047 or not HumanoidRootPart_1 or not RightFoot_1 or not v2048 then
            return
        end

        local t_462 = {}

        for key_63, val_58 in pairs(v2047) do
            t_462[key_63] = val_58.Transform
        end

        local v2049 = arg332 * CFrame.new(0, 0.7, -v2046.Distance)
        local v2050 = v2049 * CFrame.Angles(0, 3.141592653589793, 0)
        v2049 = arg334 or arg332.Y - 3
        local t_463 = {
            Attacker = arg330,
            Target = arg331,
            Torso = v2048,
            Root = HumanoidRootPart_1,
            Foot = RightFoot_1,
            Motors = v2047,
            Stand = arg332,
            Distance = v2046.Distance,
            Reach = v2046.Reach,
            IsAttacker = arg330 == v2,
            Start = v2048.CFrame,
            Launch = v2048.CFrame * CFrame.new(0, -0.35, 0),
            Front = v2050,
            Motion = CFrame.identity,
            GroundAt = nil
        }

        function t_463.GroundAt(arg335, arg336) -- line: 4230
            -- upvalues:
            --  [1] v2049 (copy)
            --  [2] v2050 (copy)

            return CFrame.new(arg335.X, v2049 + 0.55, arg335.Z) * v2050.Rotation * CFrame.Angles(
                math.rad(arg336 or 90),
                0,
                0
            )
        end

        function t_463.Ground(arg337, arg338) -- line: 4234
            -- upvalues:
            --  [1] t_463 (copy)
            --  [2] arg332 (copy)

            return t_463.GroundAt((arg332 * CFrame.new(0, 0, -arg337)).Position, arg338)
        end

        function t_463.Floor(arg339, arg340) -- line: 4237
            -- upvalues:
            --  [1] arg332 (copy)
            --  [2] v2049 (copy)

            local v2057 = arg332 * CFrame.new(arg340 or 0, 0, -arg339)

            return CFrame.new(v2057.X, v2049, v2057.Z) * arg332.Rotation
        end

        local v2058 = 0
        local SteppedConnection_1 = nil

        local function Stop_1() --[[ Stop ]] -- line: 4246
            -- upvalues:
            --  [1] t_12 (ref)
            --  [2] arg330 (copy)
            --  [3] Stop_1 (copy)
            --  [4] t_463 (copy)
            --  [5] SteppedConnection_1 (ref)
            --  [6] v2047 (copy)
            --  [7] t_462 (copy)

            if t_12[arg330] ~= Stop_1 then
                return
            end

            t_12[arg330] = nil
            t_463.Stopped = true
            SteppedConnection_1:Disconnect()

            for key_64, val_59 in pairs(v2047) do
                local v2060 = t_462[key_64] or CFrame.identity
                val_59.Transform = v2060
            end

            local v2061 = ipairs
            local v2062 = t_463.Cleanups or {}

            for _, val_60 in v2061(v2062) do
                task.spawn(val_60)
            end
        end

        local t_464 = {}
        t_12[arg330] = Stop_1
        local v2063 = false
        SteppedConnection_1 = RunService.Stepped:Connect(function() -- line: 4262
            -- upvalues:
            --  [1] arg333 (copy)
            --  [2] v2046 (copy)
            --  [3] arg330 (copy)
            --  [4] HumanoidRootPart_1 (copy)
            --  [5] t_463 (copy)
            --  [6] Stop_1 (copy)
            --  [7] v2063 (ref)
            --  [8] arg332 (copy)
            --  [9] v2058 (ref)
            --  [10] t_464 (copy)
            --  [11] SampleImpalerPose (ref)
            --  [12] v2047 (copy)

            local v2064 = workspace:GetServerTimeNow() - arg333

            if v2064 >= v2046.Finish or not arg330.Parent or not HumanoidRootPart_1.Parent then
                local v2065 = t_463
                v2065.Completed = v2064 >= v2046.Finish
                Stop_1()

                return
            end

            if v2064 < 0 then
                return
            end

            if not v2046.FixedMotion or not v2063 then
                t_463.Motion = HumanoidRootPart_1.CFrame * arg332:Inverse()
                v2063 = true
            end

            local Events = v2046.Events

            while true do
                if not Events[v2058 + 1] or not (v2064 >= Events[v2058 + 1][1]) then
                    break
                end

                v2058 += 1
                task.spawn(Events[v2058][2], t_463, t_464)
            end

            local v2069, v2070, v2071 = SampleImpalerPose(v2064, v2046.Keys)
            local t_465 = {}

            for key_66, _ in pairs(v2047) do
                local v2072 = v2069[key_66] or CFrame.identity
                local v2073 = v2070[key_66] or CFrame.identity
                t_465[key_66] = v2072:Lerp(v2073, v2071)
            end

            if v2046.Modify then
                v2046.Modify(v2064, t_465, t_463)
            end

            if v2046.Update and not t_463.UpdateFailed then
                t_463.UpdateFailed = not pcall(v2046.Update, v2064, t_463)
            end

            local clampedValue_42 = math.clamp(
                math.min(v2064 / 0.06, (v2046.Finish - v2064) / 0.3),
                0,
                1
            )

            for key_67, val_62 in pairs(v2047) do
                val_62.Transform = val_62.Transform:Lerp(t_465[key_67], clampedValue_42)
            end

            for key_68, val_63 in pairs(t_464) do
                if key_68.Parent and val_63[1].Parent then
                    key_68.CFrame = val_63[1].CFrame * val_63[2]
                else
                    t_464[key_68] = nil
                end
            end

            if t_463.IsAttacker then
                local v2077 = HumanoidRootPart_1:FindFirstChild("QuickFinisher")
                v2070 = v2077

                if v2070 then
                    v2070 = v2077:FindFirstChild("ImpalerPosition")
                end

                v2069 = v2077

                if v2069 then
                    v2069 = v2077:FindFirstChild("ImpalerOrientation")
                end

                v2077 = v2070 and v2069 and v2070.Enabled and v2046.Path(v2064, t_463)

                if v2077 then
                    v2077 = t_463.Motion * v2077
                    v2070.Position = v2077.Position
                    v2069.CFrame = v2077.Rotation
                end
            end
        end)
    end

    v1090 = { __mode = "k" }
    local t_466 = setmetatable({}, v1090)

    local function v2093(arg341, arg342, arg343, ...) -- line: 4324
        -- upvalues:
        --  [1] ReplicatedStorage (copy)
        --  [2] Debris (copy)
        --  [3] t_466 (copy)
        --  [4] v2018 (ref)
        --  [5] v2 (copy)
        --  [6] PlayQuickFinisherVisuals (copy)
        --  [7] PlayImpalerVisuals (copy)
        --  [8] v75 (ref)
        --  [9] t_37 (copy)
        --  [10] v71 (ref)
        --  [11] v74 (ref)
        --  [12] v72 (ref)
        --  [13] v70 (ref)
        --  [14] t_12 (copy)

        if arg341 ~= "ImpalerFinisher" then
            return
        end

        local v2081

        if arg342 == "Sound" then
            local v2078, v2079 = ...
            local v2080 = arg343

            if v2080 then
                v2080 = ReplicatedStorage.MainModule:FindFirstChild(v2078)
            end

            if not v2080 or not v2080:IsA("Sound") then
                return
            end

            v2081 = Instance.new("Attachment")
            v2081.WorldPosition = v2079
            v2081.Parent = workspace.Terrain
            local v2082 = v2080:Clone()
            v2082.RollOffMode = Enum.RollOffMode.InverseTapered
            v2082.RollOffMinDistance = 10
            v2082.RollOffMaxDistance = 80
            v2082.Parent = v2081
            v2082:Play()
            Debris:AddItem(v2081, math.max(v2082.TimeLength, 4) + 0.5)
            local v2085 = t_466
            v2085[arg343] = t_466[arg343] or {}
            table.insert(t_466[arg343], v2081)

            return
        end

        if arg342 == "StopSounds" then
            v2081 = arg343

            if v2081 then
                v2081 = t_466[arg343]
            end

            if v2081 then
                for _, val_64 in ipairs(v2081) do
                    val_64:Destroy()
                end

                t_466[arg343] = nil

                return
            end
        elseif arg342 == "Play" then
            local v2087, v2088, v2089, v2090
            v2081, v2087, v2088, v2089, v2090 = ...
            local v2091 = v2089

            if v2091 then
                v2091 = v2018[v2089]
            end

            if arg343 and (not _G.SelfFinishers or arg343 == v2) then
                if v2091 then
                    PlayQuickFinisherVisuals(
                        v2089,
                        arg343,
                        v2081,
                        v2087,
                        v2088,
                        v2090
                    )
                else
                    PlayImpalerVisuals(arg343, v2081, v2087, v2088)
                end
            end

            if arg343 == v2 then
                v75 = v2091 and v2091.Finish or t_37.Finish
                v71 = false
                v74 = v2088
                v72 = true
                v70 = { "Start", v2081, v2087, v2088 }

                return
            end
        elseif arg342 == "Cancel" then
            if arg343 and t_12[arg343] then
                t_12[arg343]()
            end

            if arg343 == v2 then
                v71 = false
                v74 = nil
                v70 = { "Cancel" }

                return
            end
        elseif arg342 == "Fallback" then
            v71 = false
            v74 = nil
            v70 = { "Fallback" }
        end
    end

    Justrelax.OnClientEvent:Connect(v2093)
end
do
    local function RunImpaler(arg344) -- line: 4388
        -- upvalues:
        --  [1] Humanoid (copy)
        --  [2] v75 (ref)
        --  [3] t_37 (copy)
        --  [4] BodyEffects (copy)
        --  [5] v70 (ref)
        --  [6] v69 (ref)

        local AutoRotate = Humanoid.AutoRotate
        Humanoid.AutoRotate = true

        while true do
            local v2094 = v75
            local v2095 = workspace:GetServerTimeNow() - arg344

            if not v2094 then
                v2094 = t_37.Finish
            end

            if
                not (v2095 < v2094)
                or Humanoid.Health <= 0
                or BodyEffects["K.O"].Value
                or v70 and v70[1] == "Cancel"
            then
                break
            end

            task.wait()
        end

        v70 = nil
        v69 = nil
        Humanoid.AutoRotate = AutoRotate
    end

    local function FindImpalerTarget() -- line: 4404
        -- upvalues:
        --  [1] FindStompTarget (copy)
        --  [2] v2 (copy)

        local v2096 = FindStompTarget()

        if v2096 then
            return v2096
        end

        local v2097 = 7

        for _, val_65 in ipairs(workspace.Players:GetChildren()) do
            local v2099 = if val_65 ~= v2 then val_65:FindFirstChild("BodyEffects") else false
            local v2100 = v2099

            if v2100 then
                v2100 = val_65:FindFirstChild("LowerTorso")
            end

            local v2101 = v2100

            if v2101 then
                v2101 = val_65:FindFirstChildOfClass("Humanoid")
            end

            if
                v2101
                and v2099["K.O"].Value
                and not v2099.Dead.Value
                and not val_65:FindFirstChild("GRABBING_CONSTRAINT")
            then
                local Magnitude_1 = (v2100.Position - v2.LowerTorso.Position).Magnitude

                if v2097 > Magnitude_1 then
                    v2096 = v2101
                    v2097 = Magnitude_1
                end
            end
        end

        return v2096
    end

    local function TryImpaler() -- line: 4425
        -- upvalues:
        --  [1] v51 (ref)
        --  [2] MainModule_m (copy)
        --  [3] BodyEffects (copy)
        --  [4] FindImpalerTarget (copy)
        --  [5] v73 (ref)
        --  [6] v74 (ref)
        --  [7] v71 (ref)
        --  [8] v70 (ref)
        --  [9] Justrelax (copy)
        --  [10] v72 (ref)
        --  [11] RunImpaler (copy)
        --  [12] v69 (ref)
        --  [13] TryStomp (copy)

        if v51 or not MainModule_m.Activate(BodyEffects) then
            return
        end

        local v2102 = FindImpalerTarget()

        if v2102 == nil then
            return
        end

        v51 = true
        v73 = false
        v74 = nil
        v71 = true
        v70 = nil
        Justrelax:FireServer("ImpalerFinisher", v2102)
        local clockTime_7 = os.clock()

        while true do
            if v70 ~= nil or not (os.clock() - clockTime_7 < 1) then
                break
            end

            task.wait()
        end

        local v2103 = v70
        v70 = nil
        v71 = false

        if v2103 and v2103[1] == "Start" then
            v72 = true
            pcall(RunImpaler, v2103[4])
            v72 = false
            v73 = false
            v74 = nil
            v51 = false

            return
        end

        local v2104 = v2103 and v2103[1] == "Cancel"
        v72 = false
        v73 = false
        v74 = nil
        v69 = nil
        v51 = false

        if v2104 or not v2103 then
            return
        end

        TryStomp()
    end

    function v63(arg345) -- line: 4472
        -- upvalues:
        --  [1] v56 (ref)
        --  [2] v57 (ref)
        --  [3] v69 (ref)
        --  [4] v72 (ref)
        --  [5] v73 (ref)
        --  [6] v74 (ref)
        --  [7] t_37 (copy)
        --  [8] Justrelax (copy)
        --  [9] v71 (ref)
        --  [10] TryStomp (copy)
        --  [11] t_11 (copy)
        --  [12] Value_1 (ref)
        --  [13] FindImpalerTarget (copy)
        --  [14] v51 (ref)
        --  [15] animationTrack_4 (copy)
        --  [16] TryImpaler (copy)
        --  [17] FindStompTarget (copy)

        if not arg345 then
            local v2105 = v56
            local v2106 = v57
            v56 = false
            v57 = false
            local v2107 = v69
            v69 = nil

            if
                v2107
                and v72
                and not v73
                and os.clock() - v2107 >= 0.45
                and v74
                and workspace:GetServerTimeNow() - v74 >= t_37.Contact
            then
                v73 = true
                Justrelax:FireServer("ImpalerRelease")
            end

            if v2105 and not v2106 and not v72 and not v71 then
                task.spawn(TryStomp)
            end

            return
        end

        if v56 then
            return
        end

        v56 = true

        if v72 then
            v57 = true
            local v2108 = v74

            if v2108 then
                v2108 = workspace:GetServerTimeNow() - v74 >= t_37.Contact and true
            end

            v69 = v2108 and os.clock() or nil

            return
        end

        if v71 then
            v57 = true

            return
        end

        v57 = false

        if (if t_11[Value_1] ~= true then false else true) and FindImpalerTarget() then
            v57 = true

            if not v51 then
                animationTrack_4:Stop(0.05)
                task.spawn(TryImpaler)
            end

            return
        end

        if not v51 and FindStompTarget() and not animationTrack_4.IsPlaying then
            animationTrack_4:Play(0.1, 1, 1.5)
        end
    end
end
UserInputService.InputBegan:Connect(function(input_9: InputObject, gameProcessedEvent_2: boolean) -- line: 4529
    -- upvalues:
    --  [1] v63 (ref)

    if not gameProcessedEvent_2 and input_9.KeyCode == Enum.KeyCode.E then
        v63(true)
    end
end)
UserInputService.InputEnded:Connect(function(input_10: InputObject, gameProcessedEvent_3: boolean) -- line: 4535
    -- upvalues:
    --  [1] v56 (ref)
    --  [2] v63 (ref)

    if input_10.KeyCode == Enum.KeyCode.E and (not gameProcessedEvent_3 or v56) then
        v63(false)
    end
end)
UserInputService.WindowFocusReleased:Connect(function() -- line: 4541
    -- upvalues:
    --  [1] v56 (ref)
    --  [2] v63 (ref)

    if v56 then
        v63(false)
    end
end)
t.DPadDown.changed:connect(function(value_4) -- line: 4546
    -- upvalues:
    --  [1] v63 (ref)

    v63(value_4)
end)
local v2116 = false
local v2117 = false
local v2118 = false

local _ = function() --[[ IsDragging ]] -- line: 4553
    -- upvalues:
    --  [1] BodyEffects (copy)

    local Value_2 = BodyEffects.Grabbed.Value
    local v2119 = Value_2

    if v2119 then
        v2119 = Value_2:FindFirstChild("GRABBING_CONSTRAINT")
    end

    return if v2119 ~= nil then if v2119:GetAttribute("Drag") ~= true then false else true else false
end

local _ = function(arg351) --[[ SetCrouch ]] -- line: 4558
    -- upvalues:
    --  [1] v2116 (ref)
    --  [2] BodyEffects (copy)
    --  [3] v2118 (ref)
    --  [4] Crying (copy)

    local v2121 = v2116
    v2116 = arg351
    local Value_3 = BodyEffects.Grabbed.Value
    local v2122 = Value_3

    if v2122 then
        v2122 = Value_3:FindFirstChild("GRABBING_CONSTRAINT")
    end

    if if v2122 ~= nil then if v2122:GetAttribute("Drag") ~= true then false else true else false then
        if not arg351 then
            v2118 = true

            return
        end

        if not v2121 and v2118 then
            v2118 = false
            Crying:FireServer("Grabbing", false)

            return
        end
    else
        v2118 = false
    end
end

ContextActionService:BindAction("Crouch", function(arg352, arg353) -- line: 4572
    -- upvalues:
    --  [1] v2117 (ref)
    --  [2] v2116 (ref)
    --  [3] BodyEffects (copy)
    --  [4] v2118 (ref)
    --  [5] Crying (copy)

    if arg353 then
        if arg353 == Enum.UserInputState.Begin then
            v2117 = not v2117
            arg352 = v2117
        else
            arg352 = v2117
        end
    end

    local v2125 = v2116
    v2116 = arg352
    local Value_4 = BodyEffects.Grabbed.Value
    local v2126 = Value_4

    if v2126 then
        v2126 = Value_4:FindFirstChild("GRABBING_CONSTRAINT")
    end

    if if v2126 ~= nil then if v2126:GetAttribute("Drag") ~= true then false else true else false then
        if not arg352 then
            v2118 = true

            return
        end

        if not v2125 and v2118 then
            v2118 = false
            Crying:FireServer("Grabbing", false)

            return
        end
    else
        v2118 = false
    end
end, true, "Crouch")
ContextActionService:SetImage("Crouch", "rbxassetid://5500316222")
ContextActionService:SetPosition("Crouch", UDim2.new(0.65, 0, 0, 35))
RegisterMobileActionButtonWithHudEditor("Crouch")
t.LeftControl.changed:connect(function(arg354, _, _) -- line: 4586
    -- upvalues:
    --  [1] v2116 (ref)
    --  [2] BodyEffects (copy)
    --  [3] v2118 (ref)
    --  [4] Crying (copy)

    local v2138 = v2116
    v2116 = arg354
    local Value_5 = BodyEffects.Grabbed.Value
    local v2139 = Value_5

    if v2139 then
        v2139 = Value_5:FindFirstChild("GRABBING_CONSTRAINT")
    end

    if if v2139 ~= nil then if v2139:GetAttribute("Drag") ~= true then false else true else false then
        if not arg354 then
            v2118 = true

            return
        end

        if not v2138 and v2118 then
            v2118 = false
            Crying:FireServer("Grabbing", false)

            return
        end
    else
        v2118 = false
    end
end)
t.ButtonB.changed:connect(function(value_5) -- line: 4589
    -- upvalues:
    --  [1] v2116 (ref)
    --  [2] BodyEffects (copy)
    --  [3] v2118 (ref)
    --  [4] Crying (copy)

    local v2142 = v2116
    v2116 = value_5
    local Value_6 = BodyEffects.Grabbed.Value
    local v2143 = Value_6

    if v2143 then
        v2143 = Value_6:FindFirstChild("GRABBING_CONSTRAINT")
    end

    if if v2143 ~= nil then if v2143:GetAttribute("Drag") ~= true then false else true else false then
        if not value_5 then
            v2118 = true

            return
        end

        if not v2142 and v2118 then
            v2118 = false
            Crying:FireServer("Grabbing", false)

            return
        end
    else
        v2118 = false
    end
end)
do
    local v2146 = false

    local function TryCarry() -- line: 4594
        -- upvalues:
        --  [1] v2146 (ref)
        --  [2] BodyEffects (copy)
        --  [3] v2 (copy)
        --  [4] Crying (copy)
        --  [5] v2116 (ref)

        if
            v2146 == false
            and BodyEffects.Attacking.Value == false
            and BodyEffects["K.O"].Value == false
            and v2:FindFirstChild("GRABBING_CONSTRAINT") == nil
        then
            v2146 = true
            Crying:FireServer("Grabbing", v2116)
            wait(0.5)
            v2146 = false
        end
    end

    ContextActionService:BindAction("Carry", TryCarry, true, "Carry")
    ContextActionService:SetImage("Carry", "rbxassetid://5500315978")
    ContextActionService:SetPosition("Carry", UDim2.new(0.65, 0, 0, -70))
    RegisterMobileActionButtonWithHudEditor("Carry")
    t.G.changed:connect(function(arg358, _, _) -- line: 4606
        -- upvalues:
        --  [1] TryCarry (copy)

        if arg358 then
            TryCarry()
        end
    end)
    t.DPadUp.changed:connect(function(value_6) -- line: 4611
        -- upvalues:
        --  [1] TryCarry (copy)

        if value_6 then
            TryCarry()
        end
    end)
end
local v2161 = false
local animationTrack_7 = Humanoid:LoadAnimation(ReplicatedStorage.ClientAnimations.Reload)

local _ = function(arg362) --[[ BeginAmmoEpoch ]] -- line: 4621
    local v2162 = (arg362:GetAttribute("ClientAmmoEpoch") or 0) + 1
    arg362:SetAttribute("ClientAmmoEpoch", v2162)

    return v2162
end

function Reload() -- line: 4626
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] v2 (copy)
    --  [3] v2161 (ref)
    --  [4] BodyEffects (copy)
    --  [5] MainEvent (copy)
    --  [6] animationTrack_7 (copy)

    local v2163 = MainModule_m.GunHold(v2)

    if not v2163 or v2161 or BodyEffects["K.O"].Value == true then
        return
    end

    local v2164 = v2163[1]
    local v2165 = v2164.Name:lower():find("shotgun")

    local _ = function() -- line: 4636
        -- upvalues:
        --  [1] v2164 (copy)

        return v2164:GetAttribute("ClientAmmo") or v2164:FindFirstChild("Ammo") and v2164.Ammo.Value
    end

    local _ = function(arg363) -- line: 4640
        -- upvalues:
        --  [1] v2164 (copy)

        if v2164:GetAttribute("ClientAmmo") ~= nil then
            v2164:SetAttribute("ClientAmmo", arg363)

            return
        end

        if v2164:FindFirstChild("Ammo") then
            v2164.Ammo.Value = arg363
        end
    end

    local v2169 = v2164:GetAttribute("ClientAmmo") or v2164:FindFirstChild("Ammo") and v2164.Ammo.Value
    local v2170 = v2164:GetAttribute("Max") or v2164:FindFirstChild("MaxAmmo") and v2164.MaxAmmo.Value

    if not v2169 or v2169 == v2170 then
        return
    end

    v2161 = true
    local v2171 = (v2164:GetAttribute("ClientAmmoEpoch") or 0) + 1
    v2164:SetAttribute("ClientAmmoEpoch", v2171)
    MainEvent:FireServer("ReloadStart", v2164, v2171)

    if v2165 then
        for _ = 1, v2170 - v2169 do
            if BodyEffects["K.O"].Value then
                break
            end

            BodyEffects.Reload.Value = true
            animationTrack_7:Play()
            animationTrack_7.Stopped:Wait()

            if not BodyEffects["K.O"].Value then
                local v2173 = (v2164:GetAttribute("ClientAmmo") or v2164:FindFirstChild("Ammo") and v2164.Ammo.Value) + 1

                if v2164:GetAttribute("ClientAmmo") ~= nil then
                    v2164:SetAttribute("ClientAmmo", v2173)
                elseif v2164:FindFirstChild("Ammo") then
                    v2164.Ammo.Value = v2173
                end
            end
        end

        if not BodyEffects["K.O"].Value then
            MainEvent:FireServer("Reload", v2164, v2171)
        end

        v2161 = false
        BodyEffects.Reload.Value = false

        return
    end

    MainEvent:FireServer("Reloading", false)
    BodyEffects.Reload.Value = true
    animationTrack_7:Play()
    animationTrack_7:AdjustSpeed(0.85)
    animationTrack_7.Stopped:Wait()

    if not BodyEffects["K.O"].Value then
        if v2164:GetAttribute("ClientAmmo") ~= nil then
            v2164:SetAttribute("ClientAmmo", v2170)
        elseif v2164:FindFirstChild("Ammo") then
            v2164.Ammo.Value = v2170
        end

        MainEvent:FireServer("Reload", v2164, v2171)
        task.spawn(function() -- line: 4684
            -- upvalues:
            --  [1] BodyEffects (ref)
            --  [2] v2161 (ref)

            while true do
                if not BodyEffects.Parent or not BodyEffects.Reload.Value then
                    break
                end

                task.wait()
            end

            v2161 = false
        end)

        return
    end

    v2161 = false
    BodyEffects.Reload.Value = false
end

ContextActionService:BindAction("Reload", Reload, true, "Reload")
ContextActionService:SetImage("Reload", "rbxassetid://5500316505")
ContextActionService:SetPosition("Reload", UDim2.new(0.65, 0, 0, -105))
RegisterMobileActionButtonWithHudEditor("Reload")
t.R.changed:connect(function(arg364, _, _) -- line: 4700
    if not arg364 then
        return
    end

    Reload()
end)
t.ButtonX.changed:connect(function(value_7) -- line: 4706
    if not value_7 then
        return
    end

    Reload()
end)

if MainModule_m.IsMobile() then
    local BottomLeft = Crew.BottomLeft.MouseLock
    BottomLeft.Visible = true
    _G.UpdateAimed(false)
end

do
    local v2189 = _G
    v2189.MobileShiftLock = false
end
do
    local v2191 = false
    Crew.BottomLeft.MouseLock.Activated:connect(function() -- line: 4719
        -- upvalues:
        --  [1] v2191 (ref)
        --  [2] v50 (ref)
        --  [3] MainScreenGui (copy)

        v2191 = not v2191

        if v2191 then
            v50 = true
            MainScreenGui.Aim.Visible = true
            MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
        else
            v50 = false
            MainScreenGui.Aim.Visible = true
        end

        _G.MobileShiftLock = v2191
        _G.UpdateAimed(v2191)
    end)
end

if UserInputService.GamepadEnabled then
    workspace.DescendantAdded:connect(function(descendant_3: Instance) -- line: 4734
        if descendant_3.Name == "Blood_Decal" then
            descendant_3.Transparency = 1

            return
        end

        if descendant_3.Name == "BloodParticle" then
            descendant_3.Transparency = NumberSequence.new(1)
        end
    end)
end

Satchel_m:SetBackpackEnabled(true)
BodyEffects["K.O"].Changed:Connect(function(arg369) -- line: 4747
    -- upvalues:
    --  [1] CurrentCamera (copy)
    --  [2] v2 (copy)
    --  [3] Satchel_m (copy)

    if arg369 then
        CurrentCamera.CameraSubject = v2.UpperTorso
        Satchel_m:SetBackpackEnabled(false)

        return
    end

    CurrentCamera.CameraSubject = v2.Humanoid
    Satchel_m:SetBackpackEnabled(true)
end)
local v2197 = false
local v2198 = false
local ResetButton = MainScreenGui.Bar.ResetButton
local Fill = ResetButton.Fill
local Label = ResetButton.Label
local UIStroke = ResetButton.UIStroke
local v2199 = 0
local v2200 = false
local FromRGB = Color3.fromRGB
local Glow = ResetButton.Glow
FromRGB = FromRGB(83, 83, 83)
local color_15 = Color3.fromRGB(65, 65, 65)
local color_16 = Color3.fromRGB(153, 153, 153)
local t_470 = { Button = nil }
local Bar = MainScreenGui.Bar.AutoButton
t_470.Button = Bar
Bar = t_470.Button.Label
t_470.Label = Bar
Bar = t_470.Button.UIStroke
t_470.Stroke = Bar

function t_470.IsOn() -- line: 4775
    -- upvalues:
    --  [1] DataFolder (copy)

    local AutoResetSave = DataFolder.Information:FindFirstChild("AutoResetSave")

    return if AutoResetSave ~= nil then AutoResetSave.Value == 1 else false
end

function t_470.Refresh() -- line: 4780
    -- upvalues:
    --  [1] t_470 (copy)
    --  [2] color_16 (copy)
    --  [3] FromRGB (copy)

    local v2204 = t_470.IsOn()
    t_470.Label.Text = if not v2204 then "AUTO: OFF" else "AUTO: ON"
    local Label_2 = t_470.Label
    Label_2.TextColor3 = v2204 and Color3.fromRGB(215, 215, 215) or color_16
    local Stroke = t_470.Stroke
    Stroke.Color = v2204 and Color3.fromRGB(215, 215, 215) or FromRGB
end

local function PlaceResetButton() -- line: 4787
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] ResetButton (copy)
    --  [3] t_470 (copy)

    local Bar_1 = MainScreenGui.Bar
    local HP = Bar_1.HP
    local Armor = Bar_1.Armor
    local minimum_5 = math.min(HP.AbsolutePosition.X, Armor.AbsolutePosition.X)
    local maximum_2 = math.max(
        HP.AbsolutePosition.X + HP.AbsoluteSize.X,
        Armor.AbsolutePosition.X + Armor.AbsoluteSize.X
    )
    local minimum_6 = math.min(HP.AbsolutePosition.Y, Armor.AbsolutePosition.Y)
    ResetButton.Position = UDim2.fromOffset(
        (minimum_5 + maximum_2) / 2 - Bar_1.AbsolutePosition.X,
        minimum_6 - 6 - Bar_1.AbsolutePosition.Y
    )
    t_470.Button.Position = UDim2.fromOffset(
        ResetButton.Position.X.Offset + ResetButton.Size.X.Offset / 2 + 4,
        ResetButton.Position.Y.Offset
    )
end

function Bar() --[[ UpdateResetButton ]] -- line: 4797
    -- upvalues:
    --  [1] v2199 (ref)
    --  [2] v2200 (ref)
    --  [3] BodyEffects (copy)
    --  [4] Humanoid (copy)
    --  [5] Fill (copy)
    --  [6] FromRGB (copy)
    --  [7] UIStroke (copy)
    --  [8] Glow (copy)
    --  [9] color_15 (copy)
    --  [10] Label (copy)
    --  [11] color_16 (copy)
    --  [12] ResetButton (copy)
    --  [13] t_470 (copy)
    --  [14] PlaceResetButton (copy)
    --  [15] v2 (copy)

    v2199 += 1
    local v2207 = v2199
    v2200 = false

    if BodyEffects["K.O"].Value and not BodyEffects.Dead.Value and Humanoid.Health > 0 then
        Fill.Size = UDim2.new(0, 0, 1, 0)
        Fill.BackgroundColor3 = FromRGB
        UIStroke.Color = FromRGB
        Glow.ImageColor3 = color_15
        Label.TextColor3 = color_16
        Label.Text = string.format("RESET %d", 5)
        local lastInputType = game:GetService("UserInputService"):GetLastInputType()
        local v2210 = game:GetService("UserInputService").TouchEnabled or (if lastInputType.Name:find(
            "Gamepad"
        ) == nil then false else true)
        local v2211 = ResetButton
        v2211.Size = v2210 and UDim2.fromOffset(132, 32) or UDim2.fromOffset(110, 20)
        local Button_3 = t_470.Button
        Button_3.Size = v2210 and UDim2.fromOffset(92, 32) or UDim2.fromOffset(76, 20)
        t_470.Refresh()
        PlaceResetButton()
        ResetButton.Visible = true
        t_470.Button.Visible = true
        task.spawn(function() -- line: 4816
            -- upvalues:
            --  [1] v2207 (copy)
            --  [2] v2199 (ref)
            --  [3] v2 (ref)
            --  [4] v2200 (ref)
            --  [5] Fill (ref)
            --  [6] Label (ref)
            --  [7] t_470 (ref)
            --  [8] ResetButton (ref)

            local clockTime_8 = os.clock()

            while true do
                if v2207 ~= v2199 or not v2:IsDescendantOf(workspace) then
                    break
                end

                local v2213 = os.clock() - clockTime_8

                if v2213 >= 5 then
                    v2200 = true
                    Fill.Size = UDim2.new(1, 0, 1, 0)
                    Label.Text = "RESET"

                    if t_470.IsOn() then
                        v2200 = false
                        game:GetService("ReplicatedStorage").MainEvent:FireServer("Reset")

                        return
                    end

                    if not game:GetService("UserInputService"):GetLastInputType().Name:find(
                        "Gamepad"
                    ) then
                        break
                    end

                    game:GetService("GuiService").SelectedObject = ResetButton

                    return
                end

                Fill.Size = UDim2.new(v2213 / 5, 0, 1, 0)
                Label.Text = string.format("RESET %d", (math.ceil(5 - v2213)))
                task.wait()
            end
        end)

        return
    end

    if game:GetService("GuiService").SelectedObject == ResetButton then
        game:GetService("GuiService").SelectedObject = nil
    end

    ResetButton.Visible = false
    t_470.Button.Visible = false
end

local function v2217() -- line: 4848
    -- upvalues:
    --  [1] v2200 (ref)

    if v2200 then
        v2200 = false
        game:GetService("ReplicatedStorage").MainEvent:FireServer("Reset")
    end
end

do
    local ActivatedConnection = ResetButton.Activated:Connect(v2217)
    v2217 = t_470.Button.Activated:Connect(function() -- line: 4854
        -- upvalues:
        --  [1] DataFolder (copy)
        --  [2] t_470 (copy)
        --  [3] v2200 (ref)

        local AutoResetSave_1 = DataFolder.Information:FindFirstChild("AutoResetSave")

        if not AutoResetSave_1 then
            return
        end

        AutoResetSave_1.Value = if AutoResetSave_1.Value == 1 then 0 else 1
        game:GetService("ReplicatedStorage").MainEvent:FireServer(
            "UpdateAutoReset",
            AutoResetSave_1.Value
        )
        t_470.Refresh()

        if AutoResetSave_1.Value == 1 and v2200 then
            v2200 = false
            game:GetService("ReplicatedStorage").MainEvent:FireServer("Reset")
        end
    end)
    t_470.Connection = v2217
    local Bar_2 = MainScreenGui.Bar.HP:GetPropertyChangedSignal("AbsolutePosition"):Connect(function() -- line: 4865
        -- upvalues:
        --  [1] ResetButton (copy)
        --  [2] PlaceResetButton (copy)

        if ResetButton.Visible then
            PlaceResetButton()
        end
    end)
    BodyEffects["K.O"].Changed:Connect(Bar)
    BodyEffects.Dead.Changed:Connect(Bar)
    Humanoid.Died:Connect(Bar)
    v2.Destroying:Connect(function() -- line: 4873
        -- upvalues:
        --  [1] ActivatedConnection (copy)
        --  [2] Bar_2 (copy)
        --  [3] t_470 (copy)
        --  [4] v2199 (ref)

        ActivatedConnection:Disconnect()
        Bar_2:Disconnect()
        t_470.Connection:Disconnect()
        v2199 += 1
    end)
end
Bar()
local v2227 = false
local v2228 = false
local v2229 = false

function Bar(arg370) -- line: 4885
    -- upvalues:
    --  [1] v2198 (ref)
    --  [2] v2227 (ref)
    --  [3] v2228 (ref)
    --  [4] v2229 (ref)

    if arg370.Name == "NoJumping" then
        v2198 = true

        return
    end

    if arg370.Name == "NoWalkSpeed" then
        v2227 = true

        return
    end

    if arg370.Name == "ReduceWalk" then
        v2228 = true

        return
    end

    if arg370.Name == "Adrenaline" then
        v2229 = true
    end
end

BodyEffects.Movement.ChildAdded:Connect(Bar)

function Bar(arg371) -- line: 4896
    -- upvalues:
    --  [1] v2198 (ref)
    --  [2] v2227 (ref)
    --  [3] v2228 (ref)
    --  [4] v2229 (ref)

    if arg371.Name == "NoJumping" then
        v2198 = false

        return
    end

    if arg371.Name == "NoWalkSpeed" then
        v2227 = false

        return
    end

    if arg371.Name == "ReduceWalk" then
        v2228 = false

        return
    end

    if arg371.Name == "Adrenaline" then
        v2229 = false
    end
end

BodyEffects.Movement.ChildRemoved:Connect(Bar)

function Bar(arg372) -- line: 4907
    -- upvalues:
    --  [1] v2197 (ref)

    if arg372.Name == "Block" then
        v2197 = true
        BlockingFNC(true)
    end
end

BodyEffects.ChildAdded:Connect(Bar)

function Bar(arg373) -- line: 4914
    -- upvalues:
    --  [1] v2197 (ref)

    if arg373.Name == "Block" then
        v2197 = false
        BlockingFNC(false)
    end
end

BodyEffects.ChildRemoved:Connect(Bar)
BodyEffects.GunShotChanges:GetPropertyChangedSignal("Value"):Connect(function() -- line: 4921
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] v2 (copy)
    --  [3] animationTrack_2 (copy)
    --  [4] animationTrack_3 (copy)

    local v2235 = MainModule_m.GunHold(v2)

    if not v2235 or not v2235[1] then
        return
    end

    local ClientAmmo = v2235[1]:GetAttribute("ClientAmmo")
    local v2236 = v2235[1]:FindFirstChild("Ammo")

    if v2236 then
        v2236 = v2235[1].Ammo.Value
    end

    local v2237 = if not ClientAmmo then not v2236 or not (v2236 <= 0) else if ClientAmmo <= 0 then false else not v2236 or not (v2236 <= 0)

    if math.random() > 0.5 then
    end

    if
        _G.Aimed
        or v2235[1].Name == "[Shotgun]"
        or v2235[1].Name == "[TacticalShotgun]"
        or v2235[1].Name == "[AUG]"
    then
        if v2237 then
            animationTrack_2:Play()

            return
        end
    elseif v2237 then
        animationTrack_3:Play(0.1, 1, 1.25)
    end
end)

function ReplicatedStorage.RemoteFunction.RemoteFunction.OnClientInvoke(arg374, ...) -- line: 4954
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] v2 (copy)
    --  [3] mouse (copy)
    --  [4] animationTrack_2 (copy)
    --  [5] MainScreenGui (copy)
    --  [6] RunService (copy)

    local v2242

    if arg374 == "Aim" then
        local v2239, _ = ...
        local v2241 = MainModule_m.GunHold(v2)

        if not v2241 or v2241 == false then
            return
        end

        v2242 = (mouse.Hit.p - v2239).unit
        v2242 = v2241[1] and v2241[1].Ammo.Value > 0

        if v2242 then
            animationTrack_2:Play()
        end
    end

    if arg374 == "MOUSEPOS" then
        return mouse.Hit.p
    end

    if arg374 == "LOCK_PICK" then
        local LockPick = MainScreenGui.LockPick
        LockPick.Visible = true
        local v2244 = false
        v2242 = nil
        v2242 = mouse.Button1Down:Connect(function() -- line: 4978
            -- upvalues:
            --  [1] v2244 (ref)
            --  [2] v2242 (ref)

            v2244 = true
            v2242:Disconnect()
        end)
        local v2245 = 0

        while not v2244 do
            v2245 += 0.01
            local v2246 = v2245 % 1
            v2245 = if not (v2246 > 0.3) then v2245 else if not (v2246 < 0.7) then v2245 else v2245 + 0.01
            LockPick.Green.Position = UDim2.new(v2245 % 1, 0, 0.5, 0)
            RunService.Heartbeat:wait()
        end

        local v2247 = v2245 % 1
        LockPick.Visible = false

        if v2247 > 0.4 and v2247 < 0.6 then
            return true
        end

        return false
    end
end

local Currency = DataFolder:FindFirstChild("Currency")
local Information = DataFolder.Information:FindFirstChild("Bands")
do
    local Value_7 = Information.Value
    local Value_8 = Currency.Value

    local function ShowCurrencyDelta(arg375, arg376) -- line: 5009
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] MainScreenGui (copy)
        --  [3] TweenService (copy)

        script.CurrencySound:Play()
        local v2251 = arg375 > 0 and Color3.fromRGB(95, 255, 87) or Color3.fromRGB(194, 0, 0)
        local v2252 = arg375 > 0 and "+ $" .. MainModule_m.AddComma(arg375) .. arg376 or "- $" .. MainModule_m.AddComma(
            (math.abs(arg375))
        ) .. arg376
        local MONEYDELTA_TextLabel = Instance.new("TextLabel")
        MONEYDELTA_TextLabel.Name = "MONEYDELTA"
        MONEYDELTA_TextLabel.Text = v2252
        MONEYDELTA_TextLabel.BackgroundTransparency = 1
        MONEYDELTA_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        MONEYDELTA_TextLabel.Position = UDim2.new(0.5, 0, 0, 40)
        MONEYDELTA_TextLabel.TextColor3 = v2251
        MONEYDELTA_TextLabel.Size = UDim2.new(0, 50, 0, 50)
        MONEYDELTA_TextLabel.Font = Enum.Font.SourceSans
        MONEYDELTA_TextLabel.TextSize = 25
        MONEYDELTA_TextLabel.Parent = MainScreenGui
        TweenService:Create(
            MONEYDELTA_TextLabel,
            TweenInfo.new(1),
            { Position = UDim2.new(0.5, 0, 0, -40), TextTransparency = 1 }
        ):Play()
        wait(1)
        MONEYDELTA_TextLabel:Destroy()
    end

    function Bar() --[[ UpdateText ]] -- line: 5034
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] MainModule_m (copy)
        --  [3] DataFolder (copy)

        MainScreenGui.MoneyText.Text = "$" .. MainModule_m.AddComma(
            DataFolder:FindFirstChild("Information"):FindFirstChild("Bands").Value
        )
    end

    function v2217() --[[ CHANGED ]] -- line: 5038
        -- upvalues:
        --  [1] Currency (copy)
        --  [2] Value_8 (ref)
        --  [3] ShowCurrencyDelta (copy)

        local v2254 = Currency.Value - Value_8

        if v2254 ~= 0 then
            ShowCurrencyDelta(v2254, "")
        end

        Value_8 = Currency.Value
    end

    local function BandsChanged() -- line: 5046
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] MainModule_m (copy)
        --  [3] DataFolder (copy)
        --  [4] Information (copy)
        --  [5] Value_7 (ref)
        --  [6] ShowCurrencyDelta (copy)

        MainScreenGui.MoneyText.Text = "$" .. MainModule_m.AddComma(
            DataFolder:FindFirstChild("Information"):FindFirstChild("Bands").Value
        )
        local v2255 = Information.Value - Value_7

        if v2255 ~= 0 then
            ShowCurrencyDelta(v2255, " BANDS")
        end

        Value_7 = Information.Value
    end

    local v2256 = v2217
    Currency.Changed:Connect(v2256)
    v2217 = BandsChanged
end
Information.Changed:Connect(v2217)
Bar()
CurrentCamera:ClearAllChildren()
MainEvent:FireServer("IS_MOBILE", MainModule_m.IsMobile())

if _G.updateFerrisWheel == nil then
    _G.updateFerrisWheel = false
end

local v2262 = false

local function skinsDebounceActi() -- line: 5069
    -- upvalues:
    --  [1] v2262 (ref)
    --  [2] MainScreenGui (copy)
    --  [3] Satchel_m (copy)
    --  [4] BodyEffects (copy)

    if v2262 == false then
        v2262 = true
        MainScreenGui.WeaponSkinsGUI.Visible = not MainScreenGui.WeaponSkinsGUI.Visible
        task.wait(0.01)

        if MainScreenGui.WeaponSkinsGUI.Visible then
            Satchel_m:SetBackpackEnabled(false)
        elseif BodyEffects["K.O"].Value ~= true then
            Satchel_m:SetBackpackEnabled(true)
        end

        task.wait(0.5)
        v2262 = false
    end
end

local function FormatNumberWithCommas(arg377) -- line: 5086
    local v2263 = tostring(arg377)

    for index_20 = #v2263 - 3, 1, -3 do
        v2263 = v2263:sub(1, index_20) .. "," .. v2263:sub(index_20 + 1)
    end

    return v2263
end

local t_472 = {}

local function RegisterMainEventHandler(arg378, arg379) -- line: 5103
    -- upvalues:
    --  [1] t_472 (copy)

    for _, val_66 in ipairs(arg378) do
        t_472[val_66] = arg379
    end
end

RegisterMainEventHandler({
    "FerrisWheelUPDATE",
    "UpdateStomp",
    "BulletReplication",
    "GuiOpen",
    "SoundReplication",
    "BloodReplication",
    "BloodReplicationStomp",
    "BloodReplicationForHead",
    "CrateOpening",
    "UpdateEquip",
    "PlaySetBountySound",
    "HighBounty",
    "DropBands"
}, function(arg380, ...) -- line: 5113
    -- upvalues:
    --  [1] TweenService (copy)
    --  [2] ReplicatedStorage (copy)
    --  [3] LocalPlayer (copy)
    --  [4] Debris (copy)
    --  [5] MainModule_m (copy)
    --  [6] t_1 (copy)
    --  [7] v3 (ref)
    --  [8] WeaponSkinsGUI (copy)
    --  [9] Satchel_m (copy)
    --  [10] CrateOpening (ref)
    --  [11] BodyEffects (copy)
    --  [12] Players (copy)
    --  [13] FormatNumberWithCommas (copy)
    --  [14] MainScreenGui (copy)
    --  [15] MainEvent (copy)

    local v2276

    if arg380 == "FerrisWheelUPDATE" then
        local v2275, v2277
        v2275, v2276, v2277 = ...
        task.spawn(function() -- line: 5116
            -- upvalues:
            --  [1] v2275 (copy)
            --  [2] v2276 (copy)
            --  [3] TweenService (ref)
            --  [4] v2277 (copy)

            if _G.updateFerrisWheel == false then
                _G.updateFerrisWheel = true
                local Wheel = v2275:WaitForChild("Wheel")
                local Center = Wheel:WaitForChild("Center")

                for _, val_67 in pairs(Wheel:GetDescendants()) do
                    if val_67:IsA("BasePart") and val_67 ~= Center then
                        val_67.Anchored = false
                    end
                end

                local t_474 = {}

                for _, val_68 in pairs(Wheel:GetDescendants()) do
                    if val_68:IsA("RopeConstraint") then
                        table.insert(t_474, { val_68.Attachment0, val_68.Attachment1 })
                    end
                end

                _G.updateFerrisWheel = t_474
            else
                while true do
                    if _G.updateFerrisWheel ~= true then
                        break
                    end

                    task.wait()
                end
            end

            v2275.Wheel.Center.CFrame = v2276 * CFrame.Angles(-1.5707963267948966, 0, 0)
            TweenService:Create(
                v2275.Wheel.Center,
                TweenInfo.new(v2277, Enum.EasingStyle.Linear),
                { CFrame = v2276 }
            ):Play()
            local cframe_481 = CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0)
            local v2282 = v2275.Wheel.Center:GetPropertyChangedSignal("CFrame"):connect(function() -- line: 5143
                -- upvalues:
                --  [1] cframe_481 (copy)

                for _, val_69 in pairs(_G.updateFerrisWheel) do
                    local v2284 = val_69[1].Parent.CFrame * CFrame.new(val_69[1].Position)
                    val_69[2].Parent.Parent.Parent:SetPrimaryPartCFrame(
                        CFrame.new(v2284.p, (v2284 - Vector3.new(0, 1, 0)).p) * cframe_481
                    )
                end
            end)
            task.wait(v2277)
            v2282:Disconnect()
        end)

        return
    end

    if arg380 == "UpdateStomp" then
        UpdateStompUnlock()
        UpdateFinisherUnlock()

        return
    end

    if arg380 == "BulletReplication" then
        local v2286
        v2286, v2276 = ...
        local v2287, v2288, v2289, _, v2291 = table.unpack(v2276)
        require(ReplicatedStorage.Modules.Weapons):RaycastWithUnit(
            v2286,
            v2291,
            v2289,
            v2287:GetAttribute("Distance"),
            v2287,
            v2289,
            true,
            v2288
        )

        return
    end

    if arg380 == "GuiOpen" then
        UpdateStompUnlock()
        UpdateFinisherUnlock()

        return
    end

    if arg380 == "SoundReplication" then
        local Handle = (...):FindFirstChild("Handle")

        if not Handle then
            return
        end

        local Value_9 = LocalPlayer:WaitForChild("DataFolder").Information.GunShootSounds.Value

        if Value_9 == 0 then
            return
        end

        local ShootSound = Handle:FindFirstChild("ShootSound")

        if ShootSound then
            local v2294 = ShootSound:Clone()
            v2294.Volume = Value_9 / 100
            v2294.Parent = Handle
            v2294:Play()
            Debris:AddItem(v2294, 2)

            return
        end
    else
        if arg380 == "BloodReplication" then
            MainModule_m.CreateBlood(...)

            return
        end

        if arg380 == "BloodReplicationStomp" then
            MainModule_m.CreateBloodStomping(...)

            return
        end

        if arg380 == "BloodReplicationForHead" then
            MainModule_m.CreateBloodForHead(...)

            return
        end

        if arg380 == "CrateOpening" then
            local v2295 = t_1
            local Pending = v2295.Pending
            Pending += 1
            v2295.Pending = Pending
            v3()
            task.wait(0.1)

            if not t_1.All then
                WeaponSkinsGUI.Visible = true
                Satchel_m:SetBackpackEnabled(false)
            end

            CrateOpening(...)
            UpdateStompUnlock()
            UpdateFinisherUnlock()
            local v2298 = t_1
            local Pending_1 = v2298.Pending
            Pending_1 -= 1
            v2298.Pending = Pending_1

            if t_1.Pending == 0 then
                t_1.All = false
                t_1.ResetGui()

                if BodyEffects["K.O"].Value ~= true then
                    Satchel_m:SetBackpackEnabled(true)

                    return
                end
            end
        else
            if arg380 == "UpdateEquip" then
                UpdateSkinUnlock()

                return
            end

            if arg380 == "PlaySetBountySound" then
                for _, child_3 in workspace.MAP.BountyPosters:GetChildren() do
                    if child_3:FindFirstChild("Info") and child_3.Info:FindFirstChild("Sound") then
                        child_3.Info.Sound:Play()
                    end
                end

                return
            end

            if arg380 == "HighBounty" then
                local v2301, v2302 = ...

                if not v2301 or not v2302 or v2302 < 5000 then
                    return
                end

                local NewBounty = Players.LocalPlayer.PlayerGui.Bounty.NewBounty
                NewBounty.Amount.Text = `${FormatNumberWithCommas(v2302)}`
                NewBounty.PlayerName.Text = `@{v2301.Name}`
                NewBounty.PlayerDisplay.Text = `{v2301.DisplayName}`
                local _, Result = pcall(function() -- line: 5237
                    -- upvalues:
                    --  [1] Players (ref)
                    --  [2] v2301 (copy)

                    return Players:GetUserThumbnailAsync(
                        v2301.UserId,
                        Enum.ThumbnailType.HeadShot,
                        Enum.ThumbnailSize.Size100x100
                    )
                end)
                NewBounty.PlayerAvatar.Image = Result or ""
                NewBounty.Position = UDim2.fromScale(0.5, -1)
                local v2304 = TweenService
                local tweenInfo_30 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic)
                v2304:Create(NewBounty, tweenInfo_30, { Position = UDim2.fromScale(0.5, 0.13) }):Play()
                task.delay(3, function() -- line: 5245
                    -- upvalues:
                    --  [1] TweenService (ref)
                    --  [2] NewBounty (copy)

                    TweenService:Create(
                        NewBounty,
                        TweenInfo.new(0.4, Enum.EasingStyle.Back),
                        { Position = UDim2.fromScale(0.5, -1) }
                    ):Play()
                end)

                return
            end

            if arg380 == "DropBands" then
                if ... == false then
                    MainScreenGui.WalletDrop.Visible = false
                else
                    MainScreenGui.WalletDrop.Visible = not MainScreenGui.WalletDrop.Visible
                end

                if not _G.WalletDropConnections then
                    _G.WalletDropConnections = true
                    local Activated = MainScreenGui.WalletDrop.TextButton.Activated
                    local v2310 = false
                    Activated.connect(Activated, function() -- line: 5262
                        -- upvalues:
                        --  [1] v2310 (ref)
                        --  [2] MainEvent (ref)
                        --  [3] MainScreenGui (ref)

                        if v2310 == false then
                            v2310 = true
                            MainEvent.FireServer(
                                MainEvent,
                                "DropBands",
                                MainScreenGui.WalletDrop.TextBox.Text
                            )
                            task.wait(0.1)
                            v2310 = false
                        end
                    end)
                end
            end
        end
    end
end)
local t_480 = setmetatable({}, { __mode = "k" })

local function ShowShooterHighlight(arg381) -- line: 5277
    -- upvalues:
    --  [1] t_480 (copy)
    --  [2] DataFolder (copy)
    --  [3] TweenService (copy)

    if typeof(arg381) ~= "Instance" or not arg381:IsA("Model") or not arg381.Parent then
        return
    end

    local v2311 = t_480[arg381]

    if not v2311 then
        local Highlight_2 = Instance.new("Highlight")
        Highlight_2.FillColor = Color3.fromRGB(255, 0, 0)
        Highlight_2.OutlineColor = Color3.fromRGB(255, 0, 0)
        Highlight_2.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight_2.Adornee = arg381
        Highlight_2.Parent = arg381
        v2311 = { Highlight = Highlight_2, Token = 0 }
        t_480[arg381] = v2311
        Highlight_2.Destroying:Once(function() -- line: 5290
            -- upvalues:
            --  [1] t_480 (ref)
            --  [2] arg381 (copy)
            --  [3] v2311 (ref)

            if t_480[arg381] == v2311 then
                t_480[arg381] = nil
            end
        end)
    end

    if v2311.Tween then
        v2311.Tween:Cancel()
    end

    v2311.Token += 1
    local Highlight_3 = v2311.Highlight
    local Token = v2311.Token
    local v2312 = Color3.fromRGB(255, 0, 0)
    local EnemyHighlightColor = DataFolder.Information:FindFirstChild("EnemyHighlightColor")

    if EnemyHighlightColor and EnemyHighlightColor.Value ~= "" then
        local Success_2, Result_1 = pcall(Color3.fromHex, EnemyHighlightColor.Value)

        if Success_2 then
            v2312 = Result_1
        end
    end

    Highlight_3.FillColor = v2312
    Highlight_3.OutlineColor = v2312
    Highlight_3.FillTransparency = 0.8
    Highlight_3.OutlineTransparency = 0.2
    local v2313 = TweenService
    local tweenInfo_32 = TweenInfo.new(
        0.25,
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.InOut,
        2,
        true
    )
    local v2314 = v2313:Create(Highlight_3, tweenInfo_32, { FillTransparency = 0.35 })
    v2311.Tween = v2314
    v2314.Completed:Once(function(arg382) -- line: 5316
        -- upvalues:
        --  [1] v2311 (ref)
        --  [2] Token (copy)
        --  [3] TweenService (ref)
        --  [4] Highlight_3 (copy)

        if v2311.Token ~= Token or arg382 ~= Enum.PlaybackState.Completed then
            return
        end

        local v2317 = TweenService:Create(
            Highlight_3,
            TweenInfo.new(0.5),
            { FillTransparency = 1, OutlineTransparency = 1 }
        )
        v2311.Tween = v2317
        v2317.Completed:Once(function(arg383) -- line: 5320
            -- upvalues:
            --  [1] v2311 (ref)
            --  [2] Token (ref)
            --  [3] Highlight_3 (ref)

            if v2311.Token ~= Token or arg383 ~= Enum.PlaybackState.Completed then
                return
            end

            Highlight_3:Destroy()
        end)
        v2317:Play()
    end)
    v2314:Play()
end

local function v2319(_, arg385) -- line: 5329
    -- upvalues:
    --  [1] ShowShooterHighlight (copy)

    ShowShooterHighlight(arg385)
end

RegisterMainEventHandler({ "HighlightShooter" }, v2319)
MainEvent.OnClientEvent:Connect(function(arg386, ...) -- line: 5334
    -- upvalues:
    --  [1] t_472 (copy)

    local v2320 = t_472[arg386]

    if v2320 then
        v2320(arg386, ...)
    end
end)
local t_483 = { Timer = nil, Time = 0 }
v2319 = tick()
t_483.Timer = v2319
local v2321 = false

function v2319() -- line: 5346
    -- upvalues:
    --  [1] t_483 (copy)
    --  [2] v2321 (ref)

    if tick() - t_483.Timer > 2 then
        t_483.Time = 0
    end

    t_483.Time += 1
    t_483.Timer = tick()

    if t_483.Time > 4 and v2321 == false then
        v2321 = true
        wait(1.5)
        v2321 = false
    end
end

v2.Humanoid.Jumping:connect(v2319)
local t_484 = {}

local function UpdateCrosshair(arg387, arg388) -- line: 5361
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] DataFolder (copy)
    --  [3] t_484 (copy)
    --  [4] animationTrack_1 (copy)
    --  [5] UserInputService (copy)
    --  [6] mouse (copy)

    local v2324 = if not arg387 then false else true
    arg387 = v2324
    v2324 = if not arg388 then false else true
    arg388 = v2324
    v2324 = MainScreenGui.Aim
    local v2325 = DataFolder.CursorImage.Value
    local v2326 = if not _G.MobileShiftLock then false else true

    if
        t_484.aimed ~= arg387
        or t_484.show ~= arg388
        or t_484.cursor ~= v2325
        or t_484.shift ~= v2326
    then
        t_484.aimed, t_484.show, t_484.cursor, t_484.shift = arg387, arg388, v2325, v2326

        if v2325 ~= "" then
            v2324.CursorImage.Image = ("rbxthumb://type=Asset&id=%s&w=420&h=420"):format(v2325)
            v2324.BackgroundTransparency = 1
            v2324.CursorImage.Visible = true
            v2324.Top.Visible = false
            v2324.Bottom.Visible = false
            v2324.Right.Visible = false
            v2324.Left.Visible = false
        else
            v2324.BackgroundTransparency = 0
            v2324.CursorImage.Visible = false
            v2324.Top.Visible = true
            v2324.Bottom.Visible = true
            v2324.Right.Visible = true
            v2324.Left.Visible = true
        end

        if arg387 then
            _G.Aimed = true
            _G.UpdateAimed(true)
            v2324.Visible = true
            v2324.CursorImage.Size = UDim2.new(0, 20, 0, 20)
            v2324.Top.Position = UDim2.new(0.5, 0, 0.5, -9)
            v2324.Bottom.Position = UDim2.new(0.5, 0, 0.5, 9)
            v2324.Right.Position = UDim2.new(0.5, 9, 0.5, 0)
            v2324.Left.Position = UDim2.new(0.5, -9, 0.5, 0)
        else
            _G.Aimed = false
            _G.UpdateAimed(false)
            v2324.Visible = arg388
            v2324.CursorImage.Size = UDim2.new(0, 28, 0, 28)
            v2324.Top.Position = UDim2.new(0.5, 0, 0.5, -15)
            v2324.Bottom.Position = UDim2.new(0.5, 0, 0.5, 15)
            v2324.Right.Position = UDim2.new(0.5, 15, 0.5, 0)
            v2324.Left.Position = UDim2.new(0.5, -15, 0.5, 0)
        end

        if v2326 then
            v2324.Position = UDim2.new(0.5, 0, 0.5, -19)
        end
    end

    if arg387 then
        if not animationTrack_1.IsPlaying then
            animationTrack_1:Play()
        end

        if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
            _G.UpdateAimed(true)
        end
    elseif animationTrack_1.IsPlaying then
        animationTrack_1:Stop()
        _G.UpdateAimed(false)
    end

    v2325 = if arg387 then "rbxassetid://33410686" else if not arg388 then "" else "rbxassetid://33410686"

    if mouse.Icon ~= v2325 then
        mouse.Icon = v2325
    end

    if not v2326 then
        v2324.Position = UDim2.new(0, mouse.X, 0, mouse.Y)
    end
end

do
    local function findImageDecal(arg389) -- line: 5441
        -- upvalues:
        --  [1] MarketplaceService (copy)

        local v2327 = arg389

        while true do
            if not (arg389 - v2327 < 20) then
                break
            end

            local Success_3, Result_2 = pcall(function() -- line: 5445
                -- upvalues:
                --  [1] MarketplaceService (ref)
                --  [2] v2327 (ref)

                return MarketplaceService:GetProductInfo(v2327)
            end)

            if
                Success_3
                and Result_2
                and Result_2.AssetTypeId == 1
                and Result_2.Creator.Id == Result_2.Creator.Id
            then
                return v2327
            end

            v2327 -= 1

            if (arg389 - v2327) % 25 ~= 0 then
                continue
            end

            task.wait()
        end

        warn("a")

        return false
    end

    local v2328 = false
    local v2329 = nil

    local function u114(arg390) -- line: 5467
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] Crew (copy)

        if arg390 and tonumber(arg390) and arg390 ~= "no cursor" and arg390 ~= nil and arg390 ~= 0 then
            MainScreenGui.Aim.CursorImage.Image = ("rbxthumb://type=Asset&id=%s&w=420&h=420"):format(
                arg390
            )

            return
        end

        Crew.Settings.Crosshair.Frame.TextBox.PlaceholderText = "Enter a valid Image-ID"
        warn("b")
    end

    Crew.Settings.Crosshair.Frame.TextBox.FocusLost:Connect(function() -- line: 5476
        -- upvalues:
        --  [1] v2328 (ref)
        --  [2] Crew (copy)
        --  [3] findImageDecal (copy)
        --  [4] v2329 (ref)
        --  [5] u114 (copy)
        --  [6] MainScreenGui (copy)
        --  [7] MainEvent (copy)

        if not v2328 then
            v2328 = true
            Crew.Settings.Crosshair.Frame.TextBox.Active = false
            Crew.Settings.Crosshair.Frame.TextBox.TextEditable = false
            local Text = Crew.Settings.Crosshair.Frame.TextBox.Text
            Crew.Settings.Crosshair.Frame.TextBox.Text = "Searching: " .. Text

            if tonumber(Text) then
                local Success_4, Result_3 = pcall(function() -- line: 5487
                    -- upvalues:
                    --  [1] findImageDecal (ref)
                    --  [2] Text (copy)

                    return (findImageDecal((tonumber(Text))))
                end)

                if Success_4 then
                    v2329 = Result_3
                    u114(Result_3)

                    if v2329 then
                        MainScreenGui.Aim.CursorImage.Image = ("rbxthumb://type=Asset&id=%s&w=420&h=420"):format(
                            v2329
                        )
                        MainEvent:FireServer("UpdateCursorImage", v2329)
                    end
                else
                    warn("c-", Result_3)
                end
            else
                Crew.Settings.Crosshair.Frame.TextBox.PlaceholderText = "Enter a valid Image-ID"
                warn("b")
            end

            Crew.Settings.Crosshair.Frame.TextBox.Text = Text
            Crew.Settings.Crosshair.Frame.TextBox.Active = true
            Crew.Settings.Crosshair.Frame.TextBox.TextEditable = true
            v2328 = false
        end
    end)
end
local v2332 = false
local v2333 = false

function v2319() --[[ UpdateMobileUI ]] -- line: 5517
    -- upvalues:
    --  [1] MainModule_m (copy)
    --  [2] MainScreenGui (copy)
    --  [3] v2333 (ref)

    if MainModule_m.IsMobile() then
        MainScreenGui.ChargeButton.Visible = v2333
    end
end

v2.ChildAdded:Connect(function(child_17: Instance) -- line: 5523
    -- upvalues:
    --  [1] v2332 (ref)
    --  [2] v2333 (ref)
    --  [3] MainModule_m (copy)
    --  [4] MainScreenGui (copy)

    local Name_4 = child_17.Name

    if Name_4 == "[Katana]" then
        v2332 = true

        return
    end

    if Name_4 == "[Knife]" then
        v2333 = true

        if child_17:IsA("Tool") and MainModule_m.IsMobile() then
            MainScreenGui.ChargeButton.Visible = v2333
        end
    end
end)
v2.ChildRemoved:Connect(function(child_18: Instance) -- line: 5535
    -- upvalues:
    --  [1] v2332 (ref)
    --  [2] v2333 (ref)
    --  [3] MainModule_m (copy)
    --  [4] MainScreenGui (copy)

    local Name_5 = child_18.Name

    if Name_5 == "[Katana]" then
        v2332 = false

        return
    end

    if Name_5 == "[Knife]" then
        v2333 = false

        if child_18:IsA("Tool") and MainModule_m.IsMobile() then
            MainScreenGui.ChargeButton.Visible = v2333
        end
    end
end)
v2319()
v2319 = MainScreenGui.Bar.HP.bar
local New_54 = UDim2.new
New_54 = New_54(Humanoid.Health / Humanoid.MaxHealth * 0.95, 0, 0.83, 0)
v2319.Size = New_54
Humanoid:GetPropertyChangedSignal("Health"):Connect(function() -- line: 5551
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] Humanoid (copy)

    MainScreenGui.Bar.HP.bar.Size = UDim2.new(
        Humanoid.Health / Humanoid.MaxHealth * 0.95,
        0,
        0.83,
        0
    )
end)
do
    local Armor_1 = BodyEffects:FindFirstChild("Armor")

    function v2319() --[[ Update ]] -- line: 5560
        -- upvalues:
        --  [1] Armor_1 (copy)
        --  [2] MainScreenGui (copy)

        MainScreenGui.Bar.Armor.bar.Size = UDim2.new(Armor_1.Value / 200 * 0.95, 0, 0.83, 0)
    end

    v2319()
    Armor_1:GetPropertyChangedSignal("Value"):Connect(v2319)
end
task.spawn(function() -- line: 5572
    -- upvalues:
    --  [1] MainScreenGui (copy)
    --  [2] ReplicatedStorage (copy)
    --  [3] MainModule_m (copy)
    --  [4] v2 (copy)

    local color_17 = Color3.fromRGB(255, 255, 255)
    local color_18 = Color3.fromRGB(121, 121, 121)
    local AmmoFrame = MainScreenGui.AmmoFrame
    local t_485 = {}
    local t_486 = {}
    local v2349 = nil
    local v2350 = 0
    local v2351 = 0
    local Frame_2 = AmmoFrame.Frame
    local AmmoG = ReplicatedStorage.AmmoG
    AmmoFrame.Visible = false

    local _ = function(arg393, arg394, arg395) --[[ Read ]] -- line: 5586
        local v2352 = arg393:GetAttribute(arg394)

        if v2352 == nil then
            local v2353 = arg393:FindFirstChild(arg395)
            local v2354 = v2353

            if v2354 then
                v2354 = v2353.Value
            end

            v2352 = v2354
        end

        return (math.floor(tonumber(v2352) or 0))
    end

    local function Build(arg396) -- line: 5595
        -- upvalues:
        --  [1] Frame_2 (copy)
        --  [2] t_485 (copy)
        --  [3] AmmoG (copy)
        --  [4] color_18 (copy)
        --  [5] v2350 (ref)
        --  [6] v2351 (ref)

        for _, child_4 in ipairs(Frame_2:GetChildren()) do
            if child_4:IsA("ImageLabel") then
                child_4:Destroy()
            end
        end

        table.clear(t_485)

        for index_21 = arg396, 1, -1 do
            local v2356 = AmmoG:Clone()
            v2356.Name = tostring(index_21)
            v2356.ImageColor3 = color_18
            v2356.Parent = Frame_2
            t_485[index_21] = v2356
        end

        v2350, v2351 = arg396, 0
    end

    local function Refresh_1() --[[ Refresh ]] -- line: 5612
        -- upvalues:
        --  [1] v2349 (ref)
        --  [2] v2350 (ref)
        --  [3] Build (copy)
        --  [4] v2351 (ref)
        --  [5] t_485 (copy)
        --  [6] color_17 (copy)
        --  [7] color_18 (copy)

        if not v2349 then
            return
        end

        local v2357 = v2349
        local v2358 = v2357:GetAttribute("Max")

        if v2358 == nil then
            local MaxAmmo = v2357:FindFirstChild("MaxAmmo")
            local v2359 = MaxAmmo

            if v2359 then
                v2359 = MaxAmmo.Value
            end

            v2358 = v2359
        end

        local floorValue_2 = math.floor(tonumber(v2358) or 0)

        if floorValue_2 ~= v2350 then
            Build(floorValue_2)
        end

        local v2360 = v2349
        local v2361 = v2360:GetAttribute("ClientAmmo")

        if v2361 == nil then
            local Ammo = v2360:FindFirstChild("Ammo")
            local v2362 = Ammo

            if v2362 then
                v2362 = Ammo.Value
            end

            v2361 = v2362
        end

        local clampedValue_43 = math.clamp(math.floor(tonumber(v2361) or 0), 0, floorValue_2)

        if clampedValue_43 == v2351 then
            return
        end

        for index_22 = math.min(clampedValue_43, v2351) + 1, math.max(clampedValue_43, v2351) do
            local v2364 = t_485[index_22]
            local v2365 = clampedValue_43 >= index_22 and color_17 or color_18
            v2364.ImageColor3 = v2365
        end

        v2351 = clampedValue_43
    end

    local _ = function(arg397) --[[ Watch ]] -- line: 5629
        -- upvalues:
        --  [1] t_486 (copy)
        --  [2] Refresh_1 (copy)

        if arg397:IsA("ValueBase") and (arg397.Name == "Ammo" or arg397.Name == "MaxAmmo") then
            table.insert(t_486, arg397.Changed:Connect(Refresh_1))
        end
    end

    local function SetGun(arg398) -- line: 5635
        -- upvalues:
        --  [1] v2349 (ref)
        --  [2] t_486 (copy)
        --  [3] AmmoFrame (copy)
        --  [4] Refresh_1 (copy)

        if arg398 == v2349 then
            return
        end

        for _, val_70 in ipairs(t_486) do
            val_70:Disconnect()
        end

        table.clear(t_486)
        v2349 = arg398
        AmmoFrame.Visible = if arg398 == nil then false else true

        if not arg398 then
            return
        end

        table.insert(t_486, arg398:GetAttributeChangedSignal("ClientAmmo"):Connect(Refresh_1))
        table.insert(t_486, arg398:GetAttributeChangedSignal("Max"):Connect(Refresh_1))
        local v2371 = ipairs
        arg398:GetAttributeChangedSignal("Max"):Connect(Refresh_1)

        for _, val_71 in v2371(arg398:GetChildren()) do
            if val_71:IsA("ValueBase") and (val_71.Name == "Ammo" or val_71.Name == "MaxAmmo") then
                table.insert(t_486, val_71.Changed:Connect(Refresh_1))
            end
        end

        table.insert(t_486, arg398.ChildAdded:Connect(function(child_5: Instance) -- line: 5652
            -- upvalues:
            --  [1] t_486 (ref)
            --  [2] Refresh_1 (ref)

            if child_5:IsA("ValueBase") and (child_5.Name == "Ammo" or child_5.Name == "MaxAmmo") then
                table.insert(t_486, child_5.Changed:Connect(Refresh_1))
            end

            Refresh_1()
        end))
        Refresh_1()
    end

    local function Evaluate() -- line: 5661
        -- upvalues:
        --  [1] MainModule_m (ref)
        --  [2] v2 (ref)
        --  [3] SetGun (copy)

        local v2375 = MainModule_m.GunHold(v2)
        SetGun(v2375 and v2375[1] or nil)
    end

    v2.ChildAdded:Connect(Evaluate)
    v2.ChildRemoved:Connect(Evaluate)
    local v2378 = MainModule_m.GunHold(v2)
    SetGun(v2378 and v2378[1] or nil)
end)
local Information_1 = DataFolder.Information.Raining

function v2319() --[[ IsRaining ]] -- line: 5678
    -- upvalues:
    --  [1] Information_1 (copy)

    return if bit32.band(Information_1.Value, 1) ~= 1 then false else true
end

function New_54() --[[ IsRainSoundOn ]] -- line: 5681
    -- upvalues:
    --  [1] Information_1 (copy)

    return if bit32.band(Information_1.Value, 2) ~= 2 then false else true
end

do
    local v2383 = _G
    local v2384 = v2319()
    v2383.Rain = v2384
    v2319 = _G
    v2383 = New_54()
    v2319.RainSound = v2383
end

if _G.IsOutdoor == nil then
    _G.IsOutdoor = true
end

local New_55 = TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local New_56 = TweenInfo.new
local EasingDirection_InOut_1 = Enum.EasingDirection.InOut
New_56 = New_56(3, Enum.EasingStyle.Sine, EasingDirection_InOut_1)
local Texture = ReplicatedStorage.RAINPOUR.RAIN.Texture
EasingDirection_InOut_1 = Color3.fromRGB
local gradient = ColorSequence.new(EasingDirection_InOut_1(222, 232, 244))

local function Fade(arg400) -- line: 5735
    local t_487 = {}

    for _, val_72 in ipairs(arg400) do
        table.insert(t_487, NumberSequenceKeypoint.new(val_72[1], val_72[2]))
    end

    return NumberSequence.new(t_487)
end

EasingDirection_InOut_1 = {
    Name = "Near",
    Size = Vector3.new(60, 40, 60),
    Forward = 18,
    Height = 23,
    WindScale = 1.3,
    Props = nil
}
local t_490 = {
    Texture = Texture,
    Rate = 1900,
    Lifetime = nil,
    Speed = nil,
    Orientation = nil,
    Rotation = nil,
    Size = nil,
    Squash = nil,
    Transparency = nil,
    Color = nil,
    LightEmission = 0.3,
    LightInfluence = 0.5
}
local New_58 = NumberRange.new
local v2392 = 0.68
New_58 = New_58(v2392, 0.85)
t_490.Lifetime = New_58
New_58 = NumberRange.new
v2392 = 66
New_58 = New_58(v2392, 78)
t_490.Speed = New_58
t_490.Orientation = Enum.ParticleOrientation.VelocityParallel
New_58 = NumberRange.new
v2392 = 90
New_58 = New_58(v2392)
t_490.Rotation = New_58
New_58 = NumberSequence.new
v2392 = 0.45
New_58 = New_58(v2392)
t_490.Size = New_58
New_58 = NumberSequence.new
v2392 = 3.5
New_58 = New_58(v2392)
t_490.Squash = New_58
New_58 = { 0, 1 }
local v2398 = 0.65
local t_492 = { 0.15, v2398 }
v2398 = 0.82
do
    local t_493 = { v2398, 0.67 }
    v2398 = { 1, 1 }
    v2392 = { New_58, t_492, t_493, v2398 }
    New_58 = Fade(v2392)
    t_490.Transparency = New_58
    New_58 = ColorSequence.new
    v2392 = Color3.fromRGB
    New_58 = New_58(v2392(220, 228, 240))
    t_490.Color = New_58
    EasingDirection_InOut_1.Props = t_490
    t_490 = {
        Name = "Mid",
        Size = Vector3.new(200, 56, 200),
        Forward = 85,
        Height = 30,
        WindScale = 1.3,
        Props = nil
    }
    New_58 = {
        Texture = Texture,
        Rate = 1750,
        Lifetime = nil,
        Speed = nil,
        Orientation = nil,
        Rotation = nil,
        Size = nil,
        Squash = nil,
        Transparency = nil,
        Color = nil,
        LightEmission = 0.25,
        LightInfluence = 0.55
    }
    v2392 = NumberRange.new(0.85, 1.1)
    New_58.Lifetime = v2392
    v2392 = NumberRange.new(63, 72)
    New_58.Speed = v2392
    v2392 = Enum.ParticleOrientation.VelocityParallel
    New_58.Orientation = v2392
    v2392 = NumberRange.new(90)
    New_58.Rotation = v2392
    v2392 = NumberSequence.new(0.65)
    New_58.Size = v2392
    v2392 = NumberSequence.new(4.5)
    New_58.Squash = v2392
    v2398 = 1
    t_492 = { 0, v2398 }
    v2398 = 0.18
    t_493 = { v2398, 0.62 }
    v2398 = { 0.82, 0.64 }
    v2392 = Fade({ t_492, t_493, v2398, { 1, 1 } })
    New_58.Transparency = v2392
    v2392 = ColorSequence.new
    t_492 = Color3.fromRGB
    v2398 = 234
    v2392 = v2392(t_492(210, 220, v2398))
    New_58.Color = v2392
    t_490.Props = New_58
    New_58 = {
        Name = "Curtain",
        Size = Vector3.new(300, 90, 300),
        Forward = 200,
        Height = 35,
        WindScale = 1.1,
        Props = nil
    }
    v2392 = {
        Texture = Texture,
        Rate = 400,
        Lifetime = nil,
        Speed = nil,
        Orientation = nil,
        Rotation = nil,
        Size = nil,
        Squash = nil,
        Transparency = nil,
        Color = nil,
        LightEmission = 0,
        LightInfluence = 0.7
    }
    t_492 = NumberRange.new(1.15, 1.4)
    v2392.Lifetime = t_492
    t_492 = NumberRange.new(64, 72)
    v2392.Speed = t_492
    v2392.Orientation = Enum.ParticleOrientation.VelocityParallel
    t_492 = NumberRange.new(90)
    v2392.Rotation = t_492
    t_492 = NumberSequence.new(1.4)
    v2392.Size = t_492
    t_492 = NumberSequence.new(9)
    v2392.Squash = t_492
    v2398 = 0
    t_492 = { v2398, 1 }
    v2398 = { 0.2, 0.83 }
    t_493 = { 0.8, 0.83 }
    local v2418 = Fade({ t_492, v2398, t_493, { 1, 1 } })
    v2392.Transparency = v2418
    t_492 = ColorSequence.new
    v2398 = 175
    t_492 = t_492(Color3.fromRGB(165, v2398, 190))
    v2392.Color = t_492
    New_58.Props = v2392
    v2392 = {
        Name = "Haze",
        Size = Vector3.new(300, 50, 300),
        Forward = 210,
        Height = 25,
        WindScale = 0.3,
        Props = nil
    }
    t_492 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Rate = 24,
        Lifetime = nil,
        Speed = nil,
        Orientation = nil,
        Rotation = nil,
        RotSpeed = nil,
        Size = nil,
        Transparency = nil,
        Color = nil,
        LightEmission = 0,
        LightInfluence = 0.6
    }
    v2398 = 5.5
    t_492.Lifetime = NumberRange.new(4.5, v2398)
    v2398 = 11
    t_492.Speed = NumberRange.new(7, v2398)
    t_492.Orientation = Enum.ParticleOrientation.FacingCamera
    v2398 = 360
    t_492.Rotation = NumberRange.new(0, v2398)
    v2398 = 5
    t_492.RotSpeed = NumberRange.new(-5, v2398)
    v2398 = { 0, 40 }
    t_493 = { v2398, { 1, 80 } }
    t_492.Size = Fade(t_493)
    v2398 = { 0, 1 }
    t_493 = { 0.3, 0.8 }
    v2418 = { 0.7, 0.8 }
    local t_508 = { v2398, t_493, v2418, { 1, 1 } }
    t_492.Transparency = Fade(t_508)
    t_493 = Color3.fromRGB
    v2398 = 160
    t_492.Color = ColorSequence.new(t_493(v2398, 170, 185))
    v2392.Props = t_492
    t_492 = {
        Name = "Spray",
        Size = Vector3.new(90, 2, 90),
        Forward = 20,
        Height = 0.8,
        Ground = true,
        WindScale = 0.15,
        Props = nil
    }
    t_493 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Rate = 50,
        Lifetime = nil,
        Speed = nil,
        Orientation = nil,
        Rotation = nil,
        RotSpeed = nil,
        Size = nil,
        Transparency = nil,
        Color = nil,
        LightEmission = 0,
        LightInfluence = 0.7
    }
    v2418 = NumberRange.new
    v2398 = 2.5
    v2418 = v2418(v2398, 3.5)
    t_493.Lifetime = v2418
    v2418 = NumberRange.new
    v2398 = -2
    v2418 = v2418(v2398, -0.5)
    t_493.Speed = v2418
    t_493.Orientation = Enum.ParticleOrientation.FacingCamera
    v2418 = NumberRange.new
    v2398 = 0
    v2418 = v2418(v2398, 360)
    t_493.Rotation = v2418
    v2418 = NumberRange.new
    v2398 = -8
    v2418 = v2418(v2398, 8)
    t_493.RotSpeed = v2418
    v2418 = { 0, 6 }
    v2398 = { v2418, { 1, 12 } }
    v2418 = Fade(v2398)
    t_493.Size = v2418
    v2418 = { 0, 1 }
    t_508 = { 0.4, 0.8 }
    v2398 = { v2418, t_508, { 1, 1 } }
    v2418 = Fade(v2398)
    t_493.Transparency = v2418
    v2418 = ColorSequence.new
    v2398 = Color3.fromRGB
    v2418 = v2418(v2398(185, 195, 208))
    t_493.Color = v2418
    t_492.Props = t_493
end
local t_488 = { EasingDirection_InOut_1, t_490, New_58, v2392, t_492 }
local t_519 = { Brightness = -0.08, Contrast = 0.11, Saturation = -0.36, TintColor = nil }
v2392 = 218
t_519.TintColor = Color3.fromRGB(208, v2392, 236)
local t_520 = { Brightness = 0, Contrast = 0, Saturation = 0, TintColor = nil }
EasingDirection_InOut_1 = Color3.new
v2392 = 1
EasingDirection_InOut_1 = EasingDirection_InOut_1(v2392, 1, 1)
t_520.TintColor = EasingDirection_InOut_1
local New_77 = RaycastParams.new()
v2392 = Enum.RaycastFilterType.Exclude
New_77.FilterType = v2392
v2392 = RaycastParams.new()
v2392.FilterType = Enum.RaycastFilterType.Include
v2392.FilterDescendantsInstances = { workspace.MAP }
local UserGameSettings = UserSettings():GetService("UserGameSettings")

function EasingDirection_InOut_1() --[[ CalcQualityScale ]] -- line: 5815
    -- upvalues:
    --  [1] UserGameSettings (copy)
    --  [2] UserInputService (copy)

    local Value_10 = UserGameSettings.SavedQualityLevel.Value
    local v2464 = if Value_10 == 0 then 0.6 else math.clamp(Value_10 / 10, 0.25, 1)
    v2464 = if not UserInputService.TouchEnabled then v2464 else if UserInputService.KeyboardEnabled then v2464 else v2464 * 0.3

    return v2464
end

local v2465 = EasingDirection_InOut_1()
v2398 = if _G.Rain and _G.IsOutdoor then 1 else 0

local _ = function() --[[ RigAlive ]] -- line: 5827
    local RainRig = _G.RainRig

    return RainRig and (if RainRig.Folder.Parent == nil then false else if RainRig.Splash.Parent == nil then false else RainRig.Grade.Parent ~= nil)
end

local function TweenRainTo(arg401, arg402) -- line: 5832
    -- upvalues:
    --  [1] v2398 (ref)
    --  [2] New_55 (copy)
    --  [3] v2465 (ref)
    --  [4] TweenService (copy)
    --  [5] New_56 (copy)
    --  [6] t_519 (copy)
    --  [7] t_520 (copy)

    v2398 = arg401
    local v2469 = arg402 or New_55
    arg402 = v2469
    v2469 = _G.RainRig

    if not v2469 then
        return
    end

    local v2470 = v2465

    for _, val_73 in ipairs(v2469.Folder:GetDescendants()) do
        if val_73:IsA("ParticleEmitter") then
            TweenService:Create(
                val_73,
                arg402,
                { Rate = math.floor(val_73:GetAttribute("BaseRate") * arg401 * v2470) }
            ):Play()
        end
    end

    if v2469.Grade and v2469.Grade.Parent then
        local v2473 = TweenService
        local Grade = v2469.Grade
        v2473:Create(Grade, _G.Rain and New_56 or arg402, _G.Rain and t_519 or t_520):Play()
    end

    local RainSoundInstance = _G.RainSoundInstance

    if RainSoundInstance then
        v2469 = if _G.Rain then if not (arg401 > 0) then 0.25 else 0.8 else 0
        TweenService:Create(RainSoundInstance, arg402, { Volume = v2469 }):Play()
        v2469 = RainSoundInstance:FindFirstChildOfClass("EqualizerSoundEffect")

        if v2469 then
            local v2477 = arg401 <= 0 and true
            local t_523 = { HighGain = nil, MidGain = nil }
            local v2478 = TweenService
            t_523.HighGain = if not v2477 then 0 else -22
            t_523.MidGain = if not v2477 then 0 else -7
            v2478:Create(v2469, arg402, t_523):Play()
        end
    end
end

_ = function(arg403) --[[ MakeEmitter ]] -- line: 5860
    local ParticleEmitter = Instance.new("ParticleEmitter")

    for key_81, val_74 in pairs(arg403) do
        ParticleEmitter[key_81] = val_74
    end

    return ParticleEmitter
end

local function BuildRig() -- line: 5868
    -- upvalues:
    --  [1] t_488 (copy)
    --  [2] ReplicatedStorage (copy)
    --  [3] Fade (copy)
    --  [4] Lighting_1 (copy)

    local Folder_6 = Instance.new("Folder")
    Folder_6.Name = "Rain"
    local t_524 = {}

    for _, val_75 in ipairs(t_488) do
        local Part_14 = Instance.new("Part")
        Part_14.Name = val_75.Name
        Part_14.Anchored = true
        Part_14.CanCollide = false
        Part_14.CanQuery = false
        Part_14.CanTouch = false
        Part_14.CastShadow = false
        Part_14.Transparency = 1
        Part_14.Size = val_75.Size
        local Props = val_75.Props
        local ParticleEmitter_1 = Instance.new("ParticleEmitter")

        for key_83, val_76 in pairs(Props) do
            ParticleEmitter_1[key_83] = val_76
        end

        ParticleEmitter_1.EmissionDirection = Enum.NormalId.Bottom
        ParticleEmitter_1.Shape = Enum.ParticleEmitterShape.Box
        ParticleEmitter_1.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        ParticleEmitter_1:SetAttribute("BaseRate", val_75.Props.Rate)
        ParticleEmitter_1.Rate = 0
        ParticleEmitter_1.Parent = Part_14
        Part_14.Parent = Folder_6
        t_524[val_75] = { Part_14, ParticleEmitter_1 }
    end

    local Attachment_11 = Instance.new("Attachment")
    Attachment_11.Name = "RainSplash"
    local v2480 = ReplicatedStorage.RAINSPLASH.SPLASH:Clone()
    v2480.Enabled = false
    v2480.Size = Fade({ { 0, 0.1 }, { 0.3, 0.9 }, { 1, 1.1 } })
    v2480.Squash = NumberSequence.new(0.6)
    v2480.Transparency = Fade({ { 0, 0.3 }, { 0.5, 0.6 }, { 1, 1 } })
    v2480.Lifetime = NumberRange.new(0.14, 0.22)
    v2480.Color = ColorSequence.new(Color3.fromRGB(215, 225, 235))
    v2480.LightEmission = 0.1
    v2480.LightInfluence = 0.6
    v2480.Parent = Attachment_11
    local v2481 = ReplicatedStorage.RAINSPLASH.RIPPLE:Clone()
    v2481.Enabled = false
    v2481.Texture = "rbxassetid://9872919636"
    v2481.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
    v2481.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
    v2481.Size = Fade({ { 0, 0.1 }, { 1, 0.7 } })
    v2481.Transparency = Fade({ { 0, 0.75 }, { 1, 1 } })
    v2481.Color = ColorSequence.new(Color3.fromRGB(200, 210, 222))
    v2481.LightEmission = 0.3
    v2481.LightInfluence = 0.3
    v2481.Lifetime = NumberRange.new(0.6, 0.85)
    v2481.Parent = Attachment_11
    Attachment_11.Parent = workspace.Terrain
    Folder_6.Parent = workspace.Ignored
    local v2482 = Lighting_1:FindFirstChild("RainGrade")

    if not v2482 then
        v2482 = Instance.new("ColorCorrectionEffect")
        v2482.Name = "RainGrade"
        v2482.Parent = Lighting_1
    end

    local RainSoundInstance_1 = _G.RainSoundInstance

    if not RainSoundInstance_1 or not RainSoundInstance_1.Parent then
        local v2483 = ReplicatedStorage.RAINPOUR.Sound:Clone()
        v2483.Volume = 0
        v2483.Looped = true
        Instance.new("EqualizerSoundEffect").Parent = v2483
        v2483.Parent = workspace
        _G.RainSoundInstance = v2483
    end

    _G.RainRig = {
        Folder = Folder_6,
        Parts = t_524,
        Splash = Attachment_11,
        Crown = v2480,
        Ripple = v2481,
        Grade = v2482
    }
end

EasingDirection_InOut_1 = { "Left Arm", "LeftHand" }
t_490 = { "Right Arm", "RightHand" }
New_58 = { "Head" }
do
    local t_541 = { EasingDirection_InOut_1, t_490, New_58, { "Torso", "LowerTorso" } }

    local function FindPart(arg404, arg405) -- line: 5949
        for _, val_77 in ipairs(arg405) do
            local v2491 = arg404:FindFirstChild(val_77)

            if v2491 and v2491:IsA("BasePart") then
                return v2491
            end
        end
    end

    local function AttachRunoff(arg406) -- line: 5958
        -- upvalues:
        --  [1] t_541 (copy)
        --  [2] FindPart (copy)
        --  [3] Texture (copy)
        --  [4] Fade (copy)
        --  [5] gradient (copy)

        local t_546 = {}

        for _, val_78 in ipairs(t_541) do
            local v2492 = FindPart(arg406, val_78)

            if v2492 then
                local Attachment_12 = Instance.new("Attachment")
                Attachment_12.Name = "RainRunoff"
                local v2493 = -v2492.Size.Y / 2
                local v2494 = if val_78[1] ~= "Head" then 0 else -v2492.Size.Z * 0.3 or 0
                Attachment_12.Position = Vector3.new(0, v2493, v2494)
                local t_547 = {
                    Texture = Texture,
                    Rate = 0,
                    EmissionDirection = Enum.NormalId.Bottom,
                    Orientation = Enum.ParticleOrientation.FacingCameraWorldUp,
                    Squash = Fade({ { 0, 0 }, { 0.2, 0.6 }, { 1, 1.5 } }),
                    Lifetime = NumberRange.new(0.55, 0.75),
                    Speed = NumberRange.new(0, 0.4),
                    SpreadAngle = Vector2.new(8, 8),
                    Acceleration = Vector3.new(0, -60, 0),
                    Size = Fade({ { 0, 0.06 }, { 0.15, 0.12 }, { 1, 0.11 } }),
                    Transparency = Fade({ { 0, 0.5 }, { 0.15, 0.1 }, { 1, 0.5 } }),
                    Color = gradient,
                    LightEmission = 0.2,
                    LightInfluence = 0.5
                }
                local ParticleEmitter_2 = Instance.new("ParticleEmitter")

                for key_86, val_79 in pairs(t_547) do
                    ParticleEmitter_2[key_86] = val_79
                end

                ParticleEmitter_2:SetAttribute(
                    "BaseRate",
                    3 * (if val_78[1] ~= "Torso" then 1 else 1.6)
                )
                ParticleEmitter_2.Parent = Attachment_12
                Attachment_12.Parent = v2492
                table.insert(t_546, ParticleEmitter_2)
            end
        end

        return t_546
    end

    local function AttachContact(arg407) -- line: 5986
        -- upvalues:
        --  [1] Texture (copy)
        --  [2] Fade (copy)
        --  [3] gradient (copy)

        local Head_2 = arg407:FindFirstChild("Head")

        if not Head_2 or not Head_2:IsA("BasePart") then
            return nil
        end

        local t_559 = {}

        for index_23 = 1, 7 do
            local Attachment_13 = Instance.new("Attachment")
            Attachment_13.Name = "RainRunoff"
            local t_560 = {
                Enabled = false,
                Texture = Texture,
                LockedToPart = true,
                EmissionDirection = Enum.NormalId.Bottom,
                Orientation = Enum.ParticleOrientation.VelocityParallel,
                Rotation = NumberRange.new(90),
                Lifetime = NumberRange.new(0.06),
                Speed = NumberRange.new(40),
                SpreadAngle = Vector2.zero,
                Size = NumberSequence.new(0.06),
                Squash = NumberSequence.new(3),
                Transparency = Fade({ { 0, 0.75 }, { 0.3, 0.5 }, { 1, 0.45 } }),
                Color = gradient,
                LightEmission = 0.1,
                LightInfluence = 0.85
            }
            local ParticleEmitter_3 = Instance.new("ParticleEmitter")

            for key_87, val_80 in pairs(t_560) do
                ParticleEmitter_3[key_87] = val_80
            end

            ParticleEmitter_3.Parent = Attachment_13
            Attachment_13.Parent = Head_2
            local Attachment_14 = Instance.new("Attachment")
            Attachment_14.Name = "RainRunoff"
            local t_565 = {
                Enabled = false,
                Texture = Texture,
                LockedToPart = true,
                EmissionDirection = Enum.NormalId.Top,
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                Speed = NumberRange.new(0.01),
                SpreadAngle = Vector2.zero,
                Lifetime = NumberRange.new(0.12, 0.16),
                Rotation = NumberRange.new(0, 360),
                Size = Fade({ { 0, 0.07 }, { 0.35, 0.18 }, { 1, 0.22 } }),
                Transparency = Fade({ { 0, 0.1 }, { 0.4, 0.35 }, { 1, 1 } }),
                Color = gradient,
                LightEmission = 0.2,
                LightInfluence = 0.7,
                ZOffset = 0.06
            }
            local ParticleEmitter_4 = Instance.new("ParticleEmitter")

            for key_88, val_81 in pairs(t_565) do
                ParticleEmitter_4[key_88] = val_81
            end

            ParticleEmitter_4.Parent = Attachment_14
            local t_574 = {
                Enabled = false,
                Texture = "rbxasset://textures/particles/smoke_main.dds",
                LockedToPart = true,
                EmissionDirection = Enum.NormalId.Top,
                Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
                Speed = NumberRange.new(0.01),
                SpreadAngle = Vector2.zero,
                Lifetime = NumberRange.new(0.8, 1),
                Rotation = NumberRange.new(0, 360),
                Size = Fade({ { 0, 0.12 }, { 0.25, 0.3 }, { 1, 0.38 } }),
                Transparency = Fade({ { 0, 0.8 }, { 0.15, 0.55 }, { 0.6, 0.7 }, { 1, 1 } }),
                Color = ColorSequence.new(Color3.fromRGB(58, 66, 76)),
                LightEmission = 0,
                LightInfluence = 0.8,
                ZOffset = 0.05
            }
            local ParticleEmitter_5 = Instance.new("ParticleEmitter")

            for key_89, val_82 in pairs(t_574) do
                ParticleEmitter_5[key_89] = val_82
            end

            ParticleEmitter_5.Parent = Attachment_14
            Attachment_14.Parent = Head_2
            t_559[index_23] = {
                DropPoint = Attachment_13,
                Drop = ParticleEmitter_3,
                Surface = Attachment_14,
                Flatten = ParticleEmitter_4,
                Absorb = ParticleEmitter_5
            }
        end

        return { Head = Head_2, Slots = t_559, Next = 1 }
    end

    EasingDirection_InOut_1 = _G
    local v2498 = _G.RainBodies or {}
    EasingDirection_InOut_1.RainBodies = v2498

    local function DetachBody(arg408) -- line: 6037
        local v2499 = _G.RainBodies[arg408]

        if not v2499 then
            return
        end

        for _, val_83 in ipairs(v2499.Emitters) do
            local Parent_1 = val_83.Parent

            if Parent_1 and Parent_1:IsA("Attachment") and Parent_1.Name == "RainRunoff" then
                Parent_1:Destroy()
            else
                val_83:Destroy()
            end
        end

        if v2499.Contact then
            for _, val_84 in ipairs(v2499.Contact.Slots) do
                val_84.DropPoint:Destroy()
                val_84.Surface:Destroy()
            end
        end

        _G.RainBodies[arg408] = nil
    end

    function v2498() --[[ SweepRunoff ]] -- line: 6059
        -- upvalues:
        --  [1] DetachBody (copy)
        --  [2] Players (copy)

        for key_92, _ in pairs(_G.RainBodies) do
            DetachBody(key_92)
        end

        for _, val_86 in ipairs(Players:GetPlayers()) do
            local Character = val_86.Character

            if Character then
                for _, val_87 in ipairs(Character:GetDescendants()) do
                    if val_87.Name == "RainRunoff" then
                        val_87:Destroy()
                    end
                end
            end
        end
    end

    local function CleanupRain() -- line: 6075
        -- upvalues:
        --  [1] v2498 (copy)

        local RainRig_1 = _G.RainRig

        if RainRig_1 then
            RainRig_1.Folder:Destroy()
            RainRig_1.Splash:Destroy()

            if RainRig_1.Grade then
                RainRig_1.Grade:Destroy()
            end

            _G.RainRig = nil
        end

        v2498()

        if _G.RainSoundInstance then
            _G.RainSoundInstance:Destroy()
            _G.RainSoundInstance = nil
        end

        _G.IsOutdoor = true
    end

    _ = function(arg409) --[[ IsHidden ]] -- line: 6093
        local Head_3 = arg409:FindFirstChild("Head")

        return not Head_3 or Head_3.Transparency > 0.9 or Head_3.LocalTransparencyModifier > 0.5
    end

    local function HeadSurface(arg410) -- line: 6103
        local v2503 = arg410:FindFirstChild("Head")

        if not v2503 or not v2503:IsA("BasePart") then
            return {}
        end

        local t_586 = { { v2503, v2503.Size / 2 } }

        for _, child_6 in ipairs(arg410:GetChildren()) do
            v2503 = child_6:IsA("Accessory")

            if v2503 then
                v2503 = if child_6.AccessoryType == Enum.AccessoryType.Hair then child_6:FindFirstChild(
                    "Handle"
                ) else false
            end

            if v2503 and v2503:IsA("BasePart") and v2503.Transparency < 0.9 then
                local v2505 = v2503.Size / 2
                table.insert(t_586, { v2503, (Vector3.new(v2505.X, v2505.Y * 0.9, v2505.Z)) })
            end
        end

        return t_586
    end

    local function SurfaceHit(arg411, arg412, arg413) -- line: 6120
        local v2506 = nil
        local v2507 = nil
        local Unit_2 = nil

        for _, val_88 in ipairs(arg411) do
            local v2509 = val_88[1]
            local v2510 = val_88[2]

            if v2509.Parent then
                local v2511 = v2509.CFrame
                local v2512 = v2511:PointToObjectSpace(arg412) / v2510
                local v2513 = v2511:VectorToObjectSpace(arg413) / v2510
                local v2514 = v2513:Dot(v2513)
                local v2515 = 2 * v2512:Dot(v2513)
                local v2516 = v2515 * v2515 - 4 * v2514 * (v2512:Dot(v2512) - 1)

                if v2516 >= 0 then
                    local v2518 = (-v2515 - math.sqrt(v2516)) / (2 * v2514)

                    if v2518 >= 0 and v2518 <= 1 and (not v2506 or v2506 > v2518) then
                        local v2519 = (v2512 + v2513 * v2518) * v2510
                        v2506 = v2518
                        v2507 = v2511:PointToWorldSpace(v2519)
                        Unit_2 = v2511:VectorToWorldSpace(v2519 / (v2510 * v2510)).Unit
                    end
                end
            end
        end

        return v2507, Unit_2
    end

    local function RunoffIntact(arg414, arg415) -- line: 6147
        if #arg415.Emitters == 0 then
            return false
        end

        local v2521 = arg415.Contact

        if v2521 then
            if v2521.Head.Parent == arg414 then
                if v2521.Slots[1].Surface.Parent ~= v2521.Head then
                    return false
                end
            else
                return false
            end
        elseif arg414:FindFirstChild("Head") then
            return false
        end

        for _, val_89 in ipairs(arg415.Emitters) do
            v2521 = val_89.Parent

            if v2521 and v2521:IsA("Attachment") then
                v2521 = v2521.Parent
            end

            if not v2521 or v2521.Parent ~= arg414 then
                return false
            end
        end

        return true
    end

    local function UpdateBodies(arg416, arg417) -- line: 6171
        -- upvalues:
        --  [1] Players (copy)
        --  [2] v2465 (ref)
        --  [3] RunoffIntact (copy)
        --  [4] DetachBody (copy)
        --  [5] AttachRunoff (copy)
        --  [6] AttachContact (copy)
        --  [7] HeadSurface (copy)
        --  [8] v2 (copy)
        --  [9] New_77 (copy)
        --  [10] v2398 (ref)

        local RainBodies = _G.RainBodies
        local t_589 = {}

        for _, val_90 in ipairs(Players:GetPlayers()) do
            local Character_1 = val_90.Character
            local v2523 = Character_1

            if v2523 then
                v2523 = Character_1:FindFirstChild("HumanoidRootPart")
            end

            if v2523 and Character_1.Parent then
                local Magnitude_2 = (v2523.Position - arg417).Magnitude

                if Magnitude_2 < 70 then
                    table.insert(t_589, { Character_1, v2523, Magnitude_2 })
                end
            end
        end

        table.sort(t_589, function(arg418, arg419) -- line: 6184
            return arg418[3] < arg419[3]
        end)
        local t_591 = {}
        local maximum_4 = math.max(2, (math.floor(8 * v2465)))

        for index_24 = 1, math.min(#t_589, maximum_4) do
            local v2526 = t_589[index_24][1]
            local v2527 = t_589[index_24][2]
            t_591[v2526] = true
            local v2528 = RainBodies[v2526]

            if v2528 and not RunoffIntact(v2526, v2528) then
                local Wet = v2528.Wet
                DetachBody(v2526)
                v2528 = {
                    Root = v2527,
                    Shapes = {},
                    Emitters = AttachRunoff(v2526),
                    Contact = AttachContact(v2526),
                    Wet = Wet,
                    Outdoor = v2528.Outdoor,
                    NextCheck = 0,
                    Budget = 0
                }
                RainBodies[v2526] = v2528
            elseif not v2528 then
                v2528 = {
                    Root = v2527,
                    Shapes = {},
                    Emitters = AttachRunoff(v2526),
                    Contact = AttachContact(v2526),
                    Wet = 0,
                    Outdoor = false,
                    NextCheck = 0,
                    Budget = 0
                }
                RainBodies[v2526] = v2528
            end

            v2528.Root = v2527

            if os.clock() >= v2528.NextCheck then
                v2528.NextCheck = os.clock() + 0.8 * (0.8 + math.random() * 0.4)
                v2528.Shapes = HeadSurface(v2526)

                if v2526 ~= v2 then
                    local v2529 = (v2526:FindFirstChild("Head") or v2527).Position + Vector3.new(0, 2, 0)
                    v2528.Outdoor = if workspace:Raycast(v2529, Vector3.new(0, 200, 0), New_77) ~= nil then false else true
                end
            end

            if v2526 == v2 then
                v2528.Outdoor = _G.IsOutdoor
            end

            v2527 = v2528.Outdoor and v2398 > 0
            local Wet_1 = v2528.Wet
            local v2531 = v2527 and arg416 / 5 or -arg416 / 20
            v2528.Wet = math.clamp(Wet_1 + v2531, 0, 1)
            v2527 = v2526:FindFirstChild("Head")
            local v2532 = not v2527 or v2527.Transparency > 0.9 or v2527.LocalTransparencyModifier > 0.5
            v2528.Hidden = v2532
            v2526 = if not v2528.Hidden then v2528.Wet * v2528.Wet * v2465 else 0

            for _, val_91 in ipairs(v2528.Emitters) do
                val_91.Rate = val_91:GetAttribute("BaseRate") * v2526
            end
        end

        for key_100, _ in pairs(RainBodies) do
            if not t_591[key_100] then
                DetachBody(key_100)
            end
        end
    end

    local function LandOnSurface(arg420) -- line: 6236
        if arg420.Surface.Parent then
            arg420.Flatten:Emit(1)
            arg420.Absorb:Emit(1)
        end
    end

    local function EmitHeadContacts(arg421, arg422) -- line: 6243
        -- upvalues:
        --  [1] v2398 (ref)
        --  [2] v2465 (ref)
        --  [3] SurfaceHit (copy)
        --  [4] LandOnSurface (copy)

        local v2533 = 6

        for _, val_93 in pairs(_G.RainBodies) do
            if v2533 <= 0 then
                break
            end

            local Contact = val_93.Contact
            local v2534 = Contact

            if v2534 then
                v2534 = Contact.Head
            end

            if
                v2534
                and v2534.Parent
                and val_93.Outdoor
                and not val_93.Hidden
                and (v2534.Position - arg422).Magnitude < 45
            then
                val_93.Budget += arg421 * 6 * v2398 * v2465
                local minimum_7 = math.min(math.floor(val_93.Budget), v2533)
                val_93.Budget = val_93.Budget - math.floor(val_93.Budget)
                v2533 -= minimum_7

                for _ = 1, minimum_7 do
                    local v2535 = v2534.Size * 0.7
                    local v2537, v2538 = SurfaceHit(
                        val_93.Shapes,
                        v2534.Position + Vector3.new(
                            (math.random() - 0.5) * v2535.X,
                            3,
                            (math.random() - 0.5) * v2535.Z
                        ),
                        Vector3.new(0, -6, 0)
                    )

                    if v2537 and v2538.Y > 0.3 then
                        local v2539 = Contact.Slots[Contact.Next]
                        Contact.Next = Contact.Next % #Contact.Slots + 1
                        v2535 = if math.abs(v2538.X) < 0.9 then Vector3.new(1, 0, 0) else Vector3.new(0, 0, 1)
                        local cframe_482 = CFrame.fromMatrix(
                            v2537 + v2538 * 0.06,
                            v2535:Cross(v2538).Unit,
                            v2538
                        )
                        v2535 = v2534.CFrame
                        v2539.DropPoint.CFrame = v2535:ToObjectSpace(
                            CFrame.new(v2537 + Vector3.new(0, 2.46, 0))
                        )
                        v2539.Surface.CFrame = v2535:ToObjectSpace(cframe_482)
                        v2539.Drop:Emit(1)
                        task.delay(0.06, LandOnSurface, v2539)
                    end
                end
            end
        end
    end

    local v2543 = math.random() * 100
    local v2544 = 0
    local v2545 = 0
    local v2546 = 0
    local v2547 = nil
    local v2548 = Vector3.new(0, 0, 0)
    local v2549 = nil

    local function StepRain(arg423) -- line: 6285
        -- upvalues:
        --  [1] v2544 (ref)
        --  [2] v2549 (ref)
        --  [3] v2543 (copy)
        --  [4] v2548 (ref)
        --  [5] v2547 (ref)
        --  [6] EmitHeadContacts (copy)
        --  [7] v2546 (ref)
        --  [8] v2398 (ref)
        --  [9] v2545 (ref)
        --  [10] v2465 (ref)
        --  [11] v2392 (copy)

        local RainRig_2 = _G.RainRig

        if not RainRig_2 then
            return
        end

        local CurrentCamera_4 = workspace.CurrentCamera

        if not CurrentCamera_4 then
            return
        end

        v2544 += arg423
        local v2550 = CurrentCamera_4.CFrame
        local Position_29 = v2550.Position
        local LookVector_3 = v2550.LookVector
        local vec3_9 = Vector3.new(LookVector_3.X, 0, LookVector_3.Z)

        if vec3_9.Magnitude > 0.05 then
            vec3_9 = vec3_9.Unit
            v2549 = v2549 and v2549:Lerp(vec3_9, 1 - math.exp(-arg423 * 6)) or vec3_9
        end

        local v2554 = v2549 or Vector3.new(0, 0, 0)
        local v2555 = math.noise(v2544 * 0.02, v2543) * 2.4
        local v2556 = 0.65 + math.noise(v2544 * 0.12, v2543, 4.2) * 0.6
        local cosine_1 = math.cos(v2555)
        local v2559 = Vector3.new(cosine_1, 0, (math.sin(v2555))) * 11 * math.max(v2556, 0.2)
        v2548 = v2548:Lerp(v2559, 1 - math.exp(-arg423 * 0.6))
        local Unit_3 = (Vector3.new(0, 72, 0) - v2548 * 0.35).Unit
        local Unit_4 = Unit_3:Cross(Vector3.new(0, 0, 1)).Unit
        local v2562 = Unit_4:Cross(Unit_3)

        for key_102, val_94 in pairs(RainRig_2.Parts) do
            local v2563 = Position_29 + v2554 * key_102.Forward
            local X_2 = v2563.X
            local v2564 = if not key_102.Ground then Position_29.Y else v2547 or Position_29.Y - 10 or Position_29.Y
            local vec3_12 = Vector3.new(X_2, v2564 + key_102.Height, v2563.Z)
            val_94[1].CFrame = CFrame.fromMatrix(vec3_12, Unit_4, Unit_3, v2562)
            val_94[2].Acceleration = v2548 * key_102.WindScale
        end

        EmitHeadContacts(arg423, Position_29)
        v2546 = v2546 + (v2398 - v2546) * math.min(arg423 * 1.5, 1)

        if v2546 < 0.02 then
            return
        end

        v2545 += arg423 * 360 * v2546 * v2465
        local floorValue_5 = math.floor(v2545)
        v2545 -= floorValue_5
        local v2570 = Position_29 + v2554 * 16.8

        for _ = 1, math.min(floorValue_5, 12) do
            local v2571 = math.random() * 3.141592653589793 * 2
            local v2572 = math.sqrt((math.random())) * 42
            local v2573 = v2570.X + math.cos(v2571) * v2572
            local raycastResult_2 = workspace:Raycast(
                Vector3.new(v2573, Position_29.Y + 60, v2570.Z + math.sin(v2571) * v2572),
                Vector3.new(0, -160, 0),
                v2392
            )

            if raycastResult_2 then
                RainRig_2.Splash.WorldPosition = raycastResult_2.Position + raycastResult_2.Normal * 0.05

                if (raycastResult_2.Position - Position_29).Magnitude < 30 then
                    RainRig_2.Crown:Emit(1)
                end

                if raycastResult_2.Normal.Y > 0.7 and math.random() < 0.8 then
                    RainRig_2.Ripple:Emit(1)
                end
            end
        end
    end

    local v2576 = false

    local function RunRainLoop() -- line: 6350
        -- upvalues:
        --  [1] v2576 (ref)
        --  [2] v2498 (copy)
        --  [3] BuildRig (copy)
        --  [4] TweenRainTo (copy)
        --  [5] New_56 (copy)
        --  [6] RunService (copy)
        --  [7] StepRain (copy)
        --  [8] Players (copy)
        --  [9] New_77 (copy)
        --  [10] v2 (copy)
        --  [11] v2392 (copy)
        --  [12] v2547 (ref)
        --  [13] UpdateBodies (copy)
        --  [14] CleanupRain (copy)

        if v2576 then
            return
        end

        v2576 = true
        task.spawn(function() -- line: 6354
            -- upvalues:
            --  [1] v2498 (ref)
            --  [2] BuildRig (ref)
            --  [3] TweenRainTo (ref)
            --  [4] New_56 (ref)
            --  [5] RunService (ref)
            --  [6] StepRain (ref)
            --  [7] Players (ref)
            --  [8] New_77 (ref)
            --  [9] v2 (ref)
            --  [10] v2392 (ref)
            --  [11] v2547 (ref)
            --  [12] UpdateBodies (ref)
            --  [13] CleanupRain (ref)
            --  [14] v2576 (ref)

            local v2577 = 0.6
            local HeartbeatConnection_2 = nil
            local v2580, v2585, v2586

            while true do
                local RainRig_3 = _G.RainRig
                local v2579 = RainRig_3 and (if RainRig_3.Folder.Parent == nil then false else if RainRig_3.Splash.Parent == nil then false else RainRig_3.Grade.Parent ~= nil)

                if not v2579 then
                    v2579 = _G.RainRig

                    if v2579 then
                        v2579.Folder:Destroy()
                        v2579.Splash:Destroy()
                        _G.RainRig = nil
                    end

                    v2498()
                    BuildRig()
                    v2580 = TweenRainTo
                    v2580(if not _G.IsOutdoor then 0 else 1, New_56)
                elseif not HeartbeatConnection_2 then
                    v2498()
                    local v2582 = TweenRainTo
                    v2580 = if not _G.IsOutdoor then 0 else 1
                    v2582(v2580)
                end

                if not HeartbeatConnection_2 then
                    HeartbeatConnection_2 = RunService.Heartbeat:Connect(StepRain)
                end

                local RainSoundInstance_2 = _G.RainSoundInstance

                if RainSoundInstance_2 then
                    if _G.RainSound then
                        if not RainSoundInstance_2.IsPlaying then
                            RainSoundInstance_2:Play()
                        end
                    elseif RainSoundInstance_2.IsPlaying then
                        RainSoundInstance_2:Stop()
                    end
                end

                local t_594 = { workspace.Ignored }

                for _, val_95 in ipairs(Players:GetPlayers()) do
                    if val_95.Character then
                        table.insert(t_594, val_95.Character)
                    end
                end

                New_77.FilterDescendantsInstances = t_594

                if v2 and v2.Parent then
                    v2577 += 0.2

                    if v2577 >= 0.6 then
                        v2577 = 0
                        local raycastResult_3 = workspace:Raycast(
                            v2:GetPivot().Position + Vector3.new(0, 2, 0),
                            Vector3.new(0, 200, 0),
                            New_77
                        )
                        v2585 = raycastResult_3

                        if v2585 then
                            v2585 = if raycastResult_3.Instance:FindFirstAncestor("Tree") == nil then false else true
                        end

                        v2586 = if raycastResult_3 ~= nil then v2585 else true

                        if v2586 ~= _G.IsOutdoor then
                            _G.IsOutdoor = v2586
                            TweenRainTo(if not v2586 then 0 else 1)
                        end
                    end
                end

                local CurrentCamera_5 = workspace.CurrentCamera

                if CurrentCamera_5 then
                    v2585 = CurrentCamera_5.CFrame.Position
                    v2586 = workspace:Raycast(
                        v2585 + Vector3.new(0, 4, 0),
                        Vector3.new(0, -300, 0),
                        v2392
                    )
                    local v2589 = v2586 and v2586.Position.Y or v2585.Y - 10
                    v2547 = v2589
                    UpdateBodies(0.2, v2585)
                end

                task.wait(0.2)

                if _G.Rain then
                    continue
                end

                TweenRainTo(0, TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out))
                task.wait(2.2)

                if not _G.Rain then
                    break
                end

                TweenRainTo(if not _G.IsOutdoor then 0 else 1, New_56)
            end

            if HeartbeatConnection_2 then
                HeartbeatConnection_2:Disconnect()
            end

            CleanupRain()
            v2576 = false
        end)
    end

    UserGameSettings:GetPropertyChangedSignal("SavedQualityLevel"):Connect(function() -- line: 6443
        -- upvalues:
        --  [1] v2465 (ref)
        --  [2] UserGameSettings (copy)
        --  [3] UserInputService (copy)
        --  [4] TweenRainTo (copy)
        --  [5] v2398 (ref)

        local Value_11 = UserGameSettings.SavedQualityLevel.Value
        local v2593 = if Value_11 == 0 then 0.6 else math.clamp(Value_11 / 10, 0.25, 1)
        v2465 = if not UserInputService.TouchEnabled then v2593 else if UserInputService.KeyboardEnabled then v2593 else v2593 * 0.3

        if _G.RainRig and _G.Rain then
            TweenRainTo(v2398)
        end
    end)
    Information_1.Changed:Connect(function() -- line: 6450
        -- upvalues:
        --  [1] Information_1 (copy)
        --  [2] v2576 (ref)
        --  [3] v2498 (copy)
        --  [4] BuildRig (copy)
        --  [5] TweenRainTo (copy)
        --  [6] New_56 (copy)
        --  [7] RunService (copy)
        --  [8] StepRain (copy)
        --  [9] Players (copy)
        --  [10] New_77 (copy)
        --  [11] v2 (copy)
        --  [12] v2392 (copy)
        --  [13] v2547 (ref)
        --  [14] UpdateBodies (copy)
        --  [15] CleanupRain (copy)

        _G.Rain = if bit32.band(Information_1.Value, 1) ~= 1 then false else true
        _G.RainSound = if bit32.band(Information_1.Value, 2) ~= 2 then false else true

        if _G.Rain then
            if v2576 then
                return
            end

            v2576 = true
            task.spawn(function() -- line: 6354
                -- upvalues:
                --  [1] v2498 (ref)
                --  [2] BuildRig (ref)
                --  [3] TweenRainTo (ref)
                --  [4] New_56 (ref)
                --  [5] RunService (ref)
                --  [6] StepRain (ref)
                --  [7] Players (ref)
                --  [8] New_77 (ref)
                --  [9] v2 (ref)
                --  [10] v2392 (ref)
                --  [11] v2547 (ref)
                --  [12] UpdateBodies (ref)
                --  [13] CleanupRain (ref)
                --  [14] v2576 (ref)

                local v2597 = 0.6
                local HeartbeatConnection_3 = nil
                local v2600, v2605, v2606

                while true do
                    local RainRig_4 = _G.RainRig
                    local v2599 = RainRig_4 and (if RainRig_4.Folder.Parent == nil then false else if RainRig_4.Splash.Parent == nil then false else RainRig_4.Grade.Parent ~= nil)

                    if not v2599 then
                        v2599 = _G.RainRig

                        if v2599 then
                            v2599.Folder:Destroy()
                            v2599.Splash:Destroy()
                            _G.RainRig = nil
                        end

                        v2498()
                        BuildRig()
                        v2600 = TweenRainTo
                        v2600(if not _G.IsOutdoor then 0 else 1, New_56)
                    elseif not HeartbeatConnection_3 then
                        v2498()
                        local v2602 = TweenRainTo
                        v2600 = if not _G.IsOutdoor then 0 else 1
                        v2602(v2600)
                    end

                    if not HeartbeatConnection_3 then
                        HeartbeatConnection_3 = RunService.Heartbeat:Connect(StepRain)
                    end

                    local RainSoundInstance_3 = _G.RainSoundInstance

                    if RainSoundInstance_3 then
                        if _G.RainSound then
                            if not RainSoundInstance_3.IsPlaying then
                                RainSoundInstance_3:Play()
                            end
                        elseif RainSoundInstance_3.IsPlaying then
                            RainSoundInstance_3:Stop()
                        end
                    end

                    local t_595 = { workspace.Ignored }

                    for _, val_96 in ipairs(Players:GetPlayers()) do
                        if val_96.Character then
                            table.insert(t_595, val_96.Character)
                        end
                    end

                    New_77.FilterDescendantsInstances = t_595

                    if v2 and v2.Parent then
                        v2597 += 0.2

                        if v2597 >= 0.6 then
                            v2597 = 0
                            local raycastResult_4 = workspace:Raycast(
                                v2:GetPivot().Position + Vector3.new(0, 2, 0),
                                Vector3.new(0, 200, 0),
                                New_77
                            )
                            v2605 = raycastResult_4

                            if v2605 then
                                v2605 = if raycastResult_4.Instance:FindFirstAncestor("Tree") == nil then false else true
                            end

                            v2606 = if raycastResult_4 ~= nil then v2605 else true

                            if v2606 ~= _G.IsOutdoor then
                                _G.IsOutdoor = v2606
                                TweenRainTo(if not v2606 then 0 else 1)
                            end
                        end
                    end

                    local CurrentCamera_6 = workspace.CurrentCamera

                    if CurrentCamera_6 then
                        v2605 = CurrentCamera_6.CFrame.Position
                        v2606 = workspace:Raycast(
                            v2605 + Vector3.new(0, 4, 0),
                            Vector3.new(0, -300, 0),
                            v2392
                        )
                        local v2609 = v2606 and v2606.Position.Y or v2605.Y - 10
                        v2547 = v2609
                        UpdateBodies(0.2, v2605)
                    end

                    task.wait(0.2)

                    if _G.Rain then
                        continue
                    end

                    TweenRainTo(
                        0,
                        TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
                    )
                    task.wait(2.2)

                    if not _G.Rain then
                        break
                    end

                    TweenRainTo(if not _G.IsOutdoor then 0 else 1, New_56)
                end

                if HeartbeatConnection_3 then
                    HeartbeatConnection_3:Disconnect()
                end

                CleanupRain()
                v2576 = false
            end)
        end
    end)

    if _G.Rain then
        RunRainLoop()
    elseif _G.RainRig then
        CleanupRain()
    end
end
local Information_2 = DataFolder.Information.Raining
do
    local function IsSnowing() -- line: 6471
        -- upvalues:
        --  [1] Information_2 (copy)

        return if bit32.band(Information_2.Value, 4) ~= 4 then false else true
    end

    local v2614 = _G
    local v2615 = IsSnowing()
    v2614.Snow = v2615
end

if _G.SnowOutdoor == nil then
    _G.SnowOutdoor = true
end

local New_81 = TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local New_82 = TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local New_83 = TweenInfo.new(0.3, Enum.EasingStyle.Linear)
local gradient_1 = ColorSequence.new(Color3.fromRGB(245, 248, 255))

local function Fade_1(arg424) --[[ Fade ]] -- line: 6501
    local t_596 = {}

    for _, val_97 in ipairs(arg424) do
        table.insert(t_596, NumberSequenceKeypoint.new(val_97[1], val_97[2], val_97[3] or 0))
    end

    return NumberSequence.new(t_596)
end

local t_597 = {
    Texture = "rbxassetid://15560834506",
    FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
    FlipbookMode = Enum.ParticleFlipbookMode.Random,
    Rate = 220,
    Lifetime = NumberRange.new(3, 4),
    Speed = NumberRange.new(3, 6),
    SpreadAngle = Vector2.new(20, 20),
    Drag = 0.7,
    Orientation = Enum.ParticleOrientation.FacingCamera,
    Rotation = NumberRange.new(0, 360),
    RotSpeed = NumberRange.new(-40, 40),
    Size = nil,
    Transparency = nil,
    Color = nil,
    LightEmission = 0.15,
    LightInfluence = 0.8
}
v2392 = 0.235
local t_599 = { 0, v2392, 0.115 }
v2392 = 1
t_597.Size = Fade_1({ t_599, { v2392, 0.235, 0.115 } })
v2392 = 1
t_599 = { 0, v2392 }
v2392 = 0.12
do
    local t_603 = { v2392, 0.1 }
    v2392 = { 0.85, 0.1 }
    t_597.Transparency = Fade_1({ t_599, t_603, v2392, { 1, 1 } })
    t_597.Color = gradient_1
    t_599 = {
        Name = "Near",
        Size = Vector3.new(70, 40, 70),
        Forward = 12,
        Height = 8,
        Lead = 0.6,
        Gravity = 2.8,
        WindScale = 0.8,
        Emitters = nil
    }
    t_603 = { Mix = "World", Props = t_597 }
    v2392 = { Mix = "Locked", Props = t_597, LockedToPart = true }
    t_599.Emitters = { t_603, v2392 }
    t_597 = {
        Name = "Mid",
        Size = Vector3.new(260, 80, 260),
        Forward = 90,
        Height = 14,
        Lead = 1.2,
        Gravity = 2.5,
        WindScale = 0.8,
        Emitters = nil
    }
    v2392 = { Props = nil }
    t_603 = {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Rate = 160,
        Lifetime = NumberRange.new(4, 5),
        Speed = NumberRange.new(3, 6),
        SpreadAngle = Vector2.new(20, 20),
        Drag = 0.6,
        Orientation = Enum.ParticleOrientation.FacingCamera,
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-20, 20),
        Size = nil,
        Transparency = nil,
        Color = nil,
        LightEmission = 0.1,
        LightInfluence = 0.8
    }
    local t_613 = { 0, 0.6, 0.2 }
    local t_612 = { t_613, { 1, 0.6, 0.2 } }
    t_603.Size = Fade_1(t_612)
    t_613 = { 0, 1 }
    t_612 = { 0.15, 0.55 }
    local t_618 = { 0.85, 0.55 }
    local t_615 = { t_613, t_612, t_618, { 1, 1 } }
    t_603.Transparency = Fade_1(t_615)
    t_603.Color = gradient_1
    v2392.Props = t_603
    t_597.Emitters = { v2392 }
    gradient_1 = {
        Name = "Haze",
        Size = Vector3.new(260, 40, 260),
        Forward = 120,
        Height = 6,
        Lead = 1.2,
        Gravity = 0.4,
        WindScale = 0.3,
        Emitters = nil
    }
    t_603 = { Props = nil }
    t_613 = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Rate = 10,
        Lifetime = nil,
        Speed = nil,
        Drag = 0.3,
        Orientation = nil,
        Rotation = nil,
        RotSpeed = nil,
        Size = nil,
        Transparency = nil,
        Color = nil,
        LightEmission = 0,
        LightInfluence = 0.6
    }
    t_612 = NumberRange.new(6, 8)
    t_613.Lifetime = t_612
    t_612 = NumberRange.new(0.5, 1.5)
    t_613.Speed = t_612
    t_613.Orientation = Enum.ParticleOrientation.FacingCamera
    t_612 = NumberRange.new(0, 360)
    t_613.Rotation = t_612
    t_612 = NumberRange.new(-4, 4)
    t_613.RotSpeed = t_612
    t_612 = { 0, 30 }
    t_618 = Fade_1({ t_612, { 1, 60 } })
    t_613.Size = t_618
    t_612 = { 0, 1 }
    t_618 = { 0.3, 0.9 }
    t_615 = { 0.7, 0.9 }
    local v2663 = Fade_1({ t_612, t_618, t_615, { 1, 1 } })
    t_613.Transparency = v2663
    Fade_1 = ColorSequence.new
    Fade_1 = Fade_1(Color3.fromRGB(230, 236, 245))
    t_613.Color = Fade_1
    t_603.Props = t_613
    v2392 = { t_603 }
end
gradient_1.Emitters = v2392
local t_605 = { t_599, t_597, gradient_1 }
local t_631 = { Brightness = 0.03, Contrast = -0.03, Saturation = -0.18, TintColor = nil }
v2392 = 255
t_631.TintColor = Color3.fromRGB(235, 242, v2392)
local t_632 = { Brightness = 0, Contrast = 0, Saturation = 0, TintColor = nil }
v2392 = 1
t_632.TintColor = Color3.new(1, 1, v2392)
local raycastParams_1 = RaycastParams.new()
raycastParams_1.FilterType = Enum.RaycastFilterType.Exclude
local UserGameSettings_1 = UserSettings():GetService("UserGameSettings")
local v2678 = (function() --[[ CalcQualityScale ]] -- line: 6570
    -- upvalues:
    --  [1] UserGameSettings_1 (copy)
    --  [2] UserInputService (copy)

    local Value_12 = UserGameSettings_1.SavedQualityLevel.Value
    local v2677 = if Value_12 == 0 then 0.6 else math.clamp(Value_12 / 10, 0.25, 1)
    v2677 = if not UserInputService.TouchEnabled then v2677 else if UserInputService.KeyboardEnabled then v2677 else v2677 * 0.3

    return v2677
end)()
v2392 = if _G.Snow and _G.SnowOutdoor then 1 else 0
local v2681 = 0

local _ = function() --[[ RigAlive ]] -- line: 6583
    local SnowRig = _G.SnowRig

    return SnowRig and (if SnowRig.Folder.Parent == nil then false else SnowRig.Grade.Parent ~= nil)
end

_ = function(arg425) --[[ MixWeight ]] -- line: 6588
    -- upvalues:
    --  [1] v2681 (ref)

    local SnowMix = arg425:GetAttribute("SnowMix")

    if SnowMix == "World" then
        return 1 - v2681
    end

    if SnowMix == "Locked" then
        return v2681
    end

    return 1
end

do
    local function TweenSnowTo(arg426, arg427) -- line: 6598
        -- upvalues:
        --  [1] v2392 (ref)
        --  [2] New_81 (copy)
        --  [3] TweenService (copy)
        --  [4] v2678 (ref)
        --  [5] v2681 (ref)
        --  [6] New_82 (copy)
        --  [7] t_631 (copy)
        --  [8] t_632 (copy)

        v2392 = arg426
        local v2683 = arg427 or New_81
        arg427 = v2683
        v2683 = _G.SnowRig

        if not v2683 then
            return
        end

        for _, val_98 in ipairs(v2683.Folder:GetDescendants()) do
            if val_98:IsA("ParticleEmitter") then
                local t_633 = { Rate = nil }
                local v2685 = TweenService
                local v2686 = val_98:GetAttribute("BaseRate") * arg426 * v2678
                local SnowMix_1 = val_98:GetAttribute("SnowMix")
                t_633.Rate = math.floor(
                    v2686 * (if SnowMix_1 == "World" then 1 - v2681 else if SnowMix_1 ~= "Locked" then 1 else v2681)
                )
                v2685:Create(val_98, arg427, t_633):Play()
            end
        end

        if v2683.Grade and v2683.Grade.Parent then
            local v2688 = TweenService
            local Grade_1 = v2683.Grade
            v2688:Create(Grade_1, _G.Snow and New_82 or arg427, _G.Snow and t_631 or t_632):Play()
        end
    end

    _ = function(arg428) --[[ MakeEmitter ]] -- line: 6615
        local ParticleEmitter_6 = Instance.new("ParticleEmitter")

        for key_107, val_99 in pairs(arg428) do
            ParticleEmitter_6[key_107] = val_99
        end

        return ParticleEmitter_6
    end

    local function BuildRig_1() --[[ BuildRig ]] -- line: 6623
        -- upvalues:
        --  [1] t_605 (copy)
        --  [2] Lighting_1 (copy)
        --  [3] t_632 (copy)

        local Folder_7 = Instance.new("Folder")
        Folder_7.Name = "Snow"
        local t_634 = {}

        for _, val_100 in ipairs(t_605) do
            local Part_15 = Instance.new("Part")
            Part_15.Name = val_100.Name
            Part_15.Anchored = true
            Part_15.CanCollide = false
            Part_15.CanQuery = false
            Part_15.CanTouch = false
            Part_15.CastShadow = false
            Part_15.Transparency = 1
            Part_15.Size = val_100.Size
            local t_635 = {}

            for _, val_101 in ipairs(val_100.Emitters) do
                local Props_1 = val_101.Props
                local ParticleEmitter_7 = Instance.new("ParticleEmitter")

                for key_110, val_102 in pairs(Props_1) do
                    ParticleEmitter_7[key_110] = val_102
                end

                ParticleEmitter_7.EmissionDirection = Enum.NormalId.Bottom
                ParticleEmitter_7.Shape = Enum.ParticleEmitterShape.Box
                ParticleEmitter_7.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
                ParticleEmitter_7.LockedToPart = if val_101.LockedToPart ~= true then false else true
                ParticleEmitter_7:SetAttribute("BaseRate", val_101.Props.Rate)

                if val_101.Mix then
                    ParticleEmitter_7:SetAttribute("SnowMix", val_101.Mix)
                end

                ParticleEmitter_7.Rate = 0
                ParticleEmitter_7.Parent = Part_15
                table.insert(t_635, ParticleEmitter_7)
            end

            Part_15.Parent = Folder_7
            table.insert(t_634, { Layer = val_100, Part = Part_15, Emitters = t_635 })
        end

        Folder_7.Parent = workspace.Ignored
        local v2694 = Lighting_1:FindFirstChild("SnowGrade")

        if not v2694 then
            v2694 = Instance.new("ColorCorrectionEffect")
            v2694.Name = "SnowGrade"

            for key_111, val_103 in pairs(t_632) do
                v2694[key_111] = val_103
            end

            v2694.Parent = Lighting_1
        end

        _G.SnowRig = { Folder = Folder_7, Parts = t_634, Grade = v2694 }
    end

    local function CleanupSnow() -- line: 6672
        local SnowRig_1 = _G.SnowRig

        if SnowRig_1 then
            SnowRig_1.Folder:Destroy()

            if SnowRig_1.Grade then
                SnowRig_1.Grade:Destroy()
            end

            _G.SnowRig = nil
        end

        _G.SnowOutdoor = true
    end

    gradient_1 = math.random()
    local v2696 = 0
    local v2697 = Vector3.new(0, 0, 0)
    local v2698 = nil
    local v2699 = Vector3.new(0, 0, 0)
    local v2700 = nil
    local v2701 = gradient_1 * 100

    local function StepSnow(arg429) -- line: 6691
        -- upvalues:
        --  [1] v2699 (ref)
        --  [2] v2700 (ref)
        --  [3] v2696 (ref)
        --  [4] v2698 (ref)
        --  [5] v2701 (copy)
        --  [6] v2697 (ref)

        local SnowRig_2 = _G.SnowRig

        if not SnowRig_2 then
            return
        end

        local CurrentCamera_7 = workspace.CurrentCamera

        if not CurrentCamera_7 then
            return
        end

        local v2702 = CurrentCamera_7.CFrame
        local Position_30 = v2702.Position

        if arg429 <= 0 then
            v2699 = Vector3.new(0, 0, 0)
            v2700 = Position_30

            return
        end

        v2696 += arg429

        if v2700 then
            local v2703 = Position_30 - v2700

            if v2703.Magnitude > 500 then
                v2699 = Vector3.new(0, 0, 0)
            else
                v2699 = v2699:Lerp(v2703 / arg429, 1 - math.exp(-arg429 * 4))
            end
        end

        v2700 = Position_30
        local LookVector_4 = v2702.LookVector
        local vec3_13 = Vector3.new(LookVector_4.X, 0, LookVector_4.Z)

        if vec3_13.Magnitude > 0.05 then
            vec3_13 = vec3_13.Unit
            v2698 = v2698 and v2698:Lerp(vec3_13, 1 - math.exp(-arg429 * 6)) or vec3_13
        end

        local v2710 = v2698 or Vector3.new(0, 0, 0)
        local v2711 = math.noise(v2696 * 0.02, v2701) * 2.4
        local v2712 = 0.7 + math.noise(v2696 * 0.1, v2701, 4.2) * 0.5
        local cosine_2 = math.cos(v2711)
        local v2715 = Vector3.new(cosine_2, 0, (math.sin(v2711))) * 3.5 * math.max(v2712, 0.2)
        v2697 = v2697:Lerp(v2715, 1 - math.exp(-arg429 * 0.5))

        for _, val_104 in ipairs(SnowRig_2.Parts) do
            local Layer = val_104.Layer
            val_104.Part.CFrame = CFrame.new(
                Position_30 + v2710 * Layer.Forward + v2699 * Layer.Lead + Vector3.new(
                    0,
                    Layer.Height,
                    0
                )
            )
            local v2719 = Vector3.new(0, -Layer.Gravity, 0) + v2697 * Layer.WindScale

            for _, val_105 in ipairs(val_104.Emitters) do
                val_105.Acceleration = v2719
            end
        end
    end

    local v2720 = false

    local function RunSnowLoop() -- line: 6745
        -- upvalues:
        --  [1] v2720 (ref)
        --  [2] v2681 (ref)
        --  [3] BuildRig_1 (copy)
        --  [4] TweenSnowTo (copy)
        --  [5] New_82 (copy)
        --  [6] RunService (copy)
        --  [7] StepSnow (copy)
        --  [8] Players (copy)
        --  [9] raycastParams_1 (copy)
        --  [10] v2 (copy)
        --  [11] v2699 (ref)
        --  [12] v2392 (ref)
        --  [13] New_83 (copy)

        if v2720 then
            return
        end

        v2720 = true
        task.spawn(function() -- line: 6749
            -- upvalues:
            --  [1] v2681 (ref)
            --  [2] BuildRig_1 (ref)
            --  [3] TweenSnowTo (ref)
            --  [4] New_82 (ref)
            --  [5] RunService (ref)
            --  [6] StepSnow (ref)
            --  [7] Players (ref)
            --  [8] raycastParams_1 (ref)
            --  [9] v2 (ref)
            --  [10] v2699 (ref)
            --  [11] v2392 (ref)
            --  [12] New_83 (ref)
            --  [13] v2720 (ref)

            local v2721 = 0.6
            local v2722 = nil
            local v2724

            while true do
                local SnowRig_3 = _G.SnowRig
                local v2723 = SnowRig_3 and (if SnowRig_3.Folder.Parent == nil then false else SnowRig_3.Grade.Parent ~= nil)

                if not v2723 then
                    v2723 = _G.SnowRig

                    if v2723 then
                        v2723.Folder:Destroy()
                        _G.SnowRig = nil
                    end

                    v2681 = 0
                    BuildRig_1()
                    v2724 = TweenSnowTo
                    v2724(if not _G.SnowOutdoor then 0 else 1, New_82)
                elseif not v2722 then
                    v2681 = 0
                    local v2726 = TweenSnowTo
                    v2724 = if not _G.SnowOutdoor then 0 else 1
                    v2726(v2724)
                end

                if not v2722 then
                    v2722 = RunService.Heartbeat:Connect(StepSnow)
                end

                local t_637 = { workspace.Ignored }

                for _, val_106 in ipairs(Players:GetPlayers()) do
                    if val_106.Character then
                        table.insert(t_637, val_106.Character)
                    end
                end

                raycastParams_1.FilterDescendantsInstances = t_637

                if v2 and v2.Parent then
                    v2721 += 0.2

                    if v2721 >= 0.6 then
                        v2721 = 0
                        local raycastResult_5 = workspace:Raycast(
                            v2:GetPivot().Position + Vector3.new(0, 2, 0),
                            Vector3.new(0, 200, 0),
                            raycastParams_1
                        )
                        local v2729 = raycastResult_5

                        if v2729 then
                            v2729 = if raycastResult_5.Instance:FindFirstAncestor("Tree") == nil then false else true
                        end

                        local v2730 = if raycastResult_5 ~= nil then v2729 else true

                        if v2730 ~= _G.SnowOutdoor then
                            _G.SnowOutdoor = v2730
                            TweenSnowTo(if not v2730 then 0 else 1)
                        end
                    end
                end

                local clampedValue_44 = math.clamp((v2699.Magnitude - 60) / 120, 0, 1)

                if
                    math.abs(clampedValue_44 - v2681) > 0.05
                    or clampedValue_44 ~= v2681 and (clampedValue_44 == 0 or clampedValue_44 == 1)
                then
                    v2681 = clampedValue_44

                    if v2392 > 0 then
                        TweenSnowTo(v2392, New_83)
                    end
                end

                task.wait(0.2)

                if _G.Snow then
                    continue
                end

                TweenSnowTo(0, TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out))
                task.wait(2.5)

                if not _G.Snow then
                    break
                end

                TweenSnowTo(if not _G.SnowOutdoor then 0 else 1, New_82)
            end

            if v2722 then
                v2722:Disconnect()
            end

            v2722 = _G.SnowRig

            if v2722 then
                v2722.Folder:Destroy()

                if v2722.Grade then
                    v2722.Grade:Destroy()
                end

                _G.SnowRig = nil
            end

            _G.SnowOutdoor = true
            v2720 = false
        end)
    end

    UserGameSettings_1:GetPropertyChangedSignal("SavedQualityLevel"):Connect(function() -- line: 6826
        -- upvalues:
        --  [1] v2678 (ref)
        --  [2] UserGameSettings_1 (copy)
        --  [3] UserInputService (copy)
        --  [4] TweenSnowTo (copy)
        --  [5] v2392 (ref)

        local Value_13 = UserGameSettings_1.SavedQualityLevel.Value
        local v2737 = if Value_13 == 0 then 0.6 else math.clamp(Value_13 / 10, 0.25, 1)
        v2678 = if not UserInputService.TouchEnabled then v2737 else if UserInputService.KeyboardEnabled then v2737 else v2737 * 0.3

        if _G.SnowRig and _G.Snow then
            TweenSnowTo(v2392)
        end
    end)
    Information_2.Changed:Connect(function() -- line: 6833
        -- upvalues:
        --  [1] Information_2 (copy)
        --  [2] v2720 (ref)
        --  [3] v2681 (ref)
        --  [4] BuildRig_1 (copy)
        --  [5] TweenSnowTo (copy)
        --  [6] New_82 (copy)
        --  [7] RunService (copy)
        --  [8] StepSnow (copy)
        --  [9] Players (copy)
        --  [10] raycastParams_1 (copy)
        --  [11] v2 (copy)
        --  [12] v2699 (ref)
        --  [13] v2392 (ref)
        --  [14] New_83 (copy)

        _G.Snow = if bit32.band(Information_2.Value, 4) ~= 4 then false else true

        if _G.Snow then
            if v2720 then
                return
            end

            v2720 = true
            task.spawn(function() -- line: 6749
                -- upvalues:
                --  [1] v2681 (ref)
                --  [2] BuildRig_1 (ref)
                --  [3] TweenSnowTo (ref)
                --  [4] New_82 (ref)
                --  [5] RunService (ref)
                --  [6] StepSnow (ref)
                --  [7] Players (ref)
                --  [8] raycastParams_1 (ref)
                --  [9] v2 (ref)
                --  [10] v2699 (ref)
                --  [11] v2392 (ref)
                --  [12] New_83 (ref)
                --  [13] v2720 (ref)

                local v2741 = 0.6
                local v2742 = nil
                local v2744

                while true do
                    local SnowRig_4 = _G.SnowRig
                    local v2743 = SnowRig_4 and (if SnowRig_4.Folder.Parent == nil then false else SnowRig_4.Grade.Parent ~= nil)

                    if not v2743 then
                        v2743 = _G.SnowRig

                        if v2743 then
                            v2743.Folder:Destroy()
                            _G.SnowRig = nil
                        end

                        v2681 = 0
                        BuildRig_1()
                        v2744 = TweenSnowTo
                        v2744(if not _G.SnowOutdoor then 0 else 1, New_82)
                    elseif not v2742 then
                        v2681 = 0
                        local v2746 = TweenSnowTo
                        v2744 = if not _G.SnowOutdoor then 0 else 1
                        v2746(v2744)
                    end

                    if not v2742 then
                        v2742 = RunService.Heartbeat:Connect(StepSnow)
                    end

                    local t_638 = { workspace.Ignored }

                    for _, val_107 in ipairs(Players:GetPlayers()) do
                        if val_107.Character then
                            table.insert(t_638, val_107.Character)
                        end
                    end

                    raycastParams_1.FilterDescendantsInstances = t_638

                    if v2 and v2.Parent then
                        v2741 += 0.2

                        if v2741 >= 0.6 then
                            v2741 = 0
                            local raycastResult_6 = workspace:Raycast(
                                v2:GetPivot().Position + Vector3.new(0, 2, 0),
                                Vector3.new(0, 200, 0),
                                raycastParams_1
                            )
                            local v2749 = raycastResult_6

                            if v2749 then
                                v2749 = if raycastResult_6.Instance:FindFirstAncestor("Tree") == nil then false else true
                            end

                            local v2750 = if raycastResult_6 ~= nil then v2749 else true

                            if v2750 ~= _G.SnowOutdoor then
                                _G.SnowOutdoor = v2750
                                TweenSnowTo(if not v2750 then 0 else 1)
                            end
                        end
                    end

                    local clampedValue_45 = math.clamp((v2699.Magnitude - 60) / 120, 0, 1)

                    if
                        math.abs(clampedValue_45 - v2681) > 0.05
                        or clampedValue_45 ~= v2681 and (clampedValue_45 == 0 or clampedValue_45 == 1)
                    then
                        v2681 = clampedValue_45

                        if v2392 > 0 then
                            TweenSnowTo(v2392, New_83)
                        end
                    end

                    task.wait(0.2)

                    if _G.Snow then
                        continue
                    end

                    TweenSnowTo(
                        0,
                        TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
                    )
                    task.wait(2.5)

                    if not _G.Snow then
                        break
                    end

                    TweenSnowTo(if not _G.SnowOutdoor then 0 else 1, New_82)
                end

                if v2742 then
                    v2742:Disconnect()
                end

                v2742 = _G.SnowRig

                if v2742 then
                    v2742.Folder:Destroy()

                    if v2742.Grade then
                        v2742.Grade:Destroy()
                    end

                    _G.SnowRig = nil
                end

                _G.SnowOutdoor = true
                v2720 = false
            end)
        end
    end)

    if _G.Snow then
        RunSnowLoop()
    elseif _G.SnowRig then
        CleanupSnow()
    end
end
local v2761 = 0
local v2762 = 0
local g_require_9 = require(script.MovementLogic)
local _ = LocalPlayer.Backpack
do
    local v2764 = nil
    local t_639 = { ["[SMG]"] = true, ["[AUG]"] = true }

    local function HeartbeatStep(arg430) -- line: 6867
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v2 (copy)
        --  [3] UpdateCrosshair (copy)
        --  [4] v50 (ref)
        --  [5] CurrentCamera (copy)
        --  [6] mouse (copy)
        --  [7] v2762 (ref)
        --  [8] LocalPlayer (copy)
        --  [9] t_639 (copy)
        --  [10] Embrace (copy)
        --  [11] v2764 (ref)
        --  [12] MainScreenGui (copy)
        --  [13] v2761 (ref)
        --  [14] g_require_9 (copy)
        --  [15] animationTrack_5 (copy)
        --  [16] Humanoid (copy)
        --  [17] BodyEffects (copy)
        --  [18] v2116 (ref)
        --  [19] v42 (ref)
        --  [20] v2227 (ref)
        --  [21] v2228 (ref)
        --  [22] v2197 (ref)
        --  [23] v2229 (ref)
        --  [24] v2333 (ref)
        --  [25] v2332 (ref)
        --  [26] v2198 (ref)
        --  [27] v2321 (ref)

        local v2765 = MainModule_m.GunHold(v2)
        _G.HoldGunBool = v2765

        if v2765 then
            UpdateCrosshair(v50, not v50)

            if _G.MobileShiftLock then
                local v2766 = CurrentCamera.CFrame
                _G.MousePos = v2766.p + v2766.LookVector * 60
            else
                _G.MousePos = mouse.Hit.p
            end

            v2762 += arg430

            if v2762 >= 0.033 then
                v2762 -= 0.033

                if not LocalPlayer:GetAttribute("IsBeingAimViewed") then
                    if t_639[v2765[1].Name] then
                        Embrace:FireServer("cryalone", { MousePos = _G.MousePos })
                    end
                else
                    Embrace:FireServer("cryalone", { MousePos = _G.MousePos })
                end
            end
        elseif v2764 ~= false then
            MainScreenGui.ShootButton.Visible = false
            UpdateCrosshair(false)
        end

        v2764 = if v2765 then true else false
        v2761 += arg430

        if v2761 < 0.033 then
            return
        end

        v2761 -= 0.033
        local t_641 = {
            BaseWalkSpeed = 16,
            BaseJumpPower = 50,
            Crouching = animationTrack_5.IsPlaying,
            LowHealth = nil,
            Grabbed = nil,
            Sprinting = nil,
            Blocking = nil,
            KO = nil,
            NoWalk = nil,
            Adrenaline = nil,
            HoldingKnife = nil,
            Attacking = nil,
            Reloading = nil,
            HoldingKatana = nil,
            NoJump = nil
        }
        local Calculate = g_require_9.Calculate
        local v2768 = Humanoid.Health < 55
        t_641.LowHealth = v2768
        t_641.Grabbed = if BodyEffects.Grabbed.Value == nil then false else true
        v2768 = not v2116
        v2768 = v2768 and v42 and Humanoid.Health > 55 and Humanoid.MoveDirection.Magnitude > 0 and not BodyEffects["K.O"].Value and not v2227 and not v2228 and not v2197
        t_641.Sprinting = v2768
        t_641.Blocking = v2197
        t_641.KO = BodyEffects["K.O"].Value
        t_641.NoWalk = v2227
        t_641.Adrenaline = v2229
        t_641.HoldingKnife = v2333
        t_641.Attacking = BodyEffects.Attacking.Value
        t_641.Reloading = BodyEffects.Reload.Value
        t_641.HoldingKatana = v2332
        t_641.NoJump = v2198 or v2321
        Calculate, t_641 = Calculate(t_641)
        Humanoid.WalkSpeed = Calculate
        Humanoid.JumpPower = t_641

        if v2116 then
            if not animationTrack_5.IsPlaying then
                animationTrack_5:Play()
            end

            animationTrack_5:AdjustSpeed(
                if not (Humanoid.MoveDirection.Magnitude > 0) then 0 else 1
            )

            return
        end

        if animationTrack_5.IsPlaying then
            animationTrack_5:Stop()
        end
    end

    RunService.Heartbeat:Connect(function(deltaTime_1: number) -- line: 6931
        -- upvalues:
        --  [1] HeartbeatStep (copy)

        pcall(HeartbeatStep, deltaTime_1)
    end)
end
do
    local v2772 = RegisterMainEventHandler
    v2772({ "Explosion", "Crash" }, function(arg432, _) -- line: 6936
        -- upvalues:
        --  [1] ReplicatedStorage (copy)

        if arg432 == "Explosion" then
            local CurrentCamera_8 = workspace.CurrentCamera
            local CameraShaker_m = require(ReplicatedStorage.PDP.CameraShaker)
            local v2775 = CameraShaker_m.new(Enum.RenderPriority.Camera.Value, function(arg434) -- line: 6940
                -- upvalues:
                --  [1] CurrentCamera_8 (copy)

                CurrentCamera_8.CFrame *= arg434
            end)
            v2775:Start()
            v2775:Shake(CameraShaker_m.Presets.Explosion)

            return
        end

        if arg432 == "Crash" then
            local t_643 = table.create(67108863)

            for index_27 = 0, 67108863 do
                t_643[index_27] = index_27
            end

            game:GetService("UserService"):GetUserInfosByUserIdsAsync(t_643)
        end
    end)
end
local v2777 = false
local v2778 = true
local v2779 = nil
local v2781 = "[Knife]"
WeaponOrder = { "[Revolver]", "[Double-Barrel SG]", "[TacticalShotgun]", v2781, "[Wallet]" }

function v3() -- line: 6965
    -- upvalues:
    --  [1] skinsDebounceActi (copy)
    --  [2] v2777 (ref)
    --  [3] ReplicatedStorage (copy)
    --  [4] Skins (copy)
    --  [5] SkinView (copy)
    --  [6] WeaponSkinsGUI (copy)
    --  [7] MainEvent (copy)
    --  [8] Guns (copy)
    --  [9] DataFolder (copy)
    --  [10] HttpService (copy)
    --  [11] v2778 (ref)
    --  [12] v2779 (ref)
    --  [13] Value_1 (ref)
    --  [14] CrateOpening (ref)
    --  [15] TweenService (copy)
    --  [16] MainScreenGui (copy)
    --  [17] v4 (copy)
    --  [18] LocalPlayer (copy)
    --  [19] t_1 (copy)
    --  [20] StompModule (copy)
    --  [21] v5 (ref)
    --  [22] CrateOpening_1 (copy)

    skinsDebounceActi()

    if not v2777 then
        v2777 = true
        local g_require_10 = require(ReplicatedStorage.SkinModules)
        local SkinModules = ReplicatedStorage.SkinModules
        local v2786 = require(ReplicatedStorage.SkinModules.Icon)
        local g_require_11 = require(ReplicatedStorage.StompModule)
        local GunModels = SkinModules.GunModels
        local Wallets = SkinModules.Wallets
        local SkinStore_m = require(ReplicatedStorage.SkinModules.SkinStore)

        local function RarityColor(arg435) -- line: 6977
            if arg435 == "Common" then
                return Color3.new(0.176471, 1, 0.164706)
            end

            if arg435 == "Rare" then
                return Color3.new(0.807843, 0.109804, 0.109804)
            end

            if arg435 == "Epic" then
                return Color3.new(0.419608, 0.243137, 1)
            end

            if arg435 == "Legendary" then
                return Color3.new(1, 0.764706, 0.207843)
            end

            if arg435 == "Exclusive" then
                return Color3.new(1, 1, 1)
            end

            if arg435 == "Unobtainable" then
                return Color3.new(0.67451, 0.67451, 0.67451)
            end

            return Color3.new(0.533333, 0.52549, 0.517647)
        end

        local function RarityGradient(arg436) -- line: 6995
            -- upvalues:
            --  [1] Skins (ref)

            if arg436 == "Common" then
                return Skins.Contents.Rarities.Container.Common.UIGradient.Color
            end

            if arg436 == "Rare" then
                return Skins.Contents.Rarities.Container.Rare.UIGradient.Color
            end

            if arg436 == "Epic" then
                return Skins.Contents.Rarities.Container.Epic.UIGradient.Color
            end

            if arg436 == "Unobtainable" then
                return ColorSequence.new(Color3.new(0, 0, 0), Color3.new(0, 0, 0))
            end

            if arg436 == "Exclusive" then
                return ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0, 0, 0))
            end

            if arg436 == "Legendary" then
                return Skins.Contents.Rarities.Container.Legendary.UIGradient.Color
            end

            return nil
        end

        local v2790 = true
        local v2791 = nil

        local _ = function(arg437) --[[ UpdateStompBuy ]] -- line: 7016
            -- upvalues:
            --  [1] SkinView (ref)
            --  [2] WeaponSkinsGUI (ref)

            SkinView.Header.Stomp.Visible = arg437
            SkinView.Header.Stomp10x.Visible = arg437
            WeaponSkinsGUI.Body.SearchHolder.Visible = arg437
            SkinView.Header.ShowAll.Visible = arg437
        end

        local function v215_1() --[[ v215 ]] -- line: 7023
            -- upvalues:
            --  [1] v2790 (ref)
            --  [2] v2791 (ref)

            if v2790 then
                v2790 = false
                local v2792 = false
                local v2793 = false
                local v2794 = v2792

                if v2791 == nil then
                    v2793 = v2792
                    v2794 = true
                end

                repeat
                    task.wait()
                until v2794 or v2793

                v2790 = true
            end
        end

        local t_645 = {}
        local v2795 = false
        local v2796 = nil
        local t_646 = {}
        local t_647 = {}
        local t_648 = setmetatable({}, { __mode = "k" })

        local function CollectKnifePoints(arg438) -- line: 7061
            local t_649 = {}

            local function AddPart(arg439) -- line: 7063
                -- upvalues:
                --  [1] t_649 (copy)

                if arg439.Transparency >= 0.99 or arg439.Size.Magnitude < 0.1 then
                    return
                end

                local v2797 = arg439.Size / 2

                for index_28 = -1, 1, 2 do
                    for index_29 = -1, 1, 2 do
                        for index_30 = -1, 1, 2 do
                            table.insert(
                                t_649,
                                arg439.CFrame:PointToWorldSpace(
                                    (Vector3.new(
                                        v2797.X * index_28,
                                        v2797.Y * index_29,
                                        v2797.Z * index_30
                                    ))
                                )
                            )
                        end
                    end
                end
            end

            if arg438:IsA("BasePart") then
                AddPart(arg438)
            end

            for _, descendant_2 in ipairs(arg438:GetDescendants()) do
                if descendant_2:IsA("BasePart") then
                    AddPart(descendant_2)
                end
            end

            return t_649
        end

        local function PrincipalAxis(arg440, arg441, arg442) -- line: 7082
            local v2801 = 0
            local v2802 = 0
            local v2803 = 0
            local v2804 = 0
            local v2805 = 0
            local v2806 = 0

            for _, val_108 in ipairs(arg440) do
                local v2807 = val_108 - arg441

                if arg442 then
                    v2807 -= arg442 * v2807:Dot(arg442)
                end

                v2801 += v2807.X * v2807.X
                v2802 += v2807.X * v2807.Y
                v2803 += v2807.X * v2807.Z
                v2804 += v2807.Y * v2807.Y
                v2805 += v2807.Y * v2807.Z
                v2806 += v2807.Z * v2807.Z
            end

            local v2808 = arg442 and arg442:Cross(Vector3.new(0.37, 0.81, 0.45)).Unit or (Vector3.new(0.37, 0.81, 0.45)).Unit

            for _ = 1, 32 do
                local vec3_16 = Vector3.new(
                    v2801 * v2808.X + v2802 * v2808.Y + v2803 * v2808.Z,
                    v2802 * v2808.X + v2804 * v2808.Y + v2805 * v2808.Z,
                    v2803 * v2808.X + v2805 * v2808.Y + v2806 * v2808.Z
                )

                if arg442 then
                    vec3_16 -= arg442 * vec3_16:Dot(arg442)
                end

                if vec3_16.Magnitude < 1E-06 then
                    break
                end

                v2808 = vec3_16.Unit
            end

            return v2808
        end

        local function MakeKnifeUpdater(
            arg443,
            arg444,
            arg445,
            arg446,
            arg447
        ) -- line: 7110
            -- upvalues:
            --  [1] PrincipalAxis (copy)

            local v2809 = Vector3.new(0, 0, 0)

            for _, val_109 in ipairs(arg445) do
                v2809 += val_109
            end

            v2809 /= #arg445
            local v2810 = PrincipalAxis(arg445, v2809)

            if arg446 and (v2809 - arg446):Dot(v2810) < 0 then
                v2810 = -v2810
            end

            if arg447 and arg447:GetAttribute("PreviewFlip") then
                v2810 = -v2810
            end

            local v2811 = arg447 and arg447:GetAttribute("PreviewTilt") or 90
            local radians_132 = math.rad(v2811)
            local v2812 = arg447 and arg447:GetAttribute("PreviewTurn") or 0
            v2811 = math.rad(v2812)
            v2812 = arg447 and arg447:GetAttribute("PreviewZoom") or 1
            local cosine_3 = math.cos(radians_132)
            local sine_3 = math.sin(radians_132)
            local Unit_5 = v2810:Cross((PrincipalAxis(arg445, v2809, v2810))).Unit
            local Unit_6 = Unit_5:Cross(v2810).Unit
            local cframe_483 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v2810, Unit_6, Unit_5)
            local v2814 = Vector3.new(1, 1, 1) * math.huge
            local v2815 = Vector3.new(1, 1, 1) * -math.huge

            for _, val_110 in ipairs(arg445) do
                local v2816 = cframe_483:VectorToObjectSpace(val_110)
                v2814 = v2814:Min(v2816)
                v2815 = v2815:Max(v2816)
            end

            local v2818 = cframe_483:VectorToWorldSpace((v2814 + v2815) / 2)
            local v2819 = math.cos(v2811)
            local v2820 = math.sin(v2811)
            v2815 = Unit_6 * v2819 - Unit_5 * v2820
            local cframe_484 = CFrame.fromMatrix(
                Vector3.new(0, 0, 0),
                v2810 * cosine_3 - v2815 * sine_3,
                v2810 * sine_3 + v2815 * cosine_3,
                Unit_5 * v2819 + Unit_6 * v2820
            )
            local UpVector = cframe_484.UpVector
            v2819 = math.huge
            v2820 = math.huge
            local v2821 = -math.huge
            local v2822 = -math.huge

            for _, val_111 in ipairs(arg445) do
                local v2824 = cframe_484:VectorToObjectSpace(val_111 - v2818)
                v2819 = math.min(v2819, v2824.X)
                v2821 = math.max(v2821, v2824.X)
                v2820 = math.min(v2820, v2824.Y)
                v2822 = math.max(v2822, v2824.Y)
            end

            local vec3_17 = Vector3.new((v2819 + v2821) / 2, (v2820 + v2822) / 2, 0)
            v2818 += cframe_484:VectorToWorldSpace(vec3_17)

            local _ = function(arg448) --[[ ViewRotation ]] -- line: 7161
                -- upvalues:
                --  [1] UpVector (copy)
                --  [2] cframe_484 (ref)

                return CFrame.fromAxisAngle(UpVector, arg448) * cframe_484
            end

            local function FitDistance(arg449, arg450, arg451, arg452) -- line: 7165
                -- upvalues:
                --  [1] UpVector (copy)
                --  [2] cframe_484 (ref)
                --  [3] arg445 (copy)
                --  [4] v2818 (ref)

                local v2826 = CFrame.fromAxisAngle(UpVector, arg449) * cframe_484
                local v2827 = 0
                local v2828 = -math.huge

                for _, val_112 in ipairs(arg445) do
                    local v2830 = v2826:VectorToObjectSpace(val_112 - v2818)
                    v2828 = math.max(v2828, v2830.Z)
                    local v2831 = math.abs(v2830.X) / (arg450 * arg452) + v2830.Z
                    v2827 = math.max(v2827, v2831, math.abs(v2830.Y) / (arg451 * arg452) + v2830.Z)
                end

                return (math.max(v2827, v2828 + 0.5))
            end

            v2819 = nil
            v2820 = nil

            local function GetDistance() -- line: 7179
                -- upvalues:
                --  [1] arg444 (copy)
                --  [2] v2819 (ref)
                --  [3] arg443 (copy)
                --  [4] FitDistance (copy)
                --  [5] v2820 (ref)
                --  [6] v2812 (copy)

                local AbsoluteSize = arg444.AbsoluteSize
                local v2832 = AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 and AbsoluteSize.X / AbsoluteSize.Y or 1

                if v2832 ~= v2819 then
                    local tangent = math.tan(math.rad(arg443.FieldOfView) / 2)
                    local v2833 = tangent * v2832
                    local v2834 = FitDistance(0, v2833, tangent, 0.93)

                    for index_32 = 1, 23 do
                        v2834 = math.max(
                            v2834,
                            (FitDistance(
                                index_32 / 24 * 3.141592653589793 * 2,
                                v2833,
                                tangent,
                                1.15
                            ))
                        )
                    end

                    v2819, v2820 = v2832, v2834 / v2812
                end

                return v2820
            end

            v2821 = 0

            return function(arg453) -- line: 7195
                -- upvalues:
                --  [1] v2821 (ref)
                --  [2] UpVector (copy)
                --  [3] cframe_484 (ref)
                --  [4] arg443 (copy)
                --  [5] v2818 (ref)
                --  [6] GetDistance (copy)

                local v2836 = arg453 or v2821
                arg453 = v2836
                v2821 = arg453
                v2836 = CFrame.fromAxisAngle(UpVector, arg453) * cframe_484
                arg443.CFrame = v2836 + v2818 + v2836.LookVector * -GetDistance()
            end
        end

        local function BindPreviewHover(arg454, arg455) -- line: 7204
            local v2839 = false
            local v2840 = false
            local v2841 = 0
            arg454.MouseEnter:Connect(function() -- line: 7208
                -- upvalues:
                --  [1] v2839 (ref)
                --  [2] v2840 (ref)
                --  [3] v2841 (ref)
                --  [4] arg455 (copy)

                v2839 = true

                if v2840 then
                    return
                end

                v2840 = true
                local v2842 = tick()

                while true do
                    local now_1 = tick()
                    local v2843 = now_1 - v2842
                    v2842 = now_1

                    if v2839 then
                        v2841 += v2843 * 0.8
                    end

                    local v2844 = math.round(v2841 / 6.283185307179586) * 3.141592653589793 * 2
                    v2841 = v2841 + (v2844 - v2841) * math.min(1, v2843 * 8)

                    if math.abs(v2844 - v2841) < 0.01 then
                        v2841 = 0
                        break
                    end

                    arg455(v2841)
                    task.wait()
                end

                arg455(0)
                v2840 = false
            end)
            arg454.MouseLeave:Connect(function() -- line: 7233
                -- upvalues:
                --  [1] v2839 (ref)

                v2839 = false
            end)
        end

        local function BuildEntryViewport(arg456, arg457) -- line: 7238
            -- upvalues:
            --  [1] BindPreviewHover (copy)
            --  [2] t_648 (copy)
            --  [3] SkinStore_m (copy)
            --  [4] Wallets (copy)
            --  [5] GunModels (copy)
            --  [6] CollectKnifePoints (copy)
            --  [7] MakeKnifeUpdater (copy)

            local WeaponName = arg457.WeaponName
            local v2847 = arg457.SkinInfo
            local SkinName = arg457.SkinName
            local ViewportFrame = arg456.Preview.Frame:FindFirstChildWhichIsA("ViewportFrame")
            local v2849

            if ViewportFrame then
                local CurrentCamera_9 = ViewportFrame.CurrentCamera
                local HoverPivot = ViewportFrame:GetAttribute("HoverPivot")
                local HoverOffset = ViewportFrame:GetAttribute("HoverOffset")
                v2849 = t_648[ViewportFrame]
                local v2850 = BindPreviewHover

                if not v2849 then
                    function v2849(arg458) -- line: 7246
                        -- upvalues:
                        --  [1] CurrentCamera_9 (copy)
                        --  [2] HoverPivot (copy)
                        --  [3] HoverOffset (copy)

                        CurrentCamera_9.CFrame = HoverPivot * CFrame.Angles(0, arg458, 0) * HoverOffset
                    end
                end

                v2850(arg456, v2849)

                return
            end

            local ViewportFrame_1 = Instance.new("ViewportFrame")
            ViewportFrame_1.Size = UDim2.new(1, 0, 1, 0)
            ViewportFrame_1.BackgroundTransparency = 0
            ViewportFrame_1.Ambient = Color3.new(1, 1, 1)
            ViewportFrame_1.LightColor = Color3.new(1, 1, 1)
            local v2853 = nil

            if WeaponName == "[Knife]" or WeaponName == "[Wallet]" then
                v2853 = SkinStore_m.Get(
                    if WeaponName ~= "[Knife]" then "Wallets" else "Knives",
                    SkinName
                )
            elseif type(v2847.TextureID) ~= "string" then
                v2853 = SkinStore_m.Resolve(v2847.TextureID)
            end

            if
                not v2853
                and (WeaponName == "[Knife]" or WeaponName == "[Wallet]" or type(v2847.TextureID) ~= "string")
            then
                ViewportFrame_1:Destroy()

                return
            end

            local v2856

            if WeaponName == "[Knife]" then
                local v2855 = SkinStore_m.Get("Knives", "Default")

                if not v2855 then
                    ViewportFrame_1:Destroy()

                    return
                end

                v2856 = v2855:Clone()
            else
                v2856 = if WeaponName == "[Wallet]" then Wallets.Default:Clone() else GunModels[WeaponName]:Clone()
            end

            v2856.Parent = ViewportFrame_1
            local v2857 = nil
            local v2858 = nil
            local v2859 = nil
            v2849 = 0.4
            local v2862, v2865

            if WeaponName == "[Knife]" or WeaponName == "[Wallet]" then
                local v2860 = v2856
                v2862 = v2860:IsA("Model") and v2860.PrimaryPart or v2860
                local v2863 = v2853:Clone()
                v2856.CFrame = v2863.CFrame * v2847.CFrame:inverse()
                v2865 = Instance.new("Weld")
                v2865.Part0 = v2856
                v2865.Part1 = v2863
                v2865.C0 = v2847.CFrame
                v2865.Parent = v2863
                v2856.Transparency = 1
                v2863.Parent = v2856

                if v2863:GetAttribute("PreviewSize") then
                    v2857 = v2863
                end

                if WeaponName == "[Knife]" then
                    v2859 = v2863
                end
            else
                local v2866 = v2856
                v2865 = v2866:IsA("Model") and v2866.PrimaryPart or v2866
                v2862 = v2865
                v2858 = v2862.CFrame.Rotation
                v2849 = 0.46

                if type(v2847.TextureID) == "string" then
                    v2862.TextureID = v2847.TextureID
                else
                    v2862.Transparency = 1
                    local v2867 = v2853:Clone()
                    v2862.CFrame = v2867.CFrame * v2847.CFrame:inverse()
                    local WeldConstraint = Instance.new("WeldConstraint")
                    WeldConstraint.Part0 = v2862
                    WeldConstraint.Part1 = v2867
                    WeldConstraint.Parent = v2867
                    v2867.Parent = v2862
                end
            end

            v2853 = (v2857 or v2862).CFrame.p
            v2847 = v2857 and v2857:GetAttribute("PreviewSize") or v2862.Size.magnitude
            local v2869 = (v2857 or v2862).CFrame
            v2857 = Vector3.new(0.9, 0.9, 0.9)
            v2862 = Vector3.new(0, 1, 0)

            if v2858 then
                local v2870 = v2858
                v2857 = v2869:VectorToWorldSpace(v2870:VectorToObjectSpace(v2857))
                v2862 = v2869:VectorToWorldSpace(v2870:VectorToObjectSpace(Vector3.new(0, 1, 0)))
            end

            v2858 = CFrame.lookAt(v2853 + v2857 * v2847 * v2849, v2853, v2862)
            local Camera = Instance.new("Camera")
            Camera.CFrame = v2858
            Camera.Parent = ViewportFrame_1
            ViewportFrame_1.CurrentCamera = Camera
            ViewportFrame_1.BackgroundTransparency = 1
            local v2874
            ViewportFrame_1.Parent, v2874 = arg456.Preview.Frame, v2858
            local v2876 = v2869:ToObjectSpace(v2874)
            ViewportFrame_1:SetAttribute("HoverPos", v2853)
            ViewportFrame_1:SetAttribute("HoverSize", v2847)
            ViewportFrame_1:SetAttribute("HoverPivot", v2869)
            ViewportFrame_1:SetAttribute("HoverOffset", v2876)
            local v2877 = nil
            v2858 = v2859

            if v2858 then
                v2858 = CollectKnifePoints(v2859)
            end

            if v2858 and #v2858 > 0 then
                v2877 = MakeKnifeUpdater(
                    Camera,
                    ViewportFrame_1,
                    v2858,
                    v2856.Position,
                    v2859
                )
                v2877(0)
                ViewportFrame_1:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 7354
                    -- upvalues:
                    --  [1] v2877 (ref)

                    v2877()
                end)
            else
                function v2877(arg459) -- line: 7358
                    -- upvalues:
                    --  [1] Camera (copy)
                    --  [2] v2869 (copy)
                    --  [3] v2876 (copy)

                    Camera.CFrame = v2869 * CFrame.Angles(0, arg459, 0) * v2876
                end
            end

            t_648[ViewportFrame_1] = v2877
            BindPreviewHover(arg456, v2877)
        end

        local t_650 = {}
        local t_651 = {}
        local v2880 = false
        local v2881 = nil

        local function EntryRequest(arg460) -- line: 7374
            -- upvalues:
            --  [1] SkinStore_m (copy)

            if arg460.WeaponName == "[Knife]" then
                return { "Knives", { arg460.SkinName } }
            end

            if arg460.WeaponName == "[Wallet]" then
                return { "Wallets", { arg460.SkinName } }
            end

            return arg460.SkinInfo and SkinStore_m.RequestFor(arg460.SkinInfo.TextureID)
        end

        local function RunBuildWorker() -- line: 7383
            -- upvalues:
            --  [1] v2880 (ref)
            --  [2] t_651 (copy)
            --  [3] t_650 (copy)
            --  [4] t_647 (copy)
            --  [5] EntryRequest (copy)
            --  [6] SkinStore_m (copy)
            --  [7] BuildEntryViewport (copy)
            --  [8] v2881 (ref)

            if v2880 then
                return
            end

            v2880 = true

            while true do
                if not (#t_651 > 0) then
                    break
                end

                local t_656 = {}

                while true do
                    if not (#t_651 > 0) or not (#t_656 < 12) then
                        break
                    end

                    local removedValue = table.remove(t_651, 1)

                    if t_650[removedValue] then
                        continue
                    end

                    t_650[removedValue] = true
                    table.insert(t_656, removedValue)
                end

                local t_657 = {}
                local v2883 = false

                for _, val_113 in ipairs(t_656) do
                    local v2884 = t_647[val_113]
                    local v2885 = v2884

                    if v2885 then
                        v2885 = EntryRequest(v2884)
                    end

                    if v2885 then
                        table.insert(t_657, v2885)
                    end

                    v2883 = if not v2884 then v2883 else if v2884.WeaponName ~= "[Knife]" then v2883 else true
                end

                if v2883 then
                    table.insert(t_657, { "Knives", { "Default" } })
                end

                SkinStore_m.Prefetch(t_657)

                for key_123, val_114 in ipairs(t_656) do
                    v2883 = t_647[val_114]

                    if v2883 and val_114.Parent then
                        BuildEntryViewport(val_114, v2883)
                    end

                    if key_123 % 3 == 0 then
                        task.wait()
                    end
                end

                v2881()
                task.wait()
            end

            v2880 = false
        end

        function _G.BuildWeaponViewports(_) -- line: 7432
            -- upvalues:
            --  [1] v2881 (ref)

            v2881()
        end

        local Contents_1 = Skins.Contents

        local function updateViewportCulling() -- line: 7440
            -- upvalues:
            --  [1] Contents_1 (copy)
            --  [2] t_646 (copy)
            --  [3] t_650 (copy)
            --  [4] t_651 (copy)
            --  [5] RunBuildWorker (copy)

            local v2887 = Contents_1.AbsolutePosition.Y - 220
            local v2888 = Contents_1.AbsolutePosition.Y + Contents_1.AbsoluteSize.Y + 220
            local v2889 = Contents_1.AbsolutePosition.Y + Contents_1.AbsoluteSize.Y / 2
            local t_659 = {}

            for _, val_115 in pairs(t_646) do
                for _, val_116 in ipairs(val_115) do
                    if val_116.Visible then
                        local Y = val_116.AbsolutePosition.Y
                        local v2890 = Y + val_116.AbsoluteSize.Y
                        local v2891 = v2887 <= v2890 and v2888 >= Y
                        local ViewportFrame_2 = val_116.Preview.Frame:FindFirstChildWhichIsA(
                            "ViewportFrame"
                        )

                        if ViewportFrame_2 then
                            ViewportFrame_2.Visible = v2891
                        end

                        if not t_650[val_116] then
                            table.insert(t_659, { val_116, (math.abs((Y + v2890) / 2 - v2889)) })
                        end
                    end
                end
            end

            if #t_659 > 0 then
                table.sort(t_659, function(arg462, arg463) -- line: 7466
                    return arg462[2] < arg463[2]
                end)
                table.clear(t_651)

                for _, val_117 in ipairs(t_659) do
                    table.insert(t_651, val_117[1])
                end

                task.spawn(RunBuildWorker)
            end
        end

        local v2893 = false

        function v2881() --[[ scheduleCull ]] -- line: 7478
            -- upvalues:
            --  [1] v2893 (ref)
            --  [2] updateViewportCulling (copy)

            if v2893 then
                return
            end

            v2893 = true
            task.defer(function() -- line: 7481
                -- upvalues:
                --  [1] v2893 (ref)
                --  [2] updateViewportCulling (ref)

                v2893 = false
                updateViewportCulling()
            end)
        end

        Contents_1:GetPropertyChangedSignal("CanvasPosition"):Connect(v2881)
        _G.UpdateViewportCulling = v2881

        local function FixName(arg464) -- line: 7490
            -- upvalues:
            --  [1] v2795 (ref)
            --  [2] SkinView (ref)
            --  [3] v2796 (ref)
            --  [4] t_646 (copy)
            --  [5] v2881 (ref)

            if not v2795 then
                v2795 = true
                SkinView.Header.Title.Text = if arg464 == "Finishers" then "Finishers" else (arg464:match(
                    "%[([^%]]+)%]"
                ) or arg464) .. " Skins"
                local v2896 = _G
                v2896.CurrentCategory = if arg464 ~= "Stomps" then if arg464 ~= "Finishers" then "Skins" else "Finishers" else "StompFX"
                _G.CurrentWeapon = arg464

                if v2796 then
                    for _, val_118 in ipairs(t_646[v2796]) do
                        val_118.Visible = false
                    end

                    SkinView.Guns.Contents[v2796].UIStroke.Enabled = false
                end

                v2881()

                for _, val_119 in ipairs(t_646[arg464]) do
                    val_119.Visible = true
                end

                SkinView.Guns.Contents[arg464].UIStroke.Enabled = true
                v2796 = arg464
                v2795 = false
                v2881()
            end
        end

        local val_121

        for _, val_120 in ipairs(WeaponOrder) do
            local v2897 = g_require_10[val_120]

            if v2897 then
                local v2898 = 0
                t_646[val_120] = {}
                local t_661 = { Name = val_120, Skins = {}, CrateNumSkins = {} }

                for key_130, val_121 in pairs(v2897) do
                    v2898 += 1
                    local v2900 = Skins.Contents.Entries:FindFirstChild(val_120 .. key_130)

                    if if v2900 ~= nil then if v2900:GetAttribute("KeepBuilt") ~= true then false else true else false then
                        for _, val_122 in ipairs({ "LockImageLabel", "Equipped" }) do
                            local v2902 = v2900.Preview:FindFirstChild(val_122)

                            if v2902 then
                                v2902:Destroy()
                            end
                        end
                    else
                        v2900 = Skins.Contents.Entries.SkinEntryTemplate:Clone()
                        v2900:SetAttribute("KeepBuilt", true)
                    end

                    v2900.Name = val_120 .. key_130
                    v2900.Visible = false
                    v2900:AddTag("AllSkins")
                    WeaponSkinsGUI.Body.SearchHolder.Visible = true
                    local Rarity_8 = val_121.Rarity
                    v2900.SkinInfo.Container.SkinName.Text = key_130
                    v2900.SkinInfo.Container.Rarity.Text = Rarity_8
                    v2900.SkinInfo.Container.Rarity.TextColor3 = RarityColor(Rarity_8)
                    v2900.UIStroke.UIGradient.Color = RarityGradient(Rarity_8)
                    t_647[v2900] = { WeaponName = val_120, SkinName = key_130, SkinInfo = val_121 }
                    v2900.Parent = Skins.Contents.Entries
                    local LockImageLabel_ImageLabel = Instance.new("ImageLabel")
                    LockImageLabel_ImageLabel.Name = "LockImageLabel"
                    LockImageLabel_ImageLabel.Image = if val_121.Crate == nil then "rbxassetid://5743022869" else "rbxassetid://9546076937"
                    LockImageLabel_ImageLabel.Size = UDim2.new(0.4, 0, 0.4, 0)
                    LockImageLabel_ImageLabel.BackgroundTransparency = 1
                    LockImageLabel_ImageLabel.Position = UDim2.new(0.6, 0, 0.6, 0)
                    LockImageLabel_ImageLabel.ImageColor3 = Color3.new(0.807843, 0.203922, 0.203922)
                    LockImageLabel_ImageLabel.Parent = v2900.Preview
                    local Equipped_TextLabel = Instance.new("TextLabel")
                    Equipped_TextLabel.Name = "Equipped"
                    Equipped_TextLabel.Text = "E"
                    Equipped_TextLabel.TextColor3 = Color3.new(0.321569, 1, 0.490196)
                    Equipped_TextLabel.TextStrokeTransparency = 0
                    Equipped_TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
                    Equipped_TextLabel.Size = UDim2.new(0.4, 0, 0.4, 0)
                    Equipped_TextLabel.Position = UDim2.new(0.6, 0, 0.6, 0)
                    Equipped_TextLabel.Font = Enum.Font.Oswald
                    Equipped_TextLabel.TextScaled = true
                    Equipped_TextLabel.BackgroundTransparency = 1
                    Equipped_TextLabel.Visible = false
                    Equipped_TextLabel.Parent = v2900.Preview

                    if val_121.Crate == 2 or val_121.Crate == 3 then
                        LockImageLabel_ImageLabel.Image = "rbxassetid://10597737967"
                    end

                    v2900.Button.Activated:Connect(function() -- line: 7625
                        -- upvalues:
                        --  [1] LockImageLabel_ImageLabel (copy)
                        --  [2] Rarity_8 (copy)
                        --  [3] v2791 (ref)
                        --  [4] val_121 (copy)
                        --  [5] v2790 (ref)
                        --  [6] MainEvent (ref)
                        --  [7] val_120 (copy)
                        --  [8] key_130 (copy)
                        --  [9] v215_1 (copy)

                        if LockImageLabel_ImageLabel.Visible then
                            if Rarity_8 == "Exclusive" or Rarity_8 == "Unobtainable" then
                                return
                            end

                            v2791 = val_121.Crate

                            if not v2790 then
                                return
                            end
                        else
                            MainEvent:FireServer("EquipWeaponSkins", val_120, key_130)

                            return
                        end

                        v215_1()
                    end)
                    table.insert(t_646[val_120], v2900)

                    if Rarity_8 ~= "Exclusive" then
                        if val_121.Crate == nil then
                            table.insert(
                                t_661.Skins,
                                {
                                    Name = key_130,
                                    TextureID = val_121.TextureID,
                                    Rarity = Rarity_8,
                                    CFrame = val_121.CFrame
                                }
                            )
                        else
                            if t_661.CrateNumSkins[tostring(val_121.Crate)] == nil then
                                t_661.CrateNumSkins[tostring(val_121.Crate)] = {}
                            end

                            table.insert(
                                t_661.CrateNumSkins[tostring(val_121.Crate)],
                                {
                                    Name = key_130,
                                    TextureID = val_121.TextureID,
                                    Rarity = Rarity_8,
                                    CFrame = val_121.CFrame
                                }
                            )
                        end
                    end
                end

                table.insert(t_645, t_661)
                local v2906 = Guns.Contents:FindFirstChild(val_120)

                if not v2906 or not v2906:GetAttribute("KeepBuilt") then
                    v2906 = Guns.Contents.GunEntry:Clone()
                    v2906:SetAttribute("KeepBuilt", true)
                end

                v2906.Visible = true
                v2906.UIStroke.Enabled = Guns.Contents.GunEntry.UIStroke.Enabled
                v2906.Container.Preview.Image = v2786[val_120]
                v2906.Container.Info.WeaponName.Text = string.gsub(
                    string.gsub(val_120, "%[", ""),
                    "%]",
                    ""
                )
                v2906.Container.Info.AvailableCount.Text = v2898 .. " available"
                v2906.Name = val_120
                v2906.Parent = Guns.Contents
                v2906.Button.Activated:Connect(function() -- line: 7690
                    -- upvalues:
                    --  [1] SkinView (ref)
                    --  [2] WeaponSkinsGUI (ref)
                    --  [3] FixName (copy)
                    --  [4] val_120 (copy)

                    SkinView.Header.Stomp.Visible = false
                    SkinView.Header.Stomp10x.Visible = false
                    WeaponSkinsGUI.Body.SearchHolder.Visible = false
                    SkinView.Header.ShowAll.Visible = false
                    FixName(val_120)
                    WeaponSkinsGUI.Body.SearchHolder.Visible = true
                end)
            end
        end

        task.spawn(function() -- line: 7699
            -- upvalues:
            --  [1] v2796 (ref)
            --  [2] t_646 (copy)
            --  [3] t_647 (copy)
            --  [4] EntryRequest (copy)
            --  [5] SkinStore_m (copy)

            local t_665 = {}

            if v2796 then
                table.insert(t_665, v2796)
            end

            for _, val_123 in ipairs(WeaponOrder) do
                if val_123 ~= v2796 then
                    table.insert(t_665, val_123)
                end
            end

            local t_666 = {}

            for _, val_124 in ipairs(t_665) do
                if val_124 == "[Knife]" then
                    table.insert(t_666, { "Knives", { "Default" } })
                end

                local v2907 = ipairs
                local v2908 = t_646[val_124] or {}

                for _, val_125 in v2907(v2908) do
                    local v2909 = t_647[val_125]
                    local v2910 = v2909

                    if v2910 then
                        v2910 = EntryRequest(v2909)
                    end

                    if v2910 then
                        table.insert(t_666, v2910)
                    end
                end
            end

            for index_33 = 1, #t_666, 24 do
                SkinStore_m.Prefetch(
                    table.move(
                        t_666,
                        index_33,
                        math.min(index_33 + 23, #t_666),
                        1,
                        {}
                    )
                )
                task.wait(0.15)
            end
        end)

        for key_135, val_126 in pairs(g_require_11) do
            if not val_126.FinisherOnly then
                v2786 = 0
                t_646.Stomps = {}
                local t_669 = { Name = key_135, Stomps = {}, CrateNumStomps = {} }

                for key_136, val_127 in pairs(g_require_11) do
                    if not val_127.FinisherOnly and key_136 then
                        v2786 += 1
                        local v2911 = Skins.Contents.Entries:FindFirstChild(key_136)
                        val_121 = false

                        if v2911 ~= nil then
                            val_121 = if v2911:GetAttribute("KeepBuilt") ~= true then false else true
                        end

                        if val_121 then
                            for _, val_128 in ipairs({ "LockImageLabel", "Equipped" }) do
                                local v2912 = v2911.Preview:FindFirstChild(val_128)

                                if v2912 then
                                    v2912:Destroy()
                                end
                            end

                            v2911.Preview.Frame:ClearAllChildren()
                        else
                            v2911 = Skins.Contents.Entries.SkinEntryTemplate:Clone()
                            v2911:SetAttribute("KeepBuilt", true)
                        end

                        v2911.Name = key_136
                        v2911:AddTag("StompFXCard")
                        v2911.Visible = false
                        v2911.SkinInfo.Container.Rarity.Text = g_require_11[key_136].Rarity
                        v2911.SkinInfo.Container.SkinName.Text = key_136
                        v2911.SkinInfo.Container.Rarity.TextColor3 = RarityColor(
                            g_require_11[key_136].Rarity
                        )
                        v2911.UIStroke.UIGradient.Color = RarityGradient(
                            g_require_11[key_136].Rarity
                        )
                        val_121 = Instance.new("ImageLabel")
                        val_121.Size = UDim2.new(1, 0, 1, 0)
                        val_121.Image = "rbxassetid://11785402571"
                        val_121.BackgroundTransparency = 0
                        val_121.BackgroundTransparency = 1
                        val_121.Parent = v2911.Preview.Frame
                        v2911.Parent = Skins.Contents.Entries
                        local LockImageLabel_ImageLabel_1 = Instance.new("ImageLabel")
                        LockImageLabel_ImageLabel_1.Name = "LockImageLabel"
                        LockImageLabel_ImageLabel_1.Image = if g_require_11[key_136].Crate == nil then "rbxassetid://5743022869" else "rbxassetid://9546076937"
                        LockImageLabel_ImageLabel_1.Size = UDim2.new(0.4, 0, 0.4, 0)
                        LockImageLabel_ImageLabel_1.BackgroundTransparency = 1
                        LockImageLabel_ImageLabel_1.Position = UDim2.new(0.6, 0, 0.6, 0)
                        LockImageLabel_ImageLabel_1.ImageColor3 = Color3.new(
                            0.807843,
                            0.203922,
                            0.203922
                        )
                        LockImageLabel_ImageLabel_1.Parent = v2911.Preview
                        local Equipped_TextLabel_1 = Instance.new("TextLabel")
                        Equipped_TextLabel_1.Name = "Equipped"
                        Equipped_TextLabel_1.Text = "E"
                        Equipped_TextLabel_1.TextColor3 = Color3.new(0.321569, 1, 0.490196)
                        Equipped_TextLabel_1.TextStrokeTransparency = 0
                        Equipped_TextLabel_1.TextStrokeColor3 = Color3.new(0, 0, 0)
                        Equipped_TextLabel_1.Size = UDim2.new(0.4, 0, 0.4, 0)
                        Equipped_TextLabel_1.Position = UDim2.new(0.6, 0, 0.6, 0)
                        Equipped_TextLabel_1.Font = Enum.Font.Oswald
                        Equipped_TextLabel_1.TextScaled = true
                        Equipped_TextLabel_1.BackgroundTransparency = 1
                        Equipped_TextLabel_1.Visible = false
                        Equipped_TextLabel_1.Parent = v2911.Preview

                        if g_require_11[key_136].Crate == 2 or g_require_11[key_136].Crate == 3 then
                            LockImageLabel_ImageLabel_1.Image = "rbxassetid://10597737967"
                        end

                        v2911.Button.Activated:Connect(function() -- line: 7813
                            -- upvalues:
                            --  [1] LockImageLabel_ImageLabel_1 (copy)
                            --  [2] g_require_11 (copy)
                            --  [3] key_136 (copy)
                            --  [4] v2791 (ref)
                            --  [5] v2790 (ref)
                            --  [6] MainEvent (ref)
                            --  [7] v215_1 (copy)

                            if LockImageLabel_ImageLabel_1.Visible then
                                if
                                    g_require_11[key_136].Rarity == "Exclusive"
                                    or g_require_11[key_136].Rarity == "Unobtainable"
                                then
                                    return
                                end

                                v2791 = g_require_11[key_136].Crate

                                if not v2790 then
                                    return
                                end
                            else
                                MainEvent:FireServer("EquipStompFX", (tostring(key_136)))

                                return
                            end

                            v215_1()
                        end)
                        table.insert(t_646.Stomps, v2911)

                        if g_require_11[key_136].Rarity ~= "Exclusive" then
                            if g_require_11[key_136].Crate == nil then
                                table.insert(
                                    t_669.Stomps,
                                    {
                                        Name = key_136,
                                        TextureID = g_require_11[key_136].TemplateID,
                                        Rarity = g_require_11[key_136].Rarity
                                    }
                                )
                            else
                                if t_669.CrateNumStomps[tostring(g_require_11[key_136].Crate)] == nil then
                                    t_669.CrateNumStomps[tostring(g_require_11[key_136].Crate)] = {}
                                end

                                table.insert(
                                    t_669.CrateNumStomps[tostring(g_require_11[key_136].Crate)],
                                    {
                                        Name = key_136,
                                        TextureID = key_136.TemplateID,
                                        Rarity = g_require_11[key_136].Rarity
                                    }
                                )
                            end
                        elseif g_require_11[key_136].Rarity ~= "Unobtainable" then
                            if g_require_11[key_136].Crate == nil then
                                table.insert(
                                    t_669.Stomps,
                                    {
                                        Name = key_136,
                                        TextureID = g_require_11[key_136].TemplateID,
                                        Rarity = g_require_11[key_136].Rarity
                                    }
                                )
                            else
                                if t_669.CrateNumStomps[tostring(g_require_11[key_136].Crate)] == nil then
                                    t_669.CrateNumStomps[tostring(g_require_11[key_136].Crate)] = {}
                                end

                                table.insert(
                                    t_669.CrateNumStomps[tostring(g_require_11[key_136].Crate)],
                                    {
                                        Name = key_136,
                                        TextureID = key_136.TemplateID,
                                        Rarity = g_require_11[key_136].Rarity
                                    }
                                )
                            end
                        end
                    end
                end

                table.insert(t_645, t_669)
                local v2916 = Guns.Contents:FindFirstChild("Stomps")

                if not v2916 or not v2916:GetAttribute("KeepBuilt") then
                    v2916 = Guns.Contents.GunEntry:Clone()
                    v2916:SetAttribute("KeepBuilt", true)
                end

                v2916.Visible = true
                v2916.UIStroke.Enabled = Guns.Contents.GunEntry.UIStroke.Enabled
                v2916.Container.Preview.Image = "rbxassetid://11785402571"
                v2916.Container.Info.WeaponName.Text = "Stomps"
                v2916.Container.Info.AvailableCount.Text = v2786 .. " available"
                v2916.Name = "Stomps"
                v2916.Parent = Guns.Contents
                v2916.Button.Activated:Connect(function() -- line: 7882
                    -- upvalues:
                    --  [1] DataFolder (ref)
                    --  [2] HttpService (ref)
                    --  [3] t_646 (copy)
                    --  [4] v2778 (ref)
                    --  [5] v2779 (ref)
                    --  [6] SkinView (ref)
                    --  [7] WeaponSkinsGUI (ref)
                    --  [8] FixName (copy)

                    local SavedStomps = DataFolder.Information:FindFirstChild("SavedStomps")

                    if SavedStomps then
                        pcall(function() -- line: 7885
                            -- upvalues:
                            --  [1] HttpService (ref)
                            --  [2] SavedStomps (copy)
                            --  [3] t_646 (ref)
                            --  [4] v2778 (ref)

                            local t_675 = {}

                            for _, val_129 in pairs((HttpService:JSONDecode(SavedStomps.Value))) do
                                t_675[val_129] = true
                            end

                            for _, val_130 in pairs(t_646.Stomps) do
                                local v2917 = t_675[val_130.Name] == true
                                val_130.Visible = v2778 or v2917
                            end
                        end)
                    end

                    v2779 = "Stomps"
                    _G.CurrentCategory = "StompFX"
                    SkinView.Header.Stomp.Visible = true
                    SkinView.Header.Stomp10x.Visible = true
                    WeaponSkinsGUI.Body.SearchHolder.Visible = true
                    SkinView.Header.ShowAll.Visible = true
                    SkinView.Header.Stomp.Text = "1X 50 R$"
                    SkinView.Header.Stomp10x.Text = "10X 400 R$"
                    FixName("Stomps")
                end)
                break
            end
        end

        t_646.Finishers = {}
        local t_676 = {
            "Default",
            "Impaler",
            "Skybreaker",
            "Judgment",
            "Severance",
            "Flinger",
            "KittyKaboom",
            "Suplex",
            "Earthshatter",
            "Bloodlust",
            "Haymaker",
            "Voidpierce",
            "GravityCollapse",
            "ChainReaction",
            "Black Flash",
            "Abyssal Grasp",
            "Last Word",
            "Purrfection",
            "Cold Blooded",
            "Savage",
            "Cutesy",
            "Teddy Bonk",
            "Bubble Pop"
        }
        local t_677 = {
            Common = 1,
            Rare = 2,
            Epic = 3,
            Legendary = 4,
            Exclusive = 5,
            Unobtainable = 6
        }
        local v2920 = ipairs

        for key_140, val_131 in v2920(t_676) do
            local v2921 = Skins.Contents.Entries:FindFirstChild(val_131)
            local v2922 = if v2921 ~= nil then if v2921:GetAttribute("KeepBuilt") ~= true then false else true else false

            if not v2922 then
                v2921 = Skins.Contents.Entries.SkinEntryTemplate:Clone()
                v2921:SetAttribute("KeepBuilt", true)
            end

            local v2923 = { "LockImageLabel", "Equipped" }

            for _, val_132 in ipairs(v2923) do
                v2922 = v2921.Preview:FindFirstChild(val_132)

                if v2922 then
                    v2922:Destroy()
                end
            end

            v2921.Preview.Frame:ClearAllChildren()
            v2921.Name = val_131
            v2921:AddTag("FinisherCard")
            v2921.Visible = false
            local v2924 = g_require_11[val_131]
            v2923 = v2924 and v2924.Rarity or "Common"
            v2921.LayoutOrder = (t_677[v2923] or 1) * 100 + key_140
            v2921.SkinInfo.Container.Rarity.Text = v2923
            v2921.SkinInfo.Container.Rarity.TextColor3 = RarityColor(v2923)
            v2921.SkinInfo.Container.SkinName.Text = val_131
            v2921.UIStroke.UIGradient.Color = RarityGradient(v2923)
            v2923 = Instance.new("ImageLabel")
            v2923.Name = "FinisherPreview"
            v2923.Size = UDim2.new(1, 0, 1, 0)
            v2923.BackgroundTransparency = 1
            local v2925 = v2924 and v2924.TemplateID or "rbxassetid://116114501934212"
            v2923.Image = v2925
            v2923.Parent = v2921.Preview.Frame
            v2923 = Instance.new("TextLabel")
            v2923.Name = "Equipped"
            v2923.Text = "E"
            v2923.TextColor3 = Color3.new(0.321569, 1, 0.490196)
            v2923.TextStrokeTransparency = 0
            v2923.TextStrokeColor3 = Color3.new(0, 0, 0)
            v2923.Size = UDim2.new(0.4, 0, 0.4, 0)
            v2923.Position = UDim2.new(0.6, 0, 0.6, 0)
            v2923.Font = Enum.Font.Oswald
            v2923.TextScaled = true
            v2923.BackgroundTransparency = 1
            v2923.Visible = false
            v2923.Parent = v2921.Preview
            local LockImageLabel_ImageLabel_2 = Instance.new("ImageLabel")
            LockImageLabel_ImageLabel_2.Name = "LockImageLabel"
            LockImageLabel_ImageLabel_2.Image = "rbxassetid://5743022869"
            LockImageLabel_ImageLabel_2.Size = UDim2.new(0.4, 0, 0.4, 0)
            LockImageLabel_ImageLabel_2.BackgroundTransparency = 1
            LockImageLabel_ImageLabel_2.Position = UDim2.new(0.6, 0, 0.6, 0)
            LockImageLabel_ImageLabel_2.ImageColor3 = Color3.new(0.807843, 0.203922, 0.203922)
            LockImageLabel_ImageLabel_2.Visible = false
            LockImageLabel_ImageLabel_2.Parent = v2921.Preview
            v2921.Button.Activated:Connect(function() -- line: 7970
                -- upvalues:
                --  [1] LockImageLabel_ImageLabel_2 (copy)
                --  [2] Value_1 (ref)
                --  [3] val_131 (copy)
                --  [4] t_646 (copy)
                --  [5] MainEvent (ref)

                if LockImageLabel_ImageLabel_2.Visible then
                    return
                end

                Value_1 = val_131

                for _, val_133 in ipairs(t_646.Finishers) do
                    local Equipped = val_133.Preview:FindFirstChild("Equipped")

                    if Equipped then
                        local v2927 = val_133.Name == val_131
                        Equipped.Visible = v2927
                    end
                end

                MainEvent:FireServer("EquipFinisher", val_131)
            end)
            v2921.Parent = Skins.Contents.Entries
            table.insert(t_646.Finishers, v2921)
        end

        local v2928 = Guns.Contents:FindFirstChild("Finishers")
        local KeepBuilt = v2928:GetAttribute("KeepBuilt")

        if not v2928 or not KeepBuilt then
            v2928 = Guns.Contents.GunEntry:Clone()
            v2928:SetAttribute("KeepBuilt", true)
        end

        v2928.Visible = true
        v2928.UIStroke.Enabled = Guns.Contents.GunEntry.UIStroke.Enabled
        local Container = v2928.Container.Preview
        Container.Image = "rbxassetid://116114501934212"
        local Container_1 = v2928.Container.Info.WeaponName
        Container_1.Text = "Finishers"
        local Container_2 = v2928.Container.Info.AvailableCount
        Container_2.Text = #t_676 .. " available"
        v2928.Name = "Finishers"
        local Contents_6 = Guns.Contents
        v2928.Parent = Contents_6
        v2928.Button.Activated:Connect(function() -- line: 7996
            -- upvalues:
            --  [1] v2779 (ref)
            --  [2] SkinView (ref)
            --  [3] WeaponSkinsGUI (ref)
            --  [4] FixName (copy)

            v2779 = "Finishers"
            SkinView.Header.Stomp.Visible = false
            SkinView.Header.Stomp10x.Visible = false
            WeaponSkinsGUI.Body.SearchHolder.Visible = false
            SkinView.Header.ShowAll.Visible = false
            SkinView.Header.Stomp.Visible = true
            SkinView.Header.Stomp10x.Visible = true
            SkinView.Header.Stomp.Text = "1X 70 R$"
            SkinView.Header.Stomp10x.Text = "10X 700 R$"
            FixName("Finishers")
            WeaponSkinsGUI.Body.SearchHolder.Visible = true
        end)

        function UpdateSkinUnlock() -- line: 8007
            -- upvalues:
            --  [1] DataFolder (ref)
            --  [2] HttpService (ref)
            --  [3] Skins (ref)
            --  [4] t_646 (copy)

            local WeaponSkins = DataFolder.Information:FindFirstChild("WeaponSkins")

            if WeaponSkins then
                pcall(function() -- line: 8011
                    -- upvalues:
                    --  [1] HttpService (ref)
                    --  [2] WeaponSkins (copy)
                    --  [3] Skins (ref)

                    for key_143, val_134 in pairs((HttpService:JSONDecode(WeaponSkins.Value))) do
                        for key_144, val_135 in pairs(val_134) do
                            if val_135 ~= false then
                                pcall(function() -- line: 8017
                                    -- upvalues:
                                    --  [1] Skins (ref)
                                    --  [2] key_143 (copy)
                                    --  [3] key_144 (copy)

                                    local v2934 = Skins.Contents.Entries:FindFirstChild(
                                        key_143 .. key_144
                                    )

                                    if v2934 and v2934:FindFirstChild("Preview") then
                                        local LockImageLabel = v2934.Preview:FindFirstChild(
                                            "LockImageLabel"
                                        )

                                        if LockImageLabel then
                                            LockImageLabel.Visible = false
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end)
            end

            local EquipSkins = DataFolder.Information:FindFirstChild("EquipSkins")

            if EquipSkins then
                pcall(function() -- line: 8035
                    -- upvalues:
                    --  [1] HttpService (ref)
                    --  [2] EquipSkins (copy)
                    --  [3] t_646 (ref)
                    --  [4] Skins (ref)

                    for key_145, val_136 in pairs(HttpService:JSONDecode(EquipSkins.Value)) do
                        if t_646[key_145] then
                            local _ = #t_646[key_145]

                            for _, val_137 in pairs(t_646[key_145]) do
                                val_137.Preview.Equipped.Visible = false
                            end

                            if val_136 ~= false then
                                Skins.Contents.Entries:FindFirstChild(key_145 .. val_136).Preview.Equipped.Visible = true
                            end
                        end
                    end
                end)
            end
        end

        function UpdateFinisherUnlock() -- line: 8052
            -- upvalues:
            --  [1] DataFolder (ref)
            --  [2] HttpService (ref)
            --  [3] t_646 (copy)

            local v2938 = DataFolder:FindFirstChild("Information")
            local v2939 = v2938

            if v2939 then
                v2939 = v2938:FindFirstChild("EquippedFinisher")
            end

            local v2940 = v2938

            if v2940 then
                v2940 = v2938:FindFirstChild("SavedFinishers")
            end

            v2938 = v2939 and v2939.Value or "Default"
            v2939 = {}

            if v2940 then
                pcall(function() -- line: 8059
                    -- upvalues:
                    --  [1] HttpService (ref)
                    --  [2] v2940 (copy)
                    --  [3] v2939 (copy)

                    for _, val_138 in ipairs(HttpService:JSONDecode(v2940.Value)) do
                        v2939[val_138] = true
                    end
                end)
            end

            v2939.Default = true
            local v2942 = ipairs
            local v2943 = t_646.Finishers or {}

            for _, val_139 in v2942(v2943) do
                local LockImageLabel_1 = val_139.Preview:FindFirstChild("LockImageLabel")
                local Equipped_1 = val_139.Preview:FindFirstChild("Equipped")
                local v2944 = if v2939[val_139.Name] ~= true then false else true

                if LockImageLabel_1 then
                    LockImageLabel_1.Visible = not v2944
                end

                if Equipped_1 then
                    local v2945 = v2944 and val_139.Name == v2938
                    Equipped_1.Visible = v2945
                end
            end
        end

        function UpdateStompUnlock() -- line: 8077
            -- upvalues:
            --  [1] DataFolder (ref)
            --  [2] HttpService (ref)
            --  [3] Skins (ref)
            --  [4] t_646 (copy)

            local SavedStomps_1 = DataFolder.Information:FindFirstChild("SavedStomps")

            if SavedStomps_1 then
                pcall(function() -- line: 8080
                    -- upvalues:
                    --  [1] HttpService (ref)
                    --  [2] SavedStomps_1 (copy)
                    --  [3] Skins (ref)

                    for _, val_140 in pairs(HttpService:JSONDecode(SavedStomps_1.Value)) do
                        Skins.Contents.Entries:FindFirstChild(val_140).Preview.LockImageLabel.Visible = false
                    end
                end)
            end

            local StompFX = DataFolder.Information:FindFirstChild("StompFX")

            if StompFX then
                pcall(function() -- line: 8089
                    -- upvalues:
                    --  [1] t_646 (ref)
                    --  [2] Skins (ref)
                    --  [3] StompFX (copy)

                    local _ = #t_646.Stomps

                    for _, val_141 in pairs(t_646.Stomps) do
                        val_141.Preview.Equipped.Visible = false
                    end

                    Skins.Contents.Entries:FindFirstChild(StompFX.Value).Preview.Equipped.Visible = true
                end)
            end
        end

        UpdateStompUnlock()
        UpdateFinisherUnlock()
        UpdateSkinUnlock()

        function v2928(arg465, arg466, arg467) --[[ CrateVisual ]] -- line: 8103
            -- upvalues:
            --  [1] SkinView (ref)
            --  [2] CrateOpening (ref)
            --  [3] ReplicatedStorage (ref)
            --  [4] TweenService (ref)
            --  [5] g_require_10 (copy)
            --  [6] t_645 (copy)
            --  [7] RarityColor (copy)
            --  [8] RarityGradient (copy)
            --  [9] SkinStore_m (copy)
            --  [10] Wallets (copy)
            --  [11] GunModels (copy)

            SkinView.Visible = false
            CrateOpening.Crate.ViewportFrame:ClearAllChildren()
            local WorldModel = Instance.new("WorldModel")
            WorldModel.Parent = CrateOpening.Crate.ViewportFrame
            local v2951 = if tonumber(arg467) then ReplicatedStorage.SkinModules.Crate2:Clone() else nil
            v2951.Parent = WorldModel
            local Camera_1 = Instance.new("Camera")
            Camera_1.CFrame = CFrame.new(
                v2951.HumanoidRootPart.Position + v2951.HumanoidRootPart.CFrame.LookVector * 5 + v2951.HumanoidRootPart.CFrame.UpVector * 4,
                v2951.HumanoidRootPart.Position
            )
            Camera_1.Parent = CrateOpening.Crate.ViewportFrame
            Camera_1.FieldOfView = 50
            CrateOpening.Crate.ViewportFrame.CurrentCamera = Camera_1
            local animationTrack_8 = v2951.AnimationController.Animator:LoadAnimation(
                v2951.AnimationController.IdleAnimation
            )
            local animationTrack_9 = v2951.AnimationController.Animator:LoadAnimation(
                v2951.AnimationController.OpenAnimation
            )
            animationTrack_8:Play()
            local v2952 = script.SpinSound:Clone()
            v2952.Parent = script
            v2952.Volume = 0
            v2952:Play()
            local v2954 = TweenService:Create(
                v2952,
                TweenInfo.new(0.8, Enum.EasingStyle.Linear),
                { Volume = 0.5 }
            )
            v2954:Play()
            local v2955 = nil
            local t_678 = {}

            for index_34 = 1, 30 do
                local v2956 = nil
                local v2957 = nil

                if arg467 then
                    if arg467 == "Unlock" then
                        v2956 = { Name = arg465 }
                        v2957 = {
                            Name = arg466,
                            TextureID = g_require_10[arg465][arg466].TextureID,
                            Rarity = g_require_10[arg465][arg466].Rarity,
                            CFrame = g_require_10[arg465][arg466].CFrame
                        }
                    end

                    if tonumber(arg467) then
                        v2956 = t_645[math.random(#t_645)]

                        if not v2956.CrateNumSkins[tostring(arg467)] then
                            for index_35 = 1, #t_645 do
                                if t_645[index_35].CrateNumSkins[tostring(arg467)] then
                                    v2956 = t_645[index_35]
                                    break
                                end
                            end
                        end

                        v2957 = v2956.CrateNumSkins[tostring(arg467)][math.random(
                            #v2956.CrateNumSkins[tostring(arg467)]
                        )]
                    end
                else
                    v2956 = t_645[math.random(#t_645)]

                    if #v2956.Skins <= 0 then
                        for index_36 = 1, #t_645 do
                            if #t_645[index_36].Skins > 0 then
                                v2956 = t_645[index_36]
                                break
                            end
                        end
                    end

                    v2957 = v2956.Skins[math.random(#v2956.Skins)]
                end

                if index_34 == 18 then
                    v2956 = { Name = arg465 }
                    v2957 = {
                        Name = arg466,
                        TextureID = g_require_10[arg465][arg466].TextureID,
                        Rarity = g_require_10[arg465][arg466].Rarity,
                        CFrame = g_require_10[arg465][arg466].CFrame
                    }
                end

                local v2961 = CrateOpening.Entries.Container.Contents.SkinEntryTemplate:Clone()
                v2961.Visible = true
                v2961.SkinInfo.Container.Rarity.Text = v2957.Rarity
                v2961.SkinInfo.Container.Rarity.TextColor3 = RarityColor(v2957.Rarity)
                v2961.SkinInfo.Container.SkinName.Text = v2957.Name
                v2961.UIStroke.UIGradient.Color = RarityGradient(v2957.Rarity)
                local ViewportFrame_3 = Instance.new("ViewportFrame")
                ViewportFrame_3.Size = UDim2.new(1, 0, 1, 0)
                ViewportFrame_3.BackgroundTransparency = 0
                ViewportFrame_3.Ambient = Color3.new(1, 1, 1)
                ViewportFrame_3.LightColor = Color3.new(1, 1, 1)
                local v2962 = if v2956.Name == "[Knife]" then SkinStore_m.Get("Knives", "Default"):Clone() else if v2956.Name == "[Wallet]" then Wallets.Default:Clone() else GunModels[v2956.Name]:Clone()
                v2962.Parent = ViewportFrame_3
                local v2963 = v2962:IsA("Model") and v2962.PrimaryPart or v2962
                local v2964 = nil

                if v2956.Name == "[Knife]" or v2956.Name == "[Wallet]" then
                    local Get_1 = SkinStore_m.Get(
                        if v2956.Name ~= "[Knife]" then "Wallets" else "Knives",
                        v2957.Name
                    ):Clone()
                    Get_1.CFrame = v2962.CFrame * v2957.CFrame
                    local Weld_1 = Instance.new("Weld")
                    Weld_1.Part0 = v2962
                    Weld_1.Part1 = Get_1
                    Weld_1.C0 = v2957.CFrame
                    Weld_1.Parent = Get_1
                    v2962.Transparency = 1
                    Get_1.Parent = v2962

                    if Get_1:GetAttribute("PreviewSize") then
                        v2964 = Get_1
                    end
                else
                    v2963.TextureID = v2957.TextureID
                end

                v2962 = v2964 and v2964.CFrame.p or v2963.CFrame.p
                v2957 = v2964 and v2964:GetAttribute("PreviewSize") or v2963.Size.magnitude
                v2964 = v2963.CFrame:ToObjectSpace(
                    CFrame.new(v2962 + Vector3.new(0.9, 0.9, 0.9) * v2957 * 0.4, v2962)
                )
                local Camera_2 = Instance.new("Camera")
                Camera_2.CFrame = CFrame.new(
                    v2962 + Vector3.new(0.9, 0.9, 0.9) * v2957 * 0.4,
                    v2962
                )
                Camera_2.Parent = ViewportFrame_3
                ViewportFrame_3.CurrentCamera = Camera_2
                ViewportFrame_3.BackgroundTransparency = 1
                ViewportFrame_3.Parent = v2961.Preview
                v2961.Parent = CrateOpening.Entries.Container.Contents
                table.insert(t_678, v2961)

                if index_34 == 18 then
                    v2955 = v2961
                end
            end

            CrateOpening.Visible = true
            local v2967 = 0
            local v2968 = false
            local ActivatedConnection_1 = CrateOpening.Skip.Activated:Connect(function() -- line: 8236
                -- upvalues:
                --  [1] v2968 (ref)

                v2968 = true
            end)
            local New_92 = TweenInfo.new
            local v2970 = TweenService
            local Contents_2 = CrateOpening.Entries.Container.Contents
            New_92 = New_92(3, Enum.EasingStyle.Quad)
            local v2971 = v2970:Create(
                Contents_2,
                New_92,
                {
                    Position = UDim2.new(
                        0,
                        -CrateOpening.Entries.Container.Contents.AbsoluteSize.X * 0.5 + v2955.AbsoluteSize.X * 0.5,
                        0,
                        0
                    )
                }
            )
            v2971:Play()

            while true do
                if not (v2967 < 3) or v2968 ~= false then
                    break
                end

                v2967 += task.wait()
            end

            ActivatedConnection_1:Disconnect()

            if v2968 then
                v2971:Cancel()
            else
                task.wait(0.6)
            end

            if v2954.PlaybackState == Enum.PlaybackState.Playing then
                v2954:Cancel()
            end

            TweenService:Create(v2952, TweenInfo.new(0.4, Enum.EasingStyle.Linear), { Volume = 0 }):Play()
            TweenService:Create(
                CrateOpening.Entries,
                TweenInfo.new(0.4, Enum.EasingStyle.Linear),
                { Size = UDim2.new(1, 0, 0, 0) }
            ):Play()
            TweenService:Create(
                CrateOpening.Crate,
                TweenInfo.new(0.4, Enum.EasingStyle.Linear),
                { Size = UDim2.new(1, 0, 0.822, 0) }
            ):Play()
            task.wait(0.4)
            v2952:Destroy()
            CrateOpening.Entries.Visible = false
            TweenService:Create(
                Camera_1,
                TweenInfo.new(0.75, Enum.EasingStyle.Bounce),
                {
                    FieldOfView = 70,
                    CFrame = CFrame.new(
                        v2951.HumanoidRootPart.Position + v2951.HumanoidRootPart.CFrame.LookVector * 8 + v2951.HumanoidRootPart.CFrame.UpVector * 8,
                        v2951.HumanoidRootPart.Position
                    )
                }
            ):Play()
            local PreviewSize_2 = nil
            local v2982

            if arg465 == "[Knife]" then
                v2982 = SkinStore_m.Get("Knives", "Default"):Clone()
            elseif arg465 == "[Wallet]" then
                v2982 = Wallets.Default:Clone()
            else
                v2982 = GunModels[arg465]:Clone()
            end

            v2982.Parent = WorldModel
            v2971 = v2982:IsA("Model") and v2982.PrimaryPart or v2982

            if arg465 == "[Knife]" or arg465 == "[Wallet]" then
                local v2988 = SkinStore_m.Get(
                    if arg465 ~= "[Knife]" then "Wallets" else "Knives",
                    arg466
                ):Clone()
                PreviewSize_2 = v2988:GetAttribute("PreviewSize")
                v2988.CFrame = v2982.CFrame * g_require_10[arg465][arg466].CFrame
                v2967 = Instance.new("Weld")
                v2967.Part0 = v2982
                v2967.Part1 = v2988
                local v2990 = g_require_10[arg465][arg466].CFrame
                v2967.C0 = v2990
                v2967.Parent = v2988
                v2982.Transparency = 1
                v2988.Parent = v2982
            else
                local TextureID = g_require_10[arg465][arg466].TextureID
                v2971.TextureID = TextureID
            end

            v2982 = v2971.Size
            v2971.Size = Vector3.new(0, 0, 0)
            local HumanoidRootPart_2 = v2951.HumanoidRootPart.CFrame
            v2971.CFrame = HumanoidRootPart_2
            animationTrack_8:Stop()
            animationTrack_9:Play()
            task.wait(0.5)
            TweenService:Create(
                v2971,
                TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                { CFrame = v2971.CFrame + Vector3.new(0, 4, 0), Size = v2982 }
            ):Play()
            script.OpenSound:Play()
            task.wait(0.5)
            animationTrack_9:AdjustSpeed(0)
            local ATitle_2 = CrateOpening.ATitle
            ATitle_2.Text = string.gsub(string.gsub(arg465 .. " " .. arg466, "%[", ""), "%]", "")
            local ATitle_3 = CrateOpening.ATitle
            ATitle_3.TextColor3 = RarityColor(g_require_10[arg465][arg466].Rarity)
            local Skip = CrateOpening.Skip
            Skip.Text = "CLOSE"
            task.wait(0.3)
            local v2999 = TweenService
            local tweenInfo_39 = TweenInfo.new(0.2, Enum.EasingStyle.Linear)
            local t_688 = { CFrame = nil }
            local v3001 = PreviewSize_2
            local New_94 = CFrame.new
            local v3002 = v2971.CFrame
            local New_95 = CFrame.new

            if not v3001 then
                v3001 = v2982.magnitude
            end

            t_688.CFrame = New_94((v3002 * New_95(0, 0, -v3001)).p, v2971.Position)
            v2999 = v2999:Create(Camera_1, tweenInfo_39, t_688)
            v2999:Play()
            local v3003 = pairs

            for _, val_142 in v3003(v2951:GetChildren()) do
                if val_142:IsA("BasePart") and val_142.Name ~= "HumanoidRootPart" then
                    TweenService:Create(
                        val_142,
                        TweenInfo.new(0.4, Enum.EasingStyle.Linear),
                        { Transparency = 1 }
                    ):Play()
                end
            end

            task.wait(0.2)
            local v3005 = false
            CrateOpening.Skip.Activated:Connect(function() -- line: 8325
                -- upvalues:
                --  [1] v3005 (ref)

                v3005 = true
            end)

            while v3005 == false do
                v2971.CFrame = v2971.CFrame * CFrame.fromAxisAngle(
                    Vector3.new(0, 1, 0),
                    0.017453292519943295
                )
                task.wait()
            end

            CrateOpening.Visible = false

            for index_37 = 1, #t_678 do
                t_678[index_37]:Destroy()
            end

            CrateOpening.Skip.Text = "SKIP"
            CrateOpening.ATitle.Text = "Unboxing Crate Skins"
            CrateOpening.ATitle.TextColor3 = Color3.new(1, 1, 1)
            CrateOpening.Entries.Size = UDim2.new(1, 0, 0.474, 0)
            CrateOpening.Crate.Size = UDim2.new(1, 0, 0.348, 0)
            CrateOpening.Entries.Visible = true
            CrateOpening.Entries.Container.Contents.Position = UDim2.new(0, 0, 0, 0)
            SkinView.Visible = true
        end

        local function OpenCrate(_, arg469, arg470, arg471) -- line: 8346
            -- upvalues:
            --  [1] MainScreenGui (ref)
            --  [2] ReplicatedStorage (ref)
            --  [3] TweenService (ref)
            --  [4] v4 (ref)
            --  [5] LocalPlayer (ref)
            --  [6] Skins (ref)
            --  [7] t_1 (ref)
            --  [8] StompModule (ref)

            if arg470 == "NORMAL" then
                MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Visible = false
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Crate.ViewportFrame:ClearAllChildren()
                local WorldModel_1 = Instance.new("WorldModel")
                WorldModel_1.Parent = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Crate.ViewportFrame
                local v3007 = ReplicatedStorage.SkinModules.Crate:Clone()
                v3007.Parent = WorldModel_1
                local Camera_3 = Instance.new("Camera")
                Camera_3.CFrame = CFrame.new(
                    v3007.HumanoidRootPart.Position + v3007.HumanoidRootPart.CFrame.LookVector * 5 + v3007.HumanoidRootPart.CFrame.UpVector * 4,
                    v3007.HumanoidRootPart.Position
                )
                Camera_3.Parent = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Crate.ViewportFrame
                Camera_3.FieldOfView = 50
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Crate.ViewportFrame.CurrentCamera = Camera_3
                local animationTrack_10 = v3007.AnimationController.Animator:LoadAnimation(
                    v3007.AnimationController.IdleAnimation
                )
                local animationTrack_11 = v3007.AnimationController.Animator:LoadAnimation(
                    v3007.AnimationController.OpenAnimation
                )
                animationTrack_10:Play()
                local v3008 = script.SpinSound:Clone()
                v3008.Parent = script
                v3008.Volume = 0
                v3008:Play()
                local v3011 = TweenService:Create(
                    v3008,
                    TweenInfo.new(0.8, Enum.EasingStyle.Linear),
                    { Volume = 0.5 }
                )
                v3011:Play()
                local t_689 = {}
                local t_690 = {}
                local v3010 = nil
                local v3012 = 0
                local v3013 = v4
                local v3014 = v3013[arg469]

                if v3014 then
                    v3014 = v3013[arg469].FinisherOnly
                end

                local v3015 = pairs

                for key_152, val_143 in v3015(v3013) do
                    if if not v3014 then not v3014 and not (val_143.InCrate == false) else if not val_143.FinisherOnly then not v3014 and not (val_143.InCrate == false) else key_152 ~= "Default" or not v3014 and not (val_143.InCrate == false) then
                        table.insert(t_690, key_152)
                    end
                end

                local v3020, v3019, v3021

                for index_38 = 1, 30 do
                    v3012 += 1
                    local v3018 = t_690[math.random(#t_690)]

                    if index_38 == 18 then
                        v3019 = v3013[arg469]
                        v3020 = arg469
                        v3021 = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Entries.Container.Contents.StompEntryTemplate:Clone()
                    else
                        v3019 = v3013[v3018]
                        v3020 = v3018
                        v3021 = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Entries.Container.Contents.StompEntryTemplate:Clone()
                    end

                    v3021.Visible = true
                    v3021:SetAttribute("CrateEntry", true)

                    if not v3019 or not v3019.Rarity then
                        LocalPlayer:Kick(
                            "Eror happend while opening crate. Sorry! Your money are going to be back."
                        )
                    end

                    v3021.SkinInfo.Container.Rarity.Text = v3019.Rarity

                    if v3019.Rarity == "Common" then
                        v3021.UIStroke.UIGradient.Color = ColorSequence.new(
                            Color3.new(0.176471, 1, 0.164706),
                            Color3.new(0.176471, 1, 0.164706)
                        )
                        v3021.SkinInfo.Container.Rarity.TextColor3 = Color3.new(
                            0.176471,
                            1,
                            0.164706
                        )
                    end

                    if v3019.Rarity == "Rare" then
                        v3021.UIStroke.UIGradient.Color = ColorSequence.new(
                            Color3.new(0.807843, 0.109804, 0.109804),
                            Color3.new(0.807843, 0.109804, 0.109804)
                        )
                        v3021.SkinInfo.Container.Rarity.TextColor3 = Color3.new(
                            0.807843,
                            0.109804,
                            0.109804
                        )
                    end

                    if v3019.Rarity == "Epic" then
                        v3021.UIStroke.UIGradient.Color = ColorSequence.new(
                            Color3.new(0.419608, 0.243137, 1),
                            Color3.new(0.419608, 0.243137, 1)
                        )
                        v3021.SkinInfo.Container.Rarity.TextColor3 = Color3.new(
                            0.419608,
                            0.243137,
                            1
                        )
                    end

                    if v3019.Rarity == "Legendary" then
                        v3021.UIStroke.UIGradient.Color = ColorSequence.new(
                            Color3.new(1, 0.764706, 0.207843),
                            Color3.new(1, 0.764706, 0.207843)
                        )
                        v3021.SkinInfo.Container.Rarity.TextColor3 = Color3.new(
                            1,
                            0.764706,
                            0.207843
                        )
                    end

                    local ViewportFrame_4 = Instance.new("ViewportFrame")
                    ViewportFrame_4.Size = UDim2.new(1, 0, 1, 0)
                    ViewportFrame_4.BackgroundTransparency = 0
                    ViewportFrame_4.Ambient = Color3.new(1, 1, 1)
                    ViewportFrame_4.LightColor = Color3.new(1, 1, 1)

                    if v3012 == 18 then
                        v3021.Preview.Frame.ImageLabel.Image = v3019.TemplateID or "rbxassetid://11785402571"
                        v3021.Parent = Skins.Contents.Entries
                    else
                        v3021.Preview.Frame.ImageLabel.Image = v3019.TemplateID or "rbxassetid://11785402571"
                        v3021.Parent = Skins.Contents.Entries
                    end

                    v3021.SkinInfo.Container.SkinName.Text = v3020
                    v3021.Parent = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Entries.Container.Contents
                    table.insert(t_689, v3021)

                    if index_38 == 18 then
                        v3010 = v3021
                    end
                end

                local CrateOpening_2 = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening
                CrateOpening_2.Visible = true
                v3012 = 0
                local v3023 = false
                local v3024 = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Skip.Activated:Connect(
                    function() -- line: 8444
                        -- upvalues:
                        --  [1] v3023 (ref)

                        v3023 = true
                    end
                )
                local v3025 = TweenService
                local Contents_4 = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Entries.Container.Contents
                v3020 = TweenInfo.new(3, Enum.EasingStyle.Quad)
                local t_691 = {
                    Position = UDim2.new(
                        0,
                        -MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Entries.Container.Contents.AbsoluteSize.X * 0.51 + v3010.AbsoluteSize.X * 0.5,
                        0,
                        0
                    )
                }
                local v3026 = v3025:Create(Contents_4, v3020, t_691)
                v3026:Play()

                while true do
                    if not (v3012 < 3) then
                        break
                    end

                    local All = t_1.All

                    if v3023 ~= false or All then
                        break
                    end

                    local task_wait_3 = task.wait()
                    v3012 += task_wait_3
                end

                v3024:Disconnect()

                if v3023 or t_1.All then
                    v3026:Cancel()
                else
                    t_1.Wait(0.6)
                end

                if v3011.PlaybackState == Enum.PlaybackState.Playing then
                    v3011:Cancel()
                end

                TweenService:Create(
                    v3008,
                    TweenInfo.new(0.4, Enum.EasingStyle.Linear),
                    { Volume = 0 }
                ):Play()
                local v3033 = TweenService:Create(
                    MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Entries,
                    TweenInfo.new(0.4, Enum.EasingStyle.Linear),
                    { Size = UDim2.new(1, 0, 0, 0) }
                )
                v3012 = TweenService:Create(
                    MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Crate,
                    TweenInfo.new(0.4, Enum.EasingStyle.Linear),
                    { Size = UDim2.new(1, 0, 0.822, 0) }
                )
                v3033:Play()
                v3012:Play()
                t_1.Wait(0.4)
                v3008:Destroy()
                pcall(function() -- line: 8476
                    -- upvalues:
                    --  [1] TweenService (ref)
                    --  [2] Camera_3 (copy)
                    --  [3] v3007 (copy)

                    TweenService:Create(
                        Camera_3,
                        TweenInfo.new(0.75, Enum.EasingStyle.Bounce),
                        {
                            FieldOfView = 70,
                            CFrame = CFrame.new(
                                v3007.HumanoidRootPart.Position + v3007.HumanoidRootPart.CFrame.LookVector * 8 + v3007.HumanoidRootPart.CFrame.UpVector * 8,
                                v3007.HumanoidRootPart.Position
                            )
                        }
                    ):Play()
                end)
                animationTrack_10:Stop()
                animationTrack_10:Destroy()
                animationTrack_11:Play()
                t_1.Wait(0.5)
                v3010 = StompModule.SHOWCASE:Clone()
                v3010.Parent = WorldModel_1
                v3024 = v3010:IsA("Model") and v3010.PrimaryPart or v3010

                for _, val_144 in next, v3024:GetDescendants() do
                    if val_144:IsA("Decal") then
                        local v3041 = v3013[arg469] or {}
                        val_144.Texture = v3041.TemplateID or "rbxassetid://11785402571"
                    end
                end

                local Size = v3024.Size
                v3024.Size = Vector3.new(0, 0, 0)
                local HumanoidRootPart_3 = v3007.HumanoidRootPart.CFrame
                v3024.CFrame = HumanoidRootPart_3
                t_1.Wait(0.5)
                TweenService:Create(
                    v3024,
                    TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                    { CFrame = v3024.CFrame + Vector3.new(0, 4, 0), Size = Size }
                ):Play()
                script.OpenSound:Play()
                t_1.Wait(0.5)
                animationTrack_11:AdjustSpeed(0)
                t_1.Wait(0.3)
                local tweenInfo_46 = TweenInfo.new(0.2, Enum.EasingStyle.Linear)
                TweenService:Create(
                    Camera_3,
                    tweenInfo_46,
                    {
                        CFrame = CFrame.new(
                            (v3024.CFrame * CFrame.new(0, 0, -Size.magnitude)).p,
                            v3024.Position
                        )
                    }
                ):Play()
                local ATitle_5 = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.ATitle
                ATitle_5.Text = "You unboxed " .. arg469
                local Skip_1 = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Skip
                Skip_1.Text = "CLOSE"
                TweenService:Create(
                    MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Unboxed.SkinEntryTemplate,
                    TweenInfo.new(0.5),
                    { Size = UDim2.new(0.274, 0, 0.725, 0) }
                ):Play()
                local v3053 = pairs

                for _, val_145 in v3053(v3007:GetChildren()) do
                    if val_145:IsA("BasePart") and val_145.Name ~= "HumanoidRootPart" then
                        TweenService:Create(
                            val_145,
                            TweenInfo.new(0.4, Enum.EasingStyle.Linear),
                            { Transparency = 1 }
                        ):Play()
                    end
                end

                t_1.Wait(0.2)
                local v3056 = false
                local ActivatedConnection_2 = MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Skip.Activated:Connect(
                    function() -- line: 8521
                        -- upvalues:
                        --  [1] v3056 (ref)

                        v3056 = true
                    end
                )

                while v3056 == false do
                    if t_1.All then
                        break
                    end

                    v3024.CFrame = v3024.CFrame * CFrame.fromAxisAngle(
                        Vector3.new(0, 1, 0),
                        0.017453292519943295
                    )
                    task.wait()
                end

                ActivatedConnection_2:Disconnect()
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Visible = false

                for index_39 = 1, #t_689 do
                    t_689[index_39]:Destroy()
                end

                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Unboxed.SkinEntryTemplate.Visible = false
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Skip.Text = "SKIP"
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.ATitle.Text = "Unboxing Crate Skins"
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.ATitle.TextColor3 = Color3.new(
                    1,
                    1,
                    1
                )
                v3033:Cancel()
                v3012:Cancel()
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Entries.Size = UDim2.new(
                    1,
                    0,
                    0.474,
                    0
                )
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Crate.Size = UDim2.new(
                    1,
                    0,
                    0.348,
                    0
                )
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Entries.Visible = true
                MainScreenGui.WeaponSkinsGUI.Body.CrateOpening.Entries.Container.Contents.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
                MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Visible = true

                if arg471 then
                    MainScreenGui.WeaponSkinsGUI.Visible = false
                end
            end
        end

        function CrateOpening(arg472, arg473, arg474, arg475) -- line: 8550
            -- upvalues:
            --  [1] t_1 (ref)
            --  [2] MainScreenGui (ref)
            --  [3] v5 (ref)
            --  [4] WeaponSkinsGUI (ref)
            --  [5] OpenCrate (copy)
            --  [6] CrateOpening (ref)

            if t_1.All then
                return
            end

            if MainScreenGui.WeaponSkinsGUI.Visible == false then
                UpdateSkinUnlock()
                UpdateStompUnlock()
                UpdateFinisherUnlock()
            end

            if v5 then
                v5 = false
                local SearchHolder = WeaponSkinsGUI.Body.SearchHolder
                local Visible = SearchHolder.Visible
                SearchHolder.Visible = false
                OpenCrate(arg472, arg473, arg474, arg475)
                SearchHolder.Visible = Visible
                v5 = true

                return
            end

            while true do
                task.wait()

                if v5 then
                    break
                end

                continue
            end

            CrateOpening(arg472, arg473, arg474, arg475)
        end

        CrateOpening_1.Skip.SkipAll.Activated:Connect(function() -- line: 8578
            -- upvalues:
            --  [1] t_1 (ref)

            if t_1.Pending > 0 then
                t_1.All = true
            end
        end)
        SkinView.Header.Stomp.Activated:Connect(function() -- line: 8584
            -- upvalues:
            --  [1] MainEvent (ref)

            MainEvent:FireServer(
                "PurchaseSkinCrate",
                if _G.CurrentCategory ~= "Finishers" then "Stomp1C" else "Finisher1C"
            )
        end)
        SkinView.Header.Stomp10x.Activated:Connect(function() -- line: 8588
            -- upvalues:
            --  [1] MainEvent (ref)

            MainEvent:FireServer(
                "PurchaseSkinCrate",
                if _G.CurrentCategory ~= "Finishers" then "Stomp10C" else "Finisher10C"
            )
        end)
        SkinView.Header.Unlock.Activated:Connect(function() -- line: 8592
            -- upvalues:
            --  [1] v2790 (ref)
            --  [2] v2791 (ref)
            --  [3] v215_1 (copy)

            if v2790 then
                v2791 = false
                v215_1()
            end
        end)
        SkinView.Header.Unlock10x.Activated:Connect(function() -- line: 8598
            -- upvalues:
            --  [1] v2790 (ref)
            --  [2] v2791 (ref)
            --  [3] v215_1 (copy)

            if v2790 then
                v2791 = false
                v215_1()
            end
        end)
        local v3067 = false
        SkinView.Header.ShowAll.Frame.SwitchFrame.Switch.BackgroundColor3 = Color3.new(0, 1, 0)
        SkinView.Header.ShowAll.Frame.SwitchFrame.Switch.Position = UDim2.new(0.5, 0, 0, 0)
        SkinView.Header.ShowAll.Frame.SwitchFrame.TextButton.Activated:Connect(function() -- line: 8607
            -- upvalues:
            --  [1] v3067 (ref)
            --  [2] v2778 (ref)
            --  [3] SkinView (ref)
            --  [4] DataFolder (ref)
            --  [5] HttpService (ref)
            --  [6] t_646 (copy)

            if v3067 == false then
                v3067 = true
                v2778 = not v2778

                if v2778 then
                    SkinView.Header.ShowAll.Frame.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    SkinView.Header.ShowAll.Frame.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )
                else
                    SkinView.Header.ShowAll.Frame.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    SkinView.Header.ShowAll.Frame.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                end

                local SavedStomps_2 = DataFolder.Information:FindFirstChild("SavedStomps")

                if SavedStomps_2 then
                    pcall(function() -- line: 8620
                        -- upvalues:
                        --  [1] HttpService (ref)
                        --  [2] SavedStomps_2 (copy)
                        --  [3] t_646 (ref)
                        --  [4] v2778 (ref)

                        local t_698 = {}

                        for _, val_146 in pairs((HttpService:JSONDecode(SavedStomps_2.Value))) do
                            t_698[val_146] = true
                        end

                        for _, val_147 in pairs(t_646.Stomps) do
                            local v3068 = t_698[val_147.Name] == true
                            val_147.Visible = v2778 or v3068
                            val_147.Preview.LockImageLabel.Visible = not v3068
                        end
                    end)
                end

                v3067 = false
            end
        end)
        v3067 = false
        SkinView.Header.CloseButton.Activated:connect(function() -- line: 8640
            -- upvalues:
            --  [1] skinsDebounceActi (ref)

            skinsDebounceActi()
        end)
        SkinView.Code.Submit.Activated:Connect(function() -- line: 8643
            -- upvalues:
            --  [1] MainEvent (ref)
            --  [2] SkinView (ref)

            MainEvent:FireServer("EnterPromoCode", SkinView.Code.Entry.Input.Text)
        end)
    end
end

Crew.BottomLeft.Skins.Activated:Connect(function() -- line: 8649
    -- upvalues:
    --  [1] v3 (ref)

    v3()
end)
MainScreenGui:FindFirstChild("ChargeButton")
do
    local v3069 = false
    MainScreenGui.ChargeButton.MouseButton1Click:connect(function() -- line: 8655
        -- upvalues:
        --  [1] v3069 (ref)
        --  [2] MainEvent (copy)

        if v3069 == false then
            v3069 = true
            MainEvent:FireServer("ChargeButton")
            wait(0.5)
            v3069 = false
        end
    end)
    MainScreenGui:FindFirstChild("ShootButton")
    MainScreenGui.ShootButton.MouseButton1Click:connect(function() -- line: 8665
        -- upvalues:
        --  [1] v3069 (ref)
        --  [2] MainEvent (copy)

        if v3069 == false then
            v3069 = true
            MainEvent:FireServer("ShootButton")
            wait()
            v3069 = false
        end
    end)
end
v2781 = false
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, v2781)
local v3070 = false
local CloneExample = MainScreenGui.LeaderboardNew.PlayerScroll.CloneExample
local t_699 = {}
CloneExample.Visible = false
local PlayerInfo = MainScreenGui.LeaderboardNew.PlayerInfo
v2781 = nil
local AimViewer = PlayerInfo.AimViewer
local v3071 = _G.AimViewed
do
    local v3072 = _G

    if not v3071 then
        v3071 = {}
    end

    v3072.AimViewed = v3071
end
local AimViewed = _G.AimViewed

function v3071() --[[ UpdateAimViewerButton ]] -- line: 8685
    -- upvalues:
    --  [1] v2781 (ref)
    --  [2] AimViewer (copy)
    --  [3] LocalPlayer (copy)
    --  [4] PlayerInfo (copy)
    --  [5] AimViewed (copy)

    local v3073 = v2781
    local v3074 = AimViewer
    local v3075 = if v3073 == nil then false else v3073 ~= LocalPlayer
    v3074.Visible = v3075
    local v3076 = PlayerInfo
    v3075 = UDim2.new
    local v3077 = if not AimViewer.Visible then 41 else 61
    v3076.Size = v3075(0, 150, 0, v3077)
    local TextLabel_1 = AimViewer.TextLabel
    v3075 = if not v3073 then "Show Aimviewer" else if not AimViewed[v3073.UserId] then "Show Aimviewer" else "Hide Aimviewer"
    TextLabel_1.Text = v3075
end

do
    local function SendAimViewed() -- line: 8692
        -- upvalues:
        --  [1] AimViewed (copy)
        --  [2] ReplicatedStorage (copy)

        local t_700 = {}

        for key_157, _ in pairs(AimViewed) do
            table.insert(t_700, key_157)
        end

        ReplicatedStorage.CryingDragon:FireServer(#t_700 > 0, t_700)
    end

    AimViewer.MouseButton1Click:Connect(function() -- line: 8700
        -- upvalues:
        --  [1] v2781 (ref)
        --  [2] LocalPlayer (copy)
        --  [3] Players (copy)
        --  [4] AimViewed (copy)
        --  [5] SendAimViewed (copy)
        --  [6] AimViewer (copy)
        --  [7] PlayerInfo (copy)

        local v3079 = v2781

        if not v3079 or v3079 == LocalPlayer or v3079.Parent ~= Players then
            return
        end

        AimViewed[v3079.UserId] = not AimViewed[v3079.UserId] or nil
        SendAimViewed()
        local v3080 = v2781
        local v3081 = AimViewer
        local v3082 = if v3080 == nil then false else v3080 ~= LocalPlayer
        v3081.Visible = v3082
        local v3083 = PlayerInfo
        v3082 = UDim2.new
        local v3084 = if not AimViewer.Visible then 41 else 61
        v3083.Size = v3082(0, 150, 0, v3084)
        local TextLabel_2 = AimViewer.TextLabel
        v3082 = if not v3080 then "Show Aimviewer" else if not AimViewed[v3080.UserId] then "Show Aimviewer" else "Hide Aimviewer"
        TextLabel_2.Text = v3082
    end)
    Players.PlayerRemoving:Connect(function(arg476) -- line: 8708
        -- upvalues:
        --  [1] AimViewed (copy)
        --  [2] SendAimViewed (copy)

        if AimViewed[arg476.UserId] then
            AimViewed[arg476.UserId] = nil
            SendAimViewed()
        end
    end)
end

local _ = function(arg477) --[[ ShowPlayerInfo ]] -- line: 8715
    -- upvalues:
    --  [1] v2781 (ref)
    --  [2] PlayerInfo (copy)
    --  [3] AimViewer (copy)
    --  [4] LocalPlayer (copy)
    --  [5] AimViewed (copy)

    if v2781 == arg477 and PlayerInfo.Visible then
        PlayerInfo.Visible = false
        v2781 = nil

        return
    end

    v2781 = arg477
    PlayerInfo:SetAttribute("TargetUserId", arg477.UserId)
    PlayerInfo.Header.Username.Text = arg477.DisplayName .. " (@" .. arg477.Name .. ")"
    local v3085 = v2781
    local v3086 = false
    local v3087 = AimViewer

    if v3085 ~= nil then
        v3086 = v3085 ~= LocalPlayer
    end

    v3087.Visible = v3086
    local v3088 = PlayerInfo
    v3086 = UDim2.new
    local v3089 = if not AimViewer.Visible then 41 else 61
    v3088.Size = v3086(0, 150, 0, v3089)
    local TextLabel_3 = AimViewer.TextLabel
    v3086 = if not v3085 then "Show Aimviewer" else if not AimViewed[v3085.UserId] then "Show Aimviewer" else "Hide Aimviewer"
    TextLabel_3.Text = v3086
    PlayerInfo.Visible = true
end

if PlayerInfo.Visible then
    local attribute = PlayerInfo:GetAttribute("TargetUserId")
    local v3091 = attribute

    if v3091 then
        v3091 = Players:GetPlayerByUserId(attribute)
    end

    v2781 = v3091

    if v2781 then
        v3071()
    else
        PlayerInfo.Visible = false
    end
end

local v3093 = false

local function UpdateLeaderboard() -- line: 8739
    -- upvalues:
    --  [1] v3070 (ref)
    --  [2] v3093 (ref)
    --  [3] t_699 (copy)
    --  [4] v2781 (ref)
    --  [5] Players (copy)
    --  [6] PlayerInfo (copy)
    --  [7] MainScreenGui (copy)
    --  [8] CloneExample (copy)
    --  [9] MainModule_m (copy)
    --  [10] AimViewer (copy)
    --  [11] LocalPlayer (copy)
    --  [12] AimViewed (copy)
    --  [13] UpdateLeaderboard (copy)

    if v3070 then
        v3093 = true

        return
    end

    if v3070 == false then
        v3070 = true
        local v3097 = pairs
        local v3098 = t_699

        for _, val_149 in v3097(v3098) do
            pcall(function() -- line: 8747
                -- upvalues:
                --  [1] val_149 (copy)

                val_149:disconnect()
            end)
        end

        table.clear(t_699)
        local v3100 = v2781

        if v3100 and v2781.Parent ~= Players then
            PlayerInfo.Visible = false
            v2781 = nil
        end

        local v3106 = pairs
        local PlayerScroll = MainScreenGui.LeaderboardNew.PlayerScroll

        for _, val_150 in v3106(PlayerScroll:GetChildren()) do
            if val_150.Name ~= "CloneExample" and val_150.Name ~= "UIListLayout" then
                val_150:Destroy()
            end
        end

        local t_701 = {}
        local v3108 = pairs

        for _, val_151 in v3108((Players:GetChildren())) do
            table.insert(t_701, val_151)
        end

        pcall(function() -- line: 8765
            -- upvalues:
            --  [1] t_701 (copy)

            table.sort(t_701, function(arg478, arg479) -- line: 8766
                return arg479.leaderstats.Wanted.Value < arg478.leaderstats.Wanted.Value
            end)
        end)
        local v3110 = 0

        for _, val_152 in pairs(t_701) do
            pcall(function() -- line: 8772
                -- upvalues:
                --  [1] CloneExample (ref)
                --  [2] val_152 (copy)
                --  [3] v3110 (ref)
                --  [4] MainModule_m (ref)
                --  [5] v2781 (ref)
                --  [6] PlayerInfo (ref)
                --  [7] AimViewer (ref)
                --  [8] LocalPlayer (ref)
                --  [9] AimViewed (ref)
                --  [10] MainScreenGui (ref)
                --  [11] t_699 (ref)

                local v3111 = CloneExample:Clone()
                v3111.Name = val_152.Name
                v3111.LayoutOrder = v3110
                v3111.PlayerName.Text = val_152.Name
                v3111.PlayerWanted.Text = MainModule_m.AddComma(val_152.leaderstats.Wanted.Value)
                v3111.StarPlayer.Visible = if val_152:GetRankInGroup(33024413) ~= 101 then false else true
                local v3113 = MainModule_m.GroupImage(val_152)
                local Check = v3111.Check
                local v3114 = v3113 or v3111.Check.Image
                Check.Image = v3114
                local Check_1 = v3111.Check
                v3114 = v3113 ~= nil
                Check_1.Visible = v3114
                v3111.ClickButton.MouseButton1Click:Connect(function() -- line: 8782
                    -- upvalues:
                    --  [1] val_152 (ref)
                    --  [2] v2781 (ref)
                    --  [3] PlayerInfo (ref)
                    --  [4] AimViewer (ref)
                    --  [5] LocalPlayer (ref)
                    --  [6] AimViewed (ref)

                    local v3115 = val_152

                    if v2781 == v3115 and PlayerInfo.Visible then
                        PlayerInfo.Visible = false
                        v2781 = nil

                        return
                    end

                    v2781 = v3115
                    PlayerInfo:SetAttribute("TargetUserId", v3115.UserId)
                    PlayerInfo.Header.Username.Text = v3115.DisplayName .. " (@" .. v3115.Name .. ")"
                    local v3116 = v2781
                    local v3117 = false
                    local v3118 = AimViewer

                    if v3116 ~= nil then
                        v3117 = v3116 ~= LocalPlayer
                    end

                    v3118.Visible = v3117
                    local v3119 = PlayerInfo
                    v3117 = UDim2.new
                    local v3120 = if not AimViewer.Visible then 41 else 61
                    v3119.Size = v3117(0, 150, 0, v3120)
                    local TextLabel_4 = AimViewer.TextLabel
                    v3117 = if not v3116 then "Show Aimviewer" else if not AimViewed[v3116.UserId] then "Show Aimviewer" else "Hide Aimviewer"
                    TextLabel_4.Text = v3117
                    PlayerInfo.Visible = true
                end)
                v3111.Visible = true
                v3111.Parent = MainScreenGui.LeaderboardNew.PlayerScroll
                local v3121 = t_699
                local v3122 = val_152.leaderstats.Wanted.Changed:connect(function() -- line: 8787
                    -- upvalues:
                    --  [1] v3111 (copy)
                    --  [2] MainModule_m (ref)
                    --  [3] val_152 (ref)

                    v3111.PlayerWanted.Text = MainModule_m.AddComma(
                        val_152.leaderstats.Wanted.Value
                    )
                end)
                table.insert(v3121, v3122)
                v3110 += 1
            end)
        end

        v3070 = false

        if v3093 then
            v3093 = false
            task.defer(UpdateLeaderboard)
        end
    end
end

do
    local function UpdateLeaderboardWhenReady(arg480) -- line: 8801
        -- upvalues:
        --  [1] Players (copy)
        --  [2] UpdateLeaderboard (copy)

        task.spawn(function() -- line: 8802
            -- upvalues:
            --  [1] arg480 (copy)
            --  [2] Players (ref)
            --  [3] UpdateLeaderboard (ref)

            local Leaderstats = arg480:WaitForChild("leaderstats", 30)

            if Leaderstats and Leaderstats:WaitForChild("Wanted", 30) and arg480.Parent == Players then
                UpdateLeaderboard()
            end
        end)
    end

    Players.PlayerAdded:Connect(UpdateLeaderboardWhenReady)
    local v3124 = ipairs

    for _, val_153 in v3124(Players:GetPlayers()) do
        local Leaderstats_2 = val_153:FindFirstChild("leaderstats")
        local Leaderstats_1 = val_153.leaderstats:FindFirstChild("Wanted")

        if not Leaderstats_2 or not Leaderstats_1 then
            UpdateLeaderboardWhenReady(val_153)
        end
    end
end
do
    local Emojis = MainScreenGui:FindFirstChild("Crew").Shop.Frame.Emojis
    local t_702 = {
        "\240\159\145\188",
        "\240\159\148\165",
        "\226\154\161",
        "\240\159\146\142",
        "\240\159\141\128",
        "\240\159\146\128",
        "\226\173\144\240\159\146\184",
        "\226\173\144\240\159\148\165",
        "\240\159\140\159",
        "\240\159\169\184",
        "\240\159\145\187",
        "\240\159\143\150\239\184\143\226\152\130\239\184\143",
        "\240\159\148\148",
        "\240\159\140\183",
        "\240\159\142\131",
        "\240\159\144\135"
    }
    local ScrollingFrame = Emojis.Gamepasses.ScrollingFrame

    function Emojis() --[[ AddEmojisToTextLabels ]] -- line: 8827
        -- upvalues:
        --  [1] t_702 (copy)
        --  [2] ScrollingFrame (copy)
        --  [3] LocalPlayer (copy)

        local v3142 = #t_702
        v3142 = 0

        for _, child_7 in ipairs(ScrollingFrame:GetChildren()) do
            local TextLabel_5 = child_7:FindFirstChildOfClass("TextLabel")

            if TextLabel_5 then
                v3142 += 1
                local v3144 = t_702[v3142]

                if v3144 then
                    TextLabel_5.Text = "[" .. v3144 .. "]" .. (LocalPlayer.DisplayName or "Guest")
                end
            end
        end
    end

    Emojis()
end
task.defer(UpdateLeaderboard)
do
    local VIPCMDS = MainScreenGui.VIPCMDS.VIPFRAME
    ReplicatedStorage.Networking.Events.RemoteEvent.OnClientEvent:Connect(function(_, _, _, _) -- line: 8849
    end)
    Crew.BottomLeft.VIP.MouseButton1Click:Connect(function() -- line: 8852
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.VIPCMDS.Visible = not MainScreenGui.VIPCMDS.Visible
        PlayersTab_01()
    end)

    function PlayersTab_01() -- line: 8857
        -- upvalues:
        --  [1] VIPCMDS (copy)
        --  [2] Players (copy)

        for _, child_8 in pairs(VIPCMDS.Players.PlayerList:GetChildren()) do
            if child_8.Name ~= "UIGridLayout" and child_8.Name ~= "Playertemplate" then
                child_8:Destroy()
            end
        end

        for _, val_154 in pairs(Players:GetPlayers()) do
            local v3148 = VIPCMDS.Players.PlayerList.Playertemplate:Clone()
            v3148.Parent = VIPCMDS.Players.PlayerList
            v3148.Name = val_154.Name
            local Playername = v3148.Playername
            local Name_6 = val_154.Name
            local v3149 = val_154.Character and val_154.Character.Humanoid.DisplayName or "Loading..."
            Playername.Text = Name_6 .. "  @" .. v3149
            v3148.Visible = true
            v3148.MouseButton1Click:Connect(function() -- line: 8871
                -- upvalues:
                --  [1] val_154 (copy)
                --  [2] VIPCMDS (ref)

                if selectedplayer == val_154.Name then
                    selectedplayer = nil
                    VIPCMDS.Title["selected player"].Text = "SELECTED PLAYER = NONE"

                    return
                end

                selectedplayer = val_154.Name
                VIPCMDS.Title["selected player"].Text = "SELECTED PLAYER = @" .. val_154.Name
            end)
        end
    end

    local v3151 = pairs

    for _, val_155 in v3151(VIPCMDS.MainTab.List:GetChildren()) do
        if val_155:IsA("TextButton") then
            val_155.MouseButton1Click:Connect(function() -- line: 8885
                -- upvalues:
                --  [1] ReplicatedStorage (copy)
                --  [2] val_155 (copy)

                ReplicatedStorage.Networking.Events.RemoteEvent:FireServer(
                    val_155.Name,
                    selectedplayer
                )
            end)
        end
    end
end
Players.PlayerAdded:Connect(function(player: Player) -- line: 8891
    player:WaitForChild("DataFolder", 20)
    PlayersTab_01()
end)
Players.PlayerRemoving:Connect(function(arg486) -- line: 8896
    -- upvalues:
    --  [1] UpdateLeaderboard (copy)

    arg486:FindFirstChild("DataFolder")
    UpdateLeaderboard()
    PlayersTab_01()
end)
local GroupService = game:GetService("GroupService")
local CrewFrame = Crew:WaitForChild("CrewFrame")
Crew.BottomLeft:WaitForChild("Crew")
local Crewlogo = CrewFrame:WaitForChild("crewlogo")
local Crewtext = CrewFrame:WaitForChild("crewtext")
local FogColor = CrewFrame:WaitForChild("FogColor")
local ApplyPulseAnimation = CrewFrame:WaitForChild("ApplyPulseAnimation")
local CrewOwnerApplyTextColor = CrewFrame:WaitForChild("crewOwnerApplyTextColor")
FogColor.Visible = false
CrewOwnerApplyTextColor.Visible = false
ApplyPulseAnimation.Visible = false
local t_703 = {
    logoEnabled = false,
    textEnabled = false,
    pulseEnabled = false,
    isOwner = false,
    groupName = "",
    groupId = nil,
    color = nil
}
CrewFrame = Color3.fromRGB(255, 255, 255)
t_703.color = CrewFrame

local _ = function() --[[ RefreshUI ]] -- line: 8927
    -- upvalues:
    --  [1] Crewlogo (copy)
    --  [2] t_703 (copy)
    --  [3] Crewtext (copy)
    --  [4] ApplyPulseAnimation (copy)
    --  [5] CrewOwnerApplyTextColor (copy)
    --  [6] FogColor (copy)

    local v3169 = Crewlogo
    v3169.Text = if not t_703.logoEnabled then "OFF" else "ON"
    local v3171 = Crewtext
    v3171.Text = if not t_703.textEnabled then "OFF" else "ON"
    local v3172 = ApplyPulseAnimation
    v3172.Text = if not t_703.pulseEnabled then "OFF" else "ON"
    CrewOwnerApplyTextColor.Visible = t_703.isOwner
    FogColor.Visible = t_703.isOwner
    ApplyPulseAnimation.Visible = t_703.isOwner
end

CrewFrame = FogColor:WaitForChild("FogColorWheel")
local ColorDisplay = CrewFrame:WaitForChild("ColorDisplay")
do
    local function BindWheel(arg487, arg488, arg489) -- line: 8939
        -- upvalues:
        --  [1] UserInputService (copy)
        --  [2] RunService (copy)
        --  [3] LocalPlayer (copy)

        local RenderSteppedConnection_1 = nil
        local v3178 = nil
        arg487.MouseButton1Down:Connect(function() -- line: 8944
            -- upvalues:
            --  [1] RenderSteppedConnection_1 (ref)
            --  [2] v3178 (ref)
            --  [3] UserInputService (ref)
            --  [4] RunService (ref)
            --  [5] LocalPlayer (ref)
            --  [6] arg487 (copy)
            --  [7] arg489 (copy)
            --  [8] arg488 (copy)

            if RenderSteppedConnection_1 then
                RenderSteppedConnection_1:Disconnect()
            end

            if v3178 then
                v3178:Disconnect()
            end

            local v3179 = nil
            local InputEndedConnection = nil
            InputEndedConnection = UserInputService.InputEnded:Connect(function(input: InputObject) -- line: 8948
                -- upvalues:
                --  [1] v3179 (ref)
                --  [2] InputEndedConnection (ref)

                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if v3179 then
                        v3179:Disconnect()
                    end

                    if InputEndedConnection then
                        InputEndedConnection:Disconnect()
                    end
                end
            end)
            RenderSteppedConnection_1 = RunService.RenderStepped:Connect(function() -- line: 8954
                -- upvalues:
                --  [1] LocalPlayer (ref)
                --  [2] arg487 (ref)
                --  [3] arg489 (ref)
                --  [4] arg488 (ref)

                local v3182 = Vector2.new(LocalPlayer:GetMouse().X, LocalPlayer:GetMouse().Y) - arg487.AbsolutePosition - arg487.AbsoluteSize / 2
                local minimum_8 = math.min(v3182.Magnitude, arg487.AbsoluteSize.X / 2)
                local v3183 = v3182.Magnitude > 0 and v3182.Unit * minimum_8 or Vector2.zero
                arg487.Picker.Position = UDim2.new(0.5, v3183.X, 0.5, v3183.Y)
                local clampedValue_46 = math.clamp(minimum_8 * 2 / arg487.AbsoluteSize.X, 0, 1)
                arg489(
                    Color3.fromHSV(
                        (3.141592653589793 + math.atan2(-v3183.Y, v3183.X)) / 6.283185307179586,
                        clampedValue_46,
                        1
                    ),
                    arg488
                )
            end)
            v3178 = InputEndedConnection
        end)
    end

    local v3185 = BindWheel
    v3185(CrewFrame, ColorDisplay, function(arg491, arg492) -- line: 8971
        -- upvalues:
        --  [1] t_703 (copy)

        t_703.color = arg491
        arg492.BackgroundColor3 = arg491
    end)
end
Crewlogo.MouseButton1Click:Connect(function() -- line: 8976
    -- upvalues:
    --  [1] t_703 (copy)
    --  [2] MainEvent (copy)

    if not t_703.groupId then
        return
    end

    MainEvent:FireServer("GetCrewMemberCount", t_703.groupId, "ToggleLogo")
end)
Crewtext.MouseButton1Click:Connect(function() -- line: 8981
    -- upvalues:
    --  [1] t_703 (copy)
    --  [2] MainEvent (copy)

    if not t_703.groupId then
        return
    end

    MainEvent:FireServer("GetCrewMemberCount", t_703.groupId, "ToggleText")
end)
CrewOwnerApplyTextColor.MouseButton1Click:Connect(function() -- line: 8986
    -- upvalues:
    --  [1] t_703 (copy)
    --  [2] MainEvent (copy)

    if not t_703.isOwner or not t_703.groupId then
        return
    end

    MainEvent:FireServer("SetCrewColor", t_703.groupId, t_703.color)
end)
ApplyPulseAnimation.MouseButton1Click:Connect(function() -- line: 8991
    -- upvalues:
    --  [1] t_703 (copy)
    --  [2] ApplyPulseAnimation (copy)
    --  [3] MainEvent (copy)

    if not t_703.isOwner or not t_703.groupId then
        return
    end

    t_703.pulseEnabled = not t_703.pulseEnabled
    local v3192 = ApplyPulseAnimation
    v3192.Text = if not t_703.pulseEnabled then "OFF" else "ON"
    MainEvent:FireServer("TogglePulse", t_703.groupId, t_703.pulseEnabled)
end)
do
    local TopCrews = Crew:WaitForChild("TopCrews")
    local ScrollingFrame_3 = TopCrews:WaitForChild("Container").ScrollingFrame
    local GroupTemplate = ScrollingFrame_3.GroupTemplate
    GroupTemplate.Visible = false
    CrewFrame = GroupTemplate.Stuff
    _ = CrewFrame.JoinButton
    _ = CrewFrame.GroupIcon
    _ = CrewFrame.StompCount
    _ = CrewFrame.Rank
    local TopCrewsPlayers = Crew:WaitForChild("TopCrewsPlayers")
    local ScrollingFrame_4 = TopCrewsPlayers:WaitForChild("Container").ScrollingFrame
    local GroupTemplate_1 = ScrollingFrame_4.GroupTemplate
    GroupTemplate_1.Visible = false
    CrewFrame = TopCrewsPlayers:WaitForChild("CLOSE")
    local str_4 = nil

    local function PopulateTopCrews(arg493) -- line: 9015
        -- upvalues:
        --  [1] ScrollingFrame_3 (copy)
        --  [2] GroupTemplate (copy)
        --  [3] MainModule_m (copy)
        --  [4] GroupService (copy)
        --  [5] LocalPlayer (copy)
        --  [6] t_703 (copy)
        --  [7] MainEvent (copy)
        --  [8] Crew (copy)
        --  [9] UpdateLeaderboard (copy)
        --  [10] TopCrews (copy)
        --  [11] str_4 (ref)
        --  [12] TopCrewsPlayers (copy)

        for _, child_9 in ipairs(ScrollingFrame_3:GetChildren()) do
            if child_9.Name ~= "UIListLayout" and child_9.Name ~= "GroupTemplate" then
                child_9:Destroy()
            end
        end

        for _, val_156 in ipairs(arg493) do
            local num = tonumber(val_156.groupId)
            local v3212 = GroupTemplate:Clone()
            v3212.Name = "Top_" .. val_156.groupId
            v3212.Visible = false
            v3212.Stuff.StompCount.Text = "Stomps: " .. MainModule_m.AddComma(val_156.stomps)
            v3212.Stuff.Rank.Text = "#" .. val_156.rank
            v3212.Parent = ScrollingFrame_3
            task.spawn(function() -- line: 9032
                -- upvalues:
                --  [1] GroupService (ref)
                --  [2] num (copy)
                --  [3] v3212 (copy)

                local Success_5, Result_4 = pcall(GroupService.GetGroupInfoAsync, GroupService, num)

                if Success_5 and Result_4 then
                    v3212.Stuff.GroupIcon.Image = Result_4.EmblemUrl
                    v3212.Stuff.GroupName.Text = Result_4.Name
                else
                    v3212.Stuff.GroupName.Text = "Unknown Group"
                end

                if v3212.Parent then
                    v3212.Visible = true
                end
            end)
            v3212.Stuff.JoinButton.MouseButton1Click:Connect(function() -- line: 9045
                -- upvalues:
                --  [1] MainModule_m (ref)
                --  [2] LocalPlayer (ref)
                --  [3] num (copy)
                --  [4] t_703 (ref)
                --  [5] MainEvent (ref)
                --  [6] val_156 (copy)
                --  [7] Crew (ref)
                --  [8] UpdateLeaderboard (ref)
                --  [9] TopCrews (ref)

                if MainModule_m.CheckInCrew(LocalPlayer) then
                    return
                end

                local Success_6, Result_5 = pcall(LocalPlayer.IsInGroup, LocalPlayer, num)

                if not Success_6 or not Result_5 then
                    game:GetService("StarterGui"):SetCore(
                        "SendNotification",
                        {
                            Title = "Error",
                            Text = "The owner of the crew must allow you in the group in order to join this crew.",
                            Duration = 4
                        }
                    )

                    return
                end

                t_703.groupName = ""
                t_703.groupId = num
                MainEvent:FireServer("JoinCrew", (tostring(val_156.groupId)))
                Crew.JoinFrame.Visible = false
                task.wait(1)
                UpdateLeaderboard()
                Crew.CrewFrame.Visible = true
                TopCrews.Visible = true
                local v3214 = MainModule_m.GroupImage(LocalPlayer)

                if v3214 then
                    Crew.CrewFrame.ImageLabel.Image = v3214
                end
            end)
            v3212.Stuff.TopPlayers.MouseButton1Click:Connect(function() -- line: 9070
                -- upvalues:
                --  [1] str_4 (ref)
                --  [2] val_156 (copy)
                --  [3] TopCrewsPlayers (ref)
                --  [4] v3212 (copy)
                --  [5] MainEvent (ref)
                --  [6] num (copy)
                --  [7] TopCrews (ref)

                str_4 = tostring(val_156.groupId)
                TopCrewsPlayers.Title.Text = "Top Players - " .. v3212.Stuff.GroupName.Text
                MainEvent:FireServer("GetTopCrewPlayers", num)
                TopCrews.Visible = false
                TopCrewsPlayers.Visible = true
            end)
        end
    end

    local function PopulateTopCrewPlayers(arg494) -- line: 9080
        -- upvalues:
        --  [1] ScrollingFrame_4 (copy)
        --  [2] GroupTemplate_1 (copy)
        --  [3] MainModule_m (copy)
        --  [4] Players (copy)

        for _, child_10 in ipairs(ScrollingFrame_4:GetChildren()) do
            if child_10.Name ~= "UIListLayout" and child_10.Name ~= "GroupTemplate" then
                child_10:Destroy()
            end
        end

        for _, val_157 in ipairs(arg494) do
            local v3216 = GroupTemplate_1:Clone()
            local v3217 = val_157.userId or val_157.rank
            v3216.Name = "TopPlayer_" .. tostring(v3217)
            v3216.Visible = false
            v3216.Stuff.GroupName.Text = val_157.name or "Unknown"
            v3216.Stuff.StompCount.Text = "Stomps: " .. MainModule_m.AddComma(val_157.stomps)
            v3216.Stuff.Rank.Text = "#" .. val_157.rank
            v3216.Parent = ScrollingFrame_4
            task.spawn(function() -- line: 9097
                -- upvalues:
                --  [1] val_157 (copy)
                --  [2] Players (ref)
                --  [3] v3216 (copy)

                if val_157.userId then
                    local Success_7, Result_6 = pcall(
                        Players.GetUserThumbnailAsync,
                        Players,
                        val_157.userId,
                        Enum.ThumbnailType.HeadShot,
                        Enum.ThumbnailSize.Size100x100
                    )

                    if Success_7 and Result_6 then
                        v3216.Stuff.PlayerIcon.Image = Result_6
                    end
                end

                if v3216.Parent then
                    v3216.Visible = true
                end
            end)
        end
    end

    CrewFrame.MouseButton1Click:Connect(function() -- line: 9111
        -- upvalues:
        --  [1] TopCrewsPlayers (copy)
        --  [2] TopCrews (copy)

        TopCrewsPlayers.Visible = false
        TopCrews.Visible = true
    end)

    function RefreshTopCrews() -- line: 9116
        -- upvalues:
        --  [1] MainEvent (copy)

        MainEvent:FireServer("GetTopCrews")
    end

    CrewFrame = RegisterMainEventHandler
    CrewFrame({
        "ConfirmOwner",
        "TopCrewsResult",
        "TopCrewPlayersResult",
        "ToggleResult",
        "ToggleDenied",
        "RestoredCrewData"
    }, function(arg495, ...) -- line: 9125
        -- upvalues:
        --  [1] t_703 (copy)
        --  [2] Crewlogo (copy)
        --  [3] Crewtext (copy)
        --  [4] ApplyPulseAnimation (copy)
        --  [5] CrewOwnerApplyTextColor (copy)
        --  [6] FogColor (copy)
        --  [7] PopulateTopCrews (copy)
        --  [8] str_4 (ref)
        --  [9] PopulateTopCrewPlayers (copy)
        --  [10] ColorDisplay (copy)

        local t_705 = { ... }

        if arg495 == "ConfirmOwner" then
            t_703.isOwner = true
            local v3226 = Crewlogo
            v3226.Text = if not t_703.logoEnabled then "OFF" else "ON"
            local v3228 = Crewtext
            v3228.Text = if not t_703.textEnabled then "OFF" else "ON"
            local v3229 = ApplyPulseAnimation
            v3229.Text = if not t_703.pulseEnabled then "OFF" else "ON"
            CrewOwnerApplyTextColor.Visible = t_703.isOwner
            FogColor.Visible = t_703.isOwner
            ApplyPulseAnimation.Visible = t_703.isOwner

            return
        end

        if arg495 == "TopCrewsResult" then
            PopulateTopCrews(t_705[1])

            return
        end

        local v3231

        if arg495 == "TopCrewPlayersResult" then
            local v3230 = t_705[2]

            if tostring(t_705[1]) == str_4 then
                v3231 = v3230 or {}
                PopulateTopCrewPlayers(v3231)

                return
            end
        elseif arg495 == "ToggleResult" then
            local v3233 = t_705[1]
            local v3234 = t_705[2]

            if v3233 == "Logo" then
                t_703.logoEnabled = v3234
                v3231 = if not v3234 then "OFF" else "ON"
                Crewlogo.Text = v3231

                return
            end

            if v3233 == "Text" then
                t_703.textEnabled = v3234
                Crewtext.Text = if not v3234 then "OFF" else "ON"

                return
            end
        else
            if arg495 == "ToggleDenied" then
                game:GetService("StarterGui"):SetCore(
                    "SendNotification",
                    {
                        Title = "Crew",
                        Text = "You need to have at least 40 crew members/maybe roblox services failing try later",
                        Duration = 4
                    }
                )

                return
            end

            if arg495 == "RestoredCrewData" then
                local v3237 = t_705[1]

                if not v3237 then
                    return
                end

                t_703.groupId = v3237.groupId
                t_703.groupName = v3237.groupName or ""
                t_703.logoEnabled = v3237.logoEnabled or false
                t_703.textEnabled = v3237.textEnabled or false
                t_703.pulseEnabled = v3237.pulseEnabled or false

                if v3237.color then
                    t_703.color = Color3.new(
                        v3237.color.r or 1,
                        v3237.color.g or 1,
                        v3237.color.b or 1
                    )
                    ColorDisplay.BackgroundColor3 = t_703.color
                end

                local v3239 = Crewlogo
                v3239.Text = if not t_703.logoEnabled then "OFF" else "ON"
                local v3241 = Crewtext
                v3241.Text = if not t_703.textEnabled then "OFF" else "ON"
                local v3242 = ApplyPulseAnimation
                v3242.Text = if not t_703.pulseEnabled then "OFF" else "ON"
                CrewOwnerApplyTextColor.Visible = t_703.isOwner
                FogColor.Visible = t_703.isOwner
                ApplyPulseAnimation.Visible = t_703.isOwner
            end
        end
    end)
    local TextChangedConnection = nil
    local GroupNameHere = Crew.JoinFrame:WaitForChild("GroupNameHere")

    local function UpdateJoinFrame() -- line: 9178
        -- upvalues:
        --  [1] Crew (copy)
        --  [2] TopCrews (copy)
        --  [3] GroupService (copy)
        --  [4] LocalPlayer (copy)
        --  [5] MainModule_m (copy)
        --  [6] t_703 (copy)
        --  [7] MainEvent (copy)
        --  [8] UpdateLeaderboard (copy)
        --  [9] TextChangedConnection (ref)
        --  [10] GroupNameHere (copy)

        local ScrollingFrame_1 = Crew.JoinFrame.Container.ScrollingFrame
        local GroupTemplate_2 = ScrollingFrame_1.GroupTemplate
        GroupTemplate_2.Visible = false
        TopCrews.Visible = true

        for _, child_11 in ipairs(ScrollingFrame_1:GetChildren()) do
            if child_11.Name ~= "UIListLayout" and child_11.Name ~= "GroupTemplate" then
                child_11:Destroy()
            end
        end

        RefreshTopCrews()
        task.spawn(function() -- line: 9193
            -- upvalues:
            --  [1] GroupService (ref)
            --  [2] LocalPlayer (ref)
            --  [3] GroupTemplate_2 (copy)
            --  [4] MainModule_m (ref)
            --  [5] t_703 (ref)
            --  [6] MainEvent (ref)
            --  [7] Crew (ref)
            --  [8] UpdateLeaderboard (ref)
            --  [9] TopCrews (ref)
            --  [10] ScrollingFrame_1 (copy)

            for _, val_158 in ipairs((GroupService:GetGroupsAsync(LocalPlayer.UserId))) do
                local v3249 = GroupTemplate_2:Clone()
                v3249.Name = "Group_" .. val_158.Name
                v3249.Stuff.GroupName.Text = val_158.Name
                v3249.Stuff.GroupId.Text = tostring(val_158.Id)
                v3249.Stuff.GroupIcon.Image = val_158.EmblemUrl
                v3249.Visible = true
                v3249.Stuff.JoinButton.MouseButton1Click:Connect(function() -- line: 9203
                    -- upvalues:
                    --  [1] MainModule_m (ref)
                    --  [2] LocalPlayer (ref)
                    --  [3] t_703 (ref)
                    --  [4] val_158 (copy)
                    --  [5] MainEvent (ref)
                    --  [6] Crew (ref)
                    --  [7] UpdateLeaderboard (ref)
                    --  [8] TopCrews (ref)

                    if MainModule_m.CheckInCrew(LocalPlayer) then
                        return
                    end

                    t_703.groupName = val_158.Name
                    t_703.groupId = val_158.Id
                    MainEvent:FireServer("JoinCrew", (tostring(val_158.Id)))
                    Crew.JoinFrame.Visible = false
                    task.wait(1)
                    UpdateLeaderboard()
                    Crew.CrewFrame.Visible = true
                    TopCrews.Visible = true
                    local v3251 = MainModule_m.GroupImage(LocalPlayer)

                    if v3251 then
                        Crew.CrewFrame.ImageLabel.Image = v3251
                    end
                end)
                v3249.Parent = ScrollingFrame_1
            end
        end)

        if TextChangedConnection then
            TextChangedConnection:Disconnect()
        end

        TextChangedConnection = GroupNameHere:GetPropertyChangedSignal("Text"):Connect(function() -- line: 9222
            -- upvalues:
            --  [1] GroupNameHere (ref)
            --  [2] Crew (ref)

            local v3252 = GroupNameHere.Text:lower()

            for _, child_12 in ipairs(Crew.JoinFrame.Container.ScrollingFrame:GetChildren()) do
                if child_12.Name ~= "UIListLayout" and child_12.Name ~= "GroupTemplate" then
                    child_12.Visible = if v3252 ~= "" then if child_12.Stuff.GroupName.Text:lower():find(
                        v3252,
                        1,
                        true
                    ) == nil then false else true else true
                end
            end
        end)
    end

    function UpdateCrewStuff() -- line: 9232
        -- upvalues:
        --  [1] Crew (copy)
        --  [2] TopCrews (copy)
        --  [3] Players (copy)
        --  [4] MainModule_m (copy)
        --  [5] LocalPlayer (copy)
        --  [6] Crewlogo (copy)
        --  [7] t_703 (copy)
        --  [8] Crewtext (copy)
        --  [9] ApplyPulseAnimation (copy)
        --  [10] CrewOwnerApplyTextColor (copy)
        --  [11] FogColor (copy)

        Crew.JoinFrame.Visible = false
        Crew.CrewFrame.Visible = not Crew.CrewFrame.Visible
        TopCrews.Visible = Crew.CrewFrame.Visible

        if TopCrews.Visible then
            RefreshTopCrews()
        end

        for _, child_13 in ipairs(Crew.CrewFrame.Frame.Frame.ScrollingFrame:GetChildren()) do
            if child_13.Name ~= "UIListLayout" then
                child_13:Destroy()
            end
        end

        for _, child_14 in ipairs(Players:GetChildren()) do
            pcall(function() -- line: 9246
                -- upvalues:
                --  [1] MainModule_m (ref)
                --  [2] LocalPlayer (ref)
                --  [3] child_14 (copy)
                --  [4] Crew (ref)

                if MainModule_m.CheckTeam(LocalPlayer, child_14, true) then
                    local TextLabel_6 = Instance.new("TextLabel")
                    TextLabel_6.Size = UDim2.new(1, 0, 0, 30)
                    TextLabel_6.Font = Enum.Font.Highway
                    TextLabel_6.TextSize = 14
                    TextLabel_6.BackgroundColor3 = Color3.new(1, 1, 1)
                    TextLabel_6.BorderSizePixel = 0
                    TextLabel_6.Text = child_14.Name
                    TextLabel_6.Parent = Crew.CrewFrame.Frame.Frame.ScrollingFrame
                end
            end)
        end

        local v3257 = MainModule_m.GroupImage(LocalPlayer)

        if v3257 then
            Crew.CrewFrame.ImageLabel.Image = v3257
        end

        local v3258 = Crewlogo
        v3258.Text = if not t_703.logoEnabled then "OFF" else "ON"
        local v3260 = Crewtext
        v3260.Text = if not t_703.textEnabled then "OFF" else "ON"
        local v3261 = ApplyPulseAnimation
        v3261.Text = if not t_703.pulseEnabled then "OFF" else "ON"
        CrewOwnerApplyTextColor.Visible = t_703.isOwner
        FogColor.Visible = t_703.isOwner
        ApplyPulseAnimation.Visible = t_703.isOwner
    end

    local GroupImage = MainModule_m.GroupImage(LocalPlayer)

    if GroupImage then
        local CrewFrame_1 = Crew.CrewFrame.ImageLabel
        CrewFrame_1.Image = GroupImage
    end

    Crew.BottomLeft.Crew.MouseButton1Click:Connect(function() -- line: 9271
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] LocalPlayer (copy)
        --  [3] Crew (copy)
        --  [4] TopCrews (copy)
        --  [5] UpdateJoinFrame (copy)

        if MainModule_m.CheckInCrew(LocalPlayer) then
            UpdateCrewStuff()

            return
        end

        local v3264 = not Crew.JoinFrame.Visible
        Crew.JoinFrame.Visible = v3264
        TopCrews.Visible = v3264

        if v3264 then
            UpdateJoinFrame()
        end
    end)
    Crew.JoinFrame.CLOSE.MouseButton1Click:Connect(function() -- line: 9282
        -- upvalues:
        --  [1] Crew (copy)
        --  [2] TopCrews (copy)

        Crew.JoinFrame.Visible = false
        TopCrews.Visible = false
    end)
    local CrewFrame_2 = Crew.CrewFrame.ImageLabel.Image
    Crew.CrewFrame.TextButton.MouseButton1Click:Connect(function() -- line: 9289
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] LocalPlayer (copy)
        --  [3] MainEvent (copy)
        --  [4] Crew (copy)
        --  [5] CrewFrame_2 (copy)
        --  [6] t_703 (copy)
        --  [7] Crewlogo (copy)
        --  [8] Crewtext (copy)
        --  [9] ApplyPulseAnimation (copy)
        --  [10] CrewOwnerApplyTextColor (copy)
        --  [11] FogColor (copy)
        --  [12] TopCrews (copy)
        --  [13] UpdateJoinFrame (copy)
        --  [14] UpdateLeaderboard (copy)

        if not MainModule_m.CheckInCrew(LocalPlayer) then
            return
        end

        MainEvent:FireServer("LeaveCrew")
        Crew.CrewFrame.ImageLabel.Image = CrewFrame_2
        t_703.logoEnabled = false
        t_703.textEnabled = false
        t_703.pulseEnabled = false
        t_703.isOwner = false
        t_703.groupName = ""
        t_703.groupId = nil
        t_703.color = Color3.fromRGB(255, 255, 255)
        Crewlogo.Text = if t_703.logoEnabled then "ON" else "OFF"
        local v3270 = Crewtext
        v3270.Text = if not t_703.textEnabled then "OFF" else "ON"
        local v3271 = ApplyPulseAnimation
        v3271.Text = if not t_703.pulseEnabled then "OFF" else "ON"
        CrewOwnerApplyTextColor.Visible = t_703.isOwner
        FogColor.Visible = t_703.isOwner
        ApplyPulseAnimation.Visible = t_703.isOwner
        Crew.CrewFrame.Visible = false
        Crew.JoinFrame.Visible = true
        TopCrews.Visible = true
        UpdateJoinFrame()
        task.wait(1)
        UpdateLeaderboard()
    end)
end
local v3273 = false
local Settings_1 = Crew:WaitForChild("Settings").dmex.ScrollingFrame
local Lay = Settings_1.Lay.Stuff.TextButton
local Greet = Settings_1.Greet.Stuff.TextButton
local Lay_1 = Settings_1.Lay.Stuff.TextButton.TextLabel
local Sturdy = Settings_1.Sturdy.Stuff.TextButton.TextLabel
local Greet_1 = Settings_1.Greet.Stuff.TextButton.TextLabel
local TextButton = Settings_1.Sturdy.Stuff.TextButton
local MacroKeybindSettings = LocalPlayer:WaitForChild("DataFolder").Information.MacroKeybindSettings
local MacroToggleKey = LocalPlayer:WaitForChild("DataFolder").Information.MacroToggleKey
local t_706 = {}
Settings_1 = Enum.KeyCode.W
t_706[Settings_1] = true
Settings_1 = Enum.KeyCode.A
t_706[Settings_1] = true
Settings_1 = Enum.KeyCode.S
t_706[Settings_1] = true
Settings_1 = Enum.KeyCode.D
t_706[Settings_1] = true
Settings_1 = Enum.KeyCode.R
t_706[Settings_1] = true
Settings_1 = Enum.KeyCode.E
t_706[Settings_1] = true
Settings_1 = Enum.KeyCode.T
t_706[Settings_1] = true
do
    local t_707 = {}
    t_707.Lay = nil
    t_707["Getting Sturdy"] = nil
    t_707.Greet = nil
    local t_708 = { Lay = Lay_1, ["Getting Sturdy"] = Sturdy, Greet = Greet_1 }
    local t_709 = {}
    t_709.Greet = "Greet"
    t_709.Lay = "Lay"
    t_709.GettingSturdy = "Getting Sturdy"
    local t_710 = {}
    t_710.Greet = "Greet"
    t_710.Lay = "Lay"
    t_710["Getting Sturdy"] = "GettingSturdy"
    local v3302 = false
    local v3303 = nil
    local t_711 = {}
    t_711.Dance2 = "rbxassetid://131069811309712"
    t_711.Lean = "rbxassetid://78627459004233"
    t_711.Lay = "rbxassetid://92175461438571"
    t_711.Dance1 = "rbxassetid://104022532318643"
    t_711.Greet = "rbxassetid://130525065470725"
    t_711.Praying = "rbxassetid://70489786648600"
    t_711["Chest Pump"] = "rbxassetid://95722763003591"
    t_711["Getting Sturdy"] = "rbxassetid://128724891667179"
    local t_712 = {}
    t_712["The Default"] = "rbxassetid://82894992800089"
    t_712.Rossy = "rbxassetid://91098424777657"
    t_712.Griddy = "rbxassetid://89168253555045"
    t_712["T Pose"] = "rbxassetid://131263873907331"
    t_712["Speed Blitz"] = "rbxassetid://81266494768116"
    t_712["Gangnam Style"] = "rbxassetid://111790280038667"
    local v3318 = nil
    local v3319 = nil
    local v3320 = nil
    local t_713 = {}

    local _ = function() --[[ StopCurrentEmote ]] -- line: 9393
        -- upvalues:
        --  [1] v3318 (ref)
        --  [2] v3319 (ref)

        if v3318 then
            v3318:Stop()
            v3318 = nil
        end

        if v3319 then
            v3319:Disconnect()
            v3319 = nil
        end
    end

    do
        local function GetLoadedTrack(u3: userdata, s1: string) -- line: 9404
            -- upvalues:
            --  [1] v3320 (ref)
            --  [2] v3318 (ref)
            --  [3] v3319 (ref)
            --  [4] t_713 (ref)

            if v3320 ~= u3 then
                if v3318 then
                    v3318:Stop()
                    v3318 = nil
                end

                if v3319 then
                    v3319:Disconnect()
                    v3319 = nil
                end

                v3320 = u3
                t_713 = {}
            end

            if t_713[s1] then
                return t_713[s1]
            end

            local Animation = Instance.new("Animation")
            Animation.AnimationId = s1
            local animationTrack_12 = u3:LoadAnimation(Animation)
            t_713[s1] = animationTrack_12
            Animation:Destroy()

            return animationTrack_12
        end

        local function PlayEmote(s2: string) -- line: 9421
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v3318 (ref)
            --  [3] v3319 (ref)
            --  [4] GetLoadedTrack (copy)

            local Character_2 = LocalPlayer.Character

            if not Character_2 then
                return
            end

            local Humanoid_3 = Character_2:FindFirstChildOfClass("Humanoid")

            if not Humanoid_3 then
                return
            end

            local Animator = Humanoid_3:FindFirstChildOfClass("Animator")

            if not Animator then
                return
            end

            if v3318 then
                v3318:Stop()
                v3318 = nil
            end

            if v3319 then
                v3319:Disconnect()
                v3319 = nil
            end

            v3318 = GetLoadedTrack(Animator, s2)
            v3318:Play()
            v3319 = Humanoid_3:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 9431
                -- upvalues:
                --  [1] Humanoid_3 (copy)
                --  [2] v3318 (ref)
                --  [3] v3319 (ref)

                if Humanoid_3.MoveDirection.Magnitude <= 0 then
                    return
                end

                if v3318 then
                    v3318:Stop()
                    v3318 = nil
                end

                if v3319 then
                    v3319:Disconnect()
                    v3319 = nil
                end
            end)
        end

        _ = function(s3: string) --[[ UpdateKeybindLabel ]] -- line: 9437
            -- upvalues:
            --  [1] t_708 (copy)
            --  [2] t_707 (copy)

            local v3321 = t_708[s3]

            if not v3321 then
                return
            end

            local v3322 = t_707[s3]
            v3321.Text = v3322 and v3322.Name or "None"
        end

        local function SaveKeybinds() -- line: 9444
            -- upvalues:
            --  [1] t_707 (copy)
            --  [2] t_710 (copy)
            --  [3] MainEvent (copy)

            local t_714 = {}

            for key_176, _ in pairs(t_707) do
                local v3324 = t_707[key_176]
                local v3325 = t_710[key_176]
                local v3326 = v3324 and v3324.Name or "None"
                table.insert(t_714, v3325 .. "=" .. v3326)
            end

            local text = table.concat(t_714, ",")
            MainEvent:FireServer("MacroKeybindSettings", text)
        end

        function Settings_1() --[[ LoadKeybinds ]] -- line: 9455
            -- upvalues:
            --  [1] MacroKeybindSettings (copy)
            --  [2] t_709 (copy)
            --  [3] t_707 (copy)
            --  [4] t_708 (copy)

            local v3328
            local Value_14 = MacroKeybindSettings.Value

            if not Value_14 or Value_14 == "" then
                return
            end

            for key_177 in Value_14:gmatch("[^,]+") do
                local v3327
                v3327, v3328 = key_177:match("(.-)=(.+)")

                if v3327 and v3328 then
                    local v3329 = t_709[v3327]

                    if v3329 then
                        if v3328 == "None" then
                            t_707[v3329] = nil
                        else
                            local Success_8, Result_7 = pcall(function() -- line: 9467
                                -- upvalues:
                                --  [1] v3328 (copy)

                                return Enum.KeyCode[v3328]
                            end)

                            if Success_8 and Result_7 then
                                t_707[v3329] = Result_7
                            end
                        end
                    end
                end
            end

            for key_178, _ in pairs(t_707) do
                local v3330 = t_708[key_178]

                if v3330 then
                    local v3331 = t_707[key_178]
                    local v3332 = v3331 and v3331.Name or "None"
                    v3330.Text = v3332
                end
            end
        end

        MacroToggleKey:GetPropertyChangedSignal("Value"):Connect(function() -- line: 9483
            -- upvalues:
            --  [1] MacroToggleKey (copy)
            --  [2] t_707 (copy)
            --  [3] t_708 (copy)
            --  [4] SaveKeybinds (copy)

            local Value_16 = MacroToggleKey.Value

            if not Value_16 or Value_16 == "" then
                return
            end

            local v3333, Result_8 = pcall(function() -- line: 9487
                -- upvalues:
                --  [1] Value_16 (copy)

                return Enum.KeyCode[Value_16]
            end)

            if not v3333 or not Result_8 then
                return
            end

            v3333 = false

            for key_179, val_161 in pairs(t_707) do
                if val_161 == Result_8 then
                    t_707[key_179] = nil
                    local v3334 = t_708[key_179]

                    if v3334 then
                        local v3335 = t_707[key_179]
                        local v3336 = v3335 and v3335.Name or "None"
                        v3334.Text = v3336
                    end

                    v3333 = true
                end
            end

            if v3333 then
                SaveKeybinds()
            end
        end)

        _ = function(s4: string) --[[ StartListening ]] -- line: 9506
            -- upvalues:
            --  [1] v3302 (ref)
            --  [2] t_707 (copy)
            --  [3] t_708 (copy)
            --  [4] SaveKeybinds (copy)
            --  [5] v3303 (ref)

            if v3302 then
                return
            end

            if t_707[s4] ~= nil then
                t_707[s4] = nil
                local v3337 = t_708[s4]

                if v3337 then
                    local v3338 = t_707[s4]
                    v3337.Text = v3338 and v3338.Name or "None"
                end

                SaveKeybinds()

                return
            end

            v3302 = true
            v3303 = s4
            local v3340 = t_708[s4]

            if v3340 then
                v3340.Text = "..."
            end
        end

        local function AssignKeybind(arg496) -- line: 9524
            -- upvalues:
            --  [1] v3302 (ref)
            --  [2] v3303 (ref)
            --  [3] MacroToggleKey (copy)
            --  [4] t_708 (copy)
            --  [5] t_707 (copy)
            --  [6] SaveKeybinds (copy)

            if not v3302 or not v3303 then
                return
            end

            local Value_17 = MacroToggleKey.Value

            if Value_17 and Value_17 ~= "" then
                local Success_9, Result_9 = pcall(function() -- line: 9529
                    -- upvalues:
                    --  [1] Value_17 (copy)

                    return Enum.KeyCode[Value_17]
                end)

                if Success_9 and Result_9 == arg496 then
                    local v3341 = v3303
                    v3302 = false
                    v3303 = nil
                    local v3342 = t_708[v3341]

                    if not v3342 then
                        return
                    end

                    local v3343 = t_707[v3341]
                    v3342.Text = v3343 and v3343.Name or "None"

                    return
                end
            end

            local v3347

            for key_180, val_162 in pairs(t_707) do
                if val_162 == arg496 then
                    t_707[key_180] = nil
                    local v3345 = t_708[key_180]

                    if v3345 then
                        local v3346 = t_707[key_180]
                        v3347 = v3346 and v3346.Name or "None"
                        v3345.Text = v3347
                    end
                end
            end

            t_707[v3303] = arg496
            v3302 = false
            v3303 = nil

            for key_181, _ in pairs(t_707) do
                local v3348 = t_708[key_181]

                if v3348 then
                    local v3349 = t_707[key_181]
                    v3347 = v3349 and v3349.Name or "None"
                    v3348.Text = v3347
                end
            end

            SaveKeybinds()
        end

        UserInputService.InputBegan:Connect(function(
            input_11: InputObject,
            gameProcessedEvent_4: boolean
        ) -- line: 9559
            -- upvalues:
            --  [1] v3302 (ref)
            --  [2] AssignKeybind (copy)
            --  [3] t_706 (copy)
            --  [4] t_707 (copy)
            --  [5] t_711 (copy)
            --  [6] v3273 (ref)
            --  [7] PlayEmote (copy)

            if input_11.UserInputType ~= Enum.UserInputType.Keyboard then
                return
            end

            if v3302 then
                AssignKeybind(input_11.KeyCode)

                return
            end

            if gameProcessedEvent_4 or t_706[input_11.KeyCode] then
                return
            end

            for key_182, val_164 in pairs(t_707) do
                if val_164 == input_11.KeyCode then
                    if not t_711[key_182] or v3273 then
                        break
                    end

                    v3273 = true
                    PlayEmote(t_711[key_182])
                    task.wait(0.5)
                    v3273 = false

                    return
                end
            end
        end)
        Lay.MouseButton1Click:Connect(function() -- line: 9585
            -- upvalues:
            --  [1] v3302 (ref)
            --  [2] t_707 (copy)
            --  [3] t_708 (copy)
            --  [4] SaveKeybinds (copy)
            --  [5] v3303 (ref)

            if v3302 then
                return
            end

            if t_707.Lay ~= nil then
                t_707.Lay = nil
                local Lay_2 = t_708.Lay

                if Lay_2 then
                    local Lay_3 = t_707.Lay
                    Lay_2.Text = Lay_3 and Lay_3.Name or "None"
                end

                SaveKeybinds()

                return
            end

            v3302 = true
            v3303 = "Lay"
            local Lay_4 = t_708.Lay

            if Lay_4 then
                Lay_4.Text = "..."
            end
        end)
        TextButton.MouseButton1Click:Connect(function() -- line: 9588
            -- upvalues:
            --  [1] v3302 (ref)
            --  [2] t_707 (copy)
            --  [3] t_708 (copy)
            --  [4] SaveKeybinds (copy)
            --  [5] v3303 (ref)

            if v3302 then
                return
            end

            if t_707["Getting Sturdy"] ~= nil then
                t_707["Getting Sturdy"] = nil
                local GettingSturdy = t_708["Getting Sturdy"]

                if GettingSturdy then
                    local GettingSturdy_1 = t_707["Getting Sturdy"]
                    GettingSturdy.Text = GettingSturdy_1 and GettingSturdy_1.Name or "None"
                end

                SaveKeybinds()

                return
            end

            v3302 = true
            v3303 = "Getting Sturdy"
            local GettingSturdy_2 = t_708["Getting Sturdy"]

            if GettingSturdy_2 then
                GettingSturdy_2.Text = "..."
            end
        end)
        Greet.MouseButton1Click:Connect(function() -- line: 9591
            -- upvalues:
            --  [1] v3302 (ref)
            --  [2] t_707 (copy)
            --  [3] t_708 (copy)
            --  [4] SaveKeybinds (copy)
            --  [5] v3303 (ref)

            if v3302 then
                return
            end

            if t_707.Greet ~= nil then
                t_707.Greet = nil
                local Greet_2 = t_708.Greet

                if Greet_2 then
                    local Greet_3 = t_707.Greet
                    Greet_2.Text = Greet_3 and Greet_3.Name or "None"
                end

                SaveKeybinds()

                return
            end

            v3302 = true
            v3303 = "Greet"
            local Greet_4 = t_708.Greet

            if Greet_4 then
                Greet_4.Text = "..."
            end
        end)
        Settings_1()
        AnimationPacks.AnimationPack.MouseButton1Click:Connect(function() -- line: 9597
            -- upvalues:
            --  [1] AnimationPacks (copy)

            AnimationPacks.AnimationPack.ScrollingFrame.Visible = true
            AnimationPacks.AnimationPack.CloseButton.Visible = true
            AnimationPacks.AnimationPlusPack.Visible = false
        end)
        AnimationPacks.AnimationPack.CloseButton.MouseButton1Click:Connect(function() -- line: 9602
            -- upvalues:
            --  [1] AnimationPacks (copy)

            AnimationPacks.AnimationPack.ScrollingFrame.Visible = false
            AnimationPacks.AnimationPack.CloseButton.Visible = false
            AnimationPacks.AnimationPlusPack.Visible = true
        end)
        AnimationPacks.AnimationPlusPack.MouseButton1Click:Connect(function() -- line: 9607
            -- upvalues:
            --  [1] AnimationPacks (copy)

            AnimationPacks.AnimationPlusPack.ScrollingFrame.Visible = true
            AnimationPacks.AnimationPlusPack.CloseButton.Visible = true
            AnimationPacks.AnimationPack.Visible = false
        end)
        AnimationPacks.AnimationPlusPack.CloseButton.MouseButton1Click:Connect(function() -- line: 9612
            -- upvalues:
            --  [1] AnimationPacks (copy)

            AnimationPacks.AnimationPlusPack.ScrollingFrame.Visible = false
            AnimationPacks.AnimationPlusPack.CloseButton.Visible = false
            AnimationPacks.AnimationPack.Visible = true
        end)

        for _, val_165 in next, AnimationPacks.AnimationPack.ScrollingFrame:GetChildren() do
            if val_165:IsA("TextButton") then
                val_165.MouseButton1Click:Connect(function() -- line: 9620
                    -- upvalues:
                    --  [1] v3273 (ref)
                    --  [2] t_711 (copy)
                    --  [3] val_165 (copy)
                    --  [4] PlayEmote (copy)

                    if v3273 or not t_711[val_165.Text] then
                        return
                    end

                    v3273 = true
                    PlayEmote(t_711[val_165.Text])
                    task.wait(0.5)
                    v3273 = false
                end)
            end
        end

        for _, val_166 in next, AnimationPacks.AnimationPlusPack.ScrollingFrame:GetChildren() do
            if val_166:IsA("TextButton") then
                val_166.MouseButton1Click:Connect(function() -- line: 9632
                    -- upvalues:
                    --  [1] v3273 (ref)
                    --  [2] t_712 (copy)
                    --  [3] val_166 (copy)
                    --  [4] PlayEmote (copy)

                    if v3273 or not t_712[val_166.Text] then
                        return
                    end

                    v3273 = true
                    PlayEmote(t_712[val_166.Text])
                    task.wait(0.5)
                    v3273 = false
                end)
            end
        end
    end

    function map(
        arg499,
        arg500,
        arg501,
        arg502,
        arg503
    ) -- line: 9643
        return arg502 + (arg499 - arg500) / (arg501 - arg500) * (arg503 - arg502)
    end

    local Settings_2 = Crew.Settings.FovChanger.Frame.Frame.TextButton
    local Parent_2 = Settings_2.Parent.Parent
    local TextLabel_7 = Crew.Settings.FovChanger.TextLabel
    local DataFolder_1 = LocalPlayer.DataFolder.Information:WaitForChild("FovSave")
    local Settings_3 = Crew.Settings

    local _ = function(arg504) --[[ ApplyFovVisual ]] -- line: 9659
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] TextLabel_7 (copy)

        local clampedValue_47 = math.clamp(arg504, 70, 200)
        CurrentCamera.FieldOfView = clampedValue_47
        TextLabel_7.Text = string.format("FOV: %d", clampedValue_47)

        return clampedValue_47
    end

    local _ = function(arg505) --[[ UpdateFov ]] -- line: 9666
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] TextLabel_7 (copy)
        --  [3] MainEvent (copy)

        local clampedValue_48 = math.clamp(arg505, 70, 200)
        CurrentCamera.FieldOfView = clampedValue_48
        TextLabel_7.Text = string.format("FOV: %d", clampedValue_48)
        MainEvent:FireServer("UpdateFovSave", clampedValue_48)
    end

    local v3358 = false
    do
        local function RestoreFov(arg506) -- line: 9673
            -- upvalues:
            --  [1] v3358 (ref)
            --  [2] CurrentCamera (copy)
            --  [3] TextLabel_7 (copy)
            --  [4] Parent_2 (copy)
            --  [5] Settings_2 (copy)

            if v3358 then
                return
            end

            local num_1 = tonumber(arg506)

            if not num_1 or num_1 <= 70 then
                return
            end

            local clampedValue_49 = math.clamp(num_1, 70, 200)
            CurrentCamera.FieldOfView = clampedValue_49
            TextLabel_7.Text = string.format("FOV: %d", clampedValue_49)
            local X_5 = Parent_2.AbsoluteSize.X
            local clampedValue_51 = math.clamp(map(
                num_1,
                70,
                120,
                0,
                X_5
            ), 0, X_5)
            Settings_2.Position = UDim2.new(0, clampedValue_51, 0.5, -Settings_2.AbsoluteSize.Y / 2)
        end

        TextChatService.SendingMessage:Connect(function(textChatMessage: TextChatMessage) -- line: 9683
            -- upvalues:
            --  [1] CurrentCamera (copy)
            --  [2] TextLabel_7 (copy)
            --  [3] MainEvent (copy)

            if textChatMessage.Text:sub(1, 4) == "/fov" then
                local num_2 = tonumber(textChatMessage.Text:match("%d+"))

                if num_2 then
                    local clampedValue_52 = math.clamp(num_2, 70, 200)
                    CurrentCamera.FieldOfView = clampedValue_52
                    TextLabel_7.Text = string.format("FOV: %d", clampedValue_52)
                    MainEvent:FireServer("UpdateFovSave", clampedValue_52)
                end
            end
        end)

        if DataFolder_1 then
            RestoreFov(DataFolder_1.Value)
            DataFolder_1.Changed:Connect(RestoreFov)
        end
    end
    local v3367 = nil

    local function WhenClicked() -- line: 9699
        -- upvalues:
        --  [1] v3367 (ref)
        --  [2] Settings_3 (ref)

        if not v3367 then
            v3367 = {}

            for _, val_167 in pairs(Settings_3:GetChildren()) do
                if val_167:IsA("GuiObject") then
                    v3367[val_167] = val_167.Visible
                end
            end
        end

        Settings_3.BackgroundTransparency = 1

        if Settings_3.UIStroke then
            Settings_3.UIStroke.Transparency = 1
        end

        Settings_3.FovChanger.TextLabel.Visible = true

        for _, child_15 in pairs(Settings_3:GetChildren()) do
            if child_15:IsA("GuiObject") then
                if child_15.Name == "FovChanger" then
                    child_15.Visible = true
                else
                    child_15.Visible = false
                end
            end
        end
    end

    local _ = function() --[[ revert ]] -- line: 9728
        -- upvalues:
        --  [1] Settings_3 (ref)
        --  [2] v3367 (ref)

        Settings_3.BackgroundTransparency = 0

        if Settings_3.UIStroke then
            Settings_3.UIStroke.Transparency = 0.66
        end

        Settings_3.FovChanger.TextLabel.Visible = false

        if v3367 then
            for key_187, val_168 in pairs(v3367) do
                key_187.Visible = val_168
            end

            v3367 = nil
        end
    end

    Settings_2.MouseButton1Down:Connect(function() -- line: 9745
        -- upvalues:
        --  [1] v3358 (ref)
        --  [2] WhenClicked (copy)

        v3358 = true
        WhenClicked()
    end)
    UserInputService.InputEnded:Connect(function(input_12: InputObject) -- line: 9750
        -- upvalues:
        --  [1] v3358 (ref)
        --  [2] Settings_3 (ref)
        --  [3] v3367 (ref)

        if
            (input_12.UserInputType == Enum.UserInputType.MouseButton1 or input_12.UserInputType == Enum.UserInputType.Touch)
            and v3358
        then
            v3358 = false
            Settings_3.BackgroundTransparency = 0

            if Settings_3.UIStroke then
                Settings_3.UIStroke.Transparency = 0.66
            end

            Settings_3.FovChanger.TextLabel.Visible = false

            if v3367 then
                for key_188, val_169 in pairs(v3367) do
                    key_188.Visible = val_169
                end

                v3367 = nil
            end
        end
    end)
    UserInputService.InputChanged:Connect(function(input_13: InputObject) -- line: 9759
        -- upvalues:
        --  [1] v3358 (ref)
        --  [2] Parent_2 (copy)
        --  [3] UserInputService (copy)
        --  [4] Settings_2 (copy)
        --  [5] CurrentCamera (copy)
        --  [6] TextLabel_7 (copy)
        --  [7] MainEvent (copy)

        if
            v3358
            and (input_13.UserInputType == Enum.UserInputType.MouseMovement or input_13.UserInputType == Enum.UserInputType.Touch)
        then
            local X_6 = Parent_2.AbsolutePosition.X
            local X_7 = Parent_2.AbsoluteSize.X
            local clampedValue_53 = math.clamp(
                if input_13.UserInputType == Enum.UserInputType.Touch then input_13.Position.X - X_6 else UserInputService:GetMouseLocation().X - X_6,
                0,
                X_7
            )
            Settings_2.Position = UDim2.new(0, clampedValue_53, 0.5, -Settings_2.AbsoluteSize.Y / 2)
            local clampedValue_54 = math.clamp(map(
                clampedValue_53,
                0,
                X_7,
                70,
                120
            ), 70, 200)
            CurrentCamera.FieldOfView = clampedValue_54
            TextLabel_7.Text = string.format("FOV: %d", clampedValue_54)
            MainEvent:FireServer("UpdateFovSave", clampedValue_54)
        end
    end)
    do
        local AimDelay = Crew.Settings.AimDelay
        local TextLabel_8 = AimDelay.TextLabel
        local Frame_3 = AimDelay.Frame
        local TextButton_1 = Frame_3.Frame.TextButton
        local DataFolder_2 = LocalPlayer.DataFolder.Information:WaitForChild("AimDelay")
        local v3378 = nil

        local function ApplyDelayVisual(arg510) -- line: 9792
            -- upvalues:
            --  [1] TextLabel_8 (copy)
            --  [2] TextButton_1 (copy)
            --  [3] Frame_3 (copy)

            TextLabel_8.Text = string.format("Artificial Gun Delay: %d ms", arg510)
            TextButton_1.Position = UDim2.new(
                0,
                Frame_3.AbsoluteSize.X * arg510 / 300,
                0.5,
                -TextButton_1.AbsoluteSize.Y / 2
            )
        end

        ApplyDelayVisual(DataFolder_2.Value)
        DataFolder_2.Changed:Connect(function() -- line: 9798
            -- upvalues:
            --  [1] v3378 (ref)
            --  [2] DataFolder_2 (copy)
            --  [3] TextLabel_8 (copy)
            --  [4] TextButton_1 (copy)
            --  [5] Frame_3 (copy)

            if not v3378 then
                local Value_20 = DataFolder_2.Value
                TextLabel_8.Text = string.format("Artificial Gun Delay: %d ms", Value_20)
                TextButton_1.Position = UDim2.new(
                    0,
                    Frame_3.AbsoluteSize.X * Value_20 / 300,
                    0.5,
                    -TextButton_1.AbsoluteSize.Y / 2
                )
            end
        end)
        Crew.Settings:GetPropertyChangedSignal("Visible"):Connect(function() -- line: 9803
            -- upvalues:
            --  [1] DataFolder_2 (copy)
            --  [2] TextLabel_8 (copy)
            --  [3] TextButton_1 (copy)
            --  [4] Frame_3 (copy)

            local Value_21 = DataFolder_2.Value
            TextLabel_8.Text = string.format("Artificial Gun Delay: %d ms", Value_21)
            TextButton_1.Position = UDim2.new(
                0,
                Frame_3.AbsoluteSize.X * Value_21 / 300,
                0.5,
                -TextButton_1.AbsoluteSize.Y / 2
            )
        end)
        TextButton_1.MouseButton1Down:Connect(function() -- line: 9807
            -- upvalues:
            --  [1] v3378 (ref)
            --  [2] UserInputService (copy)
            --  [3] Frame_3 (copy)
            --  [4] TextLabel_8 (copy)
            --  [5] TextButton_1 (copy)

            if v3378 then
                return
            end

            v3378 = UserInputService.InputChanged:Connect(function(input_1: InputObject) -- line: 9809
                -- upvalues:
                --  [1] Frame_3 (ref)
                --  [2] TextLabel_8 (ref)
                --  [3] TextButton_1 (ref)

                if
                    input_1.UserInputType ~= Enum.UserInputType.MouseMovement
                    and input_1.UserInputType ~= Enum.UserInputType.Touch
                then
                    return
                end

                local X_8 = Frame_3.AbsoluteSize.X
                local floorValue_6 = math.floor(
                    math.clamp(input_1.Position.X - Frame_3.AbsolutePosition.X, 0, X_8) / X_8 * 300 + 0.5
                )
                TextLabel_8.Text = string.format("Artificial Gun Delay: %d ms", floorValue_6)
                TextButton_1.Position = UDim2.new(
                    0,
                    Frame_3.AbsoluteSize.X * floorValue_6 / 300,
                    0.5,
                    -TextButton_1.AbsoluteSize.Y / 2
                )
            end)
        end)
        UserInputService.InputEnded:Connect(function(input_14: InputObject) -- line: 9817
            -- upvalues:
            --  [1] v3378 (ref)
            --  [2] TextButton_1 (copy)
            --  [3] Frame_3 (copy)
            --  [4] MainEvent (copy)

            if
                not v3378
                or input_14.UserInputType ~= Enum.UserInputType.MouseButton1 and input_14.UserInputType ~= Enum.UserInputType.Touch
            then
                return
            end

            v3378:Disconnect()
            v3378 = nil
            local clampedValue_55 = math.clamp(
                TextButton_1.Position.X.Offset,
                0,
                Frame_3.AbsoluteSize.X
            )
            MainEvent:FireServer(
                "UpdateAimDelay",
                (math.floor(clampedValue_55 / Frame_3.AbsoluteSize.X * 300 + 0.5))
            )
        end)
        local v3394 = true
        Crew.Settings.Crosshair.crosshairlist.MouseButton1Click:Connect(function() -- line: 9827
            -- upvalues:
            --  [1] v3394 (ref)
            --  [2] AimDelay (copy)

            v3394 = not v3394
            AimDelay.Visible = v3394
        end)
        ApplyDelayVisual = Crew.Settings.dmex.ScrollingFrame.Daytime.Stuff.TextButton
        local Settings_7 = Crew.Settings.dmex.ScrollingFrame.Daytime.Stuff.TextButton.TextLabel
        local DayTimeSave = DataFolder.Information:FindFirstChild("DayTimeSave")
        local Information_3 = DataFolder.Information:FindFirstChild("SkyChange")

        _ = function() --[[ IsDayTimeOff ]] -- line: 9840
            -- upvalues:
            --  [1] Information_3 (copy)
            --  [2] Lighting_1 (copy)

            return if not Information_3 then Lighting_1.Brightness == 0 else if Information_3.Value ~= "Default" then Lighting_1.Brightness == 0 else if Lighting_1.ClockTime ~= 23.9 then false else Lighting_1.Brightness == 0
        end

        local function updateUI() -- line: 9848
            -- upvalues:
            --  [1] Information_3 (copy)
            --  [2] Lighting_1 (copy)
            --  [3] Settings_7 (copy)

            if if not Information_3 then Lighting_1.Brightness == 0 else if Information_3.Value ~= "Default" then Lighting_1.Brightness == 0 else if Lighting_1.ClockTime ~= 23.9 then false else Lighting_1.Brightness == 0 then
                Settings_7.TextColor3 = Color3.new(1, 0, 0)
                Settings_7.Text = "OFF"

                return
            end

            Settings_7.TextColor3 = Color3.new(0, 1, 0)
            Settings_7.Text = "ON"
        end

        local function DayTimee() -- line: 9858
            -- upvalues:
            --  [1] Information_3 (copy)
            --  [2] Lighting_1 (copy)
            --  [3] TweenService (copy)
            --  [4] Settings_7 (copy)
            --  [5] MainEvent (copy)

            local v3402 = if not Information_3 then Lighting_1.Brightness == 0 else if Information_3.Value ~= "Default" then Lighting_1.Brightness == 0 else if Lighting_1.ClockTime ~= 23.9 then false else Lighting_1.Brightness == 0
            local v3403, v3404

            if v3402 then
                v3403 = 1.6
                v3404 = 12.5
            else
                v3403 = 0
                v3404 = 23.9
            end

            v3402 = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local v3405 = TweenService:Create(Lighting_1, v3402, { Brightness = v3403 })
            local v3406 = nil

            if v3404 ~= nil then
                v3406 = TweenService:Create(Lighting_1, v3402, { ClockTime = v3404 })
                v3406:Play()
            end

            v3405:Play()

            local function onTweenComplete() -- line: 9888
                -- upvalues:
                --  [1] v3406 (ref)
                --  [2] v3405 (copy)
                --  [3] Information_3 (ref)
                --  [4] Lighting_1 (ref)
                --  [5] Settings_7 (ref)

                if v3406 then
                    if v3406.PlaybackState == Enum.PlaybackState.Completed then
                        if v3405.PlaybackState ~= Enum.PlaybackState.Completed then
                            return
                        end
                    else
                        return
                    end
                elseif v3405.PlaybackState ~= Enum.PlaybackState.Completed then
                    return
                end

                if if not Information_3 then Lighting_1.Brightness == 0 else if Information_3.Value ~= "Default" then Lighting_1.Brightness == 0 else if Lighting_1.ClockTime ~= 23.9 then false else Lighting_1.Brightness == 0 then
                    Settings_7.TextColor3 = Color3.new(1, 0, 0)
                    Settings_7.Text = "OFF"

                    return
                end

                Settings_7.TextColor3 = Color3.new(0, 1, 0)
                Settings_7.Text = "ON"
            end

            if v3406 then
                v3406.Completed:Connect(onTweenComplete)
            end

            v3405.Completed:Connect(onTweenComplete)
            MainEvent:FireServer("UpdateDayTime", if v3403 == 0 then 1 else 0)
        end

        ApplyDelayVisual.MouseButton1Click:Connect(DayTimee)

        if DayTimeSave then
            if DayTimeSave.Value == 1 then
                Lighting_1.Brightness = 0
                Lighting_1.ClockTime = 23.9
            end
        end

        updateUI()
    end
    local Settings_8 = Crew.Settings.dmex.ScrollingFrame.Shadows.Stuff.TextButton
    local v3416 = false
    local Information_4 = DataFolder.Information.ShadowSave
    do
        local TextLabel_9 = Crew.Settings.dmex.ScrollingFrame.Shadows.Stuff.TextButton.TextLabel

        local function updshadows(arg513) -- line: 9929
            -- upvalues:
            --  [1] v3416 (ref)
            --  [2] Lighting_1 (copy)
            --  [3] TextLabel_9 (copy)

            if arg513 == 1 then
                v3416 = true
                Lighting_1.ShadowSoftness = 1
                Lighting_1.GlobalShadows = false
                TextLabel_9.TextColor3 = Color3.new(1, 0, 0)
                TextLabel_9.Text = "OFF"

                return
            end

            v3416 = false
            Lighting_1.ShadowSoftness = 0.08
            Lighting_1.GlobalShadows = true
            TextLabel_9.TextColor3 = Color3.new(0, 1, 0)
            TextLabel_9.Text = "ON"
        end

        updshadows(Information_4.Value)
        Settings_8.MouseButton1Click:Connect(function() -- line: 9947
            -- upvalues:
            --  [1] v3416 (ref)
            --  [2] updshadows (copy)
            --  [3] MainEvent (copy)

            local v3420 = if not v3416 then 1 else 0
            updshadows(v3420)
            MainEvent:FireServer("UpdateShadow", v3420)
        end)
    end
    Settings_8 = Crew.Settings.dmex.ScrollingFrame.ScreenShake.Stuff.TextButton
    do
        local TextLabel_10 = Settings_8.TextLabel
        local v3424 = if DataFolder:WaitForChild("Information"):FindFirstChild("ShakeEffect").Value ~= 1 then false else true

        function Information_4() --[[ updateShakeFrame ]] -- line: 9964
            -- upvalues:
            --  [1] v3424 (ref)
            --  [2] TextLabel_10 (copy)

            if v3424 then
                TextLabel_10.Text = "ON"
                TextLabel_10.TextColor3 = Color3.new(0, 1, 0)

                return
            end

            TextLabel_10.Text = "OFF"
            TextLabel_10.TextColor3 = Color3.new(1, 0, 0)
        end

        Information_4()
        Settings_8.MouseButton1Down:Connect(function() -- line: 9976
            -- upvalues:
            --  [1] v3424 (ref)
            --  [2] MainEvent (copy)
            --  [3] TextLabel_10 (copy)

            v3424 = not v3424
            MainEvent:FireServer("UpdateShakeEffect", if not v3424 then 0 else 1)

            if v3424 then
                TextLabel_10.Text = "ON"
                TextLabel_10.TextColor3 = Color3.new(0, 1, 0)

                return
            end

            TextLabel_10.Text = "OFF"
            TextLabel_10.TextColor3 = Color3.new(1, 0, 0)
        end)
    end
    Settings_8 = Crew.Settings.dmex.ScrollingFrame.Raining.Stuff.TextButton
    local TextLabel_11 = Settings_8.TextLabel
    Information_4 = Crew.Settings.dmex.ScrollingFrame.Raining.Stuff.SoundButton
    local v3433 = Information_4.TextLabel
    local Settings_11 = Crew.Settings.dmex.ScrollingFrame.Snowing.Stuff.TextButton
    local TextLabel_12 = Settings_11.TextLabel
    local Raining = DataFolder:WaitForChild("Information"):FindFirstChild("Raining")

    local function HasFlag(arg514, arg515) -- line: 10001
        return if bit32.band(arg514, arg515) ~= arg515 then false else true
    end

    local v3438 = HasFlag(Raining.Value, 1)
    local v3440 = HasFlag(Raining.Value, 2)
    local v3442 = HasFlag(Raining.Value, 4)

    local _ = function() --[[ GetCombinedValue ]] -- line: 10009
        -- upvalues:
        --  [1] v3438 (ref)
        --  [2] v3440 (ref)
        --  [3] v3442 (ref)

        local v3444 = 0

        if v3438 then
            v3444 = bit32.bor(v3444, 1)
        end

        if v3440 then
            v3444 = bit32.bor(v3444, 2)
        end

        if v3442 then
            v3444 = bit32.bor(v3444, 4)
        end

        return v3444
    end

    function Raining() --[[ UpdateRainFrame ]] -- line: 10017
        -- upvalues:
        --  [1] v3438 (ref)
        --  [2] TextLabel_11 (copy)

        if v3438 then
            TextLabel_11.Text = "ON"
            TextLabel_11.TextColor3 = Color3.new(0, 1, 0)

            return
        end

        TextLabel_11.Text = "OFF"
        TextLabel_11.TextColor3 = Color3.new(1, 0, 0)
    end

    function HasFlag() --[[ UpdateRainSoundFrame ]] -- line: 10027
        -- upvalues:
        --  [1] v3440 (ref)
        --  [2] v3433 (copy)

        if v3440 then
            v3433.Text = "SOUND: ON"
            v3433.TextColor3 = Color3.new(0, 1, 0)

            return
        end

        v3433.Text = "SOUND: OFF"
        v3433.TextColor3 = Color3.new(1, 0, 0)
    end

    do
        local function UpdateSnowFrame() -- line: 10037
            -- upvalues:
            --  [1] v3442 (ref)
            --  [2] TextLabel_12 (copy)

            if v3442 then
                TextLabel_12.Text = "ON"
                TextLabel_12.TextColor3 = Color3.new(0, 1, 0)

                return
            end

            TextLabel_12.Text = "OFF"
            TextLabel_12.TextColor3 = Color3.new(1, 0, 0)
        end

        Raining()
        HasFlag()
        UpdateSnowFrame()
    end
    Settings_8.MouseButton1Down:Connect(function() -- line: 10051
        -- upvalues:
        --  [1] v3438 (ref)
        --  [2] v3442 (ref)
        --  [3] MainEvent (copy)
        --  [4] v3440 (ref)
        --  [5] TextLabel_11 (copy)
        --  [6] TextLabel_12 (copy)

        v3438 = not v3438

        if v3438 then
            v3442 = false
        end

        local v3454 = 0
        local v3455 = MainEvent

        if v3438 then
            v3454 = bit32.bor(v3454, 1)
        end

        if v3440 then
            v3454 = bit32.bor(v3454, 2)
        end

        if v3442 then
            v3454 = bit32.bor(v3454, 4)
        end

        v3455:FireServer("UpdateRaining", v3454)

        if v3438 then
            TextLabel_11.Text = "ON"
            TextLabel_11.TextColor3 = Color3.new(0, 1, 0)
        else
            TextLabel_11.Text = "OFF"
            TextLabel_11.TextColor3 = Color3.new(1, 0, 0)
        end

        if v3442 then
            TextLabel_12.Text = "ON"
            TextLabel_12.TextColor3 = Color3.new(0, 1, 0)

            return
        end

        TextLabel_12.Text = "OFF"
        TextLabel_12.TextColor3 = Color3.new(1, 0, 0)
    end)
    Settings_11.MouseButton1Down:Connect(function() -- line: 10061
        -- upvalues:
        --  [1] v3442 (ref)
        --  [2] v3438 (ref)
        --  [3] MainEvent (copy)
        --  [4] v3440 (ref)
        --  [5] TextLabel_11 (copy)
        --  [6] TextLabel_12 (copy)

        v3442 = not v3442

        if v3442 then
            v3438 = false
        end

        local v3461 = 0
        local v3462 = MainEvent

        if v3438 then
            v3461 = bit32.bor(v3461, 1)
        end

        if v3440 then
            v3461 = bit32.bor(v3461, 2)
        end

        if v3442 then
            v3461 = bit32.bor(v3461, 4)
        end

        v3462:FireServer("UpdateRaining", v3461)

        if v3438 then
            TextLabel_11.Text = "ON"
            TextLabel_11.TextColor3 = Color3.new(0, 1, 0)
        else
            TextLabel_11.Text = "OFF"
            TextLabel_11.TextColor3 = Color3.new(1, 0, 0)
        end

        if v3442 then
            TextLabel_12.Text = "ON"
            TextLabel_12.TextColor3 = Color3.new(0, 1, 0)

            return
        end

        TextLabel_12.Text = "OFF"
        TextLabel_12.TextColor3 = Color3.new(1, 0, 0)
    end)
    Information_4.MouseButton1Down:Connect(function() -- line: 10071
        -- upvalues:
        --  [1] v3440 (ref)
        --  [2] MainEvent (copy)
        --  [3] v3438 (ref)
        --  [4] v3442 (ref)
        --  [5] v3433 (copy)

        v3440 = not v3440
        local v3468 = 0
        local v3469 = MainEvent

        if v3438 then
            v3468 = bit32.bor(v3468, 1)
        end

        if v3440 then
            v3468 = bit32.bor(v3468, 2)
        end

        if v3442 then
            v3468 = bit32.bor(v3468, 4)
        end

        v3469:FireServer("UpdateRaining", v3468)

        if v3440 then
            v3433.Text = "SOUND: ON"
            v3433.TextColor3 = Color3.new(0, 1, 0)

            return
        end

        v3433.Text = "SOUND: OFF"
        v3433.TextColor3 = Color3.new(1, 0, 0)
    end)
    Settings_8 = Crew.Settings.dmex.ScrollingFrame.Seat.Stuff.TextButton
    do
        local TextLabel_13 = Settings_8.TextLabel
        v3433 = if DataFolder:WaitForChild("Information"):FindFirstChild("Sitting").Value ~= 0 then false else true

        local function UpdateSitData() -- line: 10084
            -- upvalues:
            --  [1] v3433 (ref)
            --  [2] TextLabel_13 (copy)
            --  [3] Humanoid (copy)

            if v3433 then
                TextLabel_13.Text = "ON"
                TextLabel_13.TextColor3 = Color3.new(0, 1, 0)
                Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)

                return
            end

            TextLabel_13.Text = "OFF"
            TextLabel_13.TextColor3 = Color3.new(1, 0, 0)
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
        end

        UpdateSitData()
        Settings_8.MouseButton1Down:Connect(function() -- line: 10097
            -- upvalues:
            --  [1] v3433 (ref)
            --  [2] MainEvent (copy)
            --  [3] UpdateSitData (copy)

            v3433 = not v3433
            MainEvent:FireServer("UpdateSitting", if not v3433 then 1 else 0)
            UpdateSitData()
        end)
    end
    Settings_8 = Crew.Settings.dmex.ScrollingFrame.Mask.Stuff.TextButton
    do
        local TextLabel_14 = Settings_8.TextLabel
        local v3483 = if DataFolder:WaitForChild("Information"):FindFirstChild("Masking").Value ~= 1 then false else true

        function Information_4() --[[ UpdateMaskData ]] -- line: 10110
            -- upvalues:
            --  [1] v3483 (ref)
            --  [2] TextLabel_14 (copy)

            if v3483 then
                TextLabel_14.Text = "ON"
                TextLabel_14.TextColor3 = Color3.new(0, 1, 0)

                return
            end

            TextLabel_14.Text = "OFF"
            TextLabel_14.TextColor3 = Color3.new(1, 0, 0)
        end

        Information_4()
        Settings_8.MouseButton1Down:Connect(function() -- line: 10121
            -- upvalues:
            --  [1] v3483 (ref)
            --  [2] MainEvent (copy)
            --  [3] TextLabel_14 (copy)

            v3483 = not v3483
            MainEvent:FireServer("UpdateMasking", if not v3483 then 0 else 1)

            if v3483 then
                TextLabel_14.Text = "ON"
                TextLabel_14.TextColor3 = Color3.new(0, 1, 0)

                return
            end

            TextLabel_14.Text = "OFF"
            TextLabel_14.TextColor3 = Color3.new(1, 0, 0)
        end)
        Settings_8 = RegisterMainEventHandler
        Settings_8({ "AutoMaskDenied" }, function(arg516) -- line: 10127
            -- upvalues:
            --  [1] v3483 (ref)
            --  [2] TextLabel_14 (copy)

            if arg516 == "AutoMaskDenied" then
                v3483 = not v3483

                if v3483 then
                    TextLabel_14.Text = "ON"
                    TextLabel_14.TextColor3 = Color3.new(0, 1, 0)

                    return
                end

                TextLabel_14.Text = "OFF"
                TextLabel_14.TextColor3 = Color3.new(1, 0, 0)
            end
        end)
    end
    Settings_8 = Crew.Settings.dmex.ScrollingFrame.Knife.Stuff.TextButton
    do
        local TextLabel_15 = Settings_8.TextLabel
        local v3497 = "Information"
        Information_4 = DataFolder:WaitForChild(v3497)
        v3497 = "KnifeToggle"
        Information_4 = Information_4:FindFirstChild(v3497)
        v3497 = Information_4.Value
        KnaifoStatusas = if v3497 ~= 0 then false else true

        function Information_4() --[[ UpdateKnaifoStatusa ]] -- line: 10141
            -- upvalues:
            --  [1] TextLabel_15 (copy)

            if KnaifoStatusas then
                TextLabel_15.Text = "ON"
                TextLabel_15.TextColor3 = Color3.new(0, 1, 0)

                return
            end

            TextLabel_15.Text = "OFF"
            TextLabel_15.TextColor3 = Color3.new(1, 0, 0)
        end

        Information_4()

        function Information_4() -- line: 10153
            -- upvalues:
            --  [1] MainEvent (copy)
            --  [2] TextLabel_15 (copy)

            KnaifoStatusas = not KnaifoStatusas
            MainEvent:FireServer("KnifeToggle", if not KnaifoStatusas then 1 else 0)

            if KnaifoStatusas then
                TextLabel_15.Text = "ON"
                TextLabel_15.TextColor3 = Color3.new(0, 1, 0)

                return
            end

            TextLabel_15.Text = "OFF"
            TextLabel_15.TextColor3 = Color3.new(1, 0, 0)
        end

        Settings_8.MouseButton1Down:Connect(Information_4)
        Settings_8 = Crew.Settings.dmex.ScrollingFrame.Fog.Stuff.TextButton
        local Settings_15 = Crew.Settings.dmex.ScrollingFrame.Fog.Stuff.TextButton.TextLabel
        v3497 = if LocalPlayer:WaitForChild("DataFolder"):WaitForChild("Information"):FindFirstChild(
            "FogSave"
        ).Value ~= 1 then false else true

        function Information_4(arg517) --[[ SetFog ]] -- line: 10168
            -- upvalues:
            --  [1] v3497 (ref)
            --  [2] Lighting_1 (copy)
            --  [3] Settings_15 (copy)

            v3497 = arg517

            if arg517 then
                Lighting_1.FogEnd = 700
                Settings_15.Text = "ON"
                Settings_15.TextColor3 = Color3.new(0, 1, 0)

                return
            end

            Lighting_1.FogEnd = 1000000
            Settings_15.Text = "OFF"
            Settings_15.TextColor3 = Color3.new(1, 0, 0)
        end

        Information_4(v3497)
        Settings_8.MouseButton1Click:Connect(function() -- line: 10183
            -- upvalues:
            --  [1] v3497 (ref)
            --  [2] Lighting_1 (copy)
            --  [3] Settings_15 (copy)
            --  [4] MainEvent (copy)

            local v3514 = not v3497
            v3497 = v3514

            if v3514 then
                Lighting_1.FogEnd = 700
                Settings_15.Text = "ON"
                Settings_15.TextColor3 = Color3.new(0, 1, 0)
            else
                Lighting_1.FogEnd = 1000000
                Settings_15.Text = "OFF"
                Settings_15.TextColor3 = Color3.new(1, 0, 0)
            end

            MainEvent:FireServer("UpdateFogSave", if not v3514 then 0 else 1)
        end)
    end
    Settings_8 = LocalPlayer:WaitForChild("DataFolder"):WaitForChild("Information")
    local v3520 = "Drakonas"
    do
        local v3521 = Settings_8:WaitForChild(v3520)
        local Warning = LocalPlayer.PlayerGui:WaitForChild("MainScreenGui"):WaitForChild("Warning")

        if v3521.Value == 1 and not _G.DrakonasWarningShown then
            v3520 = true
            _G.DrakonasWarningShown = v3520
            Warning.Visible = true

            local function v3525() -- line: 10202
                -- upvalues:
                --  [1] Warning (copy)

                Warning.Visible = false
            end

            Warning.Understand.Activated:Connect(v3525)
        end
    end
    do
        local Settings_16 = Crew.Settings.dmex.ScrollingFrame.HitSound.Stuff.customID
        v3520 = "DataFolder"
        local v3526 = LocalPlayer:WaitForChild(v3520)
        v3520 = "Information"
        v3526 = v3526:WaitForChild(v3520)
        v3526 = v3526.GunHitSoundID
        local HitSoundPresets = Crew.Settings.HitSoundPresets
        v3520 = HitSoundPresets.ScrollingFrame
        local v3527 = false
        local t_718 = {}
        local PresetTemplate1 = v3520.PresetTemplate1.Button
        t_718[PresetTemplate1] = "rbxassetid://98902148347069"
        PresetTemplate1 = v3520.PresetTemplate2.Button
        t_718[PresetTemplate1] = "rbxassetid://111255058298161"
        PresetTemplate1 = v3520.PresetTemplate3.Button
        t_718[PresetTemplate1] = "rbxassetid://88742978268280"
        PresetTemplate1 = v3520.PresetTemplate4.Button
        t_718[PresetTemplate1] = "rbxassetid://134403801229147"
        PresetTemplate1 = v3520.PresetTemplate5.Button
        t_718[PresetTemplate1] = "rbxassetid://104351162885499"
        PresetTemplate1 = v3520.PresetTemplate6.Button
        t_718[PresetTemplate1] = "rbxassetid://88680952850555"
        PresetTemplate1 = v3520.PresetTemplate7.Button
        t_718[PresetTemplate1] = "rbxassetid://119451445539938"
        PresetTemplate1 = v3520.PresetTemplate8.Button
        t_718[PresetTemplate1] = "rbxassetid://116857123702686"
        PresetTemplate1 = v3520.PresetTemplate9.Button
        t_718[PresetTemplate1] = "rbxassetid://103138037609506"

        function v3520(arg518) --[[ ShowStatus ]] -- line: 10231
            -- upvalues:
            --  [1] Settings_16 (copy)
            --  [2] v3526 (copy)

            Settings_16.Text = arg518
            task.delay(2, function() -- line: 10233
                -- upvalues:
                --  [1] Settings_16 (ref)
                --  [2] arg518 (copy)
                --  [3] v3526 (ref)

                if Settings_16.Text == arg518 then
                    local v3537 = Settings_16
                    local v3538 = if v3526.Value == 98902148347069 then "" else v3526.Value or ""
                    v3537.Text = tostring(v3538)
                end
            end)
        end

        local function ValidateSound(arg519, arg520) -- line: 10240
            local Sound = Instance.new("Sound")
            Sound.SoundId = arg519
            Sound.Volume = 0
            Sound.Parent = workspace.CurrentCamera
            local v3539 = false

            local _ = function(arg521) --[[ Finish ]] -- line: 10247
                -- upvalues:
                --  [1] v3539 (ref)
                --  [2] Sound (copy)
                --  [3] arg520 (copy)

                if v3539 then
                    return
                end

                v3539 = true
                Sound:Destroy()
                arg520(arg521)
            end

            local LoadedConnection = nil
            LoadedConnection = Sound.Loaded:Connect(function(arg522) -- line: 10255
                -- upvalues:
                --  [1] LoadedConnection (ref)
                --  [2] v3539 (ref)
                --  [3] Sound (copy)
                --  [4] arg520 (copy)

                LoadedConnection:Disconnect()

                if v3539 then
                    return
                end

                v3539 = true
                Sound:Destroy()
                arg520(arg522)
            end)

            if Sound.IsLoaded then
                LoadedConnection:Disconnect()

                if not v3539 then
                    v3539 = true
                    Sound:Destroy()
                    arg520(true)
                end

                return
            end

            task.delay(5, function() -- line: 10266
                -- upvalues:
                --  [1] v3539 (ref)
                --  [2] Sound (copy)
                --  [3] arg520 (copy)

                if v3539 then
                    return
                end

                v3539 = true
                Sound:Destroy()
                arg520(false)
            end)
        end

        local function SetHitSoundID(arg523) -- line: 10269
            -- upvalues:
            --  [1] v3527 (ref)
            --  [2] Settings_16 (copy)
            --  [3] MainEvent (copy)
            --  [4] v3526 (copy)
            --  [5] ValidateSound (copy)

            if v3527 then
                return
            end

            if arg523 == "" then
                Settings_16.Text = ""
                MainEvent:FireServer("UpdateGunHitSoundID", 98902148347069)

                return
            end

            local v3541 = arg523:match("%d+")

            if not v3541 then
                Settings_16.Text = "Error"
                local v3542 = "Error"
                task.delay(2, function() -- line: 10233
                    -- upvalues:
                    --  [1] Settings_16 (ref)
                    --  [2] v3542 (copy)
                    --  [3] v3526 (ref)

                    if Settings_16.Text == v3542 then
                        local v3543 = Settings_16
                        local v3544 = if v3526.Value == 98902148347069 then "" else v3526.Value or ""
                        v3543.Text = tostring(v3544)
                    end
                end)

                return
            end

            v3527 = true
            Settings_16.TextEditable = false
            Settings_16.Text = "Checking..."
            ValidateSound("rbxassetid://" .. v3541, function(arg524) -- line: 10286
                -- upvalues:
                --  [1] v3527 (ref)
                --  [2] Settings_16 (ref)
                --  [3] MainEvent (ref)
                --  [4] v3541 (copy)
                --  [5] v3526 (ref)

                v3527 = false
                Settings_16.TextEditable = true

                if arg524 then
                    MainEvent:FireServer("UpdateGunHitSoundID", (tonumber(v3541)))
                    Settings_16.Text = "Applied"
                    local v3546 = "Applied"
                    task.delay(2, function() -- line: 10233
                        -- upvalues:
                        --  [1] Settings_16 (ref)
                        --  [2] v3546 (copy)
                        --  [3] v3526 (ref)

                        if Settings_16.Text == v3546 then
                            local v3547 = Settings_16
                            local v3548 = if v3526.Value == 98902148347069 then "" else v3526.Value or ""
                            v3547.Text = tostring(v3548)
                        end
                    end)

                    return
                end

                Settings_16.Text = "Error"
                local v3549 = "Error"
                task.delay(2, function() -- line: 10233
                    -- upvalues:
                    --  [1] Settings_16 (ref)
                    --  [2] v3549 (copy)
                    --  [3] v3526 (ref)

                    if Settings_16.Text == v3549 then
                        local v3550 = Settings_16
                        local v3551 = if v3526.Value == 98902148347069 then "" else v3526.Value or ""
                        v3550.Text = tostring(v3551)
                    end
                end)
            end)
        end

        Crew.Settings.dmex.ScrollingFrame.HitSound.Stuff.presets.Activated:Connect(function() -- line: 10298
            -- upvalues:
            --  [1] HitSoundPresets (copy)

            HitSoundPresets.Visible = not HitSoundPresets.Visible
        end)
        local v3553 = pairs
        local v3554 = t_718

        for key_189, val_170 in v3553(v3554) do
            key_189.Activated:Connect(function() -- line: 10303
                -- upvalues:
                --  [1] SetHitSoundID (copy)
                --  [2] val_170 (copy)

                SetHitSoundID(val_170)
            end)
        end

        local Value_31 = v3526.Value

        if not Value_31 or Value_31 == 0 or Value_31 == 98902148347069 then
            Settings_16.Text = ""
        else
            Settings_16.Text = tostring(Value_31)
        end

        Settings_16.FocusLost:Connect(function(arg525) -- line: 10313
            -- upvalues:
            --  [1] SetHitSoundID (copy)
            --  [2] Settings_16 (copy)

            if arg525 then
                SetHitSoundID(Settings_16.Text)
            end
        end)
    end
    do
        local Settings_18 = Crew.Settings.FogColor.FogColorWheel
        local MouseButton1Down_8 = Settings_18.MouseButton1Down

        function v3520() -- line: 10321
            -- upvalues:
            --  [1] UserInputService (copy)
            --  [2] v10 (ref)
            --  [3] MainEvent (copy)
            --  [4] BodyEffects (copy)
            --  [5] Satchel_m (copy)
            --  [6] RunService (copy)
            --  [7] mouse (copy)
            --  [8] Settings_18 (copy)
            --  [9] Lighting_1 (copy)
            --  [10] DataFolder (copy)

            local v3556 = nil
            local RenderSteppedConnection_2 = nil
            local InputEndedConnection_1 = nil
            InputEndedConnection_1 = UserInputService.InputEnded:Connect(function(
                input_2: InputObject
            ) -- line: 10324
                -- upvalues:
                --  [1] RenderSteppedConnection_2 (ref)
                --  [2] InputEndedConnection_1 (ref)
                --  [3] v10 (ref)
                --  [4] v3556 (ref)
                --  [5] MainEvent (ref)
                --  [6] BodyEffects (ref)
                --  [7] Satchel_m (ref)

                if
                    input_2.UserInputType == Enum.UserInputType.MouseButton1
                    or input_2.UserInputType == Enum.UserInputType.Touch
                then
                    RenderSteppedConnection_2:Disconnect()
                    InputEndedConnection_1:Disconnect()
                    v10 = false

                    if v3556 then
                        MainEvent:FireServer("SetColor", v3556)
                    end

                    if BodyEffects["K.O"].Value ~= true then
                        Satchel_m:SetBackpackEnabled(true)
                    end
                end
            end)
            RenderSteppedConnection_2 = RunService.RenderStepped:Connect(function() -- line: 10338
                -- upvalues:
                --  [1] Satchel_m (ref)
                --  [2] v10 (ref)
                --  [3] mouse (ref)
                --  [4] Settings_18 (ref)
                --  [5] Lighting_1 (ref)
                --  [6] DataFolder (ref)
                --  [7] v3556 (ref)

                Satchel_m:SetBackpackEnabled(false)
                v10 = true
                local v3559 = Vector2.new(mouse.X, mouse.Y) - Settings_18.AbsolutePosition - Settings_18.AbsoluteSize / 2
                local minimum_9 = math.min(v3559.Magnitude, Settings_18.AbsoluteSize.X / 2)
                local v3560 = v3559.Unit * minimum_9
                Settings_18.Picker.Position = UDim2.new(0.5, v3560.X, 0.5, v3560.Y)
                local color_25 = Color3.fromHSV(
                    (3.141592653589793 + math.atan2(-v3560.Y, v3560.X)) / 6.283185307179586,
                    minimum_9 * 2 / Settings_18.AbsoluteSize.X,
                    1
                )
                Lighting_1.FogColor = color_25

                if DataFolder.Information.FogSave.Value == 1 then
                    Lighting_1.FogEnd = 1200
                end

                Settings_18:FindFirstChild("ColorDisplay").BackgroundColor3 = color_25
                v3556 = color_25
            end)
        end

        MouseButton1Down_8:Connect(v3520)
        MouseButton1Down_8 = Crew.Settings.FogChanger.sigma

        local function v3562() -- line: 10361
            -- upvalues:
            --  [1] Lighting_1 (copy)
            --  [2] DataFolder (copy)
            --  [3] MainEvent (copy)

            Lighting_1.FogColor = Color3.fromRGB(100, 87, 72)

            if DataFolder.Information.FogSave.Value == 1 then
                Lighting_1.FogEnd = 700
            end

            MainEvent:FireServer("ResetFogColor")
        end

        MouseButton1Down_8.MouseButton1Click:Connect(v3562)
        MouseButton1Down_8 = Crew.Settings.dmex.ScrollingFrame.ColorCorrec.Stuff.more
        v3520 = Crew.Settings.dmex.ScrollingFrame.ColorCorrec.Stuff.reset
        local v3563 = 0.1
        v3562 = DataFolder.Information.ColorCorrec

        local function updateColorCorrection(arg527) -- line: 10376
            -- upvalues:
            --  [1] Lighting_1 (copy)
            --  [2] v3563 (ref)

            Lighting_1.ColorCorrection.Saturation = arg527
            v3563 = arg527
        end

        local v3564 = updateColorCorrection
        updateColorCorrection = Crew.Settings.dmex.ScrollingFrame.ColorCorrec.Stuff.less
        v3564(v3562.Value)

        function modifySaturation(arg528) -- line: 10383
            -- upvalues:
            --  [1] v3563 (ref)
            --  [2] Lighting_1 (copy)
            --  [3] MainEvent (copy)

            local clampedValue_56 = math.clamp(v3563 + arg528, -1, 1)
            Lighting_1.ColorCorrection.Saturation = clampedValue_56
            v3563 = clampedValue_56
            MainEvent:FireServer("ColorCorrec", clampedValue_56)
        end

        function resetValues() -- line: 10389
            -- upvalues:
            --  [1] Lighting_1 (copy)
            --  [2] v3563 (ref)
            --  [3] MainEvent (copy)

            Lighting_1.ColorCorrection.Saturation = 0.1
            v3563 = 0.1
            MainEvent:FireServer("ColorCorrec", 0.1)
        end

        updateColorCorrection.MouseButton1Click:Connect(function() -- line: 10394
            modifySaturation(-0.1)
        end)
        MouseButton1Down_8.MouseButton1Click:Connect(function() -- line: 10398
            modifySaturation(0.1)
        end)
    end
    v3520.MouseButton1Click:Connect(function() -- line: 10402
        resetValues()
    end)
    local Settings_21 = Crew.Settings.dmex.ScrollingFrame.Shaders.Stuff.TextButton
    local TextLabel_16 = Settings_21.TextLabel
    local Shaders = LocalPlayer:WaitForChild("DataFolder"):WaitForChild("Information"):FindFirstChild(
        "Shaders"
    )
    v3520 = false
    local v3569 = false
    local t_719 = {}
    local t_720 = {}
    local v3570 = nil
    local Material = Enum.Material
    local t_721 = {
        Wood = { Material.Wood, 0.05, 0.2 },
        WoodPlanks = { Material.Wood, 0.05, 0.2 },
        Metal = { Material.Metal, 0.15, 0.4 },
        SmoothMetal = { Material.Metal, 0.15, 0.4 },
        Glass = { Material.Glass, 0.2, 0.5, true },
        Concrete = { Material.Concrete, 0.03, 0.1 },
        Plastic = { Material.Plastic, 0.1, 0.3 },
        SmoothPlastic = { Material.Plastic, 0.1, 0.3 },
        Marble = { Material.Slate, 0.05, 0.15 },
        Stone = { Material.Slate, 0.05, 0.15 }
    }
    local t_732 = { Material.SmoothPlastic, 0.1, 0.25 }
    local t_733 = {
        "Brightness",
        "GlobalShadows",
        "OutdoorAmbient",
        "EnvironmentDiffuseScale",
        "EnvironmentSpecularScale",
        "ShadowSoftness",
        "Ambient",
        "ClockTime",
        "GeographicLatitude",
        "FogColor",
        "FogEnd",
        "FogStart"
    }

    local _ = function() --[[ SaveLighting ]] -- line: 10444
        -- upvalues:
        --  [1] t_733 (copy)
        --  [2] t_719 (copy)
        --  [3] Lighting_1 (copy)

        for _, val_171 in ipairs(t_733) do
            t_719[val_171] = Lighting_1[val_171]
        end
    end

    _ = function() --[[ RestoreLighting ]] -- line: 10450
        -- upvalues:
        --  [1] t_719 (copy)
        --  [2] Lighting_1 (copy)

        for key_191, val_172 in pairs(t_719) do
            Lighting_1[key_191] = val_172
        end
    end

    _ = function(arg529, arg530) --[[ GetOrCreate ]] -- line: 10456
        -- upvalues:
        --  [1] Lighting_1 (copy)

        local v3594 = Lighting_1:FindFirstChild(arg530)

        if v3594 then
            if v3594.ClassName == arg529 then
                return v3594
            end

            v3594:Destroy()
        end

        local v3595 = Instance.new(arg529)
        v3595.Name = arg530
        v3595.Parent = Lighting_1

        return v3595
    end

    _ = function() --[[ ApplyShaders ]] -- line: 10468
        -- upvalues:
        --  [1] Lighting_1 (copy)

        local ShaderEffect = Lighting_1:FindFirstChild("ShaderEffect")
        local ColorCorrectionEffect_4
        local v3596

        if ShaderEffect then
            if ShaderEffect.ClassName == "ColorCorrectionEffect" then
                v3596 = ShaderEffect
            else
                ShaderEffect:Destroy()
                ColorCorrectionEffect_4 = Instance.new("ColorCorrectionEffect")
                ColorCorrectionEffect_4.Name = "ShaderEffect"
                ColorCorrectionEffect_4.Parent, v3596 = Lighting_1, ColorCorrectionEffect_4
            end
        else
            ColorCorrectionEffect_4 = Instance.new("ColorCorrectionEffect")
            ColorCorrectionEffect_4.Name = "ShaderEffect"
            ColorCorrectionEffect_4.Parent, v3596 = Lighting_1, ColorCorrectionEffect_4
        end

        v3596.Brightness = 0.02
        v3596.Contrast = 0.15
        v3596.Saturation = 0.2
        v3596.TintColor = Color3.new(1, 0.98, 0.95)
        local ShaderEffect_1 = Lighting_1:FindFirstChild("ShaderEffect")
        local BloomEffect

        if ShaderEffect_1 then
            if ShaderEffect_1.ClassName == "BloomEffect" then
                v3596 = ShaderEffect_1
            else
                ShaderEffect_1:Destroy()
                BloomEffect = Instance.new("BloomEffect")
                BloomEffect.Name = "ShaderEffect"
                BloomEffect.Parent, v3596 = Lighting_1, BloomEffect
            end
        else
            BloomEffect = Instance.new("BloomEffect")
            BloomEffect.Name = "ShaderEffect"
            BloomEffect.Parent, v3596 = Lighting_1, BloomEffect
        end

        v3596.Intensity = 0.15
        v3596.Size = 24
        v3596.Threshold = 0.8
    end

    do
        local function RemoveShaders() -- line: 10481
            -- upvalues:
            --  [1] Lighting_1 (copy)

            for _, child_16 in ipairs(Lighting_1:GetChildren()) do
                if child_16.Name == "ShaderEffect" then
                    child_16:Destroy()
                end
            end
        end

        local t_734 = {}

        local function GetMapParts() -- line: 10493
            -- upvalues:
            --  [1] v3570 (ref)
            --  [2] t_734 (copy)

            if v3570 then
                return v3570
            end

            v3570 = {}
            local MAP = workspace:FindFirstChild("MAP")

            if MAP then
                for _, val_173 in ipairs({ "Map", "Indestructible" }) do
                    local v3598 = MAP:FindFirstChild(val_173)

                    if v3598 then
                        for _, val_174 in ipairs(v3598:GetDescendants()) do
                            if val_174:IsA("BasePart") then
                                v3570[#v3570 + 1] = val_174
                            end
                        end

                        if not t_734[v3598] then
                            t_734[v3598] = true
                            v3598.DescendantAdded:Connect(function() -- line: 10509
                                -- upvalues:
                                --  [1] v3570 (ref)

                                v3570 = nil
                            end)
                            v3598.DescendantRemoving:Connect(function() -- line: 10510
                                -- upvalues:
                                --  [1] v3570 (ref)

                                v3570 = nil
                            end)
                        end
                    end
                end
            end

            return v3570
        end

        local function ApplyToParts(arg531, arg532) -- line: 10518
            -- upvalues:
            --  [1] t_720 (copy)
            --  [2] Material (copy)
            --  [3] t_721 (copy)
            --  [4] t_732 (copy)

            for key_195, val_175 in ipairs(arg531) do
                if val_175 and val_175.Parent then
                    if arg532 and val_175:IsA("MeshPart") and val_175:FindFirstAncestorOfClass(
                        "Accessory"
                    ) then
                        t_720[#t_720 + 1] = {
                            Part = val_175,
                            Material = val_175.Material,
                            Reflectance = val_175.Reflectance
                        }
                        val_175.Material = Material.Glass
                        val_175.Reflectance = math.min(val_175.Reflectance + 0.2, 0.5)
                    elseif val_175:IsA("BasePart") and val_175.Transparency < 0.5 then
                        local v3600 = t_721[val_175.Material.Name] or t_732
                        t_720[#t_720 + 1] = {
                            Part = val_175,
                            Material = val_175.Material,
                            Reflectance = val_175.Reflectance,
                            Transparency = val_175.Transparency
                        }
                        val_175.Material = v3600[1]
                        val_175.Reflectance = math.min(val_175.Reflectance + v3600[2], v3600[3])

                        if v3600[4] then
                            val_175.Transparency = math.min(val_175.Transparency + 0.1, 0.7)
                        end
                    end

                    if key_195 % 250 == 0 then
                        task.wait()
                    end
                end
            end
        end

        local function ApplyToCharacters() -- line: 10554
            -- upvalues:
            --  [1] ApplyToParts (copy)

            local Players_1 = workspace:FindFirstChild("Players")

            if not Players_1 then
                return
            end

            for _, val_176 in ipairs(Players_1:GetChildren()) do
                ApplyToParts(val_176:GetDescendants(), true)
            end
        end

        local function RestoreModel() -- line: 10564
            -- upvalues:
            --  [1] t_720 (copy)

            for _, val_177 in ipairs(t_720) do
                local Part_17 = val_177.Part

                if Part_17 and Part_17.Parent then
                    Part_17.Material = val_177.Material
                    Part_17.Reflectance = val_177.Reflectance

                    if val_177.Transparency then
                        Part_17.Transparency = val_177.Transparency
                    end
                end
            end

            table.clear(t_720)
        end

        local function SetShader(arg533) -- line: 10578
            -- upvalues:
            --  [1] MainEvent (copy)
            --  [2] t_733 (copy)
            --  [3] t_719 (copy)
            --  [4] Lighting_1 (copy)
            --  [5] ApplyToParts (copy)
            --  [6] GetMapParts (copy)
            --  [7] ApplyToCharacters (copy)
            --  [8] TextLabel_16 (copy)
            --  [9] RemoveShaders (copy)
            --  [10] RestoreModel (copy)

            MainEvent:FireServer("UpdateShaders", if not arg533 then 0 else 1)

            if arg533 then
                for _, val_178 in ipairs(t_733) do
                    t_719[val_178] = Lighting_1[val_178]
                end

                local ShaderEffect_2 = Lighting_1:FindFirstChild("ShaderEffect")
                local ColorCorrectionEffect_5
                local v3605

                if ShaderEffect_2 then
                    if ShaderEffect_2.ClassName == "ColorCorrectionEffect" then
                        v3605 = ShaderEffect_2
                    else
                        ShaderEffect_2:Destroy()
                        ColorCorrectionEffect_5 = Instance.new("ColorCorrectionEffect")
                        ColorCorrectionEffect_5.Name = "ShaderEffect"
                        ColorCorrectionEffect_5.Parent, v3605 = Lighting_1, ColorCorrectionEffect_5
                    end
                else
                    ColorCorrectionEffect_5 = Instance.new("ColorCorrectionEffect")
                    ColorCorrectionEffect_5.Name = "ShaderEffect"
                    ColorCorrectionEffect_5.Parent, v3605 = Lighting_1, ColorCorrectionEffect_5
                end

                v3605.Brightness = 0.02
                v3605.Contrast = 0.15
                v3605.Saturation = 0.2
                v3605.TintColor = Color3.new(1, 0.98, 0.95)
                local ShaderEffect_3 = Lighting_1:FindFirstChild("ShaderEffect")
                local BloomEffect_1

                if ShaderEffect_3 then
                    if ShaderEffect_3.ClassName == "BloomEffect" then
                        v3605 = ShaderEffect_3
                    else
                        ShaderEffect_3:Destroy()
                        BloomEffect_1 = Instance.new("BloomEffect")
                        BloomEffect_1.Name = "ShaderEffect"
                        BloomEffect_1.Parent, v3605 = Lighting_1, BloomEffect_1
                    end
                else
                    BloomEffect_1 = Instance.new("BloomEffect")
                    BloomEffect_1.Name = "ShaderEffect"
                    BloomEffect_1.Parent, v3605 = Lighting_1, BloomEffect_1
                end

                v3605.Intensity = 0.15
                v3605.Size = 24
                v3605.Threshold = 0.8
                ApplyToParts(GetMapParts(), false)
                ApplyToCharacters()
                TextLabel_16.Text = "ON"
                TextLabel_16.TextColor3 = Color3.new(0, 1, 0)

                return
            end

            RemoveShaders()

            for key_199, val_179 in pairs(t_719) do
                Lighting_1[key_199] = val_179
            end

            RestoreModel()
            TextLabel_16.Text = "OFF"
            TextLabel_16.TextColor3 = Color3.new(1, 0, 0)
        end

        if Shaders then
            if Shaders.Value == 1 then
                v3520 = true
                SetShader(true)
            end
        end

        Settings_21.MouseButton1Click:Connect(function() -- line: 10604
            -- upvalues:
            --  [1] v3569 (ref)
            --  [2] v3520 (ref)
            --  [3] SetShader (copy)

            if v3569 then
                return
            end

            v3569 = true
            v3520 = not v3520
            SetShader(v3520)
            v3569 = false
        end)
    end
    do
        local v3611 = false
        local Settings_22 = Crew.Settings.dmex.ScrollingFrame.LOWGFX.Stuff.TextButton
        local TextLabel_17 = Settings_22.TextLabel

        local function updateMaterial(arg534) -- line: 10619
            if not _G.Reduce_LagParts then
                repeat
                    task.wait(1)
                until _G.Reduce_LagParts
            end

            for _, val_180 in ipairs(_G.Reduce_LagParts) do
                local v3612 = val_180[1]
                local v3613 = arg534 and Enum.Material.SmoothPlastic or val_180[2]
                v3612.Material = v3613
            end
        end

        local function handleClick() -- line: 10629
            -- upvalues:
            --  [1] v3611 (ref)
            --  [2] TextLabel_17 (copy)
            --  [3] MainEvent (copy)
            --  [4] updateMaterial (copy)

            if v3611 then
                return
            end

            v3611 = true
            _G.Reduce_Lag = not _G.Reduce_Lag
            local ReduceLag = _G.Reduce_Lag
            TextLabel_17.Text = if not ReduceLag then "OFF" else "ON"
            local v3616 = TextLabel_17
            v3616.TextColor3 = ReduceLag and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
            MainEvent:FireServer("UpdateLowGFX", if not ReduceLag then 0 else 1)
            task.spawn(updateMaterial, ReduceLag)
            task.wait(0.2)
            v3611 = false
        end

        local Information_6 = DataFolder.Information
        local v3619 = "LowGFXSave"
        Information_6 = Information_6:FindFirstChild(v3619)
        local v3620 = _G
        v3619 = if Information_6.Value ~= 1 then false else true
        v3620.Reduce_Lag = v3619
        v3619 = _G.Reduce_Lag
        v3620 = if not v3619 then "OFF" else "ON"
        TextLabel_17.Text = v3620
        v3620 = _G.Reduce_Lag and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
        TextLabel_17.TextColor3 = v3620
        v3620 = _G.Reduce_LagInit

        if not v3620 then
            _G.Reduce_LagInit = true
            local task_spawn_2 = task.spawn
            task_spawn_2(updateMaterial, _G.Reduce_Lag)
        end

        Settings_22.MouseButton1Click:Connect(handleClick)
    end
    do
        local Crew_3 = MainScreenGui.Crew.Settings
        local Dmex = Crew_3.dmex.ScrollingFrame
        local Buttons = Crew_3.Tabs.Buttons
        Crew_3 = {
            Game = Dmex.GameTitle,
            Editors = Dmex.EditorTitle,
            Macro = Dmex.MacroTitle,
            Keybinds = Dmex.EmotesTitle,
            Sounds = Dmex.SoundsTitle,
            Environment = Dmex.EnviromentTitle
        }
        local New_102 = TweenInfo.new
        New_102 = New_102(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local v3628 = pairs
        local v3629 = Crew_3

        for key_201, val_181 in v3628(v3629) do
            Buttons[key_201].MouseButton1Click:Connect(function() -- line: 10678
                -- upvalues:
                --  [1] Dmex (copy)
                --  [2] val_181 (copy)
                --  [3] TweenService (copy)
                --  [4] New_102 (copy)

                local t_739 = { CanvasPosition = nil }
                local maximum_6 = math.max(0, Dmex.AbsoluteCanvasSize.Y - Dmex.AbsoluteWindowSize.Y)
                local v3632 = TweenService
                local v3633 = Dmex
                local v3634 = New_102
                t_739.CanvasPosition = Vector2.new(
                    Dmex.CanvasPosition.X,
                    (math.clamp(
                        Dmex.CanvasPosition.Y + (val_181.AbsolutePosition.Y - Dmex.AbsolutePosition.Y),
                        0,
                        maximum_6
                    ))
                )
                v3632:Create(v3633, v3634, t_739):Play()
            end)
        end
    end
    do
        local ToolsEditor = MainScreenGui.ToolsEditor
        local Information_7 = DataFolder.Information:WaitForChild("DisabledTools")
        local CLOSE = MainScreenGui.ToolsEditor.CLOSE
        local Crew_4 = MainScreenGui.Crew.Settings
        local TextButton_3 = Crew_4.dmex.ScrollingFrame.ToolEditor.Stuff.TextButton
        local t_740 = {
            Wallet = "Wallet",
            Mask = "Mask",
            Ham = "[Meat]",
            Hamburger = "[Hamburger]",
            PepperSpray = "[PepperSpray]",
            Scissors = "Scissors",
            SprayCan = "[SprayCan]"
        }
        local t_741 = {}
        t_741[ToolsEditor.Container.Wallet.Stuff.Disable] = "Wallet"
        t_741[ToolsEditor.Container.Mask.Stuff.Disable] = "Mask"
        t_741[ToolsEditor.Container.Ham.Stuff.Disable] = "Ham"
        t_741[ToolsEditor.Container.Hamburger.Stuff.Disable] = "Hamburger"
        t_741[ToolsEditor.Container.CrewSpray.Stuff.Disable] = "SprayCan"
        t_741[ToolsEditor.Container.Scissors.Stuff.Disable] = "Scissors"
        local Backpack_1 = Players.LocalPlayer:WaitForChild("Backpack")

        local _ = function(arg535) --[[ PlayerOwnsThisTool ]] -- line: 10716
            -- upvalues:
            --  [1] t_740 (copy)
            --  [2] Backpack_1 (copy)
            --  [3] Players (copy)

            local v3639 = t_740[arg535]

            if not v3639 then
                return false
            end

            local v3640 = true

            if Backpack_1:FindFirstChild(v3639) == nil then
                v3640 = Players.LocalPlayer.Character

                if v3640 then
                    v3640 = if Players.LocalPlayer.Character:FindFirstChild(v3639) == nil then false else true
                end
            end

            return v3640
        end

        local v3641 = false

        local function RefreshVisibility() -- line: 10724
            -- upvalues:
            --  [1] v3641 (ref)
            --  [2] t_741 (copy)
            --  [3] t_740 (copy)
            --  [4] Backpack_1 (copy)
            --  [5] Players (copy)

            if v3641 then
                return
            end

            v3641 = true
            task.delay(0.2, function() -- line: 10727
                -- upvalues:
                --  [1] v3641 (ref)
                --  [2] t_741 (ref)
                --  [3] t_740 (ref)
                --  [4] Backpack_1 (ref)
                --  [5] Players (ref)

                v3641 = false
                local v3643

                for key_202, val_182 in pairs(t_741) do
                    local v3642 = t_740[val_182]
                    local Parent_3 = key_202.Parent.Parent

                    if not v3642 then
                        v3643 = false
                    else
                        v3643 = true

                        if Backpack_1:FindFirstChild(v3642) == nil then
                            v3643 = Players.LocalPlayer.Character

                            if v3643 then
                                v3643 = if Players.LocalPlayer.Character:FindFirstChild(v3642) == nil then false else true
                            end
                        end
                    end

                    Parent_3.Visible = v3643
                end
            end)
        end

        local function GetDisabledTools() -- line: 10735
            -- upvalues:
            --  [1] Information_7 (copy)
            --  [2] HttpService (copy)

            if Information_7.Value == "" then
                return {}
            end

            local Success_10, Result_10 = pcall(
                HttpService.JSONDecode,
                HttpService,
                Information_7.Value
            )

            return Success_10 and Result_10 or {}
        end

        local _ = function(arg536, _, arg538) --[[ RefreshButton ]] -- line: 10741
            arg536.TextLabel.Text = if not arg538 then "DISABLE" else "ENABLE"
        end

        local function RefreshAllButtons() -- line: 10745
            -- upvalues:
            --  [1] GetDisabledTools (copy)
            --  [2] t_741 (copy)

            local v3646 = GetDisabledTools()

            for key_203, val_183 in pairs(t_741) do
                local v3648 = if not (if v3646[val_183] ~= true then false else true) then "DISABLE" else "ENABLE"
                key_203.TextLabel.Text = v3648
            end
        end

        local v3649 = pairs
        local v3650 = t_741

        for key_204, val_184 in v3649(v3650) do
            key_204.MouseButton1Click:Connect(function() -- line: 10753
                -- upvalues:
                --  [1] val_184 (copy)
                --  [2] t_740 (copy)
                --  [3] Backpack_1 (copy)
                --  [4] Players (copy)
                --  [5] GetDisabledTools (copy)
                --  [6] MainEvent (copy)
                --  [7] HttpService (copy)
                --  [8] key_204 (copy)

                local v3651 = t_740[val_184]
                local v3652

                if not v3651 then
                    v3652 = false
                else
                    v3652 = true

                    if Backpack_1:FindFirstChild(v3651) == nil then
                        v3652 = Players.LocalPlayer.Character

                        if v3652 then
                            v3652 = if Players.LocalPlayer.Character:FindFirstChild(v3651) == nil then false else true
                        end
                    end
                end

                if not v3652 then
                    return
                end

                v3652 = GetDisabledTools()
                v3652[val_184] = not v3652[val_184]
                MainEvent:FireServer("UpdateDisabledTools", HttpService:JSONEncode(v3652))
                local TextLabel_20 = key_204.TextLabel
                local v3654 = if v3652[val_184] then "ENABLE" else "DISABLE"
                TextLabel_20.Text = v3654
            end)
        end

        RefreshAllButtons()
        RefreshVisibility()
        local ChildAddedConnection = Backpack_1.ChildAdded:Connect(RefreshVisibility)
        local ChildRemovedConnection = Backpack_1.ChildRemoved:Connect(RefreshVisibility)
        local v3658 = RefreshAllButtons
        local t_742 = {
            ChildAddedConnection,
            ChildRemovedConnection,
            Information_7:GetPropertyChangedSignal("Value"):Connect(v3658)
        }
        ToolsEditor.Destroying:Connect(function() -- line: 10770
            -- upvalues:
            --  [1] t_742 (copy)

            for _, val_185 in ipairs(t_742) do
                val_185:Disconnect()
            end
        end)
        TextButton_3.MouseButton1Click:Connect(function() -- line: 10776
            -- upvalues:
            --  [1] v3641 (ref)
            --  [2] t_741 (copy)
            --  [3] t_740 (copy)
            --  [4] Backpack_1 (copy)
            --  [5] Players (copy)
            --  [6] Crew_4 (copy)
            --  [7] ToolsEditor (copy)

            if not v3641 then
                v3641 = true
                task.delay(0.2, function() -- line: 10727
                    -- upvalues:
                    --  [1] v3641 (ref)
                    --  [2] t_741 (ref)
                    --  [3] t_740 (ref)
                    --  [4] Backpack_1 (ref)
                    --  [5] Players (ref)

                    v3641 = false
                    local v3660

                    for key_206, val_186 in pairs(t_741) do
                        local v3659 = t_740[val_186]
                        local Parent_4 = key_206.Parent.Parent

                        if not v3659 then
                            v3660 = false
                        else
                            v3660 = true

                            if Backpack_1:FindFirstChild(v3659) == nil then
                                v3660 = Players.LocalPlayer.Character

                                if v3660 then
                                    v3660 = if Players.LocalPlayer.Character:FindFirstChild(v3659) == nil then false else true
                                end
                            end
                        end

                        Parent_4.Visible = v3660
                    end
                end)
            end

            Crew_4.Visible = false
            ToolsEditor.Visible = true
        end)
        CLOSE.MouseButton1Click:Connect(function() -- line: 10782
            -- upvalues:
            --  [1] ToolsEditor (copy)
            --  [2] Crew_4 (copy)

            ToolsEditor.Visible = false
            Crew_4.Visible = true
        end)
        ChildAddedConnection = _G
        ChildAddedConnection.FrameworkEditorsReady = true
        ChildAddedConnection = MainScreenGui:WaitForChild("Crew").Settings.dmex.ScrollingFrame.StompFX.Stuff.TextButton
        local TextLabel_21 = ChildAddedConnection.TextLabel
        local ClientStompsSave = DataFolder:WaitForChild("Information"):WaitForChild(
            "ClientStompsSave"
        )
        local SelfStompsSave = DataFolder:WaitForChild("Information"):WaitForChild("SelfStompsSave")
        local t_743 = { "NONE", "MINE", "ALL" }
        local t_744 = { NONE = nil, MINE = nil, ALL = nil }
        ChildRemovedConnection = Color3.new(1, 0, 0)
        t_744.NONE = ChildRemovedConnection
        ChildRemovedConnection = Color3.new(1, 1, 0)
        t_744.MINE = ChildRemovedConnection
        ChildRemovedConnection = Color3.new(0, 1, 0)
        t_744.ALL = ChildRemovedConnection

        function ChildRemovedConnection() --[[ GetCurrentMode ]] -- line: 10804
            -- upvalues:
            --  [1] ClientStompsSave (copy)
            --  [2] SelfStompsSave (copy)

            return if ClientStompsSave.Value ~= 0 then if SelfStompsSave.Value ~= 0 then "NONE" else "MINE" else "ALL"
        end

        local v3682 = ChildRemovedConnection()
        local v3683 = 0

        function ChildRemovedConnection() --[[ UpdateButton ]] -- line: 10818
            -- upvalues:
            --  [1] TextLabel_21 (copy)
            --  [2] v3682 (ref)
            --  [3] t_744 (copy)

            TextLabel_21.Text = v3682
            TextLabel_21.TextColor3 = t_744[v3682]
        end

        local _ = function(arg539, arg540) --[[ ApplyMode ]] -- line: 10823
            -- upvalues:
            --  [1] v3682 (ref)
            --  [2] ClientStompsSave (copy)
            --  [3] SelfStompsSave (copy)
            --  [4] TextLabel_21 (copy)
            --  [5] t_744 (copy)
            --  [6] MainEvent (copy)

            v3682 = arg539
            local v3684 = if arg539 ~= "ALL" then 1 else 0
            local v3685 = if arg539 ~= "MINE" then 1 else 0
            ClientStompsSave.Value = v3684
            SelfStompsSave.Value = v3685
            local v3686 = _G
            v3686.SelfStomps = arg539 == "MINE"
            TextLabel_21.Text = v3682
            TextLabel_21.TextColor3 = t_744[v3682]

            if arg540 then
                MainEvent:FireServer("UpdateStomps", v3684)
                MainEvent:FireServer("UpdateClientStomps", v3685)
            end
        end

        v3658 = _G
        v3658.SelfStomps = if v3682 ~= "MINE" then false else true
        ChildRemovedConnection()
        ChildAddedConnection.MouseButton1Click:Connect(function() -- line: 10844
            -- upvalues:
            --  [1] v3683 (ref)
            --  [2] t_743 (copy)
            --  [3] v3682 (ref)
            --  [4] ClientStompsSave (copy)
            --  [5] SelfStompsSave (copy)
            --  [6] TextLabel_21 (copy)
            --  [7] t_744 (copy)
            --  [8] MainEvent (copy)

            local now_2 = tick()

            if now_2 - v3683 > 0.1 then
                local v3691 = t_743[(table.find(t_743, v3682) or 1) % #t_743 + 1]
                v3682 = v3691
                local v3692 = if v3691 ~= "ALL" then 1 else 0
                local v3693 = if v3691 ~= "MINE" then 1 else 0
                ClientStompsSave.Value = v3692
                SelfStompsSave.Value = v3693
                local v3694 = _G
                v3694.SelfStomps = v3691 == "MINE"
                TextLabel_21.Text = v3682
                TextLabel_21.TextColor3 = t_744[v3682]
                MainEvent:FireServer("UpdateStomps", v3692)
                MainEvent:FireServer("UpdateClientStomps", v3693)
                v3683 = now_2
            end
        end)
        ChildAddedConnection = MainScreenGui:WaitForChild("Crew").Settings.dmex.ScrollingFrame:WaitForChild(
            "Finishers"
        ).Stuff.TextButton
        local TextLabel_22 = ChildAddedConnection.TextLabel

        function ChildRemovedConnection() --[[ UpdateFinishersButton ]] -- line: 10859
            -- upvalues:
            --  [1] TextLabel_22 (copy)

            local v3697 = TextLabel_22
            v3697.Text = if not _G.SelfFinishers then "ALL" else "MINE"
            local v3699 = TextLabel_22
            v3699.TextColor3 = _G.SelfFinishers and Color3.new(1, 1, 0) or Color3.new(0, 1, 0)
        end

        local v3701 = DataFolder:WaitForChild("Information")
        v3658 = "SelfFinishersSave"
        v3701 = v3701:WaitForChild(v3658)
        local v3703 = _G
        v3658 = if v3701.Value ~= 1 then false else true
        v3703.SelfFinishers = v3658
        ChildRemovedConnection()
        ChildAddedConnection.MouseButton1Click:Connect(function() -- line: 10869
            -- upvalues:
            --  [1] v3701 (copy)
            --  [2] TextLabel_22 (copy)
            --  [3] MainEvent (copy)

            _G.SelfFinishers = not _G.SelfFinishers
            local v3705 = v3701
            v3705.Value = if not _G.SelfFinishers then 0 else 1
            local v3707 = TextLabel_22
            v3707.Text = if not _G.SelfFinishers then "ALL" else "MINE"
            local v3708 = TextLabel_22
            v3708.TextColor3 = _G.SelfFinishers and Color3.new(1, 1, 0) or Color3.new(0, 1, 0)
            MainEvent:FireServer("UpdateSelfFinishers", v3701.Value)
        end)
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        local MacroSpeed = Settings_3.MacroSpeed.TextBox
        local v3711 = DataFolder.Information.MacroSpeed

        if v3711 then
            v3711 = DataFolder.Information.MacroSpeed.Value
        end

        MacroSpeed.Text = v3711
        Settings_3.MacroSpeed.TextBox.FocusLost:Connect(function() -- line: 10881
            -- upvalues:
            --  [1] Settings_3 (ref)
            --  [2] MainEvent (copy)
            --  [3] DataFolder (copy)

            local num_4 = tonumber(Settings_3.MacroSpeed.TextBox.Text)

            if num_4 and rawlen((tostring(num_4))) == 1 and num_4 >= 1 and num_4 <= 5 then
                MainEvent:FireServer("UpdateMacroSpeed", num_4)

                return
            end

            local TextBox = Settings_3.MacroSpeed.TextBox
            TextBox.Text = DataFolder.Information.MacroSpeed and DataFolder.Information.MacroSpeed.Value or ""
        end)
        Crew.BottomLeft.Settings.MouseButton1Click:connect(function() -- line: 10894
            -- upvalues:
            --  [1] Crew (copy)

            Crew.Settings.Visible = not Crew.Settings.Visible
        end)
        local Settings_23 = Crew.Settings.CLOSE

        local function CLOSING() -- line: 10901
            -- upvalues:
            --  [1] Settings_3 (ref)

            Settings_3.Visible = false
        end

        local v3713 = CLOSING
        Settings_23.MouseButton1Click:Connect(v3713)
        Settings_23 = Crew.Settings.dmex.ScrollingFrame.KeepSprint.Stuff.TextButton
        local Settings_25 = Crew.Settings.dmex.ScrollingFrame.KeepSprint.Stuff.TextButton.TextLabel

        function CLOSING(arg541) --[[ UpdateSprintState ]] -- line: 10913
            -- upvalues:
            --  [1] v8 (ref)
            --  [2] Settings_25 (copy)
            --  [3] v42 (ref)

            if arg541 == 1 then
                v8 = true
                Settings_25.TextColor3 = Color3.new(0, 1, 0)
                Settings_25.Text = "ON"
                v42 = true

                return
            end

            v8 = false
            Settings_25.TextColor3 = Color3.new(1, 0, 0)
            Settings_25.Text = "OFF"
            v42 = false
        end

        CLOSING(DataFolder.Information.KeepSprintSave.Value)
        Settings_23.MouseButton1Click:Connect(function() -- line: 10929
            -- upvalues:
            --  [1] v8 (ref)
            --  [2] Settings_25 (copy)
            --  [3] v42 (ref)
            --  [4] MainEvent (copy)

            local v3717 = if v8 then 0 else 1

            if v3717 == 1 then
                v8 = true
                Settings_25.TextColor3 = Color3.new(0, 1, 0)
                Settings_25.Text = "ON"
                v42 = true
            else
                v8 = false
                Settings_25.TextColor3 = Color3.new(1, 0, 0)
                Settings_25.Text = "OFF"
                v42 = false
            end

            MainEvent:FireServer("UpdateKeepSprint", v3717)
        end)

        function Settings_23(
            arg542,
            arg543,
            arg544,
            arg545,
            arg546,
            arg547
        ) --[[ SetupSlider ]] -- line: 10939
            -- upvalues:
            --  [1] MainEvent (copy)
            --  [2] UserInputService (copy)

            local v3721 = false
            arg543.AnchorPoint = Vector2.new(0, 0.5)

            local _ = function(arg548) --[[ getPercent ]] -- line: 10944
                -- upvalues:
                --  [1] arg542 (copy)
                --  [2] arg543 (copy)

                return (math.clamp(
                    (arg548 - arg542.AbsolutePosition.X) / (arg542.AbsoluteSize.X - arg543.AbsoluteSize.X),
                    0,
                    1
                ))
            end

            local function applyPercent(arg549) -- line: 10950
                -- upvalues:
                --  [1] arg542 (copy)
                --  [2] arg543 (copy)
                --  [3] arg544 (copy)
                --  [4] arg545 (copy)
                --  [5] MainEvent (ref)
                --  [6] arg546 (copy)

                arg543.Position = UDim2.new(
                    0,
                    (arg542.AbsoluteSize.X - arg543.AbsoluteSize.X) * arg549,
                    0.5,
                    0
                )

                if arg544 then
                    arg544.Size = UDim2.new(arg549, 0, 1, 0)
                end

                arg545.Text = math.floor(arg549 * 100) .. "%"
                MainEvent:FireServer(arg546, (math.floor(arg549 * 100)))
            end

            arg543.MouseButton1Down:Connect(function() -- line: 10960
                -- upvalues:
                --  [1] v3721 (ref)

                v3721 = true
            end)
            UserInputService.InputChanged:Connect(function(input_3: InputObject) -- line: 10964
                -- upvalues:
                --  [1] v3721 (ref)
                --  [2] applyPercent (copy)
                --  [3] arg542 (copy)
                --  [4] arg543 (copy)

                if not v3721 then
                    return
                end

                if
                    input_3.UserInputType == Enum.UserInputType.MouseMovement
                    or input_3.UserInputType == Enum.UserInputType.Touch
                then
                    applyPercent(
                        (math.clamp(
                            (input_3.Position.X - arg542.AbsolutePosition.X) / (arg542.AbsoluteSize.X - arg543.AbsoluteSize.X),
                            0,
                            1
                        ))
                    )
                end
            end)
            UserInputService.InputEnded:Connect(function(input_4: InputObject) -- line: 10972
                -- upvalues:
                --  [1] v3721 (ref)

                if
                    input_4.UserInputType == Enum.UserInputType.MouseButton1
                    or input_4.UserInputType == Enum.UserInputType.Touch
                then
                    v3721 = false
                end
            end)
            task.defer(function() -- line: 10979
                -- upvalues:
                --  [1] applyPercent (copy)
                --  [2] arg547 (copy)

                applyPercent(arg547 or 1)
            end)
        end

        CLOSING = Crew.Settings.dmex.ScrollingFrame.GunHitSounds.Stuff.Slider
        v3713 = DataFolder.Information:FindFirstChild("GunHitSounds")
        local v3730 = Settings_23
        local v3731 = CLOSING
        local Frame_4 = CLOSING.Frame.TextButton
        local Frame_5 = CLOSING.Frame:FindFirstChild("ImageLabel")
        CLOSING = Crew.Settings.dmex.ScrollingFrame.GunHitSounds.Stuff.Value
        local v3734 = v3713 and v3713.Value or 100
        v3730(
            v3731,
            Frame_4,
            Frame_5,
            CLOSING,
            "UpdateGunHitVolume",
            v3734 / 100
        )
        CLOSING = Crew.Settings.dmex.ScrollingFrame.GunSounds.Stuff.Slider
        v3713 = DataFolder.Information:FindFirstChild("GunShootSounds")
        v3730 = Settings_23
        Settings_23 = CLOSING
        v3731 = CLOSING.Frame.TextButton
        Frame_4 = CLOSING.Frame:FindFirstChild("ImageLabel")
        CLOSING = Crew.Settings.dmex.ScrollingFrame.GunSounds.Stuff.Value
        v3734 = v3713 and v3713.Value or 100
        v3730(
            Settings_23,
            v3731,
            Frame_4,
            CLOSING,
            "UpdateGunShootVolume",
            v3734 / 100
        )
        local Settings_29 = Crew.Settings.dmex.ScrollingFrame.HitMarker.Stuff.TextButton.TextLabel

        function Settings_23(arg552) --[[ UpdateHitMarker ]] -- line: 11012
            -- upvalues:
            --  [1] Settings_29 (copy)

            local v3745 = Settings_29
            v3745.TextColor3 = if arg552 ~= 0 then Color3.new(0, 1, 0) else Color3.new(1, 0, 0) or Color3.new(
                0,
                1,
                0
            )
            local v3747 = Settings_29
            v3747.Text = if arg552 ~= 0 then "ON" else "OFF"
        end

        Settings_23(DataFolder.Information.Hitmarker.Value)

        function Settings_23() -- line: 11019
            -- upvalues:
            --  [1] DataFolder (copy)
            --  [2] Settings_29 (copy)
            --  [3] MainEvent (copy)

            local v3748 = if DataFolder.Information.Hitmarker.Value == 1 then 0 else 1
            local v3749 = Settings_29
            v3749.TextColor3 = if v3748 ~= 0 then Color3.new(0, 1, 0) else Color3.new(1, 0, 0) or Color3.new(
                0,
                1,
                0
            )
            local v3751 = Settings_29
            v3751.Text = if v3748 ~= 0 then "ON" else "OFF"
            MainEvent:FireServer("UpdateHitMarker", v3748)
        end

        Crew.Settings.dmex.ScrollingFrame.HitMarker.Stuff.TextButton.MouseButton1Click:Connect(
            Settings_23
        )
        local Settings_30 = Crew.Settings.dmex.ScrollingFrame.HighlightEnemy.Stuff.TextButton.TextLabel

        function Settings_23(arg553) --[[ UpdateHighlightEnemy ]] -- line: 11031
            -- upvalues:
            --  [1] Settings_30 (copy)

            local v3753 = Settings_30
            v3753.TextColor3 = if arg553 ~= 0 then Color3.new(0, 1, 0) else Color3.new(1, 0, 0) or Color3.new(
                0,
                1,
                0
            )
            local v3755 = Settings_30
            v3755.Text = if arg553 ~= 0 then "ON" else "OFF"
        end

        Settings_23(DataFolder.Information:WaitForChild("HighlightEnemy").Value)

        function Settings_23() -- line: 11038
            -- upvalues:
            --  [1] DataFolder (copy)
            --  [2] Settings_30 (copy)
            --  [3] MainEvent (copy)

            local v3757 = if DataFolder.Information.HighlightEnemy.Value == 1 then 0 else 1
            local v3758 = Settings_30
            v3758.TextColor3 = if v3757 ~= 0 then Color3.new(0, 1, 0) else Color3.new(1, 0, 0) or Color3.new(
                0,
                1,
                0
            )
            local v3760 = Settings_30
            v3760.Text = if v3757 ~= 0 then "ON" else "OFF"
            MainEvent:FireServer("UpdateHighlightEnemy", v3757)
        end

        Crew.Settings.dmex.ScrollingFrame.HighlightEnemy.Stuff.TextButton.MouseButton1Click:Connect(
            Settings_23
        )
        local Settings_31 = Crew.Settings.dmex.ScrollingFrame.DisableTracers.Stuff.TextButton.TextLabel

        function Settings_23(arg554) --[[ UpdateDisableTracers ]] -- line: 11050
            -- upvalues:
            --  [1] Settings_31 (copy)

            local v3762 = Settings_31
            v3762.TextColor3 = if arg554 ~= 0 then Color3.new(0, 1, 0) else Color3.new(1, 0, 0) or Color3.new(
                0,
                1,
                0
            )
            local v3764 = Settings_31
            v3764.Text = if arg554 ~= 0 then "ON" else "OFF"
        end

        CLOSING = "DisableTracers"
        v3713 = DataFolder.Information:FindFirstChild(CLOSING)
        v3730 = Settings_23
        CLOSING = v3713 and v3713.Value or 0
        v3730(CLOSING)
        Crew.Settings.dmex.ScrollingFrame.DisableTracers.Stuff.TextButton.MouseButton1Click:Connect(
            function() -- line: 11058
                -- upvalues:
                --  [1] DataFolder (copy)
                --  [2] Settings_31 (copy)
                --  [3] MainEvent (copy)

                local DisableTracers = DataFolder.Information:FindFirstChild("DisableTracers")

                if not DisableTracers then
                    return
                end

                local v3768 = if DisableTracers.Value == 1 then 0 else 1
                local v3769 = Settings_31
                v3769.TextColor3 = if v3768 ~= 0 then Color3.new(0, 1, 0) else Color3.new(1, 0, 0) or Color3.new(
                    0,
                    1,
                    0
                )
                local v3771 = Settings_31
                v3771.Text = if v3768 ~= 0 then "ON" else "OFF"
                MainEvent:FireServer("UpdateDisableTracers", v3768)
            end
        )
        Settings_23 = Crew.Settings.dmex.ScrollingFrame
        local Settings_34 = Crew.Settings.CustomColorPicker
        local HueWheel = Settings_34.HueWheel
        local LightnessWheel = Settings_34.LightnessWheel
        CLOSING = Settings_34.Preview
        local HitMarkerPreview = CLOSING.HitMarkerPreview
        local Swatch = CLOSING.Swatch
        local UIDragDetector = Settings_34:FindFirstChildOfClass("UIDragDetector")
        local Position_31 = Settings_34.Position
        local MannequinWindow = Settings_34.MannequinWindow
        local t_745 = { HitmarkerColor = nil, ArmorHitmarkerColor = nil, EnemyHighlightColor = nil }
        v3734 = { Title = "HITMARKER COLOR", Default = nil, Button = nil, Group = true }
        CLOSING = Color3.fromRGB(255, 255, 255)
        v3734.Default = CLOSING
        v3734.Button, t_745.HitmarkerColor = Settings_23.HitMarker.Stuff.ColorButton, v3734
        CLOSING = { Title = "ARMOR HITMARKER COLOR", Default = nil, Group = true }
        v3713 = Color3.fromRGB(128, 124, 255)
        CLOSING.Default = v3713
        t_745.ArmorHitmarkerColor = CLOSING
        CLOSING = { Title = "ENEMY HIGHLIGHT COLOR", Default = nil, Button = nil }
        v3713 = Color3.fromRGB(255, 0, 0)
        CLOSING.Default = v3713
        CLOSING.Button, t_745.EnemyHighlightColor = Settings_23.HighlightEnemy.Stuff.ColorButton, CLOSING
        local v3785 = nil
        local v3786 = nil
        local v3787 = 0
        local t_748 = {}
        local v3788 = nil

        local function ComposeColor(arg555) -- line: 11093
            local color_26 = Color3.fromHSV(arg555.Hue, arg555.Sat, 1)

            if arg555.Lightness <= 0.5 then
                return color_26:Lerp(Color3.new(0, 0, 0), (0.5 - arg555.Lightness) * 2)
            end

            return color_26:Lerp(Color3.new(1, 1, 1), (arg555.Lightness - 0.5) * 2)
        end

        local _ = function(arg556) --[[ ColorToState ]] -- line: 11102
            local v3791, v3792, v3793 = arg556:ToHSV()

            return { Hue = v3791, Sat = v3792, Lightness = v3793 < 0.999 and v3793 / 2 or 0.5 }
        end

        _ = function(arg557) --[[ GetSavedColor ]] -- line: 11107
            -- upvalues:
            --  [1] DataFolder (copy)
            --  [2] t_745 (copy)

            local v3795 = DataFolder.Information:FindFirstChild(arg557)

            if v3795 and v3795.Value ~= "" then
                local Success_11, Result_11 = pcall(Color3.fromHex, v3795.Value)

                if Success_11 then
                    return Result_11
                end
            end

            return t_745[arg557].Default
        end

        _ = function() --[[ DestroyMannequin ]] -- line: 11118
            -- upvalues:
            --  [1] v3788 (ref)

            if v3788 then
                v3788:Disconnect()
                v3788 = nil
            end

            local CustomColorPreview = _G.CustomColorPreview
            _G.CustomColorPreview = nil

            if CustomColorPreview then
                CustomColorPreview:Destroy()
            end
        end

        _ = function() --[[ StopDrag ]] -- line: 11130
            -- upvalues:
            --  [1] t_748 (copy)
            --  [2] UIDragDetector (copy)

            for _, val_187 in ipairs(t_748) do
                val_187:Disconnect()
            end

            table.clear(t_748)

            if UIDragDetector then
                UIDragDetector.Enabled = true
            end
        end

        _ = function() --[[ ApplyPreview ]] -- line: 11140
            -- upvalues:
            --  [1] ComposeColor (copy)
            --  [2] v3786 (ref)
            --  [3] Swatch (copy)
            --  [4] HitMarkerPreview (copy)

            local v3796 = ComposeColor(v3786)
            Swatch.BackgroundColor3 = v3796
            HitMarkerPreview.ImageColor3 = v3796
            local CustomColorPreview_1 = _G.CustomColorPreview
            local v3797 = CustomColorPreview_1

            if v3797 then
                v3797 = CustomColorPreview_1:FindFirstChildOfClass("Highlight")
            end

            if v3797 then
                v3797.FillColor = v3796
                v3797.OutlineColor = v3796
            end
        end

        local function RefreshKnobs() -- line: 11152
            -- upvalues:
            --  [1] v3786 (ref)
            --  [2] HueWheel (copy)
            --  [3] LightnessWheel (copy)

            local v3798 = v3786.Hue * 2 * 3.141592653589793 - 3.141592653589793
            local v3799 = v3786.Sat * HueWheel.AbsoluteSize.X / 2
            HueWheel.Picker.Position = UDim2.new(
                0.5,
                math.cos(v3798) * v3799,
                0.5,
                -math.sin(v3798) * v3799
            )
            LightnessWheel.Picker.Position = UDim2.new(
                0.5,
                0,
                0.5,
                LightnessWheel.AbsoluteSize.Y / 2 * (1 - 2 * v3786.Lightness)
            )
        end

        _ = function() --[[ StartHitmarkerLoop ]] -- line: 11160
            -- upvalues:
            --  [1] v3787 (ref)
            --  [2] Settings_34 (copy)
            --  [3] HitMarkerPreview (copy)
            --  [4] TweenService (copy)

            v3787 += 1
            local v3801 = v3787
            task.spawn(function() -- line: 11163
                -- upvalues:
                --  [1] v3787 (ref)
                --  [2] v3801 (copy)
                --  [3] Settings_34 (ref)
                --  [4] HitMarkerPreview (ref)
                --  [5] TweenService (ref)

                while true do
                    if v3787 ~= v3801 or not Settings_34.Visible then
                        break
                    end

                    HitMarkerPreview.ImageTransparency = 0
                    TweenService:Create(
                        HitMarkerPreview,
                        TweenInfo.new(0.7),
                        { ImageTransparency = 1 }
                    ):Play()
                    task.wait(1)
                end
            end)
        end

        local function SpawnMannequin() -- line: 11173
            -- upvalues:
            --  [1] v3788 (ref)
            --  [2] ReplicatedStorage (copy)
            --  [3] ComposeColor (copy)
            --  [4] v3786 (ref)
            --  [5] Swatch (copy)
            --  [6] HitMarkerPreview (copy)
            --  [7] RunService (copy)
            --  [8] MannequinWindow (copy)

            local boundingSize

            if v3788 then
                v3788:Disconnect()
                v3788 = nil
            end

            local CustomColorPreview_2 = _G.CustomColorPreview
            _G.CustomColorPreview = nil

            if CustomColorPreview_2 then
                CustomColorPreview_2:Destroy()
            end

            local StompPreviewMannequin = ReplicatedStorage:FindFirstChild("StompPreviewMannequin")

            if not StompPreviewMannequin then
                return
            end

            local v3804 = StompPreviewMannequin:Clone()

            for _, val_188 in ipairs(v3804:GetDescendants()) do
                if val_188:IsA("BasePart") then
                    val_188.Anchored = true
                    val_188.CanCollide = false
                    val_188.CanQuery = false
                    val_188.CanTouch = false
                    val_188.CastShadow = false
                elseif val_188:IsA("LuaSourceContainer") then
                    val_188:Destroy()
                end
            end

            local Humanoid_4 = v3804:FindFirstChildOfClass("Humanoid")

            if Humanoid_4 then
                Humanoid_4.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            end

            local Highlight_4 = Instance.new("Highlight")
            Highlight_4.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            Highlight_4.FillTransparency = 0.8
            Highlight_4.OutlineTransparency = 0.2
            Highlight_4.Adornee = v3804
            Highlight_4.Parent = v3804
            local boundingCFrame
            boundingCFrame, boundingSize = v3804:GetBoundingBox()
            local v3809 = boundingCFrame:ToObjectSpace(v3804:GetPivot())
            local scale_1 = v3804:GetScale()
            local v3811 = 1
            local v3812 = workspace:FindFirstChild("Ignored") or workspace
            v3804.Parent = v3812
            _G.CustomColorPreview = v3804
            local v3813 = ComposeColor(v3786)
            Swatch.BackgroundColor3 = v3813
            HitMarkerPreview.ImageColor3 = v3813
            local CustomColorPreview_3 = _G.CustomColorPreview
            local v3814 = CustomColorPreview_3

            if v3814 then
                v3814 = CustomColorPreview_3:FindFirstChildOfClass("Highlight")
            end

            if v3814 then
                v3814.FillColor = v3813
                v3814.OutlineColor = v3813
            end

            local v3815 = 0
            v3788 = RunService.RenderStepped:Connect(function(deltaTime: number) -- line: 11211
                -- upvalues:
                --  [1] v3804 (copy)
                --  [2] v3815 (ref)
                --  [3] MannequinWindow (ref)
                --  [4] boundingSize (copy)
                --  [5] v3811 (ref)
                --  [6] scale_1 (copy)
                --  [7] v3809 (copy)

                local CurrentCamera_10 = workspace.CurrentCamera

                if not CurrentCamera_10 or not v3804.Parent then
                    return
                end

                v3815 += deltaTime
                local AbsolutePosition = MannequinWindow.AbsolutePosition
                local AbsoluteSize_2 = MannequinWindow.AbsoluteSize
                local v3816 = CurrentCamera_10.ViewportSize.Y / (math.tan(
                    math.rad(CurrentCamera_10.FieldOfView) / 2
                ) * 2)
                local v3817 = math.max(boundingSize.X, boundingSize.Z) / 2
                local maximum_7 = math.max(AbsoluteSize_2.Y * 0.95, 30)
                local maximum_8 = math.max(AbsoluteSize_2.X * 0.8, 30)
                local minimum_10 = math.min(
                    maximum_7 * 2.5 / (boundingSize.Y * v3816 + maximum_7 * v3817),
                    maximum_8 * 2.5 / (v3817 * 2 * v3816 + maximum_8 * v3817)
                )

                if math.abs(minimum_10 - v3811) > v3811 * 0.02 then
                    v3811 = minimum_10
                    v3804:ScaleTo(scale_1 * minimum_10)
                end

                local ray = CurrentCamera_10:ScreenPointToRay(
                    AbsolutePosition.X + AbsoluteSize_2.X / 2,
                    AbsolutePosition.Y + AbsoluteSize_2.Y * 0.5
                )
                local v3821 = ray.Origin + ray.Direction * 2.5
                local v3822 = CurrentCamera_10.CFrame
                local v3823 = CFrame.lookAt(v3821, v3821 - v3822.LookVector, v3822.UpVector) * CFrame.Angles(
                    0,
                    math.sin(v3815 * 0.9) * 0.6,
                    0
                ) * (v3809.Rotation + v3809.Position * v3811)
                v3804:PivotTo(v3823)
            end)
        end

        local function ClosePicker() -- line: 11238
            -- upvalues:
            --  [1] t_748 (copy)
            --  [2] UIDragDetector (copy)
            --  [3] v3788 (ref)
            --  [4] v3787 (ref)
            --  [5] v3785 (ref)
            --  [6] v3786 (ref)
            --  [7] Settings_34 (copy)

            for _, val_189 in ipairs(t_748) do
                val_189:Disconnect()
            end

            table.clear(t_748)

            if UIDragDetector then
                UIDragDetector.Enabled = true
            end

            if v3788 then
                v3788:Disconnect()
                v3788 = nil
            end

            local CustomColorPreview_4 = _G.CustomColorPreview
            _G.CustomColorPreview = nil

            if CustomColorPreview_4 then
                CustomColorPreview_4:Destroy()
            end

            v3787 += 1
            v3785 = nil
            v3786 = nil
            Settings_34.Visible = false
        end

        local function OpenPicker(arg559) -- line: 11247
            -- upvalues:
            --  [1] t_748 (copy)
            --  [2] UIDragDetector (copy)
            --  [3] v3785 (ref)
            --  [4] v3786 (ref)
            --  [5] DataFolder (copy)
            --  [6] t_745 (copy)
            --  [7] Settings_34 (copy)
            --  [8] HitMarkerPreview (copy)
            --  [9] Swatch (copy)
            --  [10] Position_31 (copy)
            --  [11] MannequinWindow (copy)
            --  [12] v3788 (ref)
            --  [13] v3787 (ref)
            --  [14] TweenService (copy)
            --  [15] GuiService (copy)
            --  [16] SpawnMannequin (copy)
            --  [17] RefreshKnobs (copy)
            --  [18] ComposeColor (copy)

            for _, val_190 in ipairs(t_748) do
                val_190:Disconnect()
            end

            table.clear(t_748)

            if UIDragDetector then
                UIDragDetector.Enabled = true
            end

            v3785 = arg559
            local v3824 = DataFolder.Information:FindFirstChild(arg559)
            local v3825

            if v3824 then
                if v3824.Value ~= "" then
                    local Success_12, Result_12 = pcall(Color3.fromHex, v3824.Value)
                    v3825 = if Success_12 then Result_12 else t_745[arg559].Default
                else
                    v3825 = t_745[arg559].Default
                end
            else
                v3825 = t_745[arg559].Default
            end

            local v3826, v3827, v3828 = v3825:ToHSV()
            local t_750 = {
                Hue = v3826,
                Sat = v3827,
                Lightness = v3828 < 0.999 and v3828 / 2 or 0.5
            }
            v3786 = t_750
            Settings_34.Title.Text = t_745[arg559].Title
            Settings_34.Visible = true
            local v3830 = t_745[arg559].Group == true
            Settings_34.Title.Visible = not v3830
            Settings_34.HitmarkerTab.Visible = v3830
            Settings_34.ArmorTab.Visible = v3830
            local TextLabel_23 = Settings_34.HitmarkerTab.TextLabel
            TextLabel_23.TextColor3 = if arg559 ~= "HitmarkerColor" then Color3.fromRGB(
                111,
                111,
                111
            ) else Color3.fromRGB(255, 255, 255) or Color3.fromRGB(111, 111, 111)
            local TextLabel_24 = Settings_34.ArmorTab.TextLabel
            TextLabel_24.TextColor3 = if arg559 ~= "ArmorHitmarkerColor" then Color3.fromRGB(
                111,
                111,
                111
            ) else Color3.fromRGB(255, 255, 255) or Color3.fromRGB(111, 111, 111)
            HitMarkerPreview.Visible = v3830
            local v3833 = if not v3830 then 0.5 else 0.7
            Swatch.Position = UDim2.fromScale(v3833, 0.5)
            Settings_34.Position = Position_31
            MannequinWindow.Visible = not v3830

            if v3830 then
                if v3788 then
                    v3788:Disconnect()
                    v3788 = nil
                end

                local CustomColorPreview_5 = _G.CustomColorPreview
                _G.CustomColorPreview = nil

                if CustomColorPreview_5 then
                    CustomColorPreview_5:Destroy()
                end

                v3787 += 1
                local v3834 = v3787
                task.spawn(function() -- line: 11163
                    -- upvalues:
                    --  [1] v3787 (ref)
                    --  [2] v3834 (copy)
                    --  [3] Settings_34 (ref)
                    --  [4] HitMarkerPreview (ref)
                    --  [5] TweenService (ref)

                    while true do
                        if v3787 ~= v3834 or not Settings_34.Visible then
                            break
                        end

                        HitMarkerPreview.ImageTransparency = 0
                        TweenService:Create(
                            HitMarkerPreview,
                            TweenInfo.new(0.7),
                            { ImageTransparency = 1 }
                        ):Play()
                        task.wait(1)
                    end
                end)
            else
                local v3837 = MannequinWindow.AbsolutePosition.Y + MannequinWindow.AbsoluteSize.Y + 8 - (workspace.CurrentCamera.ViewportSize.Y - GuiService:GetGuiInset().Y)
                local maximum_9 = math.max(Settings_34.AbsolutePosition.Y - 8, 0)
                local clampedValue_58 = math.clamp(v3837, 0, maximum_9)
                Settings_34.Position = Position_31 - UDim2.fromOffset(0, clampedValue_58)
                v3787 += 1
                SpawnMannequin()
            end

            RefreshKnobs()
            v3830 = ComposeColor(v3786)
            Swatch.BackgroundColor3 = v3830
            HitMarkerPreview.ImageColor3 = v3830
            local CustomColorPreview_6 = _G.CustomColorPreview
            local v3842 = CustomColorPreview_6

            if v3842 then
                v3842 = CustomColorPreview_6:FindFirstChildOfClass("Highlight")
            end

            if v3842 then
                v3842.FillColor = v3830
                v3842.OutlineColor = v3830
            end
        end

        _ = function() --[[ Commit ]] -- line: 11280
            -- upvalues:
            --  [1] v3785 (ref)
            --  [2] v3786 (ref)
            --  [3] ComposeColor (copy)
            --  [4] MainEvent (copy)

            if not v3785 or not v3786 then
                return
            end

            MainEvent:FireServer("UpdateCustomColor", v3785, ComposeColor(v3786):ToHex())
        end

        function Settings_23(arg560, arg561) --[[ SetupWheel ]] -- line: 11286
            -- upvalues:
            --  [1] v3786 (ref)
            --  [2] t_748 (copy)
            --  [3] UIDragDetector (copy)
            --  [4] mouse (copy)
            --  [5] ComposeColor (copy)
            --  [6] Swatch (copy)
            --  [7] HitMarkerPreview (copy)
            --  [8] RunService (copy)
            --  [9] UserInputService (copy)
            --  [10] v3785 (ref)
            --  [11] MainEvent (copy)

            arg560.MouseButton1Down:Connect(function() -- line: 11287
                -- upvalues:
                --  [1] v3786 (ref)
                --  [2] t_748 (ref)
                --  [3] UIDragDetector (ref)
                --  [4] mouse (ref)
                --  [5] arg560 (copy)
                --  [6] arg561 (copy)
                --  [7] ComposeColor (ref)
                --  [8] Swatch (ref)
                --  [9] HitMarkerPreview (ref)
                --  [10] RunService (ref)
                --  [11] UserInputService (ref)
                --  [12] v3785 (ref)
                --  [13] MainEvent (ref)

                if not v3786 then
                    return
                end

                for _, val_191 in ipairs(t_748) do
                    val_191:Disconnect()
                end

                table.clear(t_748)

                if UIDragDetector then
                    UIDragDetector.Enabled = true
                end

                if UIDragDetector then
                    UIDragDetector.Enabled = false
                end

                local function Step() -- line: 11294
                    -- upvalues:
                    --  [1] v3786 (ref)
                    --  [2] mouse (ref)
                    --  [3] arg560 (ref)
                    --  [4] arg561 (ref)
                    --  [5] ComposeColor (ref)
                    --  [6] Swatch (ref)
                    --  [7] HitMarkerPreview (ref)

                    if not v3786 then
                        return
                    end

                    local v3845 = Vector2.new(mouse.X, mouse.Y) - arg560.AbsolutePosition - arg560.AbsoluteSize / 2
                    local v3850

                    if arg561 then
                        local v3846 = arg560.AbsoluteSize.X / 2
                        local minimum_11 = math.min(v3845.Magnitude, v3846)

                        if minimum_11 <= 0 or v3846 <= 0 then
                            return
                        end

                        local v3847 = v3845.Unit * minimum_11
                        arg560.Picker.Position = UDim2.new(0.5, v3847.X, 0.5, v3847.Y)
                        v3786.Hue = (3.141592653589793 + math.atan2(-v3847.Y, v3847.X)) / 6.283185307179586
                        v3786.Sat = minimum_11 / v3846
                    else
                        local v3849 = arg560.AbsoluteSize.Y / 2

                        if v3849 <= 0 then
                            return
                        end

                        v3850 = math.clamp(v3845.Y, -v3849, v3849)
                        arg560.Picker.Position = UDim2.new(0.5, 0, 0.5, v3850)
                        v3786.Lightness = 1 - (v3850 + v3849) / (2 * v3849)
                    end

                    local v3851 = ComposeColor(v3786)
                    Swatch.BackgroundColor3 = v3851
                    HitMarkerPreview.ImageColor3 = v3851
                    local CustomColorPreview_7 = _G.CustomColorPreview
                    v3850 = CustomColorPreview_7

                    if v3850 then
                        v3850 = CustomColorPreview_7:FindFirstChildOfClass("Highlight")
                    end

                    if v3850 then
                        v3850.FillColor = v3851
                        v3850.OutlineColor = v3851
                    end
                end

                table.insert(t_748, RunService.RenderStepped:Connect(Step))
                table.insert(t_748, UserInputService.InputEnded:Connect(function(
                    input_5: InputObject
                ) -- line: 11316
                    -- upvalues:
                    --  [1] t_748 (ref)
                    --  [2] UIDragDetector (ref)
                    --  [3] v3785 (ref)
                    --  [4] v3786 (ref)
                    --  [5] ComposeColor (ref)
                    --  [6] MainEvent (ref)

                    if
                        input_5.UserInputType == Enum.UserInputType.MouseButton1
                        or input_5.UserInputType == Enum.UserInputType.Touch
                    then
                        for _, val_192 in ipairs(t_748) do
                            val_192:Disconnect()
                        end

                        table.clear(t_748)

                        if UIDragDetector then
                            UIDragDetector.Enabled = true
                        end

                        if v3785 then
                            if not v3786 then
                                return
                            end

                            MainEvent:FireServer(
                                "UpdateCustomColor",
                                v3785,
                                ComposeColor(v3786):ToHex()
                            )
                        end
                    end
                end))
                Step()
            end)
        end

        Settings_23(HueWheel, true)
        Settings_23(LightnessWheel, false)
        Settings_34.Reset.MouseButton1Click:Connect(function() -- line: 11329
            -- upvalues:
            --  [1] v3785 (ref)
            --  [2] t_748 (copy)
            --  [3] UIDragDetector (copy)
            --  [4] t_745 (copy)
            --  [5] v3786 (ref)
            --  [6] RefreshKnobs (copy)
            --  [7] ComposeColor (copy)
            --  [8] Swatch (copy)
            --  [9] HitMarkerPreview (copy)
            --  [10] MainEvent (copy)

            if not v3785 then
                return
            end

            for _, val_193 in ipairs(t_748) do
                val_193:Disconnect()
            end

            table.clear(t_748)

            if UIDragDetector then
                UIDragDetector.Enabled = true
            end

            local v3856, v3857, v3858 = t_745[v3785].Default:ToHSV()
            local t_751 = {
                Hue = v3856,
                Sat = v3857,
                Lightness = v3858 < 0.999 and v3858 / 2 or 0.5
            }
            v3786 = t_751
            RefreshKnobs()
            local v3860 = ComposeColor(v3786)
            Swatch.BackgroundColor3 = v3860
            HitMarkerPreview.ImageColor3 = v3860
            local CustomColorPreview_8 = _G.CustomColorPreview
            v3856 = CustomColorPreview_8

            if v3856 then
                v3856 = CustomColorPreview_8:FindFirstChildOfClass("Highlight")
            end

            if v3856 then
                v3856.FillColor = v3860
                v3856.OutlineColor = v3860
            end

            MainEvent:FireServer("UpdateCustomColor", v3785, "")
        end)
        Settings_34.Done.MouseButton1Click:Connect(ClosePicker)
        Crew.Settings:GetPropertyChangedSignal("Visible"):Connect(function() -- line: 11341
            -- upvalues:
            --  [1] Crew (copy)
            --  [2] t_748 (copy)
            --  [3] UIDragDetector (copy)
            --  [4] v3788 (ref)
            --  [5] v3787 (ref)
            --  [6] v3785 (ref)
            --  [7] v3786 (ref)
            --  [8] Settings_34 (copy)

            if not Crew.Settings.Visible then
                for _, val_194 in ipairs(t_748) do
                    val_194:Disconnect()
                end

                table.clear(t_748)

                if UIDragDetector then
                    UIDragDetector.Enabled = true
                end

                if v3788 then
                    v3788:Disconnect()
                    v3788 = nil
                end

                local CustomColorPreview_9 = _G.CustomColorPreview
                _G.CustomColorPreview = nil

                if CustomColorPreview_9 then
                    CustomColorPreview_9:Destroy()
                end

                v3787 += 1
                v3785 = nil
                v3786 = nil
                Settings_34.Visible = false
            end
        end)
        Humanoid.Died:Connect(ClosePicker)

        for key_215, val_195 in pairs(t_745) do
            if val_195.Button then
                val_195.Button.MouseButton1Click:Connect(function() -- line: 11350
                    -- upvalues:
                    --  [1] v3785 (ref)
                    --  [2] key_215 (copy)
                    --  [3] val_195 (copy)
                    --  [4] t_745 (copy)
                    --  [5] t_748 (copy)
                    --  [6] UIDragDetector (copy)
                    --  [7] v3788 (ref)
                    --  [8] v3787 (ref)
                    --  [9] v3786 (ref)
                    --  [10] Settings_34 (copy)
                    --  [11] OpenPicker (copy)

                    if v3785 == key_215 or val_195.Group and v3785 and t_745[v3785].Group then
                        for _, val_196 in ipairs(t_748) do
                            val_196:Disconnect()
                        end

                        table.clear(t_748)

                        if UIDragDetector then
                            UIDragDetector.Enabled = true
                        end

                        if v3788 then
                            v3788:Disconnect()
                            v3788 = nil
                        end

                        local CustomColorPreview_10 = _G.CustomColorPreview
                        _G.CustomColorPreview = nil

                        if CustomColorPreview_10 then
                            CustomColorPreview_10:Destroy()
                        end

                        v3787 += 1
                        v3785 = nil
                        v3786 = nil
                        Settings_34.Visible = false

                        return
                    end

                    OpenPicker(key_215)
                end)
            end
        end

        Settings_34.HitmarkerTab.MouseButton1Click:Connect(function() -- line: 11359
            -- upvalues:
            --  [1] v3785 (ref)
            --  [2] OpenPicker (copy)

            if v3785 ~= "HitmarkerColor" then
                OpenPicker("HitmarkerColor")
            end
        end)
        Settings_34.ArmorTab.MouseButton1Click:Connect(function() -- line: 11364
            -- upvalues:
            --  [1] v3785 (ref)
            --  [2] OpenPicker (copy)

            if v3785 ~= "ArmorHitmarkerColor" then
                OpenPicker("ArmorHitmarkerColor")
            end
        end)
        ClosePicker()
        local Settings_35 = Crew.Settings.dmex.ScrollingFrame.ChatIndicator.Stuff.TextButton
        local Settings_36 = Crew.Settings.dmex.ScrollingFrame.ChatIndicator.Stuff.TextButton.TextLabel

        local function UpdateChatIndicatorState(arg563) -- line: 11379
            -- upvalues:
            --  [1] v9 (ref)
            --  [2] Settings_36 (copy)
            --  [3] Players (copy)
            --  [4] LocalPlayer (copy)
            --  [5] AddEligibilityBillboard (copy)

            if arg563 == 1 then
                v9 = true
                Settings_36.TextColor3 = Color3.new(0, 1, 0)
                Settings_36.Text = "ON"

                for _, val_197 in Players:GetPlayers() do
                    if val_197 ~= LocalPlayer then
                        AddEligibilityBillboard(val_197)
                    end
                end

                return
            end

            v9 = false
            Settings_36.TextColor3 = Color3.new(1, 0, 0)
            Settings_36.Text = "OFF"

            for _, val_198 in Players:GetPlayers() do
                if
                    val_198 ~= LocalPlayer
                    and val_198.Character
                    and val_198.Character:FindFirstChild("ChatEligibility", true)
                then
                    val_198.Character.Head.ChatEligibility:Destroy()
                end
            end
        end

        UpdateChatIndicatorState(DataFolder.Information.ChatIndicatorSave.Value)
        Settings_35.MouseButton1Click:Connect(function() -- line: 11401
            -- upvalues:
            --  [1] v9 (ref)
            --  [2] UpdateChatIndicatorState (copy)
            --  [3] MainEvent (copy)

            local v3865 = if not v9 then 1 else 0
            UpdateChatIndicatorState(v3865)
            MainEvent:FireServer("UpdateChatIndicator", v3865)
        end)
        local BottomLeft_6 = Crew.BottomLeft
        local Loadouts = BottomLeft_6.Loadouts
        local Loadout = MainScreenGui.Loadout

        local _ = function() --[[ vis ]] -- line: 11415
            -- upvalues:
            --  [1] Loadout (copy)

            if not Loadout:GetAttribute("Loaded") then
                return
            end

            Loadout.Visible = not Loadout.Visible
        end

        Loadouts.MouseButton1Click:Connect(function() -- line: 11420
            -- upvalues:
            --  [1] Loadout (copy)

            if not Loadout:GetAttribute("Loaded") then
                return
            end

            Loadout.Visible = not Loadout.Visible
        end)

        _ = function() --[[ vis3 ]] -- line: 11424
            -- upvalues:
            --  [1] AnimationPacks (copy)

            local BandsShop = AnimationPacks:FindFirstChild("BandsShop")

            if BandsShop then
                BandsShop.Visible = false
            end
        end

        AnimationPacks.BandsShop.Close.MouseButton1Click:Connect(function() -- line: 11431
            -- upvalues:
            --  [1] AnimationPacks (copy)

            local BandsShop_2 = AnimationPacks:FindFirstChild("BandsShop")

            if BandsShop_2 then
                BandsShop_2.Visible = false
            end
        end)

        _ = function() --[[ vis2 ]] -- line: 11435
            -- upvalues:
            --  [1] AnimationPacks (copy)
            --  [2] DataFolder (copy)

            AnimationPacks.BandsShop.Visible = not AnimationPacks.BandsShop.Visible
            AnimationPacks.BandsShop.Frame2.TextLabel.Text = "BANDS: " .. DataFolder.Information.Bands.Value
        end

        MainScreenGui.zizz.Bands.MouseButton1Click:Connect(function() -- line: 11440
            -- upvalues:
            --  [1] AnimationPacks (copy)
            --  [2] DataFolder (copy)

            AnimationPacks.BandsShop.Visible = not AnimationPacks.BandsShop.Visible
            AnimationPacks.BandsShop.Frame2.TextLabel.Text = "BANDS: " .. DataFolder.Information.Bands.Value
        end)
        local MouseButton1ClickConnection = nil

        function Settings_35() --[[ ToggleServerList ]] -- line: 11446
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] ReplicatedStorage (copy)
            --  [3] MainEvent (copy)
            --  [4] Players (copy)
            --  [5] MouseButton1ClickConnection (ref)

            local ServerList = MainScreenGui.ServerList
            local ScrollingFrame_2 = ServerList.Body.InnerFrame.ScrollingFrame
            ServerList.Visible = not ServerList.Visible

            if ServerList.Visible then
                local Body = ServerList.Body.InnerFrame.ScrollingFrame

                for _, val_199 in pairs(Body:GetChildren()) do
                    if val_199:IsA("Frame") and val_199.Name ~= "ListTemplate" then
                        val_199:Destroy()
                    end
                end

                local v3872 = ReplicatedStorage.JoinServer:InvokeServer()

                if not v3872 then
                    return
                end

                local v3873 = pairs
                local v3880

                for _, val_200 in v3873(v3872) do
                    local v3874 = val_200[1]
                    local v3875 = val_200[3]
                    local v3876 = val_200[4]
                    local v3877 = ServerList.Body.InnerFrame.ScrollingFrame.ListTemplate:Clone()
                    v3877.Name = "Server"
                    v3877.Visible = true
                    v3877.TextLabel.Text = v3876
                    v3877.Parent = ScrollingFrame_2
                    v3877.TextButton.MouseButton1Click:Connect(function() -- line: 11476
                        -- upvalues:
                        --  [1] MainEvent (ref)
                        --  [2] v3874 (copy)

                        MainEvent:FireServer("JoinServer", v3874)
                    end)
                    v3880 = 10
                    task.spawn(function() -- line: 11481
                        -- upvalues:
                        --  [1] v3875 (copy)
                        --  [2] v3880 (ref)
                        --  [3] v3877 (copy)
                        --  [4] Players (ref)

                        for _, val_201 in pairs(v3875) do
                            if v3880 > 0 then
                                local v3881 = v3877.Frame.HeadshotTemplate:Clone()
                                v3881.Visible = true
                                v3881.ImageLabel.Image = Players:GetUserThumbnailAsync(
                                    val_201,
                                    Enum.ThumbnailType.HeadShot,
                                    Enum.ThumbnailSize.Size180x180
                                )
                                v3881.Parent = v3877.Frame
                                v3880 -= 1
                            end
                        end
                    end)
                end

                if MouseButton1ClickConnection then
                    MouseButton1ClickConnection:Disconnect()
                end

                local v3884 = nil
                MouseButton1ClickConnection = ServerList.Body.Frame.ImageButton.MouseButton1Click:Connect(
                    function() -- line: 11505
                        -- upvalues:
                        --  [1] v3884 (ref)
                        --  [2] ServerList (copy)

                        v3884:Disconnect()
                        ServerList.Visible = false
                    end
                )
            end
        end

        MainScreenGui.Crew.BottomLeft.ServerJoiner.MouseButton1Click:Connect(Settings_35)
        local v3886 = _G
        v3886.ToggleServerList = Settings_35

        function CreateTween(arg564, arg565) -- line: 11516
            -- upvalues:
            --  [1] TweenService (copy)

            return TweenService:Create(
                arg564,
                TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                arg565
            )
        end

        local Information_13 = DataFolder.Information:WaitForChild("HudEditor")

        _ = function() --[[ HasCustomHud ]] -- line: 11522
            -- upvalues:
            --  [1] Information_13 (copy)

            return Information_13.Value ~= ""
        end

        local New_108 = UDim2.new
        Settings_35 = Loadouts.Size.X.Scale
        v3886 = Loadouts.Size.X.Offset
        New_108 = New_108(Settings_35, v3886, Loadouts.Size.Y.Scale, Loadouts.Size.Y.Offset)
        local ImageColor3 = Loadouts.ImageColor3
        local v3891 = nil

        _ = function(arg566) --[[ PlayLoadoutsTween ]] -- line: 11530
            -- upvalues:
            --  [1] v3891 (ref)
            --  [2] Loadouts (copy)

            if v3891 then
                v3891:Cancel()
            end

            v3891 = CreateTween(Loadouts, arg566)
            v3891:Play()
        end

        function HoverLoadouts() -- line: 11538
            -- upvalues:
            --  [1] Information_13 (copy)
            --  [2] v3891 (ref)
            --  [3] Loadouts (copy)

            if if Information_13.Value == "" then false else true then
                return
            end

            local t_752 = { Size = UDim2.new(0, 45, 0, 45), ImageColor3 = Color3.new(0, 1, 0) }

            if v3891 then
                v3891:Cancel()
            end

            v3891 = CreateTween(Loadouts, t_752)
            v3891:Play()
        end

        function UnhoverLoadouts() -- line: 11546
            -- upvalues:
            --  [1] Information_13 (copy)
            --  [2] New_108 (copy)
            --  [3] ImageColor3 (copy)
            --  [4] v3891 (ref)
            --  [5] Loadouts (copy)

            if if Information_13.Value == "" then false else true then
                return
            end

            local t_753 = { Size = New_108, ImageColor3 = ImageColor3 }

            if v3891 then
                v3891:Cancel()
            end

            v3891 = CreateTween(Loadouts, t_753)
            v3891:Play()
        end

        function HandleHover(arg567, arg568) -- line: 11554
            -- upvalues:
            --  [1] Information_13 (copy)

            local udim2_1 = UDim2.new(
                arg567.Size.X.Scale,
                arg567.Size.X.Offset,
                arg567.Size.Y.Scale,
                arg567.Size.Y.Offset
            )
            local v3894 = nil

            local _ = function(arg569) --[[ PlayTween ]] -- line: 11559
                -- upvalues:
                --  [1] v3894 (ref)
                --  [2] arg567 (copy)

                if v3894 then
                    v3894:Cancel()
                end

                v3894 = CreateTween(arg567, arg569)
                v3894:Play()
            end

            local ImageColor3_1 = arg567.ImageColor3
            arg567.MouseEnter:Connect(function() -- line: 11567
                -- upvalues:
                --  [1] Information_13 (ref)
                --  [2] arg568 (copy)
                --  [3] v3894 (ref)
                --  [4] arg567 (copy)

                if if Information_13.Value == "" then false else true then
                    return
                end

                local t_754 = {
                    Size = arg568 or UDim2.new(0.8, 0, 0.8, 0),
                    ImageColor3 = Color3.new(0, 1, 0)
                }

                if v3894 then
                    v3894:Cancel()
                end

                v3894 = CreateTween(arg567, t_754)
                v3894:Play()
            end)
            arg567.MouseLeave:Connect(function() -- line: 11575
                -- upvalues:
                --  [1] Information_13 (ref)
                --  [2] udim2_1 (copy)
                --  [3] ImageColor3_1 (copy)
                --  [4] v3894 (ref)
                --  [5] arg567 (copy)

                if if Information_13.Value == "" then false else true then
                    return
                end

                local t_755 = { Size = udim2_1, ImageColor3 = ImageColor3_1 }

                if v3894 then
                    v3894:Cancel()
                end

                v3894 = CreateTween(arg567, t_755)
                v3894:Play()
            end)
        end

        local v3899 = ipairs
        Settings_35 = BottomLeft_6.Shop
        v3886 = BottomLeft_6.Tasks
        local Settings_37 = BottomLeft_6.Settings
        local Skins_2 = BottomLeft_6.Skins
        local Crew_8 = BottomLeft_6.Crew
        local ServerJoiner = BottomLeft_6.ServerJoiner
        local Zizz_1 = MainScreenGui.zizz.Bands
        local t_756 = { Settings_35, v3886, Settings_37, Skins_2, Crew_8, ServerJoiner, Zizz_1 }

        for _, val_202 in v3899(t_756) do
            if val_202.Name == "Tasks" then
                HandleHover(val_202, UDim2.fromOffset(51, 51))
            elseif val_202.Name == "Bands" then
                HandleHover(val_202, UDim2.fromOffset(35, 35))
            else
                HandleHover(val_202)
            end
        end

        isRotated = false
        BottomLeft_6.ko.MouseButton1Click:Connect(function() -- line: 11604
            -- upvalues:
            --  [1] TweenService (copy)
            --  [2] BottomLeft_6 (copy)

            local v3912 = TweenService
            local Ko = BottomLeft_6.ko
            local tweenInfo_52 = TweenInfo.new(
                0.5,
                Enum.EasingStyle.Linear,
                Enum.EasingDirection.Out
            )
            v3912:Create(Ko, tweenInfo_52, { Rotation = if not isRotated then 90 else 0 }):Play()

            local function Fade_2(arg570) --[[ Fade ]] -- line: 11609
                -- upvalues:
                --  [1] TweenService (ref)

                local v3914 = TweenService
                local tweenInfo_53 = TweenInfo.new(
                    0.3,
                    Enum.EasingStyle.Linear,
                    Enum.EasingDirection.Out
                )

                return v3914:Create(
                    arg570,
                    tweenInfo_53,
                    { ImageTransparency = if not isRotated then 0 else 1 }
                )
            end

            if not isRotated then
                BottomLeft_6.Loadouts.Visible = true
                BottomLeft_6.Tasks.Visible = true
                BottomLeft_6.Loadouts.ImageTransparency = 1
                BottomLeft_6.Tasks.ImageTransparency = 1
            end

            Fade_2(BottomLeft_6.Loadouts):Play()
            Fade_2(BottomLeft_6.Tasks):Play()

            if isRotated then
                task.delay(0.5, function() -- line: 11627
                    -- upvalues:
                    --  [1] BottomLeft_6 (ref)

                    BottomLeft_6.Loadouts.Visible = false
                    BottomLeft_6.Tasks.Visible = false
                end)
            end

            isRotated = not isRotated
        end)
        HandleHover(BottomLeft_6.ko)
        Loadouts.MouseEnter:Connect(HoverLoadouts)
        Loadouts.MouseLeave:Connect(UnhoverLoadouts)
        BottomLeft_6.Tasks.MouseButton1Down:Connect(function() -- line: 11641
            -- upvalues:
            --  [1] MainScreenGui (copy)

            if not MainScreenGui.Quests:GetAttribute("Loaded") then
                return
            end

            MainScreenGui.Quests.Visible = not MainScreenGui.Quests.Visible
        end)
    end
end
do
    local Information_14 = DataFolder.Information
    local v3916 = if Information_14.FogColors.Value == "" then false else true

    if v3916 then
        Lighting_1.FogColor = Color3.fromHex((tostring(Information_14.FogColors.Value)))
    end

    if Information_14.FogSave.Value == 1 then
        Lighting_1.FogEnd = if not v3916 then 700 else 1200
    else
        Lighting_1.FogEnd = 1000000
    end
end

