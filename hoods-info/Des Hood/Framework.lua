-- Script Path: game:GetService("Players").bearcomradio2.PlayerGui.Interface
-- Took 1.55s to decompile.
-- Executor: Madium (2.0.0)

do
    local v642
    local ContextActionService = game:GetService("ContextActionService")
    do
        local v1 = _G
        v1.DH_MobileActions = _G.DH_MobileActions or {}
    end

    local function DH_Bind(arg1, arg2, _, ...) -- line: 4
        -- upvalues:
        --  [1] ContextActionService (copy)

        _G.DH_MobileActions[arg1] = arg2

        return ContextActionService:BindAction(arg1, arg2, false, ...)
    end

    game:GetService("MarketplaceService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local GroupService = game:GetService("GroupService")
    game:GetService("TextService")
    local StarterGui = game:GetService("StarterGui")
    local RunService = game:GetService("RunService")
    local Lighting = game:GetService("Lighting")
    local Players = game:GetService("Players")
    local T7b6e891cbad = ReplicatedStorage.Replicated.x43ebba2c37e.b6f61390acd4.t7b6e891cbad
    local CurrentCamera = workspace.CurrentCamera
    local LocalPlayer = Players.LocalPlayer
    local v3 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local _ = Players.LocalPlayer
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
    local Wowww = PlayerGui:WaitForChild("Wowww")

    function _G.Notification(arg4, arg5) -- line: 54
        -- upvalues:
        --  [1] PlayerGui (copy)
        --  [2] Wowww (copy)
        --  [3] LocalPlayer (copy)

        task.spawn(function() -- line: 55
            -- upvalues:
            --  [1] arg5 (copy)
            --  [2] PlayerGui (ref)
            --  [3] Wowww (ref)
            --  [4] arg4 (copy)
            --  [5] LocalPlayer (ref)

            local v4 = if type(arg5) == "number" and arg5 > 0 then arg5 else 1.6
            local v5 = PlayerGui:FindFirstChild("Template") or PlayerGui:WaitForChild(
                "Template",
                10
            )

            if not v5 then
                return
            end

            local Notified = Wowww:FindFirstChild("Notified")

            if not Notified then
                return
            end

            local v6 = v5:Clone()
            v6.Visible = true
            v5 = v6:FindFirstChild("Message")

            if v5 and v5:IsA("TextLabel") then
                v5.RichText = if string.find(tostring(arg4), "<font", 1, true) == nil then false else true
                v5.Text = tostring(arg4)
                v5.TextTransparency = 0
            end

            local v8 = v6:FindFirstChild("UIScale")

            if not v8 then
                v8 = Instance.new("UIScale")
                v8.Parent = v6
            end

            v8.Scale = 0
            v6.Parent = Notified
            local Notification = script:FindFirstChild("notification")

            if Notification and Notification:IsA("Sound") then
                local v9 = LocalPlayer:FindFirstChild("DataFolder")
                local v10 = v9

                if v10 then
                    v10 = v9:FindFirstChild("Information")
                end

                v9 = v10

                if v9 then
                    v9 = v10:FindFirstChild("MuteUISounds")
                end

                if not v9 or not v9.Value then
                    local v11 = Notification:Clone()
                    v11.Parent = v6
                    v11:Play()
                end
            end

            local TweenService_1 = game:GetService("TweenService")
            TweenService_1:Create(
                v8,
                TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                { Scale = 1 }
            ):Play()
            task.wait(v4)
            TweenService_1:Create(
                v8,
                TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In),
                { Scale = 0 }
            ):Play()
            TweenService_1:Create(
                v6,
                TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                { BackgroundTransparency = 1 }
            ):Play()

            if v5 and v5:IsA("TextLabel") then
                TweenService_1:Create(
                    v5,
                    TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                    { TextTransparency = 1 }
                ):Play()
                v8 = v5:FindFirstChildOfClass("UIStroke")

                if v8 then
                    TweenService_1:Create(
                        v8,
                        TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                        { Transparency = 1 }
                    ):Play()
                end
            end

            for _, val in ipairs({ "DarkEdge", "Glint" }) do
                local v12 = v6:FindFirstChild(val)

                if v12 and v12:IsA("UIStroke") then
                    TweenService_1:Create(
                        v12,
                        TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                        { Transparency = 1 }
                    ):Play()
                end
            end

            task.wait(0.45)
            v6:Destroy()
        end)
    end

    _G.Notification("Welcome /yeehood | Code: SORRYAGAIN! & SORRYSORRY!")

    if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        local ChargeButton = Wowww:FindFirstChild("ChargeButton")

        if ChargeButton then
            ChargeButton.Visible = false
        end
    end

    local BodyEffects = v3:WaitForChild("BodyEffects")
    local mouse = LocalPlayer:GetMouse()
    v3:WaitForChild("Humanoid")
    v3:WaitForChild("FULLY_LOADED_CHAR", math.huge)
    local MainModule_m = require(ReplicatedStorage.Replicated.Game.Modules.MainModule)
    local Info_m = require(ReplicatedStorage.Replicated.Game.Modules.Info)
    local GunHandler_m = require(ReplicatedStorage.Replicated.Game.Modules.GunHandler)
    v3.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.Replicated.Animations.ClientAnimations.Sprint
    )
    local animationTrack_1 = v3.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.Replicated.Animations.ClientAnimations.SmallGunAim
    )
    local animationTrack_2 = v3.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.Replicated.Animations.ClientAnimations.SmallGunAimShot
    )
    local animationTrack_3 = v3.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.Replicated.Animations.ClientAnimations.SmallGunShot
    )
    local animationTrack_4 = v3.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.Replicated.Animations.ClientAnimations.Stomp
    )
    local animationTrack_5 = v3.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.Replicated.Animations.ClientAnimations.Crouching
    )
    LocalPlayer.CameraMaxZoomDistance = 25
    BorderColor = {
        Color3.new(1, 0.690196, 0.882353),
        ColorSequence.new(Color3.new(1, 0.690196, 0.882353), Color3.new(1, 0.929412, 0.964706))
    }
    Wowww.Enabled = true

    if _G.GUN_COMBAT_TOGGLE == nil then
        _G.GUN_COMBAT_TOGGLE = false
    end

    _G.Reduce_Lag = false
    _G.WalletDropConnections = false
    _G.AutoSprint = _G.AutoSprint or false
    do
        local Ae380d0761ec = ReplicatedStorage.Replicated.x43ebba2c37e:FindFirstChild(
            "ae380d0761ec"
        )
        local JoinServer = ReplicatedStorage:FindFirstChild("JoinServer")
        local v13 = Wowww:FindFirstChild("ServerVCJoin")
        local v14 = v13

        if v14 then
            v14 = v13:FindFirstChild("ScrollingFrame")
        end

        v13 = v14

        if v13 then
            v13 = v14:FindFirstChild("Template")
        end

        if v13 then
            v13.Visible = false
        end

        if v14 and v13 and Ae380d0761ec then
            Ae380d0761ec.OnClientEvent:Connect(function(arguments) -- line: 238
                -- upvalues:
                --  [1] v14 (copy)
                --  [2] v13 (copy)
                --  [3] JoinServer (copy)

                for _, child in ipairs(v14:GetChildren()) do
                    if child:IsA("Frame") and child ~= v13 then
                        child:Destroy()
                    end
                end

                for _, val_1 in ipairs(arguments) do
                    local v16 = v13:Clone()
                    v16.Visible = true
                    v16.Parent = v14
                    v16.TextLabel.Text = val_1.PlayerCount .. " Players"
                    v16.Join.MouseButton1Click:Connect(function() -- line: 263
                        -- upvalues:
                        --  [1] JoinServer (ref)
                        --  [2] val_1 (copy)

                        JoinServer:FireServer(val_1.ID)
                    end)
                end
            end)
        end
    end
    local LocalPlayer_2 = Players.LocalPlayer
    task.spawn(function() -- line: 279
        -- upvalues:
        --  [1] mouse (copy)

        mouse.TargetFilter = workspace:WaitForChild("Ignored"):WaitForChild("Siren"):WaitForChild(
            "Radius"
        )
    end)
    CurrentCamera.CameraType = Enum.CameraType.Custom
    task.spawn(function() -- line: 287
        -- upvalues:
        --  [1] v3 (copy)
        --  [2] CurrentCamera (copy)

        repeat
            task.wait()
        until v3:WaitForChild("Humanoid")

        CurrentCamera.CameraSubject = v3.Humanoid
    end)

    function changefunc() -- line: 305
        local t_2 = { functions = {}, connect = nil }
        local v18 = nil

        function t_2.connect(_, arg8) -- line: 313
            -- upvalues:
            --  [1] v18 (ref)

            table.insert(v18.functions, arg8)
        end

        v18 = t_2
        local Time = nil

        function v18.updatechanges(_, arg10) -- line: 323
            -- upvalues:
            --  [1] v18 (ref)
            --  [2] Time (ref)

            local v24
            local v20, v21, v22 = pairs(v18.functions)

            while true do
                local v23
                v23, v24 = v20(v21, v22)

                if not v23 then
                    break
                end

                v22 = v23
                task.defer(function() -- line: 342
                    -- upvalues:
                    --  [1] v24 (copy)
                    --  [2] arg10 (copy)
                    --  [3] Time (ref)

                    v24(arg10.Press, arg10.Time, Time)
                end)
            end

            Time = arg10.Time
        end

        return v18
    end

    local t_3 = {}
    local t_4 = {}

    function t_3.__index(_, arg12) -- line: 362
        -- upvalues:
        --  [1] t_4 (copy)

        if getmetatable(t_4)[arg12] == nil then
            t_4[arg12] = {}
        end

        return getmetatable(t_4)[arg12]
    end

    function t_3.__newindex(_, arg14, arg15) -- line: 374
        -- upvalues:
        --  [1] t_4 (copy)

        if getmetatable(t_4)[arg14] == nil then
            getmetatable(t_4)[arg14] = { val = arg15, changed = changefunc() }

            return
        end

        getmetatable(t_4)[arg14].val = arg15
        getmetatable(t_4)[arg14].changed:updatechanges(arg15)
    end

    setmetatable(t_4, t_3)
    UserInputService.InputBegan:connect(function(input: InputObject, gameProcessedEvent: boolean) -- line: 398
        -- upvalues:
        --  [1] t_4 (copy)

        if not gameProcessedEvent then
            if
                input.UserInputType ~= Enum.UserInputType.Keyboard
                and input.UserInputType ~= Enum.UserInputType.Gamepad1
            then
                if input.UserInputType == Enum.UserInputType.MouseButton2 then
                    t_4[Enum.UserInputType.MouseButton2.Name] = { Press = true, Time = tick() }
                end

                return
            end
        else
            return
        end

        local v26 = t_4
        local v27 = _G.DH_KeyAlias and _G.DH_KeyAlias(input.KeyCode.Name) or input.KeyCode.Name
        v26[v27] = { Press = true, Time = tick() }
    end)
    UserInputService.InputEnded:connect(function(
        input_1: InputObject,
        gameProcessedEvent_1: boolean
    ) -- line: 437
        -- upvalues:
        --  [1] t_4 (copy)

        if not gameProcessedEvent_1 then
            if
                input_1.UserInputType ~= Enum.UserInputType.Keyboard
                and input_1.UserInputType ~= Enum.UserInputType.Gamepad1
            then
                if input_1.UserInputType == Enum.UserInputType.MouseButton2 then
                    t_4[Enum.UserInputType.MouseButton2.Name] = { Press = false, Time = tick() }
                end

                return
            end
        else
            return
        end

        local v29 = t_4
        local v30 = _G.DH_KeyAlias and _G.DH_KeyAlias(input_1.KeyCode.Name) or input_1.KeyCode.Name
        v29[v30] = { Press = false, Time = tick() }
    end)
    do
        local v31 = false
        t_4.Q.changed:connect(function(value) -- line: 478
            -- upvalues:
            --  [1] v31 (ref)
            --  [2] MainModule_m (copy)
            --  [3] BodyEffects (copy)
            --  [4] LocalPlayer (copy)
            --  [5] v3 (copy)
            --  [6] T7b6e891cbad (copy)

            if
                value
                and v31 == false
                and MainModule_m.Activate(BodyEffects)
                and LocalPlayer.DataFolder.Information:FindFirstChild("JJARC")
                and BodyEffects.Mask.Value == "[Breathing Mask]"
                and v3:FindFirstChild("In-gameMask")
            then
                v31 = true
                T7b6e891cbad:FireServer("BreathingHAMON")
                task.wait(2)
                v31 = false
            end
        end)
    end
    local v32 = false
    t_4.LeftShift.changed:connect(function(arg21, _, _) -- line: 500
        -- upvalues:
        --  [1] v32 (ref)

        if arg21 then
            v32 = true

            return
        end

        v32 = false
    end)
    RunService.Heartbeat:Connect(function() -- line: 514
        -- upvalues:
        --  [1] v32 (ref)

        if _G.AutoSprint then
            v32 = true
        end
    end)
    UserInputService.InputBegan:Connect(function(
        input_2: InputObject,
        gameProcessedEvent_2: boolean
    ) -- line: 524
        -- upvalues:
        --  [1] v32 (ref)

        if gameProcessedEvent_2 then
            return
        end

        if
            input_2.UserInputType == Enum.UserInputType.Gamepad1
            and input_2.KeyCode == Enum.KeyCode.ButtonL3
        then
            v32 = not v32
        end
    end)
    do
        local v33 = false
        DH_Bind("Sprint", function(_, arg27) -- line: 543
            -- upvalues:
            --  [1] v33 (ref)
            --  [2] v32 (ref)

            if arg27 and arg27 == Enum.UserInputState.Begin then
                v33 = not v33
                v32 = v33
            end
        end, true, "Sprint")
    end
    local v34 = false
    t_4.MouseButton2.changed:connect(function(arg28, _, _) -- line: 559
        -- upvalues:
        --  [1] v34 (ref)

        v34 = arg28
    end)
    t_4.ButtonL2.changed:connect(function(value_1) -- line: 565
        -- upvalues:
        --  [1] v34 (ref)

        v34 = value_1
    end)
    do
        local v35 = false

        local function v27_1() --[[ v27 ]] -- line: 573
            -- upvalues:
            --  [1] v35 (ref)
            --  [2] MainModule_m (copy)
            --  [3] BodyEffects (copy)
            --  [4] v3 (copy)
            --  [5] LocalPlayer (copy)
            --  [6] animationTrack_4 (copy)
            --  [7] T7b6e891cbad (copy)

            if v35 == false and MainModule_m.Activate(BodyEffects) then
                v35 = true
                local v39 = workspace:FindPartOnRayWithIgnoreList(
                    Ray.new(
                        v3.LowerTorso.Position,
                        (Vector3.new(0, -v3.UpperTorso.Size.y * 4.5, 0))
                    ),
                    { v3, unpack(MainModule_m.Ignored) }
                )
                local v40 = nil
                local v41

                if v39 and v39:IsDescendantOf(workspace.Players) then
                    v41 = v39.Parent:FindFirstChild("Humanoid") or v39.Parent.Parent:FindFirstChild(
                        "Humanoid"
                    ) or v39.Parent.Parent.Parent:FindFirstChild("Humanoid")
                    v40 = v41
                end

                if not v40 then
                    local Position_1 = v3.LowerTorso.Position
                    v41 = 8

                    for _, val_2 in game:GetService("Players"):GetPlayers() do
                        if val_2 ~= LocalPlayer and val_2.Character then
                            local Character = val_2.Character
                            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
                            local BodyEffects_1 = Character:FindFirstChild("BodyEffects")

                            if HumanoidRootPart and BodyEffects_1 then
                                local KO = BodyEffects_1:FindFirstChild("K.O")
                                local Dead = BodyEffects_1:FindFirstChild("Dead")

                                if
                                    KO
                                    and KO.Value == true
                                    and Dead
                                    and Dead.Value == false
                                    and not Character:FindFirstChild("GRABBING_CONSTRAINT")
                                then
                                    local LowerTorso = Character:FindFirstChild("LowerTorso")
                                    local v42 = LowerTorso and LowerTorso.Position or HumanoidRootPart.Position
                                    local Magnitude = (v42 - Position_1).Magnitude

                                    if v41 > Magnitude then
                                        v41 = Magnitude
                                        v40 = Character:FindFirstChildOfClass("Humanoid")
                                    end
                                end
                            end
                        end
                    end
                end

                if v40 then
                    animationTrack_4:Play(0.100000001, 1, 1.5)
                    task.wait(0.75)
                    T7b6e891cbad:FireServer("Stomp")
                    task.wait(0.4)
                end

                v35 = false
            end
        end

        DH_Bind("Stomp", v27_1, true, "Stomp")
        t_4.E.changed:connect(function(arg32, _, _) -- line: 664
            -- upvalues:
            --  [1] v27_1 (copy)

            if arg32 then
                v27_1()
            end
        end)
        t_4.DPadDown.changed:connect(function(value_2) -- line: 674
            -- upvalues:
            --  [1] v27_1 (copy)

            if value_2 then
                v27_1()
            end
        end)
    end
    local v43 = false
    local v44 = false
    DH_Bind("Crouch", function(arg36, arg37) -- line: 688
        -- upvalues:
        --  [1] v43 (ref)
        --  [2] v44 (ref)
        --  [3] BodyEffects (copy)

        if arg37 then
            if arg37 == Enum.UserInputState.Begin then
                v43 = not v43
                arg36 = v43
            else
                arg36 = v43
            end
        end

        v44 = arg36
        BodyEffects.Crouching.Value = true
    end, true, "Crouch")
    t_4.LeftControl.changed:connect(function(arg38, _, _) -- line: 715
        -- upvalues:
        --  [1] v44 (ref)

        v44 = arg38
    end)
    t_4.ButtonB.changed:connect(function(value_3) -- line: 721
        -- upvalues:
        --  [1] v44 (ref)

        v44 = value_3
    end)
    do
        local v45 = false
        UserInputService.InputBegan:Connect(function(
            input_3: InputObject,
            gameProcessedEvent_3: boolean
        ) -- line: 730
            -- upvalues:
            --  [1] v45 (ref)
            --  [2] v44 (ref)
            --  [3] T7b6e891cbad (copy)

            if gameProcessedEvent_3 or v45 then
                return
            end

            if input_3.KeyCode == Enum.KeyCode.E and v44 then
                v45 = true
                T7b6e891cbad:FireServer("Spit")
                task.delay(1, function() -- line: 748
                    -- upvalues:
                    --  [1] v45 (ref)

                    v45 = false
                end)
            end
        end)
    end
    do
        local v46 = false

        local function v30_1() --[[ v30 ]] -- line: 761
            -- upvalues:
            --  [1] v46 (ref)
            --  [2] BodyEffects (copy)
            --  [3] v3 (copy)
            --  [4] T7b6e891cbad (copy)
            --  [5] v44 (ref)

            if
                v46 == false
                and BodyEffects.Attacking.Value == false
                and BodyEffects["K.O"].Value == false
                and v3:FindFirstChild("GRABBING_CONSTRAINT") == nil
            then
                v46 = true
                T7b6e891cbad:FireServer("Grabbing", v44)
                task.wait(0.5)
                v46 = false
            end
        end

        DH_Bind("Carry", v30_1, true, "Carry")
        t_4.G.changed:connect(function(arg44, _, _) -- line: 781
            -- upvalues:
            --  [1] v30_1 (copy)

            if arg44 then
                v30_1()
            end
        end)
        t_4.DPadUp.changed:connect(function(value_4) -- line: 791
            -- upvalues:
            --  [1] v30_1 (copy)

            if value_4 then
                v30_1()
            end
        end)
    end
    DH_Bind("Reload", function() -- line: 801
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v3 (copy)
        --  [3] T7b6e891cbad (copy)

        local v47 = MainModule_m.GunHold(v3)

        if v47 then
            T7b6e891cbad:FireServer("Reload", v47[1])
        end
    end, true, "Reload")
    t_4.R.changed:connect(function(arg48, _, _) -- line: 815
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v3 (copy)
        --  [3] T7b6e891cbad (copy)

        if not arg48 then
            return
        end

        local v48 = MainModule_m.GunHold(v3)

        if v48 then
            T7b6e891cbad:FireServer("Reload", v48[1])
        end
    end)
    t_4.ButtonX.changed:connect(function(value_5) -- line: 833
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v3 (copy)
        --  [3] T7b6e891cbad (copy)

        if not value_5 then
            return
        end

        local v49 = MainModule_m.GunHold(v3)

        if v49 then
            T7b6e891cbad:FireServer("Reload", v49[1])
        end
    end)

    local function BattleRoyaleWinner(arg52) -- line: 852
        -- upvalues:
        --  [1] Wowww (copy)
        --  [2] TweenService (copy)

        coroutine.wrap(function() -- line: 854
            -- upvalues:
            --  [1] arg52 (copy)
            --  [2] Wowww (ref)

            local Players_1 = game:GetService("Players"):GetUserThumbnailAsync(
                arg52.UserId,
                Enum.ThumbnailType.HeadShot,
                Enum.ThumbnailSize.Size352x352
            )
            Wowww.BattleRoyaleFFA.VictoryRoyale.Image = Players_1
        end)()
        Wowww.BattleRoyaleFFA.VictoryRoyale.Size = UDim2.new(0, 0, 0, 0)
        Wowww.BattleRoyaleFFA.VictoryRoyale.Visible = true
        Wowww.BattleRoyaleFFA.VictoryRoyale.Winner.Text = string.format(
            "%s (@%s)",
            arg52.DisplayName,
            arg52.Name
        )
        TweenService:Create(
            Wowww.BattleRoyaleFFA.VictoryRoyale,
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
        task.delay(15, function() -- line: 877
            -- upvalues:
            --  [1] TweenService (ref)
            --  [2] Wowww (ref)

            TweenService:Create(
                Wowww.BattleRoyaleFFA.VictoryRoyale,
                TweenInfo.new(5),
                { ImageTransparency = 1 }
            ):Play()
            TweenService:Create(
                Wowww.BattleRoyaleFFA.VictoryRoyale.Trophy,
                TweenInfo.new(5),
                { ImageTransparency = 1 }
            ):Play()
        end)
    end

    if MainModule_m.IsMobile() then
        Wowww.Crew.BottomLeft.Frame.MouseLock.Visible = true
        _G.UpdateAimed(false)
    end

    if UserInputService.GamepadEnabled then
        workspace.DescendantAdded:connect(function(descendant_6: Instance) -- line: 909
            if descendant_6.Name == "Blood_Decal" then
                descendant_6.Transparency = 1

                return
            end

            if descendant_6.Name == "BloodParticle" then
                descendant_6.Transparency = NumberSequence.new(1)
            end
        end)
    end

    do
        local t_12 = { timer = tick(), times = 0, disabling = false }
        LocalPlayer.Backpack.ChildAdded:connect(function(child_12: Instance) -- line: 939
            -- upvalues:
            --  [1] t_12 (copy)
            --  [2] StarterGui (copy)

            if child_12:IsA("Tool") then
                if tick() - t_12.timer < 0.2 then
                    t_12.times += 1
                else
                    t_12.times = 0
                end

                if t_12.times >= 4 and t_12.disabling == false then
                    t_12.disabling = true
                    task.delay(1, function() -- line: 959
                        -- upvalues:
                        --  [1] t_12 (ref)
                        --  [2] StarterGui (ref)

                        t_12.disabling = false
                        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
                    end)
                end

                t_12.timer = tick()
            end
        end)
    end
    Wowww.AmmoFrame.Visible = false
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
    BodyEffects["K.O"].Changed:Connect(function(arg55) -- line: 982
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] v3 (copy)
        --  [3] StarterGui (copy)

        if arg55 then
            CurrentCamera.CameraSubject = v3.UpperTorso
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

            return
        end

        CurrentCamera.CameraSubject = v3.Humanoid
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, true)
    end)
    local DataFolder = LocalPlayer:WaitForChild("DataFolder", math.huge)
    DataFolder:WaitForChild("Information", math.huge)
    do
        local Value = DataFolder:WaitForChild("Currency", math.huge).Value
        local v54 = 0

        local function DeltaText(arg56, arg57, arg58) -- line: 1006
            -- upvalues:
            --  [1] v54 (ref)
            --  [2] Wowww (copy)

            local MONEYDELTA_TextLabel = Instance.new("TextLabel")
            MONEYDELTA_TextLabel.Name = "MONEYDELTA"
            MONEYDELTA_TextLabel.Text = arg56
            MONEYDELTA_TextLabel.BackgroundTransparency = 1
            MONEYDELTA_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            local v55 = v54 * 28 + 40
            MONEYDELTA_TextLabel.Position = UDim2.new(0.5, 0, 0, v55)
            MONEYDELTA_TextLabel.TextColor3 = arg57
            MONEYDELTA_TextLabel.Size = UDim2.new(0, 50, 0, 50)
            local v56 = arg58 or Enum.Font.GothamBold
            MONEYDELTA_TextLabel.Font = v56
            MONEYDELTA_TextLabel.TextSize = 25
            MONEYDELTA_TextLabel.Parent = Wowww
            v54 += 1
            task.delay(0.3, function() -- line: 1020
                -- upvalues:
                --  [1] MONEYDELTA_TextLabel (copy)
                --  [2] v55 (copy)
                --  [3] v54 (ref)

                game:GetService("TweenService"):Create(
                    MONEYDELTA_TextLabel,
                    TweenInfo.new(1),
                    { Position = UDim2.new(0.5, 0, 0, v55 - 80), TextTransparency = 1 }
                ):Play()
                task.wait(1)
                MONEYDELTA_TextLabel:Destroy()
                v54 = math.max(0, v54 - 1)
            end)
        end

        _G.DH_DeltaText = DeltaText

        local function makeMoneyChangeGUI(arg59, arg60) -- line: 1032
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] DeltaText (copy)

            script.CurrencySound:Play()
            local v59

            if arg60 then
                v59 = if arg60 ~= "Armor" then Color3.fromRGB(95, 255, 87) else Color3.fromRGB(
                    0,
                    170,
                    255
                ) or Color3.fromRGB(95, 255, 87)
                arg59 = "Purchased"
            elseif arg59 > 0 then
                v59 = Color3.fromRGB(95, 255, 87)
                arg59 = "+ $" .. MainModule_m.AddComma(arg59)
            else
                v59 = Color3.fromRGB(194, 0, 0)
                arg59 = "- $" .. MainModule_m.AddComma((math.abs(arg59)))
            end

            DeltaText(arg59, v59, arg60 and Enum.Font.Gotham or Enum.Font.GothamBold)
        end

        LocalPlayer:WaitForChild("DataFolder", math.huge).Currency.Changed:connect(function() -- line: 1063
            -- upvalues:
            --  [1] Wowww (copy)
            --  [2] MainModule_m (copy)
            --  [3] LocalPlayer (copy)
            --  [4] Value (ref)
            --  [5] makeMoneyChangeGUI (copy)

            Wowww.MoneyText.Text = "$" .. MainModule_m.AddComma(
                LocalPlayer:WaitForChild("DataFolder", math.huge).Currency.Value
            )

            if Value ~= nil then
                makeMoneyChangeGUI(
                    LocalPlayer:WaitForChild("DataFolder", math.huge).Currency.Value - Value,
                    LocalPlayer:GetAttribute("ShopPurchaseType")
                )
            end

            Value = LocalPlayer:WaitForChild("DataFolder", math.huge).Currency.Value
        end)
    end
    Wowww.MoneyText.Text = "$" .. MainModule_m.AddComma(
        LocalPlayer:WaitForChild("DataFolder", math.huge).Currency.Value
    )

    local _ = function(arg61) --[[ formatSummerCoins ]] -- line: 1081
        -- upvalues:
        --  [1] MainModule_m (copy)

        return string.gsub(MainModule_m.AddComma(arg61), ",", " ")
    end

    do
        local SummerCoins = LocalPlayer:WaitForChild("DataFolder", math.huge):WaitForChild(
            "SummerCoins"
        )

        local function makeSummerChangeGUI(arg62) -- line: 1089
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] Wowww (copy)

            script.CurrencySound:Play()
            local color_2

            if arg62 > 0 then
                color_2 = Color3.fromRGB(95, 255, 87)
                arg62 = "+ NC " .. string.gsub(MainModule_m.AddComma(arg62), ",", " ")
            else
                color_2 = Color3.fromRGB(194, 0, 0)
                local absoluteValue_1 = math.abs(arg62)
                arg62 = "- NC " .. string.gsub(MainModule_m.AddComma(absoluteValue_1), ",", " ")
            end

            local TextLabel_1 = Instance.new("TextLabel")
            TextLabel_1.Name = "SUMMERDELTA"
            TextLabel_1.Text = arg62
            TextLabel_1.BackgroundTransparency = 1
            TextLabel_1.AnchorPoint = Vector2.new(0.5, 0.5)
            TextLabel_1.Position = UDim2.new(0.5, 0, 0, 70)
            TextLabel_1.TextColor3 = color_2
            TextLabel_1.Size = UDim2.new(0, 50, 0, 50)
            TextLabel_1.Font = Enum.Font.GothamBold
            TextLabel_1.TextSize = 25
            TextLabel_1.Parent = Wowww
            task.delay(0.3, function() -- line: 1131
                -- upvalues:
                --  [1] TextLabel_1 (copy)

                game:GetService("TweenService"):Create(
                    TextLabel_1,
                    TweenInfo.new(1),
                    { Position = UDim2.new(0.5, 0, 0, -10), TextTransparency = 1 }
                ):Play()
                task.wait(1)
                TextLabel_1:Destroy()
            end)
        end

        local Value_1 = SummerCoins.Value
        SummerCoins.Changed:connect(function() -- line: 1151
            -- upvalues:
            --  [1] Wowww (copy)
            --  [2] SummerCoins (copy)
            --  [3] MainModule_m (copy)
            --  [4] Value_1 (ref)
            --  [5] makeSummerChangeGUI (copy)

            Wowww.NC.Text = "NC - " .. string.gsub(
                MainModule_m.AddComma(SummerCoins.Value),
                ",",
                " "
            )

            if Value_1 ~= nil then
                makeSummerChangeGUI(SummerCoins.Value - Value_1)
            end

            Value_1 = SummerCoins.Value
        end)
        Wowww.NC.Text = "NC - " .. string.gsub(MainModule_m.AddComma(SummerCoins.Value), ",", " ")
    end
    BodyEffects:WaitForChild("GunShotChanges")
    BodyEffects.GunShotChanges.Changed:connect(function() -- line: 1169
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v3 (copy)
        --  [3] animationTrack_2 (copy)
        --  [4] animationTrack_3 (copy)

        local v67 = MainModule_m.GunHold(v3)

        if v67 == nil or v67 == false then
            return
        end

        local v68 = if v67 and v67[1] and (not v67[1]:FindFirstChild("Ammo") or v67[1].Ammo.Value <= 0) then false else true

        if v67[1].Name == "[Flamethrower]" then
            return
        end

        if
            _G.Aimed
            or v67[1].Name == "[Shotgun]"
            or v67[1].Name == "[Rifle]"
            or v67[1].Name == "[TacticalShotgun]"
            or v67[1].Name == "[AR]"
            or v67[1].Name == "[AUG]"
            or v67[1].Name == "[AK47]"
            or v67[1].Name == "[Scar]"
            or v67[1].Name == "[LMG]"
            or v67[1].Name == "[SilencerAR]"
        then
            if v68 then
                if v67[1].Name ~= "[Minigun]" then
                    animationTrack_2:Play()
                end

                return
            end
        elseif v68 and v67[1].Name ~= "[Minigun]" then
            animationTrack_3:Play(0.100000001, 1, 1.25)
        end
    end)

    function ReplicatedStorage.Replicated.Game.Modules.RemoteFunction.RemoteFunction.OnClientInvoke(
        arg63,
        ...
    ) -- line: 1223
        -- upvalues:
        --  [1] MainModule_m (copy)
        --  [2] v3 (copy)
        --  [3] mouse (copy)
        --  [4] animationTrack_2 (copy)
        --  [5] animationTrack_3 (copy)
        --  [6] Wowww (copy)

        local v70

        if arg63 == "Aim" then
            local v69
            v69, v70 = ...
            local v71 = MainModule_m.GunHold(v3)

            if v71 == nil or v71 == false then
                return
            end

            local v72 = if v71 and v71[1] and (not v71[1]:FindFirstChild("Ammo") or v71[1].Ammo.Value <= 0) then false else true
            local Unit

            if _G.Aimed or v71[1].Name == "[Shotgun]" or v71[1].Name == "[Rifle]" or v71[1].Name == "[AR]" then
                Unit = (mouse.Hit.p - v69).unit

                if v72 then
                    animationTrack_2:Play()
                end
            else
                local P = mouse.Hit.p
                local v74 = math.random() > 0.5 and math.random() or math.random() * -1
                Unit = (P + Vector3.new(0, v74, 0) - v69).unit

                if v72 then
                    animationTrack_3:Play(0.100000001, 1, 1.25)
                end
            end

            if _G.GUN_COMBAT_TOGGLE then
                if v70 ~= true then
                    for _, val_3 in pairs(workspace.Players:GetChildren()) do
                        if
                            val_3 ~= v3
                            and val_3:FindFirstChild("Humanoid")
                            and val_3.Humanoid.Health > 0
                            and val_3:FindFirstChild("UpperTorso")
                            and (val_3.UpperTorso.Position - v3.UpperTorso.Position).magnitude < 5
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
            if arg63 == "MOUSETARGET" then
                local Target = mouse.Target
                v70 = Target

                if v70 then
                    v70 = Target:FindFirstAncestorOfClass("Model")
                end

                local v76

                if v70 then
                    v76 = game:GetService("Players"):GetPlayerFromCharacter(v70) or nil
                else
                    v76 = nil
                end

                return v76
            end

            if arg63 == "MOUSEPOS" then
                return mouse.Hit.p
            end

            if arg63 == "CLOSECOMBAT" then
                v70 = workspace.Players

                for _, val_4 in pairs(v70:GetChildren()) do
                    if
                        val_4 ~= v3
                        and val_4:FindFirstChild("Humanoid")
                        and val_4.Humanoid.Health > 0
                        and val_4:FindFirstChild("UpperTorso")
                        and (val_4.UpperTorso.Position - v3.UpperTorso.Position).magnitude < 5
                    then
                        return true
                    end
                end

                return false
            end

            if arg63 ~= "LOCK_PICK" then
                if arg63 == "Join/Leave" then
                    local AreYouSure = Wowww.AreYouSure
                    AreYouSure.Visible = true
                    local v79 = nil
                    local v80 = AreYouSure.TextButton2.Activated:connect(function() -- line: 1350
                        -- upvalues:
                        --  [1] v79 (ref)

                        v79 = false
                    end)

                    repeat
                        task.wait()
                    until v79 ~= nil

                    AreYouSure.TextButton.Activated:connect(function() -- line: 1368
                        -- upvalues:
                        --  [1] v79 (ref)

                        v79 = true
                    end):disconnect()
                    v80:disconnect()
                    AreYouSure.Visible = false

                    return nil
                end

                return
            else
                local LockPick = Wowww.LockPick
                LockPick.Visible = true
                local v82 = false
                local v83 = nil
                v83 = mouse.Button1Down:connect(function() -- line: 1396
                    -- upvalues:
                    --  [1] v82 (ref)
                    --  [2] v83 (ref)

                    v82 = true
                    v83:disconnect()
                end)
                local v84 = 0

                while v82 == false do
                    v84 += 0.01
                    local v85 = v84 % 1
                    v84 = if not (v85 > 0.3) then v84 else if not (v85 < 0.7) then v84 else v84 + 0.01
                    LockPick.Green.Position = UDim2.new(v84 % 1, 0, 0.5, 0)
                    game:GetService("RunService").Heartbeat:wait()
                end

                local v86 = v84 % 1
                LockPick.Visible = false

                if v86 > 0.4 and v86 < 0.6 then
                    return true
                end

                return false
            end
        end
    end

    CurrentCamera:ClearAllChildren()
    local animationTrack_6 = v3.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.Replicated.Animations.ClientAnimations.Bicycling
    )
    local animationTrack_7 = v3.Humanoid.Animator:LoadAnimation(
        ReplicatedStorage.Replicated.Animations.ClientAnimations.CartRide
    )
    T7b6e891cbad:FireServer("IS_MOBILE", MainModule_m.IsMobile())

    if _G.updateFerrisWheel == nil then
        _G.updateFerrisWheel = false
        _G.updateBullAnimation = false
    end

    for _, child_1 in pairs(workspace.Ignored.Shop:GetChildren()) do
        if child_1:FindFirstChild("Highlight") then
            child_1.Highlight:Destroy()
        end

        if child_1:FindFirstChild("ClickDetector") then
            local ClickDetector = child_1.ClickDetector
            ClickDetector.MouseHoverEnter:Connect(function() -- line: 1469
                -- upvalues:
                --  [1] child_1 (copy)

                local Highlight = Instance.new("Highlight", child_1)
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
                Highlight.FillTransparency = 1
                Highlight.OutlineTransparency = 1
                Highlight.OutlineColor = Color3.fromRGB(0)
            end)
            ClickDetector.MouseHoverLeave:Connect(function() -- line: 1483
                -- upvalues:
                --  [1] child_1 (copy)

                if child_1:FindFirstChild("Highlight") then
                    child_1.Highlight:Destroy()
                end
            end)
        end
    end

    local _ = { "19323823", "19323854" }
    local _ = { "19003948", "19003957", "19003971", "19003978", "19003982", "19003990", "19003998" }
    do
        local t_17 = {}

        function diddy(...) -- line: 1505
            local v88 = ...
            local v89 = if type(v88) == "table" then v88 or { v88 } else { v88 }
            local v90

            if v89[1] then
                if v89[2] then
                    v88 = tostring(v89[1]) .. ": " .. tostring(v89[2])

                    if not v88 then
                        v90 = v89[1] or v89[2] or ""
                        v88 = tostring(v90)
                    end
                else
                    v90 = v89[1] or v89[2] or ""
                    v88 = tostring(v90)
                end
            else
                v90 = v89[1] or v89[2] or ""
                v88 = tostring(v90)
            end

            if v88 ~= "" then
                _G.Notification(v88, 3.5)
            end
        end

        T7b6e891cbad.OnClientEvent:connect(function(arg64, ...) -- line: 1519
            -- upvalues:
            --  [1] Wowww (copy)
            --  [2] LocalPlayer (copy)
            --  [3] T7b6e891cbad (copy)
            --  [4] ReplicatedStorage (copy)
            --  [5] RunService (copy)
            --  [6] v3 (copy)
            --  [7] CurrentCamera (copy)
            --  [8] GunHandler_m (copy)
            --  [9] BattleRoyaleWinner (copy)
            --  [10] t_17 (copy)
            --  [11] animationTrack_7 (copy)
            --  [12] animationTrack_6 (copy)
            --  [13] MainModule_m (copy)

            if arg64 == "diddy" then
                diddy(...)
            end

            if arg64 == "KILLED" then
                local Killed = Wowww.Killed
                Killed.TextLabel.Text = "Killed " .. ...
                game:GetService("TweenService"):Create(
                    Killed,
                    TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                    { BackgroundTransparency = 1 }
                ):Play()
                task.wait(5)
                Killed.Visible = false
            end

            if arg64 == "HitMarker" then
                if game.ReplicatedStorage.Replicated.Game.ClientSettings.VIEWHIT.Value == false then
                    return
                end

                local DataFolder_1 = LocalPlayer:FindFirstChild("DataFolder")
                local v92 = DataFolder_1

                if v92 then
                    v92 = DataFolder_1:FindFirstChild("Information")

                    if v92 then
                        v92 = DataFolder_1.Information:FindFirstChild("HitMarkerTick")
                    end
                end

                if not v92 or not v92.Value then
                    local Jezo2woke = game.ReplicatedStorage.Replicated.Game:FindFirstChild(
                        "@_Jezo2woke"
                    )
                    local v93 = Jezo2woke

                    if v93 then
                        v93 = Jezo2woke:FindFirstChild("Sounds")

                        if v93 then
                            v93 = Jezo2woke.Sounds:FindFirstChild("HitMarker")
                        end
                    end

                    if v93 then
                        game:GetService("SoundService"):PlayLocalSound(v93)
                    else
                        script.meow:Play()
                    end
                end

                for _, child_2 in Wowww.Aim.HitMarker:GetChildren() do
                    child_2.BackgroundTransparency = 0
                    game.TweenService:Create(
                        child_2,
                        TweenInfo.new(0.5),
                        { BackgroundTransparency = 1 }
                    ):Play()
                end
            end

            if arg64 == "DROPCASHALL" then
                T7b6e891cbad:FireServer("DROP_CASH_ALL")
            end

            if arg64 == "MSG" and nil == nil then
                local StormMoving = Wowww.StormMoving
                StormMoving.Visible = true
                local TweenService_6 = game:GetService("TweenService")
                local tweenInfo_13 = TweenInfo.new(1, Enum.EasingStyle.Linear)
                local t_18 = { Position = nil }
                local New_2 = UDim2.new(0.8, 0, 0)
                t_18.Position = New_2
                TweenService_6 = TweenService_6:Create(StormMoving, tweenInfo_13, t_18)
                TweenService_6:Play()
                local v96 = 4

                repeat
                    task.wait(1)
                    v96 -= 1
                    StormMoving.TextLabel.Text = "Storm is moving in " .. v96 .. " seconds..."
                until v96 == 0

                local TweenService_7 = game:GetService("TweenService")
                local tweenInfo_14 = TweenInfo.new(0.5, Enum.EasingStyle.Linear)
                local t_19 = { Position = nil }
                local New_3 = UDim2.new(0.976, 0, 0)
                t_19.Position = New_3
                TweenService_7:Create(StormMoving, tweenInfo_14, t_19):Play()
                task.wait(0.5)
                StormMoving.Visible = false
                StormMoving.Position = UDim2.new(0.976, 0, 0)
            end

            if arg64 == "ReportSent" then
                _G.Notification("Report Sent!", 0.7)

                return
            end

            if arg64 == "Shout" then
                local TextLabel_4 = Instance.new("TextLabel")
                local New_4 = UDim2.new(1, 0, 1, 0)
                TextLabel_4.Size = New_4
                local New_5 = Color3.new(0.192157, 0.192157, 0.192157)
                TextLabel_4.BackgroundColor3 = New_5
                TextLabel_4.BackgroundTransparency = 0
                TextLabel_4.Text = ...
                local New_6 = Color3.new(0.956863, 0.956863, 0.956863)
                TextLabel_4.TextColor3 = New_6
                TextLabel_4.TextStrokeTransparency = 0
                local New_7 = Color3.new(0.184314, 0.184314, 0.184314)
                TextLabel_4.TextStrokeColor3 = New_7
                TextLabel_4.TextSize = 30
                TextLabel_4.ZIndex = 10
                TextLabel_4.Font = Enum.Font.Oswald
                local Notified_1 = Wowww.Notified
                TextLabel_4.Parent = Notified_1
                task.wait(1.6)
                game:GetService("TweenService"):Create(
                    TextLabel_4,
                    TweenInfo.new(2, Enum.EasingStyle.Linear),
                    { TextTransparency = 1, TextStrokeTransparency = 1 }
                ):Play()
                task.wait(2)
                TextLabel_4:Destroy()

                return
            end

            local Position_2
            local v115, v116

            if arg64 == "ShotFrom" then
                local DamageIndicator = game.Players.LocalPlayer.DataFolder.Information:FindFirstChild(
                    "DamageIndicator"
                )

                if DamageIndicator then
                    if DamageIndicator.Value == false then
                        return
                    end
                end

                v115 = ...
                v116 = ReplicatedStorage.DMGIndicator:Clone()
                v116.Parent = Wowww.DamageIndicator
                v116.Visible = true

                for index = 0, 1, 0.01 do
                    RunService.Heartbeat:wait()
                    Position_2 = v3.LowerTorso.Position
                    local Unit_1 = (v115 - Position_2).unit
                    local New_8 = CFrame.new(Position_2):toObjectSpace(CurrentCamera.CFrame).p.unit
                    local degrees = math.deg((math.atan2(Unit_1.x, -Unit_1.z)))
                    v116.Rotation = degrees + math.deg((math.atan2(New_8.x, New_8.z)))
                    v116.ImageTransparency = index
                end

                v116:Destroy()

                return
            end

            if arg64 == "ClientBullet" then
                local v119, v120, v121
                v115, v116, v119, v120, v121, Position_2 = ...

                if v115 == v3 then
                    return
                end

                local v123 = nil
                pcall(function() -- line: 1728
                    -- upvalues:
                    --  [1] v115 (copy)
                    --  [2] v116 (copy)
                    --  [3] v123 (ref)

                    local playerFromCharacter = game.Players:GetPlayerFromCharacter(v115)
                    local v124 = v116

                    if v124 then
                        v124 = v116.Parent and v116.Parent.Name
                    end

                    local v125 = playerFromCharacter

                    if v125 then
                        v125 = playerFromCharacter:FindFirstChild("DataFolder")

                        if v125 then
                            v125 = playerFromCharacter.DataFolder.Information:FindFirstChild(
                                "EquipSkins"
                            )
                        end
                    end

                    if not v125 or not v124 then
                        return
                    end

                    local decodedValue = game:GetService("HttpService"):JSONDecode(v125.Value)
                    v125 = decodedValue["[Bullet Colors]@" .. v124]

                    if v125 == nil then
                        v125 = decodedValue["[Bullet Colors]"]
                    end

                    v124 = v125 and require(
                        game.ReplicatedStorage.Replicated.Game.Modules.SkinModules
                    )["[Bullet Colors]"][v125]
                    v125 = v124

                    if v125 then
                        v125 = v124.BorderColor
                    end

                    if v125 then
                        v123 = typeof(v125[2]) == "ColorSequence" and v125[2] or v125[1]
                    end
                end)
                GunHandler_m.Shoot(
                    {
                        Shooter = v115,
                        BeamColor = v123,
                        AimPosition = v120,
                        Hit = v121,
                        Normal = Position_2,
                        Handle = v116,
                        ForcedOrigin = v119
                    }
                )

                return
            else
                local v129, v130, v134

                if arg64 == "ShootingRecoil" then
                    v129 = if not (math.random() > 0.5) then -0.008726646259971648 else 0.008726646259971648
                    v130 = CurrentCamera
                    v134 = CurrentCamera.CFrame * CFrame.Angles(0.004363323129985824, v129 * 0.5, 0)
                    v130.CFrame = v134

                    return
                end

                if arg64 == "FerrisWheelUPDATE" then
                    v129, v130, v134 = ...
                    task.spawn(function() -- line: 1779
                        -- upvalues:
                        --  [1] v129 (copy)
                        --  [2] v130 (copy)
                        --  [3] v134 (copy)

                        if _G.updateFerrisWheel == false then
                            _G.updateFerrisWheel = true
                            local Wheel = v129:WaitForChild("Wheel")
                            local Center = Wheel:WaitForChild("Center")

                            for _, val_5 in pairs(Wheel:GetDescendants()) do
                                if val_5:IsA("BasePart") and val_5 ~= Center then
                                    val_5.Anchored = false
                                end
                            end

                            local t_21 = {}

                            for _, val_6 in pairs(Wheel:GetDescendants()) do
                                if val_6:IsA("RopeConstraint") then
                                    table.insert(t_21, { val_6.Attachment0, val_6.Attachment1 })
                                end
                            end

                            _G.updateFerrisWheel = t_21
                        else
                            while true do
                                if _G.updateFerrisWheel ~= true then
                                    break
                                end

                                task.wait()
                            end
                        end

                        v129.Wheel.Center.CFrame = v130 * CFrame.Angles(-1.5707963267948966, 0, 0)
                        game:GetService("TweenService"):Create(
                            v129.Wheel.Center,
                            TweenInfo.new(v134, Enum.EasingStyle.Linear),
                            { CFrame = v130 }
                        ):Play()
                        local v138 = v129.Wheel.Center:GetPropertyChangedSignal("CFrame"):connect(
                            function() -- line: 1831
                                for _, val_7 in pairs(_G.updateFerrisWheel) do
                                    local _ = val_7[1].WorldPosition
                                    local Parent = val_7[2].Parent.Parent.Parent
                                    local New_9 = CFrame.new
                                    local P_1 = (val_7[1].Parent.CFrame * CFrame.new(
                                        val_7[1].Position
                                    )).p
                                    local v141 = New_9(
                                        P_1,
                                        (val_7[1].Parent.CFrame * CFrame.new(val_7[1].Position) - Vector3.new(0, 1, 0)).p
                                    )
                                    Parent:SetPrimaryPartCFrame(
                                        v141 * CFrame.Angles(
                                            1.5707963267948966,
                                            1.5707963267948966,
                                            0
                                        )
                                    )
                                end
                            end
                        )
                        task.wait(v134)
                        v138:Disconnect()
                    end)

                    return
                end

                if arg64 == "BullAnimationSteering" then
                    v129, v130, v134 = ...
                    local BullControls = Wowww.BullControls
                    BullControls.Visible = true

                    if v129 == 1 then
                        BullControls.Up.ImageColor3 = Color3.new(1, 0, 0)
                        BullControls.Down.ImageColor3 = Color3.new(0, 0, 0)
                    elseif v129 == -1 then
                        BullControls.Up.ImageColor3 = Color3.new(0, 0, 0)
                        BullControls.Down.ImageColor3 = Color3.new(1, 0, 0)
                    else
                        BullControls.Up.ImageColor3 = Color3.new(0, 0, 0)
                        BullControls.Down.ImageColor3 = Color3.new(0, 0, 0)
                    end

                    if v130 == 1 then
                        BullControls.Right.ImageColor3 = Color3.new(1, 0, 0)
                        BullControls.Left.ImageColor3 = Color3.new(0, 0, 0)
                    elseif v130 == -1 then
                        BullControls.Right.ImageColor3 = Color3.new(0, 0, 0)
                        BullControls.Left.ImageColor3 = Color3.new(1, 0, 0)
                    else
                        BullControls.Right.ImageColor3 = Color3.new(0, 0, 0)
                        BullControls.Left.ImageColor3 = Color3.new(0, 0, 0)
                    end

                    if v134.Throttle == 1 then
                        local TweenService_12 = game:GetService("TweenService")
                        TweenService_12:Create(
                            BullControls.Up,
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                            { Position = UDim2.new(0.5, 0, 0, -10) }
                        ):Play()
                    elseif v134.Throttle == -1 then
                        local TweenService_13 = game:GetService("TweenService")
                        TweenService_13:Create(
                            BullControls.Down,
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                            { Position = UDim2.new(0.5, 0, 1, 10) }
                        ):Play()
                    else
                        local TweenService_14 = game:GetService("TweenService")
                        TweenService_14:Create(
                            BullControls.Up,
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                            { Position = UDim2.new(0.5, 0, 0, 0) }
                        ):Play()
                        local TweenService_15 = game:GetService("TweenService")
                        TweenService_15:Create(
                            BullControls.Down,
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                            { Position = UDim2.new(0.5, 0, 1, 0) }
                        ):Play()
                    end

                    if v134.Steer == 1 then
                        local TweenService_16 = game:GetService("TweenService")
                        TweenService_16:Create(
                            BullControls.Right,
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                            { Position = UDim2.new(1, 10, 0.5, 0) }
                        ):Play()
                    elseif v134.Steer == -1 then
                        local TweenService_17 = game:GetService("TweenService")
                        TweenService_17:Create(
                            BullControls.Left,
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                            { Position = UDim2.new(0, -10, 0.5, 0) }
                        ):Play()
                    else
                        local TweenService_18 = game:GetService("TweenService")
                        TweenService_18:Create(
                            BullControls.Right,
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                            { Position = UDim2.new(1, 0, 0.5, 0) }
                        ):Play()
                        local TweenService_19 = game:GetService("TweenService")
                        TweenService_19:Create(
                            BullControls.Left,
                            TweenInfo.new(0.1, Enum.EasingStyle.Linear),
                            { Position = UDim2.new(0, 0, 0.5, 0) }
                        ):Play()
                    end

                    if _G.updateBullAnimation == false then
                        _G.updateBullAnimation = true

                        repeat
                            task.wait(0.1)
                        until game.Players.LocalPlayer.Character.Humanoid.Sit == false

                        _G.updateBullAnimation = false
                        BullControls.Visible = false

                        return
                    end
                elseif arg64 == "GhostVisible" then
                    if _G.Halloween ~= true then
                        return
                    end

                    v129, v130 = ...

                    if v129 == v3.Name then
                        return
                    end

                    local v185 = ReplicatedStorage.OctoberS:Clone()
                    local New_18 = CFrame.new(v130)
                    local Angles = CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0)
                    v185:SetPrimaryPartCFrame(New_18 * Angles)
                    local t_32 = {}

                    for _, val_8 in pairs(v185:GetDescendants()) do
                        if val_8:IsA("BasePart") then
                            table.insert(t_32, { val_8, val_8.Transparency })
                            val_8.Transparency = 1
                            val_8.CanCollide = false
                            val_8.Anchored = true
                        end
                    end

                    local t_34 = {
                        "rbxassetid://6552916415",
                        "rbxassetid://3061643137",
                        "rbxassetid://1586343289",
                        "rbxassetid://2094629128"
                    }
                    local ContentProvider = game:GetService("ContentProvider")
                    local v189 = #t_34
                    ContentProvider:PreloadAsync(t_34, function() -- line: 2035
                        -- upvalues:
                        --  [1] v189 (ref)

                        v189 -= 1
                    end)

                    repeat
                        task.wait(0.03)
                    until v189 <= 0

                    local v190 = false
                    v185.Ghost.PrimaryPart.Touched:connect(function(otherPart: BasePart) -- line: 2055
                        -- upvalues:
                        --  [1] v190 (ref)
                        --  [2] v3 (ref)
                        --  [3] t_32 (copy)
                        --  [4] v185 (copy)
                        --  [5] ReplicatedStorage (ref)
                        --  [6] t_34 (copy)
                        --  [7] Wowww (ref)

                        if v190 == false and otherPart:IsDescendantOf(v3) then
                            v190 = true

                            for _, val_9 in pairs(t_32) do
                                val_9[1].Transparency = val_9[2]

                                if val_9[1].Name == "CONE" then
                                    game:GetService("TweenService"):Create(
                                        val_9[1],
                                        TweenInfo.new(15, Enum.EasingStyle.Linear),
                                        {
                                            Size = val_9[1].Size * Vector3.new(0, 1, 0),
                                            Transparency = 1
                                        }
                                    ):Play()
                                else
                                    game:GetService("TweenService"):Create(
                                        val_9[1],
                                        TweenInfo.new(10, Enum.EasingStyle.Linear),
                                        {
                                            CFrame = val_9[1].CFrame + Vector3.new(0, 50, 0),
                                            Transparency = 1
                                        }
                                    ):Play()
                                end
                            end

                            game:GetService("Debris"):AddItem(v185, 20)
                            ReplicatedStorage.OctoberS["INITIALJS" .. math.random(1, 3)]:Play()
                            local ImageLabel = Instance.new("ImageLabel")
                            ImageLabel.Image = t_34[math.random(#t_34)]
                            ImageLabel.BackgroundTransparency = 1
                            ImageLabel.Size = UDim2.new(1, 0, 1, 0)
                            ImageLabel.Parent = Wowww
                            task.wait(0.5)
                            game:GetService("TweenService"):Create(
                                ImageLabel,
                                TweenInfo.new(1, Enum.EasingStyle.Bounce),
                                { ImageTransparency = 1 }
                            ):Play()
                            game:GetService("Debris"):AddItem(ImageLabel, 1)
                            task.wait(0.5)
                        end
                    end)
                    v185.Parent = workspace.Ignored
                    game:GetService("Debris"):AddItem(v185, 120)

                    return
                else
                    if arg64 == "UPDATEBRWINNER" then
                        BattleRoyaleWinner(...)

                        return
                    end

                    if arg64 == "FLAG_LOCATION" then
                        local v194 = ...

                        if _G.FLAGLOCATION == nil then
                            _G.FLAGLOCATION = {}
                        end

                        if _G.FLAGLOCATION[v194] ~= true then
                            local FLAGLOCATION = _G.FLAGLOCATION
                            FLAGLOCATION[v194] = true
                            local Main_2

                            repeat
                                if (v3.HumanoidRootPart.Position - v194.Main.Position).magnitude > 0 then
                                    local v204 = ReplicatedStorage.DotGui:Clone()
                                    local Dot = v204.Dot
                                    local Wedge = v194.Wedge.Color
                                    Dot.ImageColor3 = Wedge
                                    v204.Enabled = true
                                    v204.Active = true
                                    v204.Parent = v194.Main
                                    local v207 = game:GetService("TweenService")
                                    local tweenInfo_19 = TweenInfo.new(1, Enum.EasingStyle.Linear)
                                    local t_38 = { Size = nil }
                                    local New_19 = UDim2.new(0, 1, 0, 1)
                                    t_38.Size = New_19
                                    v207 = v207:Create(v204, tweenInfo_19, t_38)
                                    v207:Play()
                                    game:GetService("Debris"):AddItem(v204, 1)
                                end

                                task.wait(1.5)
                                Main_2 = v194.Main.Anchored
                            until Main_2 == true

                            local FLAGLOCATION_1 = _G.FLAGLOCATION
                            FLAGLOCATION_1[v194] = false

                            return
                        end
                    elseif arg64 == "UPDATEBRFFA" then
                        local v213 = ...

                        if tonumber(v213) then
                            local v215 = Wowww.BattleRoyaleFFA.Teams:FindFirstChild(v213)

                            if v215 then
                                t_17[v213] = t_17[v213] and 0
                                t_17[v213] = t_17[v213] + 1
                                v215.KillText.Text = t_17[v213] .. " Kills"

                                return
                            end
                        end
                    else
                        local v223

                        if arg64 == "BAGGED" then
                            v223 = Instance.new("TextLabel")
                            local New_20 = Vector2.new(0.5, 0)
                            v223.AnchorPoint = New_20
                            local New_21 = UDim2.new(0.5, 0, 0.5, 0)
                            v223.Position = New_21
                            v223.BackgroundTransparency = 1
                            v223.Text = ... .. " bagged you"
                            local New_22 = Color3.new(1, 0, 0)
                            v223.TextColor3 = New_22
                            v223.TextSize = 35
                            v223.Font = Enum.Font.SourceSans
                            v223.Parent = Wowww
                            task.wait(1)
                            game:GetService("TweenService"):Create(
                                v223,
                                TweenInfo.new(1, Enum.EasingStyle.Linear),
                                { TextTransparency = 1 }
                            ):Play()
                            task.wait(1)
                            v223:Destroy()

                            return
                        end

                        local v242

                        if arg64 == "Notified" then
                            if _G.Notification then
                                v242 = ...
                                _G.Notification(v242)
                            end

                            return
                        end

                        if arg64 == "ExplodeRadius" then
                            v223, v242 = ...

                            for _ = 1, 15, 1 do
                                if v242 >= (v3.LowerTorso.Position - v223).magnitude then
                                    local v248 = (1 - (v3.LowerTorso.Position - v223).magnitude / v242) * 2
                                    local Humanoid_1 = v3.Humanoid
                                    local v250 = v248 * math.random()
                                    local v251 = v248 * math.random()
                                    local New_23 = Vector3.new(v250, v251, v248 * math.random())
                                    Humanoid_1.CameraOffset = New_23
                                end

                                task.wait()
                            end

                            local Humanoid_2 = v3.Humanoid
                            Humanoid_2.CameraOffset = Vector3.new(0, 0, 0)

                            return
                        end

                        if arg64 == "CartRide" then
                            local SeatPart = v3.Humanoid.SeatPart

                            if SeatPart then
                                if SeatPart:IsA("VehicleSeat") then
                                    if SeatPart.Parent:FindFirstChild("RTWheel") then
                                        animationTrack_7:Play(0.100000001, 1, 0)

                                        while true do
                                            if v3.Humanoid.SeatPart ~= SeatPart then
                                                break
                                            end

                                            if SeatPart.Throttle == 1 then
                                                animationTrack_7:AdjustSpeed(1)
                                            elseif SeatPart.Throttle == -1 then
                                                animationTrack_7:AdjustSpeed(-1)
                                            else
                                                animationTrack_7:AdjustSpeed(0)
                                            end

                                            RunService.Heartbeat:wait()
                                        end

                                        animationTrack_7:Stop()

                                        return
                                    end
                                end
                            end
                        else
                            local SeatPart_1

                            if arg64 == "Bicycling" then
                                SeatPart_1 = v3.Humanoid.SeatPart

                                if SeatPart_1 then
                                    if SeatPart_1:IsA("VehicleSeat") then
                                        if SeatPart_1.Parent:FindFirstChild("BikeModel") then
                                            animationTrack_6:Play(0.100000001, 1, 0)

                                            while true do
                                                if v3.Humanoid.SeatPart ~= SeatPart_1 then
                                                    break
                                                end

                                                if SeatPart_1.Throttle == 1 then
                                                    animationTrack_6:AdjustSpeed(1)
                                                elseif SeatPart_1.Throttle == -1 then
                                                    animationTrack_6:AdjustSpeed(-1)
                                                else
                                                    animationTrack_6:AdjustSpeed(0)
                                                end

                                                RunService.Heartbeat:wait()
                                            end

                                            animationTrack_6:Stop()

                                            return
                                        end
                                    end
                                end
                            else
                                local Highlight_4
                                local v281

                                if arg64 == "AddHighlightToItem" then
                                    SeatPart_1, v281 = ...

                                    if SeatPart_1 then
                                        if v281:FindFirstChild("Highlight") then
                                            v281.Highlight:Destroy()
                                        end

                                        local New_24 = Instance.new("Highlight")
                                        local FromRGB = Color3.fromRGB(255, 255, 255)
                                        New_24.OutlineColor = FromRGB
                                        New_24.Adornee = v281
                                        New_24.FillTransparency = 1
                                        New_24.OutlineTransparency = 1
                                        New_24.Parent = v281
                                        game:GetService("TweenService"):Create(
                                            New_24,
                                            TweenInfo.new(0.1),
                                            { OutlineTransparency = 0 }
                                        ):Play()

                                        return
                                    end

                                    if v281:FindFirstChild("Highlight") then
                                        Highlight_4 = v281.Highlight
                                        local tween = game:GetService("TweenService"):Create(
                                            Highlight_4,
                                            TweenInfo.new(0.2),
                                            { OutlineTransparency = 1 }
                                        )
                                        tween:Play()
                                        tween.Completed:Wait()
                                        Highlight_4:Destroy()

                                        return
                                    end
                                end

                                if arg64 == "AddSelectionToItem" then
                                    Highlight_4, v281 = ...

                                    if Highlight_4 then
                                        if v281:FindFirstChild("SelectionBox") == nil then
                                            local New_26 = Instance.new("SelectionBox")
                                            New_26.Name = "SelectionBox"
                                            New_26.LineThickness = 0.02
                                            local Green_1 = BrickColor.Green().Color
                                            New_26.Color3 = Green_1
                                            New_26.SurfaceTransparency = 0.75
                                            local Green_2 = BrickColor.Green().Color
                                            New_26.SurfaceColor3 = Green_2
                                            New_26.Adornee = v281
                                            New_26.Parent = v281
                                            local New_27 = Instance.new("BillboardGui")
                                            New_27.Name = "BillboardGui"
                                            New_27.AlwaysOnTop = true
                                            local New_28 = UDim2.new(3, 0, 3, 0)
                                            New_27.Size = New_28
                                            local New_29 = Instance.new("TextLabel")
                                            New_29.BackgroundTransparency = 1
                                            New_29.TextScaled = true
                                            New_29.Size = UDim2.new(1, 0, 1, 0)
                                            local v302 = MainModule_m.AddComma(v281.Price.Value)
                                            New_29.Text = "$" .. v302
                                            New_29.Font = Enum.Font.GothamBold
                                            New_29.TextStrokeColor3 = Color3.new(0, 0, 0)
                                            New_29.TextStrokeTransparency = 0
                                            New_29.TextColor3 = BrickColor.Green().Color
                                            New_29.Parent = New_27
                                            New_27.Parent = v281

                                            return
                                        end
                                    elseif v281.FindFirstChild(v281, "SelectionBox") then
                                        local SelectionBox_1 = v281.SelectionBox
                                        SelectionBox_1.Destroy(SelectionBox_1)
                                        local BillboardGui = v281.BillboardGui
                                        BillboardGui.Destroy(BillboardGui)

                                        return
                                    end
                                elseif arg64 == "SelectionBoxAdd" then
                                    Highlight_4, v281 = ...
                                    local v306

                                    if v281 then
                                        v306 = Highlight_4.FindFirstChild(
                                            Highlight_4,
                                            "SelectionBox"
                                        )

                                        if v306 == nil then
                                            v306 = false

                                            if Highlight_4.Parent.Name ~= "Apartment" then
                                                v306 = true
                                                local New_30 = Instance.new("BillboardGui")
                                                New_30.Name = "BillboardGui"
                                                New_30.AlwaysOnTop = true
                                                New_30.Size = UDim2.new(3, 0, 3, 0)
                                                local TextLabel_2 = Instance.new("TextLabel")
                                                TextLabel_2.BackgroundTransparency = 1
                                                TextLabel_2.TextScaled = true
                                                TextLabel_2.Size = UDim2.new(1, 0, 1, 0)
                                                local Parent_4 = Highlight_4.Parent.Name
                                                TextLabel_2.Text = Parent_4 .. "'s House"
                                                TextLabel_2.Font = Enum.Font.SourceSansItalic
                                                TextLabel_2.TextColor3 = Color3.new(1, 1, 1)
                                                TextLabel_2.Parent = New_30
                                                New_30.Parent = Highlight_4
                                            else
                                                local New_31 = Instance.new("BillboardGui")
                                                New_31.Name = "BillboardGui"
                                                New_31.AlwaysOnTop = true
                                                New_31.Size = UDim2.new(3, 0, 3, 0)
                                                local TextLabel_3 = Instance.new("TextLabel")
                                                TextLabel_3.BackgroundTransparency = 1
                                                TextLabel_3.TextScaled = true
                                                TextLabel_3.Size = UDim2.new(1, 0, 1, 0)
                                                local v320 = MainModule_m.AddComma(
                                                    ReplicatedStorage.HouseRentValue.Value
                                                )
                                                TextLabel_3.Text = "Rent $" .. v320
                                                TextLabel_3.Font = Enum.Font.GothamBold
                                                TextLabel_3.TextStrokeColor3 = Color3.new(0, 0, 0)
                                                TextLabel_3.TextStrokeTransparency = 0
                                                TextLabel_3.TextColor3 = BrickColor.Green().Color
                                                TextLabel_3.Parent = New_31
                                                New_31.Parent = Highlight_4
                                            end

                                            local New_32 = Instance.new("SelectionBox")
                                            New_32.Name = "SelectionBox"
                                            New_32.LineThickness = 0.02
                                            local v323 = BrickColor.Red().Color
                                            v323 = v306 and v323 or BrickColor.Green().Color
                                            New_32.Color3 = v323
                                            New_32.SurfaceTransparency = 0.75
                                            v323 = BrickColor.Red().Color
                                            v323 = v306 and v323 or BrickColor.Green().Color
                                            New_32.SurfaceColor3 = v323
                                            New_32.Adornee = Highlight_4
                                            New_32.Parent = Highlight_4

                                            return
                                        end
                                    else
                                        v306 = Highlight_4.FindFirstChild(
                                            Highlight_4,
                                            "SelectionBox"
                                        )

                                        if v306 then
                                            local SelectionBox_2 = Highlight_4.SelectionBox
                                            SelectionBox_2.Destroy(SelectionBox_2)
                                        end

                                        if Highlight_4.FindFirstChild(Highlight_4, "BillboardGui") then
                                            local BillboardGui_1 = Highlight_4.BillboardGui
                                            BillboardGui_1.Destroy(BillboardGui_1)

                                            return
                                        end
                                    end
                                elseif arg64 == "CheckPlayerClose" then
                                    if _G.GUN_COMBAT_TOGGLE then
                                        local Players_2 = workspace.Players
                                        local v326 = pairs
                                        local v327 = Players_2
                                        local v328
                                        v326, v328, v327 = v326(Players_2.GetChildren(v327))

                                        while true do
                                            task.wait()
                                            local v329 = v326
                                            local v330 = v328
                                            v329, v330 = v329(v330, v327)

                                            if not v329 then
                                                break
                                            end

                                            v327 = v329
                                            local v332 = v3
                                            local FindFirstChild_2 = v330.FindFirstChild(
                                                v330,
                                                "Humanoid"
                                            )
                                            local Humanoid = v330.Humanoid.Health
                                            local FindFirstChild_3 = v330.FindFirstChild(
                                                v330,
                                                "UpperTorso"
                                            )
                                            local Magnitude_1 = (v330.UpperTorso.Position - v3.UpperTorso.Position).magnitude

                                            if v330 ~= v332 and FindFirstChild_2 and Humanoid > 0 and FindFirstChild_3 and Magnitude_1 < 5 then
                                                T7b6e891cbad.FireServer(
                                                    T7b6e891cbad,
                                                    "GunCombatToggle",
                                                    true
                                                )

                                                return
                                            end
                                        end

                                        T7b6e891cbad.FireServer(
                                            T7b6e891cbad,
                                            "GunCombatToggle",
                                            false
                                        )

                                        return
                                    end

                                    T7b6e891cbad.FireServer(T7b6e891cbad, "GunCombatToggle", false)

                                    return
                                else
                                    if arg64 == "BOOMBOX" then
                                        local v344 = ...
                                        local Activated_2 = Wowww.BoomboxFrame.TextButton.Activated
                                        Activated_2.connect(Activated_2, function() -- line: 2701
                                            -- upvalues:
                                            --  [1] T7b6e891cbad (ref)
                                            --  [2] Wowww (ref)

                                            T7b6e891cbad.FireServer(
                                                T7b6e891cbad,
                                                "Boombox",
                                                Wowww.BoomboxFrame.TextBox.Text
                                            )
                                        end)
                                        local Activated_3 = Wowww.BoomboxFrame.TextButton2.Activated
                                        Activated_3.connect(Activated_3, function() -- line: 2709
                                            -- upvalues:
                                            --  [1] T7b6e891cbad (ref)

                                            T7b6e891cbad.FireServer(T7b6e891cbad, "BoomboxStop")
                                        end)
                                        local BoomboxFrame = Wowww.BoomboxFrame
                                        BoomboxFrame.Visible = true
                                        local Equipped = v344.Equipped
                                        Equipped.connect(Equipped, function() -- line: 2719
                                            -- upvalues:
                                            --  [1] Wowww (ref)

                                            Wowww.BoomboxFrame.Visible = true
                                        end)
                                        local Unequipped = v344.Unequipped
                                        Unequipped.connect(Unequipped, function() -- line: 2727
                                            -- upvalues:
                                            --  [1] Wowww (ref)

                                            Wowww.BoomboxFrame.Visible = false
                                        end)

                                        return
                                    end

                                    if arg64 == "updateCrewStuff" then
                                        updateCrewStuff()

                                        return
                                    end

                                    if arg64 == "FireworkText" then
                                        if Wowww.FindFirstChild(Wowww, "Fireworktext_") then
                                            return
                                        end

                                        local Fireworktext_TextBox = Instance.new("TextBox")
                                        Fireworktext_TextBox.Name = "Fireworktext_"
                                        local New_33 = UDim2.new(0, 300, 0, 50)
                                        Fireworktext_TextBox.Size = New_33
                                        local New_34 = Color3.new(1, 1, 1)
                                        Fireworktext_TextBox.BackgroundColor3 = New_34
                                        Fireworktext_TextBox.BorderSizePixel = 0
                                        local New_35 = Vector2.new(0.5, 0.5)
                                        Fireworktext_TextBox.AnchorPoint = New_35
                                        local New_36 = UDim2.new(0.5, 0, 0.5, 0)
                                        Fireworktext_TextBox.Position = New_36
                                        Fireworktext_TextBox.Text = "Write anything less than 40 characters"
                                        local New_37 = Instance.new("TextButton")
                                        local New_38 = Vector2.new(0.5, 0)
                                        New_37.AnchorPoint = New_38
                                        local New_39 = UDim2.new(0.5, 0, 1.25, 0)
                                        New_37.Position = New_39
                                        New_37.BorderSizePixel = 0
                                        local New_40 = UDim2.new(0.5, 0, 1, 0)
                                        New_37.Size = New_40
                                        New_37.Text = "CONFIRM"
                                        New_37.Font = Enum.Font.SourceSansSemibold
                                        New_37.TextSize = 30
                                        New_37.TextStrokeTransparency = 0
                                        local New_41 = Color3.new(1, 1, 1)
                                        New_37.TextColor3 = New_41
                                        local New_42 = Color3.new(0, 0, 0)
                                        New_37.TextStrokeColor3 = New_42
                                        local New_43 = Color3.new(0.333333, 1, 0.498039)
                                        New_37.BackgroundColor3 = New_43
                                        New_37.Parent = Fireworktext_TextBox
                                        local New_44 = Instance.new("UICorner")
                                        local New_45 = UDim.new(0.5, 0)
                                        New_44.CornerRadius = New_45
                                        New_44.Parent = New_37
                                        local Clone = New_44.Clone(New_44)
                                        Clone.Parent = Fireworktext_TextBox
                                        Fireworktext_TextBox.Parent = Wowww
                                        local Changed = Fireworktext_TextBox.Changed
                                        Changed.connect(Changed, function() -- line: 2807
                                            -- upvalues:
                                            --  [1] Fireworktext_TextBox (copy)

                                            Fireworktext_TextBox.Text = string.sub(
                                                Fireworktext_TextBox.Text,
                                                0,
                                                40
                                            )
                                        end)
                                        local Activated = New_37.Activated
                                        local v384 = false

                                        local function v385() -- line: 2817
                                            -- upvalues:
                                            --  [1] T7b6e891cbad (ref)
                                            --  [2] Fireworktext_TextBox (copy)
                                            --  [3] v384 (ref)

                                            T7b6e891cbad.FireServer(
                                                T7b6e891cbad,
                                                "FireworkText",
                                                Fireworktext_TextBox.Text
                                            )
                                            v384 = true
                                        end

                                        Activated.connect(Activated, v385)
                                        local v387

                                        repeat
                                            local Heartbeat = RunService.Heartbeat
                                            Heartbeat.wait(Heartbeat)
                                            v387 = "[Firework]"
                                        until v3.FindFirstChild(v3, v387) == nil or v384 == true

                                        Fireworktext_TextBox.Destroy(Fireworktext_TextBox)

                                        return
                                    elseif arg64 == "DropMoney" then
                                        if ... == false then
                                            Wowww.WalletDrop.Visible = false
                                        else
                                            local Visible = Wowww.WalletDrop.Visible
                                            Wowww.WalletDrop.Visible = not Visible
                                        end

                                        if not _G.WalletDropConnections then
                                            _G.WalletDropConnections = true
                                            local Activated_1 = Wowww.WalletDrop.TextButton.Activated
                                            local v392 = false
                                            Activated_1.connect(Activated_1, function() -- line: 2874
                                                -- upvalues:
                                                --  [1] v392 (ref)
                                                --  [2] T7b6e891cbad (ref)
                                                --  [3] Wowww (ref)

                                                if v392 == false then
                                                    v392 = true
                                                    T7b6e891cbad.FireServer(
                                                        T7b6e891cbad,
                                                        "DropMoney",
                                                        Wowww.WalletDrop.TextBox.Text
                                                    )
                                                    task.wait(0.1)
                                                    v392 = false
                                                end
                                            end)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                return
            end
        end)
    end

    if _G.GUN_COMBAT_TOGGLE then
        Wowww.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(176, 255, 102)
    else
        Wowww.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(255, 108, 89)
    end

    Wowww.GunCombatToggle.Activated:connect(function() -- line: 2917
        -- upvalues:
        --  [1] Wowww (copy)

        _G.GUN_COMBAT_TOGGLE = not _G.GUN_COMBAT_TOGGLE

        if _G.GUN_COMBAT_TOGGLE then
            Wowww.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(176, 255, 102)

            return
        end

        Wowww.GunCombatToggle.BackgroundColor3 = Color3.fromRGB(255, 108, 89)
    end)
    do
        local v394 = _G
        v394.TimerMoney = _G.TimerMoney or tick()
    end
    v3:WaitForChild("Humanoid")
    local t_41 = { Timer = nil, Time = 0 }
    do
        local g_tick = tick()
        t_41.Timer = g_tick
    end
    local v396 = false
    v3.Humanoid.Jumping:connect(function() -- line: 2949
        -- upvalues:
        --  [1] t_41 (copy)
        --  [2] v396 (ref)

        if tick() - t_41.Timer > 2 then
            t_41.Time = 0
        end

        t_41.Time += 1
        t_41.Timer = tick()

        if t_41.Time > 4 and v396 == false then
            v396 = true
            task.wait(1.5)
            v396 = false
        end
    end)
    tick()
    game.Lighting.PepperSprayBlur.Enabled = false
    local ProximityPrompt = Instance.new("ProximityPrompt")
    ProximityPrompt.ActionText = "Pick"
    ProximityPrompt.ObjectText = "ff"
    ProximityPrompt.HoldDuration = 1
    ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.Q
    local v398 = false
    ProximityPrompt.Triggered:connect(function() -- line: 2989
        -- upvalues:
        --  [1] v398 (ref)
        --  [2] T7b6e891cbad (copy)

        if v398 == false then
            v398 = true
            T7b6e891cbad:FireServer("fgwge")
            task.wait(2)
            v398 = false
        end
    end)

    local _ = function(arg66, arg67) --[[ u36 ]] -- line: 3006
        -- upvalues:
        --  [1] Wowww (copy)
        --  [2] UserInputService (copy)
        --  [3] mouse (copy)
        --  [4] LocalPlayer (copy)
        --  [5] animationTrack_1 (copy)

        pcall(function() -- line: 3008
            -- upvalues:
            --  [1] Wowww (ref)
            --  [2] arg66 (copy)
            --  [3] UserInputService (ref)
            --  [4] mouse (ref)
            --  [5] LocalPlayer (ref)
            --  [6] animationTrack_1 (ref)
            --  [7] arg67 (copy)

            if CursorImageCheck() then
                Wowww.Aim.BackgroundTransparency = 1
                Wowww.Aim.CursorImage.Visible = true
                Wowww.Aim.Top.Visible = false
                Wowww.Aim.Bottom.Visible = false
                Wowww.Aim.Right.Visible = false
                Wowww.Aim.Left.Visible = false
            else
                Wowww.Aim.BackgroundTransparency = 0
                Wowww.Aim.CursorImage.Visible = false
                Wowww.Aim.Top.Visible = true
                Wowww.Aim.Bottom.Visible = true
                Wowww.Aim.Right.Visible = true
                Wowww.Aim.Left.Visible = true
            end

            if arg66 then
                _G.Aimed = true
                _G.UpdateAimed(true)
                Wowww.Aim.Visible = true
                Wowww.Aim.CursorImage.Size = Wowww.Aim.CursorImage.Size:lerp(
                    UDim2.new(0, 20, 0, 20),
                    0.8
                )
                Wowww.Aim.Top.Position = Wowww.Aim.Top.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, -9),
                    0.8
                )
                Wowww.Aim.Bottom.Position = Wowww.Aim.Bottom.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, 9),
                    0.8
                )
                Wowww.Aim.Right.Position = Wowww.Aim.Right.Position:lerp(
                    UDim2.new(0.5, 9, 0.5, 0),
                    0.8
                )
                Wowww.Aim.Left.Position = Wowww.Aim.Left.Position:lerp(
                    UDim2.new(0.5, -9, 0.5, 0),
                    0.8
                )

                if not _G.MobileShiftLock and UserInputService:GetLastInputType().Name:sub(1, 7) ~= "Gamepad" then
                    Wowww.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                else
                    Wowww.Aim.Position = UDim2.new(
                        0.5,
                        0,
                        0.5,
                        -game:GetService("GuiService"):GetGuiInset().Y / 2
                    )
                end

                mouse.Icon = if LocalPlayer:GetAttribute("AimSystem") == "Zee" then "rbxassetid://126895918731663" else "rbxassetid://33410686"

                if not animationTrack_1.IsPlaying then
                    animationTrack_1:Play()

                    return
                end
            else
                _G.Aimed = false
                Wowww.Aim.Visible = if not arg67 then false else true
                Wowww.Aim.CursorImage.Size = Wowww.Aim.CursorImage.Size:lerp(
                    UDim2.new(0, 28, 0, 28),
                    1
                )
                Wowww.Aim.Top.Position = Wowww.Aim.Top.Position:lerp(UDim2.new(0.5, 0, 0.5, -15), 1)
                Wowww.Aim.Bottom.Position = Wowww.Aim.Bottom.Position:lerp(
                    UDim2.new(0.5, 0, 0.5, 15),
                    1
                )
                Wowww.Aim.Right.Position = Wowww.Aim.Right.Position:lerp(
                    UDim2.new(0.5, 15, 0.5, 0),
                    1
                )
                Wowww.Aim.Left.Position = Wowww.Aim.Left.Position:lerp(
                    UDim2.new(0.5, -15, 0.5, 0),
                    1
                )

                if not _G.MobileShiftLock and UserInputService:GetLastInputType().Name:sub(1, 7) ~= "Gamepad" then
                    Wowww.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                else
                    Wowww.Aim.Position = UDim2.new(
                        0.5,
                        0,
                        0.5,
                        -game:GetService("GuiService"):GetGuiInset().Y / 2
                    )
                end

                mouse.Icon = if arg67 then if LocalPlayer:GetAttribute("AimSystem") == "Zee" then "rbxassetid://126895918731663" else "rbxassetid://33410686" else ""

                if animationTrack_1.IsPlaying then
                    animationTrack_1:Stop()
                    _G.UpdateAimed(false)
                end
            end
        end)
    end

    _G.MobileShiftLock = false

    function _G.DH_ToggleShiftLock() -- line: 3147
        -- upvalues:
        --  [1] v34 (ref)

        v34 = not v34
        _G.MobileShiftLock = v34
        _G.UpdateAimed(v34)

        return v34
    end

    Wowww.Crew.BottomLeft.Frame.MouseLock.Activated:connect(function() -- line: 3153
        _G.DH_ToggleShiftLock()
    end)
    local Humanoid_3 = v3:FindFirstChildOfClass("Humanoid")
    local v404 = false
    local v405 = false
    local v406 = 0
    local v407 = nil
    local v408 = 0
    local clockTime = os.clock()
    local v409 = 2
    local v410 = nil
    local _ = v3.Humanoid.Health
    local _ = BodyEffects.Armor.Value
    RunService.Heartbeat:connect(function() -- line: 3188
        -- upvalues:
        --  [1] BodyEffects (copy)
        --  [2] v3 (copy)
        --  [3] v44 (ref)
        --  [4] Wowww (copy)
        --  [5] v398 (ref)
        --  [6] ProximityPrompt (copy)
        --  [7] v32 (ref)
        --  [8] v396 (ref)
        --  [9] LocalPlayer (copy)
        --  [10] T7b6e891cbad (copy)
        --  [11] ReplicatedStorage (copy)
        --  [12] animationTrack_5 (copy)
        --  [13] MainModule_m (copy)
        --  [14] GunHandler_m (copy)
        --  [15] CurrentCamera (copy)
        --  [16] mouse (copy)
        --  [17] v409 (ref)
        --  [18] clockTime (ref)
        --  [19] v410 (ref)
        --  [20] v407 (ref)
        --  [21] v408 (ref)
        --  [22] v34 (ref)
        --  [23] UserInputService (copy)
        --  [24] animationTrack_1 (copy)
        --  [25] v404 (ref)
        --  [26] StarterGui (copy)
        --  [27] v405 (ref)
        --  [28] Humanoid_3 (copy)
        --  [29] v406 (ref)

        local v411 = 16
        local v412 = 50

        if
            not BodyEffects.Attacking.Value
            and (if v3:FindFirstChild("[Knife]") then not BodyEffects.Reload.Value else v3:FindFirstChild(
                "[Plushie]"
            ) and not BodyEffects.Reload.Value)
        then
            v412 += 10
            v411 += 5
        end

        if BodyEffects.Movement:FindFirstChild("SuperSpeed") then
            v411 = 70
        end

        if BodyEffects.Movement:FindFirstChild("HighJump") then
            v412 = 75
        end

        if v44 or v3:FindFirstChild("Head") and v3.Head:FindFirstChild("GOT_PEPPER_SPRAY") then
            v411 *= 0.4
        end

        if v3:FindFirstChild("Head") and v3.Head:FindFirstChild("GOT_PEPPER_SPRAY") then
            if Wowww.PepperSpray.Visible == false then
                Wowww.PepperSpray.Visible = true
                game.Lighting.PepperSprayBlur.Enabled = true
            end

            local v413 = tick() / 2 % 1
            Wowww.PepperSpray.BackgroundTransparency = 0.6 + v413 * 0.2
            local PepperSpray = Wowww.PepperSpray
            local color_3 = Color3.fromRGB(255, 33, 33)
            local v414 = Color3.fromRGB(255, 120, 75)
            color_3 = color_3:Lerp(v414, v413)
            PepperSpray.BackgroundColor3 = color_3
            local v415 = tick() * 10
            local PepperSprayBlur = game.Lighting.PepperSprayBlur
            v414 = math.floor(v415 / 6) % 2 == 0 and v415 % 6 or 6 - v415 % 6
            PepperSprayBlur.Size = 8 + v414
        elseif Wowww.PepperSpray.Visible == true then
            Wowww.PepperSpray.Visible = false
            game.Lighting.PepperSprayBlur.Enabled = false
        end

        if v3.Humanoid.Health < 55 then
            v411 *= 0.8
        end

        if BodyEffects.Grabbed.Value ~= nil then
            v411 -= 4
        end

        if v3.Humanoid.FloorMaterial == Enum.Material.Snow and v398 == false and v44 == true then
            ProximityPrompt.Parent = nil
        else
            ProximityPrompt.Parent = nil
        end

        if
            not v44
            and v32
            and v3.Humanoid.Health > 55
            and v3.Humanoid.MoveDirection.magnitude > 0
            and BodyEffects["K.O"].Value == false
            and BodyEffects.Movement:FindFirstChild("NoWalkSpeed") == nil
            and BodyEffects.Movement:FindFirstChild("ReduceWalk") == nil
            and BodyEffects.Movement:FindFirstChild("NoJumping") == nil
        then
            if not (if BodyEffects:findFirstChild("Symbiote") and BodyEffects.Symbiote.Value == false then true else false) then
                v411 += 6

                if BodyEffects.Movement:findFirstChild("SuperSpeed") then
                    v411 += 30
                end

                if BodyEffects.Movement:findFirstChild("FastSprint") then
                    v411 += 9
                end
            end
        end

        if BodyEffects["K.O"].Value == true or BodyEffects.Movement:FindFirstChild("NoWalkSpeed") then
            v411 = 0
        end

        if BodyEffects.Movement:FindFirstChild("HulkJump") then
            v412 = 90
        end

        if
            BodyEffects["K.O"].Value == true
            or BodyEffects.Movement:FindFirstChild("NoJumping")
            or v396 and not game.Players.LocalPlayer:GetAttribute("DH_NoJumpCooldown")
        then
            v412 = 0
        end

        if if BodyEffects.Movement:FindFirstChild("KatanaWalk") then not (BodyEffects["K.O"].Value ~= false) else v3:FindFirstChild(
            "KatanaWalk"
        ) and not (BodyEffects["K.O"].Value ~= false) then
            v411 += 6
        end

        if BodyEffects.Movement:FindFirstChild("ReduceWalk") or BodyEffects.Reload.Value == true then
            v411 -= 9
        end

        local Sprint = LocalPlayer.DataFolder.Information:FindFirstChild("Sprint")
        local v431 = BodyEffects

        if
            Sprint
            and Sprint.Value == true
            and not v32
            and v3.Humanoid.MoveDirection.magnitude > 0
            and v431["K.O"].Value == false
            and BodyEffects.Movement:FindFirstChild("NoWalkSpeed") == nil
        then
            v411 = math.max(22, v411 * 1.375)
        end

        if v3:FindFirstChild("Parachute-BattleRoyale") then
            v411 = 65

            if workspace.Gravity > 150 then
                workspace.Gravity = 5
            end

            if workspace:FindPartOnRayWithWhitelist(
                Ray.new(
                    v3.HumanoidRootPart.Position,
                    (Vector3.new(0, -5 * v3.HumanoidRootPart.Size.y, 0))
                ),
                { workspace.MAP }
            ) then
                T7b6e891cbad:FireServer("RemoveParachute")
            end
        elseif workspace.Gravity < 150 then
            workspace.Gravity = 196.2
        end

        local v439 = v411
        local maximum = math.max(0, v439)
        _G.CurrentWS = maximum
        v3.Humanoid.WalkSpeed = maximum
        local math_max = math.max
        local Humanoid_4 = v3.Humanoid
        math_max = math_max(0, v412)
        Humanoid_4.JumpPower = math_max
        local New_49 = UDim2.new
        local Bar = Wowww.Bar.Energy.bar
        New_49 = New_49(BodyEffects.Defense.Value / 100 * 0.95, 0, 0.83, 0)
        Bar.Size = New_49
        local New_50 = UDim2.new
        local Firebar = Wowww.Bar.Armor.firebar
        New_50 = New_50(
            BodyEffects.FireArmor.Value / ReplicatedStorage.MaxArmor.Value * 0.95,
            0,
            0.83,
            0
        )
        Firebar.Size = New_50
        local floorValue = math.floor(v3.Humanoid.Health)
        local MaxHealth = v3.Humanoid.MaxHealth
        v412 = math.floor(MaxHealth)
        local Value_4 = ReplicatedStorage.MaxArmor.Value
        v411 = math.floor(Value_4)
        local Value_5 = BodyEffects.Armor.Value
        local floorValue_1 = math.floor(Value_5)
        local TextLabel_5 = Wowww.Bar.HP.TextLabel
        TextLabel_5.Text = tostring(floorValue .. "/" .. v412)
        local TextLabel_6 = Wowww.Bar.Armor.TextLabel
        TextLabel_6.Text = tostring(floorValue_1 .. "/" .. v411)

        if v44 then
            if not animationTrack_5.IsPlaying then
                animationTrack_5:Play()
            end

            if v3.Humanoid.MoveDirection.magnitude > 0 then
                animationTrack_5:AdjustSpeed(1)
            else
                animationTrack_5:AdjustSpeed(0)
            end
        elseif animationTrack_5.IsPlaying then
            animationTrack_5:Stop()
        end

        local v457 = v3
        local v458 = MainModule_m.GunHold(v457)
        local v459 = _G
        v459.HoldGunBool = v458

        if v458 then
            v459 = nil
            pcall(function() -- line: 3432
                -- upvalues:
                --  [1] v458 (copy)
                --  [2] GunHandler_m (ref)
                --  [3] v3 (ref)
                --  [4] MainModule_m (ref)
                --  [5] v459 (ref)

                local v460 = if type(v458) == "table" then v458[1] else false
                local v461 = v460

                if v461 then
                    v461 = v460:FindFirstChild("Handle")
                end

                if not v461 then
                    return
                end

                local v462 = v461:FindFirstChild("Muzzle") or v460:FindFirstChild("Default") and v460.Default:FindFirstChild(
                    "Mesh"
                ) and v460.Default.Mesh:FindFirstChild("Muzzle")
                local v463 = v462 and v462:IsA("Attachment") and v462.WorldPosition or (v461.CFrame * CFrame.new(
                    -1,
                    0.4,
                    0
                )).Position
                v462 = GunHandler_m.GetAim(v463)

                if typeof(v462) ~= "Vector3" or v462.Magnitude < 0.5 then
                    return
                end

                v461 = v460:FindFirstChild("Range") and v460.Range.Value or 200
                v460 = RaycastParams.new()
                v460.FilterType = Enum.RaycastFilterType.Exclude
                v460.FilterDescendantsInstances = { v3, unpack(MainModule_m.Ignored) }
                v460.IgnoreWater = true
                local raycastResult = workspace:Raycast(v463, v462.Unit * v461, v460)
                v459 = raycastResult and raycastResult.Position or v463 + v462.Unit * v461
            end)

            if not v459 then
                v459 = if not _G.MobileShiftLock then mouse.Hit.p else CurrentCamera.CFrame.p + CurrentCamera.CFrame.LookVector * 60
            end

            local clockTime_1 = os.clock()
            v409 = math.min(v409 + (clockTime_1 - clockTime) * 66, 2)
            clockTime = clockTime_1

            if v410 ~= v3 then
                v410 = v3
                v407 = nil
            end

            v412 = v407 == nil or (v459 - v407).Magnitude > 0.001

            if if not v412 then clockTime_1 - v408 >= 1 else v409 >= 1 or clockTime_1 - v408 >= 1 then
                v409 = math.max(v409 - 1, 0)
                v407 = v459
                v408 = clockTime_1
                T7b6e891cbad:FireServer("Y31HooDMSOUEPoS233^+", v459)
            end

            if MainModule_m.IsMobile() then
                Wowww.ShootButton.Visible = true
            end

            if v34 then
                local v469 = nil
                local v470 = true
                pcall(function() -- line: 3008
                    -- upvalues:
                    --  [1] Wowww (ref)
                    --  [2] v470 (copy)
                    --  [3] UserInputService (ref)
                    --  [4] mouse (ref)
                    --  [5] LocalPlayer (ref)
                    --  [6] animationTrack_1 (ref)
                    --  [7] v469 (copy)

                    if CursorImageCheck() then
                        Wowww.Aim.BackgroundTransparency = 1
                        Wowww.Aim.CursorImage.Visible = true
                        Wowww.Aim.Top.Visible = false
                        Wowww.Aim.Bottom.Visible = false
                        Wowww.Aim.Right.Visible = false
                        Wowww.Aim.Left.Visible = false
                    else
                        Wowww.Aim.BackgroundTransparency = 0
                        Wowww.Aim.CursorImage.Visible = false
                        Wowww.Aim.Top.Visible = true
                        Wowww.Aim.Bottom.Visible = true
                        Wowww.Aim.Right.Visible = true
                        Wowww.Aim.Left.Visible = true
                    end

                    if v470 then
                        _G.Aimed = true
                        _G.UpdateAimed(true)
                        Wowww.Aim.Visible = true
                        Wowww.Aim.CursorImage.Size = Wowww.Aim.CursorImage.Size:lerp(
                            UDim2.new(0, 20, 0, 20),
                            0.8
                        )
                        Wowww.Aim.Top.Position = Wowww.Aim.Top.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, -9),
                            0.8
                        )
                        Wowww.Aim.Bottom.Position = Wowww.Aim.Bottom.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, 9),
                            0.8
                        )
                        Wowww.Aim.Right.Position = Wowww.Aim.Right.Position:lerp(
                            UDim2.new(0.5, 9, 0.5, 0),
                            0.8
                        )
                        Wowww.Aim.Left.Position = Wowww.Aim.Left.Position:lerp(
                            UDim2.new(0.5, -9, 0.5, 0),
                            0.8
                        )

                        if not _G.MobileShiftLock and UserInputService:GetLastInputType().Name:sub(
                            1,
                            7
                        ) ~= "Gamepad" then
                            Wowww.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            Wowww.Aim.Position = UDim2.new(
                                0.5,
                                0,
                                0.5,
                                -game:GetService("GuiService"):GetGuiInset().Y / 2
                            )
                        end

                        mouse.Icon = if LocalPlayer:GetAttribute("AimSystem") == "Zee" then "rbxassetid://126895918731663" else "rbxassetid://33410686"

                        if not animationTrack_1.IsPlaying then
                            animationTrack_1:Play()

                            return
                        end
                    else
                        _G.Aimed = false
                        Wowww.Aim.Visible = if not v469 then false else true
                        Wowww.Aim.CursorImage.Size = Wowww.Aim.CursorImage.Size:lerp(
                            UDim2.new(0, 28, 0, 28),
                            1
                        )
                        Wowww.Aim.Top.Position = Wowww.Aim.Top.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, -15),
                            1
                        )
                        Wowww.Aim.Bottom.Position = Wowww.Aim.Bottom.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, 15),
                            1
                        )
                        Wowww.Aim.Right.Position = Wowww.Aim.Right.Position:lerp(
                            UDim2.new(0.5, 15, 0.5, 0),
                            1
                        )
                        Wowww.Aim.Left.Position = Wowww.Aim.Left.Position:lerp(
                            UDim2.new(0.5, -15, 0.5, 0),
                            1
                        )

                        if not _G.MobileShiftLock and UserInputService:GetLastInputType().Name:sub(
                            1,
                            7
                        ) ~= "Gamepad" then
                            Wowww.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            Wowww.Aim.Position = UDim2.new(
                                0.5,
                                0,
                                0.5,
                                -game:GetService("GuiService"):GetGuiInset().Y / 2
                            )
                        end

                        mouse.Icon = if v469 then if LocalPlayer:GetAttribute("AimSystem") == "Zee" then "rbxassetid://126895918731663" else "rbxassetid://33410686" else ""

                        if animationTrack_1.IsPlaying then
                            animationTrack_1:Stop()
                            _G.UpdateAimed(false)
                        end
                    end
                end)
            else
                local v476 = true
                local v477 = false
                pcall(function() -- line: 3008
                    -- upvalues:
                    --  [1] Wowww (ref)
                    --  [2] v477 (copy)
                    --  [3] UserInputService (ref)
                    --  [4] mouse (ref)
                    --  [5] LocalPlayer (ref)
                    --  [6] animationTrack_1 (ref)
                    --  [7] v476 (copy)

                    if CursorImageCheck() then
                        Wowww.Aim.BackgroundTransparency = 1
                        Wowww.Aim.CursorImage.Visible = true
                        Wowww.Aim.Top.Visible = false
                        Wowww.Aim.Bottom.Visible = false
                        Wowww.Aim.Right.Visible = false
                        Wowww.Aim.Left.Visible = false
                    else
                        Wowww.Aim.BackgroundTransparency = 0
                        Wowww.Aim.CursorImage.Visible = false
                        Wowww.Aim.Top.Visible = true
                        Wowww.Aim.Bottom.Visible = true
                        Wowww.Aim.Right.Visible = true
                        Wowww.Aim.Left.Visible = true
                    end

                    if v477 then
                        _G.Aimed = true
                        _G.UpdateAimed(true)
                        Wowww.Aim.Visible = true
                        Wowww.Aim.CursorImage.Size = Wowww.Aim.CursorImage.Size:lerp(
                            UDim2.new(0, 20, 0, 20),
                            0.8
                        )
                        Wowww.Aim.Top.Position = Wowww.Aim.Top.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, -9),
                            0.8
                        )
                        Wowww.Aim.Bottom.Position = Wowww.Aim.Bottom.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, 9),
                            0.8
                        )
                        Wowww.Aim.Right.Position = Wowww.Aim.Right.Position:lerp(
                            UDim2.new(0.5, 9, 0.5, 0),
                            0.8
                        )
                        Wowww.Aim.Left.Position = Wowww.Aim.Left.Position:lerp(
                            UDim2.new(0.5, -9, 0.5, 0),
                            0.8
                        )

                        if not _G.MobileShiftLock and UserInputService:GetLastInputType().Name:sub(
                            1,
                            7
                        ) ~= "Gamepad" then
                            Wowww.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            Wowww.Aim.Position = UDim2.new(
                                0.5,
                                0,
                                0.5,
                                -game:GetService("GuiService"):GetGuiInset().Y / 2
                            )
                        end

                        mouse.Icon = if LocalPlayer:GetAttribute("AimSystem") == "Zee" then "rbxassetid://126895918731663" else "rbxassetid://33410686"

                        if not animationTrack_1.IsPlaying then
                            animationTrack_1:Play()

                            return
                        end
                    else
                        _G.Aimed = false
                        Wowww.Aim.Visible = if not v476 then false else true
                        Wowww.Aim.CursorImage.Size = Wowww.Aim.CursorImage.Size:lerp(
                            UDim2.new(0, 28, 0, 28),
                            1
                        )
                        Wowww.Aim.Top.Position = Wowww.Aim.Top.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, -15),
                            1
                        )
                        Wowww.Aim.Bottom.Position = Wowww.Aim.Bottom.Position:lerp(
                            UDim2.new(0.5, 0, 0.5, 15),
                            1
                        )
                        Wowww.Aim.Right.Position = Wowww.Aim.Right.Position:lerp(
                            UDim2.new(0.5, 15, 0.5, 0),
                            1
                        )
                        Wowww.Aim.Left.Position = Wowww.Aim.Left.Position:lerp(
                            UDim2.new(0.5, -15, 0.5, 0),
                            1
                        )

                        if not _G.MobileShiftLock and UserInputService:GetLastInputType().Name:sub(
                            1,
                            7
                        ) ~= "Gamepad" then
                            Wowww.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                        else
                            Wowww.Aim.Position = UDim2.new(
                                0.5,
                                0,
                                0.5,
                                -game:GetService("GuiService"):GetGuiInset().Y / 2
                            )
                        end

                        mouse.Icon = if v476 then if LocalPlayer:GetAttribute("AimSystem") == "Zee" then "rbxassetid://126895918731663" else "rbxassetid://33410686" else ""

                        if animationTrack_1.IsPlaying then
                            animationTrack_1:Stop()
                            _G.UpdateAimed(false)
                        end
                    end
                end)
            end

            Wowww.GunCombatToggle.Visible = false
        else
            local GunCombatToggle_4 = Wowww.GunCombatToggle
            GunCombatToggle_4.Visible = false
            local ShootButton = Wowww.ShootButton
            ShootButton.Visible = false
            local v485 = false
            local v486 = nil
            pcall(function() -- line: 3008
                -- upvalues:
                --  [1] Wowww (ref)
                --  [2] v485 (copy)
                --  [3] UserInputService (ref)
                --  [4] mouse (ref)
                --  [5] LocalPlayer (ref)
                --  [6] animationTrack_1 (ref)
                --  [7] v486 (copy)

                if CursorImageCheck() then
                    Wowww.Aim.BackgroundTransparency = 1
                    Wowww.Aim.CursorImage.Visible = true
                    Wowww.Aim.Top.Visible = false
                    Wowww.Aim.Bottom.Visible = false
                    Wowww.Aim.Right.Visible = false
                    Wowww.Aim.Left.Visible = false
                else
                    Wowww.Aim.BackgroundTransparency = 0
                    Wowww.Aim.CursorImage.Visible = false
                    Wowww.Aim.Top.Visible = true
                    Wowww.Aim.Bottom.Visible = true
                    Wowww.Aim.Right.Visible = true
                    Wowww.Aim.Left.Visible = true
                end

                if v485 then
                    _G.Aimed = true
                    _G.UpdateAimed(true)
                    Wowww.Aim.Visible = true
                    Wowww.Aim.CursorImage.Size = Wowww.Aim.CursorImage.Size:lerp(
                        UDim2.new(0, 20, 0, 20),
                        0.8
                    )
                    Wowww.Aim.Top.Position = Wowww.Aim.Top.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, -9),
                        0.8
                    )
                    Wowww.Aim.Bottom.Position = Wowww.Aim.Bottom.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, 9),
                        0.8
                    )
                    Wowww.Aim.Right.Position = Wowww.Aim.Right.Position:lerp(
                        UDim2.new(0.5, 9, 0.5, 0),
                        0.8
                    )
                    Wowww.Aim.Left.Position = Wowww.Aim.Left.Position:lerp(
                        UDim2.new(0.5, -9, 0.5, 0),
                        0.8
                    )

                    if not _G.MobileShiftLock and UserInputService:GetLastInputType().Name:sub(1, 7) ~= "Gamepad" then
                        Wowww.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                    else
                        Wowww.Aim.Position = UDim2.new(
                            0.5,
                            0,
                            0.5,
                            -game:GetService("GuiService"):GetGuiInset().Y / 2
                        )
                    end

                    mouse.Icon = if LocalPlayer:GetAttribute("AimSystem") == "Zee" then "rbxassetid://126895918731663" else "rbxassetid://33410686"

                    if not animationTrack_1.IsPlaying then
                        animationTrack_1:Play()

                        return
                    end
                else
                    _G.Aimed = false
                    Wowww.Aim.Visible = if not v486 then false else true
                    Wowww.Aim.CursorImage.Size = Wowww.Aim.CursorImage.Size:lerp(
                        UDim2.new(0, 28, 0, 28),
                        1
                    )
                    Wowww.Aim.Top.Position = Wowww.Aim.Top.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, -15),
                        1
                    )
                    Wowww.Aim.Bottom.Position = Wowww.Aim.Bottom.Position:lerp(
                        UDim2.new(0.5, 0, 0.5, 15),
                        1
                    )
                    Wowww.Aim.Right.Position = Wowww.Aim.Right.Position:lerp(
                        UDim2.new(0.5, 15, 0.5, 0),
                        1
                    )
                    Wowww.Aim.Left.Position = Wowww.Aim.Left.Position:lerp(
                        UDim2.new(0.5, -15, 0.5, 0),
                        1
                    )

                    if not _G.MobileShiftLock and UserInputService:GetLastInputType().Name:sub(1, 7) ~= "Gamepad" then
                        Wowww.Aim.Position = UDim2.new(0, mouse.x, 0, mouse.y)
                    else
                        Wowww.Aim.Position = UDim2.new(
                            0.5,
                            0,
                            0.5,
                            -game:GetService("GuiService"):GetGuiInset().Y / 2
                        )
                    end

                    mouse.Icon = if v486 then if LocalPlayer:GetAttribute("AimSystem") == "Zee" then "rbxassetid://126895918731663" else "rbxassetid://33410686" else ""

                    if animationTrack_1.IsPlaying then
                        animationTrack_1:Stop()
                        _G.UpdateAimed(false)
                    end
                end
            end)
        end

        if not v458 then
            v411 = v3:FindFirstChild("Goblin Grenade")
            local v496

            if not v411 then
                v411 = v3:FindFirstChild("[Batarang]")

                if not v411 then
                    v411 = v3:FindFirstChild("[Grapple]")

                    if not v411 then
                        v411 = v3:FindFirstChild("[SprayCan]")

                        if not v411 then
                            v496 = v3:FindFirstChild("[Cleaning Bucket]")
                            v411 = v496
                        end
                    end
                end
            end

            if v411 then
                v496 = _G.MobileShiftLock and CurrentCamera.CFrame.p + CurrentCamera.CFrame.LookVector * 60 or mouse.Hit.p
                local clockTime_2 = os.clock()
                v409 = math.min(v409 + (clockTime_2 - clockTime) * 66, 2)
                clockTime = clockTime_2

                if v410 ~= v3 then
                    v410 = v3
                    v407 = nil
                end

                if if not (v407 == nil or (v496 - v407).Magnitude > 0.001) then clockTime_2 - v408 >= 0.25 else v409 >= 1 or clockTime_2 - v408 >= 0.25 then
                    v409 = math.max(v409 - 1, 0)
                    v407 = v496
                    v408 = clockTime_2
                    T7b6e891cbad:FireServer("Y31HooDMSOUEPoS233^+", v496)
                end
            end
        end

        if tick() - _G.TimerMoney > 360 then
            _G.TimerMoney = tick()
            T7b6e891cbad:FireServer("TimerMoney")
        end

        if MainModule_m.IsMobile() then
            local Combat = v3:FindFirstChild("Combat")
            local Pitchfork = v3:FindFirstChild("[Pitchfork]")
            local Knife = v3:FindFirstChild("[Knife]")
            local Bat = v3:FindFirstChild("[Bat]")
            local Shovel = v3:FindFirstChild("[Shovel]")
            local SledgeHammer = v3:FindFirstChild("[SledgeHammer]")

            if
                Combat
                or Pitchfork
                or Knife
                or Bat
                or Shovel
                or SledgeHammer
                or v3:FindFirstChild("[StopSign]")
                or v3:FindFirstChild("[Katana]")
            then
                local ChargeButton_1 = Wowww.ChargeButton
                ChargeButton_1.Visible = true
            else
                local ChargeButton_2 = Wowww.ChargeButton
                ChargeButton_2.Visible = false
            end

            if v3:FindFirstChild("[Taser]") then
                local TaseButton = Wowww.TaseButton
                TaseButton.Visible = true
            else
                local TaseButton_1 = Wowww.TaseButton
                TaseButton_1.Visible = false
            end

            if v404 == false then
                v404 = true
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
            end
        elseif v404 then
            v404 = false
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        end

        if game.ReplicatedStorage.BattleRoyale.Value then
            if workspace.Ignored:FindFirstChild("CylinderFF") then
                local v522 = workspace.Ignored.CylinderFF.Size.x * 0.5
                local Position_36 = workspace.Ignored.CylinderFF.Position

                if v522 <= (Vector3.new(
                    CurrentCamera.CFrame.x,
                    Position_36.y,
                    CurrentCamera.CFrame.z
                ) - Position_36).magnitude then
                    if Wowww:FindFirstChild("ZONE_FF") == nil then
                        local ZONEFF_Frame = Instance.new("Frame")
                        ZONEFF_Frame.Name = "ZONE_FF"
                        ZONEFF_Frame.BackgroundColor3 = workspace.Ignored.CylinderFF.Color
                        ZONEFF_Frame.BackgroundTransparency = 0.5
                        ZONEFF_Frame.Size = UDim2.new(1, 0, 1, 50)
                        ZONEFF_Frame.Position = UDim2.new(0, 0, 0, -50)
                        ZONEFF_Frame.Parent = Wowww
                    end
                elseif Wowww:FindFirstChild("ZONE_FF") then
                    Wowww.ZONE_FF:Destroy()
                end

                if v522 <= (Vector3.new(
                    v3.LowerTorso.Position.x,
                    Position_36.y,
                    v3.LowerTorso.Position.z
                ) - Position_36).magnitude then
                    T7b6e891cbad:FireServer("TakePoisonDamage")
                end
            end

            local Remaining = Wowww.BattleRoyaleFFA.Remaining
            Remaining.Text = game.ReplicatedStorage.BattleRoyale.Alive.Value
            local BattleRoyaleFFA = Wowww.BattleRoyaleFFA
            BattleRoyaleFFA.Visible = true

            if
                workspace.Ignored:FindFirstChild("HELICOPTER1")
                and workspace.Ignored:FindFirstChild("HELICOPTER2")
            then
                CurrentCamera.CameraType = Enum.CameraType.Custom

                if tonumber(string.byte(LocalPlayer.Name)) % 2 == 0 then
                    CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER1

                    return
                end

                CurrentCamera.CameraSubject = workspace.Ignored.HELICOPTER2

                return
            end

            if BodyEffects.Dead.Value == false then
                if v405 == false then
                    if workspace.Ignored:FindFirstChild("CylinderFF") then
                        v405 = true
                        CurrentCamera.CameraSubject = Humanoid_3

                        return
                    end
                end
            else
                local Next = Wowww.BattleRoyaleFFA.Next
                Next.Visible = true
                local Back = Wowww.BattleRoyaleFFA.Back
                Back.Visible = true
                local Spectate = Wowww.BattleRoyaleFFA.Spectate
                Spectate.Visible = true
                local BG = Wowww.BattleRoyaleFFA.BG
                BG.Visible = true
                local v540 = game.Players:GetChildren()[v406 % #game.Players:GetChildren() + 1]
                CurrentCamera.CameraSubject = v540.Character.Humanoid
                Wowww.BattleRoyaleFFA.Spectate.Text = v540.Name
            end
        end
    end)
    Wowww.BattleRoyaleFFA.Next.MouseButton1Click:connect(function() -- line: 3703
        -- upvalues:
        --  [1] v406 (ref)

        v406 += 1
    end)
    Wowww.BattleRoyaleFFA.Back.MouseButton1Click:connect(function() -- line: 3710
        -- upvalues:
        --  [1] v406 (ref)

        v406 = 1
    end)
    BodyEffects.ChildAdded:connect(function(child_13: Instance) -- line: 3717
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] v3 (copy)

        if
            child_13.Name == "CharCam"
            and child_13.Value ~= nil
            and child_13.Value:findFirstChild("Humanoid")
        then
            CurrentCamera.CameraSubject = child_13.Value.Humanoid
            child_13.Value.Changed:connect(function() -- line: 3723
                -- upvalues:
                --  [1] child_13 (copy)
                --  [2] CurrentCamera (ref)
                --  [3] v3 (ref)

                if child_13.Value.Parent == nil then
                    child_13:Destroy()
                    CurrentCamera.CameraSubject = v3.Humanoid
                end
            end)
        end
    end)
    BodyEffects.ChildRemoved:connect(function(child_14: Instance) -- line: 3740
        -- upvalues:
        --  [1] CurrentCamera (copy)
        --  [2] v3 (copy)

        if child_14.Name == "CharCam" then
            CurrentCamera.CameraSubject = v3.Humanoid
        end
    end)
    do
        local v541 = false
        Wowww.ChargeButton.Activated:connect(function() -- line: 3754
            -- upvalues:
            --  [1] v541 (ref)
            --  [2] T7b6e891cbad (copy)

            if v541 == false then
                v541 = true
                T7b6e891cbad:FireServer("ChargeButton")
                task.wait(0.5)
                v541 = false
            end
        end)
        Wowww.ShootButton.Activated:connect(function() -- line: 3771
            -- upvalues:
            --  [1] v541 (ref)
            --  [2] T7b6e891cbad (copy)

            if v541 == false then
                v541 = true
                T7b6e891cbad:FireServer("ShootButton")
                task.wait(0.03)
                v541 = false
            end
        end)
    end
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
    local Crew = Wowww.Crew.BottomLeft.Frame.Crew
    local CloseJoin = Wowww.Crew.CrewJoin.CloseJoin
    closeTop25Button = Wowww.Crew.Top50.CloseButton
    do
        local Image = Wowww.Crew.ImageLabel.Image
        local CrewJoin = Wowww.Crew.CrewJoin
        local Current = Wowww.Crew.Current
        local CloseCurrent = Wowww.Crew.Current.CloseCurrent
        local LeaveCrew = Wowww.Crew.Current.LeaveCrew

        function openCrewUI() -- line: 3806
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

        function closeCrewUI() -- line: 3838
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)

            CrewJoin.Visible = false
            Current.Visible = false
            Current.Parent.TopButton.Visible = false
            Current.Parent.CurrentButton.Visible = false
            CrewJoin.Parent.Top50.Visible = false
        end

        function updateCrewStuff() -- line: 3852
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

            for _, child_3 in ipairs(ScrollingFrame:GetChildren()) do
                if child_3:IsA("Frame") then
                    child_3:Destroy()
                end
            end

            for _, val_10 in ipairs(game:GetService("Players"):GetPlayers()) do
                pcall(function() -- line: 3876
                    -- upvalues:
                    --  [1] MainModule_m (ref)
                    --  [2] LocalPlayer (ref)
                    --  [3] val_10 (copy)
                    --  [4] Current (ref)
                    --  [5] ScrollingFrame (copy)

                    if MainModule_m.CheckTeam(LocalPlayer, val_10, true) then
                        local v544 = Current.TemplateHolder:Clone()
                        v544.Visible = true
                        local Template = v544.Template
                        Template.Visible = true
                        Template.PlrName.Text = val_10.Name
                        Template.Icon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. val_10.UserId .. "&w=150&h=150"
                        v544.Parent = ScrollingFrame
                    end
                end)
            end

            local v545 = MainModule_m.GetGroupInfo(LocalPlayer)

            if v545 then
                Current.GroupIcon.Image = v545.EmblemUrl
                Current.Frame.GroupID.Text = tostring(v545.Id)
                Current.Frame.GroupName.Text = v545.Name

                return
            end

            Current.GroupIcon.Image = Image
            Current.Frame.GroupID.Text = ""
            Current.Frame.GroupName.Text = ""
        end

        local v546 = MainModule_m.GetGroupInfo(LocalPlayer)

        if v546 then
            Current.GroupIcon.Image = v546.EmblemUrl
            Current.Frame.GroupID.Text = tostring(v546.Id)
            Current.Frame.GroupName.Text = v546.Name
        else
            Current.GroupIcon.Image = Image
            Current.Frame.GroupID.Text = ""
            Current.Frame.GroupName.Text = ""
        end

        Crew.MouseButton1Click:Connect(function() -- line: 3950
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] Current (copy)

            if CrewJoin.Visible or Current.Visible then
                closeCrewUI()

                return
            end

            openCrewUI()
        end)
        Current.Parent.TopButton.MouseButton1Click:Connect(function() -- line: 3964
            -- upvalues:
            --  [1] Current (copy)
            --  [2] CrewJoin (copy)

            Current.Visible = false
            CrewJoin.Parent.Top50.Visible = true
        end)
        Current.Parent.CurrentButton.MouseButton1Click:Connect(function() -- line: 3972
            -- upvalues:
            --  [1] Current (copy)
            --  [2] CrewJoin (copy)

            Current.Visible = true
            CrewJoin.Parent.Top50.Visible = false
        end)
        CloseJoin.MouseButton1Click:Connect(function() -- line: 3980
            closeCrewUI()
        end)
        closeTop25Button.MouseButton1Click:Connect(function() -- line: 3986
            closeCrewUI()
        end)
        CloseCurrent.MouseButton1Click:Connect(function() -- line: 3992
            closeCrewUI()
        end)
        LeaveCrew.MouseButton1Click:Connect(function() -- line: 3998
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer (copy)
            --  [3] T7b6e891cbad (copy)
            --  [4] Current (copy)
            --  [5] Image (copy)
            --  [6] CrewJoin (copy)

            if MainModule_m.CheckInCrew(LocalPlayer) then
                T7b6e891cbad:FireServer("LeaveCrew")
                Current.GroupIcon.Image = Image
                Current.Frame.GroupID.Text = ""
                Current.Frame.GroupName.Text = ""
                closeCrewUI()
                CrewJoin.Visible = true
            end
        end)
        CrewJoin.TypeHolder.TextBox.FocusLost:Connect(function(arg70) -- line: 4018
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] LocalPlayer (copy)
            --  [3] T7b6e891cbad (copy)
            --  [4] CrewJoin (copy)

            if arg70 and not MainModule_m.CheckInCrew(LocalPlayer) then
                T7b6e891cbad:FireServer("JoinCrew", CrewJoin.TypeHolder.TextBox.Text)
            end
        end)

        local function v924() -- line: 4028
            -- upvalues:
            --  [1] CrewJoin (copy)
            --  [2] LocalPlayer (copy)
            --  [3] T7b6e891cbad (copy)

            local ScrollingFrame_1 = CrewJoin.ScrollingFrame
            local Template_1 = ScrollingFrame_1.Template
            Template_1.Visible = false

            for _, child_4 in ipairs(ScrollingFrame_1:GetChildren()) do
                if child_4:IsA("Frame") and child_4 ~= Template_1 then
                    child_4:Destroy()
                end
            end

            local Success, Result = pcall(function() -- line: 4046
                -- upvalues:
                --  [1] LocalPlayer (ref)

                return game:GetService("GroupService"):GetGroupsAsync(LocalPlayer.UserId)
            end)

            if Success and Result then
                for _, val_11 in ipairs(Result) do
                    local v548 = Template_1:Clone()
                    v548.Parent = ScrollingFrame_1
                    v548.Visible = true
                    v548.GroupIcon.Image = "rbxthumb://type=GroupIcon&id=" .. val_11.Id .. "&w=150&h=150"
                    v548.GroupName.Text = val_11.Name
                    v548.ID.Text = tostring(val_11.Id)
                    v548.ImageButton.MouseButton1Click:Connect(function() -- line: 4072
                        -- upvalues:
                        --  [1] T7b6e891cbad (ref)
                        --  [2] val_11 (copy)

                        T7b6e891cbad:FireServer("JoinCrew", val_11.Id)
                    end)
                end
            end
        end

        local ScrollingFrame_2 = Wowww.Crew.Top50.ScrollingFrame
        local Template_2 = ScrollingFrame_2.Template

        local function v1160() -- line: 4088
            -- upvalues:
            --  [1] ScrollingFrame_2 (copy)
            --  [2] Template_2 (copy)

            for _, child_5 in ipairs(ScrollingFrame_2:GetChildren()) do
                if child_5:IsA("Frame") and child_5.Name == Template_2.Name and child_5 ~= Template_2 then
                    child_5:Destroy()
                end
            end
        end

        local function v1161() -- line: 4102
            -- upvalues:
            --  [1] ReplicatedStorage (copy)

            local M9b8fdd71902 = ReplicatedStorage.Replicated.x43ebba2c37e.b6f61390acd4:FindFirstChild(
                "m9b8fdd71902"
            )

            if not M9b8fdd71902 then
                return nil
            end

            local v551 = nil
            local Success_1, Result_1 = pcall(function() -- line: 4114
                -- upvalues:
                --  [1] v551 (ref)
                --  [2] M9b8fdd71902 (copy)

                v551 = M9b8fdd71902:InvokeServer("GetCrewTopLeaderboard")
            end)

            if not Success_1 then
                warn("Error invoking GameRemoteFunction: " .. tostring(Result_1))

                return nil
            end

            if typeof(v551) ~= "table" then
                warn("MainRemoteFunction did not return a table. Received:", (typeof(v551)))

                return nil
            end

            return v551
        end

        local function GetDaysRemainingInMonth() -- line: 4142
            local date = os.date("*t")

            return os.date("%d", os.time({ year = date.year, month = date.month + 1, day = 0 })) - date.day
        end

        local function v1164() -- line: 4162
            -- upvalues:
            --  [1] v1160 (copy)
            --  [2] v1161 (copy)
            --  [3] v1164 (copy)
            --  [4] GetDaysRemainingInMonth (copy)
            --  [5] Wowww (copy)
            --  [6] Template_2 (copy)
            --  [7] GroupService (copy)
            --  [8] ScrollingFrame_2 (copy)

            v1160()
            local v554 = v1161()

            if not v554 then
                task.delay(1, v1164)

                return
            end

            local v555 = GetDaysRemainingInMonth()

            if v555 ~= nil then
                local DaysTillResetLabel = Wowww.Crew.Top50:FindFirstChild("DaysTillResetLabel")

                if DaysTillResetLabel and DaysTillResetLabel:IsA("TextLabel") then
                    DaysTillResetLabel.Text = "Days till reset: " .. tostring(v555)
                else
                    warn("DaysTillResetLabel not found or is not a TextLabel.")
                end
            end

            for _, val_12 in ipairs(v554) do
                local v556 = val_12[1]
                local v557 = val_12[3]
                local v558 = val_12[2]
                local v559 = Template_2:Clone()
                v559.Visible = true

                if v559:FindFirstChild("GroupId") and v559.GroupId:IsA("TextLabel") then
                    v559.GroupId.Text = tostring(v556)
                end

                if v559:FindFirstChild("Amount") and v559.Amount:IsA("TextLabel") then
                    v559.Amount.Text = tostring(v558)
                end

                task.spawn(function() -- line: 4219
                    -- upvalues:
                    --  [1] GroupService (ref)
                    --  [2] v556 (copy)
                    --  [3] v559 (copy)

                    local Success_2, Result_2 = pcall(function() -- line: 4221
                        -- upvalues:
                        --  [1] GroupService (ref)
                        --  [2] v556 (ref)

                        return GroupService:GetGroupInfoAsync(v556)
                    end)

                    if Success_2 and Result_2 then
                        if v559:FindFirstChild("GroupIcon") and v559.GroupIcon:IsA("ImageLabel") then
                            v559.GroupIcon.Image = "rbxthumb://type=GroupIcon&id=" .. v556 .. "&w=150&h=150"
                        end

                        if v559:FindFirstChild("GroupName") and v559.GroupName:IsA("TextLabel") then
                            v559.GroupName.Text = Result_2.Name
                        end
                    end
                end)

                if v557 == 1 and v559:FindFirstChild("1") and v559["1"]:IsA("Frame") then
                    v559["1"].Visible = true
                elseif v557 == 2 and v559:FindFirstChild("2") and v559["2"]:IsA("Frame") then
                    v559["2"].Visible = true
                elseif v557 == 3 and v559:FindFirstChild("3") and v559["3"]:IsA("Frame") then
                    v559["3"].Visible = true
                end

                v559.LayoutOrder = v557
                v559.Parent = ScrollingFrame_2
            end
        end

        task.delay(2, function() -- line: 4272
            -- upvalues:
            --  [1] v1164 (copy)

            v1164()
            task.spawn(function() -- line: 4276
                -- upvalues:
                --  [1] v1164 (ref)

                while true do
                    if not task.wait(30) then
                        break
                    end

                    v1164()
                end
            end)
        end)
        CrewJoin.Refresh.MouseButton1Click:Connect(v924)
        v924()
        T7b6e891cbad.OnClientEvent:Connect(function(arguments_1) -- line: 4292
            if arguments_1 == "updateCrewStuff" then
                updateCrewStuff()
            end
        end)
        Wowww:WaitForChild("Animations")
        local Animations = Wowww.Animations
        local List = Animations.List
        local v560 = Animations.Bar
        local v561 = v560.CloseButton
        local Template_3 = List.Template
        local v562 = false
        local v563 = nil
        task.spawn(function() -- line: 4319
            -- upvalues:
            --  [1] ReplicatedStorage (copy)
            --  [2] v563 (ref)

            local Success_3, Result_3 = pcall(function() -- line: 4320
                -- upvalues:
                --  [1] ReplicatedStorage (ref)

                return require(
                    ReplicatedStorage.Replicated.Game.Modules:WaitForChild("EmotePredict", 10)
                )
            end)

            if Success_3 then
                v563 = Result_3
            end
        end)

        local function playAnimation(arg72) -- line: 4324
            -- upvalues:
            --  [1] v562 (ref)
            --  [2] v563 (ref)
            --  [3] T7b6e891cbad (copy)

            if _G.__AnimKeybindEditing or v562 then
                return
            end

            v562 = true

            if v563 then
                v563.Play(T7b6e891cbad, arg72)
            else
                T7b6e891cbad:FireServer("AnimationPack", arg72)
            end

            task.delay(0.2, function() -- line: 4335
                -- upvalues:
                --  [1] v562 (ref)

                v562 = false
            end)
        end

        local _ = function(arg73) --[[ openAnimations ]] -- line: 4340
            -- upvalues:
            --  [1] T7b6e891cbad (copy)
            --  [2] List (copy)
            --  [3] v560 (copy)
            --  [4] v561 (copy)

            _G.__AnimationsPackOpen = arg73
            T7b6e891cbad:FireServer("ChangeSettings", "AnimationsOpen", arg73)
            List.Visible = arg73
            v560.Visible = arg73
            v561.Visible = arg73
        end

        Animations.Activated:Connect(function() -- line: 4348
            -- upvalues:
            --  [1] List (copy)
            --  [2] T7b6e891cbad (copy)
            --  [3] v560 (copy)
            --  [4] v561 (copy)

            local v564 = not List.Visible
            _G.__AnimationsPackOpen = v564
            T7b6e891cbad:FireServer("ChangeSettings", "AnimationsOpen", v564)
            List.Visible = v564
            v560.Visible = v564
            v561.Visible = v564
        end)
        v561.Activated:Connect(function() -- line: 4352
            -- upvalues:
            --  [1] T7b6e891cbad (copy)
            --  [2] List (copy)
            --  [3] v560 (copy)
            --  [4] v561 (copy)

            _G.__AnimationsPackOpen = false
            T7b6e891cbad:FireServer("ChangeSettings", "AnimationsOpen", false)
            List.Visible = false
            v560.Visible = false
            v561.Visible = false
        end)
        task.spawn(function() -- line: 4357
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] T7b6e891cbad (copy)
            --  [3] List (copy)
            --  [4] v560 (copy)
            --  [5] v561 (copy)

            if _G.__AnimationsPackOpen == true then
                return
            end

            local v565 = LocalPlayer:FindFirstChild("DataFolder") or LocalPlayer:WaitForChild(
                "DataFolder",
                15
            )

            if not v565 then
                return
            end

            local v566 = v565:FindFirstChild("Information") or v565:WaitForChild("Information", 15)

            if not v566 then
                return
            end

            v565 = v566:FindFirstChild("AnimationsOpen") or v566:WaitForChild("AnimationsOpen", 15)

            if v565 and v565.Value then
                _G.__AnimationsPackOpen = true
                T7b6e891cbad:FireServer("ChangeSettings", "AnimationsOpen", true)
                List.Visible = true
                v560.Visible = true
                v561.Visible = true
            end
        end)

        if _G.__AnimationsPackOpen == true then
            _G.__AnimationsPackOpen = true
            T7b6e891cbad:FireServer("ChangeSettings", "AnimationsOpen", true)
            List.Visible = true
            v560.Visible = true
            v561.Visible = true
        end

        for _, val_13 in ipairs(
            {
                "Dance2",
                "Lean",
                "Lay",
                "Dance1",
                "Greet",
                "Praying",
                "Chest Pump",
                "Yungblud Happier Jump"
            }
        ) do
            local v567 = Template_3:Clone()
            v567.Name = val_13
            local Label = v567:FindFirstChild("Label")

            if Label then
                Label.Text = val_13
            end

            v567.Visible = true
            v567.Parent = List
            v567.Activated:Connect(function() -- line: 4381
                -- upvalues:
                --  [1] playAnimation (copy)
                --  [2] val_13 (copy)

                playAnimation(val_13)
            end)
        end

        v561 = _G.CameraFOV
        v560 = tonumber(v561)

        if _G.CameraFOV and v560 then
            v560 = _G.CameraFOV
            CurrentCamera.FieldOfView = v560
        end

        local function DH_ApplyFov() -- line: 4399
            -- upvalues:
            --  [1] Wowww (copy)
            --  [2] CurrentCamera (copy)

            local Text = Wowww.Crew.Settings.Frame.InnerFrame.List.FOV.IDBox.Text

            if Text and tonumber(Text) then
                local clampedValue = math.clamp(tonumber(Text), 70, 120)
                CurrentCamera.FieldOfView = clampedValue
                game.ReplicatedStorage.Replicated.x43ebba2c37e.Remotes.cfd000ac7bfd:FireServer(
                    CurrentCamera.FieldOfView
                )
                _G.CameraFOV = clampedValue
                task.spawn(function() -- line: 4415
                    -- upvalues:
                    --  [1] clampedValue (copy)

                    local Success_4, Result_4 = pcall(function() -- line: 4415
                        return require(
                            game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                "ClientPrefs",
                                10
                            )
                        )
                    end)
                    local v569 = Success_4 and Result_4 or nil

                    if v569 then
                        v569.Set("FOV", clampedValue)
                    end
                end)
            end
        end

        v560 = Wowww.Crew.Settings.Frame.InnerFrame.List.FOV.TextButton.Activated
        v560:connect(DH_ApplyFov)
        v560 = task.spawn

        function v561() -- line: 4421
            -- upvalues:
            --  [1] Wowww (copy)
            --  [2] DH_ApplyFov (copy)

            local v570, Result_5 = pcall(function() -- line: 4422
                return require(
                    game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                        "ClientPrefs",
                        10
                    )
                )
            end)
            local v571 = v570 and Result_5 or nil
            v570 = v571

            if v570 then
                v570 = tonumber(v571.Get("FOV", nil))
            end

            if v570 and not _G.CameraFOV then
                Wowww.Crew.Settings.Frame.InnerFrame.List.FOV.IDBox.Text = tostring(
                    (math.clamp(v570, 70, 120))
                )
                DH_ApplyFov()
            end
        end

        v560(v561)
        v560 = Wowww.Crew.Settings.Frame.InnerFrame.List.FOV.IDBox.FocusLost
        v560:Connect(function(arg74) -- line: 4428
            -- upvalues:
            --  [1] DH_ApplyFov (copy)

            if arg74 then
                DH_ApplyFov()
            end
        end)
        v560 = Wowww.Crew.Settings.Frame.InnerFrame.List
        v561 = v560:FindFirstChild("DisableAuras")

        if v561 then
            v560 = v561.SwitchFrame.Switch

            local function paint(arg75, arg76) -- line: 4436
                -- upvalues:
                --  [1] TweenService (copy)
                --  [2] v560 (copy)

                local New_57 = TweenInfo.new
                local v572 = if not arg76 then 0.5 else 0
                New_57 = New_57(v572)
                local t_46 = { BackgroundColor3 = nil, Position = nil }
                v572 = TweenService
                local v573 = v560
                t_46.BackgroundColor3 = arg75 and Color3.new(0, 1, 0) or Color3.new(
                    0.839216,
                    0.180392,
                    0.180392
                )
                t_46.Position = arg75 and UDim2.new(0.5, 0, 0, 0) or UDim2.new(0, 0, 0, 0)
                v572:Create(v573, New_57, t_46):Play()
                local t_47 = { Color = nil }
                local v575 = TweenService
                local UIStroke = v560.UIStroke
                t_47.Color = arg75 and Color3.new(0, 1, 0.0313725) or Color3.new(1, 0, 0.0156863)
                v575:Create(UIStroke, New_57, t_47):Play()
            end

            local _ = function() --[[ setting ]] -- line: 4441
                -- upvalues:
                --  [1] LocalPlayer (copy)

                local DataFolder_2 = LocalPlayer:FindFirstChild("DataFolder")
                local v576 = DataFolder_2

                if v576 then
                    v576 = DataFolder_2:FindFirstChild("Information")
                end

                local v577 = v576

                if v577 then
                    v577 = v576:FindFirstChild("DisableAuras")
                end

                return v577
            end

            v561.SwitchFrame.TextButton.Activated:Connect(function() -- line: 4446
                -- upvalues:
                --  [1] LocalPlayer (copy)
                --  [2] T7b6e891cbad (copy)
                --  [3] paint (copy)

                local DataFolder_3 = LocalPlayer:FindFirstChild("DataFolder")
                local v578 = DataFolder_3

                if v578 then
                    v578 = DataFolder_3:FindFirstChild("Information")
                end

                local v579 = v578

                if v579 then
                    v579 = v578:FindFirstChild("DisableAuras")
                end

                if not v579 then
                    return
                end

                v579.Value = not v579.Value
                T7b6e891cbad:FireServer("ChangeSettings", "DisableAuras", v579.Value)
                paint(v579.Value)
            end)
            task.spawn(function() -- line: 4453
                -- upvalues:
                --  [1] LocalPlayer (copy)
                --  [2] paint (copy)

                local DisableAuras = LocalPlayer:WaitForChild("DataFolder", math.huge):WaitForChild(
                    "Information",
                    math.huge
                ):WaitForChild("DisableAuras", 30)

                if DisableAuras then
                    task.wait(1)
                    paint(DisableAuras.Value, true)
                end
            end)
        end

        v560 = Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.TextButton.Activated
        v560:Connect(function() -- line: 4464
            -- upvalues:
            --  [1] Wowww (copy)
            --  [2] T7b6e891cbad (copy)
            --  [3] TweenService (copy)

            local TextButton = Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.TextButton
            TextButton.Active = false
            local DataFolder_4 = game.Players.LocalPlayer:FindFirstChild("DataFolder")

            if not DataFolder_4 then
                TextButton.Active = true

                return
            end

            local Information = DataFolder_4:FindFirstChild("Information")

            if not Information then
                TextButton.Active = true

                return
            end

            local v581 = Information:FindFirstChild("DamageCounter")

            if not v581 then
                v581 = Instance.new("BoolValue")
                v581.Name = "DamageCounter"
                v581.Value = false
                v581.Parent = Information
            end

            v581.Value = not v581.Value
            T7b6e891cbad:FireServer("ChangeSettings", "DamageCounter", v581.Value)

            if v581.Value then
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(0, 1, 0.0313725) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
            else
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
            end

            TextButton.Active = true
        end)
        v560 = task.spawn

        function v561() -- line: 4563
            -- upvalues:
            --  [1] LocalPlayer_2 (copy)
            --  [2] TweenService (copy)
            --  [3] Wowww (copy)

            local DamageCounter = LocalPlayer_2:WaitForChild("DataFolder", math.huge):WaitForChild(
                "Information"
            ):WaitForChild("DamageCounter")
            task.wait(1)

            if DamageCounter.Value then
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(0, 1, 0.0313725) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DamageCounter.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
            end
        end

        v560(v561)
        v560 = Wowww.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.TextButton.Activated
        v560:Connect(function() -- line: 4602
            -- upvalues:
            --  [1] Wowww (copy)
            --  [2] T7b6e891cbad (copy)
            --  [3] TweenService (copy)

            local TextButton_1 = Wowww.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.TextButton
            TextButton_1.Active = false
            local DataFolder_5 = game.Players.LocalPlayer:FindFirstChild("DataFolder")

            if not DataFolder_5 then
                warn(">> Datafolder not found for player.")
                TextButton_1.Active = true

                return
            end

            local Information_1 = DataFolder_5:FindFirstChild("Information")

            if not Information_1 then
                warn(">> Data information not found for player.")
                TextButton_1.Active = true

                return
            end

            local v591 = Information_1:FindFirstChild("DisableChairs")

            if not v591 then
                v591 = Instance.new("BoolValue")
                v591.Name = "DisableChairs"
                v591.Value = false
                v591.Parent = Information_1
            end

            v591.Value = not v591.Value
            T7b6e891cbad:FireServer("ChangeSettings", "DisableChairs", v591.Value)
            task.delay(1.1, function() -- line: 4655
                -- upvalues:
                --  [1] TextButton_1 (copy)

                TextButton_1.Active = true
            end)

            local function disableAllSeats(arg77) -- line: 4658
                for key_20, descendant in ipairs(workspace:GetDescendants()) do
                    if key_20 % 2500 == 0 then
                        task.wait()
                    end

                    if descendant:IsA("Seat") or descendant:IsA("VehicleSeat") then
                        if arg77 then
                            pcall(function() -- line: 4666
                                -- upvalues:
                                --  [1] descendant (copy)

                                local SeatWeld = descendant:FindFirstChild("SeatWeld")
                                local Character_1 = game.Players.LocalPlayer.Character

                                if SeatWeld and SeatWeld.Part1 and Character_1 and SeatWeld.Part1:IsDescendantOf(
                                    Character_1
                                ) then
                                    Character_1:FindFirstChildOfClass("Humanoid").Sit = false
                                end
                            end)
                            descendant.CanTouch = false
                        else
                            descendant.CanTouch = true
                        end
                    end
                end
            end

            if not v591.Value then
                disableAllSeats(false)
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()

                return
            end

            disableAllSeats(true)
            TweenService:Create(
                Wowww.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0, 1, 0) }
            ):Play()
            TweenService:Create(
                Wowww.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(0, 1, 0.0313725) }
            ):Play()
            TweenService:Create(
                Wowww.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()
        end)
        v560 = task.spawn

        function v561() -- line: 4735
            -- upvalues:
            --  [1] LocalPlayer_2 (copy)
            --  [2] Wowww (copy)
            --  [3] TweenService (copy)

            local DisableChairs = LocalPlayer_2:WaitForChild("DataFolder", math.huge):WaitForChild(
                "Information"
            ):WaitForChild("DisableChairs")

            local function disableAllSeats_1(arg78) --[[ disableAllSeats ]] -- line: 4745
                for key_21, descendant_1 in ipairs(workspace:GetDescendants()) do
                    if key_21 % 2500 == 0 then
                        task.wait()
                    end

                    if descendant_1:IsA("Seat") or descendant_1:IsA("VehicleSeat") then
                        if arg78 then
                            pcall(function() -- line: 4753
                                -- upvalues:
                                --  [1] descendant_1 (copy)

                                local SeatWeld_1 = descendant_1:FindFirstChild("SeatWeld")
                                local Character_2 = game.Players.LocalPlayer.Character

                                if
                                    SeatWeld_1
                                    and SeatWeld_1.Part1
                                    and Character_2
                                    and SeatWeld_1.Part1:IsDescendantOf(Character_2)
                                then
                                    Character_2:FindFirstChildOfClass("Humanoid").Sit = false
                                end
                            end)
                            descendant_1.CanTouch = false
                        else
                            descendant_1.CanTouch = true
                        end
                    end
                end
            end

            local Switch_10 = Wowww.Crew.Settings.Frame.InnerFrame.List.DisableChairs.SwitchFrame.Switch

            local function updateSwitchUI(arg79) -- line: 4769
                -- upvalues:
                --  [1] TweenService (ref)
                --  [2] Switch_10 (copy)

                if not arg79 then
                    TweenService:Create(
                        Switch_10,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                    ):Play()
                    TweenService:Create(
                        Switch_10.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(1, 0, 0.0156863) }
                    ):Play()
                    TweenService:Create(
                        Switch_10,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0, 0, 0, 0) }
                    ):Play()

                    return
                end

                TweenService:Create(
                    Switch_10,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                TweenService:Create(
                    Switch_10.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(0, 1, 0.0313725) }
                ):Play()
                TweenService:Create(
                    Switch_10,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
            end

            local function applySeatState() -- line: 4817
                -- upvalues:
                --  [1] disableAllSeats_1 (copy)
                --  [2] DisableChairs (copy)
                --  [3] updateSwitchUI (copy)

                disableAllSeats_1(DisableChairs.Value)
                updateSwitchUI(DisableChairs.Value)
            end

            task.wait(1)
            disableAllSeats_1(DisableChairs.Value)
            updateSwitchUI(DisableChairs.Value)
            DisableChairs.Changed:Connect(applySeatState)
            workspace.DescendantAdded:Connect(function(descendant_2: Instance) -- line: 4836
                -- upvalues:
                --  [1] DisableChairs (copy)

                if DisableChairs.Value and (descendant_2:IsA("Seat") or descendant_2:IsA(
                    "VehicleSeat"
                )) then
                    pcall(function() -- line: 4840
                        -- upvalues:
                        --  [1] descendant_2 (copy)

                        descendant_2:Sit(nil)
                    end)
                    descendant_2.CanTouch = false
                end
            end)
        end

        v560(v561)
        v560 = game.ReplicatedStorage.Replicated.x43ebba2c37e.Remotes.cfd000ac7bfd.OnClientEvent
        v560:Connect(function(arg81) -- line: 4851
            -- upvalues:
            --  [1] CurrentCamera (copy)

            CurrentCamera.FieldOfView = arg81
        end)
        v561 = LocalPlayer:FindFirstChild("DataFolder")

        if v561 then
            v561 = LocalPlayer.DataFolder.Information:FindFirstChild("Headless")
        end

        v560 = v561 and v561.Value == true
        v561 = Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.TextButton.Activated
        v561:Connect(function() -- line: 4861
            -- upvalues:
            --  [1] v560 (ref)
            --  [2] T7b6e891cbad (copy)
            --  [3] TweenService (copy)
            --  [4] Wowww (copy)

            v560 = not v560
            T7b6e891cbad:FireServer("ChangeSettings", "Headless", v560)

            if v560 then
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(0, 1, 0.0313725) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
                _G.Notification("Headless is now applied! (requires reset.)")

                return
            end

            TweenService:Create(
                Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
            ):Play()
            TweenService:Create(
                Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(1, 0, 0.0156863) }
            ):Play()
            TweenService:Create(
                Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0, 0, 0, 0) }
            ):Play()
            _G.Notification("Headless is now disabled! (requires reset.)")
        end)
        local v617 = LocalPlayer:FindFirstChild("DataFolder")

        if v617 then
            v617 = LocalPlayer.DataFolder.Information:FindFirstChild("Korblox")
        end

        v561 = v617 and v617.Value == true

        local function v625() -- line: 4920
            -- upvalues:
            --  [1] v561 (ref)
            --  [2] T7b6e891cbad (copy)
            --  [3] TweenService (copy)
            --  [4] Wowww (copy)

            v561 = not v561
            T7b6e891cbad:FireServer("ChangeSettings", "Korblox", v561)

            if v561 then
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0, 1, 0) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(0, 1, 0.0313725) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0.5, 0, 0, 0) }
                ):Play()
                _G.Notification("Korblox is now applied!")

                return
            end

            TweenService:Create(
                Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
            ):Play()
            TweenService:Create(
                Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke,
                TweenInfo.new(0.5),
                { Color = Color3.new(1, 0, 0.0156863) }
            ):Play()
            TweenService:Create(
                Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch,
                TweenInfo.new(0.5),
                { Position = UDim2.new(0, 0, 0, 0) }
            ):Play()
            _G.Notification("Korblox is now disabled!")
        end

        Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.TextButton.Activated:Connect(
            v625
        )

        local function v626() -- line: 4976
            -- upvalues:
            --  [1] Wowww (copy)

            local LoadoutNEW = Wowww.Crew:FindFirstChild("LoadoutNEW")

            if LoadoutNEW then
                LoadoutNEW.Visible = true
            else
                Wowww.Crew.Loadout.Visible = true
            end

            Wowww.Crew.Settings.Visible = false
        end

        Wowww.Crew.Settings.Frame.InnerFrame.List.Loadout.TextButton.Activated:Connect(v626)
        local Crew_11 = Wowww:FindFirstChild("Crew")
        local v629 = Crew_11

        if v629 then
            v629 = Crew_11:FindFirstChild("Profile")
        end

        local v631 = nil

        if v629 then
            v629.Visible = false
        end

        local function openProfile(arg82) -- line: 4998
            -- upvalues:
            --  [1] v629 (copy)
            --  [2] v631 (ref)

            if not arg82 or not v629 then
                return
            end

            v631 = arg82
            v629.Display.Text = arg82.DisplayName
            v629.ID.Text = "ID : " .. tostring(arg82.UserId)
            v629.User.Text = "@" .. arg82.Name
            v629.Icon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. arg82.UserId .. "&w=150&h=150"
            local v633

            if v629:FindFirstChild("Check") then
                local Check = v629.Check
                v633 = string.lower(arg82.Name) == "__removed_Zois_King30" or string.lower(
                    arg82.Name
                ) == "__removed_gainersalts1" or string.lower(arg82.Name) == "skrskrfanta5" or string.lower(
                    arg82.Name
                ) == "__removed_Lecraxzy"
                Check.Visible = v633
            end

            local DataFolder_6 = arg82:FindFirstChild("DataFolder")
            v633 = DataFolder_6

            if v633 then
                v633 = DataFolder_6:FindFirstChild("Information")
            end

            local Stats = v629:FindFirstChild("Stats")

            if v633 and Stats then
                local v634 = 0
                local Stomps = v633:FindFirstChild("Stomps")

                if Stomps then
                    v634 = Stomps.Value
                end

                local v635 = Stats:FindFirstChild("Kills")

                if v635 then
                    local Reply = v635:FindFirstChild("Reply")

                    if Reply then
                        Reply.Text = tostring(v634)
                    end
                end

                v635 = 0
                local Deaths = v633:FindFirstChild("Deaths")

                if Deaths then
                    v635 = Deaths.Value
                end

                local v636 = v634 + v635
                local Deaths_1 = Stats:FindFirstChild("Deaths")

                if Deaths_1 then
                    local Reply_1 = Deaths_1:FindFirstChild("Reply")

                    if Reply_1 then
                        if v636 > 0 then
                            Reply_1.Text = tostring((math.floor(v635 / v636 * 100))) .. "%"
                        else
                            Reply_1.Text = "0%"
                        end
                    end
                end

                local KD = Stats:FindFirstChild("KD")

                if KD then
                    v635 = KD:FindFirstChild("Reply")

                    if v635 then
                        if v636 > 0 then
                            v635.Text = tostring((math.floor(v634 / v636 * 100))) .. "%"
                        else
                            v635.Text = "0%"
                        end
                    end
                end

                local BanCount = v633:FindFirstChild("BanCount")
                local Banned = Stats:FindFirstChild("Banned")

                if Banned then
                    v634 = Banned:FindFirstChild("Reply")

                    if v634 then
                        local v637 = BanCount and BanCount.Value or 0
                        v634.Text = "x" .. tostring(v637)
                    end
                end

                local Currency = DataFolder_6:FindFirstChild("Currency")
                local Currency_1 = Stats:FindFirstChild("Currency")

                if Currency_1 then
                    local Reply_2 = Currency_1:FindFirstChild("Reply")

                    if Reply_2 then
                        local v638 = Currency and Currency.Value or 0
                        Reply_2.Text = "$" .. tostring(v638):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub(
                            "^,",
                            ""
                        )
                    end
                end
            end

            v629.Visible = true
        end

        local Crew_1 = Wowww.Crew.Settings.Frame.InnerFrame.List.Profile:FindFirstChild(
            "TextButton"
        )

        if Crew_1 then
            Crew_1.MouseButton1Click:Connect(function() -- line: 5079
                -- upvalues:
                --  [1] openProfile (copy)
                --  [2] LocalPlayer (copy)
                --  [3] Wowww (copy)

                openProfile(LocalPlayer)
                Wowww.Crew.Settings.Visible = false
            end)
        end

        if v629 then
            local CloseButton = v629:FindFirstChild("CloseButton")

            if CloseButton and CloseButton:IsA("GuiButton") then
                CloseButton.MouseButton1Click:Connect(function() -- line: 5088
                    -- upvalues:
                    --  [1] v629 (copy)
                    --  [2] v631 (ref)

                    v629.Visible = false
                    v631 = nil
                end)
            end
        end

        local AutoReload = LocalPlayer_2.DataFolder.Information:WaitForChild("AutoReload")
        local Value_6 = AutoReload.Value

        if Value_6 then
            local Switch_19 = Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch
            v642 = TweenInfo.new(0.5)
            TweenService:Create(
                Switch_19,
                v642,
                { BackgroundColor3 = Color3.new(0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0) }
            ):Play()
            v642 = TweenInfo.new
            local UIStroke_12 = Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke
            v642 = v642(0.5)
            TweenService:Create(UIStroke_12, v642, { Color = Color3.new(0, 1, 0.0313725) }):Play()
        else
            v642 = TweenInfo.new
            local Switch_20 = Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch
            v642 = v642(0.5)
            TweenService:Create(
                Switch_20,
                v642,
                {
                    BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392),
                    Position = UDim2.new(0, 0, 0, 0)
                }
            ):Play()
            v642 = TweenInfo.new
            local UIStroke_13 = Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke
            v642 = v642(0.5)
            TweenService:Create(UIStroke_13, v642, { Color = Color3.new(1, 0, 0.0156863) }):Play()
        end

        Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 5136
                -- upvalues:
                --  [1] Value_6 (ref)
                --  [2] AutoReload (copy)
                --  [3] T7b6e891cbad (copy)
                --  [4] TweenService (copy)
                --  [5] Wowww (copy)

                Value_6 = not Value_6
                AutoReload.Value = Value_6
                T7b6e891cbad:FireServer("ChangeSettings", "AutoReload", Value_6)

                if Value_6 then
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()

                    return
                end

                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.AutoReload.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
            end
        )
        local v649 = 0

        function v642() -- line: 5191
            -- upvalues:
            --  [1] Value_6 (ref)
            --  [2] v649 (ref)
            --  [3] LocalPlayer_2 (copy)
            --  [4] T7b6e891cbad (copy)

            if not Value_6 or os.clock() - v649 < 0.5 then
                return
            end

            local Character_3 = LocalPlayer_2.Character

            if not Character_3 then
                return
            end

            local Tool = Character_3:FindFirstChildWhichIsA("Tool")

            if not Tool then
                return
            end

            local Ammo = Tool:FindFirstChild("Ammo")
            local MaxAmmo = Tool:FindFirstChild("MaxAmmo")

            if Ammo and MaxAmmo and Ammo.Value == 0 and Ammo.Value < MaxAmmo.Value then
                v649 = os.clock()
                T7b6e891cbad:FireServer("Reload", true)
            end
        end

        RunService.RenderStepped:Connect(v642)
        local t_91 = {}
        local MuteGunSounds = LocalPlayer_2.DataFolder.Information:WaitForChild("MuteGunSounds")
        local v642 = if MuteGunSounds.Value ~= true then false else true
        _G.MuteGunSounds = v642

        local _ = function(arg83) --[[ rsv ]] -- line: 5231
            -- upvalues:
            --  [1] t_91 (copy)

            if not arg83 then
                return
            end

            local DHOrigVolume = arg83:GetAttribute("DH_OrigVolume")

            if DHOrigVolume ~= nil then
                arg83.Volume = DHOrigVolume
                arg83:SetAttribute("DH_OrigVolume", nil)
            end

            t_91[arg83] = nil
        end

        local _ = function(arg84) --[[ ms ]] -- line: 5250
            -- upvalues:
            --  [1] t_91 (copy)

            if not arg84 then
                return
            end

            t_91[arg84] = true

            if arg84:GetAttribute("DH_OrigVolume") == nil and arg84.Volume > 0 then
                arg84:SetAttribute("DH_OrigVolume", arg84.Volume)
            end

            arg84:Stop()
            arg84.Volume = 0
        end

        local _ = function(arg85) --[[ ss ]] -- line: 5265
            -- upvalues:
            --  [1] v642 (ref)
            --  [2] t_91 (copy)

            if not arg85 then
                return
            end

            if v642 and arg85 then
                t_91[arg85] = true

                if arg85:GetAttribute("DH_OrigVolume") == nil and arg85.Volume > 0 then
                    arg85:SetAttribute("DH_OrigVolume", arg85.Volume)
                end

                arg85:Stop()
                arg85.Volume = 0
            end

            arg85.Played:Connect(function() -- line: 5275
                -- upvalues:
                --  [1] v642 (ref)
                --  [2] arg85 (copy)
                --  [3] t_91 (ref)

                if v642 then
                    local v650 = arg85

                    if not v650 then
                        return
                    end

                    t_91[v650] = true

                    if v650:GetAttribute("DH_OrigVolume") == nil and v650.Volume > 0 then
                        v650:SetAttribute("DH_OrigVolume", v650.Volume)
                    end

                    v650:Stop()
                    v650.Volume = 0
                end
            end)
        end

        local function cs() -- line: 5288
            -- upvalues:
            --  [1] v642 (ref)
            --  [2] t_91 (copy)

            for key_22, descendant_3 in ipairs(workspace:GetDescendants()) do
                if key_22 % 2500 == 0 then
                    task.wait()
                end

                if descendant_3:IsA("Tool") and descendant_3:FindFirstChild("Handle") then
                    local ShootSound = descendant_3.Handle:FindFirstChild("ShootSound")

                    if ShootSound and ShootSound:IsA("Sound") and ShootSound then
                        if v642 and ShootSound then
                            t_91[ShootSound] = true

                            if ShootSound:GetAttribute("DH_OrigVolume") == nil and ShootSound.Volume > 0 then
                                ShootSound:SetAttribute("DH_OrigVolume", ShootSound.Volume)
                            end

                            ShootSound:Stop()
                            ShootSound.Volume = 0
                        end

                        ShootSound.Played:Connect(function() -- line: 5275
                            -- upvalues:
                            --  [1] v642 (ref)
                            --  [2] ShootSound (copy)
                            --  [3] t_91 (ref)

                            if v642 then
                                local v653 = ShootSound

                                if not v653 then
                                    return
                                end

                                t_91[v653] = true

                                if v653:GetAttribute("DH_OrigVolume") == nil and v653.Volume > 0 then
                                    v653:SetAttribute("DH_OrigVolume", v653.Volume)
                                end

                                v653:Stop()
                                v653.Volume = 0
                            end
                        end)
                    end

                    local ShootSound = descendant_3.Handle:FindFirstChild("MG")

                    if ShootSound and ShootSound:IsA("Sound") and ShootSound then
                        if v642 and ShootSound then
                            t_91[ShootSound] = true

                            if ShootSound:GetAttribute("DH_OrigVolume") == nil and ShootSound.Volume > 0 then
                                ShootSound:SetAttribute("DH_OrigVolume", ShootSound.Volume)
                            end

                            ShootSound:Stop()
                            ShootSound.Volume = 0
                        end

                        ShootSound.Played:Connect(function() -- line: 5275
                            -- upvalues:
                            --  [1] v642 (ref)
                            --  [2] ShootSound (copy)
                            --  [3] t_91 (ref)

                            if v642 then
                                local v654 = ShootSound

                                if not v654 then
                                    return
                                end

                                t_91[v654] = true

                                if v654:GetAttribute("DH_OrigVolume") == nil and v654.Volume > 0 then
                                    v654:SetAttribute("DH_OrigVolume", v654.Volume)
                                end

                                v654:Stop()
                                v654.Volume = 0
                            end
                        end)
                    end
                end
            end
        end

        local function has(arg86) -- line: 5317
            -- upvalues:
            --  [1] t_91 (copy)

            for key_23, descendant_4 in ipairs(workspace:GetDescendants()) do
                if key_23 % 2500 == 0 then
                    task.wait()
                end

                if descendant_4:IsA("Tool") and descendant_4:FindFirstChild("Handle") then
                    local ShootSound_1 = descendant_4.Handle:FindFirstChild("ShootSound")

                    if ShootSound_1 and ShootSound_1:IsA("Sound") then
                        if arg86 then
                            if ShootSound_1 then
                                t_91[ShootSound_1] = true

                                if ShootSound_1:GetAttribute("DH_OrigVolume") == nil and ShootSound_1.Volume > 0 then
                                    ShootSound_1:SetAttribute("DH_OrigVolume", ShootSound_1.Volume)
                                end

                                ShootSound_1:Stop()
                                ShootSound_1.Volume = 0
                            end
                        elseif ShootSound_1 then
                            local DHOrigVolume_1 = ShootSound_1:GetAttribute("DH_OrigVolume")

                            if DHOrigVolume_1 ~= nil then
                                ShootSound_1.Volume = DHOrigVolume_1
                                ShootSound_1:SetAttribute("DH_OrigVolume", nil)
                            end

                            t_91[ShootSound_1] = nil
                        end
                    end

                    local MG = descendant_4.Handle:FindFirstChild("MG")

                    if MG and MG:IsA("Sound") then
                        if arg86 then
                            if MG then
                                t_91[MG] = true

                                if MG:GetAttribute("DH_OrigVolume") == nil and MG.Volume > 0 then
                                    MG:SetAttribute("DH_OrigVolume", MG.Volume)
                                end

                                MG:Stop()
                                MG.Volume = 0
                            end
                        elseif MG then
                            local DHOrigVolume_2 = MG:GetAttribute("DH_OrigVolume")

                            if DHOrigVolume_2 ~= nil then
                                MG.Volume = DHOrigVolume_2
                                MG:SetAttribute("DH_OrigVolume", nil)
                            end

                            t_91[MG] = nil
                        end
                    end
                end
            end
        end

        cs()
        MuteGunSounds.Changed:Connect(function(arg87) -- line: 5366
            -- upvalues:
            --  [1] v642 (ref)
            --  [2] has (copy)

            v642 = arg87 == true
            _G.MuteGunSounds = v642
            task.spawn(has, v642)
        end)
        workspace.DescendantAdded:Connect(function(descendant_7: Instance) -- line: 5376
            -- upvalues:
            --  [1] v642 (ref)
            --  [2] t_91 (copy)

            task.wait(0.1)

            if descendant_7:IsA("Tool") then
                if descendant_7:FindFirstChild("Handle") then
                    local ShootSound_2 = descendant_7.Handle:FindFirstChild("ShootSound")

                    if ShootSound_2 and ShootSound_2:IsA("Sound") and ShootSound_2 then
                        if v642 and ShootSound_2 then
                            t_91[ShootSound_2] = true

                            if ShootSound_2:GetAttribute("DH_OrigVolume") == nil and ShootSound_2.Volume > 0 then
                                ShootSound_2:SetAttribute("DH_OrigVolume", ShootSound_2.Volume)
                            end

                            ShootSound_2:Stop()
                            ShootSound_2.Volume = 0
                        end

                        ShootSound_2.Played:Connect(function() -- line: 5275
                            -- upvalues:
                            --  [1] v642 (ref)
                            --  [2] ShootSound_2 (copy)
                            --  [3] t_91 (ref)

                            if v642 then
                                local v657 = ShootSound_2

                                if not v657 then
                                    return
                                end

                                t_91[v657] = true

                                if v657:GetAttribute("DH_OrigVolume") == nil and v657.Volume > 0 then
                                    v657:SetAttribute("DH_OrigVolume", v657.Volume)
                                end

                                v657:Stop()
                                v657.Volume = 0
                            end
                        end)
                    end

                    local MG_1 = descendant_7.Handle:FindFirstChild("MG")

                    if MG_1 and MG_1:IsA("Sound") then
                        if not MG_1 then
                            return
                        end

                        if v642 and MG_1 then
                            t_91[MG_1] = true

                            if MG_1:GetAttribute("DH_OrigVolume") == nil and MG_1.Volume > 0 then
                                MG_1:SetAttribute("DH_OrigVolume", MG_1.Volume)
                            end

                            MG_1:Stop()
                            MG_1.Volume = 0
                        end

                        MG_1.Played:Connect(function() -- line: 5275
                            -- upvalues:
                            --  [1] v642 (ref)
                            --  [2] MG_1 (copy)
                            --  [3] t_91 (ref)

                            if v642 then
                                local v658 = MG_1

                                if not v658 then
                                    return
                                end

                                t_91[v658] = true

                                if v658:GetAttribute("DH_OrigVolume") == nil and v658.Volume > 0 then
                                    v658:SetAttribute("DH_OrigVolume", v658.Volume)
                                end

                                v658:Stop()
                                v658.Volume = 0
                            end
                        end)

                        return
                    end
                end
            elseif
                (descendant_7.Name == "ShootSound" or descendant_7.Name == "MG")
                and descendant_7:IsA("Sound")
            then
                if not descendant_7 then
                    return
                end

                if v642 and descendant_7 then
                    t_91[descendant_7] = true

                    if descendant_7:GetAttribute("DH_OrigVolume") == nil and descendant_7.Volume > 0 then
                        descendant_7:SetAttribute("DH_OrigVolume", descendant_7.Volume)
                    end

                    descendant_7:Stop()
                    descendant_7.Volume = 0
                end

                descendant_7.Played:Connect(function() -- line: 5275
                    -- upvalues:
                    --  [1] v642 (ref)
                    --  [2] descendant_7 (copy)
                    --  [3] t_91 (ref)

                    if v642 then
                        local v659 = descendant_7

                        if not v659 then
                            return
                        end

                        t_91[v659] = true

                        if v659:GetAttribute("DH_OrigVolume") == nil and v659.Volume > 0 then
                            v659:SetAttribute("DH_OrigVolume", v659.Volume)
                        end

                        v659:Stop()
                        v659.Volume = 0
                    end
                end)
            end
        end)
        workspace.DescendantAdded:Connect(function(descendant_8: Instance) -- line: 5414
            -- upvalues:
            --  [1] v642 (ref)
            --  [2] t_91 (copy)

            if
                (descendant_8.Name == "ShootSound" or descendant_8.Name == "MG")
                and descendant_8:IsA("Sound")
            then
                task.wait(0.1)

                if not descendant_8 then
                    return
                end

                if v642 and descendant_8 then
                    t_91[descendant_8] = true

                    if descendant_8:GetAttribute("DH_OrigVolume") == nil and descendant_8.Volume > 0 then
                        descendant_8:SetAttribute("DH_OrigVolume", descendant_8.Volume)
                    end

                    descendant_8:Stop()
                    descendant_8.Volume = 0
                end

                descendant_8.Played:Connect(function() -- line: 5275
                    -- upvalues:
                    --  [1] v642 (ref)
                    --  [2] descendant_8 (copy)
                    --  [3] t_91 (ref)

                    if v642 then
                        local v660 = descendant_8

                        if not v660 then
                            return
                        end

                        t_91[v660] = true

                        if v660:GetAttribute("DH_OrigVolume") == nil and v660.Volume > 0 then
                            v660:SetAttribute("DH_OrigVolume", v660.Volume)
                        end

                        v660:Stop()
                        v660.Volume = 0
                    end
                end)
            end
        end)

        for _, child_6 in ipairs(Wowww.Crew.BottomLeft.Frame:GetChildren()) do
            for _, val_14 in ipairs(child_6:GetChildren()) do
                if val_14.Name == "HoverIcon" then
                    val_14:Destroy()
                end
            end
        end

        for _, val_15 in pairs(Wowww.Crew.BottomLeft.Frame:GetChildren()) do
            if val_15.Name ~= val_15:IsA("ImageButton") and not val_15:IsA("UIListLayout") then
                val_15.ImageTransparency = 1
                local cs = Instance.new("ImageLabel")
                cs.Name = "HoverIcon"
                cs.BackgroundTransparency = 1
                cs.Image = val_15.Image
                cs.Size = UDim2.new(1, 0, 1, 0)
                cs.Parent = val_15
                local v667 = false
                val_15.MouseEnter:Connect(function() -- line: 5460
                    -- upvalues:
                    --  [1] v667 (ref)
                    --  [2] cs (copy)

                    if not v667 then
                        v667 = true
                        game:GetService("TweenService"):Create(
                            cs,
                            TweenInfo.new(0.25),
                            { Position = UDim2.new(0, 0, -0.25, 0) }
                        ):Play()
                    end
                end)
                val_15.MouseLeave:Connect(function() -- line: 5476
                    -- upvalues:
                    --  [1] v667 (ref)
                    --  [2] cs (copy)

                    if v667 then
                        v667 = false
                        game:GetService("TweenService"):Create(
                            cs,
                            TweenInfo.new(0.25),
                            { Position = UDim2.new(0, 0, 0, 0) }
                        ):Play()
                    end
                end)
            end
        end

        local MarketplaceService = game:GetService("MarketplaceService")

        function findImageDecal(arg90) -- line: 5499
            -- upvalues:
            --  [1] MarketplaceService (copy)
            --  [2] Wowww (copy)

            local v670 = nil
            local v671 = arg90
            pcall(function() -- line: 5505
                -- upvalues:
                --  [1] v670 (ref)
                --  [2] MarketplaceService (ref)
                --  [3] v671 (ref)

                v670 = MarketplaceService:GetProductInfo(v671)
            end)

            if not v670 then
                return false
            end

            Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6646175684"
            local v673 = v670
            local v675

            while true do
                if not (arg90 - v671 < 300) then
                    break
                end

                v675 = nil
                pcall(function() -- line: 5525
                    -- upvalues:
                    --  [1] v675 (ref)
                    --  [2] MarketplaceService (ref)
                    --  [3] v671 (ref)

                    v675 = MarketplaceService:GetProductInfo(v671)
                end)

                if v675 and v675.AssetTypeId == 1 and v673.Creator.Id == v675.Creator.Id then
                    return v671
                end

                v671 -= 1

                if (arg90 - v671) % 25 == 0 then
                    task.wait()
                end

                if (arg90 - v671) % 2 == 0 then
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.new(
                        1,
                        0,
                        0
                    )
                else
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                        70,
                        70,
                        70
                    )
                end
            end

            return false
        end

        u79 = nil
        local Value_9 = nil

        function CursorImageCheck() -- line: 5573
            -- upvalues:
            --  [1] Value_9 (ref)

            return (tonumber(Value_9))
        end

        local v678 = false

        local function UpdateCursorIcon(arg91) -- line: 5581
            -- upvalues:
            --  [1] Wowww (copy)
            --  [2] Value_9 (ref)

            Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                70,
                70,
                70
            )

            if not arg91 or not tonumber(arg91) then
                Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Enter a valid Image-ID"
                u79 = nil
                Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"

                return
            end

            Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = arg91
            u79 = arg91
            Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://" .. arg91
            Wowww.Aim.CursorImage.Image = "rbxassetid://" .. Value_9
        end

        Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.FocusLost:connect(function() -- line: 5607
            -- upvalues:
            --  [1] v678 (ref)
            --  [2] Wowww (copy)
            --  [3] UpdateCursorIcon (copy)

            if v678 == false then
                v678 = true
                Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Active = false
                Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.TextEditable = false
                local Text_1 = Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text
                Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Searching: " .. Text_1

                if tonumber(Text_1) then
                    UpdateCursorIcon((findImageDecal((tonumber(Text_1)))))
                else
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.BackgroundColor3 = Color3.fromRGB(
                        70,
                        70,
                        70
                    )
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Text = "Enter a valid Image-ID"
                    u79 = nil
                    Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.Icon.Image = "rbxassetid://6312476440"
                end

                Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.Active = true
                Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.IDBox.TextEditable = true
                v678 = false
            end
        end)
        Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.TextButton.Activated:connect(function() -- line: 5641
            -- upvalues:
            --  [1] v678 (ref)
            --  [2] T7b6e891cbad (copy)

            if v678 == false then
                v678 = true

                if _G.DH_CrosshairUseImage then
                    pcall(_G.DH_CrosshairUseImage)
                end

                T7b6e891cbad:FireServer("UpdateCursorImage", u79)
                v678 = false
            end
        end)
        Wowww.Crew.Settings.Frame.InnerFrame.List.Crosshair.Reset.Activated:connect(function() -- line: 5656
            -- upvalues:
            --  [1] v678 (ref)
            --  [2] T7b6e891cbad (copy)

            if v678 == false then
                v678 = true
                T7b6e891cbad:FireServer("ResetCursorImage", u79)
                v678 = false
            end
        end)
        task.spawn(function() -- line: 5670
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] Value_9 (ref)
            --  [3] UpdateCursorIcon (copy)

            LocalPlayer.DataFolder:WaitForChild("CursorImage")
            Value_9 = LocalPlayer.DataFolder.CursorImage.Value
            UpdateCursorIcon(LocalPlayer.DataFolder.CursorImage.Value)
            LocalPlayer.DataFolder.CursorImage.Changed:connect(function() -- line: 5678
                -- upvalues:
                --  [1] Value_9 (ref)
                --  [2] LocalPlayer (ref)
                --  [3] UpdateCursorIcon (ref)

                Value_9 = LocalPlayer.DataFolder.CursorImage.Value
                UpdateCursorIcon(LocalPlayer.DataFolder.CursorImage.Value)
            end)
        end)

        local _ = function() --[[ v423 ]] -- line: 5689
            -- upvalues:
            --  [1] MainModule_m (copy)
            --  [2] ReplicatedStorage (copy)

            local v681 = MainModule_m.GetTime()
            game.Lighting.ClockTime = if ReplicatedStorage.BattleRoyale.Value ~= true then v681 else 12
        end

        LocalPlayer.PlayerGui.ChildAdded:connect(function(child_15: Instance) -- line: 5704
            -- upvalues:
            --  [1] T7b6e891cbad (copy)

            task.wait(0.5)

            if
                child_15.Name ~= "ProximityPrompts"
                and child_15.Name ~= "ContextActionGui"
                and child_15.Name ~= "ControlGui"
                and child_15.Name ~= "GoThruGui"
            then
                local v682 = " / extra information: "
                local v683 = 0

                local function u91(arg93) -- line: 5714
                    -- upvalues:
                    --  [1] v682 (ref)
                    --  [2] v683 (ref)
                    --  [3] u91 (copy)

                    if arg93:IsA("TextLabel") or arg93:isA("TextBox") or arg93:IsA("TextButton") then
                        v682 ..= " / " .. arg93.Text
                        v683 += 1
                    end

                    for _, child_7 in pairs(arg93:GetChildren()) do
                        u91(child_7)
                    end
                end

                u91(child_15)

                if v683 > 0 then
                    T7b6e891cbad:FireServer("GUI_CHECK", child_15, child_15.Name .. v682)
                end
            end
        end)
        local v686 = _G
        v686.LowGFXCache = _G.LowGFXCache or {}
        local TextButton_2 = Wowww.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.TextButton
        local Switch_25 = Wowww.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
        local v688 = false

        local function v687(arg94) --[[ applyLowGFX ]] -- line: 5756
            if _G.ShadersEnabled then
                return
            end

            if arg94:IsA("BasePart") and arg94.Material ~= Enum.Material.Snow then
                if not _G.LowGFXCache[arg94] then
                    _G.LowGFXCache[arg94] = arg94.Material
                end

                arg94.Material = Enum.Material.SmoothPlastic
            end
        end

        local function revertLowGFX() -- line: 5776
            for key_28, val_16 in pairs(_G.LowGFXCache) do
                if key_28 and key_28:IsDescendantOf(workspace) then
                    key_28.Material = val_16
                end
            end

            _G.LowGFXCache = {}
        end

        local function applyToAllLoadedParts() -- line: 5793
            -- upvalues:
            --  [1] v687 (copy)

            if _G.ShadersEnabled then
                return
            end

            for key_29, val_17 in ipairs(workspace:GetDescendants()) do
                if key_29 % 2500 == 0 then
                    task.wait()
                end

                v687(val_17)
            end
        end

        workspace.DescendantAdded:Connect(function(descendant_9: Instance) -- line: 5808
            -- upvalues:
            --  [1] v687 (copy)

            if _G.Reduce_Lag and not _G.ShadersEnabled then
                v687(descendant_9)
            end
        end)
        local v690 = ReplicatedStorage:FindFirstChild("Yei Hood Assets")

        if v690 then
            v690 = ReplicatedStorage["Yei Hood Assets"]:FindFirstChild("Skys")
        end

        local v691 = nil or game.Lighting:FindFirstChildOfClass("Sky")
        local t_94 = {}

        if v690 then
            for _, val_18 in ipairs(v690:GetChildren()) do
                if val_18:IsA("Sky") then
                    table.insert(t_94, val_18.Name)
                end
            end
        end

        table.sort(t_94)
        local v693 = 1

        for key_31, val_19 in ipairs(t_94) do
            if val_19 == "Default" then
                v693 = key_31
                break
            end
        end

        local Sky = Wowww.Crew.Settings.Frame.InnerFrame.List.Sky
        local SkyLabel = Sky:FindFirstChild("SkyLabel")
        local v694 = nil

        local function applySky(arg96) -- line: 5849
            -- upvalues:
            --  [1] t_94 (copy)
            --  [2] v693 (ref)
            --  [3] SkyLabel (copy)
            --  [4] v694 (ref)
            --  [5] v691 (ref)
            --  [6] v690 (copy)

            if #t_94 == 0 then
                return
            end

            if arg96 < 1 then
                arg96 = #t_94
            end

            if arg96 > #t_94 then
                arg96 = 1
            end

            v693 = arg96
            local v695 = t_94[arg96]

            if SkyLabel then
                SkyLabel.Text = v695
            end

            if v694 then
                v694:Destroy()
                v694 = nil
            end

            for _, val_20 in ipairs(game.Lighting:GetChildren()) do
                if val_20:IsA("Sky") then
                    val_20.Parent = nil
                end
            end

            if v695 == "Default" then
                if v691 then
                    v691.Parent = game.Lighting

                    return
                end
            elseif v690 then
                local v697 = v690:FindFirstChild(v695)

                if v697 then
                    v694 = v697:Clone()
                    v694.Name = "Sky"
                    v694.Parent = game.Lighting
                end
            end
        end

        if SkyLabel then
            SkyLabel.Text = "Default"
        end

        Sky:FindFirstChild("Foward").Activated:Connect(function() -- line: 5898
            -- upvalues:
            --  [1] applySky (copy)
            --  [2] v693 (ref)

            applySky(v693 + 1)
        end)
        Sky:FindFirstChild("Back").Activated:Connect(function() -- line: 5903
            -- upvalues:
            --  [1] applySky (copy)
            --  [2] v693 (ref)

            applySky(v693 - 1)
        end)
        Wowww.Crew.Tools.Frame.CloseButton.Activated:Connect(function() -- line: 5909
            -- upvalues:
            --  [1] Wowww (copy)

            Wowww.Crew.Tools.Visible = false
        end)
        Wowww.Crew.Tools.Frame.List.Non.Activated:Connect(function() -- line: 5916
            -- upvalues:
            --  [1] T7b6e891cbad (copy)

            T7b6e891cbad:FireServer("GiveTool", "Non")
        end)
        Wowww.Crew.Tools.Frame.List.Wallet.Activated:Connect(function() -- line: 5923
            -- upvalues:
            --  [1] T7b6e891cbad (copy)

            T7b6e891cbad:FireServer("GiveTool", "Wallet")
        end)
        Wowww.Crew.Tools.Frame.List.TipJar.Activated:Connect(function() -- line: 5930
            -- upvalues:
            --  [1] T7b6e891cbad (copy)

            T7b6e891cbad:FireServer("GiveTool", "TipJar")
        end)
        TextButton_2.MouseButton1Click:Connect(function() -- line: 5937
            -- upvalues:
            --  [1] v688 (ref)
            --  [2] T7b6e891cbad (copy)
            --  [3] applyToAllLoadedParts (copy)
            --  [4] Switch_25 (copy)
            --  [5] revertLowGFX (copy)

            if v688 then
                return
            end

            v688 = true

            if _G.ShadersEnabled then
                _G.Notification("Disable Shaders First")
                v688 = false

                return
            end

            _G.Reduce_Lag = not _G.Reduce_Lag
            T7b6e891cbad:FireServer("ChangeSettings", "LowGFX", _G.Reduce_Lag)

            if _G.Reduce_Lag then
                applyToAllLoadedParts()
                Switch_25.BackgroundColor3 = Color3.new(0, 1, 0)
                Switch_25.Position = UDim2.new(0.5, 0, 0, 0)
                Switch_25.UIStroke.Color = Color3.new(0, 1, 0)
            else
                revertLowGFX()
                Switch_25.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                Switch_25.Position = UDim2.new(0, 0, 0, 0)
                Switch_25.UIStroke.Color = Color3.new(1, 0, 0.0156863)
            end

            task.spawn(function() -- line: 5985
                -- upvalues:
                --  [1] v688 (ref)

                task.wait(0.2)
                v688 = false
            end)
        end)

        local function HitmarkerState(arg97) -- line: 5996
            -- upvalues:
            --  [1] Wowww (copy)

            if Wowww.Aim.HitMarker then
                Wowww.Aim.HitMarker.Visible = arg97
            end

            local DisableHitMarker = Wowww.Crew.Settings.Frame.InnerFrame.List:FindFirstChild(
                "DisableHitMarker"
            )
            local v702 = DisableHitMarker

            if v702 then
                v702 = DisableHitMarker:FindFirstChild("SwitchFrame")
            end

            if v702 and v702:FindFirstChild("Switch") then
                local Switch_26 = v702.Switch

                if arg97 then
                    Switch_26.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                    Switch_26.Position = UDim2.new(0, 0, 0, 0)

                    if Switch_26:FindFirstChild("UIStroke") then
                        Switch_26.UIStroke.Color = Color3.new(1, 0, 0.0156863)

                        return
                    end
                else
                    Switch_26.BackgroundColor3 = Color3.new(0, 1, 0)
                    Switch_26.Position = UDim2.new(0.5, 0, 0, 0)

                    if Switch_26:FindFirstChild("UIStroke") then
                        Switch_26.UIStroke.Color = Color3.new(0, 1, 0.0313725)
                    end
                end
            end
        end

        if game.ReplicatedStorage.Replicated.Game.ClientSettings.VIEWHIT.Value == nil then
            game.ReplicatedStorage.Replicated.Game.ClientSettings.VIEWHIT.Value = true
        end

        HitmarkerState(game.ReplicatedStorage.Replicated.Game.ClientSettings.VIEWHIT.Value)
        task.spawn(function() -- line: 6056
            -- upvalues:
            --  [1] HitmarkerState (copy)

            local v703, Result_6 = pcall(function() -- line: 6057
                return require(
                    game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                        "ClientPrefs",
                        10
                    )
                )
            end)
            local v704 = v703 and Result_6 or nil
            v703 = v704 and v704.Get("ViewHit", nil)

            if type(v703) == "boolean" then
                game.ReplicatedStorage.Replicated.Game.ClientSettings.VIEWHIT.Value = v703
                HitmarkerState(v703)
            end
        end)
        local DisableHitMarker_1 = Wowww.Crew.Settings.Frame.InnerFrame.List:FindFirstChild(
            "DisableHitMarker"
        )
        local v705 = DisableHitMarker_1

        if v705 then
            v705 = DisableHitMarker_1:FindFirstChild("SwitchFrame")
        end

        if v705 and v705:FindFirstChild("TextButton") then
            v705.TextButton.Activated:Connect(function() -- line: 6070
                -- upvalues:
                --  [1] HitmarkerState (copy)

                local v706 = not game.ReplicatedStorage.Replicated.Game.ClientSettings.VIEWHIT.Value
                game.ReplicatedStorage.Replicated.Game.ClientSettings.VIEWHIT.Value = v706
                HitmarkerState(v706)
                task.spawn(function() -- line: 6078
                    -- upvalues:
                    --  [1] v706 (copy)

                    local Success_5, Result_7 = pcall(function() -- line: 6078
                        return require(
                            game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                "ClientPrefs",
                                10
                            )
                        )
                    end)
                    local v707 = Success_5 and Result_7 or nil

                    if v707 then
                        v707.Set("ViewHit", v706)
                    end
                end)

                if _G.Notification then
                    if v706 then
                        _G.Notification("Hitmarker is now enabled.")

                        return
                    end

                    _G.Notification("Hitmarker is now disabled.")
                end
            end)
        end

        v705 = false
        local v708 = if LocalPlayer.DataFolder.Information.Sprint.Value ~= true then false else true
        _G.AutoSprint = v708
        Wowww.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 6108
                -- upvalues:
                --  [1] v705 (ref)
                --  [2] v708 (ref)
                --  [3] T7b6e891cbad (copy)
                --  [4] Wowww (copy)
                --  [5] TweenService (copy)

                if v705 then
                    return
                end

                v705 = true
                v708 = not v708
                _G.AutoSprint = v708
                T7b6e891cbad:FireServer("ChangeSettings", "Sprint", v708)
                local Switch_27 = Wowww.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.Switch

                if v708 then
                    TweenService:Create(
                        Switch_27,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        Switch_27.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        Switch_27,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()
                else
                    TweenService:Create(
                        Switch_27,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                    ):Play()
                    TweenService:Create(
                        Switch_27.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(1, 0, 0.0156863) }
                    ):Play()
                    TweenService:Create(
                        Switch_27,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0, 0, 0, 0) }
                    ):Play()
                end

                task.wait(0.2)
                v705 = false
            end
        )
        local Switch_28 = Wowww.Crew.Settings.Frame.InnerFrame.List.AutoSprint.SwitchFrame.Switch

        if v708 then
            Switch_28.BackgroundColor3 = Color3.new(0, 1, 0)
            Switch_28.Position = UDim2.new(0.5, 0, 0, 0)
            Switch_28.UIStroke.Color = Color3.new(0, 1, 0.0313725)
        else
            Switch_28.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
            Switch_28.Position = UDim2.new(0, 0, 0, 0)
            Switch_28.UIStroke.Color = Color3.new(1, 0, 0.0156863)
        end

        Wowww.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 6203
                -- upvalues:
                --  [1] Wowww (copy)
                --  [2] T7b6e891cbad (copy)

                local TextButton_3 = Wowww.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.TextButton
                TextButton_3.Active = false
                local LocalPlayer_3 = game.Players.LocalPlayer
                local v715 = LocalPlayer_3:FindFirstChild("DataFolder")

                if not v715 then
                    warn(">> Datafolder not found for player.")
                    TextButton_3.Active = true

                    return
                end

                local v716 = v715:FindFirstChild("Information")

                if not v716 then
                    warn(">> Data information not found for player.")
                    TextButton_3.Active = true

                    return
                end

                v715 = v716:FindFirstChild("AntiFling")

                if not v715 then
                    v715 = Instance.new("BoolValue")
                    v715.Name = "AntiFling"
                    v715.Value = false
                    v715.Parent = v716
                end

                v715.Value = not v715.Value
                T7b6e891cbad:FireServer("ChangeSettings", "AntiFling", v715.Value == true)
                local v719

                if v715.Value then
                    v716 = LocalPlayer_3.Character or LocalPlayer_3.CharacterAdded:Wait()
                    v719 = v716:WaitForChild("Humanoid")
                    v719:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                    v719:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                    v719:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                    task.delay(0.01, function() -- line: 6271
                        -- upvalues:
                        --  [1] TextButton_3 (copy)
                        --  [2] Wowww (ref)

                        TextButton_3.Active = true
                        Wowww.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                            0,
                            1,
                            0
                        )
                        Wowww.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                            0.5,
                            0,
                            0,
                            0
                        )
                        Wowww.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                            0,
                            1,
                            0
                        )
                    end)

                    return
                end

                v719 = LocalPlayer_3.Character or LocalPlayer_3.CharacterAdded:Wait()
                local Humanoid_5 = v719:WaitForChild("Humanoid")
                Humanoid_5:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                Humanoid_5:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
                Humanoid_5:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
                task.delay(1, function() -- line: 6296
                    -- upvalues:
                    --  [1] TextButton_3 (copy)
                    --  [2] Wowww (ref)

                    TextButton_3.Active = true
                    Wowww.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                        0.839216,
                        0.180392,
                        0.180392
                    )
                    Wowww.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.Position = UDim2.new(
                        0,
                        0,
                        0,
                        0
                    )
                    Wowww.Crew.Settings.Frame.InnerFrame.List.AntiMacroFling.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                        1,
                        0,
                        0.0156863
                    )
                end)
            end
        )
        Wowww.Crew.BottomLeft.Frame.Settings.Activated:connect(function() -- line: 6316
            -- upvalues:
            --  [1] Wowww (copy)

            Wowww.Crew.Settings.Visible = not Wowww.Crew.Settings.Visible

            if Wowww.Crew.Settings.Visible then
                Wowww.Crew.Settings.Frame.InnerFrame.List.Visible = true
            end
        end)
        local v720 = false

        function GiftPrompt(arg98, arg99, arg100) -- line: 6345
            -- upvalues:
            --  [1] v720 (ref)
            --  [2] Wowww (copy)
            --  [3] LocalPlayer (copy)
            --  [4] T7b6e891cbad (copy)
            --  [5] Info_m (copy)

            if not v720 then
                v720 = true
                local GiftPrompt = Wowww.GiftPrompt
                local Commands = GiftPrompt.Commands.Title.TextLabel
                local g_tostring = tostring(arg99)
                Commands.Text = g_tostring
                GiftPrompt.Visible = true
                local v724 = {}
                local New_58 = Instance.new("BindableEvent")

                local function CreatePlayers(arg101) -- line: 6364
                    -- upvalues:
                    --  [1] GiftPrompt (copy)
                    --  [2] v724 (ref)
                    --  [3] LocalPlayer (ref)
                    --  [4] arg98 (copy)
                    --  [5] T7b6e891cbad (ref)
                    --  [6] Info_m (ref)
                    --  [7] arg100 (copy)
                    --  [8] New_58 (copy)

                    local v725 = GiftPrompt.Commands.PlayerList["Z:Player"]:Clone()
                    v725.Name = arg101.Name
                    v725.Visible = true
                    v725.Username.Text = arg101.Name
                    v725.Parent = GiftPrompt.Commands.PlayerList
                    table.insert(v724, arg101)

                    if arg101 ~= LocalPlayer then
                        v725.Buy.Text = "GIFT"
                        v725.Buy.BackgroundColor3 = Color3.new(0.133333, 0.72549, 1)
                    end

                    v725.Buy.MouseButton1Click:Connect(function() -- line: 6388
                        -- upvalues:
                        --  [1] arg98 (ref)
                        --  [2] arg101 (copy)
                        --  [3] LocalPlayer (ref)
                        --  [4] T7b6e891cbad (ref)
                        --  [5] Info_m (ref)
                        --  [6] arg100 (ref)
                        --  [7] New_58 (ref)

                        if arg98 == "VampirePack" then
                            if arg101 ~= LocalPlayer then
                                _G.VampirePackGiftTarget = arg101.Name
                            else
                                _G.VampirePackGiftTarget = nil
                            end
                        end

                        T7b6e891cbad:FireServer(
                            "GamePurchase",
                            arg101.Name,
                            Info_m[arg98].GamepassIds[1],
                            Info_m[arg98].ProductId,
                            arg100,
                            arg98
                        )
                        New_58:Fire()
                    end)
                end

                for _, val_21 in pairs(game.Players:GetPlayers()) do
                    CreatePlayers(val_21)
                end

                local v727 = Wowww.GiftPrompt.Close.Activated:connect(function() -- line: 6420
                    -- upvalues:
                    --  [1] New_58 (copy)

                    New_58:Fire()
                end)
                New_58.Event:Wait()
                New_58:Destroy()
                v727:Disconnect()

                for _, val_22 in ipairs(GiftPrompt.Commands.PlayerList:GetChildren()) do
                    if val_22:IsA("Frame") and val_22.Name ~= "Z:Player" then
                        val_22:Destroy()
                    end
                end

                v724 = nil
                Wowww.GiftPrompt.Visible = false
                v720 = false
            end
        end

        for _, child_8 in Wowww.WeaponSkinsGUI.Body.Wrapper.SkinView.Frame.Skins.Contents.ShopEntry:GetChildren() do
            if
                (child_8.Name == "VampirePack" or child_8.Name == "Vampire Pack")
                and child_8:FindFirstChild("Buy")
            then
                child_8.Buy.Activated:Connect(function() -- line: 6466
                    GiftPrompt("VampirePack", "Vampire Pack Purchase", false)
                end)
            end

            if child_8.Name == "ItemFrame" then
                local v729 = child_8:FindFirstChild("ItemList") or child_8:FindFirstChild(
                    "Gamepasses"
                )

                local _ = function(arg102) --[[ __buy ]] -- line: 6477
                    -- upvalues:
                    --  [1] v729 (copy)

                    local v730 = v729

                    if v730 then
                        v730 = v729:FindFirstChild(arg102)
                    end

                    local v731 = v730

                    if v731 then
                        v731 = v730:FindFirstChild("Buy")
                    end

                    return v731 or Instance.new("TextButton")
                end

                local v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("Food")
                end

                local v734 = v733

                if v734 then
                    v734 = v733:FindFirstChild("Buy")
                end

                local MouseButton1Click_3 = (v734 or Instance.new("TextButton")).MouseButton1Click

                function v734() -- line: 6479
                    GiftPrompt("SpawnFood", "SpawnFood Purchase", false)
                end

                MouseButton1Click_3:Connect(v734)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("Stim")
                end

                local v736 = v733

                if v736 then
                    v736 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v736 or Instance.new("TextButton")).MouseButton1Click

                function v736() -- line: 6485
                    GiftPrompt("SpawnStim", "SpawnStim Purchase", false)
                end

                MouseButton1Click_3:Connect(v736)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("Char")
                end

                local v737 = v733

                if v737 then
                    v737 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v737 or Instance.new("TextButton")).MouseButton1Click

                function v737() -- line: 6491
                    GiftPrompt("Char", "Char Purchase", false)
                end

                MouseButton1Click_3:Connect(v737)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("Mask")
                end

                local v738 = v733

                if v738 then
                    v738 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v738 or Instance.new("TextButton")).MouseButton1Click

                function v738() -- line: 6497
                    GiftPrompt("Mask", "Mask Purchase", false)
                end

                MouseButton1Click_3:Connect(v738)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("Armor")
                end

                local v739 = v733

                if v739 then
                    v739 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v739 or Instance.new("TextButton")).MouseButton1Click

                function v739() -- line: 6503
                    GiftPrompt("Armor", "Armor Purchase", false)
                end

                MouseButton1Click_3:Connect(v739)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("Aimview")
                end

                local v740 = v733

                if v740 then
                    v740 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v740 or Instance.new("TextButton")).MouseButton1Click

                function v740() -- line: 6509
                    GiftPrompt("Aimview", "Aimview Purchase", false)
                end

                MouseButton1Click_3:Connect(v740)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("SMG")
                end

                local v741 = v733

                if v741 then
                    v741 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v741 or Instance.new("TextButton")).MouseButton1Click

                function v741() -- line: 6515
                    GiftPrompt("SMG", "SMG Purchase", false)
                end

                MouseButton1Click_3:Connect(v741)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("Silencer")
                end

                local v742 = v733

                if v742 then
                    v742 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v742 or Instance.new("TextButton")).MouseButton1Click

                function v742() -- line: 6521
                    GiftPrompt("Silencer", "Silencer Purchase", false)
                end

                MouseButton1Click_3:Connect(v742)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("Flintlock")
                end

                local v743 = v733

                if v743 then
                    v743 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v743 or Instance.new("TextButton")).MouseButton1Click

                function v743() -- line: 6527
                    GiftPrompt("Flintlock", "Flintlock Purchase", false)
                end

                MouseButton1Click_3:Connect(v743)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("Katana")
                end

                local v744 = v733

                if v744 then
                    v744 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v744 or Instance.new("TextButton")).MouseButton1Click

                function v744() -- line: 6533
                    GiftPrompt("Katana", "Katana Purchase", false)
                end

                MouseButton1Click_3:Connect(v744)
                v733 = v729

                if v733 then
                    v733 = v729:FindFirstChild("VIP")
                end

                local v745 = v733

                if v745 then
                    v745 = v733:FindFirstChild("Buy")
                end

                MouseButton1Click_3 = (v745 or Instance.new("TextButton")).MouseButton1Click

                function v745() -- line: 6539
                    GiftPrompt("VIP", "VIP Purchase", false)
                end

                MouseButton1Click_3:Connect(v745)
                local t_101 = {
                    { Name = "Verified", Item = "Verified", Title = "Verified Emoji Purchase" },
                    { Name = "2X WANTED", Item = "2X WANTED", Title = "2X Wanted Purchase" },
                    { Name = "Multi Equip", Item = "Multi Equip", Title = "Multi Equip Purchase" }
                }
                local v747 = ipairs

                for _, val_23 in v747(t_101) do
                    local v748 = v729

                    if v748 then
                        v748 = v729:FindFirstChild(val_23.Name)
                    end

                    local v749 = v748

                    if v749 then
                        v749 = v748:FindFirstChild("Buy")
                    end

                    if v749 and v749:IsA("GuiButton") then
                        v749.Activated:Connect(function() -- line: 6555
                            -- upvalues:
                            --  [1] val_23 (copy)

                            GiftPrompt(val_23.Item, val_23.Title, false)
                        end)
                    end
                end
            end
        end

        T7b6e891cbad.OnClientEvent:Connect(function(arg103, ...) -- line: 6566
            if arg103:lower() == "notification" then
                _G.Notification(...)
            end
        end)
        task.spawn(function() -- line: 6577
            -- upvalues:
            --  [1] LocalPlayer (copy)
            --  [2] Wowww (copy)
            --  [3] T7b6e891cbad (copy)

            task.wait(0.1)

            if LocalPlayer.DataFolder.Information.LowGFX.Value == true then
                if _G.ShadersEnabled then
                    _G.Reduce_Lag = false
                    local Switch_33 = Wowww.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                    Switch_33.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                    local Switch_34 = Wowww.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                    Switch_34.Position = UDim2.new(0, 0, 0, 0)
                    local UIStroke_26 = Wowww.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke
                    UIStroke_26.Color = Color3.new(1, 0, 0.0156863)
                    T7b6e891cbad:FireServer("ChangeSettings", "LowGFX", false)
                    _G.Notification("Disable Shaders First")

                    return
                end

                if _G.Reduce_Lag then
                    return
                end

                _G.Reduce_Lag = true
                local Switch_35 = Wowww.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                Switch_35.BackgroundColor3 = Color3.new(0, 1, 0)
                local Switch_36 = Wowww.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch
                Switch_36.Position = UDim2.new(0.5, 0, 0, 0)
                local UIStroke_27 = Wowww.Crew.Settings.Frame.InnerFrame.List.LowGFX.SwitchFrame.Switch.UIStroke
                UIStroke_27.Color = Color3.new(0, 1, 0)

                if not _G.LowGFXCache then
                    _G.LowGFXCache = {}
                end

                local function Apply(arg104) -- line: 6626
                    if
                        arg104:IsA("BasePart")
                        and not arg104:IsDescendantOf(workspace.Players)
                        and arg104.Material ~= Enum.Material.Snow
                    then
                        if not _G.LowGFXCache[arg104] then
                            _G.LowGFXCache[arg104] = arg104.Material
                        end

                        arg104.Material = Enum.Material.SmoothPlastic
                    end
                end

                for key_37, val_24 in ipairs(workspace:GetDescendants()) do
                    if key_37 % 2500 == 0 then
                        task.wait()
                    end

                    Apply(val_24)
                end

                workspace.DescendantAdded:Connect(function(descendant_5: Instance) -- line: 6650
                    -- upvalues:
                    --  [1] Apply (copy)

                    Apply(descendant_5)
                end)
            end
        end)
        Wowww.Promotion.Close.Activated:Connect(function() -- line: 6661
            -- upvalues:
            --  [1] Wowww (copy)

            Wowww.Promotion.Visible = false
        end)
        Wowww.Crew.Settings.Frame.CloseButton.Activated:Connect(function() -- line: 6668
            -- upvalues:
            --  [1] Wowww (copy)

            Wowww.Crew.Settings.Visible = false
            Wowww.Crew.Tools.Visible = false
        end)

        if LocalPlayer.DataFolder.Information.Headless.Value == true then
            v560 = true
            Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
            Wowww.Crew.Settings.Frame.InnerFrame.List.Headless.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                0,
                1,
                0
            )
        end

        if LocalPlayer.DataFolder.Information.Korblox.Value == true then
            v561 = true
            Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
            Wowww.Crew.Settings.Frame.InnerFrame.List.Korblox.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                0,
                1,
                0
            )
        end

        local v765 = require(
            ReplicatedStorage:WaitForChild("Replicated"):WaitForChild("Game"):WaitForChild(
                "@_Jezo2woke"
            ):WaitForChild("LocalTime")
        )

        local _ = function(arg106, arg107) --[[ connectTimeButton ]] -- line: 6719
            -- upvalues:
            --  [1] v765 (copy)

            local v766 = 0
            local v767 = nil
            arg106.MouseButton1Click:Connect(function() -- line: 6723
                -- upvalues:
                --  [1] v766 (ref)
                --  [2] v767 (ref)
                --  [3] v765 (ref)
                --  [4] arg107 (copy)

                local clockTime_3 = os.clock()

                if clockTime_3 - v766 <= 0.45 then
                    v766 = 0

                    if v767 then
                        task.cancel(v767)
                        v767 = nil
                    end

                    local v768 = v765.toggleLock()
                    task.spawn(function() -- line: 6735
                        -- upvalues:
                        --  [1] v768 (copy)

                        local Success_6, Result_8 = pcall(function() -- line: 6735
                            return require(
                                game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                    "ClientPrefs",
                                    10
                                )
                            )
                        end)
                        local v769 = Success_6 and Result_8 or nil

                        if v769 then
                            v769.Set("TimeLocked", v768 == true)
                        end
                    end)

                    if _G.Notification then
                        _G.Notification(if not v768 then "Time Unlocked" else " Time Locked ")

                        return
                    end
                else
                    v766 = clockTime_3

                    if v767 then
                        task.cancel(v767)
                    end

                    v767 = task.delay(0.45, function() -- line: 6746
                        -- upvalues:
                        --  [1] v767 (ref)
                        --  [2] v765 (ref)
                        --  [3] arg107 (ref)

                        v767 = nil
                        v765.setTime(arg107)
                        task.spawn(function() -- line: 6749
                            -- upvalues:
                            --  [1] arg107 (ref)

                            local Success_7, Result_9 = pcall(function() -- line: 6749
                                return require(
                                    game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                        "ClientPrefs",
                                        10
                                    )
                                )
                            end)
                            local v772 = Success_7 and Result_9 or nil

                            if v772 then
                                v772.Set("TimeHour", arg107)
                            end
                        end)
                    end)
                end
            end)
        end

        local v773 = Wowww.Crew.Settings.Frame.InnerFrame.List.Time
        local v774 = 0
        local MouseButton1Click = v773.Day.MouseButton1Click
        local v775 = nil
        local v776 = 8
        MouseButton1Click:Connect(function() -- line: 6723
            -- upvalues:
            --  [1] v774 (ref)
            --  [2] v775 (ref)
            --  [3] v765 (copy)
            --  [4] v776 (copy)

            local clockTime_4 = os.clock()

            if clockTime_4 - v774 <= 0.45 then
                v774 = 0

                if v775 then
                    task.cancel(v775)
                    v775 = nil
                end

                local v777 = v765.toggleLock()
                task.spawn(function() -- line: 6735
                    -- upvalues:
                    --  [1] v777 (copy)

                    local Success_8, Result_10 = pcall(function() -- line: 6735
                        return require(
                            game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                "ClientPrefs",
                                10
                            )
                        )
                    end)
                    local v778 = Success_8 and Result_10 or nil

                    if v778 then
                        v778.Set("TimeLocked", v777 == true)
                    end
                end)

                if _G.Notification then
                    _G.Notification(if not v777 then "Time Unlocked" else " Time Locked ")

                    return
                end
            else
                v774 = clockTime_4

                if v775 then
                    task.cancel(v775)
                end

                v775 = task.delay(0.45, function() -- line: 6746
                    -- upvalues:
                    --  [1] v775 (ref)
                    --  [2] v765 (ref)
                    --  [3] v776 (ref)

                    v775 = nil
                    v765.setTime(v776)
                    task.spawn(function() -- line: 6749
                        -- upvalues:
                        --  [1] v776 (ref)

                        local Success_9, Result_11 = pcall(function() -- line: 6749
                            return require(
                                game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                    "ClientPrefs",
                                    10
                                )
                            )
                        end)
                        local v781 = Success_9 and Result_11 or nil

                        if v781 then
                            v781.Set("TimeHour", v776)
                        end
                    end)
                end)
            end
        end)
        local v782 = 0
        local v783 = nil
        local MouseButton1Click_1 = v773.Sunset.MouseButton1Click
        local v784 = 18
        MouseButton1Click_1:Connect(function() -- line: 6723
            -- upvalues:
            --  [1] v782 (ref)
            --  [2] v783 (ref)
            --  [3] v765 (copy)
            --  [4] v784 (copy)

            local clockTime_5 = os.clock()

            if clockTime_5 - v782 <= 0.45 then
                v782 = 0

                if v783 then
                    task.cancel(v783)
                    v783 = nil
                end

                local v785 = v765.toggleLock()
                task.spawn(function() -- line: 6735
                    -- upvalues:
                    --  [1] v785 (copy)

                    local Success_10, Result_12 = pcall(function() -- line: 6735
                        return require(
                            game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                "ClientPrefs",
                                10
                            )
                        )
                    end)
                    local v786 = Success_10 and Result_12 or nil

                    if v786 then
                        v786.Set("TimeLocked", v785 == true)
                    end
                end)

                if _G.Notification then
                    _G.Notification(if not v785 then "Time Unlocked" else " Time Locked ")

                    return
                end
            else
                v782 = clockTime_5

                if v783 then
                    task.cancel(v783)
                end

                v783 = task.delay(0.45, function() -- line: 6746
                    -- upvalues:
                    --  [1] v783 (ref)
                    --  [2] v765 (ref)
                    --  [3] v784 (ref)

                    v783 = nil
                    v765.setTime(v784)
                    task.spawn(function() -- line: 6749
                        -- upvalues:
                        --  [1] v784 (ref)

                        local Success_11, Result_13 = pcall(function() -- line: 6749
                            return require(
                                game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                    "ClientPrefs",
                                    10
                                )
                            )
                        end)
                        local v789 = Success_11 and Result_13 or nil

                        if v789 then
                            v789.Set("TimeHour", v784)
                        end
                    end)
                end)
            end
        end)
        local v790 = 0
        local v791 = nil
        local MouseButton1Click_2 = v773.Night.MouseButton1Click
        local v792 = 4
        MouseButton1Click_2:Connect(function() -- line: 6723
            -- upvalues:
            --  [1] v790 (ref)
            --  [2] v791 (ref)
            --  [3] v765 (copy)
            --  [4] v792 (copy)

            local clockTime_6 = os.clock()

            if clockTime_6 - v790 <= 0.45 then
                v790 = 0

                if v791 then
                    task.cancel(v791)
                    v791 = nil
                end

                local v793 = v765.toggleLock()
                task.spawn(function() -- line: 6735
                    -- upvalues:
                    --  [1] v793 (copy)

                    local Success_12, Result_14 = pcall(function() -- line: 6735
                        return require(
                            game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                "ClientPrefs",
                                10
                            )
                        )
                    end)
                    local v794 = Success_12 and Result_14 or nil

                    if v794 then
                        v794.Set("TimeLocked", v793 == true)
                    end
                end)

                if _G.Notification then
                    _G.Notification(if not v793 then "Time Unlocked" else " Time Locked ")

                    return
                end
            else
                v790 = clockTime_6

                if v791 then
                    task.cancel(v791)
                end

                v791 = task.delay(0.45, function() -- line: 6746
                    -- upvalues:
                    --  [1] v791 (ref)
                    --  [2] v765 (ref)
                    --  [3] v792 (ref)

                    v791 = nil
                    v765.setTime(v792)
                    task.spawn(function() -- line: 6749
                        -- upvalues:
                        --  [1] v792 (ref)

                        local Success_13, Result_15 = pcall(function() -- line: 6749
                            return require(
                                game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                                    "ClientPrefs",
                                    10
                                )
                            )
                        end)
                        local v797 = Success_13 and Result_15 or nil

                        if v797 then
                            v797.Set("TimeHour", v792)
                        end
                    end)
                end)
            end
        end)

        local function v799() -- line: 6759
            -- upvalues:
            --  [1] v765 (copy)

            local Success_14, Result_16 = pcall(function() -- line: 6760
                return require(
                    game:GetService("ReplicatedStorage").Replicated.Game.Modules:WaitForChild(
                        "ClientPrefs",
                        10
                    )
                )
            end)
            local v798 = Success_14 and Result_16 or nil

            if not v798 then
                return
            end

            local num_1 = tonumber(v798.Get("TimeHour", nil))

            if num_1 then
                pcall(v765.setTime, num_1)
            end

            if v798.Get("TimeLocked", false) == true and not v765.isLocked() then
                pcall(v765.toggleLock)
            end
        end

        task.spawn(v799)
        v765 = 0
        local Color = LocalPlayer_2.DataFolder.Information:WaitForChild("Color")

        if Color then
            v773 = Color.Value

            if v773 then
                v765 = 1
            end
        end

        v773 = game.Lighting:FindFirstChild("ColorCorrection")

        if not v773 then
            v773 = Instance.new("ColorCorrectionEffect")
            v773.Name = "ColorCorrection"
            v773.Parent = game.Lighting
        end

        v773.Saturation = v765

        local function v804(arg108, arg109) -- line: 6794
            -- upvalues:
            --  [1] v765 (ref)
            --  [2] TweenService (copy)
            --  [3] v773 (ref)

            if arg108 == "LoadColor" and arg109 then
                v765 = 1
                TweenService:Create(v773, TweenInfo.new(0.3), { Saturation = 1 }):Play()
            end
        end

        T7b6e891cbad.OnClientEvent:Connect(v804)
        local Up_5 = Wowww.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.Up
        local Down_5 = Wowww.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.Down
        local Crew_4 = Wowww.Crew.Settings.Frame.InnerFrame.List.ColorCorrection.Label

        local _ = function() --[[ updateCCLabel ]] -- line: 6814
            -- upvalues:
            --  [1] Crew_4 (copy)

            if Crew_4 then
                Crew_4.Text = "Color Correction"
            end
        end

        local v805

        if Crew_4 then
            v805 = "Color Correction"
            Crew_4.Text = v805
        end

        v805 = Up_5.Activated
        v805:Connect(function() -- line: 6828
            -- upvalues:
            --  [1] v765 (ref)
            --  [2] T7b6e891cbad (copy)
            --  [3] TweenService (copy)
            --  [4] v773 (ref)
            --  [5] Crew_4 (copy)

            v765 = math.clamp(v765 + 0.1, -1, 5)
            T7b6e891cbad:FireServer(
                "ChangeSettings",
                "Color",
                if not (v765 > 0) then false else true
            )
            TweenService:Create(
                v773,
                TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                { Saturation = v765 }
            ):Play()

            if Crew_4 then
                Crew_4.Text = "Color Correction"
            end
        end)
        v805 = Down_5.Activated
        v805:Connect(function() -- line: 6845
            -- upvalues:
            --  [1] v765 (ref)
            --  [2] T7b6e891cbad (copy)
            --  [3] TweenService (copy)
            --  [4] v773 (ref)
            --  [5] Crew_4 (copy)

            v765 = math.clamp(v765 - 0.1, -1, 5)
            T7b6e891cbad:FireServer(
                "ChangeSettings",
                "Color",
                if not (v765 > 0) then false else true
            )
            TweenService:Create(
                v773,
                TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                { Saturation = v765 }
            ):Play()

            if Crew_4 then
                Crew_4.Text = "Color Correction"
            end
        end)
        v805 = false
        local t_121 = {}
        local Shaders = LocalPlayer_2.DataFolder.Information:WaitForChild("Shaders")
        local LowGFX = LocalPlayer_2.DataFolder.Information:WaitForChild("LowGFX")
        v805 = Shaders.Value
        _G.ShadersEnabled = v805
        local t_106 = {
            Brightness = Lighting.Brightness,
            GlobalShadows = Lighting.GlobalShadows,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
            EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
            ShadowSoftness = Lighting.ShadowSoftness,
            FogColor = Lighting.FogColor,
            FogEnd = Lighting.FogEnd,
            FogStart = Lighting.FogStart,
            Ambient = Lighting.Ambient,
            ClockTime = Lighting.ClockTime,
            GeographicLatitude = Lighting.GeographicLatitude
        }

        local _ = function() --[[ isLowGFXEnabled ]] -- line: 6905
            -- upvalues:
            --  [1] LowGFX (copy)

            return _G.Reduce_Lag == true or LowGFX.Value == true
        end

        local v816 = if _G.Reduce_Lag ~= true then if LowGFX.Value ~= true then false else true else true
        local ShaderApplyIDK

        if v816 and v805 then
            v816 = Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch
            v816.BackgroundColor3 = Color3.new(0, 1, 0)
            local Crew_5 = Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke
            Crew_5.Color = Color3.new(0, 1, 0.0313725)
            local Crew_6 = Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch
            Crew_6.Position = UDim2.new(0.5, 0, 0, 0)
            local v820 = pairs

            for _, val_25 in v820(Lighting:GetChildren()) do
                if val_25.Name == "ShaderEffect" then
                    val_25:Destroy()
                end
            end

            t_121 = {}
            Lighting.Brightness = t_106.Brightness
            Lighting.GlobalShadows = t_106.GlobalShadows
            Lighting.OutdoorAmbient = t_106.OutdoorAmbient
            Lighting.EnvironmentDiffuseScale = t_106.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = t_106.EnvironmentSpecularScale
            Lighting.ShadowSoftness = t_106.ShadowSoftness
            Lighting.Ambient = t_106.Ambient
            Lighting.ClockTime = t_106.ClockTime
            Lighting.GeographicLatitude = t_106.GeographicLatitude
            Lighting.FogColor = t_106.FogColor
            Lighting.FogEnd = t_106.FogEnd
            Lighting.FogStart = t_106.FogStart
            local ShaderEffect_ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            ShaderEffect_ColorCorrectionEffect.Name = "ShaderEffect"
            ShaderEffect_ColorCorrectionEffect.Brightness = 0.02
            ShaderEffect_ColorCorrectionEffect.Contrast = 0.15
            ShaderEffect_ColorCorrectionEffect.Saturation = 0.2
            ShaderEffect_ColorCorrectionEffect.TintColor = Color3.new(1, 0.98, 0.95)
            ShaderEffect_ColorCorrectionEffect.Parent = Lighting
            local New_59 = Instance.new("BloomEffect")
            New_59.Name = "ShaderEffect"
            New_59.Intensity = 0.15
            New_59.Size = 24
            New_59.Threshold = 0.8
            New_59.Parent = Lighting
            local New_60 = Instance.new("Atmosphere")
            New_60.Name = "ShaderEffect"
            New_60.Density = 0.15
            New_60.Offset = 0.3
            New_60.Color = Color3.new(0.8, 0.85, 1)
            New_60.Decay = Color3.new(0.5, 0.5, 0.5)
            New_60.Glare = 0.2
            New_60.Haze = 0.1
            New_60.Parent = Lighting

            function ShaderApplyIDK(u1: userdata) -- line: 7008
                -- upvalues:
                --  [1] t_121 (ref)

                if not u1 then
                    return
                end

                for _, val_26 in pairs(u1:GetDescendants()) do
                    if val_26:IsA("BasePart") and val_26.Transparency < 0.5 then
                        if not val_26:GetAttribute("OriginalMaterial") then
                            val_26:SetAttribute("OriginalMaterial", val_26.Material.Name)
                        end

                        if not val_26:GetAttribute("OriginalReflectance") then
                            val_26:SetAttribute("OriginalReflectance", val_26.Reflectance)
                        end

                        local Name_3 = val_26.Material.Name

                        if Name_3 == "Wood" or Name_3 == "WoodPlanks" then
                            val_26.Material = Enum.Material.Wood
                            val_26.Reflectance = math.min(val_26.Reflectance + 0.05, 0.2)
                        elseif Name_3 == "Metal" or Name_3 == "SmoothMetal" then
                            val_26.Material = Enum.Material.Metal
                            val_26.Reflectance = math.min(val_26.Reflectance + 0.15, 0.4)
                        elseif Name_3 == "Glass" then
                            val_26.Material = Enum.Material.Glass
                            val_26.Transparency = math.min(val_26.Transparency + 0.1, 0.7)
                            val_26.Reflectance = math.min(val_26.Reflectance + 0.2, 0.5)
                        elseif Name_3 == "Concrete" then
                            val_26.Material = Enum.Material.Concrete
                            val_26.Reflectance = math.min(val_26.Reflectance + 0.03, 0.1)
                        elseif Name_3 == "Plastic" or Name_3 == "SmoothPlastic" then
                            val_26.Material = Enum.Material.Plastic
                            val_26.Reflectance = math.min(val_26.Reflectance + 0.1, 0.3)
                        elseif Name_3 == "Marble" or Name_3 == "Stone" then
                            val_26.Material = Enum.Material.Slate
                            val_26.Reflectance = math.min(val_26.Reflectance + 0.05, 0.15)
                        else
                            val_26.Material = Enum.Material.SmoothPlastic
                            val_26.Reflectance = math.min(val_26.Reflectance + 0.1, 0.25)
                        end

                        table.insert(t_121, val_26)
                    end
                end
            end

            local MAP = workspace:FindFirstChild("MAP")

            if MAP then
                ShaderApplyIDK(MAP:FindFirstChild("Map"))
                ShaderApplyIDK(MAP:FindFirstChild("Indestructible"))
            end
        else
            ShaderApplyIDK = _G.Reduce_Lag == true or LowGFX.Value == true

            if not ShaderApplyIDK and v805 then
                v805 = false
                _G.ShadersEnabled = false
                T7b6e891cbad:FireServer("ChangeSettings", "Shaders", false)
                local Crew_7 = Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch
                Crew_7.BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392)
                local Crew_8 = Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke
                Crew_8.Color = Color3.new(1, 0, 0.0156863)
                local Crew_9 = Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch
                Crew_9.Position = UDim2.new(0, 0, 0, 0)
            end
        end

        Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 7117
                -- upvalues:
                --  [1] LowGFX (copy)
                --  [2] v805 (ref)
                --  [3] T7b6e891cbad (copy)
                --  [4] TweenService (copy)
                --  [5] Wowww (copy)
                --  [6] Lighting (copy)
                --  [7] t_121 (ref)
                --  [8] t_106 (copy)

                if not (_G.Reduce_Lag == true or LowGFX.Value == true) and not v805 then
                    _G.Notification("Shaders can only be enabled when LowGFX mode is on")

                    return
                end

                v805 = not v805
                _G.ShadersEnabled = v805
                T7b6e891cbad:FireServer("ChangeSettings", "Shaders", v805)

                if v805 then
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()

                    for _, val_27 in pairs(Lighting:GetChildren()) do
                        if val_27.Name == "ShaderEffect" then
                            val_27:Destroy()
                        end
                    end

                    t_121 = {}
                    Lighting.Brightness = t_106.Brightness
                    Lighting.GlobalShadows = t_106.GlobalShadows
                    Lighting.OutdoorAmbient = t_106.OutdoorAmbient
                    Lighting.EnvironmentDiffuseScale = t_106.EnvironmentDiffuseScale
                    Lighting.EnvironmentSpecularScale = t_106.EnvironmentSpecularScale
                    Lighting.ShadowSoftness = t_106.ShadowSoftness
                    Lighting.Ambient = t_106.Ambient
                    Lighting.ClockTime = t_106.ClockTime
                    Lighting.GeographicLatitude = t_106.GeographicLatitude
                    Lighting.FogColor = t_106.FogColor
                    Lighting.FogEnd = t_106.FogEnd
                    Lighting.FogStart = t_106.FogStart
                    local ColorCorrectionEffect_1 = Instance.new("ColorCorrectionEffect")
                    ColorCorrectionEffect_1.Name = "ShaderEffect"
                    ColorCorrectionEffect_1.Brightness = 0.02
                    ColorCorrectionEffect_1.Contrast = 0.15
                    ColorCorrectionEffect_1.Saturation = 0.2
                    ColorCorrectionEffect_1.TintColor = Color3.new(1, 0.98, 0.95)
                    ColorCorrectionEffect_1.Parent = Lighting
                    local ShaderEffect_BloomEffect = Instance.new("BloomEffect")
                    ShaderEffect_BloomEffect.Name = "ShaderEffect"
                    ShaderEffect_BloomEffect.Intensity = 0.15
                    ShaderEffect_BloomEffect.Size = 24
                    ShaderEffect_BloomEffect.Threshold = 0.8
                    ShaderEffect_BloomEffect.Parent = Lighting
                    local ShaderEffect_Atmosphere = Instance.new("Atmosphere")
                    ShaderEffect_Atmosphere.Name = "ShaderEffect"
                    ShaderEffect_Atmosphere.Density = 0.15
                    ShaderEffect_Atmosphere.Offset = 0.3
                    ShaderEffect_Atmosphere.Color = Color3.new(0.8, 0.85, 1)
                    ShaderEffect_Atmosphere.Decay = Color3.new(0.5, 0.5, 0.5)
                    ShaderEffect_Atmosphere.Glare = 0.2
                    ShaderEffect_Atmosphere.Haze = 0.1
                    ShaderEffect_Atmosphere.Parent = Lighting

                    local function ShaderApplyIDK_1(u2: userdata) --[[ ShaderApplyIDK ]] -- line: 7248
                        -- upvalues:
                        --  [1] t_121 (ref)

                        if not u2 then
                            return
                        end

                        for _, val_28 in pairs(u2:GetDescendants()) do
                            if val_28:IsA("BasePart") and val_28.Transparency < 0.5 then
                                if not val_28:GetAttribute("OriginalMaterial") then
                                    val_28:SetAttribute("OriginalMaterial", val_28.Material.Name)
                                end

                                if not val_28:GetAttribute("OriginalReflectance") then
                                    val_28:SetAttribute("OriginalReflectance", val_28.Reflectance)
                                end

                                local Name_4 = val_28.Material.Name

                                if Name_4 == "Wood" or Name_4 == "WoodPlanks" then
                                    val_28.Material = Enum.Material.Wood
                                    val_28.Reflectance = math.min(val_28.Reflectance + 0.05, 0.2)
                                elseif Name_4 == "Metal" or Name_4 == "SmoothMetal" then
                                    val_28.Material = Enum.Material.Metal
                                    val_28.Reflectance = math.min(val_28.Reflectance + 0.15, 0.4)
                                elseif Name_4 == "Glass" then
                                    val_28.Material = Enum.Material.Glass
                                    val_28.Transparency = math.min(val_28.Transparency + 0.1, 0.7)
                                    val_28.Reflectance = math.min(val_28.Reflectance + 0.2, 0.5)
                                elseif Name_4 == "Concrete" then
                                    val_28.Material = Enum.Material.Concrete
                                    val_28.Reflectance = math.min(val_28.Reflectance + 0.03, 0.1)
                                elseif Name_4 == "Plastic" or Name_4 == "SmoothPlastic" then
                                    val_28.Material = Enum.Material.Plastic
                                    val_28.Reflectance = math.min(val_28.Reflectance + 0.1, 0.3)
                                elseif Name_4 == "Marble" or Name_4 == "Stone" then
                                    val_28.Material = Enum.Material.Slate
                                    val_28.Reflectance = math.min(val_28.Reflectance + 0.05, 0.15)
                                else
                                    val_28.Material = Enum.Material.SmoothPlastic
                                    val_28.Reflectance = math.min(val_28.Reflectance + 0.1, 0.25)
                                end

                                table.insert(t_121, val_28)
                            end
                        end
                    end

                    local MAP_1 = workspace:FindFirstChild("MAP")

                    if MAP_1 then
                        ShaderApplyIDK_1(MAP_1:FindFirstChild("Map"))
                        ShaderApplyIDK_1(MAP_1:FindFirstChild("Indestructible"))

                        return
                    end
                else
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                    ):Play()
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(1, 0, 0.0156863) }
                    ):Play()
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.Shaders.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0, 0, 0, 0) }
                    ):Play()

                    for _, val_29 in pairs(Lighting:GetChildren()) do
                        if val_29.Name == "ShaderEffect" then
                            val_29:Destroy()
                        end
                    end

                    for _, val_30 in pairs(t_121) do
                        if val_30 and val_30.Parent then
                            local OriginalMaterial = val_30:GetAttribute("OriginalMaterial")

                            if OriginalMaterial then
                                local Success_15, Result_17 = pcall(function() -- line: 7379
                                    -- upvalues:
                                    --  [1] OriginalMaterial (copy)

                                    return Enum.Material[OriginalMaterial]
                                end)

                                if Success_15 then
                                    val_30.Material = Result_17
                                end
                            end

                            local OriginalReflectance = val_30:GetAttribute("OriginalReflectance")

                            if OriginalReflectance then
                                val_30.Reflectance = OriginalReflectance
                            else
                                val_30.Reflectance = math.max(val_30.Reflectance - 0.1, 0)
                            end
                        end
                    end

                    t_121 = {}
                    Lighting.Brightness = t_106.Brightness
                    Lighting.GlobalShadows = t_106.GlobalShadows
                    Lighting.OutdoorAmbient = t_106.OutdoorAmbient
                    Lighting.EnvironmentDiffuseScale = t_106.EnvironmentDiffuseScale
                    Lighting.EnvironmentSpecularScale = t_106.EnvironmentSpecularScale
                    Lighting.ShadowSoftness = t_106.ShadowSoftness
                    Lighting.Ambient = t_106.Ambient
                    Lighting.ClockTime = t_106.ClockTime
                    Lighting.GeographicLatitude = t_106.GeographicLatitude
                    Lighting.FogColor = t_106.FogColor
                    Lighting.FogEnd = t_106.FogEnd
                    Lighting.FogStart = t_106.FogStart
                end
            end
        )
        local v834 = LocalPlayer_2.DataFolder.Information:FindFirstChild("Enhanced")

        if not v834 then
            v834 = Instance.new("BoolValue")
            v834.Name = "Enhanced"
            v834.Value = false
            v834.Parent = LocalPlayer_2.DataFolder.Information
        end

        local Value_7 = v834.Value

        if not _G.EnhancedDefaultLighting then
            for _, val_31 in pairs(Lighting:GetChildren()) do
                if val_31.Name == "EnhancedEffect" then
                    val_31:Destroy()
                end
            end

            _G.EnhancedDefaultLighting = {
                Brightness = Lighting.Brightness,
                GlobalShadows = Lighting.GlobalShadows,
                OutdoorAmbient = Lighting.OutdoorAmbient,
                EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
                EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
                ShadowSoftness = Lighting.ShadowSoftness,
                Ambient = Lighting.Ambient,
                ClockTime = Lighting.ClockTime,
                GeographicLatitude = Lighting.GeographicLatitude,
                ExposureCompensation = Lighting.ExposureCompensation,
                ColorShift_Top = Lighting.ColorShift_Top,
                ColorShift_Bottom = Lighting.ColorShift_Bottom
            }
        end

        local function applyEnhancedLighting() -- line: 7510
            -- upvalues:
            --  [1] Lighting (copy)
            --  [2] ReplicatedStorage (copy)

            for _, child_9 in pairs(Lighting:GetChildren()) do
                if child_9.Name == "EnhancedEffect" then
                    child_9:Destroy()
                end
            end

            local v837 = ReplicatedStorage.Replicated.Game["@_Jezo2woke"]:FindFirstChild("CFRAME")

            if v837 then
                v837 = ReplicatedStorage.Replicated.Game["@_Jezo2woke"].CFRAME:FindFirstChild(
                    "Lighting"
                )

                if v837 then
                    v837 = ReplicatedStorage.Replicated.Game["@_Jezo2woke"].CFRAME.Lighting:FindFirstChild(
                        "Enhanced"
                    )
                end
            end

            if not v837 then
                return
            end

            local v838 = Lighting
            v838.Brightness = v837:GetAttribute("Brightness") or Lighting.Brightness
            local v840 = Lighting
            v840.GlobalShadows = v837:GetAttribute("GlobalShadows") or Lighting.GlobalShadows
            local v841 = Lighting
            v841.OutdoorAmbient = v837:GetAttribute("OutdoorAmbient") or Lighting.OutdoorAmbient
            local v842 = Lighting
            v842.EnvironmentDiffuseScale = v837:GetAttribute("EnvironmentDiffuseScale") or Lighting.EnvironmentDiffuseScale
            local v843 = Lighting
            v843.EnvironmentSpecularScale = v837:GetAttribute("EnvironmentSpecularScale") or Lighting.EnvironmentSpecularScale
            local v844 = Lighting
            v844.ShadowSoftness = v837:GetAttribute("ShadowSoftness") or Lighting.ShadowSoftness
            local v845 = Lighting
            v845.Ambient = v837:GetAttribute("Ambient") or Lighting.Ambient
            local v846 = Lighting
            v846.GeographicLatitude = v837:GetAttribute("GeographicLatitude") or Lighting.GeographicLatitude
            local v847 = Lighting
            v847.ExposureCompensation = v837:GetAttribute("ExposureCompensation") or Lighting.ExposureCompensation
            local ColorShiftTop = v837:GetAttribute("ColorShift_Top")

            if ColorShiftTop then
                Lighting.ColorShift_Top = ColorShiftTop
            end

            local ColorShiftBottom = v837:GetAttribute("ColorShift_Bottom")

            if ColorShiftBottom then
                Lighting.ColorShift_Bottom = ColorShiftBottom
            end

            for _, val_32 in pairs(v837:GetChildren()) do
                if val_32:IsA("PostEffect") or val_32:IsA("Atmosphere") then
                    local v849 = val_32:Clone()
                    v849.Name = "EnhancedEffect"
                    v849.Parent = Lighting
                end
            end
        end

        local EnhancedDefaultLighting = _G.EnhancedDefaultLighting

        local function removeEnhancedLighting() -- line: 7582
            -- upvalues:
            --  [1] Lighting (copy)
            --  [2] EnhancedDefaultLighting (copy)

            for _, child_10 in pairs(Lighting:GetChildren()) do
                if child_10.Name == "EnhancedEffect" then
                    child_10:Destroy()
                end
            end

            Lighting.Brightness = EnhancedDefaultLighting.Brightness
            Lighting.GlobalShadows = EnhancedDefaultLighting.GlobalShadows
            Lighting.OutdoorAmbient = EnhancedDefaultLighting.OutdoorAmbient
            Lighting.EnvironmentDiffuseScale = EnhancedDefaultLighting.EnvironmentDiffuseScale
            Lighting.EnvironmentSpecularScale = EnhancedDefaultLighting.EnvironmentSpecularScale
            Lighting.ShadowSoftness = EnhancedDefaultLighting.ShadowSoftness
            Lighting.Ambient = EnhancedDefaultLighting.Ambient
            Lighting.ClockTime = EnhancedDefaultLighting.ClockTime
            Lighting.GeographicLatitude = EnhancedDefaultLighting.GeographicLatitude
            Lighting.ExposureCompensation = EnhancedDefaultLighting.ExposureCompensation
            Lighting.ColorShift_Top = EnhancedDefaultLighting.ColorShift_Top
            Lighting.ColorShift_Bottom = EnhancedDefaultLighting.ColorShift_Bottom
        end

        if Value_7 then
            Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.BackgroundColor3 = Color3.new(
                0,
                1,
                0
            )
            Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.UIStroke.Color = Color3.new(
                0,
                1,
                0.0313725
            )
            Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.Position = UDim2.new(
                0.5,
                0,
                0,
                0
            )
            applyEnhancedLighting()
        end

        Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.TextButton.Activated:Connect(
            function() -- line: 7635
                -- upvalues:
                --  [1] Value_7 (ref)
                --  [2] T7b6e891cbad (copy)
                --  [3] TweenService (copy)
                --  [4] Wowww (copy)
                --  [5] applyEnhancedLighting (copy)
                --  [6] removeEnhancedLighting (copy)

                Value_7 = not Value_7
                T7b6e891cbad:FireServer("ChangeSettings", "Enhanced", Value_7)

                if Value_7 then
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { BackgroundColor3 = Color3.new(0, 1, 0) }
                    ):Play()
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.UIStroke,
                        TweenInfo.new(0.5),
                        { Color = Color3.new(0, 1, 0.0313725) }
                    ):Play()
                    TweenService:Create(
                        Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch,
                        TweenInfo.new(0.5),
                        { Position = UDim2.new(0.5, 0, 0, 0) }
                    ):Play()
                    applyEnhancedLighting()

                    return
                end

                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { BackgroundColor3 = Color3.new(0.839216, 0.180392, 0.180392) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch.UIStroke,
                    TweenInfo.new(0.5),
                    { Color = Color3.new(1, 0, 0.0156863) }
                ):Play()
                TweenService:Create(
                    Wowww.Crew.Settings.Frame.InnerFrame.List.EnhancedLighting.SwitchFrame.Switch,
                    TweenInfo.new(0.5),
                    { Position = UDim2.new(0, 0, 0, 0) }
                ):Play()
                removeEnhancedLighting()
            end
        )
        local v858 = LocalPlayer_2.DataFolder.Information:FindFirstChild("CrewHighlight")

        if not v858 then
            v858 = Instance.new("BoolValue")
            v858.Name = "CrewHighlight"
            v858.Value = false
            v858.Parent = LocalPlayer_2.DataFolder.Information
        end

        local Value_8 = v858.Value
        local t_120 = {}

        function v858() --[[ updateCrewHighlights ]] -- line: 7715
            -- upvalues:
            --  [1] t_120 (ref)
            --  [2] Value_8 (ref)
            --  [3] MainModule_m (copy)
            --  [4] LocalPlayer (copy)
            --  [5] Players (copy)

            for _, val_33 in pairs(t_120) do
                if val_33 and val_33.Parent then
                    val_33:Destroy()
                end
            end

            t_120 = {}

            if not Value_8 or not MainModule_m.CheckInCrew(LocalPlayer) then
                return
            end

            for _, val_34 in pairs(Players:GetPlayers()) do
                if val_34 ~= LocalPlayer and val_34.Character and MainModule_m.CheckTeam(
                    LocalPlayer,
                    val_34
                ) then
                    local Character_4 = val_34.Character

                    if not Character_4:FindFirstChild("CrewHighlight_Effect") then
                        local Highlight_5 = Instance.new("Highlight")
                        Highlight_5.Name = "CrewHighlight_Effect"
                        Highlight_5.FillTransparency = 0.8
                        Highlight_5.OutlineTransparency = 0
                        Highlight_5.FillColor = Color3.new(0, 1, 0)
                        Highlight_5.OutlineColor = Color3.new(0, 1, 0)
                        Highlight_5.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        Highlight_5.Parent = Character_4
                        t_120[val_34] = Highlight_5
                    end
                end
            end
        end

        local function removeAllCrewHighlights() -- line: 7770
            -- upvalues:
            --  [1] t_120 (ref)

            for _, val_35 in pairs(t_120) do
                if val_35 and val_35.Parent then
                    val_35:Destroy()
                end
            end

            t_120 = {}
        end

        local v860 = false

        local function startCrewHighlightLoop() -- line: 7786
            -- upvalues:
            --  [1] v860 (ref)
            --  [2] Value_8 (ref)
            --  [3] v858 (copy)
            --  [4] removeAllCrewHighlights (copy)

            if v860 then
                return
            end

            v860 = true
            task.spawn(function() -- line: 7792
                -- upvalues:
                --  [1] v860 (ref)
                --  [2] Value_8 (ref)
                --  [3] v858 (ref)
                --  [4] removeAllCrewHighlights (ref)

                while true do
                    if not v860 or not Value_8 then
                        break
                    end

                    v858()
                    task.wait(0.5)
                end

                removeAllCrewHighlights()
            end)
        end

        local _ = function() --[[ stopCrewHighlightLoop ]] -- line: 7809
            -- upvalues:
            --  [1] v860 (ref)

            v860 = false
        end

        if Value_8 then
            startCrewHighlightLoop()
        end

        Wowww.Crew.BottomLeft.Frame.Report.MouseButton1Click:Connect(function() -- line: 7825
            -- upvalues:
            --  [1] LocalPlayer (copy)

            for _, child_11 in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
                local OpenReport = child_11:FindFirstChild("OpenReport")

                if OpenReport and OpenReport:IsA("BindableEvent") then
                    OpenReport:Fire()

                    return
                end
            end
        end)
    end
    Wowww.Crew.BottomLeft.Frame.VC.MouseButton1Click:Connect(function() -- line: 7832
        -- upvalues:
        --  [1] Wowww (copy)

        Wowww.ServerVCJoin.Visible = not Wowww.ServerVCJoin.Visible
    end)
    Wowww.ServerVCJoin.Close.MouseButton1Click:Connect(function() -- line: 7838
        -- upvalues:
        --  [1] Wowww (copy)

        Wowww.ServerVCJoin.Visible = false
    end)
end
