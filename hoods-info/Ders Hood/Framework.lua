-- Script Path: game:GetService("Players").bearcomradio2.PlayerGui.Framework
-- Took 2.24s to decompile.
-- Executor: Madium (2.0.0)

wait()
game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
local BindableEvent = Instance.new("BindableEvent")
BindableEvent.Event:Connect(function() -- line: 4
    game.ReplicatedStorage.MainRemotes.MainRemoteEvent:FireServer("ResetNew")
end)

repeat
    task.wait(0.1)
until pcall(function() -- line: 11
    -- upvalues:
    --  [1] BindableEvent (copy)

    game.StarterGui:SetCore("ResetButtonCallback", BindableEvent)
end)

local LocalPlayer = game.Players.LocalPlayer
local Character = LocalPlayer.Character
local CurrentCamera = workspace.CurrentCamera
local Players = game:GetService("Players")
local mouse = LocalPlayer:GetMouse()
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local BodyEffects = Character:WaitForChild("BodyEffects")
local UserInputService = game:GetService("UserInputService")
local MainRemoteEvent = ReplicatedStorage.MainRemotes:WaitForChild("MainRemoteEvent")
do
    local StarterGui = game:GetService("StarterGui")
    local MainScreenGui = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainScreenGui")
    local ContextActionService = game:GetService("ContextActionService")
    local Lighting = game:GetService("Lighting")
    game:GetService("StarterGui")
    Character:WaitForChild("Humanoid")
    Character:WaitForChild("FULLY_LOADED_CHAR", math.huge)
    local t = {}
    local MainModule_m = require(ReplicatedStorage.MainModule)
    require(ReplicatedStorage.Info)
    game:GetService("MarketplaceService")
    Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.ClientAnimations.Sprint)
    local animationTrack_1 = Character.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.SmallGunAim
    )
    local animationTrack_2 = Character.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.SmallGunAimShot
    )
    local animationTrack_3 = Character.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.SmallGunShot
    )
    local animationTrack_4 = Character.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.Stomp
    )
    local animationTrack_5 = Character.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.ClientAnimations.Crouching
    )
    local GunHandler_m = require(
        game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("GunHandler")
    )
    require(ReplicatedStorage.DerHood.client_Controllers.profile_luaU).New(
        MainScreenGui.Customize,
        MainScreenGui.Profile
    )
    LocalPlayer.CameraMaxZoomDistance = 25
    local color = Color3.new(1, 0.690196, 0.882353)
    local New = ColorSequence.new
    do
        local color_1 = Color3.new(1, 0.690196, 0.882353)
        BorderColor = { color, New(color_1, Color3.new(1, 0.929412, 0.964706)) }
    end
    MainScreenGui.Enabled = true

    if _G.GUN_COMBAT_TOGGLE == nil then
        _G.GUN_COMBAT_TOGGLE = false
    end

    do
        local v7 = _G
        v7.Reduce_Lag = false
    end
    do
        local v9 = _G
        v9.WalletDropConnections = false
    end
    do
        local v11 = _G
        v11.SILENCED_SHOTS = false
    end
    do
        local Radius = workspace:WaitForChild("Ignored"):WaitForChild("Siren"):WaitForChild(
            "Radius"
        )
        mouse.TargetFilter = Radius
    end
    CurrentCamera.CameraType = Enum.CameraType.Custom
    task.spawn(function() -- line: 64
        -- upvalues:
        --  [1] Character (copy)
        --  [2] CurrentCamera (copy)

        repeat
            task.wait()
        until Character:WaitForChild("Humanoid")

        CurrentCamera.CameraSubject = Character.Humanoid
    end)

    function changefunc() -- line: 73
        local t_2 = { functions = {}, connect = nil }
        local v15 = nil

        function t_2.connect(_, arg2) -- line: 77
            -- upvalues:
            --  [1] v15 (ref)

            table.insert(v15.functions, arg2)
        end

        v15 = t_2
        local Time = nil

        function v15.updatechanges(_, arg4) -- line: 82
            -- upvalues:
            --  [1] v15 (ref)
            --  [2] Time (ref)

            local v21
            local v17, v18, v19 = pairs(v15.functions)

            while true do
                local v20
                v20, v21 = v17(v18, v19)

                if not v20 then
                    break
                end

                v19 = v20
                spawn(function() -- line: 92
                    -- upvalues:
                    --  [1] v21 (copy)
                    --  [2] arg4 (copy)
                    --  [3] Time (ref)

                    v21(arg4.Press, arg4.Time, Time)
                end)
            end

            Time = arg4.Time
        end

        return v15
    end

    local t_3 = {}
    local t_4 = {}

    function t_3.__index(_, arg6) -- line: 102
        -- upvalues:
        --  [1] t_4 (copy)

        if getmetatable(t_4)[arg6] == nil then
            t_4[arg6] = {}
        end

        return getmetatable(t_4)[arg6]
    end

    function t_3.__newindex(_, arg8, arg9) -- line: 108
        -- upvalues:
        --  [1] t_4 (copy)

        if getmetatable(t_4)[arg8] == nil then
            getmetatable(t_4)[arg8] = { val = arg9, changed = changefunc() }

            return
        end

        getmetatable(t_4)[arg8].val = arg9
        getmetatable(t_4)[arg8].changed:updatechanges(arg9)
    end

    setmetatable(t_4, t_3)
    UserInputService.InputBegan:connect(function(
        input_3: InputObject,
        gameProcessedEvent_1: boolean
    ) -- line: 120
        -- upvalues:
        --  [1] t_4 (copy)

        if not gameProcessedEvent_1 then
            if
                input_3.UserInputType ~= Enum.UserInputType.Keyboard
                and input_3.UserInputType ~= Enum.UserInputType.Gamepad1
            then
                if input_3.UserInputType == Enum.UserInputType.MouseButton2 then
                    t_4[Enum.UserInputType.MouseButton2.Name] = { Press = true, Time = tick() }
                end

                return
            end
        else
            return
        end

        t_4[input_3.KeyCode.Name] = { Press = true, Time = tick() }
    end)
    UserInputService.InputEnded:connect(function(
        input_4: InputObject,
        gameProcessedEvent_2: boolean
    ) -- line: 141
        -- upvalues:
        --  [1] t_4 (copy)

        if not gameProcessedEvent_2 then
            if
                input_4.UserInputType ~= Enum.UserInputType.Keyboard
                and input_4.UserInputType ~= Enum.UserInputType.Gamepad1
            then
                if input_4.UserInputType == Enum.UserInputType.MouseButton2 then
                    t_4[Enum.UserInputType.MouseButton2.Name] = { Press = false, Time = tick() }
                end

                return
            end
        else
            return
        end

        t_4[input_4.KeyCode.Name] = { Press = false, Time = tick() }
    end)
    do
        local v29 = false
        t_4.Q.changed:connect(function(value) -- line: 162
            -- upvalues:
            --  [1] v29 (ref)
            --  [2] MainModule_m (copy)
            --  [3] BodyEffects (copy)
            --  [4] LocalPlayer (copy)
            --  [5] Character (copy)
            --  [6] MainRemoteEvent (copy)

            if
                value
                and v29 == false
                and MainModule_m.Activate(BodyEffects)
                and LocalPlayer.DataFolder.Information:FindFirstChild("JJARC")
                and BodyEffects.Mask.Value == "[Breathing Mask]"
                and Character:FindFirstChild("In-gameMask")
            then
                v29 = true
                MainRemoteEvent:FireServer("BreathingHAMON")
                wait(2)
                v29 = false
            end
        end)
    end
    do
        local animationTrack_8 = Character.Humanoid.Animator:LoadAnimation(
            ReplicatedStorage.ClientAnimations.Block
        )
        t_4.F.changed:connect(function(arg15, _, _) -- line: 172
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("Block", arg15)
        end)
        t_4.ButtonY.changed:connect(function(value_1) -- line: 175
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("Block", value_1)
        end)

        function Blocking(arg19) -- line: 179
            -- upvalues:
            --  [1] animationTrack_8 (copy)

            if arg19 then
                animationTrack_8:Play()

                return
            end

            animationTrack_8:Stop()
        end
    end
    MainScreenGui:WaitForChild("Leaderboard")
    do
        local LeaderBoardVisible = _G.LeaderBoardVisible
        local LeaderBoardVisible_1 = _G.LeaderBoardVisible

        if LeaderBoardVisible == true or LeaderBoardVisible_1 == nil then
            MainScreenGui.Leaderboard.Visible = true
            _G.LeaderBoardVisible = true
        else
            MainScreenGui.Leaderboard.Visible = false
        end
    end
    do
        local v39 = _G
        local LeaderBoardVisible_2 = _G.LeaderBoardVisible
        v39.LeaderBoardVisible = LeaderBoardVisible_2 and false
    end
    t_4.Tab.changed:connect(function(value_2) -- line: 194
        -- upvalues:
        --  [1] MainScreenGui (copy)

        if value_2 then
            _G.LeaderBoardVisible = not _G.LeaderBoardVisible
            MainScreenGui.Leaderboard.Visible = _G.LeaderBoardVisible
        end
    end)
    do
        local v42 = false
        MainScreenGui.Leaderboard.TextButton.Activated:connect(function() -- line: 201
            -- upvalues:
            --  [1] v42 (ref)
            --  [2] MainScreenGui (copy)

            if v42 == false then
                game:GetService("TweenService"):Create(
                    MainScreenGui.Leaderboard,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(1, -205, 0, -200) }
                ):Play()
                MainScreenGui.Leaderboard.TextButton.Text = "OPEN"
                MainScreenGui.Leaderboard.TextButton.BackgroundColor3 = Color3.fromRGB(119, 255, 89)
            else
                game:GetService("TweenService"):Create(
                    MainScreenGui.Leaderboard,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(1, -205, 0, 5) }
                ):Play()
                MainScreenGui.Leaderboard.TextButton.Text = "CLOSE"
                MainScreenGui.Leaderboard.TextButton.BackgroundColor3 = Color3.fromRGB(
                    255,
                    131,
                    131
                )
            end

            wait(0.5)
            v42 = not v42
        end)
    end
    local v43 = false
    t_4.LeftShift.changed:connect(function(arg21, _, _) -- line: 220
        -- upvalues:
        --  [1] v43 (ref)

        if arg21 then
            v43 = true

            return
        end

        v43 = false
    end)
    UserInputService.InputBegan:Connect(function(
        input_5: InputObject,
        gameProcessedEvent_3: boolean
    ) -- line: 227
        -- upvalues:
        --  [1] v43 (ref)

        if gameProcessedEvent_3 then
            return
        end

        if
            input_5.UserInputType == Enum.UserInputType.Gamepad1
            and input_5.KeyCode == Enum.KeyCode.ButtonL3
        then
            v43 = not v43
        end
    end)
    local v44 = false
    MainScreenGui.MobileLayout.Sprint.Activated:Connect(function() -- line: 237
        -- upvalues:
        --  [1] v44 (ref)
        --  [2] v43 (ref)

        local UserInputState_Begin = Enum.UserInputState.Begin

        if UserInputState_Begin and UserInputState_Begin == Enum.UserInputState.Begin then
            v44 = not v44
            v43 = v44
        end
    end)
    local v45 = true
    local v46 = false
    t_4.MouseButton2.changed:connect(function(arg26, _, _) -- line: 247
        -- upvalues:
        --  [1] v45 (ref)
        --  [2] v46 (ref)

        if v45 == false then
            return
        end

        v46 = arg26

        if v46 == false then
            v45 = false
            wait(0.1)
            v45 = true
        end
    end)
    t_4.ButtonL2.changed:connect(function(value_3) -- line: 258
        -- upvalues:
        --  [1] v45 (ref)
        --  [2] v46 (ref)

        if v45 == false then
            return
        end

        v46 = value_3

        if v46 == false then
            v45 = false
            wait(0.1)
            v45 = true
        end
    end)
    local v47 = false
    local v48 = false
    local v49 = 0

    local function show_quickdeath() -- line: 273
        -- upvalues:
        --  [1] v49 (ref)
        --  [2] MainScreenGui (copy)
        --  [3] LocalPlayer (copy)
        --  [4] ReplicatedStorage (copy)

        v49 += 1
        local v50 = v49
        local QuickReset = MainScreenGui.QuickDeath.Inner.QuickReset
        MainScreenGui.QuickDeath.Visible = false
        QuickReset.Active = false
        QuickReset.Text = "QUICK RESET"

        if v50 ~= v49 then
            return
        end

        local Character_1 = LocalPlayer.Character
        local v51 = Character_1

        if v51 then
            v51 = Character_1:FindFirstChild("BodyEffects")
        end

        local v52 = v51

        if v52 then
            v52 = v51:FindFirstChild("K.O")
        end

        v51 = Character_1

        if v51 then
            v51 = Character_1:GetAttribute("Killer")
        end

        local v53 = Character_1

        if v53 then
            v53 = Character_1:FindFirstChild("GRABBING_CONSTRAINT")
        end

        local BattleRoyale = ReplicatedStorage:FindFirstChild("BattleRoyale")
        local v54 = if BattleRoyale ~= nil then if BattleRoyale.Value ~= true then if v52 ~= nil then if v52.Value == true then if typeof(
            v51
        ) == "string" then if v51 == "" then false else v53 == nil else false else false else false else false else false

        if not v54 then
            return
        end

        MainScreenGui.QuickDeath.Visible = true

        for index = 4, 1, -1 do
            if v50 ~= v49 then
                return
            end

            QuickReset.Text = tostring(index)
            task.wait(1)
        end

        if v50 ~= v49 then
            return
        end

        QuickReset.Text = "QUICK RESET"
        QuickReset.Active = true
    end

    local function do_quickdeath() -- line: 320
        -- upvalues:
        --  [1] v48 (ref)
        --  [2] LocalPlayer (copy)
        --  [3] MainRemoteEvent (copy)
        --  [4] show_quickdeath (copy)

        if v48 then
            return
        end

        local Character_2 = LocalPlayer.Character
        local v55 = Character_2

        if v55 then
            v55 = Character_2:FindFirstChild("BodyEffects")
        end

        local v56 = v55

        if v56 then
            v56 = v55:FindFirstChild("K.O")
        end

        v55 = Character_2

        if v55 then
            v55 = Character_2:GetAttribute("Killer")
        end

        local v57 = Character_2

        if v57 then
            v57 = Character_2:FindFirstChild("GRABBING_CONSTRAINT")
        end

        if not v56 or not v56.Value or typeof(v55) ~= "string" or v55 == "" or v57 then
            return
        end

        v48 = true
        MainRemoteEvent:FireServer("Stomp")
        task.delay(1.2, function() -- line: 338
            -- upvalues:
            --  [1] v48 (ref)
            --  [2] show_quickdeath (ref)

            v48 = false
            show_quickdeath()
        end)
    end

    local function v27_1() --[[ v27 ]] -- line: 344
        -- upvalues:
        --  [1] v48 (ref)
        --  [2] LocalPlayer (copy)
        --  [3] do_quickdeath (copy)
        --  [4] v47 (ref)
        --  [5] MainModule_m (copy)
        --  [6] animationTrack_4 (copy)
        --  [7] MainRemoteEvent (copy)

        if v48 then
            return
        end

        local Character_3 = LocalPlayer.Character

        if Character_3 then
            Character_3:FindFirstChild("BodyEffects")
        end

        local v58 = Character_3

        if v58 then
            v58 = Character_3:FindFirstChild("BodyEffects")
        end

        local v59 = Character_3

        if v59 then
            v59 = Character_3:GetAttribute("Killer")
        end

        local v60 = v58
        v58 = v60

        if v58 then
            v58 = v60:FindFirstChild("K.O")
        end

        local v61 = Character_3

        if v61 then
            v61 = Character_3:FindFirstChild("GRABBING_CONSTRAINT")
        end

        if v58 and v58.Value == true and typeof(v59) == "string" and v59 ~= "" then
            if not v61 then
                do_quickdeath()
            end

            return
        end

        if v47 == false and MainModule_m.Activate(v60) then
            v47 = true
            v61 = OverlapParams.new()
            v61.FilterType = Enum.RaycastFilterType.Exclude
            v61.FilterDescendantsInstances = { Character_3, unpack(MainModule_m.Ignored) }
            v59 = Character_3:FindFirstChild("HumanoidRootPart") or Character_3:FindFirstChild(
                "LowerTorso"
            )
            v58 = nil

            if v59 then
                for _, val in ipairs(
                    (workspace:GetPartBoundsInBox(
                        v59.CFrame * CFrame.new(0, -3, 0),
                        Vector3.new(6, 8, 6),
                        v61
                    ))
                ) do
                    if val:IsDescendantOf(workspace.Players) then
                        local v64 = val:FindFirstAncestorOfClass("Model")
                        local v65 = v64

                        if v65 then
                            v65 = v64:FindFirstChildOfClass("Humanoid")
                        end

                        local v66 = v64

                        if v66 then
                            v66 = v64:FindFirstChild("BodyEffects")
                        end

                        v64 = v66

                        if v64 then
                            v64 = v66:FindFirstChild("K.O")
                        end

                        if v65 and v65 ~= Character_3:FindFirstChildOfClass("Humanoid") and v64 and v64.Value == true then
                            v58 = v65
                            break
                        end
                    end
                end
            end

            if v58 then
                animationTrack_4:Play(0.1, 1, 1.5)
                task.wait(0.75)
                MainRemoteEvent:FireServer("Stomp")
                task.wait(0.4)
            end

            v47 = false
        end
    end

    do
        local function set_lolll(arg30) -- line: 410
            -- upvalues:
            --  [1] show_quickdeath (copy)
            --  [2] v49 (ref)
            --  [3] MainScreenGui (copy)

            arg30:WaitForChild("BodyEffects"):WaitForChild("K.O"):GetPropertyChangedSignal("Value"):Connect(
                show_quickdeath
            )
            arg30:GetAttributeChangedSignal("Killer"):Connect(show_quickdeath)
            arg30.ChildAdded:Connect(function(child: Instance) -- line: 418
                -- upvalues:
                --  [1] v49 (ref)
                --  [2] MainScreenGui (ref)

                if child.Name == "GRABBING_CONSTRAINT" then
                    v49 += 1
                    MainScreenGui.QuickDeath.Visible = false
                end
            end)
            arg30.ChildRemoved:Connect(function(child_1: Instance) -- line: 425
                -- upvalues:
                --  [1] show_quickdeath (ref)

                if child_1.Name == "GRABBING_CONSTRAINT" then
                    show_quickdeath()
                end
            end)
            show_quickdeath()
        end

        MainScreenGui.QuickDeath.Inner.QuickReset.Activated:Connect(v27_1)
        LocalPlayer.CharacterAdded:Connect(set_lolll)

        if LocalPlayer.Character then
            task.spawn(set_lolll, LocalPlayer.Character)
        end
    end
    MainScreenGui.MobileLayout.Stomp.Activated:Connect(function() -- line: 442
        -- upvalues:
        --  [1] v27_1 (copy)

        v27_1(true)
    end)
    local decodedValue_2 = game:GetService("HttpService"):JSONDecode(
        LocalPlayer:FindFirstChild("DataFolder"):FindFirstChild("Information").Keybinds.Value
    )
    t_4[decodedValue_2.Stomp].changed:connect(function(arg33, _, _) -- line: 451
        -- upvalues:
        --  [1] v27_1 (copy)

        if arg33 then
            v27_1()
        end
    end)
    t_4[decodedValue_2.Greet].changed:connect(function(value_4) -- line: 457
        -- upvalues:
        --  [1] MainRemoteEvent (copy)

        if value_4 then
            MainRemoteEvent:FireServer("AnimationPack", "Greet")
        end
    end)
    t_4[decodedValue_2.YungBlud or "P"].changed:connect(function(value_5) -- line: 465
        -- upvalues:
        --  [1] MainRemoteEvent (copy)

        if value_5 then
            MainRemoteEvent:FireServer("AnimationPack", "Yung Blud Happier")
        end
    end)
    t_4[decodedValue_2.Lay].changed:connect(function(value_6) -- line: 471
        -- upvalues:
        --  [1] MainRemoteEvent (copy)

        if value_6 then
            MainRemoteEvent:FireServer("AnimationPack", "Lay")
        end
    end)
    t_4.DPadDown.changed:connect(function(value_7) -- line: 476
        -- upvalues:
        --  [1] v27_1 (copy)

        if value_7 then
            v27_1()
        end
    end)
    local v67 = false
    MainScreenGui.MobileLayout.Crouch.Activated:Connect(function() -- line: 483
        -- upvalues:
        --  [1] v67 (ref)

        local UserInputState_Begin_1 = Enum.UserInputState.Begin

        if UserInputState_Begin_1 then
            if UserInputState_Begin_1 == Enum.UserInputState.Begin then
                v67 = not v67

                return
            end

            return
        else
            return
        end
    end)
    t_4[decodedValue_2.Crouch].changed:connect(function(arg40, _, _) -- line: 502
        -- upvalues:
        --  [1] v67 (ref)

        v67 = arg40
    end)
    t_4.ButtonB.changed:connect(function(value_8) -- line: 505
        -- upvalues:
        --  [1] v67 (ref)

        v67 = value_8
    end)
    local v68 = false

    local function Carry() -- line: 511
        -- upvalues:
        --  [1] v68 (ref)
        --  [2] BodyEffects (copy)
        --  [3] Character (copy)
        --  [4] MainRemoteEvent (copy)
        --  [5] v67 (ref)

        if
            v68 == false
            and BodyEffects.Attacking.Value == false
            and BodyEffects["K.O"].Value == false
            and Character:FindFirstChild("GRABBING_CONSTRAINT") == nil
        then
            v68 = true
            MainRemoteEvent:FireServer("Grabbing", v67)
            wait(0.5)
            v68 = false
        end
    end

    MainScreenGui.MobileLayout.Carry.Activated:Connect(function() -- line: 519
        -- upvalues:
        --  [1] Carry (copy)

        Carry(true)
    end)
    t_4[decodedValue_2.Carry].changed:connect(function(arg44, _, _) -- line: 524
        -- upvalues:
        --  [1] Carry (copy)

        if arg44 then
            Carry()
        end
    end)
    t_4.DPadUp.changed:connect(function(value_9) -- line: 529
        -- upvalues:
        --  [1] Carry (copy)

        if value_9 then
            Carry()
        end
    end)
    MainScreenGui.MobileLayout.Reload.Activated:Connect(function() -- line: 537
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] Character (copy)
        --  [3] MainRemoteEvent (copy)

        local v69 = MainModule_m.GunHold(Character)

        if v69 then
            MainRemoteEvent:FireServer("Reload", v69[1])
        end
    end)
    t_4[decodedValue_2.Reload].changed:connect(function(arg48, _, _) -- line: 546
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] Character (copy)
        --  [3] MainRemoteEvent (copy)

        if not arg48 then
            return
        end

        local v70 = MainModule_m.GunHold(Character)

        if v70 then
            MainRemoteEvent:FireServer("Reload", v70[1])
        end
    end)
    t_4.ButtonX.changed:connect(function(value_10) -- line: 560
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] Character (copy)
        --  [3] MainRemoteEvent (copy)

        if not value_10 then
            return
        end

        local v71 = MainModule_m.GunHold(Character)

        if v71 then
            MainRemoteEvent:FireServer("Reload", v71[1])
        end
    end)
    do
        local function v72(u1: userdata) -- line: 575
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] MainRemoteEvent (copy)

            if not u1 then
                return
            end

            if u1:FindFirstChild("Ammo") then
                u1.Ammo:GetPropertyChangedSignal("Value"):Connect(function() -- line: 582
                    -- upvalues:
                    --  [1] LocalPlayer (ref)
                    --  [2] u1 (copy)
                    --  [3] MainRemoteEvent (ref)

                    if not LocalPlayer.DataFolder.Information.AutoReload.Value then
                        return
                    end

                    if u1.Ammo.Value == 0 then
                        MainRemoteEvent:FireServer("Reload", u1)
                    end
                end)
            end
        end

        Character.ChildAdded:Connect(function(child_23: Instance) -- line: 596
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] Character (copy)
            --  [3] v72 (copy)

            if child_23:IsA("Tool") then
                local v73 = MainModule_m.GunHold(Character)

                if v73 then
                    v72(v73[1])
                end
            end
        end)
    end
    local MobileStyle = LocalPlayer:WaitForChild("DataFolder"):WaitForChild("Information"):WaitForChild(
        "MobileStyle"
    )
    do
        local function bind_old() -- line: 610
            -- upvalues:
            --  [1] ContextActionService (copy)
            --  [2] v27_1 (copy)
            --  [3] v44 (ref)
            --  [4] v43 (ref)
            --  [5] v67 (ref)
            --  [6] BodyEffects (copy)
            --  [7] Carry (copy)
            --  [8] MainModule_m (copy)
            --  [9] Character (copy)
            --  [10] MainRemoteEvent (copy)
            --  [11] MainScreenGui (copy)

            ContextActionService:UnbindAction("Stomp")
            ContextActionService:UnbindAction("Sprint")
            ContextActionService:UnbindAction("Crouch")
            ContextActionService:UnbindAction("Carry")
            ContextActionService:UnbindAction("Reload")
            ContextActionService:BindAction("Stomp", v27_1, true, "Stomp")
            ContextActionService:SetImage("Stomp", "rbxassetid://5500317148")
            ContextActionService:SetPosition("Stomp", UDim2.new(0.65, 0, 0, -35))
            ContextActionService:BindAction("Sprint", function(_, arg54) -- line: 621
                -- upvalues:
                --  [1] v44 (ref)
                --  [2] v43 (ref)

                if arg54 == Enum.UserInputState.Begin then
                    v44 = not v44
                    v43 = v44
                end
            end, true, "Sprint")
            ContextActionService:SetImage("Sprint", "rbxassetid://5500316788")
            ContextActionService:SetPosition("Sprint", UDim2.new(0.65, 0, 0, 0))
            ContextActionService:BindAction("Crouch", function(arg55, arg56) -- line: 630
                -- upvalues:
                --  [1] v67 (ref)
                --  [2] BodyEffects (ref)

                if arg56 then
                    if arg56 == Enum.UserInputState.Begin then
                        v67 = not v67
                        arg55 = v67
                    else
                        arg55 = v67
                    end
                end

                v67 = arg55
                BodyEffects.Crouching.Value = true
            end, true, "Crouch")
            ContextActionService:SetImage("Crouch", "rbxassetid://5500316222")
            ContextActionService:SetPosition("Crouch", UDim2.new(0.65, 0, 0, 35))
            ContextActionService:BindAction("Carry", Carry, true, "Carry")
            ContextActionService:SetImage("Carry", "rbxassetid://5500315978")
            ContextActionService:SetPosition("Carry", UDim2.new(0.65, 0, 0, -70))
            ContextActionService:BindAction("Reload", function() -- line: 650
                -- upvalues:
                --  [1] MainModule_m (ref)
                --  [2] Character (ref)
                --  [3] MainRemoteEvent (ref)

                local v78 = MainModule_m.GunHold(Character)

                if v78 then
                    MainRemoteEvent:FireServer("Reload", v78[1])
                end
            end, true, "Reload")
            ContextActionService:SetImage("Reload", "rbxassetid://5500316505")
            ContextActionService:SetPosition("Reload", UDim2.new(0.65, 0, 0, -105))
            MainScreenGui.Crew.BottomLeft.Frame.Task.Visible = true
        end

        local function bind_new() -- line: 665
            -- upvalues:
            --  [1] ContextActionService (copy)
            --  [2] MainScreenGui (copy)

            ContextActionService:UnbindAction("Stomp")
            ContextActionService:UnbindAction("Sprint")
            ContextActionService:UnbindAction("Crouch")
            ContextActionService:UnbindAction("Carry")
            ContextActionService:UnbindAction("Reload")
            MainScreenGui.Crew.BottomLeft.Frame.Task.Visible = false
        end

        local function UpdateMobileStyle() -- line: 675
            -- upvalues:
            --  [1] MobileStyle (copy)
            --  [2] bind_old (copy)
            --  [3] bind_new (copy)

            if MobileStyle.Value == "Old" then
                bind_old()

                return
            end

            if MobileStyle.Value == "New" then
                bind_new()
            end
        end

        if MobileStyle.Value == "Old" then
            bind_old()
        elseif MobileStyle.Value == "New" then
            bind_new()
        end

        MobileStyle.Changed:Connect(UpdateMobileStyle)
    end

    if MainModule_m.IsMobile() then
        MainScreenGui.Crew.BottomLeft.Frame.MouseLock.Visible = true
        _G.UpdateAimed(false)
    end

    if UserInputService.GamepadEnabled then
        workspace.DescendantAdded:connect(function(descendant_5: Instance) -- line: 692
            if descendant_5.Name == "Blood_Decal" then
                descendant_5.Transparency = 1

                return
            end

            if descendant_5.Name == "BloodParticle" then
                descendant_5.Transparency = NumberSequence.new(1)
            end
        end)
    end

    BodyEffects.ChildAdded:connect(function(child_24: Instance) -- line: 705
        if child_24.Name == "Block" then
            Blocking(true)
        end
    end)
    BodyEffects.ChildRemoved:connect(function(child_25: Instance) -- line: 710
        if child_25.Name == "Block" then
            Blocking(false)
        end
    end)
    MainScreenGui.AmmoFrame.Visible = false
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
    BodyEffects["K.O"].Changed:Connect(function(arg60) -- line: 721
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] Character (copy)
        --  [3] StarterGui (copy)

        if arg60 then
            CurrentCamera.CameraSubject = Character.UpperTorso
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

            return
        end

        CurrentCamera.CameraSubject = Character.Humanoid
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
    end)
    do
        local Value_1 = LocalPlayer.DataFolder.Currency.Value

        local function makeMoneyChangeGUI(arg61) -- line: 733
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] MainScreenGui (copy)

            script.CurrencySound:Play()
            local color_2

            if arg61 > 0 then
                color_2 = Color3.fromRGB(95, 255, 87)
                arg61 = "+ $" .. MainModule_m.AddComma(arg61)
            else
                color_2 = Color3.fromRGB(194, 0, 0)
                arg61 = "- $" .. MainModule_m.AddComma((math.abs(arg61)))
            end

            local MONEYDELTA_TextLabel = Instance.new("TextLabel")
            MONEYDELTA_TextLabel.Name = "MONEYDELTA"
            MONEYDELTA_TextLabel.Text = arg61
            MONEYDELTA_TextLabel.BackgroundTransparency = 1
            MONEYDELTA_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            MONEYDELTA_TextLabel.Position = UDim2.new(0.5, 0, 0, 40)
            MONEYDELTA_TextLabel.TextColor3 = color_2
            MONEYDELTA_TextLabel.Size = UDim2.new(0, 50, 0, 50)
            MONEYDELTA_TextLabel.Font = Enum.Font.GothamBold
            MONEYDELTA_TextLabel.TextSize = 25
            MONEYDELTA_TextLabel.Parent = MainScreenGui
            delay(0.3, function() -- line: 754
                -- upvalues:
                --  [1] MONEYDELTA_TextLabel (copy)

                game:GetService("TweenService"):Create(
                    MONEYDELTA_TextLabel,
                    TweenInfo.new(1),
                    { Position = UDim2.new(0.5, 0, 0, -40), TextTransparency = 1 }
                ):Play()
                wait(1)
                MONEYDELTA_TextLabel:Destroy()
            end)
        end

        LocalPlayer:WaitForChild("DataFolder").Currency.Changed:connect(function() -- line: 764
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainModule_m (copy)
            --  [3] LocalPlayer (copy)
            --  [4] Value_1 (ref)
            --  [5] makeMoneyChangeGUI (copy)

            MainScreenGui.MoneyText.Text = "$" .. MainModule_m.AddComma(
                LocalPlayer:WaitForChild("DataFolder").Currency.Value
            )

            if Value_1 ~= nil then
                makeMoneyChangeGUI(LocalPlayer:WaitForChild("DataFolder").Currency.Value - Value_1)
            end

            Value_1 = LocalPlayer:WaitForChild("DataFolder").Currency.Value
        end)
    end
    MainScreenGui.MoneyText.Text = "$" .. MainModule_m.AddComma(
        LocalPlayer:WaitForChild("DataFolder").Currency.Value
    )
    BodyEffects:WaitForChild("GunShotChanges")
    local _ = {}
    do
        local t_15 = {
            "[Double-Barrel SG]",
            "[Flintlock]",
            "[Revolver]",
            "[SMG]",
            "[Shotgun]",
            "[Silencer]",
            "[TacticalShotgun]"
        }
        LocalPlayer.Character.ChildAdded:Connect(function(child_26: userdata) -- line: 791
            -- upvalues:
            --  [1] t_15 (copy)
            --  [2] MainRemoteEvent (copy)

            if child_26:IsA("Tool") then
                for _, val_1 in ipairs(t_15) do
                    if child_26.Name == val_1 then
                        child_26:GetPropertyChangedSignal("Grip"):Connect(function() -- line: 795
                            -- upvalues:
                            --  [1] MainRemoteEvent (ref)

                            MainRemoteEvent:FireServer("ManManDudeDude")
                        end)
                    end
                end
            end
        end)

        for _, child_2 in ipairs(LocalPlayer.Character:GetChildren()) do
            if child_2:IsA("Tool") then
                for _, val_2 in ipairs(t_15) do
                    if child_2.Name == val_2 then
                        child_2:GetPropertyChangedSignal("Grip"):Connect(function() -- line: 807
                            -- upvalues:
                            --  [1] MainRemoteEvent (copy)

                            MainRemoteEvent:FireServer("ManManDudeDude")
                        end)
                    end
                end
            end
        end
    end
    BodyEffects.GunShotChanges.Changed:connect(function() -- line: 814
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] Character (copy)
        --  [3] animationTrack_2 (copy)
        --  [4] animationTrack_3 (copy)

        local v84 = MainModule_m.GunHold(Character)

        if v84 == nil or v84 == false then
            return
        end

        local v85 = not v84 or not v84[1] or not (v84[1].Ammo.Value <= 0)

        if v84[1].Name == "[Flamethrower]" then
            return
        end

        if
            _G.Aimed
            or v84[1].Name == "[Shotgun]"
            or v84[1].Name == "[Rifle]"
            or v84[1].Name == "[TacticalShotgun]"
            or v84[1].Name == "[AR]"
            or v84[1].Name == "[AUG]"
            or v84[1].Name == "[AK47]"
            or v84[1].Name == "[Scar]"
            or v84[1].Name == "[LMG]"
            or v84[1].Name == "[SilencerAR]"
        then
            if v85 then
                if v84[1].Name ~= "[Minigun]" then
                    animationTrack_2:Play()
                end

                return
            end
        elseif v85 and v84[1].Name ~= "[Minigun]" then
            animationTrack_3:Play(0.100000001, 1, 1.25)
        end
    end)

    function ReplicatedStorage.RemoteFunction.RemoteFunction.OnClientInvoke(arg62, ...) -- line: 841
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] Character (copy)
        --  [3] mouse (copy)
        --  [4] animationTrack_2 (copy)
        --  [5] animationTrack_3 (copy)

        if arg62 == "Aim" then
            local v86, v87 = ...
            local v88 = MainModule_m.GunHold(Character)

            if v88 == nil or v88 == false then
                return
            end

            local v89 = not v88 or not v88[1] or not (v88[1].Ammo.Value <= 0)
            local Unit

            if _G.Aimed or v88[1].Name == "[Shotgun]" or v88[1].Name == "[Rifle]" or v88[1].Name == "[AR]" then
                Unit = (mouse.Hit.p - v86).unit

                if v89 then
                    animationTrack_2:Play()
                end
            else
                local P = mouse.Hit.p
                local v91 = math.random() > 0.5 and math.random() or math.random() * -1
                Unit = (P + Vector3.new(0, v91, 0) - v86).unit

                if v89 then
                    animationTrack_3:Play(0.100000001, 1, 1.25)
                end
            end

            if _G.GUN_COMBAT_TOGGLE then
                if v87 ~= true then
                    for _, val_3 in pairs(workspace.Players:GetChildren()) do
                        if
                            val_3 ~= Character
                            and val_3:FindFirstChild("Humanoid")
                            and val_3.Humanoid.Health > 0
                            and val_3:FindFirstChild("UpperTorso")
                            and (val_3.UpperTorso.Position - Character.UpperTorso.Position).magnitude < 5
                        then
                            return true
                        end
                    end

                    return Unit
                end

                return Unit
            else
                return Unit
            end
        else
            if arg62 == "MOUSEPOS" then
                return mouse.Hit.p
            end

            return
        end
    end

    CurrentCamera:ClearAllChildren()
    Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.ClientAnimations.Bicycling)
    Character.Humanoid.Animator:LoadAnimation(ReplicatedStorage.ClientAnimations.CartRide)
    local t_16 = {}

    local function v_u_181(arg63) -- line: 894
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.BattleRoyaleAlives.VictoryRoyale.Image = if arg63 ~= 1 then _G.BattleRoyaleTeam2 else _G.BattleRoyaleTeam1
        MainScreenGui.BattleRoyaleAlives.VictoryRoyale.Size = UDim2.new(0, 0, 0, 0)
        MainScreenGui.BattleRoyaleAlives.VictoryRoyale.Visible = true
        game:GetService("TweenService"):Create(
            MainScreenGui.BattleRoyaleAlives.VictoryRoyale,
            TweenInfo.new(
                0.75,
                Enum.EasingStyle.Bounce,
                Enum.EasingDirection.In,
                0,
                false,
                0
            ),
            { Size = UDim2.new(0, 200, 0, 200) }
        ):Play()
        MainScreenGui.BattleRoyaleAlives.VictoryRoyale.VictoryMusic:Play()
        delay(15, function() -- line: 909
            -- upvalues:
            --  [1] MainScreenGui (ref)

            game:GetService("TweenService"):Create(
                MainScreenGui.BattleRoyaleAlives.VictoryRoyale,
                TweenInfo.new(5),
                { ImageTransparency = 1 }
            ):Play()
            game:GetService("TweenService"):Create(
                MainScreenGui.BattleRoyaleAlives.VictoryRoyale.Trophy,
                TweenInfo.new(5),
                { ImageTransparency = 1 }
            ):Play()
        end)
    end

    MainRemoteEvent:FireServer("IS_MOBILE", MainModule_m.IsMobile())

    if _G.updateFerrisWheel == nil then
        _G.updateFerrisWheel = false
        _G.updateBullAnimation = false
    end

    for _, child_3 in pairs(workspace.Ignored.Shop:GetChildren()) do
        if child_3:FindFirstChild("Highlight") then
            child_3.Highlight:Destroy()
        end

        if child_3:FindFirstChild("ClickDetector") then
            local ClickDetector = child_3.ClickDetector
            ClickDetector.MouseHoverEnter:Connect(function() -- line: 933
                -- upvalues:
                --  [1] child_3 (copy)

                local Highlight = Instance.new("Highlight", child_3)
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
                Highlight.FillTransparency = 1
                Highlight.OutlineTransparency = 1
                Highlight.OutlineColor = Color3.fromRGB(0)
            end)
            ClickDetector.MouseHoverLeave:Connect(function() -- line: 940
                -- upvalues:
                --  [1] child_3 (copy)

                if child_3:FindFirstChild("Highlight") then
                    child_3.Highlight:Destroy()
                end
            end)
        end
    end

    do
        local function GetClosestPlayer() -- line: 952
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] UserInputService (copy)

            for _, val_4 in game:GetService("Players"):GetPlayers() do
                if val_4 ~= LocalPlayer then
                    local Character_4 = val_4.Character

                    if Character_4 then
                        local PrimaryPart = Character_4.PrimaryPart

                        if PrimaryPart then
                            local screenPoint, isOnScreen = workspace.CurrentCamera:WorldToScreenPoint(
                                PrimaryPart.Position
                            )

                            if
                                isOnScreen
                                and (Vector2.new(screenPoint.X, screenPoint.Y) - UserInputService:GetMouseLocation()).Magnitude < 50
                            then
                                return val_4
                            end
                        end
                    end
                end
            end
        end

        local function v303(arg64) -- line: 974
            local v95 = tostring(arg64)

            for index_1 = #v95 - 3, 1, -3 do
                v95 = v95:sub(1, index_1) .. "," .. v95:sub(index_1 + 1)
            end

            return v95
        end

        function ReplicatedStorage.MainRemotes.InvokeServer.OnClientInvoke(arg65) -- line: 981
            -- upvalues:
            --  [1] mouse (copy)
            --  [2] GetClosestPlayer (copy)

            if arg65 == "MOUSEPOS" then
                return mouse.Hit.Position
            end

            if arg65 == "MOUSETARGET" then
                return GetClosestPlayer()
            end
        end

        local t_20 = {
            "19003948",
            "19003957",
            "19003971",
            "19003978",
            "19003982",
            "19003990",
            "19003998"
        }
        local t_21 = { "19323823", "19323854" }

        local function v98(n1: number) -- line: 1004
            -- upvalues:
            --  [1] MainScreenGui (copy)

            local Buy = MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry.Corrupted:FindFirstChild(
                "Buy"
            )
            local Bought = MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry.Corrupted:FindFirstChild(
                "Bought"
            )

            if Bought then
                Bought.Text = `{n1}/750`
            end

            if Buy then
                if n1 <= 0 then
                    Buy.Visible = false

                    return
                end

                Buy.Visible = true
            end
        end

        MainRemoteEvent.OnClientEvent:connect(function(arg66, ...) -- line: 1027
            -- upvalues:
            --  [1] ReplicatedStorage (copy)
            --  [2] LocalPlayer (copy)
            --  [3] v98 (copy)
            --  [4] t_21 (copy)
            --  [5] MainScreenGui (copy)
            --  [6] t_20 (copy)
            --  [7] GunHandler_m (copy)
            --  [8] v303 (copy)
            --  [9] v_u_181 (copy)
            --  [10] t_16 (copy)
            --  [11] MainRemoteEvent (copy)
            --  [12] RunService (copy)
            --  [13] Character (copy)
            --  [14] CurrentCamera (copy)

            if arg66 == "BrHandler" then
                local v99 = ({ ... })[1] or {}
                local v100 = v99.Center or workspace.Ignored.CENTER_OF_MAP.Position
                v99 = {}
                local v102 = ReplicatedStorage.BattleRoyaleAssets.CylinderFF:Clone()
                v102.Parent = workspace.Ignored.Siren.Radius
                v102.Position = Vector3.new(v100.X, v102.Position.Y, v100.Z)

                if v102:FindFirstChild("CylinderFF") then
                    v102.CylinderFF.Position = Vector3.new(
                        v100.X,
                        v102.CylinderFF.Position.Y,
                        v100.Z
                    )
                end

                coroutine.wrap(function() -- line: 1043
                    -- upvalues:
                    --  [1] v102 (copy)

                    local function v105(vec1: Vector3, n2: number) -- line: 1044
                        -- upvalues:
                        --  [1] v102 (ref)

                        local tween = game:GetService("TweenService"):Create(
                            v102,
                            TweenInfo.new(n2, Enum.EasingStyle.Linear),
                            { Size = vec1 }
                        )
                        local v104 = if v102:FindFirstChild("CylinderFF") then game:GetService(
                            "TweenService"
                        ):Create(
                            v102.CylinderFF,
                            TweenInfo.new(n2, Enum.EasingStyle.Linear),
                            { Size = vec1 }
                        ) else nil
                        tween:Play()

                        if v104 then
                            v104:Play()
                        end
                    end

                    for _ = 1, 5 do
                        task.wait(40)
                        local v106 = v102.Size * Vector3.new(0.5, 1, 0.5)
                        pcall(function() -- line: 1057
                            -- upvalues:
                            --  [1] v105 (copy)
                            --  [2] v106 (copy)

                            v105(v106, 40)
                        end)
                        task.wait(5)
                    end
                end)()
            end

            if arg66 == "Effects" then
                task.spawn(function() --[[ play_juzz ]] -- line: 1065
                    -- upvalues:
                    --  [1] LocalPlayer (ref)

                    local EffectSound_PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
                    local ScreenGui = Instance.new("ScreenGui")
                    ScreenGui.IgnoreGuiInset = true
                    ScreenGui.DisplayOrder = 10000
                    ScreenGui.ResetOnSpawn = false
                    ScreenGui.Parent = EffectSound_PlayerGui

                    for _ = 1, 10 do
                        local EffectSound_PlayerGui = Instance.new("Sound")
                        EffectSound_PlayerGui.Name = "EffectSound"
                        EffectSound_PlayerGui.SoundId = "rbxassetid://126633017356330"
                        EffectSound_PlayerGui.Volume = 10
                        EffectSound_PlayerGui.Parent = ScreenGui
                        EffectSound_PlayerGui:Play()
                        EffectSound_PlayerGui.Ended:Connect(function() -- line: 1084
                            -- upvalues:
                            --  [1] EffectSound_PlayerGui (copy)

                            EffectSound_PlayerGui:Destroy()
                        end)
                    end

                    task.wait(0.15)

                    for _ = 1, 100 do
                        if not ScreenGui.Parent then
                            break
                        end

                        local Splat_ImageLabel = Instance.new("ImageLabel")
                        Splat_ImageLabel.Name = "Splat"
                        Splat_ImageLabel.BackgroundTransparency = 1
                        Splat_ImageLabel.Image = "rbxassetid://138713872592315"
                        Splat_ImageLabel.ImageColor3 = Color3.fromRGB(255, 255, 255)
                        Splat_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                        Splat_ImageLabel.Size = UDim2.fromOffset(0, 0)
                        local v109 = math.random(5, 95) / 100
                        Splat_ImageLabel.Position = UDim2.fromScale(v109, math.random(5, 85) / 100)
                        Splat_ImageLabel.Rotation = math.random(-90, 90)
                        Splat_ImageLabel.ImageTransparency = 0
                        Splat_ImageLabel.Parent = ScreenGui
                        local randomValue = math.random(130, 260)
                        local TweenService_8 = game:GetService("TweenService")
                        local tweenInfo_8 = TweenInfo.new(
                            0.12,
                            Enum.EasingStyle.Back,
                            Enum.EasingDirection.Out
                        )
                        TweenService_8 = TweenService_8:Create(
                            Splat_ImageLabel,
                            tweenInfo_8,
                            { Size = UDim2.fromOffset(randomValue, randomValue) }
                        )
                        TweenService_8:Play()
                        TweenService_8.Completed:Once(function() -- line: 1128
                            -- upvalues:
                            --  [1] Splat_ImageLabel (copy)
                            --  [2] v109 (copy)

                            if not Splat_ImageLabel.Parent then
                                return
                            end

                            task.wait(1)

                            if not Splat_ImageLabel.Parent then
                                return
                            end

                            local TweenService_9 = game:GetService("TweenService")
                            local v110 = Splat_ImageLabel
                            local tweenInfo_9 = TweenInfo.new(
                                1.5,
                                Enum.EasingStyle.Quad,
                                Enum.EasingDirection.In
                            )
                            TweenService_9 = TweenService_9:Create(
                                v110,
                                tweenInfo_9,
                                {
                                    Position = UDim2.fromScale(
                                        v109 + math.random(-10, 10) / 100,
                                        1.3
                                    ),
                                    Rotation = Splat_ImageLabel.Rotation + math.random(-180, 180),
                                    ImageTransparency = 1
                                }
                            )
                            TweenService_9:Play()
                            TweenService_9.Completed:Once(function() -- line: 1158
                                -- upvalues:
                                --  [1] Splat_ImageLabel (ref)

                                Splat_ImageLabel:Destroy()
                            end)
                        end)
                    end

                    task.delay(4, function() -- line: 1164
                        -- upvalues:
                        --  [1] ScreenGui (copy)

                        if ScreenGui.Parent then
                            ScreenGui:Destroy()
                        end
                    end)
                end)
            end

            if arg66 == "EndZone" and workspace.Ignored.Siren.Radius:FindFirstChild("CylinderFF") then
                workspace.Ignored.Siren.Radius.CylinderFF:Destroy()
            end

            if arg66 == "ColorfulChanges" then
                local v112 = ...
                local v113 = 0

                while v112 do
                    if not v112.Parent or not v112:IsDescendantOf(workspace) then
                        break
                    end

                    local color_3 = Color3.fromHSV(v113 % 1, 1, 1)

                    if v112:IsA("Texture") then
                        v112.Color3 = color_3
                    elseif v112:IsA("ParticleEmitter") then
                        v112.Color = ColorSequence.new(color_3, color_3, color_3)
                    elseif v112:IsA("Trail") then
                        v112.Color = ColorSequence.new(color_3, color_3)
                    elseif v112:IsA("SurfaceAppearance") then
                        v112.Color = color_3
                    end

                    v113 += 0.01
                    task.wait(0.05)
                end
            end

            if arg66 == "UpdateCount" then
                local v114 = ({ ... })[1]

                if typeof(v114) == "number" then
                    v98(v114)
                end
            end

            local ImageLabel
            local v130

            if arg66 == "SNOWBALL_EFFECTS" then
                local ImageLabel_1 = Instance.new("ImageLabel")
                local v117 = math.random() * 0.2 + 0.5
                ImageLabel_1.Size = UDim2.new(v117, 0, v117, 0)
                local math_random_1 = math.random
                local New_1 = UDim2.new
                math_random_1 = math_random_1()
                ImageLabel_1.Position = New_1(
                    math_random_1 - v117 / 2,
                    0,
                    math.random() - v117 / 2,
                    0
                )
                ImageLabel_1.SizeConstraint = Enum.SizeConstraint.RelativeXX
                ImageLabel_1.Transparency = 1
                ImageLabel_1.Image = "http://www.roblox.com/asset/?id=" .. t_21[math.random(
                    1,
                    #t_21
                )]
                ImageLabel_1.Parent = MainScreenGui.SNOWBALLFRAME
                game:GetService("Debris"):AddItem(ImageLabel_1, 5 + math.random() * 2)

                for _ = 1, 20, 1 do
                    ImageLabel = Instance.new("ImageLabel")
                    v130 = math.random() * 0.05 + 0.05
                    ImageLabel.Size = UDim2.new(v130, 0, v130, 0)
                    local New_2 = UDim2.new
                    local v131 = math.random() - v130 / 2
                    ImageLabel.Position = New_2(v131, 0, math.random() - v130 / 2, 0)
                    ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeXX
                    ImageLabel.Transparency = 1
                    ImageLabel.Image = "http://www.roblox.com/asset/?id=" .. t_20[math.random(
                        1,
                        #t_20
                    )]
                    ImageLabel.Parent = t_20
                    game:GetService("Debris"):AddItem(ImageLabel, 3 + math.random() * 6)
                end

                return
            end

            local v134

            if arg66 == "DamageNumbers" then
                local v135
                local _
                v130, ImageLabel, v134, v135, _ = ...

                if
                    LocalPlayer.DataFolder.Information.DamageNumbers.Value == true
                    or not v130
                    or not v130:IsA("Model")
                    or typeof(ImageLabel) ~= "number"
                    or ImageLabel <= 0
                then
                    return
                end

                local v137 = LocalPlayer.PlayerGui:FindFirstChild("DamageIndicators")

                if not v137 then
                    v137 = Instance.new("Folder")
                    v137.Name = "DamageIndicators"
                    v137.Parent = LocalPlayer.PlayerGui
                end

                local v138 = if not v134 then "Health" else "Armor"
                local v139 = nil

                for _, val_5 in ipairs(v137:GetChildren()) do
                    if val_5:GetAttribute("Victim") == v130 and val_5:GetAttribute("Type") == v138 then
                        v139 = val_5
                        break
                    end
                end

                if v139 then
                    local v141 = (v139:GetAttribute("Damage") or 0) + ImageLabel
                    v139:SetAttribute("Damage", v141)
                    v139:SetAttribute("LastHit", os.clock())
                    local v142 = v139:FindFirstChild("Billboard")

                    if v142 then
                        v142 = v139.Billboard:FindFirstChild("DamageText")
                    end

                    if v142 then
                        v142.Text = "-" .. math.floor(v141)
                        v142.TextColor3 = v134 and Color3.fromRGB(65, 170, 255) or v141 > 70 and Color3.fromRGB(
                            255,
                            45,
                            45
                        ) or Color3.fromRGB(255, 255, 255)
                        v142.TextTransparency = 0
                        v142.TextStrokeTransparency = 0.2
                    end

                    return
                end

                local DamageIndicator_Folder = Instance.new("Folder")
                DamageIndicator_Folder.Name = "DamageIndicator"
                DamageIndicator_Folder:SetAttribute("Victim", v130)
                DamageIndicator_Folder:SetAttribute("Type", v138)
                DamageIndicator_Folder:SetAttribute("Damage", ImageLabel)
                DamageIndicator_Folder:SetAttribute("LastHit", os.clock())
                DamageIndicator_Folder:SetAttribute("Side", v135)
                DamageIndicator_Folder.Parent = v137
                local Billboard_BillboardGui = Instance.new("BillboardGui")
                Billboard_BillboardGui.Name = "Billboard"
                Billboard_BillboardGui.Size = UDim2.fromOffset(120, 50)
                Billboard_BillboardGui.AlwaysOnTop = true
                Billboard_BillboardGui.LightInfluence = 0
                Billboard_BillboardGui.MaxDistance = 250
                Billboard_BillboardGui.Adornee = v130:FindFirstChild("HumanoidRootPart")
                Billboard_BillboardGui.Parent = DamageIndicator_Folder
                v137 = if math.random(0, 1) == 0 then -2.5 else 2.5
                Billboard_BillboardGui.StudsOffset = Vector3.new(v137, 2.5, 0)
                local TextLabel_1 = Instance.new("TextLabel")
                TextLabel_1.Name = "DamageText"
                TextLabel_1.Size = UDim2.fromScale(1, 1)
                TextLabel_1.BackgroundTransparency = 1
                TextLabel_1.BorderSizePixel = 0
                TextLabel_1.Text = "-" .. math.floor(ImageLabel)
                TextLabel_1.TextColor3 = v134 and Color3.fromRGB(65, 170, 255) or ImageLabel > 70 and Color3.fromRGB(
                    255,
                    45,
                    45
                ) or Color3.fromRGB(255, 255, 255)
                TextLabel_1.TextSize = 24
                TextLabel_1.Font = Enum.Font.GothamBold
                TextLabel_1.TextStrokeTransparency = 0.2
                TextLabel_1.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                TextLabel_1.Parent = Billboard_BillboardGui
                task.spawn(function() -- line: 1327
                    -- upvalues:
                    --  [1] DamageIndicator_Folder (copy)
                    --  [2] TextLabel_1 (copy)
                    --  [3] Billboard_BillboardGui (copy)
                    --  [4] v137 (copy)

                    local clockTime

                    repeat
                        if not DamageIndicator_Folder.Parent then
                            break
                        end

                        task.wait(0.03)
                        clockTime = os.clock()
                    until clockTime - (DamageIndicator_Folder:GetAttribute("LastHit") or 0) >= 0.2

                    if not DamageIndicator_Folder.Parent then
                        return
                    end

                    local tween_1 = game:GetService("TweenService"):Create(
                        TextLabel_1,
                        TweenInfo.new(0.3),
                        { TextTransparency = 1, TextStrokeTransparency = 1 }
                    )
                    local TweenService_11 = game:GetService("TweenService")
                    local v148 = Billboard_BillboardGui
                    local tweenInfo_11 = TweenInfo.new(0.3)
                    TweenService_11:Create(
                        v148,
                        tweenInfo_11,
                        {
                            StudsOffset = Billboard_BillboardGui.StudsOffset + Vector3.new(
                                v137 * 0.2,
                                1.5,
                                0
                            )
                        }
                    ):Play()
                    tween_1:Play()
                    tween_1.Completed:Once(function() -- line: 1350
                        -- upvalues:
                        --  [1] DamageIndicator_Folder (ref)

                        DamageIndicator_Folder:Destroy()
                    end)
                end)
            end

            if arg66 == "StartDonationFirework" then
                v130, ImageLabel, v134 = ...

                if not v130 then
                    return
                end

                local v149 = game.ReplicatedStorage.DonationFirework:Clone()
                local Ignored = workspace.Ignored
                v149.Parent = Ignored
                v149.Position = v130
                local v151 = game:GetService("TweenService")
                local tweenInfo_12 = TweenInfo.new(2.1, Enum.EasingStyle.Cubic)
                v151 = v151:Create(v149, tweenInfo_12, { Position = v130 + Vector3.new(0, 15, 0) })
                v151:Play()
                task.delay(1.25, function() -- line: 1367
                    -- upvalues:
                    --  [1] v149 (ref)
                    --  [2] ImageLabel (copy)
                    --  [3] v134 (copy)

                    for _, descendant in v149:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                            descendant.Enabled = false
                        end
                    end

                    v149:WaitForChild("Dono"):Play()
                    task.spawn(function() -- line: 1375
                        -- upvalues:
                        --  [1] v149 (ref)

                        for _, child_4 in v149.Emit:GetChildren() do
                            child_4.Enabled = true
                            v149:WaitForChild("Firework"):Play()
                        end

                        wait(5)

                        for _, child_5 in v149.Emit:GetChildren() do
                            child_5.Enabled = false
                        end
                    end)
                    v149.BillboardGui.Frame.Template.Text = string.format(
                        "%s donated <font color=\"rgb(0,255,0)\">%d R$</font>!",
                        ImageLabel,
                        v134
                    )
                    local Position = v149.BillboardGui.Frame.Position
                    game:GetService("TweenService"):Create(
                        v149.BillboardGui.Frame,
                        TweenInfo.new(1, Enum.EasingStyle.Quad),
                        { Position = Position + UDim2.fromScale(0, -0.5) }
                    ):Play()
                    task.wait(20)
                    v149:Destroy()
                    v149 = nil
                end)

                return
            else
                local New_3, t_32, task_wait
                local v153, v163

                if arg66 == "JumpSCARE" then
                    v153 = Instance.new("ScreenGui")
                    New_3 = Instance.new("ImageLabel")
                    local t_31 = {
                        "109129888",
                        "146577131",
                        "1309130490",
                        "1119705746",
                        "7479500080",
                        "10814210753",
                        "7830771814",
                        "1736422966"
                    }
                    t_32 = {
                        "7236404523",
                        "6150329916",
                        "8195739170",
                        "8628815817",
                        "2050546175",
                        "2501036281",
                        "9114826037",
                        "5859733465",
                        "5113630674",
                        "2477578166"
                    }
                    local PlayerGui = LocalPlayer.PlayerGui
                    v153.Parent = PlayerGui
                    v153.Name = "SCREAM"
                    v153.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                    New_3.Parent = v153
                    local FromRGB = Color3.fromRGB(255, 255, 255)
                    New_3.BackgroundColor3 = FromRGB
                    local New_4 = UDim2.new(0, 0, -0.000674206764, 0)
                    New_3.Position = New_4
                    local New_5 = UDim2.new(1, 0, 1.00857365, 0)
                    New_3.Size = New_5
                    New_3.Image = "rbxassetid://" .. t_31[math.random(1, #t_31)]
                    New_3.Visible = false
                    New_3.BackgroundTransparency = 1
                    New_3.Visible = true
                    v163 = t_32[math.random(1, #t_32)]

                    for _ = 1, 10 do
                        task.spawn(function() -- line: 1424
                            -- upvalues:
                            --  [1] v163 (copy)

                            local Sound = Instance.new("Sound")
                            Sound.Parent = game:GetService("Workspace")
                            Sound.SoundId = "rbxassetid://" .. v163
                            Sound.Volume = 100
                            Sound:Play()
                            Sound.Ended:Wait()
                            Sound:Destroy()
                        end)
                    end

                    task_wait = task.wait
                    task_wait(1)
                    v153:Destroy()
                end

                if arg66 == "ClientBullet" then
                    local v165
                    v153, New_3, v163, t_32, task_wait, v165 = ...
                    GunHandler_m.shoot(
                        {
                            Shooter = v153,
                            AimPosition = t_32,
                            Hit = task_wait,
                            Normal = v165,
                            Handle = New_3,
                            ForcedOrigin = v163
                        }
                    )

                    return
                end

                if arg66 == "BountyPostersCooldown" then
                    local v166 = ...
                    local BountyPosters = workspace.MAP.BountyPosters

                    for _, val_6 in BountyPosters:GetChildren() do
                        if val_6:FindFirstChild("Info") and val_6.Info:FindFirstChild(
                            "BillboardGui"
                        ) then
                            task.spawn(function() -- line: 1456
                                -- upvalues:
                                --  [1] v166 (copy)
                                --  [2] val_6 (copy)

                                for index_7 = v166, 0, -1 do
                                    val_6.Info.BillboardGui.Timer.Text = string.format(
                                        "%02d:%02d",
                                        math.floor(index_7 / 60),
                                        index_7 % 60
                                    )
                                    task.wait(1)
                                end

                                val_6.Info.BillboardGui.Timer.Text = ""
                            end)
                        end
                    end

                    return
                end

                if arg66 == "PlaySetBountySound" then
                    for _, child_6 in workspace.MAP.BountyPosters:GetChildren() do
                        if child_6:FindFirstChild("Info") and child_6.Info:FindFirstChild("Sound") then
                            child_6.Info.Sound:Play()
                        end
                    end

                    return
                end

                if arg66 == "HighBounty" then
                    local v169, v170 = ...

                    if not v169 or not v170 or v170 < 1000000 then
                        return
                    end

                    local NewBounty = game:GetService("Players").LocalPlayer.PlayerGui.Bounty.NewBounty
                    local Amount = NewBounty.Amount
                    local v172 = ("$%*"):format((v303(v170)))
                    Amount.Text = v172
                    local PlayerName = NewBounty.PlayerName
                    local v174 = ("@%*"):format(v169.Name)
                    PlayerName.Text = v174
                    local PlayerDisplay = NewBounty.PlayerDisplay
                    local v175 = ("%*"):format(v169.DisplayName)
                    PlayerDisplay.Text = v175

                    local function v176() -- line: 1488
                        -- upvalues:
                        --  [1] v169 (copy)

                        return game:GetService("Players"):GetUserThumbnailAsync(
                            v169.UserId,
                            Enum.ThumbnailType.HeadShot,
                            Enum.ThumbnailSize.Size100x100
                        )
                    end

                    local g_pcall = pcall
                    g_pcall, v176 = g_pcall(v176)
                    NewBounty.PlayerAvatar.Image = v176 or ""
                    NewBounty.Position = UDim2.fromScale(0.5, -1)
                    local TweenService_13 = game:GetService("TweenService")
                    local tweenInfo_14 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic)
                    TweenService_13:Create(
                        NewBounty,
                        tweenInfo_14,
                        { Position = UDim2.fromScale(0.5, 0.13) }
                    ):Play()
                    task.delay(3, function() -- line: 1497
                        -- upvalues:
                        --  [1] NewBounty (copy)

                        game:GetService("TweenService"):Create(
                            NewBounty,
                            TweenInfo.new(0.4, Enum.EasingStyle.Back),
                            { Position = UDim2.fromScale(0.5, -1) }
                        ):Play()
                    end)

                    return
                end

                if arg66 == "UPDATEBRWINNER" then
                    v_u_181((...))

                    return
                end

                if arg66 == "UPDATEBRFFA" then
                    local v179 = ...
                    local v180 = tonumber(v179)

                    if v180 then
                        v180 = MainScreenGui.BattleRoyaleFFA.Teams:FindFirstChild(v179)
                    end

                    if v180 then
                        t_16[v179] = t_16[v179] or 0
                        t_16[v179] = t_16[v179] + 1
                        v180.KillText.Text = t_16[v179] .. " Kills"

                        return
                    end
                end

                if arg66 == "KILLED" then
                    local Killed = MainScreenGui.Killed
                    Killed.TextLabel.Text = "Killed " .. ...
                    game:GetService("TweenService"):Create(
                        Killed,
                        TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                        { BackgroundTransparency = 1 }
                    ):Play()
                    wait(5)
                    Killed.Visible = false
                end

                if arg66 == "DROPCASHALL" then
                    MainRemoteEvent:FireServer("DROP_CASH_ALL")
                end

                if arg66 == "MSG" and nil == nil then
                    local StormMoving = MainScreenGui.StormMoving
                    StormMoving.Visible = true
                    game:GetService("TweenService"):Create(
                        StormMoving,
                        TweenInfo.new(1, Enum.EasingStyle.Linear),
                        { Position = UDim2.new(0.8, 0, 0) }
                    ):Play()
                    local v199 = nil
                    v199 = 4

                    repeat
                        wait(1)
                        v199 -= 1
                        StormMoving.TextLabel.Text = "Storm is moving in " .. v199 .. " seconds..."
                    until v199 == 0

                    game:GetService("TweenService"):Create(
                        StormMoving,
                        TweenInfo.new(0.5, Enum.EasingStyle.Linear),
                        { Position = UDim2.new(0.976, 0, 0) }
                    ):Play()
                    wait(0.5)
                    StormMoving.Visible = false
                    StormMoving.Position = UDim2.new(0.976, 0, 0)
                end

                if arg66 == "ReportSent" then
                    _G.Notification("Report Sent!", 0.7)

                    return
                end

                local v228

                if arg66 == "Shout" then
                    local TextLabel_2 = Instance.new("TextLabel")
                    local New_8 = UDim2.new(1, 0, 1, 0)
                    TextLabel_2.Size = New_8
                    local New_9 = Color3.new(0.192157, 0.192157, 0.192157)
                    TextLabel_2.BackgroundColor3 = New_9
                    TextLabel_2.BackgroundTransparency = 0
                    TextLabel_2.Text = ...
                    local New_10 = Color3.new(0.956863, 0.956863, 0.956863)
                    TextLabel_2.TextColor3 = New_10
                    TextLabel_2.TextStrokeTransparency = 0
                    local New_11 = Color3.new(0.184314, 0.184314, 0.184314)
                    TextLabel_2.TextStrokeColor3 = New_11
                    TextLabel_2.TextSize = 30
                    TextLabel_2.ZIndex = 10
                    TextLabel_2.Font = Enum.Font.Oswald
                    local Notified = MainScreenGui.Notified
                    TextLabel_2.Parent = Notified
                    wait(1.6)
                    local v225 = game:GetService("TweenService")
                    v228 = TweenInfo.new(2, Enum.EasingStyle.Linear)
                    v225 = v225:Create(
                        TextLabel_2,
                        v228,
                        { TextTransparency = 1, TextStrokeTransparency = 1 }
                    )
                    v225:Play()
                    wait(2)
                    TextLabel_2:Destroy()

                    return
                end

                if arg66 == "ShotFrom" then
                    local v229 = ...
                    local v230 = ReplicatedStorage.DMGIndicator:Clone()
                    v230.Parent = MainScreenGui.DamageIndicator
                    v230.Visible = true
                    v228 = 0

                    for index_8 = v228, 1, 0.01 do
                        RunService.Heartbeat:wait()
                        local Position_1 = Character.LowerTorso.Position
                        local Unit_1 = (v229 - Position_1).unit
                        local cframe = CFrame.new(Position_1):toObjectSpace(CurrentCamera.CFrame).p.unit
                        v230.Rotation = math.deg((math.atan2(Unit_1.x, -Unit_1.z))) + math.deg(
                            (math.atan2(cframe.x, cframe.z))
                        )
                        v230.ImageTransparency = index_8
                    end

                    v230:Destroy()

                    return
                end

                if arg66 == "Notified" then
                    local TextLabel_3 = Instance.new("TextLabel")
                    local New_12 = UDim2.new(1, 0, 1, 0)
                    TextLabel_3.Size = New_12
                    local New_13 = Color3.new(0.192157, 0.192157, 0.192157)
                    TextLabel_3.BackgroundColor3 = New_13
                    TextLabel_3.BackgroundTransparency = 0
                    TextLabel_3.Text = ...
                    local New_14 = Color3.new(0.956863, 0.956863, 0.956863)
                    TextLabel_3.TextColor3 = New_14
                    TextLabel_3.TextStrokeTransparency = 0
                    local New_15 = Color3.new(0.184314, 0.184314, 0.184314)
                    TextLabel_3.TextStrokeColor3 = New_15
                    TextLabel_3.TextSize = 30
                    TextLabel_3.ZIndex = 10
                    TextLabel_3.Font = Enum.Font.Oswald
                    local Notified_1 = MainScreenGui.Notified
                    TextLabel_3.Parent = Notified_1
                    wait(1.6)
                    game:GetService("TweenService"):Create(
                        TextLabel_3,
                        TweenInfo.new(2, Enum.EasingStyle.Linear),
                        { TextTransparency = 1, TextStrokeTransparency = 1 }
                    ):Play()
                    wait(2)
                    TextLabel_3:Destroy()

                    return
                end

                if arg66 == "updateCrewStuff" then
                    updateCrewStuff()

                    return
                end

                if arg66 == "DropMoney" then
                    if ... == false then
                        MainScreenGui.WalletDrop.Visible = false
                    else
                        MainScreenGui.WalletDrop.Visible = not MainScreenGui.WalletDrop.Visible
                    end

                    if not _G.WalletDropConnections then
                        _G.WalletDropConnections = true
                        local Activated = MainScreenGui.WalletDrop.TextButton.Activated
                        local v253 = false
                        Activated.connect(Activated, function() -- line: 1643
                            -- upvalues:
                            --  [1] v253 (ref)
                            --  [2] MainRemoteEvent (ref)
                            --  [3] MainScreenGui (ref)

                            if v253 == false then
                                v253 = true
                                MainRemoteEvent.FireServer(
                                    MainRemoteEvent,
                                    "DropMoney",
                                    MainScreenGui.WalletDrop.TextBox.Text
                                )
                                task.wait(0.1)
                                v253 = false
                            end
                        end)
                    end
                end

                return
            end
        end)
    end
    local Hint = Instance.new("Hint")
    Hint.Text = ""
    local v256 = false

    function setHint() -- line: 1665
        -- upvalues:
        --  [1] v256 (ref)
        --  [2] Hint (copy)

        if v256 == false and Hint.Parent == nil then
            Hint.Parent = workspace
        end
    end

    local v257 = game:GetService("ReplicatedStorage").BattleRoyale.Starting:GetPropertyChangedSignal(
        "Value"
    )
    v257:Connect(function() -- line: 1688
        -- upvalues:
        --  [1] Hint (copy)

        if game:GetService("ReplicatedStorage").BattleRoyale.Starting.Value ~= false and Hint then
            Hint:Destroy()
        end
    end)
    v257 = game:GetService("TextChatService").SendingMessage
    v257:Connect(function(arg67) -- line: 1697
        -- upvalues:
        --  [1] MainRemoteEvent (copy)
        --  [2] v256 (ref)
        --  [3] Hint (copy)

        if game:GetService("ReplicatedStorage").BattleRoyale.Starting.Value == true then
            return
        end

        arg67 = string.lower(arg67.Text)

        if string.match(arg67, "/team1") then
            local num = tonumber((string.sub(arg67, 7)))

            if num then
                MainRemoteEvent:FireServer("Team1Set", num)

                return
            end
        elseif string.match(arg67, "/team2") then
            local num_1 = tonumber((string.sub(arg67, 7)))

            if num_1 then
                MainRemoteEvent:FireServer("Team2Set", num_1)

                return
            end
        else
            if string.match(arg67, "/startbr") then
                MainRemoteEvent:FireServer("StartBR")

                return
            end

            if string.match(arg67, "/startmatch") then
                MainRemoteEvent:FireServer("StartMatchBR")

                return
            end

            if string.match(arg67, "/ffa") then
                v256 = true
                Hint.Text = "Free For All"
                Hint.Parent = workspace
                MainRemoteEvent:FireServer("BRSetFreeForAll")

                return
            end

            if string.match(arg67, "/solobr") then
                v256 = true
                Hint.Text = "Solo br wow"
                Hint.Parent = workspace
                MainRemoteEvent:FireServer("Solobr")

                return
            end
        end
    end)
    MainRemoteEvent:FireServer("GetCount")
    v257 = MainScreenGui.AmmoFrame
    v257:WaitForChild("Frame")
    v257 = Character.ChildAdded
    v257:connect(function(arg68) -- line: 1748
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] Character (copy)
        --  [3] MainScreenGui (copy)
        --  [4] ReplicatedStorage (copy)

        if arg68:IsA("Tool") then
            local v258 = MainModule_m.GunHold(Character)

            if v258 then
                for _, val_7 in pairs(MainScreenGui.AmmoFrame.Frame:GetChildren()) do
                    if val_7:IsA("ImageLabel") then
                        val_7:Destroy()
                    end
                end

                local Value_2 = v258[1].MaxAmmo.Value

                for index_9 = 1, Value_2 do
                    local v260 = ReplicatedStorage.AmmoG:Clone()
                    v260.Name = Value_2 + 1 - index_9
                    v260.Parent = MainScreenGui.AmmoFrame.Frame
                end
            end
        end
    end)
    RunService:BindToRenderStep("GunAmmo", Enum.RenderPriority.Last.Value - 1, function() -- line: 1767
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] Character (copy)
        --  [3] MainScreenGui (copy)
        --  [4] LocalPlayer (copy)

        local v262 = MainModule_m.GunHold(Character)

        if v262 then
            if MainScreenGui.AmmoFrame.Visible == false then
                MainScreenGui.AmmoFrame.Visible = true
            end

            if v262[1] then
                local v263 = v262[1].Ammo.Value or 0
                MainScreenGui.AmmoFrame.AmmoText.Text = if LocalPlayer.DataFolder.Inventory:FindFirstChild(
                    v262[1].Name
                ) then LocalPlayer.DataFolder.Inventory[v262[1].Name].Value else 0

                for index_10 = 1, v262[1].MaxAmmo.Value do
                    if v263 >= index_10 then
                        MainScreenGui.AmmoFrame.Frame[tostring(index_10)].ImageColor3 = Color3.fromRGB(
                            255,
                            255,
                            255
                        )
                    else
                        MainScreenGui.AmmoFrame.Frame[tostring(index_10)].ImageColor3 = Color3.fromRGB(
                            121,
                            121,
                            121
                        )
                    end
                end

                return
            end
        elseif MainScreenGui.AmmoFrame.Visible == true then
            MainScreenGui.AmmoFrame.Visible = false
        end
    end)
    v257 = true
    Character:WaitForChild("Humanoid")
    local t_38 = { Timer = tick(), Time = 0 }
    local v267 = false
    Character.Humanoid.Jumping:Connect(function() -- line: 1806
        -- upvalues:
        --  [1] v257 (ref)
        --  [2] t_38 (copy)
        --  [3] v267 (ref)

        if not v257 then
            return
        end

        if tick() - t_38.Timer > 2 then
            t_38.Time = 0
        end

        local v268 = t_38
        v268.Time += 1
        t_38.Timer = tick()

        if t_38.Time > 4 and v267 == false then
            v267 = true
            task.wait(1.5)
            v267 = false
        end
    end)

    local function v_u_344(arg69, arg70) -- line: 1824
        local TextLabel_4 = Instance.new("TextLabel")
        TextLabel_4.TextScaled = true
        TextLabel_4.Text = arg69.Name
        TextLabel_4.Size = UDim2.new(1, 0, 0, 25)
        TextLabel_4.Name = arg69.Name
        TextLabel_4.Parent = arg70
        spawn(function() -- line: 1831
            -- upvalues:
            --  [1] arg69 (copy)
            --  [2] TextLabel_4 (copy)

            local Players_2

            repeat
                wait()
                Players_2 = game:GetService("Players")
            until Players_2:FindFirstChild(arg69.Name) == nil or game:GetService(
                "ReplicatedStorage"
            ).BattleRoyale.Starting.Value == true

            TextLabel_4:Destroy()
        end)
    end

    local v270 = false
    local v271 = 0
    local now_1 = tick()

    local _ = function(arg71, arg72) --[[ u36 ]] -- line: 1846
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] LocalPlayer (copy)
        --  [3] mouse (copy)
        --  [4] animationTrack_1 (copy)

        pcall(function() -- line: 1847
            -- upvalues:
            --  [1] MainScreenGui (ref)
            --  [2] arg71 (copy)
            --  [3] LocalPlayer (ref)
            --  [4] mouse (ref)
            --  [5] animationTrack_1 (ref)
            --  [6] arg72 (copy)

            if CursorImageCheck() then
                MainScreenGui.Aim.BackgroundTransparency = 1
                MainScreenGui.Aim.CursorImage.Visible = true
                MainScreenGui.Aim.Top.Visible = false
                MainScreenGui.Aim.Bottom.Visible = false
                MainScreenGui.Aim.Right.Visible = false
                MainScreenGui.Aim.Left.Visible = false
            else
                MainScreenGui.Aim.BackgroundTransparency = 0
                MainScreenGui.Aim.CursorImage.Visible = false
                MainScreenGui.Aim.Top.Visible = true
                MainScreenGui.Aim.Bottom.Visible = true
                MainScreenGui.Aim.Right.Visible = true
                MainScreenGui.Aim.Left.Visible = true
            end

            if arg71 then
                _G.Aimed = true
                LocalPlayer:SetAttribute("Aimed", true)
                _G.UpdateAimed(true)
                MainScreenGui.Aim.Visible = true
                MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                    UDim2.new(0, 20, 0, 20),
                    0.8
                )
                MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, -9),
                    0.8
                )
                MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, 9),
                    0.8
                )
                MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                    UDim2.new(0.5, 9, 0.5, 0),
                    0.8
                )
                MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                    UDim2.new(0.5, -9, 0.5, 0),
                    0.8
                )

                if not _G.MobileShiftLock then
                    MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                else
                    MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                end

                mouse.Icon = "rbxassetid://33410686"

                if not animationTrack_1.IsPlaying then
                    animationTrack_1:Play()

                    return
                end
            else
                _G.Aimed = false
                LocalPlayer:SetAttribute("Aimed", nil)
                MainScreenGui.Aim.Visible = if arg72 then true else false
                MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                    UDim2.new(0, 28, 0, 28),
                    1
                )
                MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, -15),
                    1
                )
                MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, 15),
                    1
                )
                MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                    UDim2.new(0.5, 15, 0.5, 0),
                    1
                )
                MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                    UDim2.new(0.5, -15, 0.5, 0),
                    1
                )

                if not _G.MobileShiftLock then
                    MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                else
                    MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                end

                mouse.Icon = if not arg72 then "" else "rbxassetid://33410686"

                if animationTrack_1.IsPlaying then
                    animationTrack_1:Stop()
                    _G.UpdateAimed(false)
                end
            end
        end)
    end

    do
        local MarketplaceService_1 = game:GetService("MarketplaceService")

        function findImageDecal(arg73) -- line: 1920
            -- upvalues:
            --  [1] MarketplaceService_1 (copy)
            --  [2] MainScreenGui (copy)

            local v274 = nil
            local v275 = arg73
            pcall(function() -- line: 1923
                -- upvalues:
                --  [1] v274 (ref)
                --  [2] MarketplaceService_1 (ref)
                --  [3] v275 (ref)

                v274 = MarketplaceService_1:GetProductInfo(v275)
            end)

            if not v274 then
                return false
            end

            local Icon_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon
            Icon_2.Image = "rbxassetid://6646175684"
            local v279

            while true do
                if not (arg73 - v275 < 20) then
                    break
                end

                v279 = nil
                pcall(function() -- line: 1937
                    -- upvalues:
                    --  [1] v279 (ref)
                    --  [2] MarketplaceService_1 (ref)
                    --  [3] v275 (ref)

                    v279 = MarketplaceService_1:GetProductInfo(v275)
                end)

                if v279 and v279.AssetTypeId == 1 and v274.Creator.Id == v279.Creator.Id then
                    return arg73
                end

                v275 -= 1

                if (arg73 - v275) % 25 == 0 then
                    task.wait()
                end

                if (arg73 - v275) % 2 == 0 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.new(
                        1,
                        0,
                        0
                    )
                else
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                        70,
                        70,
                        70
                    )
                end
            end

            return false
        end
    end
    u79 = nil
    do
        local v281 = nil

        function CursorImageCheck() -- line: 1961
            -- upvalues:
            --  [1] v281 (ref)

            return (tonumber(v281))
        end

        local v282 = false

        local function UpdateCursorIcon(arg74) -- line: 1965
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] LocalPlayer (copy)

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                70,
                70,
                70
            )

            if not arg74 or not tonumber(arg74) then
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Enter a valid Image-ID"
                u79 = nil
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"
                LocalPlayer:SetAttribute("CursorImage", nil)

                return
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = arg74
            u79 = arg74
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://" .. arg74
            MainScreenGui.Aim.CursorImage.Image = "rbxassetid://" .. arg74
            LocalPlayer:SetAttribute("CursorImage", arg74)
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.FocusLost:connect(function() -- line: 1982
            -- upvalues:
            --  [1] v282 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] UpdateCursorIcon (copy)
            --  [4] LocalPlayer (copy)

            if v282 == false then
                v282 = true
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Active = false
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.TextEditable = false
                local Text = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Searching: " .. Text

                if tonumber(Text) then
                    UpdateCursorIcon((findImageDecal((tonumber(Text)))))
                else
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                        70,
                        70,
                        70
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Enter a valid Image-ID"
                    u79 = nil
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"
                    LocalPlayer:SetAttribute("CursorImage", nil)
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Active = true
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.TextEditable = true
                v282 = false
            end
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.TextButton.Activated:connect(
            function() -- line: 1999
                -- upvalues:
                --  [1] v282 (ref)
                --  [2] MainRemoteEvent (copy)

                if v282 == false then
                    v282 = true
                    MainRemoteEvent:FireServer("UpdateCursorImage", u79)
                    v282 = false
                end
            end
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Reset.Activated:connect(function() -- line: 2006
            -- upvalues:
            --  [1] v282 (ref)
            --  [2] MainRemoteEvent (copy)
            --  [3] MainScreenGui (copy)

            if v282 == false then
                v282 = true
                MainRemoteEvent:FireServer("ResetCursorImage", u79)
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"
                v282 = false
            end
        end)
        task.spawn(function() -- line: 2014
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v281 (ref)
            --  [3] UpdateCursorIcon (copy)

            LocalPlayer.DataFolder:WaitForChild("CursorImage")
            v281 = LocalPlayer:GetAttribute("CursorImage") or LocalPlayer.DataFolder.CursorImage.Value
            UpdateCursorIcon(v281)
            LocalPlayer.DataFolder.CursorImage.Changed:Connect(function() -- line: 2020
                -- upvalues:
                --  [1] v281 (ref)
                --  [2] LocalPlayer (ref)
                --  [3] UpdateCursorIcon (ref)

                v281 = LocalPlayer.DataFolder.CursorImage.Value
                UpdateCursorIcon(v281)
            end)
        end)
    end
    do
        local v286 = LocalPlayer.DataFolder:FindFirstChild("MobileLayout")
        local v287 = v286

        if v287 then
            v287 = v286.Value
        end

        v286 = v287

        if v286 then
            v286 = game:GetService("HttpService"):JSONDecode(v287)
        end

        if v286 then
            for key_14, val_8 in pairs(v286) do
                v287 = MainScreenGui.MobileLayout:FindFirstChild(key_14)

                if v287 then
                    v287.Position = UDim2.new(
                        v287.Position.X.Scale,
                        val_8.OffsetX,
                        v287.Position.Y.Scale,
                        val_8.OffsetY
                    )
                    v287.Size = UDim2.new(0, val_8.Size, 0, val_8.Size)
                end
            end
        end

        local v288 = nil
        local v289 = false
        local v290 = false
        local v291 = false

        function v286(arg75, arg76) --[[ v_u_789 ]] -- line: 2046
            -- upvalues:
            --  [1] v291 (ref)
            --  [2] v288 (ref)

            if not v291 then
                v291 = true

                if v288 then
                    if arg75 then
                        local v292 = v288
                        v292.Position = v292.Position + UDim2.new(0, arg75.X, 0, arg75.Y)
                    end

                    if arg76 then
                        local Offset = v288.Size.X.Offset

                        if 10 < Offset + arg76 and Offset + arg76 < 150 then
                            local v293 = Offset + arg76
                            v288.Size = UDim2.new(0, v293, 0, v293)
                        end
                    end
                end

                task.wait()
                v291 = false
            end
        end

        local function v_u_792() -- line: 2067
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainRemoteEvent (copy)

            local t_39 = {}

            for _, child_7 in pairs(MainScreenGui.MobileLayout:GetChildren()) do
                if child_7:IsA("ImageButton") then
                    t_39[child_7.Name] = {
                        OffsetX = child_7.Position.X.Offset,
                        OffsetY = child_7.Position.Y.Offset,
                        Size = child_7.Size.X.Offset
                    }
                end
            end

            MainRemoteEvent:FireServer(
                "MobileLayout",
                (game:GetService("HttpService"):JSONEncode(t_39))
            )
        end

        MainScreenGui.MobileLayoutEdit.Frame.Left.Activated:Connect(function() -- line: 2081
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v286 (copy)

            MainScreenGui.MobileLayoutEdit.Frame.Left.TextColor3 = Color3.new(1, 0, 0)
            v286(Vector2.new(-5, 0))
            task.wait(0.05)
            MainScreenGui.MobileLayoutEdit.Frame.Left.TextColor3 = Color3.new(1, 1, 1)
        end)
        MainScreenGui.MobileLayoutEdit.Frame.Right.Activated:Connect(function() -- line: 2088
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v286 (copy)

            MainScreenGui.MobileLayoutEdit.Frame.Right.TextColor3 = Color3.new(1, 0, 0)
            v286(Vector2.new(5, 0))
            task.wait(0.05)
            MainScreenGui.MobileLayoutEdit.Frame.Right.TextColor3 = Color3.new(1, 1, 1)
        end)
        MainScreenGui.MobileLayoutEdit.Frame.Up.Activated:Connect(function() -- line: 2095
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v286 (copy)

            MainScreenGui.MobileLayoutEdit.Frame.Up.TextColor3 = Color3.new(1, 0, 0)
            v286(Vector2.new(0, -5))
            task.wait(0.05)
            MainScreenGui.MobileLayoutEdit.Frame.Up.TextColor3 = Color3.new(1, 1, 1)
        end)
        MainScreenGui.MobileLayoutEdit.Frame.Down.Activated:Connect(function() -- line: 2102
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v286 (copy)

            MainScreenGui.MobileLayoutEdit.Frame.Down.TextColor3 = Color3.new(1, 0, 0)
            v286(Vector2.new(0, 5))
            task.wait(0.05)
            MainScreenGui.MobileLayoutEdit.Frame.Down.TextColor3 = Color3.new(1, 1, 1)
        end)
        MainScreenGui.MobileLayoutEdit.Frame.SizeDown.Activated:Connect(function() -- line: 2109
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v291 (ref)
            --  [3] v288 (ref)

            MainScreenGui.MobileLayoutEdit.Frame.SizeDown.TextColor3 = Color3.new(1, 0, 0)

            if not v291 then
                v291 = true

                if v288 then
                    local Offset_1 = v288.Size.X.Offset

                    if 10 < Offset_1 + -2 and Offset_1 + -2 < 150 then
                        local v301 = Offset_1 + -2
                        v288.Size = UDim2.new(0, v301, 0, v301)
                    end
                end

                task.wait()
                v291 = false
            end

            task.wait(0.05)
            MainScreenGui.MobileLayoutEdit.Frame.SizeDown.TextColor3 = Color3.new(1, 1, 1)
        end)
        MainScreenGui.MobileLayoutEdit.Frame.SizeUp.Activated:Connect(function() -- line: 2116
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v291 (ref)
            --  [3] v288 (ref)

            MainScreenGui.MobileLayoutEdit.Frame.SizeUp.TextColor3 = Color3.new(1, 0, 0)

            if not v291 then
                v291 = true

                if v288 then
                    local Offset_2 = v288.Size.X.Offset

                    if 10 < Offset_2 + 2 and Offset_2 + 2 < 150 then
                        local v304 = Offset_2 + 2
                        v288.Size = UDim2.new(0, v304, 0, v304)
                    end
                end

                task.wait()
                v291 = false
            end

            task.wait(0.05)
            MainScreenGui.MobileLayoutEdit.Frame.SizeUp.TextColor3 = Color3.new(1, 1, 1)
        end)

        local function v_u_794() -- line: 2123
            -- upvalues:
            --  [1] v289 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] v288 (ref)
            --  [4] v_u_792 (copy)

            if not v289 then
                v289 = true
                MainScreenGui.MobileLayoutEdit.Visible = not MainScreenGui.MobileLayoutEdit.Visible
                MainScreenGui.AnimationPack.Visible = not MainScreenGui.MobileLayoutEdit.Visible
                MainScreenGui.AnimationPlusPack.Visible = not MainScreenGui.MobileLayoutEdit.Visible

                if not MainScreenGui.MobileLayoutEdit.Visible then
                    for _, val_9 in pairs(MainScreenGui.MobileLayout:GetChildren()) do
                        if val_9:IsA("ImageButton") and val_9 and val_9:FindFirstChild("Frame") then
                            val_9.Frame:Destroy()
                        end
                    end

                    v288 = nil

                    if v288 then
                        MainScreenGui.MobileLayoutEdit.Frame.TextLabel.Text = "Selected Layout: " .. v288.Name
                    else
                        MainScreenGui.MobileLayoutEdit.Frame.TextLabel.Text = "Selected Layout: N/A"
                    end

                    v_u_792()
                end

                task.wait(0.1)
                v289 = false
            end
        end

        MainScreenGui.MobileLayoutEdit.Frame.Save.Activated:Connect(function() -- line: 2148
            -- upvalues:
            --  [1] v_u_794 (copy)

            v_u_794()
        end)

        local function v_u_796() -- line: 2152
            -- upvalues:
            --  [1] v289 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] v_u_792 (copy)

            if not v289 then
                v289 = true

                for _, val_10 in pairs(MainScreenGui.MobileLayout:GetChildren()) do
                    if
                        val_10:IsA("ImageButton")
                        and game.StarterGui.MainScreenGui.MobileLayout:FindFirstChild(val_10.Name)
                    then
                        val_10.Size = game.StarterGui.MainScreenGui.MobileLayout[val_10.Name].Size
                        val_10.Position = game.StarterGui.MainScreenGui.MobileLayout[val_10.Name].Position
                    end
                end

                v_u_792()
                task.wait()
                v289 = false
            end
        end

        LocalPlayer.Chatted:connect(function(arg77) -- line: 2167
            -- upvalues:
            --  [1] v_u_796 (copy)

            if arg77 == "/resetlayout" then
                v_u_796()
            end
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MobileEditor.SwitchFrame2.TextButton.Activated:Connect(
            function() -- line: 2173
                -- upvalues:
                --  [1] v_u_796 (copy)

                v_u_796()
            end
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MobileEditor.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 2177
                -- upvalues:
                --  [1] v_u_794 (copy)

                v_u_794()
            end
        )
        local t_41 = {}

        for _, child_8 in pairs(MainScreenGui.MobileLayout:GetChildren()) do
            if child_8:IsA("ImageButton") then
                child_8.Activated:Connect(function() -- line: 2184
                    -- upvalues:
                    --  [1] t_41 (copy)
                    --  [2] child_8 (copy)
                    --  [3] v290 (ref)
                    --  [4] v288 (ref)
                    --  [5] MainScreenGui (copy)

                    if not t_41[child_8] then
                        t_41[child_8] = true
                        local ImageTransparency = child_8.ImageTransparency
                        child_8.ImageTransparency = 0.5
                        task.delay(0.1, function() -- line: 2190
                            -- upvalues:
                            --  [1] child_8 (ref)
                            --  [2] ImageTransparency (copy)
                            --  [3] t_41 (ref)

                            child_8.ImageTransparency = ImageTransparency
                            t_41[child_8] = nil
                        end)
                    end

                    if not v290 then
                        v290 = true

                        if v288 and v288:FindFirstChild("Frame") then
                            v288.Frame:Destroy()
                        end

                        if MainScreenGui.MobileLayoutEdit.Visible then
                            local Frame_3 = Instance.new("Frame")
                            Frame_3.BackgroundTransparency = 0.8
                            Frame_3.BackgroundColor3 = Color3.new(1, 1, 1)
                            Frame_3.BorderSizePixel = 0
                            Frame_3.Size = UDim2.new(1, 0, 1, 0)
                            Frame_3.Parent = child_8
                            v288 = child_8
                        end

                        if v288 then
                            MainScreenGui.MobileLayoutEdit.Frame.TextLabel.Text = "Selected Layout: " .. v288.Name
                        else
                            MainScreenGui.MobileLayoutEdit.Frame.TextLabel.Text = "Selected Layout: N/A"
                        end

                        v290 = false
                    end
                end)
            end
        end
    end
    _G.MobileShiftLock = false
    MainScreenGui.Crew.BottomLeft.Frame.MouseLock.Activated:connect(function() -- line: 2223
        -- upvalues:
        --  [1] v46 (ref)
        --  [2] v45 (ref)
        --  [3] LocalPlayer (copy)

        v46 = not v46

        if v46 then
            v45 = true
        else
            v45 = false
        end

        _G.MobileShiftLock = v46
        LocalPlayer:SetAttribute("MobileShiftLock", v46)
        _G.UpdateAimed(v46, true)
    end)
    local _ = {}
    local v309 = false
    local v310 = false
    tick()
    RunService.Heartbeat:connect(function() -- line: 2248
        -- upvalues:
        --  [1] v310 (ref)
        --  [2] BodyEffects (copy)
        --  [3] Character (copy)
        --  [4] v67 (ref)
        --  [5] v43 (ref)
        --  [6] v267 (ref)
        --  [7] MainRemoteEvent (copy)
        --  [8] MainScreenGui (copy)
        --  [9] ReplicatedStorage (copy)
        --  [10] animationTrack_5 (copy)
        --  [11] MainModule_m (copy)
        --  [12] CurrentCamera (copy)
        --  [13] mouse (copy)
        --  [14] LocalPlayer (copy)
        --  [15] v46 (ref)
        --  [16] animationTrack_1 (copy)
        --  [17] v309 (ref)
        --  [18] StarterGui (copy)
        --  [19] v270 (ref)
        --  [20] now_1 (ref)
        --  [21] t (copy)
        --  [22] Players (copy)
        --  [23] v271 (ref)
        --  [24] v_u_344 (copy)
        --  [25] v_u_181 (copy)

        local v311 = 16
        local v312 = 50
        v311 = if not v310 then v311 else 24

        if
            not BodyEffects.Attacking.Value
            and Character:FindFirstChild("[Knife]")
            and not BodyEffects.Reload.Value
        then
            v312 += 10
            v311 += 5
        end

        if Character:FindFirstChild("AGhoul") then
            v311 += 18
        end

        if Character:FindFirstChild(Character.Name .. "Res") then
            v311 += 20
        end

        if BodyEffects.Movement:FindFirstChild("SuperSpeed") then
            v311 = 70
        end

        if BodyEffects.Movement:FindFirstChild("HighJump") then
            v312 = 75
        end

        if v67 then
            v311 *= 0.4
        end

        if Character.Humanoid.Health < 55 then
            v311 *= 0.8
        end

        if BodyEffects.Grabbed.Value ~= nil then
            v311 -= 4
        end

        if
            not v67
            and v43
            and Character.Humanoid.Health > 55
            and Character.Humanoid.MoveDirection.magnitude > 0
            and BodyEffects["K.O"].Value == false
            and BodyEffects.Movement:FindFirstChild("NoWalkSpeed") == nil
            and BodyEffects.Movement:FindFirstChild("ReduceWalk") == nil
            and BodyEffects.Movement:FindFirstChild("NoJumping") == nil
            and BodyEffects:FindFirstChild("Block") == nil
        then
            if
                not (if BodyEffects:findFirstChild("Symbiote") and BodyEffects.Symbiote.Value == false then true else false)
                and not v310
            then
                v311 += 6

                if BodyEffects.Movement:findFirstChild("SuperSpeed") then
                    v311 += 40
                end

                if BodyEffects.Movement:findFirstChild("FastSprint") then
                    v311 += 9
                end
            end
        end

        if BodyEffects:FindFirstChild("Block") then
            v311 = 5
        end

        if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild("NoWalkSpeed") then
            v311 = 0
        end

        if BodyEffects.Movement:FindFirstChild("HulkJump") then
            v312 = 90
        end

        if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild("NoJumping") or v267 then
            v312 = 0
        end

        if BodyEffects.Movement:FindFirstChild("ReduceWalk") or BodyEffects.Reload.Value == true then
            v311 -= 9
        end

        if Character:FindFirstChild("Parachute-BattleRoyale") then
            v311 = 65

            if 150 < workspace.Gravity then
                workspace.Gravity = 5
            end

            if workspace:FindPartOnRayWithWhitelist(
                Ray.new(
                    Character.HumanoidRootPart.Position,
                    (Vector3.new(0, -5 * Character.HumanoidRootPart.Size.y, 0))
                ),
                { workspace.MAP }
            ) then
                MainRemoteEvent:FireServer("RemoveParachute")
            end
        elseif workspace.Gravity < 150 then
            workspace.Gravity = 196.2
        end

        local v330 = v311
        local maximum = math.max(0, v330)
        _G.CurrentWS = maximum
        Character.Humanoid.WalkSpeed = maximum
        local math_max = math.max
        local Humanoid_1 = Character.Humanoid
        math_max = math_max(0, v312)
        Humanoid_1.JumpPower = math_max
        local New_18 = UDim2.new
        local v332 = BodyEffects.Defense.Value / 100 * 0.95
        local Bar = MainScreenGui.Bar.Energy.bar
        New_18 = New_18(v332, 0, 0.83, 0)
        Bar.Size = New_18
        local New_19 = UDim2.new
        local v333 = BodyEffects.Armor.Value / ReplicatedStorage.MaxArmor.Value * 0.95
        local Bar_1 = MainScreenGui.Bar.Armor.bar
        New_19 = New_19(v333, 0, 0.83, 0)
        Bar_1.Size = New_19
        local New_20 = UDim2.new
        local v334 = BodyEffects.FireArmor.Value / ReplicatedStorage.MaxArmor.Value * 0.95
        local Firebar = MainScreenGui.Bar.Armor.firebar
        New_20 = New_20(v334, 0, 0.83, 0)
        Firebar.Size = New_20
        local New_21 = UDim2.new
        local v335 = Character.Humanoid.Health / Character.Humanoid.MaxHealth * 0.95
        local Bar_2 = MainScreenGui.Bar.HP.bar
        New_21 = New_21(v335, 0, 0.83, 0)
        Bar_2.Size = New_21
        local New_22 = UDim2.new
        local v336 = BodyEffects.Defense.Value / 100 * 0.95
        local Bar_3 = MainScreenGui.Bar2.Energy.bar
        New_22 = New_22(v336, 0, 0.83, 0)
        Bar_3.Size = New_22
        local New_23 = UDim2.new
        local v337 = BodyEffects.Armor.Value / ReplicatedStorage.MaxArmor.Value * 0.95
        local Bar_4 = MainScreenGui.Bar2.Armor.bar
        New_23 = New_23(v337, 0, 0.83, 0)
        Bar_4.Size = New_23
        local New_24 = UDim2.new
        local v338 = BodyEffects.FireArmor.Value / ReplicatedStorage.MaxArmor.Value * 0.95
        local Firebar_1 = MainScreenGui.Bar2.Armor.firebar
        New_24 = New_24(v338, 0, 0.83, 0)
        Firebar_1.Size = New_24
        local New_25 = UDim2.new
        local v339 = Character.Humanoid.Health / Character.Humanoid.MaxHealth * 0.95
        local Bar_5 = MainScreenGui.Bar2.HP.bar
        New_25 = New_25(v339, 0, 0.83, 0)
        Bar_5.Size = New_25
        local floorValue_1 = math.floor(Character.Humanoid.Health)
        local MaxHealth = Character.Humanoid.MaxHealth
        v312 = math.floor(MaxHealth)
        local Value_4 = ReplicatedStorage.MaxArmor.Value
        v311 = math.floor(Value_4)
        local Value_5 = BodyEffects.Armor.Value
        local floorValue_2 = math.floor(Value_5)
        local TextLabel_7 = MainScreenGui.Bar2.HP.TextLabel
        local g_tostring = tostring(floorValue_1 .. "/" .. v312)
        TextLabel_7.Text = g_tostring
        local TextLabel_8 = MainScreenGui.Bar2.Armor.TextLabel
        local g_tostring_1 = tostring(floorValue_2 .. "/" .. v311)
        TextLabel_8.Text = g_tostring_1

        if v67 then
            if not animationTrack_5.IsPlaying then
                animationTrack_5:Play()
            end

            if Character.Humanoid.MoveDirection.magnitude > 0 then
                animationTrack_5:AdjustSpeed(1)
            else
                animationTrack_5:AdjustSpeed(0)
            end
        elseif animationTrack_5.IsPlaying then
            animationTrack_5:Stop()
        end

        local v358 = Character
        local v359 = MainModule_m.GunHold(v358)
        local v360 = _G
        v360.HoldGunBool = v359
        local Block = BodyEffects:FindFirstChild("Block")
        local v363

        if v359 and Block == nil then
            v363 = if not _G.MobileShiftLock then mouse.Hit.p else CurrentCamera.CFrame.p + CurrentCamera.CFrame.LookVector * 60
            MainRemoteEvent:FireServer("D3RHooDMSOUEPoS233^+", v363)

            if MainModule_m.IsMobile() and v359[1].Name == "[SMG]" then
                if LocalPlayer.DataFolder.Information.MobileStyle.Value == "Old" then
                    local ShootButton = MainScreenGui.ShootButton
                    ShootButton.Visible = true
                else
                    local Fire = MainScreenGui.MobileLayout.Fire
                    Fire.Visible = true
                end
            end

            if v46 then
                local v372 = true
                local v373 = nil
                pcall(function() -- line: 1847
                    -- upvalues:
                    --  [1] MainScreenGui (ref)
                    --  [2] v372 (copy)
                    --  [3] LocalPlayer (ref)
                    --  [4] mouse (ref)
                    --  [5] animationTrack_1 (ref)
                    --  [6] v373 (copy)

                    if CursorImageCheck() then
                        MainScreenGui.Aim.BackgroundTransparency = 1
                        MainScreenGui.Aim.CursorImage.Visible = true
                        MainScreenGui.Aim.Top.Visible = false
                        MainScreenGui.Aim.Bottom.Visible = false
                        MainScreenGui.Aim.Right.Visible = false
                        MainScreenGui.Aim.Left.Visible = false
                    else
                        MainScreenGui.Aim.BackgroundTransparency = 0
                        MainScreenGui.Aim.CursorImage.Visible = false
                        MainScreenGui.Aim.Top.Visible = true
                        MainScreenGui.Aim.Bottom.Visible = true
                        MainScreenGui.Aim.Right.Visible = true
                        MainScreenGui.Aim.Left.Visible = true
                    end

                    if v372 then
                        _G.Aimed = true
                        LocalPlayer:SetAttribute("Aimed", true)
                        _G.UpdateAimed(true)
                        MainScreenGui.Aim.Visible = true
                        MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                            UDim2.new(0, 20, 0, 20),
                            0.8
                        )
                        MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, -9),
                            0.8
                        )
                        MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, 9),
                            0.8
                        )
                        MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                            UDim2.new(0.5, 9, 0.5, 0),
                            0.8
                        )
                        MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                            UDim2.new(0.5, -9, 0.5, 0),
                            0.8
                        )

                        if not _G.MobileShiftLock then
                            MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                        end

                        mouse.Icon = "rbxassetid://33410686"

                        if not animationTrack_1.IsPlaying then
                            animationTrack_1:Play()

                            return
                        end
                    else
                        _G.Aimed = false
                        LocalPlayer:SetAttribute("Aimed", nil)
                        MainScreenGui.Aim.Visible = if v373 then true else false
                        MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                            UDim2.new(0, 28, 0, 28),
                            1
                        )
                        MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, -15),
                            1
                        )
                        MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, 15),
                            1
                        )
                        MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                            UDim2.new(0.5, 15, 0.5, 0),
                            1
                        )
                        MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                            UDim2.new(0.5, -15, 0.5, 0),
                            1
                        )

                        if not _G.MobileShiftLock then
                            MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                        end

                        mouse.Icon = if not v373 then "" else "rbxassetid://33410686"

                        if animationTrack_1.IsPlaying then
                            animationTrack_1:Stop()
                            _G.UpdateAimed(false)
                        end
                    end
                end)
            else
                local v376 = false
                local v377 = true
                pcall(function() -- line: 1847
                    -- upvalues:
                    --  [1] MainScreenGui (ref)
                    --  [2] v376 (copy)
                    --  [3] LocalPlayer (ref)
                    --  [4] mouse (ref)
                    --  [5] animationTrack_1 (ref)
                    --  [6] v377 (copy)

                    if CursorImageCheck() then
                        MainScreenGui.Aim.BackgroundTransparency = 1
                        MainScreenGui.Aim.CursorImage.Visible = true
                        MainScreenGui.Aim.Top.Visible = false
                        MainScreenGui.Aim.Bottom.Visible = false
                        MainScreenGui.Aim.Right.Visible = false
                        MainScreenGui.Aim.Left.Visible = false
                    else
                        MainScreenGui.Aim.BackgroundTransparency = 0
                        MainScreenGui.Aim.CursorImage.Visible = false
                        MainScreenGui.Aim.Top.Visible = true
                        MainScreenGui.Aim.Bottom.Visible = true
                        MainScreenGui.Aim.Right.Visible = true
                        MainScreenGui.Aim.Left.Visible = true
                    end

                    if v376 then
                        _G.Aimed = true
                        LocalPlayer:SetAttribute("Aimed", true)
                        _G.UpdateAimed(true)
                        MainScreenGui.Aim.Visible = true
                        MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                            UDim2.new(0, 20, 0, 20),
                            0.8
                        )
                        MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, -9),
                            0.8
                        )
                        MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, 9),
                            0.8
                        )
                        MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                            UDim2.new(0.5, 9, 0.5, 0),
                            0.8
                        )
                        MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                            UDim2.new(0.5, -9, 0.5, 0),
                            0.8
                        )

                        if not _G.MobileShiftLock then
                            MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                        end

                        mouse.Icon = "rbxassetid://33410686"

                        if not animationTrack_1.IsPlaying then
                            animationTrack_1:Play()

                            return
                        end
                    else
                        _G.Aimed = false
                        LocalPlayer:SetAttribute("Aimed", nil)
                        MainScreenGui.Aim.Visible = if v377 then true else false
                        MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                            UDim2.new(0, 28, 0, 28),
                            1
                        )
                        MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, -15),
                            1
                        )
                        MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, 15),
                            1
                        )
                        MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                            UDim2.new(0.5, 15, 0.5, 0),
                            1
                        )
                        MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                            UDim2.new(0.5, -15, 0.5, 0),
                            1
                        )

                        if not _G.MobileShiftLock then
                            MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                        end

                        mouse.Icon = if not v377 then "" else "rbxassetid://33410686"

                        if animationTrack_1.IsPlaying then
                            animationTrack_1:Stop()
                            _G.UpdateAimed(false)
                        end
                    end
                end)
            end
        else
            v363 = MainScreenGui.MobileLayout.Fire
            v363.Visible = false
            local ShootButton_1 = MainScreenGui.ShootButton
            ShootButton_1.Visible = false
            local v383 = false
            local v384 = nil
            pcall(function() -- line: 1847
                -- upvalues:
                --  [1] MainScreenGui (ref)
                --  [2] v383 (copy)
                --  [3] LocalPlayer (ref)
                --  [4] mouse (ref)
                --  [5] animationTrack_1 (ref)
                --  [6] v384 (copy)

                if CursorImageCheck() then
                    MainScreenGui.Aim.BackgroundTransparency = 1
                    MainScreenGui.Aim.CursorImage.Visible = true
                    MainScreenGui.Aim.Top.Visible = false
                    MainScreenGui.Aim.Bottom.Visible = false
                    MainScreenGui.Aim.Right.Visible = false
                    MainScreenGui.Aim.Left.Visible = false
                else
                    MainScreenGui.Aim.BackgroundTransparency = 0
                    MainScreenGui.Aim.CursorImage.Visible = false
                    MainScreenGui.Aim.Top.Visible = true
                    MainScreenGui.Aim.Bottom.Visible = true
                    MainScreenGui.Aim.Right.Visible = true
                    MainScreenGui.Aim.Left.Visible = true
                end

                if v383 then
                    _G.Aimed = true
                    LocalPlayer:SetAttribute("Aimed", true)
                    _G.UpdateAimed(true)
                    MainScreenGui.Aim.Visible = true
                    MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                        UDim2.new(0, 20, 0, 20),
                        0.8
                    )
                    MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, -9),
                        0.8
                    )
                    MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, 9),
                        0.8
                    )
                    MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                        UDim2.new(0.5, 9, 0.5, 0),
                        0.8
                    )
                    MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                        UDim2.new(0.5, -9, 0.5, 0),
                        0.8
                    )

                    if not _G.MobileShiftLock then
                        MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                    else
                        MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                    end

                    mouse.Icon = "rbxassetid://33410686"

                    if not animationTrack_1.IsPlaying then
                        animationTrack_1:Play()

                        return
                    end
                else
                    _G.Aimed = false
                    LocalPlayer:SetAttribute("Aimed", nil)
                    MainScreenGui.Aim.Visible = if v384 then true else false
                    MainScreenGui.Aim.CursorImage.Size = MainScreenGui.Aim.CursorImage.Size:lerp(
                        UDim2.new(0, 28, 0, 28),
                        1
                    )
                    MainScreenGui.Aim.Top.Position = MainScreenGui.Aim.Top.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, -15),
                        1
                    )
                    MainScreenGui.Aim.Bottom.Position = MainScreenGui.Aim.Bottom.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, 15),
                        1
                    )
                    MainScreenGui.Aim.Right.Position = MainScreenGui.Aim.Right.Position:lerp(
                        UDim2.new(0.5, 15, 0.5, 0),
                        1
                    )
                    MainScreenGui.Aim.Left.Position = MainScreenGui.Aim.Left.Position:lerp(
                        UDim2.new(0.5, -15, 0.5, 0),
                        1
                    )

                    if not _G.MobileShiftLock then
                        MainScreenGui.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                    else
                        MainScreenGui.Aim.Position = UDim2.new(0.5, 0, 0.5, -19)
                    end

                    mouse.Icon = if not v384 then "" else "rbxassetid://33410686"

                    if animationTrack_1.IsPlaying then
                        animationTrack_1:Stop()
                        _G.UpdateAimed(false)
                    end
                end
            end)
        end

        if MainModule_m.IsMobile() then
            local Leaderboard_4 = MainScreenGui.Leaderboard
            Leaderboard_4.Visible = false

            if LocalPlayer.DataFolder.Information.MobileStyle.Value == "New" then
                local MobileLayout = MainScreenGui.MobileLayout
                MobileLayout.Visible = true
                local MobileEditor = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MobileEditor
                MobileEditor.Visible = true
            else
                local MobileLayout_1 = MainScreenGui.MobileLayout
                MobileLayout_1.Visible = false
                local MobileEditor_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MobileEditor
                MobileEditor_1.Visible = false
            end

            if v309 == false then
                v309 = true
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
            end
        else
            local Leaderboard_5 = MainScreenGui.Leaderboard
            local New_26 = UDim2.new(0, 200, 0, 320)
            Leaderboard_5.Size = New_26
            local TextButton_2 = MainScreenGui.Leaderboard.TextButton
            TextButton_2.Visible = false
            local MobileLayout_2 = MainScreenGui.MobileLayout
            MobileLayout_2.Visible = false
            local MobileEditor_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MobileEditor
            MobileEditor_2.Visible = false

            if v309 then
                v309 = false
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
            end
        end

        if _G.Snowing then
            if _G.SnowingDebug == nil then
                local v418 = _G
                local g_tick = tick()
                v418.SnowingDebug = g_tick
            end

            local v419 = _G.SnowBlock

            if v419 == nil then
                v419 = ReplicatedStorage.SnowBlock:Clone()
                local Ignored_1 = workspace.Ignored
                v419.Parent = Ignored_1
                _G.SnowBlock = v419
            end

            local P_2 = CurrentCamera.CFrame.p
            local v425 = CFrame.new(P_2) + Vector3.new(0, 10, 0)
            local LookVector = CurrentCamera.CFrame.lookVector
            v419.CFrame = v425 + LookVector * Vector3.new(3, 0, 3)

            if tick() - _G.SnowingDebug > 0.8 then
                local P_1 = CurrentCamera.CFrame.p
                local New_27 = Vector3.new
                local New_28 = Ray.new
                New_27 = New_27(P_1.x, 250, P_1.z)
                local v432 = workspace:FindPartOnRayWithWhitelist(
                    New_28(New_27, (Vector3.new(0, P_1.y - 250, 0))),
                    { workspace.MAP }
                )
                local SnowBlur

                if v432 then
                    if v432.Material ~= Enum.Material.Grass then
                        v419.ParticleEmitter.Enabled = false
                        local SnowBlur_1 = game.Lighting:WaitForChild("SnowBlur")
                        SnowBlur_1.Enabled = false
                    else
                        SnowBlur = game.Lighting:WaitForChild("SnowBlur")
                        SnowBlur.Enabled = true
                        v419.ParticleEmitter.Enabled = true
                    end
                else
                    SnowBlur = game.Lighting:WaitForChild("SnowBlur")
                    SnowBlur.Enabled = true
                    v419.ParticleEmitter.Enabled = true
                end

                local v441 = _G
                local g_tick_2 = tick()
                v441.SnowingDebug = g_tick_2
            end
        end

        if game:GetService("ReplicatedStorage").BattleRoyale.Value then
            if workspace.Ignored.Siren.Radius:FindFirstChild("CylinderFF") then
                local v447 = workspace.Ignored.Siren.Radius.CylinderFF.Size.x * 0.5
                local Position_36 = workspace.Ignored.Siren.Radius.CylinderFF.Position
                local X = CurrentCamera.CFrame.x
                local Y = Position_36.y
                local Z = CurrentCamera.CFrame.z

                if v447 <= (Vector3.new(X, Y, Z) - Position_36).magnitude then
                    if MainScreenGui:FindFirstChild("ZONE_FF") == nil then
                        local Frame_4 = Instance.new("Frame")
                        Frame_4.Name = "ZONE_FF"
                        Frame_4.BackgroundColor3 = workspace.Ignored.Siren.Radius.CylinderFF.Color
                        Frame_4.BackgroundTransparency = 0.5
                        Frame_4.Size = UDim2.new(1, 0, 1, 50)
                        Frame_4.Position = UDim2.new(0, 0, 0, -50)
                        Frame_4.Parent = MainScreenGui
                    end
                elseif MainScreenGui:FindFirstChild("ZONE_FF") then
                    MainScreenGui.ZONE_FF:Destroy()
                end

                local X_1 = Character.LowerTorso.Position.x
                local Y_1 = Position_36.y
                local Z_1 = Character.LowerTorso.Position.z

                if v447 <= (Vector3.new(X_1, Y_1, Z_1) - Position_36).magnitude then
                    MainRemoteEvent:FireServer("TakePoisonDamage")
                end

                if v270 == true then
                    local Confetti = CurrentCamera:FindFirstChild("Confetti")

                    if Confetti == nil then
                        game:GetService("ReplicatedStorage").Confetti.Parent = CurrentCamera
                    else
                        Confetti.CFrame = CurrentCamera.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(
                            1.5707963267948966,
                            0,
                            0
                        )
                        local v456 = pairs
                        CFrame.Angles(1.5707963267948966, 0, 0)

                        for _, val_11 in v456(Confetti:GetChildren()) do
                            if val_11:IsA("ParticleEmitter") and val_11.Enabled == false then
                                val_11.Enabled = true
                            end
                        end
                    end
                end
            end

            if 1 < tick() - now_1 then
                local g_tick_4 = tick()
                now_1 = g_tick_4

                return
            end

            if game:GetService("ReplicatedStorage").BattleRoyale.FFA.Value == true then
                if MainScreenGui.BattleRoyaleFFA.Visible == false then
                    local BattleRoyaleFFA = MainScreenGui.BattleRoyaleFFA
                    BattleRoyaleFFA.Visible = true
                end

                local Value_6 = game:GetService("ReplicatedStorage").BattleRoyale.Starting.Value
                local BackgroundTransparency = MainScreenGui.BattleRoyaleFFA.BackgroundTransparency

                if Value_6 == true and BackgroundTransparency ~= 1 then
                    local BattleRoyaleFFA_1 = MainScreenGui.BattleRoyaleFFA
                    BattleRoyaleFFA_1.BackgroundTransparency = 1
                    local TextLabel_9 = MainScreenGui.BattleRoyaleFFA.TextLabel
                    TextLabel_9.Visible = false
                end

                local v472 = {}
                local v473 = pairs
                local Players_3 = game:GetService("Players")
                local v476, v479

                for _, val_12 in v473(Players_3:GetPlayers()) do
                    if val_12 then
                        if game:GetService("ReplicatedStorage").BattleRoyale.NoCrew.Value == true then
                            local Name_4 = val_12.Name

                            if t[Name_4] == nil and MainScreenGui.BattleRoyaleFFA.Teams:FindFirstChild(
                                Name_4
                            ) == nil then
                                v476 = MainScreenGui.BattleRoyaleFFA.TeamFrame:Clone()
                                v476.Name = Name_4
                                v476.Visible = true
                                v476.Parent = MainScreenGui.BattleRoyaleFFA.Teams
                                t[Name_4] = v476
                                v476.TeamIcon.Image = Players:GetUserThumbnailAsync(
                                    val_12.UserId,
                                    Enum.ThumbnailType.HeadShot,
                                    Enum.ThumbnailSize.Size180x180
                                )

                                if v476:FindFirstChild("TeamName") then
                                    local v478 = val_12.DisplayName
                                    local TeamName = v476.TeamName
                                    v478 = v478 or val_12.Name
                                    TeamName.Text = v478
                                else
                                    local TextLabel_5 = v476:FindFirstChildWhichIsA("TextLabel")

                                    if TextLabel_5 then
                                        v479 = val_12.DisplayName or val_12.Name
                                        TextLabel_5.Text = v479
                                    end
                                end
                            else
                                v476 = t[Name_4]

                                if v476 and v476:FindFirstChild("TeamName") then
                                    local TeamName_1 = v476.TeamName
                                    v479 = val_12.DisplayName or val_12.Name
                                    TeamName_1.Text = v479
                                end
                            end

                            v476 = val_12.Character

                            if v476 then
                                v476 = val_12.Character:FindFirstChild("BodyEffects")

                                if v476 then
                                    v476 = val_12.Character.BodyEffects.Dead.Value
                                end
                            end

                            v472[Name_4] = v472[Name_4] or 0

                            if not v476 then
                                v472[Name_4] += 1
                            end
                        elseif
                            val_12:FindFirstChild("DataFolder")
                            and val_12.DataFolder.Information:FindFirstChild("Crew")
                        then
                            local Value_7 = val_12.DataFolder.Information.Crew.Value

                            if tonumber(Value_7) then
                                if t[Value_7] == nil and MainScreenGui.BattleRoyaleFFA.Teams:FindFirstChild(
                                    Value_7
                                ) == nil then
                                    local v481 = MainScreenGui.BattleRoyaleFFA.TeamFrame:Clone()
                                    v481.Name = Value_7
                                    delay(1, function() -- line: 2542
                                        -- upvalues:
                                        --  [1] Value_7 (copy)
                                        --  [2] v481 (copy)

                                        local v482 = Value_7
                                        local GroupService = game:GetService("GroupService")
                                        local num_2 = tonumber(v482)
                                        v481.TeamIcon.Image = GroupService:GetGroupInfoAsync(num_2).EmblemUrl
                                    end)
                                    v481.Visible = true
                                    v481.Parent = MainScreenGui.BattleRoyaleFFA.Teams
                                    t[Value_7] = v481
                                end

                                local Value_3 = val_12.Character.BodyEffects.Dead.Value
                                v472[Value_7] = v472[Value_7] or 0

                                if not Value_3 then
                                    v472[Value_7] += 1
                                end
                            end
                        end
                    end
                end

                for _, val_13 in pairs(MainScreenGui.BattleRoyaleFFA.Teams:GetChildren()) do
                    if val_13:IsA("Frame") then
                        local v484 = v472[val_13.Name]
                        val_13.AliveText.Text = (v484 or "0") .. " Players Left"

                        if game:GetService("ReplicatedStorage").BattleRoyale.NoCrew.Value == true then
                            if val_13:FindFirstChild("TeamName") then
                                val_13.TeamName.Text = val_13.Name
                            else
                                local TextLabel_6 = val_13:FindFirstChildWhichIsA("TextLabel")

                                if TextLabel_6 then
                                    TextLabel_6.Text = val_13.Name
                                end
                            end
                        end

                        if v484 == 0 or v484 == nil then
                            val_13.AliveText.Visible = false
                            val_13.TeamIcon.ImageColor3 = Color3.new(0.388235, 0.388235, 0.388235)
                            val_13.TeamIcon.ImageTransparency = 0.5
                        else
                            val_13.AliveText.Visible = true
                            val_13.TeamIcon.ImageColor3 = Color3.new(1, 1, 1)
                            val_13.TeamIcon.ImageTransparency = 0
                        end
                    end
                end

                v472 = 0

                for key_22, val_14 in pairs(t) do
                    v472 += 1
                    local v485 = MainScreenGui.BattleRoyaleFFA.Teams:FindFirstChild(key_22)

                    if v485 ~= val_14 then
                        v485:Destroy()
                    end
                end

                MainScreenGui.BattleRoyaleFFA.Teams.CanvasSize = UDim2.new(0, 0, 0, v472 * 70)

                if
                    workspace.Ignored:FindFirstChild("HELICOPTER1")
                    and workspace.Ignored:FindFirstChild("HELICOPTER2")
                then
                    CurrentCamera.CameraType = Enum.CameraType.Custom
                    v472 = LocalPlayer.Name

                    if tonumber(string.byte(v472)) % 2 == 0 then
                        CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER1.PrimaryPart
                    else
                        CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER2.PrimaryPart
                    end
                end

                if game:GetService("ReplicatedStorage").BattleRoyale.CTF.Value == false then
                    if BodyEffects.Dead.Value == false then
                        CurrentCamera.CameraSubject = Character.Humanoid

                        return
                    end

                    MainScreenGui.BattleRoyaleFFA.Next.Visible = true
                    MainScreenGui.BattleRoyaleFFA.Back.Visible = true
                    MainScreenGui.BattleRoyaleFFA.Spectate.Visible = true
                    local v487 = game:GetService("Players"):GetChildren()[v271 % #game:GetService(
                        "Players"
                    ):GetChildren() + 1]
                    CurrentCamera.CameraSubject = v487.Character.Humanoid
                    local Spectate = MainScreenGui.BattleRoyaleFFA.Spectate
                    Spectate.Text = v487.Name

                    return
                end
            else
                if game:GetService("ReplicatedStorage").BattleRoyale.Starting.Value == false then
                    local New_29 = CFrame.new(
                        -483.752075,
                        31.9074516,
                        -513.836365,
                        -0.0257620476,
                        0.0197308436,
                        -0.999473453,
                        -0,
                        0.999805391,
                        0.0197373927,
                        0.999668181,
                        0.000508475641,
                        -0.0257570297
                    )
                    local New_30 = CFrame.new(
                        -486.555328,
                        31.9074516,
                        -405.040649,
                        -0.0257620476,
                        0.0197308436,
                        -0.999473453,
                        -0,
                        0.999805391,
                        0.0197373927,
                        0.999668181,
                        0.000508475641,
                        -0.0257570297
                    )

                    if MainScreenGui.BattleRoyale.Visible == false then
                        local BattleRoyale_1 = MainScreenGui.BattleRoyale
                        BattleRoyale_1.Visible = true
                        local HumanoidRootPart = Character.HumanoidRootPart
                        HumanoidRootPart.CFrame = New_29:Lerp(New_30, 0.5)
                    end

                    local v503 = _G
                    local v504 = _G.BattleRoyaleTeam1

                    if not v504 then
                        v504 = game:GetService("GroupService"):GetGroupInfoAsync(
                            game:GetService("ReplicatedStorage").BattleRoyale.Team1.Value
                        ).EmblemUrl
                    end

                    v503.BattleRoyaleTeam1 = v504
                    local v505 = _G
                    v504 = _G.BattleRoyaleTeam2

                    if not v504 then
                        v504 = game:GetService("GroupService"):GetGroupInfoAsync(
                            game:GetService("ReplicatedStorage").BattleRoyale.Team2.Value
                        ).EmblemUrl
                    end

                    v505.BattleRoyaleTeam2 = v504
                    local Team1 = MainScreenGui.BattleRoyale.Team1
                    v504 = _G.BattleRoyaleTeam1
                    Team1.Image = v504
                    local Team2 = MainScreenGui.BattleRoyale.Team2
                    local BattleRoyaleTeam2 = _G.BattleRoyaleTeam2
                    Team2.Image = BattleRoyaleTeam2
                    local v509 = 0
                    local v510 = 0

                    for _, val_15 in pairs(game:GetService("Players"):GetChildren()) do
                        pcall(function() -- line: 2631
                            -- upvalues:
                            --  [1] val_15 (copy)
                            --  [2] v509 (ref)
                            --  [3] MainScreenGui (ref)
                            --  [4] v_u_344 (ref)
                            --  [5] v510 (ref)

                            if
                                val_15
                                and val_15:FindFirstChild("DataFolder")
                                and val_15.DataFolder.Information:FindFirstChild("Crew")
                            then
                                local num_3 = tonumber(val_15.DataFolder.Information.Crew.Value)

                                if num_3 == game:GetService("ReplicatedStorage").BattleRoyale.Team1.Value then
                                    v509 += 1

                                    if MainScreenGui.BattleRoyale.Team1Player:FindFirstChild(
                                        val_15.Name
                                    ) == nil then
                                        v_u_344(val_15, MainScreenGui.BattleRoyale.Team1Player)

                                        return
                                    end
                                elseif num_3 == game:GetService("ReplicatedStorage").BattleRoyale.Team2.Value then
                                    v510 += 1

                                    if MainScreenGui.BattleRoyale.Team2Player:FindFirstChild(
                                        val_15.Name
                                    ) == nil then
                                        v_u_344(val_15, MainScreenGui.BattleRoyale.Team2Player)
                                    end
                                end
                            end
                        end)
                    end

                    local TextLabel_10 = MainScreenGui.BattleRoyale.TextLabel
                    TextLabel_10.Text = tostring(v509) .. "-WAITING-" .. tostring(v510)

                    return
                end

                local BattleRoyale_2 = MainScreenGui.BattleRoyale
                BattleRoyale_2.Visible = false
                local BattleRoyaleAlives = MainScreenGui.BattleRoyaleAlives
                BattleRoyaleAlives.Visible = true
                local v520 = 0
                local v521 = 0
                local v522 = pairs
                local Players_4 = game:GetService("Players")

                for _, val_16 in v522(Players_4:GetChildren()) do
                    pcall(function() -- line: 2664
                        -- upvalues:
                        --  [1] val_16 (copy)
                        --  [2] v520 (ref)
                        --  [3] v521 (ref)

                        if
                            val_16
                            and val_16.Character
                            and val_16.Character.BodyEffects.Dead.Value ~= true
                            and val_16.DataFolder.Information:FindFirstChild("Crew")
                        then
                            if tonumber(val_16.DataFolder.Information.Crew.Value) == game:GetService(
                                "ReplicatedStorage"
                            ).BattleRoyale.Team1.Value then
                                v520 += 1

                                return
                            end

                            if tonumber(val_16.DataFolder.Information.Crew.Value) == game:GetService(
                                "ReplicatedStorage"
                            ).BattleRoyale.Team2.Value then
                                v521 += 1
                            end
                        end
                    end)
                end

                local BattleRoyaleTeam1 = _G.BattleRoyaleTeam1
                MainScreenGui.BattleRoyaleAlives.Team1.Image = BattleRoyaleTeam1
                local BattleRoyaleTeam2_1 = _G.BattleRoyaleTeam2
                MainScreenGui.BattleRoyaleAlives.Team2.Image = BattleRoyaleTeam2_1
                MainScreenGui.BattleRoyaleAlives.Team1.TextLabel.Text = v520
                MainScreenGui.BattleRoyaleAlives.Team2.TextLabel.Text = v521

                if v520 == 0 and game:GetService("ReplicatedStorage").BattleRoyale.CTF.Value == false then
                    if v270 == false then
                        v270 = true
                        v_u_181(2)
                    end
                elseif
                    v521 == 0
                    and game:GetService("ReplicatedStorage").BattleRoyale.CTF.Value == false
                    and v270 == false
                then
                    v270 = true
                    v_u_181(1)
                end

                if
                    workspace.Ignored:FindFirstChild("HELICOPTER1")
                    and workspace.Ignored:FindFirstChild("HELICOPTER2")
                then
                    CurrentCamera.CameraType = Enum.CameraType.Custom

                    if tonumber(LocalPlayer.DataFolder.Information.Crew.Value) == game:GetService(
                        "ReplicatedStorage"
                    ).BattleRoyale.Team1.Value then
                        CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER1.PrimaryPart
                    else
                        CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER2.PrimaryPart
                    end
                elseif BodyEffects.Dead.Value == false then
                    local Humanoid_2 = Character.Humanoid
                    CurrentCamera.CameraSubject = Humanoid_2
                else
                    MainScreenGui.BattleRoyaleAlives.Next.Visible = true
                    MainScreenGui.BattleRoyaleAlives.Back.Visible = true
                    MainScreenGui.BattleRoyaleAlives.Spectate.Visible = true
                    local v536 = game:GetService("Players"):GetChildren()[v271 % #game:GetService(
                        "Players"
                    ):GetChildren() + 1]
                    CurrentCamera.CameraSubject = v536.Character.Humanoid
                    local Spectate_1 = MainScreenGui.BattleRoyaleAlives.Spectate
                    Spectate_1.Text = v536.Name
                end
            end
        end
    end)
    MainScreenGui.BattleRoyaleFFA.Next.MouseButton1Click:connect(function() -- line: 2716
        -- upvalues:
        --  [1] v271 (ref)

        v271 += 1
    end)
    MainScreenGui.BattleRoyaleFFA.Back.MouseButton1Click:connect(function() -- line: 2720
        -- upvalues:
        --  [1] v271 (ref)

        v271 -= 1
    end)
    MainScreenGui.BattleRoyaleAlives.Next.MouseButton1Click:connect(function() -- line: 2724
        -- upvalues:
        --  [1] v271 (ref)

        v271 += 1
    end)
    MainScreenGui.BattleRoyaleAlives.Back.MouseButton1Click:connect(function() -- line: 2728
        -- upvalues:
        --  [1] v271 (ref)

        v271 -= 1
    end)
    BodyEffects.ChildAdded:connect(function(child_27: Instance) -- line: 2736
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] Character (copy)

        if
            child_27.Name == "CharCam"
            and child_27.Value ~= nil
            and child_27.Value:findFirstChild("Humanoid")
        then
            CurrentCamera.CameraSubject = child_27.Value.Humanoid
            child_27.Value.Changed:connect(function() -- line: 2739
                -- upvalues:
                --  [1] child_27 (copy)
                --  [2] CurrentCamera (ref)
                --  [3] Character (ref)

                if child_27.Value.Parent == nil then
                    child_27:Destroy()
                    CurrentCamera.CameraSubject = Character.Humanoid
                end
            end)
        end
    end)
    BodyEffects.ChildRemoved:connect(function(child_28: Instance) -- line: 2748
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] Character (copy)

        if child_28.Name == "CharCam" then
            CurrentCamera.CameraSubject = Character.Humanoid
        end
    end)
    local GuiStyle = LocalPlayer.DataFolder.Information.GuiStyle

    if GuiStyle.Value == "Der" then
        MainScreenGui.Bar.Visible = true
    elseif GuiStyle.Value == "Zee" then
        MainScreenGui.Bar2.Visible = true
        MainScreenGui.Watermark.Visible = true
        MainScreenGui.Crew.BottomLeft.Frame.Task.Visible = false
    end

    MainScreenGui.Crew.BottomLeft.Frame.Settings.Activated:connect(function() -- line: 2764
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Crew.Settings.Visible = not MainScreenGui.Crew.Settings.Visible
    end)
    do
        local SearchBar = MainScreenGui.Crew.Settings.Frame.InnerFrame.List:FindFirstChild(
            "SearchBar"
        )

        if SearchBar and SearchBar:IsA("TextBox") then
            local t_45 = {
                LarpPack = true,
                Hitbox = true,
                SpawnLocation = true,
                Stats = true,
                Passenger = true,
                Snow = true,
                Materials = true,
                BoomBox = true
            }

            local function lol_lol(u3: userdata) -- line: 2787
                local t_46 = {}

                for _, child_9 in ipairs(u3:GetChildren()) do
                    if child_9:IsA("TextLabel") and child_9.Name ~= "Switch" then
                        table.insert(t_46, child_9.Text)
                    end
                end

                if #t_46 == 0 then
                    for _, val_17 in ipairs(u3:GetDescendants()) do
                        if val_17:IsA("TextLabel") and val_17.Name == "Label" then
                            table.insert(t_46, val_17.Text)
                        end
                    end
                end

                return table.concat(t_46, " ")
            end

            local function what_ido() -- line: 2807
                -- upvalues:
                --  [1] SearchBar (copy)
                --  [2] MainScreenGui (copy)
                --  [3] MainModule_m (copy)
                --  [4] t_45 (copy)
                --  [5] lol_lol (copy)

                local lowerText = string.lower(string.gsub(SearchBar.Text, "^%s*(.-)%s*$", "%1"))

                for _, child_10 in ipairs(
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List:GetChildren()
                ) do
                    if child_10:IsA("Frame") and child_10 ~= SearchBar then
                        if child_10.Name == "MobileEditor" or child_10.Name == "MobileStyle" then
                            child_10.Visible = MainModule_m.IsMobile()
                        elseif t_45[child_10.Name] then
                            child_10.Visible = false
                        elseif lowerText == "" then
                            child_10.Visible = true
                        else
                            local lowerText_1 = string.lower(lol_lol(child_10))
                            child_10.Visible = if string.find(lowerText_1, lowerText, 1, true) == nil then false else true
                        end
                    end
                end
            end

            SearchBar:GetPropertyChangedSignal("Text"):Connect(what_ido)
            what_ido()
        end
    end
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Loadout.TextButton.Activated:Connect(function() -- line: 2831
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Loadout.Visible = true
        MainScreenGui.Crew.Settings.Visible = false
    end)
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Keybinds.TextButton.Activated:Connect(function() -- line: 2837
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds.Visible = true
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Visible = false
    end)
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Profile.TextButton.Activated:Connect(function() -- line: 2844
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Crew.Settings.Frame.Profile.Visible = true
        MainScreenGui.Crew.Settings.Frame.InnerFrame.Visible = false
    end)
    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Servers.TextButton.Activated:Connect(function() -- line: 2849
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Servers.Visible = true
        MainScreenGui.Crew.Settings.Visible = false
    end)
    MainScreenGui.Servers.Close.Activated:Connect(function() -- line: 2856
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Servers.Visible = false
    end)
    MainScreenGui.Crew.Settings.Frame.CloseButton.MouseButton1Click:connect(function() -- line: 2859
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Crew.Settings.Visible = not MainScreenGui.Crew.Settings.Visible
        MainScreenGui.Crew.Settings.Frame.Profile.Visible = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.Visible = true
        MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds.Visible = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Visible = true
    end)
    MainScreenGui:WaitForChild("AnimationPack")
    MainScreenGui.AnimationPack.Visible = true
    MainScreenGui.AnimationPack.Activated:Connect(function() -- line: 2870
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.AnimationPack.ScrollingFrame.Visible = true
        MainScreenGui.AnimationPack.CloseButton.Visible = true
        MainScreenGui.AnimationPlusPack.Position = UDim2.new(-1, 0, 0.5, 12)
    end)
    MainScreenGui.AnimationPack.CloseButton.Activated:Connect(function() -- line: 2875
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.AnimationPack.ScrollingFrame.Visible = false
        MainScreenGui.AnimationPack.CloseButton.Visible = false
        MainScreenGui.AnimationPlusPack.Position = UDim2.new(0, 0, 0.5, 12)
    end)
    AnimationPackDebounce = false

    for _, child_11 in pairs(MainScreenGui.AnimationPack.ScrollingFrame:GetChildren()) do
        if child_11:IsA("TextButton") then
            child_11.Activated:connect(function() -- line: 2884
                -- upvalues:
                --  [1] MainRemoteEvent (copy)
                --  [2] child_11 (copy)

                if AnimationPackDebounce == false then
                    AnimationPackDebounce = true
                    MainRemoteEvent:FireServer("AnimationPack", child_11.Text)
                    wait(0.2)
                    AnimationPackDebounce = false
                end
            end)
        end
    end

    MainScreenGui:WaitForChild("AnimationPlusPack")
    MainScreenGui.AnimationPlusPack.Visible = true
    MainScreenGui.AnimationPlusPack.Activated:connect(function() -- line: 2896
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = true
        MainScreenGui.AnimationPlusPack.CloseButton.Visible = true
        MainScreenGui.AnimationPack.Position = UDim2.new(-1, 0, 0.5, -12)
    end)
    MainScreenGui.AnimationPlusPack.CloseButton.Activated:connect(function() -- line: 2901
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.AnimationPlusPack.ScrollingFrame.Visible = false
        MainScreenGui.AnimationPlusPack.CloseButton.Visible = false
        MainScreenGui.AnimationPack.Position = UDim2.new(0, 0, 0.5, -12)
    end)
    AnimationPackDebounce = false

    for _, child_12 in pairs(MainScreenGui.AnimationPlusPack.ScrollingFrame:GetChildren()) do
        if child_12:IsA("TextButton") then
            child_12.Activated:connect(function() -- line: 2910
                -- upvalues:
                --  [1] MainRemoteEvent (copy)
                --  [2] child_12 (copy)

                if AnimationPackDebounce == false then
                    AnimationPackDebounce = true
                    MainRemoteEvent:FireServer("AnimationPlusPack", child_12.Text)
                    wait(0.2)
                    AnimationPackDebounce = false
                end
            end)
        end
    end

    local function HasAimViewGifted(u4: userdata) -- line: 2922
        local Success, Result = pcall(function() -- line: 2923
            -- upvalues:
            --  [1] u4 (copy)

            return game:GetService("HttpService"):JSONDecode(
                u4:WaitForChild("DataFolder"):WaitForChild("GiftShop").Value
            )
        end)

        if Success and Result then
            return Result.Aimviewer == true or Result.Aimviewer20 == true or Result.Aimviewer30 == true or Result.Aimviewer40 or Result.Aimviewer50 or Result.Aimviewer60
        end

        return false
    end

    local t_47 = {}

    if
        HasAimViewGifted(LocalPlayer)
        or (if not LocalPlayer:IsInGroup(225936958) then not (LocalPlayer.Name ~= "Player1") else LocalPlayer:GetRankInGroup(
            225936958
        ) > 0 or not (LocalPlayer.Name ~= "Player1"))
    then
        MainScreenGui.Crew.BottomLeft.Frame.Aimview.Visible = true
    end

    local _ = function(u5: userdata?) -- line: 2940
        -- upvalues:
        --  [1] LocalPlayer (copy)

        if u5 then
            LocalPlayer:SetAttribute("Aimviewing", u5.UserId)

            return
        end

        LocalPlayer:SetAttribute("Aimviewing", nil)
    end

    local _ = function() -- line: 2948
        -- upvalues:
        --  [1] LocalPlayer (copy)
        --  [2] Players (copy)

        local Aimviewing = LocalPlayer:GetAttribute("Aimviewing")

        if not Aimviewing then
            return nil
        end

        for _, val_18 in ipairs(Players:GetPlayers()) do
            if val_18.UserId == Aimviewing then
                return val_18
            end
        end

        return nil
    end

    function Create(u6: userdata) -- line: 2964
        -- upvalues:
        --  [1] MainScreenGui (copy)
        --  [2] Players (copy)
        --  [3] t_47 (copy)
        --  [4] LocalPlayer (copy)

        local v552 = MainScreenGui.DerHoodAImview.ScrollingFrame.Frame.Template:Clone()
        v552.Parent = MainScreenGui.DerHoodAImview.ScrollingFrame.Frame
        v552.Visible = true
        v552.Name = u6.Name
        v552.Label.Text = u6.Name .. " (@" .. u6.DisplayName .. ") "
        v552.ImageLabel.Image = Players:GetUserThumbnailAsync(
            u6.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size48x48
        )
        local v553 = false
        v552.Frame.TextButton.BackgroundColor3 = Color3.fromRGB(255, 44, 48)
        v552.Frame.TextButton.Text = "OFF"
        v552.Frame.TextButton.MouseButton1Click:Connect(function() -- line: 2980
            -- upvalues:
            --  [1] v553 (ref)
            --  [2] t_47 (ref)
            --  [3] u6 (copy)
            --  [4] v552 (copy)
            --  [5] LocalPlayer (ref)

            v553 = not v553

            if not t_47[u6] then
                t_47[u6] = {}
            end

            t_47[u6].Toggled = v553

            if v553 then
                v552.Frame.TextButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                v552.Frame.TextButton.Text = "ON"
                v552.Frame.TextButton.Position = UDim2.new(0.36, 0, 0, 0)
                AimView(u6)
                local v554 = u6

                if v554 then
                    LocalPlayer:SetAttribute("Aimviewing", v554.UserId)

                    return
                end

                LocalPlayer:SetAttribute("Aimviewing", nil)

                return
            else
                v552.Frame.TextButton.BackgroundColor3 = Color3.fromRGB(255, 44, 48)
                v552.Frame.TextButton.Text = "OFF"
                v552.Frame.TextButton.Position = UDim2.new(0, 0, 0, 0)
                LocalPlayer:SetAttribute("Aimviewing", nil)

                if t_47[u6] then
                    if t_47[u6].Connection then
                        t_47[u6].Connection:Disconnect()
                    end

                    if t_47[u6].AimViewer then
                        t_47[u6].AimViewer:Destroy()
                    end

                    t_47[u6] = nil
                end

                return
            end
        end)

        return v552
    end

    function AimView(u7: userdata) -- line: 3024
        -- upvalues:
        --  [1] t_47 (copy)
        --  [2] RunService (copy)
        --  [3] MainModule_m (copy)

        if t_47[u7] and t_47[u7].Connection then
            t_47[u7].Connection:Disconnect()
            t_47[u7].Connection = nil
        end

        if not t_47[u7] then
            t_47[u7] = { Toggled = true }
        end

        if not t_47[u7].Toggled then
            return
        end

        if t_47[u7].Connection then
            t_47[u7].Connection:Disconnect()
        end

        t_47[u7].Connection = RunService.RenderStepped:Connect(function() -- line: 3045
            -- upvalues:
            --  [1] u7 (copy)
            --  [2] MainModule_m (ref)
            --  [3] t_47 (ref)

            local Character_5 = u7.Character

            if not Character_5 or not Character_5:FindFirstChild("HumanoidRootPart") then
                return
            end

            local UpperTorso = Character_5:FindFirstChild("UpperTorso")

            if not UpperTorso then
                return
            end

            local v555 = MainModule_m.GunHold(Character_5)

            if v555 and #v555 > 0 then
                if not t_47[u7] or not t_47[u7].AimViewer then
                    local AimViewer_Part = Instance.new("Part")
                    AimViewer_Part.Anchored = true
                    AimViewer_Part.CanCollide = false
                    AimViewer_Part.Shape = Enum.PartType.Cylinder
                    AimViewer_Part.Size = Vector3.new(5, 0.1, 0.1)
                    AimViewer_Part.Transparency = 0.25
                    AimViewer_Part.Material = Enum.Material.Neon
                    AimViewer_Part.BrickColor = BrickColor.new("Bright red")
                    AimViewer_Part.Name = "AimViewer"
                    AimViewer_Part.Parent = workspace.Ignored
                    t_47[u7].AimViewer = AimViewer_Part
                end

                local AimViewer = t_47[u7].AimViewer
                local CurrentCamera_1 = workspace.CurrentCamera
                local v556 = v555[1]

                if
                    CurrentCamera_1.CFrame.LookVector:Dot(
                        (UpperTorso.Position - CurrentCamera_1.CFrame.Position).Unit
                    ) > 0
                    and AimViewer
                then
                    local Position_37 = v556.Handle.Position
                    local v557 = Character_5.BodyEffects.MousePos.Value - Position_37
                    local clampedValue = math.clamp(v557.Magnitude, 5, 200)
                    AimViewer.Size = Vector3.new(clampedValue, 0.1, 0.1)
                    AimViewer.CFrame = CFrame.new(Position_37, Position_37 + v557.Unit) * CFrame.new(
                        0,
                        0,
                        -clampedValue * 0.5
                    ) * CFrame.Angles(0, 1.5707963267948966, 0)

                    return
                end
            elseif t_47[u7] and t_47[u7].AimViewer then
                t_47[u7].AimViewer:Destroy()
                t_47[u7].AimViewer = nil
            end
        end)
    end

    local function LRC() -- line: 3098
        -- upvalues:
        --  [1] LocalPlayer (copy)
        --  [2] Players (copy)
        --  [3] MainScreenGui (copy)
        --  [4] t_47 (copy)

        if LocalPlayer.Character then
            local Aimviewing_1 = LocalPlayer:GetAttribute("Aimviewing")

            if not Aimviewing_1 then
                return
            end

            for _, val_19 in ipairs(Players:GetPlayers()) do
                if val_19.UserId == Aimviewing_1 then
                    local v561 = MainScreenGui.DerHoodAImview.ScrollingFrame.Frame:FindFirstChild(
                        val_19.Name
                    )

                    if v561 then
                        v561.Frame.TextButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                        v561.Frame.TextButton.Text = "ON"
                        v561.Frame.TextButton.Position = UDim2.new(0.36, 0, 0, 0)
                    end

                    if not t_47[val_19] then
                        t_47[val_19] = { Toggled = true }
                    end

                    AimView(val_19)

                    return
                end
            end
        end
    end

    local _ = function(u8: userdata) --[[ TRC ]] -- line: 3130
        -- upvalues:
        --  [1] LocalPlayer (copy)
        --  [2] t_47 (copy)

        u8.CharacterAdded:Connect(function() -- line: 3131
            -- upvalues:
            --  [1] LocalPlayer (ref)
            --  [2] u8 (copy)
            --  [3] t_47 (ref)

            task.wait(0.2)

            if LocalPlayer:GetAttribute("Aimviewing") == u8.UserId and t_47[u8] and t_47[u8].Toggled then
                AimView(u8)
            end
        end)
    end

    for _, val_20 in ipairs(Players:GetPlayers()) do
        if val_20 then
            Create(val_20)
            val_20.CharacterAdded:Connect(function() -- line: 3131
                -- upvalues:
                --  [1] LocalPlayer (copy)
                --  [2] val_20 (copy)
                --  [3] t_47 (copy)

                task.wait(0.2)

                if
                    LocalPlayer:GetAttribute("Aimviewing") == val_20.UserId
                    and t_47[val_20]
                    and t_47[val_20].Toggled
                then
                    AimView(val_20)
                end
            end)
            LRC()
        end
    end

    Players.PlayerAdded:Connect(function(player: userdata) -- line: 3149
        -- upvalues:
        --  [1] LocalPlayer (copy)
        --  [2] t_47 (copy)
        --  [3] LRC (copy)

        if player then
            Create(player)
            player.CharacterAdded:Connect(function() -- line: 3131
                -- upvalues:
                --  [1] LocalPlayer (ref)
                --  [2] player (copy)
                --  [3] t_47 (ref)

                task.wait(0.2)

                if
                    LocalPlayer:GetAttribute("Aimviewing") == player.UserId
                    and t_47[player]
                    and t_47[player].Toggled
                then
                    AimView(player)
                end
            end)
            LRC()
        end
    end)
    Players.PlayerRemoving:Connect(function(u10: userdata) -- line: 3157
        -- upvalues:
        --  [1] t_47 (copy)
        --  [2] MainScreenGui (copy)

        if t_47[u10] then
            if t_47[u10].Connection then
                t_47[u10].Connection:Disconnect()
            end

            if t_47[u10].AimViewer then
                t_47[u10].AimViewer:Destroy()
            end

            t_47[u10] = nil
        end

        local v563 = MainScreenGui.DerHoodAImview.ScrollingFrame.Frame:FindFirstChild(u10.Name)

        if v563 then
            v563:Destroy()
        end
    end)
    MainScreenGui.Crew.BottomLeft.Frame.Aimview.Activated:Connect(function() -- line: 3174
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.DerHoodAImview.Visible = not MainScreenGui.DerHoodAImview.Visible
    end)
    MainScreenGui.DerHoodAImview.Close.Activated:Connect(function() -- line: 3178
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.DerHoodAImview.Visible = false
    end)
    do
        local v564 = {
            Stomp = "E",
            Crouch = "LeftControl",
            Carry = "G",
            Reload = "R",
            Lay = "J",
            Greet = "H",
            YungBlud = "P"
        }
        local t_48 = {
            Stomp = "StompKeybind",
            Crouch = "CrouchKeybind",
            Carry = "CarryKeybind",
            Reload = "ReloadKeybind",
            Lay = "LayKeybind",
            Greet = "GreetKeybind",
            YungBlud = "YungBludKeybind"
        }
        local t_49 = {
            LeftControl = "CTRL",
            RightControl = "CTRL",
            LeftShift = "SHIFT",
            RightShift = "SHIFT",
            LeftAlt = "ALT",
            RightAlt = "ALT",
            Return = "ENTER",
            Space = "SPACE",
            Backspace = "BACKSPACE"
        }
        local v565 = nil
        local v566 = nil
        local v567, Result_1 = pcall(function() -- line: 3218
            -- upvalues:
            --  [1] LocalPlayer (copy)

            return game:GetService("HttpService"):JSONDecode(
                LocalPlayer:FindFirstChild("DataFolder"):FindFirstChild("Information").Keybinds.Value
            )
        end)

        if v567 and type(Result_1) == "table" then
            for key_33, _ in pairs(v564) do
                if type(Result_1[key_33]) == "string" and Enum.KeyCode[Result_1[key_33]] then
                    v564[key_33] = Result_1[key_33]
                end
            end
        end

        local t_50 = table.clone(v564)
        local v570

        for key_34, val_22 in pairs(t_48) do
            local v568 = MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                val_22
            )

            if v568 then
                v567 = v568:FindFirstChild("ButtonBox")
                v564 = v567

                if v564 then
                    v564 = v567:FindFirstChild("TextBox")
                end

                local v567 = v568:FindFirstChildWhichIsA("TextButton")

                if v564 and v564:IsA("TextBox") then
                    local v569 = t_50[key_34]
                    v570 = t_49[v569] or string.upper(v569)
                    v564.Text = v570
                end

                if v567 then
                    v567.Activated:Connect(function() -- line: 3246
                        -- upvalues:
                        --  [1] v566 (ref)
                        --  [2] v565 (ref)
                        --  [3] MainScreenGui (copy)
                        --  [4] t_48 (copy)
                        --  [5] key_34 (copy)
                        --  [6] v567 (copy)
                        --  [7] UserInputService (copy)
                        --  [8] t_50 (ref)
                        --  [9] t_49 (copy)
                        --  [10] MainRemoteEvent (copy)

                        if v566 then
                            v566:Disconnect()
                            v566 = nil
                        end

                        if v565 then
                            local v571 = MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                                t_48[v565]
                            )
                            local v572 = v571

                            if v572 then
                                v572 = v571:FindFirstChildWhichIsA("TextButton")
                            end

                            if v572 then
                                v572.Text = "Change"
                            end
                        end

                        v565 = key_34
                        v567.Text = "Listening"
                        v566 = UserInputService.InputBegan:Connect(function(
                            input: InputObject,
                            gameProcessedEvent: boolean
                        ) -- line: 3264
                            -- upvalues:
                            --  [1] v565 (ref)
                            --  [2] t_50 (ref)
                            --  [3] v567 (ref)
                            --  [4] v566 (ref)
                            --  [5] MainScreenGui (ref)
                            --  [6] t_48 (ref)
                            --  [7] t_49 (ref)
                            --  [8] MainRemoteEvent (ref)

                            if gameProcessedEvent or not v565 or input.UserInputType ~= Enum.UserInputType.Keyboard then
                                return
                            end

                            local Name_5 = input.KeyCode.Name

                            if Name_5 == "Unknown" or not Enum.KeyCode[Name_5] then
                                return
                            end

                            for key_35, val_23 in pairs(t_50) do
                                if key_35 ~= v565 and val_23 == Name_5 then
                                    v567.Text = "Already used"
                                    task.delay(1, function() -- line: 3279
                                        -- upvalues:
                                        --  [1] v567 (ref)

                                        if v567 and v567.Parent then
                                            v567.Text = "Change"
                                        end
                                    end)
                                    v565 = nil

                                    if v566 then
                                        v566:Disconnect()
                                        v566 = nil
                                    end

                                    return
                                end
                            end

                            t_50[v565] = Name_5
                            local v573 = MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                                t_48[v565]
                            )

                            if v573 then
                                v573 = MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                                    t_48[v565]
                                ):FindFirstChild("ButtonBox")
                            end

                            local v574 = v573

                            if v574 then
                                v574 = v573:FindFirstChild("TextBox")
                            end

                            if v574 and v574:IsA("TextBox") then
                                local v575 = t_49[Name_5] or string.upper(Name_5)
                                v574.Text = v575
                            end

                            v567.Text = "Change"
                            v565 = nil

                            if v566 then
                                v566:Disconnect()
                                v566 = nil
                            end

                            MainRemoteEvent:FireServer(
                                "ChangeKeybind",
                                game:GetService("HttpService"):JSONEncode(t_50)
                            )
                            local v577 = t_49[Name_5]
                            local Notification = _G.Notification

                            if not v577 then
                                v577 = string.upper(Name_5)
                            end

                            Notification("Set keybind to " .. v577 .. " please reset")
                        end)
                    end)
                end
            end
        end

        if MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild("ResetKeybinds") then
            local v578 = MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                "ResetKeybinds"
            ):IsA("TextButton") and MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                "ResetKeybinds"
            ) or MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                "ResetKeybinds"
            ):FindFirstChildWhichIsA("TextButton")

            if v578 then
                v578.Activated:Connect(function() -- line: 3327
                    -- upvalues:
                    --  [1] v566 (ref)
                    --  [2] v565 (ref)
                    --  [3] MainRemoteEvent (copy)
                    --  [4] t_50 (ref)
                    --  [5] t_48 (copy)
                    --  [6] MainScreenGui (copy)
                    --  [7] t_49 (copy)

                    if v566 then
                        v566:Disconnect()
                        v566 = nil
                    end

                    v565 = nil
                    MainRemoteEvent:FireServer("ResetKeybinds")
                    _G.Notification("Reset keybinds please reset")
                    t_50 = table.clone(
                        {
                            Stomp = "E",
                            Crouch = "LeftControl",
                            Carry = "G",
                            Reload = "R",
                            Lay = "J",
                            Greet = "H"
                        }
                    )

                    for key_36, val_24 in pairs(t_48) do
                        local v579 = MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                            val_24
                        )

                        if v579 then
                            v579 = MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                                val_24
                            ):FindFirstChild("ButtonBox")
                        end

                        local v580 = v579

                        if v580 then
                            v580 = v579:FindFirstChild("TextBox")
                        end

                        v579 = MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                            val_24
                        )

                        if v579 then
                            v579 = MainScreenGui.Crew.Settings.Frame.InnerFrame.Keybinds:FindFirstChild(
                                val_24
                            ):FindFirstChildWhichIsA("TextButton")
                        end

                        if v580 and v580:IsA("TextBox") then
                            local v581 = t_49[t_50[key_36]] or string.upper(t_50[key_36])
                            v580.Text = v581
                        end

                        if v579 then
                            v579.Text = "Change"
                        end
                    end
                end)
            end
        end

        (function() -- line: 3364
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] MainScreenGui (copy)

            local t_52 = { HexDies = "Gun1", Name = nil }
            local v582 = LocalPlayer.DataFolder.Information:FindFirstChild("Slot1") and LocalPlayer.DataFolder.Information.Slot1.Value or nil
            t_52.Name = v582
            v582 = { HexDies = "Gun2", Name = nil }
            local v583 = LocalPlayer.DataFolder.Information:FindFirstChild("Slot2") and LocalPlayer.DataFolder.Information.Slot2.Value or nil
            v582.Name = v583
            v583 = {
                HexDies = "Gun3",
                Name = LocalPlayer.DataFolder.Information:FindFirstChild("Slot3") and LocalPlayer.DataFolder.Information.Slot3.Value or nil
            }
            local t_51 = { t_52, v582, v583 }
            local t_53 = {
                HexDies = "Gun4",
                Name = LocalPlayer.DataFolder.Information:FindFirstChild("Slot4") and LocalPlayer.DataFolder.Information.Slot4.Value or nil
            }
            table.insert(t_51, t_53)
            local Gun4 = MainScreenGui.Loadout.Weapons.Gun4

            if Gun4 then
                Gun4.Visible = true
            end

            for _, val_25 in ipairs(t_51) do
                local v585 = MainScreenGui.Loadout.Weapons:FindFirstChild(val_25.HexDies)
                local Name_6 = val_25.Name

                if v585 and Name_6 then
                    local Weapon = v585:FindFirstChild("Weapon")
                    local GunImage = v585:FindFirstChild("GunImage")

                    if Weapon then
                        Weapon.Text = Name_6
                    end

                    for _, val_26 in ipairs(
                        MainScreenGui.Loadout:FindFirstChild("ReplacingSelections"):FindFirstChild(
                            "Holder"
                        ):FindFirstChild("List"):GetChildren()
                    ) do
                        if val_26:IsA("ImageButton") and val_26.Name == Name_6 then
                            local GunImage_1 = val_26:FindFirstChild("GunImage")

                            if GunImage_1 and GunImage then
                                GunImage.Image = GunImage_1.Image
                            end
                        end
                    end
                end
            end
        end)()

        local function v591(n3: number, s1: string) -- line: 3405
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.Loadout:FindFirstChild("ReplacingSelections").Visible = true
            MainScreenGui.Loadout.Weapons.Visible = false
            MainScreenGui.Loadout:FindFirstChild("ReplacingSelections"):FindFirstChild("Selection").Text = "Currently replacing: " .. s1
            local v587 = MainScreenGui.Loadout:FindFirstChild("ReplacingSelections"):FindFirstChild(
                "SlotI"
            ) or Instance.new("IntValue")
            v587.Name = "SlotI"
            v587.Value = n3
            v587.Parent = MainScreenGui.Loadout:FindFirstChild("ReplacingSelections")

            for _, child_13 in ipairs(
                MainScreenGui.Loadout:FindFirstChild("ReplacingSelections"):FindFirstChild("Holder"):FindFirstChild(
                    "List"
                ):GetChildren()
            ) do
                if child_13:IsA("ImageButton") then
                    if child_13:FindFirstChild("Equipped") then
                        child_13:FindFirstChild("Equipped").Visible = if child_13.Name ~= s1 then false else true
                    end

                    if child_13 then
                        local v590 = if child_13.Name ~= s1 then Color3.new(1, 1, 1) else Color3.fromRGB(
                            255,
                            223,
                            108
                        ) or Color3.new(1, 1, 1)
                        child_13.ImageColor3 = v590
                    end
                end
            end
        end

        for _, child_14 in ipairs(MainScreenGui.Loadout.Weapons:GetChildren()) do
            if child_14:FindFirstChild("Change") and child_14:FindFirstChild("Weapon") then
                v570 = tonumber(child_14.Name:match("Gun(%d+)")) or 0
                child_14:FindFirstChild("Change").MouseButton1Click:Connect(function() -- line: 3437
                    -- upvalues:
                    --  [1] v591 (copy)
                    --  [2] v570 (copy)
                    --  [3] child_14 (copy)

                    v591(v570, child_14:FindFirstChild("Weapon").Text)
                end)
            end
        end
    end

    for _, child_15 in ipairs(
        MainScreenGui.Loadout:FindFirstChild("ReplacingSelections"):FindFirstChild("Holder"):FindFirstChild(
            "List"
        ):GetChildren()
    ) do
        if child_15:IsA("ImageButton") then
            child_15.MouseButton1Click:Connect(function() -- line: 3445
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] child_15 (copy)
                --  [3] MainRemoteEvent (copy)

                local SlotI = MainScreenGui.Loadout:FindFirstChild("ReplacingSelections"):FindFirstChild(
                    "SlotI"
                )

                if SlotI then
                    MainScreenGui.Loadout:FindFirstChild("ReplacingSelections"):FindFirstChild(
                        "Selection"
                    ).Text = "Replacing With... " .. child_15.Name
                    task.wait(1)
                    MainScreenGui.Loadout:FindFirstChild("ReplacingSelections").Visible = false
                    MainScreenGui.Loadout.Weapons.Visible = true
                    local Value_8 = SlotI.Value
                    local v597 = MainScreenGui.Loadout.Weapons:FindFirstChild("Gun" .. Value_8)

                    if v597 then
                        MainRemoteEvent:FireServer("LOADOUT", Value_8, child_15.Name)

                        for _, val_27 in ipairs(MainScreenGui.Loadout.Weapons:GetChildren()) do
                            if val_27:FindFirstChild("Weapon") and val_27:FindFirstChild("Weapon").Text == child_15.Name then
                                val_27:FindFirstChild("Weapon").Text = ""

                                if val_27:FindFirstChild("GunImage") then
                                    val_27:FindFirstChild("GunImage").Image = ""
                                end
                            end
                        end

                        if v597:FindFirstChild("Weapon") and v597:FindFirstChild("GunImage") then
                            v597:FindFirstChild("Weapon").Text = child_15.Name

                            if child_15:FindFirstChild("GunImage") then
                                v597:FindFirstChild("GunImage").Image = child_15:FindFirstChild(
                                    "GunImage"
                                ).Image
                            end
                        end
                    end
                end
            end)
        end
    end

    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Loadout.TextButton.Activated:Connect(function() -- line: 3483
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Loadout.Visible = true
        MainScreenGui.Crew.Settings.Visible = false
    end)
    MainScreenGui.Loadout.CloseButton.MouseButton1Click:connect(function() -- line: 3491
        -- upvalues:
        --  [1] MainScreenGui (copy)

        MainScreenGui.Loadout.Visible = false
        MainScreenGui.Loadout.ReplacingSelections.Visible = false
        MainScreenGui.Loadout.Weapons.Visible = true
    end)
    do
        local v599 = false

        function GiftPrompt(arg82, arg83, arg84, arg85) -- line: 3499
            -- upvalues:
            --  [1] v599 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] LocalPlayer (copy)
            --  [4] MainRemoteEvent (copy)

            if not v599 then
                v599 = true
                MainScreenGui.GiftPrompt.Commands.Title.TextLabel.Text = arg83
                MainScreenGui.GiftPrompt.Visible = true
                local New_31 = Instance.new("BindableEvent")
                local v602 = {}

                local function createPlayerListA(arg86) -- line: 3508
                    -- upvalues:
                    --  [1] MainScreenGui (ref)
                    --  [2] v602 (ref)
                    --  [3] LocalPlayer (ref)
                    --  [4] arg82 (copy)
                    --  [5] MainRemoteEvent (ref)
                    --  [6] arg84 (copy)
                    --  [7] arg85 (copy)
                    --  [8] New_31 (copy)

                    local v603 = MainScreenGui.GiftPrompt.Commands.PlayerList["Z:Player"]:Clone()
                    v603.Name = arg86.Name
                    v603.Visible = true
                    v603.Username.Text = arg86.Name
                    v603.Parent = MainScreenGui.GiftPrompt.Commands.PlayerList
                    table.insert(v602, v603)

                    if arg86 ~= LocalPlayer then
                        v603.Buy.Text = "GIFT"
                        v603.Buy.BackgroundColor3 = Color3.new(0.133333, 0.72549, 1)
                    end

                    v603.Buy.Activated:connect(function() -- line: 3519
                        -- upvalues:
                        --  [1] arg82 (ref)
                        --  [2] MainRemoteEvent (ref)
                        --  [3] arg84 (ref)
                        --  [4] arg86 (copy)
                        --  [5] arg85 (ref)
                        --  [6] New_31 (ref)

                        if arg82 == "GamePurchase" then
                            MainRemoteEvent:FireServer(arg82, arg84, arg86)
                        else
                            MainRemoteEvent:FireServer(arg82, arg84, arg85, arg86)
                        end

                        New_31:Fire()
                    end)
                end

                for _, val_28 in pairs(game.Players:GetPlayers()) do
                    createPlayerListA(val_28)
                end

                local v605 = MainScreenGui.GiftPrompt.Close.Activated:connect(function() -- line: 3531
                    -- upvalues:
                    --  [1] New_31 (copy)

                    New_31:Fire()
                end)
                New_31.Event:wait()
                New_31:Destroy()
                v605:Disconnect()

                for index_11 = #v602, 1, -1 do
                    v602[index_11]:Destroy()
                    table.remove(v602, index_11)
                end

                v602 = nil
                MainScreenGui.GiftPrompt.Visible = false
                v599 = false
            end
        end
    end
    do
        local v619

        for _, child_16 in pairs(
            MainScreenGui.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry:GetChildren()
        ) do
            if child_16:IsA("Frame") and child_16:GetAttribute("SkinPack") then
                child_16.Buy.Activated:Connect(function() -- line: 3553
                    -- upvalues:
                    --  [1] child_16 (copy)

                    GiftPrompt("GamePurchase", child_16.Name .. " Purchase", child_16.Name)
                end)
                local v607 = nil
                local v608 = false
                child_16.info.InputBegan:connect(function() -- line: 3559
                    -- upvalues:
                    --  [1] v607 (ref)
                    --  [2] child_16 (copy)
                    --  [3] MainScreenGui (copy)

                    if v607 == nil then
                        local X_2 = child_16.info.AbsolutePosition.X
                        local Y_2 = child_16.info.AbsolutePosition.Y
                        v607 = Instance.new("TextLabel")
                        v607.Size = UDim2.new(0, 0, 0, 40)
                        v607.BackgroundTransparency = 0
                        v607.ClipsDescendants = true
                        v607.BackgroundColor3 = Color3.new(1, 1, 1)
                        v607.AnchorPoint = Vector2.new(0.5, 0.5)
                        v607.Position = UDim2.new(0, X_2, 0, Y_2)
                        v607.Font = Enum.Font.GothamBold
                        v607.TextColor3 = Color3.new(1, 1, 1)
                        v607.TextStrokeTransparency = 0
                        v607.TextStrokeTransparency = 0
                        v607.TextSize = 15
                        v607.TextStrokeColor3 = Color3.new(0, 0, 0)
                        v607.Text = child_16.info.NewTextValue.Value
                        local UICorner = Instance.new("UICorner")
                        UICorner.CornerRadius = UDim.new(0.1, 0)
                        UICorner.Parent = v607
                        v607.Parent = MainScreenGui
                        game:GetService("TweenService"):Create(
                            v607,
                            TweenInfo.new(0.5),
                            { Size = UDim2.new(0, v607.TextBounds.X + 25, 0, 40) }
                        ):Play()
                    end
                end)

                local function v617() -- line: 3586
                    -- upvalues:
                    --  [1] v608 (ref)
                    --  [2] v607 (ref)

                    if not v608 and v607 then
                        v608 = true
                        game:GetService("TweenService"):Create(
                            v607,
                            TweenInfo.new(0.5),
                            { Size = UDim2.new(0, 0, 0, 40) }
                        ):Play()
                        task.wait(0.5)
                        v607:Destroy()
                        v608 = false
                        v607 = nil
                    end
                end

                child_16.info.InputEnded:Connect(v617)
            elseif child_16.Name == "ItemFrame" then
                local v618 = pairs
                local ItemList = child_16.ItemList

                for _, val_29 in v618(ItemList:GetChildren()) do
                    v619 = val_29:IsA("Frame")
                    v619 = val_29:FindFirstChild("Buy")

                    if v619 and v619 then
                        v619 = val_29.Buy.Activated
                        v619:Connect(function() -- line: 3609
                            -- upvalues:
                            --  [1] val_29 (copy)

                            GiftPrompt("GamePurchase", val_29.Name .. " Purchase", val_29.Name)
                        end)
                    end
                end
            end
        end

        local v620 = false
        MainScreenGui.MobileLayout.Fire.Activated:connect(function() -- line: 3618
            -- upvalues:
            --  [1] v620 (ref)
            --  [2] MainRemoteEvent (copy)

            if v620 == false then
                v620 = true
                MainRemoteEvent:FireServer("ShootButton")
                wait()
                v620 = false
            end
        end)
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)

        local function v_u_682(arg87) -- line: 3629
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainModule_m (copy)

            local v621 = MainScreenGui.Leaderboard.PlayerScroll.CloneExample:Clone()
            v621.Name = arg87.UserId
            v621.Visible = true
            v621.PlayerName.Text = arg87.DisplayName
            task.spawn(function() -- line: 3636
                -- upvalues:
                --  [1] arg87 (copy)
                --  [2] v621 (copy)
                --  [3] MainModule_m (ref)
                --  [4] MainScreenGui (ref)

                arg87:WaitForChild("leaderstats", math.huge)
                arg87.leaderstats:WaitForChild("Wanted", math.huge)
                v621.PlayerWanted.Text = math.abs(arg87.leaderstats.Wanted.Value)
                local ChangedConnection = arg87.leaderstats.Wanted.Changed:Connect(function() -- line: 3642
                    -- upvalues:
                    --  [1] v621 (ref)
                    --  [2] arg87 (ref)

                    v621.PlayerWanted.Text = math.abs(arg87.leaderstats.Wanted.Value)
                end)
                arg87:WaitForChild("DataFolder", math.huge)

                local function v_u_678() -- line: 3648
                    -- upvalues:
                    --  [1] v621 (ref)
                    --  [2] MainModule_m (ref)
                    --  [3] arg87 (ref)

                    v621.PlayerName.TextColor3 = Color3.new(1, 1, 1)
                    v621.PlayerName.TextStrokeColor3 = Color3.new(0, 0, 0)
                    local v622 = MainModule_m.GroupImage(arg87)
                    v621.Check.Visible = arg87.HasVerifiedBadge

                    if table.find({ 8836258597 }, arg87.UserId) then
                        v621.Check.Image = "rbxassetid://85641602162884"
                        v621.Check.Visible = true
                        v621.Check.Size = UDim2.new(0, 15, 0, 15)
                    elseif table.find({ 1 }, arg87.UserId) then
                        v621.Check.Image = "rbxassetid://85641602162884"
                        v621.Check.Visible = true
                        v621.Check.Size = UDim2.new(0, 15, 0, 15)
                    elseif table.find({ 0 }, arg87.UserId) then
                        v621.Check.Image = "rbxassetid://135969516158478"
                        v621.Check.Visible = true
                        v621.Check.Size = UDim2.new(0, 14, 0, 14)
                    elseif if not arg87:IsInGroup(225936958) then arg87:GetRankInGroup(225936958) == 246 or not (arg87:GetRankInGroup(
                        225936958
                    ) ~= 247) else arg87:GetRankInGroup(225936958) == 245 or arg87:GetRankInGroup(
                        225936958
                    ) == 246 or not (arg87:GetRankInGroup(225936958) ~= 247) then
                        v621.Check.Image = "rbxassetid://5078542968"
                        v621.Check.Visible = true
                        v621.Check.Size = UDim2.new(0, 14, 0, 14)
                    elseif arg87:IsInGroup(225936958) and arg87:GetRankInGroup(225936958) == 244 then
                        v621.Check.Image = "rbxassetid://78795738082312"
                        v621.Check.Visible = true
                        v621.Check.Size = UDim2.new(0, 14, 0, 14)
                    end

                    if v622 then
                        v621.ImageLabel.Image = v622
                        v621.ImageLabel.Visible = true

                        return
                    end

                    v621.ImageLabel.Visible = false
                end

                v_u_678()
                local v623 = arg87.CharacterAdded:connect(function() -- line: 3692
                    -- upvalues:
                    --  [1] v_u_678 (copy)

                    v_u_678()
                end)
                v621.PlayerName.MouseEnter:Connect(function() -- line: 3695
                    -- upvalues:
                    --  [1] v621 (ref)
                    --  [2] arg87 (ref)

                    v621.PlayerName.Text = arg87.Name
                end)
                v621.PlayerName.MouseLeave:Connect(function() -- line: 3698
                    -- upvalues:
                    --  [1] v621 (ref)
                    --  [2] arg87 (ref)

                    v621.PlayerName.Text = arg87.DisplayName
                end)
                local BindableEvent_1 = Instance.new("BindableEvent")
                BindableEvent_1.Name = "bindableevent"
                BindableEvent_1.Event:Connect(function() -- line: 3703
                    -- upvalues:
                    --  [1] ChangedConnection (copy)
                    --  [2] v623 (copy)
                    --  [3] v621 (ref)

                    ChangedConnection:Disconnect()
                    v623:Disconnect()
                    v621:Destroy()
                end)
                BindableEvent_1.Parent = v621
                v621.Parent = MainScreenGui.Leaderboard.PlayerScroll
            end)
        end

        v_u_682(LocalPlayer)

        for _, val_30 in pairs(game.Players:GetPlayers()) do
            if val_30 ~= LocalPlayer then
                v_u_682(val_30)
            end
        end

        game.Players.PlayerAdded:Connect(function(player_1: Player) -- line: 3718
            -- upvalues:
            --  [1] v_u_682 (copy)

            v_u_682(player_1)
        end)
        game.Players.PlayerRemoving:Connect(function(arg89) -- line: 3721
            -- upvalues:
            --  [1] MainScreenGui (copy)

            local v625 = MainScreenGui.Leaderboard.PlayerScroll:FindFirstChild(arg89.UserId)

            if v625 then
                v625:WaitForChild("bindableevent")
                v625.bindableevent:Fire()
            end
        end)
        local Crew = MainScreenGui.Crew.BottomLeft.Frame.Crew
        local CloseJoin = MainScreenGui.Crew.CrewJoin.CloseJoin
        closeTop25Button = MainScreenGui.Crew.Top50.CloseButton
        local LeaveCrew = MainScreenGui.Crew.Current.LeaveCrew
        local Image = MainScreenGui.Crew.ImageLabel.Image
        local CrewJoin = MainScreenGui.Crew.CrewJoin
        local Current = MainScreenGui.Crew.Current
        local CloseCurrent = MainScreenGui.Crew.Current.CloseCurrent

        function openCrewUI() -- line: 3736
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer (copy)
            --  [3] CrewJoin (copy)
            --  [4] Current (copy)

            if MainModule_m.CheckInCrew(LocalPlayer) then
                updateCrewStuff()
                CrewJoin.Visible = false
                Current.Visible = true
                Current.Parent.TopButton.Visible = true
                Current.Parent.CurrentButton.Visible = true
                CrewJoin.Parent.Top50.Visible = false

                return
            end

            CrewJoin.Visible = true
            Current.Visible = false
            Current.Parent.TopButton.Visible = false
            Current.Parent.CurrentButton.Visible = false
            CrewJoin.Parent.Top50.Visible = false
        end

        function closeCrewUI() -- line: 3752
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)

            CrewJoin.Visible = false
            Current.Visible = false
            Current.Parent.TopButton.Visible = false
            Current.Parent.CurrentButton.Visible = false
            CrewJoin.Parent.Top50.Visible = false
        end

        function updateCrewStuff() -- line: 3759
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)
            --  [3] MainModule_m (copy)
            --  [4] LocalPlayer (copy)
            --  [5] Image (copy)

            CrewJoin.Visible = false
            Current.Visible = true
            Current.Parent.TopButton.Visible = true
            Current.Parent.CurrentButton.Visible = true
            local ScrollingFrame = Current.ScrollingFrame

            for _, child_17 in ipairs(ScrollingFrame:GetChildren()) do
                if child_17:IsA("Frame") then
                    child_17:Destroy()
                end
            end

            for _, val_31 in ipairs(game:GetService("Players"):GetPlayers()) do
                pcall(function() -- line: 3771
                    -- upvalues:
                    --  [1] MainModule_m (ref)
                    --  [2] LocalPlayer (ref)
                    --  [3] val_31 (copy)
                    --  [4] Current (ref)
                    --  [5] ScrollingFrame (copy)

                    if MainModule_m.CheckTeam(LocalPlayer, val_31, true) then
                        local v628 = Current.TemplateHolder:Clone()
                        v628.Visible = true
                        local Template_1 = v628.Template
                        Template_1.Visible = true
                        Template_1.PlrName.Text = val_31.Name
                        Template_1.Icon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_31.UserId .. "&w=150&h=150"
                        v628.Parent = ScrollingFrame
                    end
                end)
            end

            local v629 = MainModule_m.GetGroupInfo(LocalPlayer)

            if v629 then
                Current.GroupIcon.Image = v629.EmblemUrl
                Current.Frame.GroupID.Text = tostring(v629.Id)
                Current.Frame.GroupName.Text = v629.Name

                return
            end

            Current.GroupIcon.Image = Image
            Current.Frame.GroupID.Text = ""
            Current.Frame.GroupName.Text = ""
        end

        v619 = LocalPlayer
        local v630 = MainModule_m.GetGroupInfo(v619)

        if v630 then
            v619 = Current.GroupIcon
            v619.Image = v630.EmblemUrl
            v619 = Current.Frame.GroupID
            v619.Text = tostring(v630.Id)
            Current.Frame.GroupName.Text = v630.Name
        else
            v619 = Current.GroupIcon
            v619.Image = Image
            v619 = Current.Frame.GroupID
            v619.Text = ""
            v619 = Current.Frame.GroupName
            v619.Text = ""
        end

        v619 = Crew.MouseButton1Click
        v619:Connect(function() -- line: 3808
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)

            if CrewJoin.Visible or Current.Visible then
                closeCrewUI()

                return
            end

            openCrewUI()
        end)
        v619 = Current.Parent.TopButton.MouseButton1Click
        v619:Connect(function() -- line: 3815
            -- upvalues:
            --  [1] Current (copy)
            --  [2] CrewJoin (copy)

            Current.Visible = false
            CrewJoin.Parent.Top50.Visible = true
        end)
        v619 = Current.Parent.CurrentButton.MouseButton1Click
        v619:Connect(function() -- line: 3819
            -- upvalues:
            --  [1] Current (copy)
            --  [2] CrewJoin (copy)

            Current.Visible = true
            CrewJoin.Parent.Top50.Visible = false
        end)
        v619 = CloseJoin.MouseButton1Click
        v619:Connect(function() -- line: 3823
            closeCrewUI()
        end)
        v619 = closeTop25Button.MouseButton1Click
        v619:Connect(function() -- line: 3826
            closeCrewUI()
        end)
        v619 = CloseCurrent.MouseButton1Click
        v619:Connect(function() -- line: 3829
            closeCrewUI()
        end)
        v619 = LeaveCrew.MouseButton1Click
        v619:Connect(function() -- line: 3832
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] Current (copy)
            --  [5] Image (copy)
            --  [6] CrewJoin (copy)

            if MainModule_m.CheckInCrew(LocalPlayer) then
                MainRemoteEvent:FireServer("LeaveCrew")
                Current.GroupIcon.Image = Image
                Current.Frame.GroupID.Text = ""
                Current.Frame.GroupName.Text = ""
                closeCrewUI()
                CrewJoin.Visible = true
            end
        end)
        v619 = CrewJoin.TypeHolder.TextBox.FocusLost
        v619:Connect(function(arg90) -- line: 3842
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] CrewJoin (copy)

            if arg90 and not MainModule_m.CheckInCrew(LocalPlayer) then
                MainRemoteEvent:FireServer("JoinCrew", CrewJoin.TypeHolder.TextBox.Text)
            end
        end)

        local function v924() -- line: 3847
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] LocalPlayer (copy)
            --  [3] ReplicatedStorage (copy)
            --  [4] MainRemoteEvent (copy)

            local ScrollingFrame_1 = CrewJoin.ScrollingFrame
            local Template_2 = ScrollingFrame_1.Template
            Template_2.Visible = false

            for _, child_18 in ipairs(ScrollingFrame_1:GetChildren()) do
                if child_18:IsA("Frame") and child_18 ~= Template_2 then
                    child_18:Destroy()
                end
            end

            local Success_1, Result_2 = pcall(function() -- line: 3856
                -- upvalues:
                --  [1] LocalPlayer (ref)

                return game:GetService("GroupService"):GetGroupsAsync(LocalPlayer.UserId)
            end)

            if Success_1 and Result_2 then
                for _, val_32 in ipairs(Result_2) do
                    local v632 = Template_2:Clone()
                    v632.Parent = ScrollingFrame_1
                    v632.Visible = true
                    local v633 = val_32.EmblemId
                    local GroupIcon = v632.GroupIcon

                    if not v633 then
                        v633 = val_32.Id
                    end

                    GroupIcon.Image = "https://www.roblox.com/asset/?id=" .. v633
                    v632.GroupName.Text = val_32.Name
                    v632.ID.Text = tostring(val_32.Id)
                    local Success_2, Result_3 = pcall(function() -- line: 3870
                        -- upvalues:
                        --  [1] ReplicatedStorage (ref)
                        --  [2] val_32 (copy)

                        return ReplicatedStorage.MainRemoteFunction:InvokeServer(
                            "IsCrewVerified",
                            val_32.Id
                        )
                    end)
                    local Checkmark = v632:FindFirstChild("Checkmark")

                    if Checkmark and Checkmark:IsA("ImageLabel") then
                        local v634 = Success_2 and Result_3 == true
                        Checkmark.Visible = v634
                    end

                    v632.ImageButton.MouseButton1Click:Connect(function() -- line: 3881
                        -- upvalues:
                        --  [1] MainRemoteEvent (ref)
                        --  [2] val_32 (copy)

                        MainRemoteEvent:FireServer("JoinCrew", val_32.Id)
                    end)
                end
            end
        end

        v619 = CrewJoin.Refresh.MouseButton1Click
        v619:Connect(v924)
        v619 = task.spawn
        v619(v924)
        v619 = MainRemoteEvent.OnClientEvent
        v619:Connect(function(arg91) -- line: 3889
            if arg91 == "updateCrewStuff" then
                updateCrewStuff()
            end
        end)
        v619 = LocalPlayer.UserId
        v619 = LocalPlayer.UserId
        v619 = LocalPlayer.UserId
        v619 = LocalPlayer.UserId
        v619 = LocalPlayer.UserId
        v619 = LocalPlayer.UserId
        v619 = LocalPlayer.UserId

        if
            v619 == 131012
            or v619 == 1697001
            or v619 == 4234349817
            or v619 == 10815764972
            or v619 == 5025850887
            or v619 == 1657798
            or v619 == 202249590
        then
            v619 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitbox
            v619.Visible = true
            v619 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitbox.New.MouseButton1Click
            v619:Connect(function() -- line: 3901
                game.ReplicatedStorage.MainRemotes.MainRemoteEvent:FireServer(
                    "HitboxChange",
                    "Normal"
                )
            end)
            v619 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitbox.Old.MouseButton1Click
            v619:Connect(function() -- line: 3905
                game.ReplicatedStorage.MainRemotes.MainRemoteEvent:FireServer("HitboxChange", "Der")
            end)
            v619 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitbox.Half.MouseButton1Click
            v619:Connect(function() -- line: 3909
                game.ReplicatedStorage.MainRemotes.MainRemoteEvent:FireServer(
                    "HitboxChange",
                    "Half"
                )
            end)
        end

        local children_1 = game:GetService("ReplicatedStorage").DerHood.Skys:GetChildren()
        v619 = 1
        local v635 = LocalPlayer:FindFirstChild("DataFolder").Information.Sky.Value

        if v635 == nil or v635 == "" then
            v635 = "Default"
        end

        for key_51, val_33 in ipairs(children_1) do
            if val_33.Name == v635 then
                v619 = key_51
                break
            end
        end

        local function v639(s2: string) -- line: 3937
            -- upvalues:
            --  [1] MainScreenGui (copy)

            local v636 = game:GetService("ReplicatedStorage").DerHood.Skys:FindFirstChild(s2)

            if not v636 or not v636:IsA("Sky") then
                return
            end

            local v637 = v636:Clone()

            for _, child_19 in pairs(game.Lighting:GetChildren()) do
                if child_19:IsA("Sky") then
                    child_19:Destroy()
                end
            end

            v637.Parent = game.Lighting

            if s2 == "Pink" or s2 == "Magenta" then
                game.Lighting.FogColor = Color3.fromRGB(255, 189, 248)
            else
                game.Lighting.FogColor = Color3.fromRGB(100, 87, 72)
            end

            if s2 == "Space" or s2 == "Galaxy" or s2 == "Optimized" then
                game.Lighting.GeographicLatitude = 124
            else
                game.Lighting.GeographicLatitude = 53.293
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sky.SkyLabel.Text = s2
        end

        local _ = function(n4: number) -- line: 3969
            -- upvalues:
            --  [1] children_1 (copy)
            --  [2] v619 (ref)
            --  [3] MainRemoteEvent (copy)
            --  [4] v639 (copy)

            v619 = if not (n4 < 1) then if not (n4 > #children_1) then n4 else 1 else #children_1
            local v640 = children_1[v619]

            if v640 then
                MainRemoteEvent:FireServer("Sky", v640.Name)
                v639(v640.Name)
            end
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sky.Foward.MouseButton1Click:Connect(function() -- line: 3983
            -- upvalues:
            --  [1] v619 (ref)
            --  [2] children_1 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v639 (copy)

            local v642 = v619 + 1
            v619 = if not (v642 < 1) then if not (v642 > #children_1) then v642 else 1 else #children_1
            local v643 = children_1[v619]

            if v643 then
                MainRemoteEvent:FireServer("Sky", v643.Name)
                v639(v643.Name)
            end
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Sky.Back.MouseButton1Click:Connect(function() -- line: 3987
            -- upvalues:
            --  [1] v619 (ref)
            --  [2] children_1 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v639 (copy)

            local v644 = v619 - 1
            v619 = if not (v644 < 1) then if not (v644 > #children_1) then v644 else 1 else #children_1
            local v645 = children_1[v619]

            if v645 then
                MainRemoteEvent:FireServer("Sky", v645.Name)
                v639(v645.Name)
            end
        end)
        v639(v635)
        v635 = { "Default" }
        local t_60 = {}
        local t_61 = {}
        local descendants = workspace:GetDescendants()

        local function v648(s3: string) -- line: 3998
            -- upvalues:
            --  [1] t_60 (copy)
            --  [2] MainScreenGui (copy)

            if s3 == "Default" then
                for key_53, val_34 in pairs(t_60) do
                    if key_53 and key_53.Parent then
                        key_53.Material = val_34
                    end
                end
            else
                local v646 = Enum.Material[s3]

                if v646 then
                    for key_54, val_35 in ipairs(workspace:GetDescendants()) do
                        if
                            val_35:IsA("BasePart")
                            and val_35.Material ~= Enum.Material.ForceField
                            and val_35.Material ~= Enum.Material.Air
                            and (not workspace.Players or not val_35:IsDescendantOf(
                                workspace.Players
                            ))
                        then
                            val_35.Material = v646
                        end

                        if key_54 % 400 == 0 then
                            task.wait()
                        end
                    end
                end
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Material.SkyLabel.Text = s3
        end

        task.spawn(function() -- line: 4023
            -- upvalues:
            --  [1] descendants (copy)
            --  [2] t_60 (copy)
            --  [3] t_61 (copy)
            --  [4] v635 (copy)
            --  [5] LocalPlayer (copy)
            --  [6] MainRemoteEvent (copy)
            --  [7] v648 (copy)
            --  [8] MainScreenGui (copy)

            for key_55, val_36 in ipairs(descendants) do
                if
                    val_36:IsA("BasePart")
                    and (not workspace.Players or not val_36:IsDescendantOf(workspace.Players))
                then
                    t_60[val_36] = val_36.Material

                    if
                        val_36.Material ~= Enum.Material.ForceField
                        and val_36.Material ~= Enum.Material.Air
                        and not t_61[val_36.Material.Name]
                    then
                        t_61[val_36.Material.Name] = true
                        table.insert(v635, val_36.Material)
                    end
                end

                if key_55 % 400 == 0 then
                    task.wait()
                end
            end

            table.sort(v635, function(arg92, arg93) -- line: 4038
                return if arg92 ~= "Default" then if arg93 ~= "Default" then arg92.Name < arg93.Name else false else true
            end)
            local v649 = 1
            local v650 = LocalPlayer:FindFirstChild("DataFolder").Information:FindFirstChild(
                "Material"
            ).Value

            if v650 == nil or v650 == "" then
                v650 = "Default"
            end

            for key_56, val_37 in ipairs(v635) do
                if if val_37 ~= "Default" then not (typeof(val_37) ~= "EnumItem") and not (val_37.Name ~= v650) else v650 == "Default" or not (typeof(
                    val_37
                ) ~= "EnumItem") and not (val_37.Name ~= v650) then
                    v649 = key_56
                    break
                end
            end

            local function v655(arg94) -- line: 4063
                -- upvalues:
                --  [1] v635 (ref)
                --  [2] v649 (ref)
                --  [3] MainRemoteEvent (ref)
                --  [4] v648 (ref)

                v649 = if not (arg94 < 1) then if not (arg94 > #v635) then arg94 else 1 else #v635
                local v651 = v635[v649]

                if v651 then
                    local v652 = typeof(v651) == "EnumItem" and v651.Name or "Default"
                    MainRemoteEvent:FireServer("Material", if v652 ~= "Default" then v652 else "")
                    v648(v652)
                end
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Material.Foward.MouseButton1Click:Connect(
                function() -- line: 4080
                    -- upvalues:
                    --  [1] v655 (copy)
                    --  [2] v649 (ref)

                    v655(v649 + 1)
                end
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Material.Back.MouseButton1Click:Connect(
                function() -- line: 4084
                    -- upvalues:
                    --  [1] v655 (copy)
                    --  [2] v649 (ref)

                    v655(v649 - 1)
                end
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Material.Reset.MouseButton1Click:Connect(
                function() -- line: 4088
                    -- upvalues:
                    --  [1] v635 (ref)
                    --  [2] v649 (ref)
                    --  [3] MainRemoteEvent (ref)
                    --  [4] v648 (ref)

                    local v656 = 1
                    v649 = if not (v656 < 1) then if not (v656 > #v635) then v656 else 1 else #v635
                    local v657 = v635[v649]

                    if v657 then
                        local v658 = typeof(v657) == "EnumItem" and v657.Name or "Default"
                        MainRemoteEvent:FireServer(
                            "Material",
                            if v658 ~= "Default" then v658 else ""
                        )
                        v648(v658)
                    end
                end
            )
            v648(v650)
        end)
        local ColorCorrectionEffect = game:GetService("Lighting"):FindFirstChildOfClass(
            "ColorCorrectionEffect"
        )
        local v661 = LocalPlayer:FindFirstChild("DataFolder").Information:FindFirstChild(
            "ColorCorrection"
        ).Value

        if v661 == nil or v661 == "" then
            v661 = 0
        end

        local v662 = tonumber(v661) or 0
        v661 = math.clamp(v662, -1, 1)
        ColorCorrectionEffect.Saturation = v661

        local _ = function(arg95) --[[ _SetColorCorrection ]] -- line: 4107
            -- upvalues:
            --  [1] v661 (ref)
            --  [2] ColorCorrectionEffect (copy)
            --  [3] MainRemoteEvent (copy)

            v661 = math.clamp(arg95, -1, 1)
            ColorCorrectionEffect.Saturation = v661
            MainRemoteEvent:FireServer("ChangeSettings", "ColorCorrection", v661)
        end

        v662 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.Plus.MouseButton1Click
        v662:Connect(function() -- line: 4113
            -- upvalues:
            --  [1] v661 (ref)
            --  [2] ColorCorrectionEffect (copy)
            --  [3] MainRemoteEvent (copy)

            v661 = math.clamp(v661 + 1, -1, 1)
            ColorCorrectionEffect.Saturation = v661
            MainRemoteEvent:FireServer("ChangeSettings", "ColorCorrection", v661)
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.Minus.MouseButton1Click:Connect(
            function() -- line: 4117
                -- upvalues:
                --  [1] v661 (ref)
                --  [2] ColorCorrectionEffect (copy)
                --  [3] MainRemoteEvent (copy)

                v661 = math.clamp(v661 - 1, -1, 1)
                ColorCorrectionEffect.Saturation = v661
                MainRemoteEvent:FireServer("ChangeSettings", "ColorCorrection", v661)
            end
        )
        local v663 = v661
        v661 = math.clamp(v663, -1, 1)
        ColorCorrectionEffect.Saturation = v661
        MainRemoteEvent:FireServer("ChangeSettings", "ColorCorrection", v661)
        MainScreenGui.Promotion.Close.Activated:Connect(function() -- line: 4123
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.Promotion.Visible = false
        end)

        if LocalPlayer.DataFolder.Information.Headless.Value == true then
            local Crew_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch
            Crew_2.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_3 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch
            Crew_3.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.Hitmarkers.Value == true then
            local Crew_4 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitmarkers.SwitchFrame.Switch
            Crew_4.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_5 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitmarkers.SwitchFrame.Switch
            Crew_5.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.JumpCooldown.Value == true then
            local Crew_6 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.JumpCooldown.SwitchFrame.Switch
            Crew_6.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_7 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.JumpCooldown.SwitchFrame.Switch
            Crew_7.Position = UDim2.new(0.5, 0, 0, 0)
            v257 = false
        end

        if LocalPlayer.DataFolder.Information.FoodOnStomp.Value == true then
            local Crew_8 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FoodOnStomp.SwitchFrame.Switch
            Crew_8.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_9 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FoodOnStomp.SwitchFrame.Switch
            Crew_9.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.DamageNumbers.Value == true then
            local Crew_10 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DamageNumbers.SwitchFrame.Switch
            Crew_10.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_11 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DamageNumbers.SwitchFrame.Switch
            Crew_11.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.TopBar.Value == false then
            local Crew_12 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.TopBar.SwitchFrame.Switch
            Crew_12.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_13 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.TopBar.SwitchFrame.Switch
            Crew_13.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.ViewProfiles.Value == true then
            local Crew_14 = MainScreenGui.Crew.Settings.Frame.Profile.List.ViewProfiles.SwitchFrame.Switch
            Crew_14.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_15 = MainScreenGui.Crew.Settings.Frame.Profile.List.ViewProfiles.SwitchFrame.Switch
            Crew_15.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.HideTags.Value == true then
            local Crew_16 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableTags.SwitchFrame.Switch
            Crew_16.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_17 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableTags.SwitchFrame.Switch
            Crew_17.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.DisableSeats.Value == true then
            local Crew_18 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch
            Crew_18.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_19 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch
            Crew_19.Position = UDim2.new(0.5, 0, 0, 0)
            LocalPlayer.Character:WaitForChild("Humanoid"):SetStateEnabled(
                Enum.HumanoidStateType.Seated,
                false
            )
        end

        if LocalPlayer.DataFolder.Information.Korblox.Value == true then
            local Crew_20 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch
            Crew_20.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_21 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch
            Crew_21.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.KnifeHit.Value == true then
            local Crew_22 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.KnifeHit.SwitchFrame.Switch
            Crew_22.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_23 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.KnifeHit.SwitchFrame.Switch
            Crew_23.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.ChatColors.Value == true then
            local Crew_24 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ChatColors.SwitchFrame.Switch
            Crew_24.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_25 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ChatColors.SwitchFrame.Switch
            Crew_25.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if LocalPlayer.DataFolder.Information.Sounds.Value == true then
            local Crew_26 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.SilentSFX.SwitchFrame.Switch
            Crew_26.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_27 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.SilentSFX.SwitchFrame.Switch
            Crew_27.Position = UDim2.new(0.5, 0, 0, 0)
            _G.SILENCED_SHOTS = true
        end

        if LocalPlayer.DataFolder.Information.Snow.Value == true then
            local Crew_28 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Snow.SwitchFrame.Switch
            Crew_28.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_29 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Snow.SwitchFrame.Switch
            Crew_29.Position = UDim2.new(0.5, 0, 0, 0)
            local SnowBlock_2 = _G.SnowBlock

            if _G.Snowing and SnowBlock_2 then
                SnowBlock_2.Parent = workspace.Ignored
            end
        end

        if LocalPlayer.DataFolder.Information.AutoSprint.Value == true then
            local Crew_30 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.Switch
            Crew_30.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_31 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.Switch
            Crew_31.Position = UDim2.new(0.5, 0, 0, 0)
            v310 = true
        end

        if LocalPlayer.DataFolder.Information.AutoReload.Value == true then
            local Crew_32 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch
            Crew_32.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_33 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch
            Crew_33.Position = UDim2.new(0.5, 0, 0, 0)
        end

        if _G.CameraFOV and tonumber(_G.CameraFOV) then
            CurrentCamera.FieldOfView = _G.CameraFOV
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FOV.TextButton.Activated:connect(function() -- line: 4264
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] CurrentCamera (copy)
            --  [3] MainRemoteEvent (copy)

            local Text_1 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FOV.IDBox.Text

            if Text_1 and tonumber(Text_1) then
                local clampedValue_1 = math.clamp(tonumber(Text_1), 70, 120)
                CurrentCamera.FieldOfView = clampedValue_1
                _G.CameraFOV = clampedValue_1
                MainRemoteEvent:FireServer("ChangeSettings", "FOV", clampedValue_1)
            end
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Char.TextButton.Activated:Connect(function() -- line: 4274
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainRemoteEvent (copy)

            local Text_2 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Char.IDBox.Text

            if Text_2 and Text_2 ~= "" then
                MainRemoteEvent:FireServer("Char", Text_2)
            end
        end)

        if LocalPlayer:FindFirstChild("DataFolder"):FindFirstChild("Information").FOV.Value ~= "" then
            local DataFolder_17 = LocalPlayer:FindFirstChild("DataFolder"):FindFirstChild(
                "Information"
            ).FOV.Value
            CurrentCamera.FieldOfView = DataFolder_17
            _G.CameraFOV = LocalPlayer:FindFirstChild("DataFolder"):FindFirstChild("Information").FOV.Value
            local Crew_36 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FOV.IDBox
            Crew_36.Text = LocalPlayer:FindFirstChild("DataFolder"):FindFirstChild("Information").FOV.Value
        end

        local v670 = false

        local function v678(b1: boolean) -- line: 4289
            -- upvalues:
            --  [1] v670 (ref)
            --  [2] LocalPlayer (copy)

            for _, child_20 in ipairs(game.Lighting:GetChildren()) do
                child_20:Destroy()
            end

            v670 = b1

            if b1 then
                for _, val_38 in ipairs(
                    game.ReplicatedStorage.DerHood.Lighting.Enhanced:GetChildren()
                ) do
                    val_38:Clone().Parent = game.Lighting
                end

                local v674 = game.ReplicatedStorage.DerHood.Skys:FindFirstChild(
                    LocalPlayer:FindFirstChild("DataFolder").Information.Sky.Value
                )

                if v674 then
                    v674:Clone().Parent = game.Lighting
                end

                game.Lighting.Ambient = Color3.new(0, 0, 0)
                game.Lighting.Brightness = 1.5
                game.Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
                game.Lighting.ColorShift_Top = Color3.fromRGB(255, 192, 146)
                game.Lighting.EnvironmentDiffuseScale = 0.477
                game.Lighting.EnvironmentSpecularScale = 0.217
                game.Lighting.GlobalShadows = true
                game.Lighting.OutdoorAmbient = Color3.fromRGB(140, 140, 140)
                game.Lighting.ExposureCompensation = 0.5

                return
            end

            workspace.GlobalWind = Vector3.new(0, 0, 0)
            game.Lighting.Ambient = Color3.new(0, 0, 0)
            game.Lighting.Brightness = 1
            game.Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
            game.Lighting.ColorShift_Top = Color3.new(0, 0, 0)
            game.Lighting.OutdoorAmbient = Color3.fromRGB(152, 152, 146)
            game.Lighting.ExposureCompensation = 0
            game.Lighting.EnvironmentDiffuseScale = 0
            game.Lighting.EnvironmentSpecularScale = 0
            game.Lighting.GlobalShadows = false
            local Value_9 = LocalPlayer:FindFirstChild("DataFolder").Information.Sky.Value
            local v676 = game.ReplicatedStorage.DerHood.Skys:FindFirstChild(Value_9)

            if v676 then
                v676:Clone().Parent = game.Lighting
            end

            if Value_9 == "Pink" or Value_9 == "Magenta" then
                game.Lighting.FogColor = Color3.fromRGB(255, 189, 248)
            else
                game.Lighting.FogColor = Color3.fromRGB(100, 87, 72)
            end

            if Value_9 == "Space" or Value_9 == "Galaxy" or Value_9 == "Optimized" then
                game.Lighting.GeographicLatitude = 124

                return
            end

            game.Lighting.GeographicLatitude = 53.293
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 4359
                -- upvalues:
                --  [1] v670 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)
                --  [4] v678 (copy)

                v670 = not v670
                MainRemoteEvent:FireServer("ChangeSettings", "EnhancedLighting", v670)

                if v670 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )
                else
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                end

                v678(v670)
            end
        )

        if LocalPlayer.DataFolder.Information.EnhancedLighting.Value == true then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
            v670 = true
            v678(true)
        end

        local function v682() -- line: 4383
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] t_60 (copy)
            --  [3] MainScreenGui (copy)
            --  [4] v648 (copy)

            local SnowProps = workspace:FindFirstChild("SnowProps")
            local Halloween2026 = workspace:FindFirstChild("Halloween_2026")

            if SnowProps then
                SnowProps:Destroy()
            end

            if Halloween2026 then
                Halloween2026:Destroy()
            end

            local SnowBlock = _G.SnowBlock

            if _G.Snowing and SnowBlock then
                SnowBlock.Parent = nil
            end

            local Shop = workspace.Ignored.Shop
            local v679 = workspace.Players

            for _, descendant_1 in ipairs(workspace:GetDescendants()) do
                if descendant_1:IsA("Model") and string.find(
                    string.lower(descendant_1.Name),
                    "tree"
                ) then
                    local Blossom = descendant_1:FindFirstChild("Blossom")

                    if Blossom then
                        Blossom:Destroy()
                    end
                end

                if
                    descendant_1:IsA("BasePart")
                    and not descendant_1:IsDescendantOf(Shop)
                    and not descendant_1:IsDescendantOf(v679)
                then
                    local Color = descendant_1.Color
                    local Color_1 = descendant_1.Color

                    if
                        Color == Color3.fromRGB(255, 170, 255)
                        or Color_1 == Color3.fromRGB(255, 255, 255)
                        or descendant_1.Color == Color3.fromRGB(218, 133, 65)
                    then
                        if string.find(string.lower(descendant_1.Parent.Name), "tree") then
                            descendant_1.Color = Color3.fromRGB(75, 151, 75)
                        else
                            descendant_1.Color = Color3.fromRGB(138, 171, 133)
                        end
                    end

                    if descendant_1.Material == Enum.Material.Sand then
                        descendant_1.Material = Enum.Material.Grass
                    end
                end
            end

            local v681 = LocalPlayer:FindFirstChild("DataFolder")

            if v681 then
                v681 = LocalPlayer.DataFolder:FindFirstChild("Information")
            end

            v679 = v681

            if v679 then
                v679 = v681:FindFirstChild("Material")
            end

            v681 = v679 and v679.Value or ""

            if v681 == "" or v681 == "Default" then
                for key_60, val_39 in pairs(t_60) do
                    if key_60 and key_60.Parent then
                        key_60.Material = val_39
                    end
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Material.SkyLabel.Text = "Default"

                return
            end

            v648(v681)
        end

        local function v772(s4: string) -- line: 4448
            -- upvalues:
            --  [1] v682 (copy)
            --  [2] ReplicatedStorage (copy)
            --  [3] RunService (copy)
            --  [4] Players (copy)
            --  [5] LocalPlayer (copy)
            --  [6] t_60 (copy)
            --  [7] MainScreenGui (copy)
            --  [8] v648 (copy)

            v682()
            local v689

            if s4 == "Sakura" then
                local Sakura = ReplicatedStorage.DerHood.Extra.map_Assets.Sakura

                if Sakura then
                    local Blossom_1 = Sakura.Blossom
                    local v684

                    for _, val_40 in ipairs(workspace:GetDescendants()) do
                        local string_lower_2 = string.lower
                        local string_find_2 = string.find
                        string_lower_2 = string_lower_2(val_40.Name)

                        if val_40:IsA("Model") and string_find_2(string_lower_2, "tree") then
                            v684 = nil
                            local v685 = ipairs

                            for _, val_41 in v685(val_40:GetDescendants()) do
                                local v687 = val_41:IsA("BasePart")
                                local Color_3 = val_41.Color
                                local FromRGB_1 = Color3.fromRGB
                                v689 = 151
                                FromRGB_1 = FromRGB_1(75, v689, 75)

                                if v687 and Color_3 == FromRGB_1 then
                                    v684 = val_41
                                    break
                                end
                            end

                            if v684 and Blossom_1 and not val_40:FindFirstChild("Blossom") then
                                local v691 = Blossom_1:Clone()
                                v691.CFrame = v684.CFrame
                                v691.Parent = val_40
                            end
                        end

                        v684 = workspace.Ignored.Shop
                        local Players_7 = workspace.Players
                        local v696 = 138
                        local v697 = 171
                        local v698 = 133
                        local Color_4 = val_40.Color
                        local v699 = 75
                        local v700 = 151
                        local v701 = 75
                        local Color_5 = val_40.Color

                        if
                            val_40:IsA("BasePart")
                            and not val_40:IsDescendantOf(v684)
                            and not val_40:IsDescendantOf(Players_7)
                            and (if val_40.Material == Enum.Material.Grass then Color_4 == Color3.fromRGB(
                                v696,
                                v697,
                                v698
                            ) or not (Color_5 ~= Color3.fromRGB(v699, v700, v701)) else Enum.Material.SmoothPlastic and (Color_4 == Color3.fromRGB(
                                v696,
                                v697,
                                v698
                            ) or not (Color_5 ~= Color3.fromRGB(v699, v700, v701))))
                        then
                            val_40.Color = Color3.fromRGB(255, 170, 255)
                        end
                    end
                end
            elseif s4 == "Default" then
                v682()
            elseif s4 == "Halloween" then
                local Halloween = ReplicatedStorage.DerHood.Extra.map_Assets.Halloween

                if Halloween then
                    local Halloween2026_1 = Halloween:FindFirstChild("Halloween_2026")

                    if Halloween2026_1 then
                        local v704 = Halloween2026_1:Clone()
                        v704.Parent = workspace
                        local ZombieCasket = v704.Props:FindFirstChild("ZombieCasket")
                        local Ghostrig = Halloween:FindFirstChild("ghostrig")

                        if ZombieCasket and Ghostrig then
                            local Ooze = ZombieCasket:FindFirstChild("Ooze")
                            local v705 = "BasePart"

                            if Ooze and Ooze:IsA(v705) then
                                v705 = 1
                                local math_random_4
                                local v711, v712, v713, v715, v717

                                for index_12 = v705, 4 do
                                    local v706 = Ghostrig:Clone()
                                    v706.Name = "HalloweenGhost"
                                    v706.Parent = v704
                                    local v708 = v706:FindFirstChild("HumanoidRootPart") or v706.PrimaryPart

                                    if v708 then
                                        v706.PrimaryPart = v708
                                        local v709 = ipairs

                                        for _, val_42 in v709(v706:GetDescendants()) do
                                            v689 = val_42:IsA("BasePart")

                                            if v689 then
                                                val_42.Anchored = true
                                                val_42.CanCollide = false
                                                val_42.CanTouch = false
                                                val_42.CanQuery = false
                                                val_42.Material = Enum.Material.Neon
                                                v689 = Color3.fromRGB(180, 255, 190)
                                                val_42.Color = v689
                                                val_42.Transparency = 1
                                            else
                                                v689 = val_42:IsA("Decal")

                                                if v689 then
                                                    val_42.Transparency = 1
                                                end
                                            end
                                        end

                                        v711 = math.random() * 10
                                        v712 = 0
                                        v713 = 0
                                        math_random_4 = math.random(5, 10)
                                        v715 = false
                                        local v689 = {}
                                        local v716 = ipairs

                                        for _, val_43 in v716(v706:GetDescendants()) do
                                            if val_43:IsA("BasePart") then
                                                v689[val_43] = 0.35
                                            elseif val_43:IsA("Decal") then
                                                v689[val_43] = 0.25
                                            end
                                        end

                                        v717 = nil
                                        v717 = RunService.Heartbeat:Connect(function(
                                            deltaTime: number
                                        ) -- line: 4563
                                            -- upvalues:
                                            --  [1] v706 (copy)
                                            --  [2] ZombieCasket (copy)
                                            --  [3] Ooze (copy)
                                            --  [4] v704 (copy)
                                            --  [5] v717 (ref)
                                            --  [6] v711 (ref)
                                            --  [7] v712 (ref)
                                            --  [8] index_12 (copy)
                                            --  [9] v715 (ref)
                                            --  [10] v713 (ref)
                                            --  [11] math_random_4 (ref)
                                            --  [12] v689 (copy)

                                            if not v706.Parent or not ZombieCasket.Parent or not Ooze.Parent or not v704.Parent then
                                                v717:Disconnect()
                                                v706:Destroy()

                                                return
                                            end

                                            v711 += deltaTime
                                            v712 += deltaTime
                                            local v718 = (math.sin(v711 * 0.65) + 1) / 2
                                            local v719 = (index_12 - 1) / 4 * 3.141592653589793 * 2
                                            local v720 = v718 * 7 + -1
                                            local Position_38 = Ooze.Position
                                            local v721 = math.sin(v711 * 0.8) * 0.35
                                            local v722 = math.sin(v711 * 0.4) * 0.20943951023931956
                                            local v723 = math.cos(v719) * 3
                                            local v725 = v706
                                            local v726 = CFrame.new(
                                                Position_38 + Vector3.new(
                                                    v723 + v721,
                                                    v720,
                                                    math.sin(v719) * 3
                                                )
                                            ) * CFrame.Angles(0, -v719 + v722, 0)
                                            v725:PivotTo(v726)

                                            if not v715 then
                                                v713 += deltaTime

                                                if v713 >= math_random_4 then
                                                    v715 = true
                                                    v713 = 0
                                                    math_random_4 = 0
                                                end
                                            elseif v718 < 0.12 then
                                                v715 = false
                                                v713 = 0
                                                math_random_4 = math.random(5, 10)
                                            end

                                            local clampedValue_2 = math.clamp(
                                                (v718 - 0.05) / 0.3,
                                                0,
                                                1
                                            )

                                            for key_65, val_44 in pairs(v689) do
                                                if key_65.Parent then
                                                    if v715 then
                                                        key_65.Transparency = 1 - (1 - val_44) * clampedValue_2
                                                    else
                                                        key_65.Transparency = 1
                                                    end
                                                end
                                            end

                                            if v715 and v712 >= 0.12 then
                                                v712 = 0
                                                local v727 = v706:Clone()
                                                v727.Name = "HalloweenGhostAfterimage"
                                                v727.Parent = v704
                                                v727:PivotTo(v706:GetPivot())
                                                local v728 = ipairs
                                                v706:GetPivot()

                                                for _, val_45 in v728(v727:GetDescendants()) do
                                                    if val_45:IsA("BasePart") then
                                                        val_45.Anchored = true
                                                        val_45.CanCollide = false
                                                        val_45.CanTouch = false
                                                        val_45.CanQuery = false
                                                        val_45.Material = Enum.Material.Neon
                                                        val_45.Color = Color3.fromRGB(100, 255, 150)
                                                        val_45.Transparency = math.max(
                                                            val_45.Transparency,
                                                            0.6
                                                        )
                                                        local TweenService_17 = game:GetService(
                                                            "TweenService"
                                                        )
                                                        local tweenInfo_19 = TweenInfo.new(
                                                            1.2,
                                                            Enum.EasingStyle.Sine,
                                                            Enum.EasingDirection.Out
                                                        )
                                                        local t_62 = {
                                                            Transparency = 1,
                                                            Position = nil
                                                        }
                                                        local Position_39 = val_45.Position
                                                        local v729 = math.random(-10, 10) / 20
                                                        t_62.Position = Position_39 + Vector3.new(
                                                            v729,
                                                            math.random(2, 10) / 10,
                                                            math.random(-10, 10) / 20
                                                        )
                                                        TweenService_17:Create(
                                                            val_45,
                                                            tweenInfo_19,
                                                            t_62
                                                        ):Play()
                                                    elseif val_45:IsA("Decal") then
                                                        game:GetService("TweenService"):Create(
                                                            val_45,
                                                            TweenInfo.new(
                                                                1.2,
                                                                Enum.EasingStyle.Sine,
                                                                Enum.EasingDirection.Out
                                                            ),
                                                            { Transparency = 1 }
                                                        ):Play()
                                                    end
                                                end

                                                task.delay(1.3, function() -- line: 4653
                                                    -- upvalues:
                                                    --  [1] v727 (copy)

                                                    if v727.Parent then
                                                        v727:Destroy()
                                                    end
                                                end)
                                            end
                                        end)
                                    else
                                        v706:Destroy()
                                    end
                                end
                            end
                        end

                        local t_63 = {}

                        for _, val_46 in ipairs(v704:GetDescendants()) do
                            if val_46:IsA("Model") and val_46.Name == "ghost2look" then
                                local t_64 = {
                                    Model = val_46,
                                    Pivot = val_46:GetPivot(),
                                    Yaw = 0,
                                    Pitch = 0
                                }
                                table.insert(t_63, t_64)
                            end
                        end

                        if _G.Halloween_lol then
                            _G.Halloween_lol:Disconnect()
                            _G.Halloween_lol = nil
                        end

                        local function v744(arg97) -- line: 4689
                            -- upvalues:
                            --  [1] t_63 (copy)
                            --  [2] Players (ref)

                            for _, val_47 in ipairs(t_63) do
                                local Model = val_47.Model

                                if Model.Parent then
                                    local Pivot = val_47.Pivot
                                    local Position_40 = Pivot.Position
                                    local v734 = 0
                                    local v735 = 0
                                    local v736 = 70

                                    for _, val_48 in ipairs(Players:GetPlayers()) do
                                        local Character_7 = val_48.Character
                                        local v738 = Character_7

                                        if v738 then
                                            v738 = Character_7:FindFirstChild("HumanoidRootPart")
                                        end

                                        local v739 = Character_7

                                        if v739 then
                                            v739 = Character_7:FindFirstChildOfClass("Humanoid")
                                        end

                                        if v738 and v739 and v739.Health > 0 then
                                            local v740 = v738.Position - Position_40
                                            local Magnitude = v740.Magnitude

                                            if v736 > Magnitude then
                                                local vec3 = Vector3.new(v740.X, 0, v740.Z)

                                                if vec3.Magnitude > 0.01 then
                                                    v736 = Magnitude
                                                    local LookVector_1 = Pivot.LookVector
                                                    local vec3_1 = Vector3.new(
                                                        LookVector_1.X,
                                                        0,
                                                        LookVector_1.Z
                                                    )

                                                    if vec3_1.Magnitude > 0.01 then
                                                        vec3_1 = vec3_1.Unit
                                                        vec3 = vec3.Unit
                                                        local Y_3 = vec3_1:Cross(vec3).Y
                                                        v734 = math.atan2(Y_3, (vec3_1:Dot(vec3)))
                                                        v735 = math.clamp(
                                                            math.atan2(
                                                                math.max(v740.Y, 0),
                                                                vec3.Magnitude * Magnitude
                                                            ),
                                                            0,
                                                            0.4363323129985824
                                                        )
                                                    end
                                                end
                                            end
                                        end
                                    end

                                    v736 = 1 - math.exp(-5 * arg97)
                                    local sine = math.sin(v734 - val_47.Yaw)
                                    val_47.Yaw += math.atan2(sine, (math.cos(v734 - val_47.Yaw))) * v736
                                    val_47.Pitch += (v735 - val_47.Pitch) * v736
                                    Model:PivotTo(
                                        CFrame.new(Position_40) * CFrame.Angles(0, val_47.Yaw, 0) * Pivot.Rotation * CFrame.Angles(
                                            val_47.Pitch,
                                            0,
                                            0
                                        )
                                    )
                                end
                            end
                        end

                        _G.Halloween_lol = RunService.Heartbeat:Connect(v744)
                        local Shop_1 = workspace.Ignored.Shop
                        local Players_5 = workspace.Players

                        for _, val_49 in ipairs(workspace:GetDescendants()) do
                            local v749 = val_49:IsA("BasePart")
                            local isDescendant = val_49:IsDescendantOf(Shop_1)
                            local isDescendant_1 = val_49:IsDescendantOf(Players_5)
                            local Material_1 = val_49.Material
                            local Material_Grass_1 = Enum.Material.Grass
                            local Material_2 = val_49.Material
                            local Material_SmoothPlastic = Enum.Material.SmoothPlastic
                            local Color_6 = val_49.Color
                            local FromRGB_2 = Color3.fromRGB(138, 171, 133)
                            local Color_7 = val_49.Color
                            local FromRGB_3 = Color3.fromRGB(75, 151, 75)

                            if
                                v749
                                and not isDescendant
                                and not isDescendant_1
                                and (if Material_1 == Material_Grass_1 then Color_6 == FromRGB_2 or not (Color_7 ~= FromRGB_3) else not (Material_2 ~= Material_SmoothPlastic) and (Color_6 == FromRGB_2 or not (Color_7 ~= FromRGB_3)))
                            then
                                local FromRGB_4 = Color3.fromRGB(218, 133, 65)
                                val_49.Color = FromRGB_4
                            end
                        end
                    end
                end
            elseif s4 == "Christmas" then
                local Christmas = ReplicatedStorage.DerHood.Extra.map_Assets.Christmas

                if Christmas then
                    Christmas.SnowProps:Clone().Parent = workspace
                    _G.Snowing = true
                    local Shop_2 = workspace.Ignored.Shop
                    local Players_6 = workspace.Players

                    for _, val_50 in ipairs(workspace:GetDescendants()) do
                        local v764 = val_50:IsA("BasePart")
                        local isDescendant_2 = val_50:IsDescendantOf(Shop_2)
                        local isDescendant_3 = val_50:IsDescendantOf(Players_6)
                        local Color_8 = val_50.Color
                        local Color_9 = val_50.Color

                        if
                            v764
                            and not isDescendant_2
                            and not isDescendant_3
                            and (Color_8 == Color3.fromRGB(75, 151, 75) or Color_9 == Color3.fromRGB(
                                138,
                                171,
                                133
                            ))
                        then
                            local FromRGB_5 = Color3.fromRGB(255, 255, 255)
                            val_50.Color = FromRGB_5

                            if val_50.Material == Enum.Material.Grass then
                                val_50.Material = Enum.Material.Sand
                            end
                        end
                    end
                end
            end

            local v770 = LocalPlayer:FindFirstChild("DataFolder")

            if v770 then
                v770 = LocalPlayer.DataFolder:FindFirstChild("Information")
            end

            local v771 = v770

            if v771 then
                v771 = v770:FindFirstChild("Material")
            end

            v770 = v771 and v771.Value or ""

            if v770 == "" or v770 == "Default" then
                for key_72, val_51 in pairs(t_60) do
                    if key_72 and key_72.Parent then
                        key_72.Material = val_51
                    end
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Material.SkyLabel.Text = "Default"

                return
            end

            v648(v770)
        end

        local v773 = false

        local function v774(b2: boolean) -- line: 4823
            -- upvalues:
            --  [1] v773 (ref)
            --  [2] MainScreenGui (copy)

            v773 = b2
            MainScreenGui.Crew.Maps.Visible = b2
            local t_65 = {}

            if b2 then
                t_65.Rotation = 0
            else
                t_65.Rotation = 180
            end

            game:GetService("TweenService"):Create(
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Maps.TextButton.Arrow,
                TweenInfo.new(0.5),
                t_65
            ):Play()
        end

        local _ = function(s5: string) -- line: 4841
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v774 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v772 (copy)

            if LocalPlayer.DataFolder.Information.Map.Value == s5 then
                v774(false)

                return
            end

            MainRemoteEvent:FireServer("ChangeSettings", "Map", s5)
            v772(s5)
            v774(false)
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Maps.TextButton.Arrow.Activated:Connect(
            function() -- line: 4857
                -- upvalues:
                --  [1] v774 (copy)
                --  [2] v773 (ref)

                v774(not v773)
            end
        )
        MainScreenGui.Crew.Maps.Close.Activated:Connect(function() -- line: 4861
            -- upvalues:
            --  [1] v774 (copy)

            v774(false)
        end)
        MainScreenGui.Crew.Maps.Sakura.Activated:Connect(function() -- line: 4865
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v774 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v772 (copy)
            --  [5] MainScreenGui (copy)

            if LocalPlayer.DataFolder.Information.Map.Value == "Sakura" then
                v774(false)
            else
                MainRemoteEvent:FireServer("ChangeSettings", "Map", "Sakura")
                v772("Sakura")
                v774(false)
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Maps.TextButton.Text = "Sakura"
        end)
        MainScreenGui.Crew.Maps.Halloween.Activated:Connect(function() -- line: 4871
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v774 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v772 (copy)
            --  [5] MainScreenGui (copy)

            if LocalPlayer.DataFolder.Information.Map.Value == "Halloween" then
                v774(false)
            else
                MainRemoteEvent:FireServer("ChangeSettings", "Map", "Halloween")
                v772("Halloween")
                v774(false)
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Maps.TextButton.Text = "Halloween"
        end)
        MainScreenGui.Crew.Maps.Default.Activated:Connect(function() -- line: 4876
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v774 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v682 (copy)
            --  [5] t_60 (copy)
            --  [6] MainScreenGui (copy)
            --  [7] v648 (copy)

            if LocalPlayer.DataFolder.Information.Map.Value == "Default" then
                v774(false)
            else
                MainRemoteEvent:FireServer("ChangeSettings", "Map", "Default")
                v682()
                v682()
                local v776 = LocalPlayer:FindFirstChild("DataFolder")

                if v776 then
                    v776 = LocalPlayer.DataFolder:FindFirstChild("Information")
                end

                local v777 = v776

                if v777 then
                    v777 = v776:FindFirstChild("Material")
                end

                v776 = v777 and v777.Value or ""

                if v776 == "" or v776 == "Default" then
                    for key_73, val_52 in pairs(t_60) do
                        if key_73 and key_73.Parent then
                            key_73.Material = val_52
                        end
                    end

                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Material.SkyLabel.Text = "Default"
                else
                    v648(v776)
                end

                v774(false)
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Maps.TextButton.Text = "Default"
        end)
        MainScreenGui.Crew.Maps.Christmas.Activated:Connect(function() -- line: 4881
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] v774 (copy)
            --  [3] MainRemoteEvent (copy)
            --  [4] v772 (copy)
            --  [5] MainScreenGui (copy)

            if LocalPlayer.DataFolder.Information.Map.Value == "Christmas" then
                v774(false)
            else
                MainRemoteEvent:FireServer("ChangeSettings", "Map", "Christmas")
                v772("Christmas")
                v774(false)
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Maps.TextButton.Text = "Christmas"
        end)
        local Value_10 = LocalPlayer.DataFolder.Information.Map.Value
        v772(Value_10)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Maps.TextButton.Text = Value_10
        local v778 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 4895
                -- upvalues:
                --  [1] v310 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v310 = not v310
                MainRemoteEvent:FireServer("ChangeSettings", "AutoSprint", v310)

                if v310 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v779 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 4910
                -- upvalues:
                --  [1] v779 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v779 = not v779
                MainRemoteEvent:FireServer("ChangeSettings", "AutoReload", v779)

                if v779 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v780 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shadows.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 4927
                -- upvalues:
                --  [1] v780 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v780 = not v780
                MainRemoteEvent:FireServer("ChangeSettings", "Shadows", v780)

                if v780 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shadows.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shadows.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )
                else
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shadows.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shadows.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                end

                game:GetService("Lighting").GlobalShadows = v780
            end
        )

        if LocalPlayer.DataFolder.Information.Shadows.Value == true then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shadows.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shadows.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
            game:GetService("Lighting").GlobalShadows = true
        end

        local v781 = false

        local _ = function(u11: userdata) --[[ HasSpawnGifted ]] -- line: 4959
            local Success_3, Result_4 = pcall(function() -- line: 4960
                -- upvalues:
                --  [1] u11 (copy)

                return game:GetService("HttpService"):JSONDecode(
                    u11:WaitForChild("DataFolder"):WaitForChild("GiftShop").Value
                )
            end)

            if Success_3 and Result_4 then
                return Result_4.SpawnLocation60
            end

            return false
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.SpawnLocation.TextButton.Activated:Connect(
            function() -- line: 4973
                -- upvalues:
                --  [1] v781 (ref)
                --  [2] LocalPlayer (copy)
                --  [3] MainRemoteEvent (copy)

                if v781 then
                    _G.Notification("You've used this too fast, try again later")

                    return
                end

                local v782 = LocalPlayer
                local v783, Result_5 = pcall(function() -- line: 4960
                    -- upvalues:
                    --  [1] v782 (copy)

                    return game:GetService("HttpService"):JSONDecode(
                        v782:WaitForChild("DataFolder"):WaitForChild("GiftShop").Value
                    )
                end)

                if not (if v783 and Result_5 then Result_5.SpawnLocation60 else false) then
                    _G.Notification("You must own set spawn from the shop first.")

                    return
                end

                v781 = true
                local Position_41 = LocalPlayer.Character.PrimaryPart.Position
                local v785 = nil
                v783 = math.huge

                for _, val_53 in pairs(workspace.Ignored.Spawn:GetChildren()) do
                    if val_53:IsA("SpawnLocation") then
                        local Magnitude_1 = (val_53.Position - Position_41).Magnitude

                        if v783 > Magnitude_1 then
                            v783 = Magnitude_1
                            v785 = val_53
                        end
                    end
                end

                if v785 then
                    MainRemoteEvent:FireServer("ChangeSettings", "SpawnLocation", v785.Name)
                    _G.Notification("Successfully set spawn")
                end

                task.delay(4, function() -- line: 5007
                    -- upvalues:
                    --  [1] v781 (ref)

                    v781 = false
                end)
            end
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.SpawnLocation.Hello.Activated:Connect(function() -- line: 5012
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "SpawnLocation", "")
        end)
        local v787 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowName.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5019
                -- upvalues:
                --  [1] v787 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] LocalPlayer (copy)
                --  [4] MainScreenGui (copy)

                v787 = not v787
                MainRemoteEvent:FireServer("ChangeSettings", "ShowName", v787)
                local v789 = workspace.Terrain:FindFirstChild(LocalPlayer.Name .. "__Tag")

                if v787 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowName.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowName.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    if v789 then
                        v789.PlayerToHideFrom = nil

                        return
                    end
                else
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowName.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ShowName.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )

                    if v789 then
                        v789.PlayerToHideFrom = LocalPlayer
                    end
                end
            end
        )
        local v790 = true
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableTags.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5044
                -- upvalues:
                --  [1] v790 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v790 = not v790
                MainRemoteEvent:FireServer("ChangeSettings", "HideTags", v790)

                if v790 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableTags.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableTags.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableTags.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableTags.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v791 = false
        MainScreenGui.Crew.Settings.Frame.Profile.List.ViewProfiles.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5060
                -- upvalues:
                --  [1] v791 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v791 = not v791
                MainRemoteEvent:FireServer("ChangeSettings", "ViewProfiles", v791)

                if v791 then
                    MainScreenGui.Crew.Settings.Frame.Profile.List.ViewProfiles.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.Profile.List.ViewProfiles.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.Profile.List.ViewProfiles.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.Profile.List.ViewProfiles.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5077
                -- upvalues:
                --  [1] v778 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v778 = not v778
                MainRemoteEvent:FireServer("ChangeSettings", "Headless", v778)

                if v778 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v792 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DamageNumbers.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5092
                -- upvalues:
                --  [1] v792 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v792 = not v792
                MainRemoteEvent:FireServer("ChangeSettings", "DamageNumbers", v792)

                if v792 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DamageNumbers.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DamageNumbers.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DamageNumbers.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DamageNumbers.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v793 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.TopBar.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5107
                -- upvalues:
                --  [1] v793 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v793 = not v793
                MainRemoteEvent:FireServer("ChangeSettings", "TopBar", v793)

                if v793 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.TopBar.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.TopBar.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.TopBar.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.TopBar.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v794 = true
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitmarkers.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5123
                -- upvalues:
                --  [1] v794 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v794 = not v794
                MainRemoteEvent:FireServer("ChangeSettings", "Hitmarkers", v794)

                if v794 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitmarkers.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitmarkers.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitmarkers.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Hitmarkers.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v795 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.JumpCooldown.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5140
                -- upvalues:
                --  [1] v795 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)
                --  [4] v257 (ref)

                v795 = not v795
                MainRemoteEvent:FireServer("ChangeSettings", "JumpCooldown", v795)

                if v795 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.JumpCooldown.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.JumpCooldown.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )
                    v257 = false

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.JumpCooldown.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.JumpCooldown.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
                v257 = true
            end
        )
        local v796 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FoodOnStomp.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5159
                -- upvalues:
                --  [1] LocalPlayer (copy)
                --  [2] v796 (ref)
                --  [3] MainRemoteEvent (copy)
                --  [4] MainScreenGui (copy)

                if LocalPlayer.DataFolder.Information.Wanted.Value < 100000 then
                    return
                end

                v796 = not v796
                MainRemoteEvent:FireServer("ChangeSettings", "FoodOnStomp", v796)

                if v796 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FoodOnStomp.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FoodOnStomp.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FoodOnStomp.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.FoodOnStomp.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )

        local function SetCursed(arg98) -- line: 5179
            for _, descendant_2 in ipairs(workspace:GetDescendants()) do
                if descendant_2:IsA("BasePart") then
                    local v798 = if not arg98 then 0 else 0.2
                    descendant_2.Reflectance = v798
                end
            end
        end

        local v799 = false
        local v800 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5193
                -- upvalues:
                --  [1] v799 (ref)
                --  [2] v800 (ref)
                --  [3] MainScreenGui (copy)
                --  [4] SetCursed (copy)
                --  [5] MainRemoteEvent (copy)

                if v799 then
                    return
                end

                v799 = true
                v800 = not v800

                if v800 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )
                    SetCursed(true)
                else
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        1,
                        0,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                        1,
                        0,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                    SetCursed(false)
                end

                MainRemoteEvent:FireServer("ChangeSettings", "Shaders", v800)
                task.wait(0.2)
                v799 = false
            end
        )

        if LocalPlayer:FindFirstChild("DataFolder").Information.Shaders.Value == true then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
            SetCursed(true)
        end

        local v801 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5232
                -- upvalues:
                --  [1] v801 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v801 = not v801
                MainRemoteEvent:FireServer("ChangeSettings", "Korblox", v801)

                if v801 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v802 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.KnifeHit.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5248
                -- upvalues:
                --  [1] v802 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v802 = not v802
                MainRemoteEvent:FireServer("ChangeSettings", "Knife", v802)

                if v802 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.KnifeHit.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.KnifeHit.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.KnifeHit.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.KnifeHit.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v803 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ChatColors.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5263
                -- upvalues:
                --  [1] v803 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v803 = not v803
                MainRemoteEvent:FireServer("ChangeSettings", "ChatColors", v803)

                if v803 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ChatColors.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ChatColors.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ChatColors.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.ChatColors.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local v804 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Snow.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5280
                -- upvalues:
                --  [1] v804 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] MainScreenGui (copy)

                v804 = not v804
                MainRemoteEvent:FireServer("ChangeSettings", "Snow", v804)
                local SnowBlock_1 = _G.SnowBlock

                if _G.Snowing and SnowBlock_1 then
                    if v804 then
                        SnowBlock_1.Parent = workspace.Ignored
                    else
                        SnowBlock_1.Parent = nil
                    end
                end

                if v804 then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Snow.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Snow.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Snow.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Snow.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )
        local tween_2 = nil

        local function _SetTime(n5: number, s6: string) -- line: 5308
            -- upvalues:
            --  [1] tween_2 (ref)
            --  [2] Lighting (copy)
            --  [3] MainRemoteEvent (copy)

            if tween_2 then
                tween_2:Cancel()
            end

            tween_2 = game:GetService("TweenService"):Create(
                Lighting,
                TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
                { ClockTime = n5 }
            )
            tween_2:Play()
            MainRemoteEvent:FireServer("ChangeSettings", "Time", s6)
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Time.Day.Activated:Connect(function() -- line: 5323
            -- upvalues:
            --  [1] _SetTime (copy)

            _SetTime(14, "Day")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Time.Night.Activated:Connect(function() -- line: 5327
            -- upvalues:
            --  [1] _SetTime (copy)

            _SetTime(0, "Night")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Time.Sunset.Activated:Connect(function() -- line: 5331
            -- upvalues:
            --  [1] _SetTime (copy)

            _SetTime(19.2, "Sunset")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MuscleEditor.Skinny.Activated:Connect(function() -- line: 5335
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "MuscleInformation", -15000)
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MuscleEditor.Normal.Activated:Connect(function() -- line: 5340
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "MuscleInformation", 0)
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MuscleEditor.Big.Activated:Connect(function() -- line: 5345
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "MuscleInformation", 1500)
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroModes.FullZoom.Activated:Connect(function() -- line: 5350
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "MacroModes", "FullZoomIn")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroModes.PartialZoom.Activated:Connect(
            function() -- line: 5355
                -- upvalues:
                --  [1] MainRemoteEvent (copy)

                MainRemoteEvent:FireServer("ChangeSettings", "MacroModes", "PartialZoom")
            end
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroModes.FreeCamera.Activated:Connect(
            function() -- line: 5360
                -- upvalues:
                --  [1] MainRemoteEvent (copy)

                MainRemoteEvent:FireServer("ChangeSettings", "MacroModes", "FreeCamera")
            end
        )
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.GunSystem.Old.Activated:Connect(function() -- line: 5365
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "GunSystem", "Old")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.GunSystem.New.Activated:Connect(function() -- line: 5369
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "GunSystem", "New")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroMode.Old.Activated:Connect(function() -- line: 5373
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "MacroMode", "Der")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroMode.New.Activated:Connect(function() -- line: 5377
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "MacroMode", "Zee")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.GunSpread.New.Activated:Connect(function() -- line: 5382
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "GunSpread", "DH")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.GunSpread.Old.Activated:Connect(function() -- line: 5386
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "GunSpread", "DerHood")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MobileStyle.New.Activated:Connect(function() -- line: 5391
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "MobileStyle", "New")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MobileStyle.Old.Activated:Connect(function() -- line: 5395
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            MainRemoteEvent:FireServer("ChangeSettings", "MobileStyle", "Old")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.GuiStyle.Zee.Activated:Connect(function() -- line: 5400
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainRemoteEvent (copy)

            MainScreenGui.Bar.Visible = false
            MainScreenGui.Bar2.Visible = true
            MainScreenGui.Watermark.Visible = true
            MainScreenGui.Crew.BottomLeft.Frame.Task.Visible = false
            MainRemoteEvent:FireServer("ChangeSettings", "GuiStyle", "Zee")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.GuiStyle.Der.Activated:Connect(function() -- line: 5408
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] MainRemoteEvent (copy)

            MainScreenGui.Bar.Visible = true
            MainScreenGui.Bar2.Visible = false
            MainScreenGui.Watermark.Visible = false
            MainScreenGui.Crew.BottomLeft.Frame.Task.Visible = true
            MainRemoteEvent:FireServer("ChangeSettings", "GuiStyle", "Der")
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5416
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] MainRemoteEvent (copy)

                local TextButton_10 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton
                TextButton_10.Active = false
                local LocalPlayer_1 = game.Players.LocalPlayer
                local v807 = LocalPlayer_1:FindFirstChild("DataFolder")

                if not v807 then
                    warn(">> Datafolder not found for player.")
                    TextButton_10.Active = true

                    return
                end

                local v808 = v807:FindFirstChild("Information")

                if not v808 then
                    warn(">> Data information not found for player.")
                    TextButton_10.Active = true

                    return
                end

                v807 = v808:FindFirstChild("AntiFling")

                if not v807 then
                    v807 = Instance.new("BoolValue")
                    v807.Name = "AntiFling"
                    v807.Value = false
                    v807.Parent = v808
                end

                v807.Value = not v807.Value
                MainRemoteEvent:FireServer("ChangeSettings", "AntiFling")
                local v809

                if v807.Value then
                    v808 = LocalPlayer_1.Character or LocalPlayer_1.CharacterAdded:Wait()
                    v809 = v808:WaitForChild("Humanoid")
                    v809:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                    v809:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                    v809:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                    task.delay(0.01, function() -- line: 5453
                        -- upvalues:
                        --  [1] TextButton_10 (copy)
                        --  [2] MainScreenGui (ref)

                        TextButton_10.Active = true
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                            0,
                            1,
                            0
                        )
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                            0.5,
                            0,
                            0,
                            0
                        )
                    end)

                    return
                end

                v809 = LocalPlayer_1.Character or LocalPlayer_1.CharacterAdded:Wait()
                local Humanoid_3 = v809:WaitForChild("Humanoid")
                Humanoid_3:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                Humanoid_3:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                Humanoid_3:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
                task.delay(1, function() -- line: 5465
                    -- upvalues:
                    --  [1] TextButton_10 (copy)
                    --  [2] MainScreenGui (ref)

                    TextButton_10.Active = true
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                end)
            end
        )
        local v810 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5476
                -- upvalues:
                --  [1] v810 (ref)
                --  [2] MainRemoteEvent (copy)
                --  [3] LocalPlayer (copy)
                --  [4] MainScreenGui (copy)

                v810 = not v810
                MainRemoteEvent:FireServer("ChangeSettings", "DisableSeats", v810)

                if v810 then
                    LocalPlayer.Character:WaitForChild("Humanoid"):SetStateEnabled(
                        Enum.HumanoidStateType.Seated,
                        false
                    )
                    task.delay(0.01, function() -- line: 5483
                        -- upvalues:
                        --  [1] MainScreenGui (ref)

                        local Switch_82 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch
                        Switch_82.BackgroundColor3 = Color3.new(0, 1, 0)
                        Switch_82.Position = UDim2.new(0.5, 0, 0, 0)
                    end)

                    return
                end

                LocalPlayer.Character:WaitForChild("Humanoid"):SetStateEnabled(
                    Enum.HumanoidStateType.Seated,
                    true
                )
                task.delay(0.01, function() -- line: 5490
                    -- upvalues:
                    --  [1] MainScreenGui (ref)

                    local Switch_83 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch
                    Switch_83.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                    Switch_83.Position = UDim2.new(0, 0, 0, 0)
                end)
            end
        )
        local v811 = nil
        local v812 = false
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.Focused:Connect(function() -- line: 5504
            -- upvalues:
            --  [1] v811 (ref)
            --  [2] UserInputService (copy)
            --  [3] v812 (ref)
            --  [4] MainScreenGui (copy)
            --  [5] MainRemoteEvent (copy)

            if v811 then
                v811:Disconnect()
            end

            v811 = UserInputService.InputBegan:Connect(function(u12: userdata, _: boolean) -- line: 5509
                -- upvalues:
                --  [1] v812 (ref)
                --  [2] MainScreenGui (ref)
                --  [3] MainRemoteEvent (ref)
                --  [4] v811 (ref)

                if u12.UserInputType.Name:match("Gamepad") then
                    v812 = true

                    if
                        u12.KeyCode == Enum.KeyCode.ButtonA
                        or u12.KeyCode == Enum.KeyCode.ButtonL3
                        or u12.KeyCode == Enum.KeyCode.ButtonR3
                        or u12.KeyCode == Enum.KeyCode.ButtonL1
                        or u12.KeyCode == Enum.KeyCode.ButtonL2
                        or u12.KeyCode == Enum.KeyCode.ButtonR1
                        or u12.KeyCode == Enum.KeyCode.ButtonR2
                    then
                        return
                    end

                    local v813 = tostring(u12.KeyCode):gsub("Enum.KeyCode.", "")
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.Text = v813
                    MainRemoteEvent:FireServer("MacroKey", v813)
                    print(v813)
                    _G.Notification("Put keybind as " .. v813)
                    MainScreenGui.Crew.Settings.Visible = false
                    v811:Disconnect()
                    v811 = nil

                    return
                end

                v812 = false
            end)
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox:GetPropertyChangedSignal(
            "Text"
        ):Connect(function() -- line: 5533
            -- upvalues:
            --  [1] UserInputService (copy)
            --  [2] MainScreenGui (copy)

            local lastInputType = UserInputService:GetLastInputType()

            if lastInputType.Name:match("Gamepad") then
                print(lastInputType.Name)

                return
            end

            local Text_4 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.Text

            if #Text_4 > 1 then
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.Text = Text_4:sub(
                    1,
                    1
                ):upper()

                return
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.Text = Text_4:upper()
        end)
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.FocusLost:Connect(function(
            b4: boolean
        ) -- line: 5552
            -- upvalues:
            --  [1] v812 (ref)
            --  [2] MainScreenGui (copy)
            --  [3] MainRemoteEvent (copy)

            if v812 then
                print("????...")

                return
            end

            local v814 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.Text:upper()

            if b4 and #v814 == 1 and v814:match("^[A-Z]$") then
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.Text = v814
                MainRemoteEvent:FireServer("MacroKey", v814)
                _G.Notification("Put keybind as " .. v814)

                return
            end

            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.Text = ""
            _G.Notification("Invalid. Use A - Z")
        end)

        if LocalPlayer:FindFirstChild("DataFolder"):FindFirstChild("Information"):FindFirstChild(
            "Macro"
        ) then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Macro.TextBox.Text = LocalPlayer:FindFirstChild(
                "DataFolder"
            ):FindFirstChild("Information"):FindFirstChild("Macro").Value
        end

        local Value_11 = LocalPlayer:FindFirstChild("DataFolder"):FindFirstChild("Information").Time.Value

        if Value_11 == "Day" then
            Lighting.TimeOfDay = "14:00:00"
        elseif Value_11 == "Night" then
            Lighting.TimeOfDay = "06:00:00"
        elseif Value_11 == "Sunset" then
            Lighting.TimeOfDay = "07:12:00"
        end

        local v815 = nil
        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Bar.Button.InputBegan:Connect(
            function(input_6: userdata) -- line: 5586
                -- upvalues:
                --  [1] MainScreenGui (copy)
                --  [2] v815 (ref)
                --  [3] MainRemoteEvent (copy)
                --  [4] UserInputService (copy)

                if
                    input_6.UserInputType ~= Enum.UserInputType.MouseButton1
                    and input_6.UserInputType ~= Enum.UserInputType.Touch
                    and input_6.UserInputType ~= Enum.UserInputType.Gamepad1
                then
                    return
                end

                local v816 = true
                local t_67 = {
                    { Value = 50, Position = 0, Text = "Slower" },
                    { Value = 100, Position = 0.5, Text = "Normal" },
                    { Value = 200, Position = 1, Text = "Faster" }
                }

                local _ = function(n6: number, n7: number, n8: number) --[[ Woahhh ]] -- line: 5599
                    if n6 < n7 then
                        return n7
                    end

                    if n6 > n8 then
                        return n8
                    end

                    return n6
                end

                local _ = function(n9: number, n10: number) --[[ Wowwww ]] -- line: 5609
                    return math.round(n9 / n10) * n10
                end

                local function Bloody(n11: number) -- line: 5613
                    -- upvalues:
                    --  [1] MainScreenGui (ref)
                    --  [2] t_67 (copy)

                    local v817 = (n11 - MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Bar.AbsolutePosition.X) / MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Bar.AbsoluteSize.X
                    local v818 = if not (v817 < 0) then if not (v817 > 1) then v817 else 1 else 0
                    v817 = t_67[1]
                    local v819 = math.abs(v818 - t_67[1].Position)

                    for _, val_54 in ipairs(t_67) do
                        local absoluteValue = math.abs(v818 - val_54.Position)

                        if v819 > absoluteValue then
                            v819 = absoluteValue
                            v817 = val_54
                        end
                    end

                    return v817
                end

                local function EgyptianAndCartelMadness(n12: number) -- line: 5627
                    -- upvalues:
                    --  [1] Bloody (copy)
                    --  [2] MainScreenGui (ref)
                    --  [3] v815 (ref)
                    --  [4] MainRemoteEvent (ref)

                    local v820 = Bloody(n12)
                    local tweenInfo_23 = TweenInfo.new(
                        0.15,
                        Enum.EasingStyle.Quad,
                        Enum.EasingDirection.Out
                    )
                    local TweenService_21 = game:GetService("TweenService")
                    local t_68 = { Position = UDim2.new(v820.Position, 0, -0.536, 0) }
                    TweenService_21:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Bar.Button,
                        tweenInfo_23,
                        t_68
                    ):Play()
                    local TweenService_22 = game:GetService("TweenService")
                    local t_69 = { Size = UDim2.new(v820.Position, 0, 1, 0) }
                    TweenService_22:Create(
                        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Bar.ProgressHolder.Progress,
                        tweenInfo_23,
                        t_69
                    ):Play()
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Gundelay.Text = v820.Text

                    if v820.Text ~= v815 then
                        MainRemoteEvent:FireServer("MacroSetting", v820.Text)
                        v815 = v820.Text
                    end
                end

                local v821 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Bar.Button.AbsolutePosition.X + MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Bar.Button.AbsoluteSize.X / 2
                EgyptianAndCartelMadness(v821)
                local InputChangedConnection = UserInputService.InputChanged:Connect(function(
                    input_1: userdata
                ) -- line: 5646
                    -- upvalues:
                    --  [1] v816 (ref)
                    --  [2] EgyptianAndCartelMadness (copy)

                    if not v816 then
                        return
                    end

                    if
                        input_1.UserInputType == Enum.UserInputType.MouseMovement
                        or input_1.UserInputType == Enum.UserInputType.Touch
                        or input_1.UserInputType == Enum.UserInputType.Gamepad1
                    then
                        EgyptianAndCartelMadness(input_1.Position.X)
                    end
                end)
                local InputEndedConnection = nil
                InputEndedConnection = UserInputService.InputEnded:Connect(function(
                    input_2: userdata
                ) -- line: 5654
                    -- upvalues:
                    --  [1] v816 (ref)
                    --  [2] InputChangedConnection (ref)
                    --  [3] InputEndedConnection (ref)

                    if
                        input_2.UserInputType == Enum.UserInputType.MouseButton1
                        or input_2.UserInputType == Enum.UserInputType.Touch
                        or input_2.UserInputType == Enum.UserInputType.Gamepad1
                    then
                        v816 = false
                        InputChangedConnection:Disconnect()
                        InputEndedConnection:Disconnect()
                    end
                end)
            end
        )

        if
            LocalPlayer:FindFirstChild("DataFolder")
            and LocalPlayer.DataFolder:FindFirstChild("Information")
            and LocalPlayer.DataFolder.Information:FindFirstChild("MacroSpeed")
        then
            local Value_12 = LocalPlayer.DataFolder.Information.MacroSpeed.Value
            local v825 = ({ Slower = 0, Normal = 0.5, Faster = 1 })[Value_12] or 0.5
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Bar.Button.Position = UDim2.new(
                v825,
                0,
                -0.536,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Bar.ProgressHolder.Progress.Size = UDim2.new(
                v825,
                0,
                1,
                0
            )
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MacroSpeed.Gundelay.Text, v815 = Value_12, Value_12
        end

        MainScreenGui.Crew.Settings.Frame.InnerFrame.List.SilentSFX.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5681
                -- upvalues:
                --  [1] MainRemoteEvent (copy)
                --  [2] MainScreenGui (copy)

                _G.SILENCED_SHOTS = not _G.SILENCED_SHOTS
                MainRemoteEvent:FireServer("ChangeSettings", "Sounds", _G.SILENCED_SHOTS)

                if _G.SILENCED_SHOTS then
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.SilentSFX.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0,
                        1,
                        0
                    )
                    MainScreenGui.Crew.Settings.Frame.InnerFrame.List.SilentSFX.SwitchFrame.Switch.Position = UDim2.new(
                        0.5,
                        0,
                        0,
                        0
                    )

                    return
                end

                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.SilentSFX.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                MainScreenGui.Crew.Settings.Frame.InnerFrame.List.SilentSFX.SwitchFrame.Switch.Position = UDim2.new(
                    0,
                    0,
                    0,
                    0
                )
            end
        )

        if not _G.LowGFXCache then
            _G.LowGFXCache = {}
        end

        local v826 = false

        local _ = function(arg99) --[[ Apply ]] -- line: 5708
            if arg99:IsA("BasePart") and arg99.Material ~= Enum.Material.Snow then
                if not _G.LowGFXCache[arg99] then
                    _G.LowGFXCache[arg99] = arg99.Material
                end

                arg99.Material = Enum.Material.SmoothPlastic
            end
        end

        local _ = function(arg100) --[[ Revert ]] -- line: 5717
            if _G.LowGFXCache[arg100] then
                arg100.Material = _G.LowGFXCache[arg100]
            end
        end

        local _ = function() --[[ ApplyLoadedParts ]] -- line: 5723
            for _, descendant_3 in ipairs(workspace:GetDescendants()) do
                if descendant_3:IsA("BasePart") and descendant_3.Material ~= Enum.Material.Snow then
                    if not _G.LowGFXCache[descendant_3] then
                        _G.LowGFXCache[descendant_3] = descendant_3.Material
                    end

                    descendant_3.Material = Enum.Material.SmoothPlastic
                end
            end
        end

        local function RevertAll() -- line: 5729
            for key_78, val_55 in pairs(_G.LowGFXCache) do
                if key_78 and key_78:IsDescendantOf(workspace) then
                    key_78.Material = val_55
                end
            end
        end

        local TextButton_11 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.TextButton
        local Switch_88 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
        workspace.DescendantAdded:Connect(function(descendant_6: Instance) -- line: 5738
            if
                _G.Reduce_Lag
                and descendant_6:IsA("BasePart")
                and descendant_6.Material ~= Enum.Material.Snow
            then
                if not _G.LowGFXCache[descendant_6] then
                    _G.LowGFXCache[descendant_6] = descendant_6.Material
                end

                descendant_6.Material = Enum.Material.SmoothPlastic
            end
        end)
        TextButton_11.MouseButton1Click:Connect(function() -- line: 5744
            -- upvalues:
            --  [1] v826 (ref)
            --  [2] MainRemoteEvent (copy)
            --  [3] Switch_88 (copy)
            --  [4] RevertAll (copy)

            if v826 then
                return
            end

            if not _G.LowGFXCache then
                _G.LowGFXCache = {}
            end

            v826 = true
            _G.Reduce_Lag = not _G.Reduce_Lag
            MainRemoteEvent:FireServer("ChangeSettings", "LowGFX", _G.Reduce_Lag)

            if _G.Reduce_Lag then
                for _, val_56 in ipairs(workspace:GetDescendants()) do
                    if val_56:IsA("BasePart") and val_56.Material ~= Enum.Material.Snow then
                        if not _G.LowGFXCache[val_56] then
                            _G.LowGFXCache[val_56] = val_56.Material
                        end

                        val_56.Material = Enum.Material.SmoothPlastic
                    end
                end

                Switch_88.BackgroundColor3 = Color3.new(0, 1, 0)
                Switch_88.Position = UDim2.new(0.5, 0, 0, 0)
            else
                RevertAll()
                Switch_88.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                Switch_88.Position = UDim2.new(0, 0, 0, 0)
                _G.LowGFXCache = {}
            end

            wait(0.2)
            v826 = false
        end)
        task.spawn(function() -- line: 5772
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] MainScreenGui (copy)

            if LocalPlayer.DataFolder.Information.LowGFX.Value == true then
                if _G.Reduce_Lag then
                    return
                end

                _G.Reduce_Lag = true
                local Switch_89 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                Switch_89.BackgroundColor3 = Color3.new(0, 1, 0)
                local Switch_90 = MainScreenGui.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                Switch_90.Position = UDim2.new(0.5, 0, 0, 0)

                if not _G.LowGFXCache then
                    _G.LowGFXCache = {}
                end

                local function Apply_1(arg102) --[[ Apply ]] -- line: 5787
                    if
                        arg102:IsA("BasePart")
                        and not arg102:IsDescendantOf(workspace.Players)
                        and arg102.Material ~= Enum.Material.Snow
                    then
                        if not _G.LowGFXCache[arg102] then
                            _G.LowGFXCache[arg102] = arg102.Material
                        end

                        arg102.Material = Enum.Material.SmoothPlastic
                    end
                end

                for _, val_57 in ipairs(workspace:GetDescendants()) do
                    Apply_1(val_57)
                end

                workspace.DescendantAdded:Connect(function(descendant_4: Instance) -- line: 5800
                    -- upvalues:
                    --  [1] Apply_1 (copy)

                    Apply_1(descendant_4)
                end)
            end
        end)

        for _, val_58 in pairs(MainScreenGui.Crew.BottomLeft.Frame:GetChildren()) do
            if val_58.Name ~= val_58:IsA("ImageButton") and not val_58:IsA("UIListLayout") then
                val_58.ImageTransparency = 1
                local ImageLabel_3 = Instance.new("ImageLabel")
                ImageLabel_3.BackgroundTransparency = 1
                ImageLabel_3.Image = val_58.Image
                ImageLabel_3.Size = UDim2.new(1, 0, 1, 0)
                ImageLabel_3.Parent = val_58
                local v845 = false
                val_58.MouseEnter:Connect(function() -- line: 5818
                    -- upvalues:
                    --  [1] v845 (ref)
                    --  [2] ImageLabel_3 (copy)

                    if not v845 then
                        v845 = true
                        game:GetService("TweenService"):Create(
                            ImageLabel_3,
                            TweenInfo.new(0.25),
                            { Position = UDim2.new(0, 0, -0.25, 0) }
                        ):Play()
                    end
                end)
                val_58.MouseLeave:Connect(function() -- line: 5826
                    -- upvalues:
                    --  [1] v845 (ref)
                    --  [2] ImageLabel_3 (copy)

                    if v845 then
                        v845 = false
                        game:GetService("TweenService"):Create(
                            ImageLabel_3,
                            TweenInfo.new(0.25),
                            { Position = UDim2.new(0, 0, 0, 0) }
                        ):Play()
                    end
                end)
            end
        end

        local _ = function(arg104) --[[ Notification ]] -- line: 5837
            -- upvalues:
            --  [1] MainScreenGui (copy)

            task.spawn(function() -- line: 5838
                -- upvalues:
                --  [1] arg104 (copy)
                --  [2] MainScreenGui (ref)

                local TextLabel_11 = Instance.new("TextLabel")
                TextLabel_11.Size = UDim2.new(1, 0, 1, 0)
                TextLabel_11.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
                TextLabel_11.BackgroundTransparency = 0
                TextLabel_11.Text = arg104
                TextLabel_11.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
                TextLabel_11.TextStrokeTransparency = 0
                TextLabel_11.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
                TextLabel_11.TextSize = 30
                TextLabel_11.ZIndex = 10
                TextLabel_11.Font = Enum.Font.Oswald
                TextLabel_11.Parent = MainScreenGui.Notified
                task.wait(4)
                game:GetService("TweenService"):Create(
                    TextLabel_11,
                    TweenInfo.new(2, Enum.EasingStyle.Linear),
                    { TextTransparency = 1, TextStrokeTransparency = 1 }
                ):Play()
                task.wait(1.8)
                TextLabel_11:Destroy()
            end)
        end

        function _G.Notification(arg105) -- line: 5862
            -- upvalues:
            --  [1] MainScreenGui (copy)

            task.spawn(function() -- line: 5863
                -- upvalues:
                --  [1] arg105 (copy)
                --  [2] MainScreenGui (ref)

                local TextLabel_12 = Instance.new("TextLabel")
                TextLabel_12.Size = UDim2.new(1, 0, 1, 0)
                TextLabel_12.BackgroundColor3 = Color3.new(0.192157, 0.192157, 0.192157)
                TextLabel_12.BackgroundTransparency = 0
                TextLabel_12.Text = arg105
                TextLabel_12.TextColor3 = Color3.new(0.956863, 0.956863, 0.956863)
                TextLabel_12.TextStrokeTransparency = 0
                TextLabel_12.TextStrokeColor3 = Color3.new(0.184314, 0.184314, 0.184314)
                TextLabel_12.TextSize = 30
                TextLabel_12.ZIndex = 10
                TextLabel_12.Font = Enum.Font.Oswald
                TextLabel_12.Parent = MainScreenGui.Notified
                wait(7.6)
                game:GetService("TweenService"):Create(
                    TextLabel_12,
                    TweenInfo.new(2, Enum.EasingStyle.Linear),
                    { TextTransparency = 1, TextStrokeTransparency = 1 }
                ):Play()
                wait(4)
                TextLabel_12:Destroy()
            end)
        end

        MainRemoteEvent.OnClientEvent:Connect(function(arg106, ...) -- line: 5888
            if arg106:lower() == "notification" then
                _G.Notification(...)
            end
        end)
        local v848 = false

        if MainModule_m.IsMobile() then
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.MobileEditor.Visible = true
            MainScreenGui.Crew.Settings.Frame.InnerFrame.List.Keybinds.Visible = false
        end

        MainScreenGui.ChallengeTask.Body.CloseButton.MouseButton1Click:connect(function() -- line: 5903
            -- upvalues:
            --  [1] MainScreenGui (copy)

            MainScreenGui.ChallengeTask.Visible = false
        end)
        MainScreenGui.Crew.BottomLeft.Frame.Task.MouseButton1Click:connect(function() -- line: 5907
            -- upvalues:
            --  [1] MainScreenGui (copy)
            --  [2] v848 (ref)
            --  [3] LocalPlayer (copy)
            --  [4] MainRemoteEvent (copy)

            MainScreenGui.ChallengeTask.Visible = not MainScreenGui.ChallengeTask.Visible

            if not v848 and MainScreenGui.ChallengeTask.Visible then
                v848 = true

                for _, val_59 in pairs(MainScreenGui.ChallengeTask.Body.TaskFrame:GetChildren()) do
                    if val_59:IsA("Frame") and val_59.Name ~= "Template" then
                        val_59:Destroy()
                    end
                end

                local v850, v851 = game:GetService("ReplicatedStorage").RemoteFunction.RemoteFunction:InvokeServer(
                    "LoadTask"
                )
                local v852 = v851 * 604800
                local t_75 = {
                    day = math.round(v852 / 86400 % 31),
                    hour = math.round(v852 / 3600 % 24),
                    min = math.round(v852 / 60 % 60)
                }
                MainScreenGui.ChallengeTask.Body.Reset.Text = t_75.day .. ":" .. t_75.hour .. ":" .. t_75.min
                local Value_13 = LocalPlayer.DataFolder.TaskClaimed.Value
                local decodedValue = game:GetService("HttpService"):JSONDecode(
                    LocalPlayer.DataFolder.TaskInfo.Value
                )
                local decodedValue_1 = game:GetService("HttpService"):JSONDecode(Value_13)

                for key_83, val_60 in pairs(v850) do
                    local v853 = decodedValue[val_60[2][1]] or 0
                    local v854 = MainScreenGui.ChallengeTask.Body.TaskFrame.Template:Clone()
                    v854.Visible = true
                    v854.Name = val_60[2][1]
                    v854.ImageLabel.Image = val_60[3]
                    v854.Frame.TaskText.Text = val_60[4]
                    v854.Frame.AmountText.Text = v853 .. "/" .. val_60[2][2]
                    v854.Frame.Frame.GreenBar.Size = UDim2.new(
                        math.clamp(v853 / val_60[2][2], 0, 1),
                        0,
                        1,
                        0
                    )
                    v854.Frame.RewardText.Text = val_60[1][2]

                    if decodedValue_1[tostring(key_83)] then
                        v854.Frame.ClaimButton.Text = "CLAIMED"
                    else
                        v854.Frame.UIStroke.Enabled = false
                    end

                    v854.Parent = MainScreenGui.ChallengeTask.Body.TaskFrame
                    v854.Frame.ClaimButton.MouseButton1Click:Connect(function() -- line: 5956
                        -- upvalues:
                        --  [1] MainRemoteEvent (ref)
                        --  [2] key_83 (copy)
                        --  [3] v853 (copy)
                        --  [4] val_60 (copy)
                        --  [5] v854 (copy)

                        MainRemoteEvent:FireServer("ClaimTask", key_83)

                        if v853 >= val_60[2][2] then
                            v854.Frame.UIStroke.Enabled = true
                            v854.Frame.ClaimButton.Text = "CLAIMED"
                        end
                    end)
                end

                task.wait(1)
                v848 = false
            end
        end)
        LocalPlayer.PlayerGui.ChildAdded:connect(function(child_29: Instance) -- line: 5984
            -- upvalues:
            --  [1] MainRemoteEvent (copy)

            wait(0.5)

            if
                child_29.Name ~= "ProximityPrompts"
                and child_29.Name ~= "ContextActionGui"
                and child_29.Name ~= "ControlGui"
                and child_29.Name ~= "GoThruGui"
            then
                local v855 = " / extra information: "
                local v856 = 0

                local function u91(arg108) -- line: 5989
                    -- upvalues:
                    --  [1] v855 (ref)
                    --  [2] v856 (ref)
                    --  [3] u91 (copy)

                    if arg108:IsA("TextLabel") or arg108:isA("TextBox") or arg108:IsA("TextButton") then
                        v855 ..= " / " .. arg108.Text
                        v856 += 1
                    end

                    for _, child_21 in pairs(arg108:GetChildren()) do
                        u91(child_21)
                    end
                end

                u91(child_29)

                if v856 > 0 then
                    MainRemoteEvent:FireServer("GUI_CHECK", child_29, child_29.Name .. v855)
                end
            end
        end)
        workspace.Players.DescendantAdded:Connect(function(descendant_7: Instance) -- line: 6007
            if
                descendant_7:IsA("Sound")
                and descendant_7.Name == "ShootSound"
                and _G.SILENCED_SHOTS == true
            then
                descendant_7.Volume = 0.05
            end
        end)
        local GroupService_2 = game:GetService("GroupService")
        local ReplicatedStorage_1 = game:GetService("ReplicatedStorage")
        local ScrollingFrame_2 = MainScreenGui.Crew.Top50.ScrollingFrame
        local Template_3 = ScrollingFrame_2.Template

        local function u1089() -- line: 6018
            -- upvalues:
            --  [1] ScrollingFrame_2 (copy)
            --  [2] Template_3 (copy)

            for _, child_22 in ipairs(ScrollingFrame_2:GetChildren()) do
                if child_22:IsA("Frame") and child_22.Name == Template_3.Name and child_22 ~= Template_3 then
                    child_22:Destroy()
                end
            end
        end

        local function u1096() -- line: 6030
            -- upvalues:
            --  [1] ReplicatedStorage_1 (copy)

            local MainRemoteFunction = ReplicatedStorage_1:WaitForChild("MainRemoteFunction", 5)

            if not MainRemoteFunction then
                warn("MainRemoteFunction not found in ReplicatedStorage.")

                return nil
            end

            local v861 = nil
            local Success_4, Result_6 = pcall(function() -- line: 6041
                -- upvalues:
                --  [1] v861 (ref)
                --  [2] MainRemoteFunction (copy)

                v861 = MainRemoteFunction:InvokeServer("GetCrewTopLeaderboard")
            end)

            if not Success_4 then
                warn("Error invoking MainRemoteFunction: " .. tostring(Result_6))

                return nil
            end

            if typeof(v861) == "table" then
                return v861
            end

            warn("MainRemoteFunction did not return a table. Received:", (typeof(v861)))

            return nil
        end

        local function u1110() -- line: 6062
            -- upvalues:
            --  [1] u1089 (copy)
            --  [2] u1096 (copy)
            --  [3] Template_3 (copy)
            --  [4] GroupService_2 (copy)
            --  [5] ScrollingFrame_2 (copy)

            u1089()
            local v863 = u1096()

            if v863 then
                for _, val_61 in ipairs(v863) do
                    local v864 = val_61[1]
                    local v865 = val_61[3]
                    local v866 = val_61[2]
                    local v867 = val_61[4]
                    local v868 = Template_3:Clone()
                    v868.Visible = true

                    if v868:FindFirstChild("GroupId") and v868.GroupId:IsA("TextLabel") then
                        v868.GroupId.Text = tostring(v864)
                    end

                    if v868:FindFirstChild("Amount") and v868.Amount:IsA("TextLabel") then
                        v868.Amount.Text = tostring(v866)
                    end

                    local Success_5, Result_7 = pcall(function() -- line: 6088
                        -- upvalues:
                        --  [1] GroupService_2 (ref)
                        --  [2] v864 (copy)

                        return GroupService_2:GetGroupInfoAsync(v864)
                    end)

                    if Success_5 and Result_7 then
                        if v868:FindFirstChild("GroupIcon") and v868.GroupIcon:IsA("ImageLabel") then
                            v868.GroupIcon.Image = "rbxthumb://type=GroupIcon&id=" .. v864 .. "&w=150&h=150"
                        end

                        if v868:FindFirstChild("GroupName") and v868.GroupName:IsA("TextLabel") then
                            v868.GroupName.Text = Result_7.Name
                        end

                        local Checkmark_1 = v868:FindFirstChild("Checkmark")

                        if Checkmark_1 and Checkmark_1:IsA("ImageLabel") then
                            local v869 = v867 == true
                            Checkmark_1.Visible = v869
                        end
                    end

                    if v865 == 1 and v868:FindFirstChild("1") and v868["1"]:IsA("Frame") then
                        v868["1"].Visible = true
                    elseif v865 == 2 and v868:FindFirstChild("2") and v868["2"]:IsA("Frame") then
                        v868["2"].Visible = true
                    elseif v865 == 3 and v868:FindFirstChild("3") and v868["3"]:IsA("Frame") then
                        v868["3"].Visible = true
                    end

                    v868.LayoutOrder = v865
                    v868.Parent = ScrollingFrame_2
                end
            end
        end

        task.spawn(u1110)
        task.spawn(function() -- line: 6124
            -- upvalues:
            --  [1] u1110 (copy)

            while true do
                if not wait(60) then
                    break
                end

                u1110()
            end
        end)
    end
    game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, true)
end
